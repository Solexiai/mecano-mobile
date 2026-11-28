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
//   - durée : l'offre reste ouverte jusqu'au moment d'aviser le client, au
//     lieu de 10 minutes ; une seule ronde, puis « aucun chauffeur » (le
//     client peut relancer) ;
//   - mode testeurs : client ET chauffeurs doivent être des comptes testeurs.
//
// Mêmes documents que l'envoi direct (delivery_offers, notification, champs
// `offered_driver_ids` / `offered_until` de la mission) : les règles
// Firestore, l'application et l'acceptation les lisent sans changement.
// -----------------------------------------------------------------------------
import { admin, db } from "./admin";
import {
  AGENDA_DISPATCH_DOC,
  AGENDA_MAX_CANDIDATES,
  AGENDA_SEARCH_RETRY_MS,
  AgendaDispatchSettings,
  AgendaSlot,
  agendaHasConflict,
  agendaOfferUntil,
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

/** Valeur de `dispatch_mode` posée sur une mission envoyée par l'agenda. */
export const AGENDA_DISPATCH_MODE = "agenda";
const NO_DRIVER_AVAILABLE = "no_driver_available";
/** Une seule ronde d'offres à l'avance ; ensuite le client est avisé et peut relancer. */
const AGENDA_MAX_ROUNDS = 1;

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
 * Envoie la réservation selon l'agenda si elle y est admissible.
 * @returns `true` si la demande a été prise en charge ici (offres créées,
 *   recherche à retenter ou « aucun chauffeur ») ; `false` pour laisser
 *   l'envoi direct la traiter.
 */
export async function dispatchAgendaMission(missionId: string, mission: DeliveryMissionDoc): Promise<boolean> {
  const settings = await loadAgendaDispatch();
  if (settings.mode === "off") return false;

  // eslint-disable-next-line @typescript-eslint/no-explicit-any
  const m = mission as unknown as Record<string, any>;
  const requested = missionRequestedAt(m);
  const pickupAtMs = requested ? Date.parse(requested) : NaN;
  const nowMs = Date.now();
  const customerIsPilot = settings.mode === "pilot" ? await isPilotUser(m.customer_id) : false;
  if (!usesAgendaDispatch({
    settings, pickupAtMs: Number.isFinite(pickupAtMs) ? pickupAtMs : null, nowMs, customerIsPilot,
  })) return false;

  const until = agendaOfferUntil(pickupAtMs, nowMs, settings);
  const route = m.estimated_duration_minutes;
  const pickup = pickupPoint(m);
  // Sans heure exploitable, durée de trajet ou coordonnées : envoi direct.
  if (until === null || typeof route !== "number" || !Number.isFinite(route) || route <= 0 || !pickup) return false;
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
  const now = admin.firestore.Timestamp.now();
  const expiresAt = admin.firestore.Timestamp.fromMillis(until);
  let offered: string[] = [];
  let alreadyNotified = new Set<string>();
  let compensations = new Map<string, OfferCompensationPreview | null>();

  const outcome = await db.runTransaction(async (tx): Promise<"skip" | "exhausted" | "searching" | "offered"> => {
    const current = (await tx.get(missionRef)).data();
    if (!current || current.status !== MissionStatuses.SEARCHING_DRIVER || current.driver_id) return "skip";
    const previousRound = typeof current.dispatch_round === "number" ? current.dispatch_round : 0;
    const searchUntil = current.agenda_search_until instanceof admin.firestore.Timestamp
      ? current.agenda_search_until
      : expiresAt;
    const stamp = { dispatch_mode: AGENDA_DISPATCH_MODE, agenda_search_until: searchUntil };

    // Une ronde à l'avance a déjà eu lieu sans acceptation (ou la demande est
    // déjà déclarée sans chauffeur) : le client est avisé et peut relancer.
    const roundDone = current.dispatch_mode === AGENDA_DISPATCH_MODE && previousRound >= AGENDA_MAX_ROUNDS;
    if (current.dispatch_state === NO_DRIVER_AVAILABLE || roundDone) {
      if (current.dispatch_state !== NO_DRIVER_AVAILABLE) {
        tx.update(missionRef, { ...stamp, dispatch_state: NO_DRIVER_AVAILABLE });
      }
      return "exhausted";
    }

    const prior = await tx.get(db.collection("delivery_offers").where("mission_id", "==", missionId));
    const declined = new Set(
      prior.docs.filter((o) => o.data().status === "declined").map((o) => o.data().driver_id as string)
    );
    alreadyNotified = new Set(prior.docs.map((o) => o.data().driver_id as string));
    offered = eligible.filter((id) => !declined.has(id)).slice(0, AGENDA_MAX_CANDIDATES);

    if (offered.length === 0) {
      // Personne d'admissible pour l'instant : on retente plus tard, sans
      // compter de ronde, jusqu'au moment d'aviser le client.
      const over = now.toMillis() >= searchUntil.toMillis();
      tx.update(missionRef, {
        ...stamp,
        dispatch_state: over ? NO_DRIVER_AVAILABLE : "searching",
        dispatch_next_attempt_at: admin.firestore.Timestamp.fromMillis(now.toMillis() + AGENDA_SEARCH_RETRY_MS),
      });
      return over ? "exhausted" : "searching";
    }

    // Lectures avant la première écriture (règle des transactions Firestore).
    compensations = await previewOfferCompensations(
      tx, current as Pick<DeliveryMissionDoc, "active_quote_id">, offered
    );
    for (const driverId of offered) {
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
    tx.update(missionRef, {
      ...stamp,
      status: MissionStatuses.OFFERED,
      offered_driver_ids: offered,
      offered_until: expiresAt,
      dispatch_round: previousRound + 1,
      dispatch_state: "offered",
      dispatch_next_attempt_at: expiresAt,
    });
    return "offered";
  });

  if (outcome === "offered") {
    // Push après le commit seulement, une fois par chauffeur et par demande.
    await Promise.all(
      offered.filter((driverId) => !alreadyNotified.has(driverId)).map((driverId) =>
        sendDeliveryOfferPush({
          driverId,
          missionId,
          expiresAtMillis: until,
          driverOfferAmount: compensations.get(driverId)?.driver_offer_amount ?? null,
        })
      )
    );
  }
  console.log("[agenda-dispatch]", JSON.stringify({
    missionId, outcome, mode: settings.mode, candidatesScanned: candidates.size,
    eligible: eligible.length, offered: outcome === "offered" ? offered.length : 0,
  }));
  return true;
}
