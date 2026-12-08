// -----------------------------------------------------------------------------
// agendaAdvanceDispatch.ts — envoi d'une réservation À L'AVANCE selon l'agenda
// (2026-11-28). Règles et interrupteur : lib/agendaDispatch.ts.
//
// Appelé par dispatchMission() (dispatchMissionToDrivers.ts). Retourne
// `false` quand la demande ne le concerne pas : l'appelant continue alors par
// l'envoi direct, exactement comme avant. C'est le cas tant que
// `system_config/agenda_dispatch` est absent ou fermé.
//
// Différences avec l'envoi direct :
//   - candidats : tous les chauffeurs approuvés, EN SERVICE OU NON ;
//   - position : l'adresse de base (le GPS du moment ne dit rien d'une
//     livraison dans trois jours) ;
//   - agenda : un chauffeur bloqué ou déjà réservé à cette heure est écarté
//     (règle A) ; les disponibilités inscrites ne sont pas exigées ;
//   - durée : l'offre reste ouverte tant que la réservation est « à l'avance »
//     (jusqu'à `advance_minutes` avant le ramassage), au lieu de 10 minutes ;
//   - boucle automatique (2026-12-08) : la recherche repasse toute seule aux
//     30 minutes — nouveaux chauffeurs admissibles, relance de ceux qui n'ont
//     pas répondu, alerte à Movi-K en dernier recours — puis l'envoi direct
//     prend le relais à l'approche du ramassage ;
//   - mode testeurs : client ET chauffeurs doivent être des comptes testeurs.
//
// Mêmes documents que l'envoi direct (delivery_offers, notification, champs
// `offered_driver_ids` / `offered_until` de la mission) : les règles
// Firestore, l'application et l'acceptation les lisent sans changement.
// -----------------------------------------------------------------------------
import type { QueryDocumentSnapshot } from "firebase-admin/firestore";
import { admin, db } from "./admin";
import {
  AGENDA_DISPATCH_DOC,
  AGENDA_DISPATCH_MODE,
  AGENDA_MAX_CANDIDATES,
  AGENDA_MAX_REMINDERS,
  AGENDA_SEARCH_RETRY_MS,
  AgendaDispatchSettings,
  AgendaSlot,
  agendaAlertDue,
  agendaHasConflict,
  agendaOfferUntil,
  agendaReminderDue,
  agendaSearchCloseAt,
  readAgendaDispatch,
  usesAgendaDispatch,
} from "./agendaDispatch";
import { findCompatibleVehicle } from "./bookingServer";
import { driverWithinDispatchRadius, pickupPoint } from "./dispatchDistance";
import { normalizeDriverAgenda } from "./driverAgenda";
import { missionRequestedAt } from "./driverScheduling";
import { OfferCompensationPreview, previewOfferCompensations } from "./offerCompensationPreview";
import { sendDeliveryOfferPush } from "./pushNotifications";
import { isPilotUser, PILOT_ACCESS_DOC_ID, RUNTIME_FLAGS_COLLECTION } from "./runtimeFlags";
import { DeliveryMissionDoc, MissionStatuses } from "./types";
import { driverServesMissionCategory } from "./vehicleCategory";

export { AGENDA_DISPATCH_MODE };
/** Statuts où une réservation cherche encore son chauffeur. */
const SEARCHING_STATUSES: string[] = [MissionStatuses.SEARCHING_DRIVER, MissionStatuses.OFFERED];

/** Réglages en vigueur. Toute erreur de lecture = fermé. */
export async function loadAgendaDispatch(): Promise<AgendaDispatchSettings> {
  try {
    return readAgendaDispatch((await db.doc(AGENDA_DISPATCH_DOC).get()).data());
  } catch {
    return readAgendaDispatch(undefined);
  }
}

/** Le chauffeur est-il bloqué ou déjà réservé sur ce créneau ? (règle A) */
export async function driverBusyAt(driverId: string, slot: AgendaSlot, missionId: string): Promise<boolean> {
  const root = db.doc("driver_agendas/" + driverId);
  const [agendaDoc, reservations] = await Promise.all([
    root.get(),
    root.collection("reservations").where("active", "==", true).get(),
  ]);
  let blocked: AgendaSlot[] = [];
  if (agendaDoc.exists) {
    try {
      blocked = normalizeDriverAgenda(agendaDoc.data()).blocked;
    } catch {
      // Agenda créé par une réservation seule (sans disponibilités) : aucun blocage.
      blocked = [];
    }
  }
  const reserved = reservations.docs
    .filter((r) => r.id !== missionId)
    .map((r) => r.data() as AgendaSlot);
  return agendaHasConflict(slot, blocked, reserved);
}

async function pilotDriverIds(): Promise<Set<string>> {
  const data = (await db.collection(RUNTIME_FLAGS_COLLECTION).doc(PILOT_ACCESS_DOC_ID).get()).data();
  return new Set<string>(data?.enabled === true && Array.isArray(data.user_ids) ? data.user_ids : []);
}

/**
 * Un passage de la recherche à l'avance. Appelé à la création de la demande,
 * puis par le balayage (`sweepDriverOffers`) tant que personne n'a accepté.
 * @param given réglages déjà lus par l'appelant (le balayage les lit une fois).
 * @returns `true` si la demande a été prise en charge ici ; `false` pour
 *   laisser l'envoi direct la traiter (interrupteur fermé, ramassage proche).
 */
export async function dispatchAgendaMission(
  missionId: string,
  mission: DeliveryMissionDoc,
  given?: AgendaDispatchSettings
): Promise<boolean> {
  const settings = given ?? await loadAgendaDispatch();
  if (settings.mode === "off") return false;

  // eslint-disable-next-line @typescript-eslint/no-explicit-any
  const m = mission as unknown as Record<string, any>;
  if (m.assignment_mode === "internal_test") return false;
  const requested = missionRequestedAt(m);
  const pickupAtMs = requested ? Date.parse(requested) : NaN;
  const nowMs = Date.now();
  const customerIsPilot = settings.mode === "pilot" ? await isPilotUser(m.customer_id) : false;
  if (!usesAgendaDispatch({
    settings, pickupAtMs: Number.isFinite(pickupAtMs) ? pickupAtMs : null, nowMs, customerIsPilot,
  })) return false;

  const closeAtMs = agendaSearchCloseAt(pickupAtMs, nowMs, settings);
  const alertAtMs = agendaOfferUntil(pickupAtMs, nowMs, settings);
  const route = m.estimated_duration_minutes;
  const pickup = pickupPoint(m);
  // Sans heure exploitable, durée de trajet ou coordonnées : envoi direct.
  if (closeAtMs === null || typeof route !== "number" || !Number.isFinite(route) || route <= 0 || !pickup) return false;
  const slot: AgendaSlot = {
    start: new Date(pickupAtMs).toISOString(),
    end: new Date(pickupAtMs + route * 60_000).toISOString(),
  };

  const pilots = settings.mode === "pilot" ? await pilotDriverIds() : null;
  const candidates = await db.collection("driver_profiles").where("status", "==", "approved").limit(200).get();
  const eligible: string[] = [];
  for (const doc of candidates.docs) {
    const d = doc.data();
    if (pilots && !pilots.has(doc.id)) continue;
    if (d.documents_all_valid !== true) continue;
    const categories = Array.isArray(d.accepted_vehicle_categories) ? (d.accepted_vehicle_categories as string[]) : [];
    if (!driverServesMissionCategory(categories, mission)) continue;
    // Adresse de base (pas de position GPS transmise) : voir l'en-tête.
    if (!driverWithinDispatchRadius(d, undefined, pickup, nowMs)) continue;
    if (m.booking_snapshot && !(await findCompatibleVehicle(doc.id, m.booking_snapshot))) continue;
    if (await driverBusyAt(doc.id, slot, missionId)) continue;
    eligible.push(doc.id);
  }

  const missionRef = db.collection("delivery_requests").doc(missionId);
  const now = admin.firestore.Timestamp.fromMillis(nowMs);
  const expiresAt = admin.firestore.Timestamp.fromMillis(closeAtMs);
  let fresh: string[] = [];
  let reminded = 0;
  let alerted = false;
  let alreadyNotified = new Set<string>();
  let compensations = new Map<string, OfferCompensationPreview | null>();

  const outcome = await db.runTransaction(async (tx): Promise<"skip" | "searching" | "offered"> => {
    fresh = [];
    reminded = 0;
    alerted = false;
    const current = (await tx.get(missionRef)).data();
    if (!current || current.driver_id || !SEARCHING_STATUSES.includes(current.status) ||
        current.assignment_mode === "internal_test") return "skip";

    const prior = await tx.get(db.collection("delivery_offers").where("mission_id", "==", missionId));
    const declined = new Set<string>();
    const pending = new Map<string, QueryDocumentSnapshot>();
    for (const o of prior.docs) {
      const offer = o.data();
      if (offer.status === "declined") declined.add(offer.driver_id as string);
      if (offer.status === "pending" && offer.expires_at instanceof admin.firestore.Timestamp &&
          offer.expires_at.toMillis() > nowMs) pending.set(offer.driver_id as string, o);
    }
    alreadyNotified = new Set(prior.docs.map((o) => o.data().driver_id as string));
    // Un chauffeur qui a refusé ne revoit pas la demande ; celui qui a déjà
    // une offre ouverte n'en reçoit pas une deuxième.
    fresh = eligible
      .filter((id) => !declined.has(id) && !pending.has(id))
      .slice(0, Math.max(0, AGENDA_MAX_CANDIDATES - pending.size));

    const lastNotice = current.agenda_last_notice_at instanceof admin.firestore.Timestamp
      ? current.agenda_last_notice_at.toMillis()
      : null;
    const remind = agendaReminderDue({ nowMs, lastNoticeMs: lastNotice, pendingCount: pending.size })
      ? [...pending.values()].filter((o) => (o.data().reminder_count ?? 0) < AGENDA_MAX_REMINDERS)
      : [];
    // L'heure du dernier recours est fixée au premier passage, puis relue :
    // recalculée à chaque fois, elle reculerait sans jamais arriver.
    const storedAlert = current.agenda_alert_at instanceof admin.firestore.Timestamp
      ? current.agenda_alert_at.toMillis()
      : null;
    alerted = agendaAlertDue({
      nowMs,
      alertAtMs: storedAlert ?? alertAtMs,
      alreadyAlerted: current.agenda_admin_alert_at instanceof admin.firestore.Timestamp,
    });

    // Lectures avant la première écriture (règle des transactions Firestore).
    compensations = fresh.length
      ? await previewOfferCompensations(tx, current as Pick<DeliveryMissionDoc, "active_quote_id">, fresh)
      : new Map();

    for (const driverId of fresh) {
      const offerRef = db.collection("delivery_offers").doc();
      const preview = compensations.get(driverId) ?? null;
      tx.set(offerRef, {
        mission_id: missionId,
        driver_id: driverId,
        offered_at: now,
        expires_at: expiresAt,
        status: "pending",
        agenda_offer: true,
        ...(preview ? preview : {}),
      });
      const notificationRef = db.collection("users").doc(driverId)
        .collection("notifications").doc(`delivery_offer_${missionId}`);
      tx.set(notificationRef, {
        id: notificationRef.id,
        type: "delivery_offer",
        title_key: "notif_delivery_offer_title",
        body_key: "notif_delivery_offer_body",
        is_read: false,
        created_at: now,
        related_mission_id: missionId,
        metadata: {
          offer_id: offerRef.id,
          expires_at: expiresAt,
          ...(preview ? { driver_offer_amount: preview.driver_offer_amount } : {}),
        },
      });
    }
    // Relance : le compteur de l'offre change, le déclencheur
    // `onAgendaOfferWritten` envoie le courriel et la notification.
    for (const o of remind) {
      tx.update(o.ref, { reminder_count: admin.firestore.FieldValue.increment(1), reminded_at: now });
    }
    reminded = remind.length;

    const offeredIds = [...pending.keys(), ...fresh];
    const next = admin.firestore.Timestamp.fromMillis(Math.min(nowMs + AGENDA_SEARCH_RETRY_MS, closeAtMs));
    tx.update(missionRef, {
      dispatch_mode: AGENDA_DISPATCH_MODE,
      agenda_search_until: expiresAt,
      ...(storedAlert === null && alertAtMs !== null
        ? { agenda_alert_at: admin.firestore.Timestamp.fromMillis(alertAtMs) }
        : {}),
      // La boucle ne compte pas de ronde : les trois rondes de l'envoi direct
      // restent entières pour l'approche du ramassage.
      dispatch_round: 0,
      dispatch_next_attempt_at: next,
      ...(offeredIds.length
        ? {
          status: MissionStatuses.OFFERED,
          offered_driver_ids: offeredIds,
          offered_until: expiresAt,
          dispatch_state: "offered",
        }
        : { status: MissionStatuses.SEARCHING_DRIVER, dispatch_state: "searching" }),
      ...(fresh.length || remind.length ? { agenda_last_notice_at: now } : {}),
      // Dernier recours : le déclencheur `onAgendaMissionAlert` avise Movi-K.
      ...(alerted ? { agenda_admin_alert_at: now } : {}),
    });
    return offeredIds.length ? "offered" : "searching";
  });

  if (outcome !== "skip" && fresh.length) {
    // Push après le commit seulement, une fois par chauffeur et par demande.
    // Le courriel part par le déclencheur `onAgendaOfferWritten`.
    await Promise.all(
      fresh.filter((driverId) => !alreadyNotified.has(driverId)).map((driverId) =>
        sendDeliveryOfferPush({
          driverId,
          missionId,
          expiresAtMillis: closeAtMs,
          driverOfferAmount: compensations.get(driverId)?.driver_offer_amount ?? null,
        })
      )
    );
  }
  console.log("[agenda-dispatch]", JSON.stringify({
    missionId, outcome, mode: settings.mode, candidatesScanned: candidates.size,
    eligible: eligible.length, offered: fresh.length, reminded, alerted,
  }));
  return true;
}
