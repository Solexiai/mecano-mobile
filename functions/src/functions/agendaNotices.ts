// -----------------------------------------------------------------------------
// agendaNotices — courriels de la boucle automatique des réservations à
// l'avance (2026-12-08). La recherche elle-même (lib/agendaAdvanceDispatch.ts)
// n'envoie pas de courriel : elle écrit, et ces deux déclencheurs réagissent.
// Ainsi seules ces fonctions portent la clé d'envoi (RESEND_API_KEY), et un
// courriel raté ne peut jamais bloquer une offre.
//
//   - onAgendaOfferWritten : une offre à l'avance est créée → courriel au
//     chauffeur ; son compteur de relance augmente → courriel de relance et
//     notification poussée.
//   - onAgendaMissionAlert : la recherche vient d'inscrire l'heure du dernier
//     recours (`agenda_admin_alert_at`) → courriel à Movi-K.
// Chaque courriel a une clé unique : rejouer l'événement n'envoie rien en double.
// -----------------------------------------------------------------------------
import { onDocumentUpdated, onDocumentWritten } from "firebase-functions/v2/firestore";
import { admin, db } from "../lib/admin";
import { agendaAdminAlertEmail, agendaOfferEmail } from "../lib/agendaEmails";
import { missionRequestedAt } from "../lib/driverScheduling";
import { sendDeliveryOfferPush } from "../lib/pushNotifications";
import { RESEND_API_KEY } from "../lib/secrets";
import {
  EMAIL_REPLY_TO,
  EmailLocale,
  EmailOutcome,
  accountEmail,
  normalizeEmailLocale,
  sendTransactionalEmail,
} from "../lib/transactionalEmail";

type Doc = Record<string, unknown>;

async function driverLocale(uid: string): Promise<EmailLocale> {
  const tokens = await db.collection("push_tokens").where("user_id", "==", uid).limit(1).get();
  return normalizeEmailLocale(tokens.docs[0]?.data().locale);
}

function pickupMs(mission: Doc): number | null {
  const requested = missionRequestedAt(mission);
  const ms = requested ? Date.parse(requested) : NaN;
  return Number.isFinite(ms) ? ms : null;
}

/** Courriel (et, pour une relance, notification poussée) d'une offre à l'avance. */
export async function notifyAgendaOffer(
  offerId: string,
  before: Doc | undefined,
  after: Doc | undefined
): Promise<EmailOutcome | "skipped"> {
  if (!after || after.agenda_offer !== true || after.status !== "pending") return "skipped";
  const count = typeof after.reminder_count === "number" ? after.reminder_count : 0;
  const previous = typeof before?.reminder_count === "number" ? before.reminder_count : 0;
  const reminder = !!before && count > previous;
  if (before && !reminder) return "skipped";

  const driverId = String(after.driver_id ?? "");
  const missionId = String(after.mission_id ?? "");
  if (!driverId || !missionId) return "skipped";
  const mission = (await db.collection("delivery_requests").doc(missionId).get()).data();
  const at = mission ? pickupMs(mission) : null;
  // La demande a trouvé son chauffeur, a été annulée ou n'a plus d'heure : rien à annoncer.
  if (!mission || mission.driver_id || !["searching_driver", "offered"].includes(String(mission.status)) || at === null) {
    return "skipped";
  }

  const expires = after.expires_at instanceof admin.firestore.Timestamp ? after.expires_at.toMillis() : null;
  if (reminder && expires !== null) {
    await sendDeliveryOfferPush({
      driverId,
      missionId,
      expiresAtMillis: expires,
      driverOfferAmount: typeof after.driver_offer_amount === "number" ? after.driver_offer_amount : null,
    });
  }
  const locale = await driverLocale(driverId);
  return sendTransactionalEmail({
    key: reminder ? `agenda_offer_reminder__${offerId}__${count}` : `agenda_offer__${offerId}`,
    kind: reminder ? "agenda_offer_reminder" : "agenda_offer",
    userId: driverId,
    missionId,
    to: await accountEmail(driverId),
    build: () => agendaOfferEmail({
      mission,
      pickupAtMs: at,
      driverOfferMinor: typeof after.driver_offer_minor === "number" ? after.driver_offer_minor : null,
      reminder,
      locale,
    }),
  });
}

/** Dernier recours : courriel à Movi-K, une seule fois par réservation. */
export async function notifyAgendaAlert(
  missionId: string,
  before: Doc | undefined,
  after: Doc | undefined
): Promise<EmailOutcome | "skipped"> {
  if (!after || !after.agenda_admin_alert_at || before?.agenda_admin_alert_at) return "skipped";
  const at = pickupMs(after);
  if (after.driver_id || at === null) return "skipped";
  const offered = Array.isArray(after.offered_driver_ids) ? after.offered_driver_ids.length : 0;
  return sendTransactionalEmail({
    key: `agenda_admin_alert__${missionId}`,
    kind: "agenda_admin_alert",
    userId: "movik_admin",
    missionId,
    to: EMAIL_REPLY_TO,
    build: () => agendaAdminAlertEmail({ missionId, mission: after, pickupAtMs: at, offeredCount: offered }),
  });
}

export const onAgendaOfferWritten = onDocumentWritten(
  { document: "delivery_offers/{offerId}", secrets: [RESEND_API_KEY] },
  async (event) => {
    await notifyAgendaOffer(event.params.offerId, event.data?.before.data(), event.data?.after.data());
  }
);

export const onAgendaMissionAlert = onDocumentUpdated(
  { document: "delivery_requests/{missionId}", secrets: [RESEND_API_KEY] },
  async (event) => {
    await notifyAgendaAlert(event.params.missionId, event.data?.before.data(), event.data?.after.data());
  }
);
