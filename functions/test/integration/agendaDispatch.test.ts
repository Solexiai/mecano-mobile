// ---------------------------------------------------------------------------
// Réservations à l'avance offertes selon l'agenda (2026-11-28, étape 1).
//
// Daniel : « je veux que les chauffeurs rejoignent les clients en direct et
// par leur agenda, sans rien casser ». Interrupteur
// `system_config/agenda_dispatch`, fermé par défaut.
//
//   1. interrupteur absent ou fermé : une réservation à l'avance part par
//      l'envoi direct, comme avant (chauffeurs en service, 10 minutes) ;
//   2. ouvert à tous : elle part aussi aux chauffeurs hors service, pour bien
//      plus longtemps ; bloqué, déjà réservé, hors rayon = pas d'offre ;
//   3. une demande pour bientôt reste sur l'envoi direct ;
//   4. mode testeurs : client et chauffeurs testeurs seulement ;
//   5. personne d'admissible : la recherche continue sans compter de ronde,
//      puis « aucun chauffeur » au moment d'aviser le client ;
//   6. une ronde sans acceptation : « aucun chauffeur », et « Relancer »
//      ouvre une nouvelle ronde sans nouveau chauffeur refusé ;
//   7. un chauffeur qui passe en service ne se greffe pas à une ronde à
//      l'avance.
// Émulateur Firestore uniquement ; triggers invoqués via `.run(event)`.
// ---------------------------------------------------------------------------

import type { CallableRequest, Request } from "firebase-functions/v2/https";
import type { DecodedIdToken } from "firebase-admin/auth";
import type { Change, FirestoreEvent, QueryDocumentSnapshot } from "firebase-functions/v2/firestore";
import { admin, db } from "../../src/lib/admin";
import { MissionStatuses } from "../../src/lib/types";
import { AGENDA_DISPATCH_DOC, AGENDA_SEARCH_RETRY_MS, DEFAULT_AGENDA_DISPATCH } from "../../src/lib/agendaDispatch";
import { AGENDA_DISPATCH_MODE } from "../../src/lib/agendaAdvanceDispatch";
import {
  NO_DRIVER_AVAILABLE,
  OFFER_EXPIRY_MS,
  offerOpenMissionToDriver,
  onMissionCreatedDispatch,
  onMissionReopenedDispatch,
} from "../../src/functions/dispatchMissionToDrivers";
import { retryDriverSearch, sweepDriverOffers } from "../../src/functions/driverScheduleLifecycle";
import { seedDefaultRuntimeFlagsEnabled } from "../testUtils/runtimeFlagsFixture";

const PREFIX = "agd01_";
const CUSTOMER = PREFIX + "customer";
const ONLINE = PREFIX + "driver_online";
const OFFLINE = PREFIX + "driver_offline";
const BLOCKED = PREFIX + "driver_blocked";
const RESERVED = PREFIX + "driver_reserved";
const FAR_AWAY = PREFIX + "driver_far";
const DRIVERS = [ONLINE, OFFLINE, BLOCKED, RESERVED, FAR_AWAY];
const HOUR = 60 * 60_000;
const GRANBY = { lat: 45.4001, lng: -72.7325 };
const QUEBEC_CITY = { lat: 46.8139, lng: -71.208 };

function snap(data: Record<string, unknown> | undefined): QueryDocumentSnapshot {
  return { data: () => data } as unknown as QueryDocumentSnapshot;
}
function createdEvent(missionId: string, data: Record<string, unknown>) {
  return { data: snap(data), params: { missionId } } as unknown as Parameters<typeof onMissionCreatedDispatch.run>[0];
}
function updatedEvent<P extends Record<string, string>>(
  before: Record<string, unknown>, after: Record<string, unknown>, params: P
) {
  return {
    data: { before: snap(before), after: snap(after) } as unknown as Change<QueryDocumentSnapshot>,
    params,
  } as unknown as FirestoreEvent<Change<QueryDocumentSnapshot> | undefined, P>;
}
function call<T>(uid: string, data: T, roles: string[] = ["customer"]): CallableRequest<T> {
  return {
    data,
    auth: { uid, token: { roles, role: roles[0] } as unknown as DecodedIdToken, rawToken: "emulator" },
    rawRequest: {} as Request,
    acceptsStreaming: false,
  };
}

function driver(id: string, overrides: Record<string, unknown> = {}) {
  return {
    uid: id, full_name: id, city: "Granby", status: "approved", service_radius_km: 40,
    accepted_vehicle_categories: ["cargoVan"], online_status: "offline", documents_all_valid: true,
    identity_verified: true, vehicle_verified: true, created_at: admin.firestore.Timestamp.now(),
    base_lat: GRANBY.lat, base_lng: GRANBY.lng,
    ...overrides,
  };
}

/** Une réservation pour dans `hoursAhead` heures, 40 minutes de route, ramassage à Granby. */
function mission(hoursAhead: number, overrides: Record<string, unknown> = {}) {
  return {
    customer_id: CUSTOMER, status: MissionStatuses.SEARCHING_DRIVER, required_vehicle_category: "cargoVan",
    dispatch_zone_geohash: "f25dvk", item_category_key: "furniture", created_at: admin.firestore.Timestamp.now(),
    requested_at: new Date(Date.now() + hoursAhead * HOUR).toISOString(),
    estimated_duration_minutes: 40,
    pickup_address: { lat: GRANBY.lat, lng: GRANBY.lng },
    ...overrides,
  };
}

async function missionDoc(id: string) {
  return (await db.doc("delivery_requests/" + id).get()).data()!;
}
async function offersOf(id: string) {
  return (await db.collection("delivery_offers").where("mission_id", "==", id).get()).docs
    .map((d) => ({ id: d.id, ...d.data() })) as Array<Record<string, any> & { id: string }>;
}
async function offeredDrivers(id: string) {
  return (await offersOf(id)).filter((o) => o.status === "pending").map((o) => o.driver_id as string).sort();
}
async function create(id: string, data: Record<string, unknown>) {
  await db.doc("delivery_requests/" + id).set(data);
  await onMissionCreatedDispatch.run(createdEvent(id, await missionDoc(id)));
  return missionDoc(id);
}
async function expireAllOffers(id: string) {
  const past = admin.firestore.Timestamp.fromMillis(Date.now() - 1000);
  for (const o of await offersOf(id)) await db.doc("delivery_offers/" + o.id).update({ expires_at: past });
  await db.doc("delivery_requests/" + id).update({ dispatch_next_attempt_at: past, offered_until: past });
}
/** Balayage puis trigger de réouverture, comme en prod (le trigger ne tourne pas sous l'émulateur). */
async function sweepAndReopen(id: string) {
  const before = await missionDoc(id);
  await sweepDriverOffers();
  const after = await missionDoc(id);
  if (before.status !== after.status) {
    await onMissionReopenedDispatch.run(updatedEvent(before, after, { missionId: id }));
  }
  return missionDoc(id);
}
async function openSwitch(mode: "off" | "pilot" | "all") {
  await db.doc(AGENDA_DISPATCH_DOC).set({ ...DEFAULT_AGENDA_DISPATCH, mode });
}

async function cleanup() {
  for (const c of ["delivery_requests", "delivery_offers", "driver_profiles", "calendar_worker_state"]) {
    const docs = await db.collection(c).get();
    await Promise.all(docs.docs
      .filter((d) => d.id.startsWith(PREFIX) || (d.data().mission_id ?? "").startsWith(PREFIX) || c === "calendar_worker_state")
      .map((d) => d.ref.delete()));
  }
  for (const uid of [CUSTOMER, ...DRIVERS]) {
    const notifications = await db.collection("users").doc(uid).collection("notifications").get();
    await Promise.all(notifications.docs.map((d) => d.ref.delete()));
    const reservations = await db.collection("driver_agendas").doc(uid).collection("reservations").get();
    await Promise.all(reservations.docs.map((d) => d.ref.delete()));
    await db.doc("driver_agendas/" + uid).delete();
  }
  await db.doc(AGENDA_DISPATCH_DOC).delete();
  await db.doc("system_config/pilot_access").delete();
  await db.doc("system_config/driver_scheduling").delete();
}

/**
 * Cinq chauffeurs approuvés à Granby pour une réservation dans 72 heures :
 * un en service, un hors service, un qui s'est bloqué à cette heure, un déjà
 * réservé à cette heure, et un dont la base est à Québec (hors rayon).
 */
async function seedDrivers() {
  const pickup = Date.now() + 72 * HOUR;
  const around = {
    start: new Date(pickup - HOUR).toISOString(),
    end: new Date(pickup + 2 * HOUR).toISOString(),
  };
  await db.doc("driver_profiles/" + ONLINE).set(driver(ONLINE, { online_status: "online" }));
  await db.doc("driver_profiles/" + OFFLINE).set(driver(OFFLINE));
  await db.doc("driver_profiles/" + BLOCKED).set(driver(BLOCKED));
  await db.doc("driver_agendas/" + BLOCKED).set({ windows: [], blocked: [around], revision: 1, driver_id: BLOCKED });
  await db.doc("driver_profiles/" + RESERVED).set(driver(RESERVED));
  await db.doc("driver_agendas/" + RESERVED + "/reservations/" + PREFIX + "other_mission")
    .set({ ...around, driver_id: RESERVED, active: true });
  await db.doc("driver_profiles/" + FAR_AWAY).set(driver(FAR_AWAY, { base_lat: QUEBEC_CITY.lat, base_lng: QUEBEC_CITY.lng }));
}

beforeEach(async () => {
  await cleanup();
  await seedDefaultRuntimeFlagsEnabled();
  await seedDrivers();
});
afterAll(cleanup);

describe("interrupteur fermé : rien ne change", () => {
  it.each([["absent", null], ["fermé", "off"]] as const)(
    "interrupteur %s : une réservation à l'avance part par l'envoi direct",
    async (_label, mode) => {
      if (mode) await openSwitch(mode);
      const id = PREFIX + "closed_" + _label;
      const m = await create(id, mission(72));
      expect(m.status).toBe(MissionStatuses.OFFERED);
      expect(m.dispatch_mode).toBeUndefined();
      // Seul le chauffeur en service la reçoit, pour 10 minutes.
      expect(await offeredDrivers(id)).toEqual([ONLINE]);
      const openFor = m.offered_until.toMillis() - Date.now();
      expect(openFor).toBeLessThanOrEqual(OFFER_EXPIRY_MS);
      expect(openFor).toBeGreaterThan(OFFER_EXPIRY_MS - 60_000);
    }
  );
});

describe("interrupteur ouvert à tous", () => {
  beforeEach(() => openSwitch("all"));

  it("une réservation à l'avance part aux chauffeurs en service ou non, sauf bloqué, réservé ou hors rayon", async () => {
    const id = PREFIX + "advance";
    const data = mission(72);
    const m = await create(id, data);
    expect(m.status).toBe(MissionStatuses.OFFERED);
    expect(m.dispatch_mode).toBe(AGENDA_DISPATCH_MODE);
    expect(m.dispatch_round).toBe(1);
    expect(m.dispatch_state).toBe("offered");
    expect(await offeredDrivers(id)).toEqual([OFFLINE, ONLINE].sort());
    expect([...m.offered_driver_ids].sort()).toEqual([OFFLINE, ONLINE].sort());
    // Ouverte jusqu'à 24 heures avant le ramassage, pas 10 minutes.
    const pickup = Date.parse(data.requested_at);
    expect(m.offered_until.toMillis()).toBe(pickup - 24 * HOUR);
    for (const o of await offersOf(id)) {
      expect(o.expires_at.toMillis()).toBe(pickup - 24 * HOUR);
      expect(o.agenda_offer).toBe(true);
    }
    // Chaque chauffeur sollicité a sa notification dans l'application.
    for (const uid of [ONLINE, OFFLINE]) {
      const n = await db.doc(`users/${uid}/notifications/delivery_offer_${id}`).get();
      expect(n.data()).toMatchObject({ type: "delivery_offer", related_mission_id: id });
    }
    expect((await db.doc(`users/${BLOCKED}/notifications/delivery_offer_${id}`).get()).exists).toBe(false);
  });

  it("une demande pour bientôt reste sur l'envoi direct", async () => {
    const id = PREFIX + "soon";
    const m = await create(id, mission(1));
    expect(m.dispatch_mode).toBeUndefined();
    expect(await offeredDrivers(id)).toEqual([ONLINE]);
    expect(m.offered_until.toMillis() - Date.now()).toBeLessThanOrEqual(OFFER_EXPIRY_MS);
  });

  it("sans heure demandée, sans durée ou sans coordonnées : envoi direct", async () => {
    for (const [name, overrides] of [
      ["no_time", { requested_at: null }],
      ["no_route", { estimated_duration_minutes: null }],
      ["no_point", { pickup_address: null }],
    ] as const) {
      const m = await create(PREFIX + name, mission(72, overrides));
      expect(m.dispatch_mode).toBeUndefined();
    }
  });

  it("un blocage ou une réservation à une autre heure n'écarte pas le chauffeur", async () => {
    // 30 heures plus tôt : les créneaux pris (71 h à 74 h) ne se chevauchent pas.
    const id = PREFIX + "other_time";
    await create(id, mission(42));
    expect(await offeredDrivers(id)).toEqual([BLOCKED, OFFLINE, ONLINE, RESERVED].sort());
  });

  it("personne d'admissible : la recherche continue sans compter de ronde, puis aucun chauffeur", async () => {
    await Promise.all([ONLINE, OFFLINE].map((uid) => db.doc("driver_profiles/" + uid).update({ status: "suspended" })));
    const id = PREFIX + "nobody";
    let m = await create(id, mission(72));
    expect(m.status).toBe(MissionStatuses.SEARCHING_DRIVER);
    expect(m.dispatch_mode).toBe(AGENDA_DISPATCH_MODE);
    expect(m.dispatch_state).toBe("searching");
    expect(m.dispatch_round ?? 0).toBe(0);
    expect(await offersOf(id)).toHaveLength(0);
    const retryIn = m.dispatch_next_attempt_at.toMillis() - Date.now();
    expect(retryIn).toBeGreaterThan(AGENDA_SEARCH_RETRY_MS - 60_000);
    expect(retryIn).toBeLessThanOrEqual(AGENDA_SEARCH_RETRY_MS);

    // Un chauffeur redevient admissible : le prochain essai lui offre la demande.
    await db.doc("driver_profiles/" + OFFLINE).update({ status: "approved" });
    await db.doc("delivery_requests/" + id).update({ dispatch_next_attempt_at: admin.firestore.Timestamp.fromMillis(Date.now() - 1000) });
    await sweepDriverOffers();
    m = await missionDoc(id);
    expect(m.status).toBe(MissionStatuses.OFFERED);
    expect(await offeredDrivers(id)).toEqual([OFFLINE]);

    // Toujours personne au moment d'aviser le client : aucun chauffeur.
    const late = PREFIX + "nobody_late";
    await db.doc("driver_profiles/" + OFFLINE).update({ status: "suspended" });
    await create(late, mission(72));
    await db.doc("delivery_requests/" + late).update({ agenda_search_until: admin.firestore.Timestamp.fromMillis(Date.now() - 1000) });
    await onMissionCreatedDispatch.run(createdEvent(late, await missionDoc(late)));
    expect((await missionDoc(late)).dispatch_state).toBe(NO_DRIVER_AVAILABLE);
    expect(await offersOf(late)).toHaveLength(0);
  });

  it("une ronde sans acceptation : aucun chauffeur ; « Relancer » ouvre une nouvelle ronde sans le chauffeur qui a refusé", async () => {
    const id = PREFIX + "round";
    await create(id, mission(72));
    const offers = await offersOf(id);
    const refused = offers.find((o) => o.driver_id === ONLINE)!;
    await db.doc("delivery_offers/" + refused.id).update({ status: "declined" });

    await expireAllOffers(id);
    let m = await sweepAndReopen(id);
    expect(m.status).toBe(MissionStatuses.SEARCHING_DRIVER);
    expect(m.dispatch_state).toBe(NO_DRIVER_AVAILABLE);
    expect((await offersOf(id)).filter((o) => o.status === "pending")).toHaveLength(0);

    // Sans relance, le balayage ne rouvre rien.
    await sweepDriverOffers();
    expect((await missionDoc(id)).dispatch_state).toBe(NO_DRIVER_AVAILABLE);

    await retryDriverSearch.run(call(CUSTOMER, { missionId: id }));
    m = await missionDoc(id);
    expect(m.status).toBe(MissionStatuses.OFFERED);
    expect(m.dispatch_round).toBe(1);
    expect(await offeredDrivers(id)).toEqual([OFFLINE]);
  });

  it("un chauffeur qui passe en service ne se greffe pas à une ronde à l'avance", async () => {
    const id = PREFIX + "no_join";
    await create(id, mission(72));
    await db.doc("driver_profiles/" + BLOCKED).update({ online_status: "online" });
    await expect(offerOpenMissionToDriver(id, BLOCKED)).resolves.toBe(false);
    expect(await offeredDrivers(id)).toEqual([OFFLINE, ONLINE].sort());
  });
});

describe("mode testeurs", () => {
  beforeEach(() => openSwitch("pilot"));

  it("client non testeur : envoi direct, comme avant", async () => {
    await db.doc("system_config/pilot_access").set({ enabled: true, user_ids: [OFFLINE] });
    const id = PREFIX + "pilot_public";
    const m = await create(id, mission(72));
    expect(m.dispatch_mode).toBeUndefined();
    expect(await offeredDrivers(id)).toEqual([ONLINE]);
  });

  it("client testeur : seuls les chauffeurs testeurs reçoivent l'offre à l'avance", async () => {
    await db.doc("system_config/pilot_access").set({ enabled: true, user_ids: [CUSTOMER, OFFLINE, BLOCKED] });
    const id = PREFIX + "pilot_tester";
    const m = await create(id, mission(72));
    expect(m.dispatch_mode).toBe(AGENDA_DISPATCH_MODE);
    // ONLINE n'est pas testeur ; BLOCKED l'est mais s'est bloqué à cette heure.
    expect(await offeredDrivers(id)).toEqual([OFFLINE]);
  });
});
