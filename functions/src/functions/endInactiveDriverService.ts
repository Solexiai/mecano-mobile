// -----------------------------------------------------------------------------
// endInactiveDriverService — Cloud Function PLANIFIÉE (toutes les 5 minutes).
//
// « En service » doit vouloir dire « connecté en direct, prêt à recevoir une
// livraison » (Daniel, 2026-11-28). Ce balayage repasse HORS SERVICE tout
// chauffeur `online` :
//   - dont l'inscription n'est pas terminée (dossier non approuvé, documents
//     non validés, versements non prêts quand Stripe est en mode réel) ;
//   - ou dont l'application ne donne plus signe de vie depuis 15 minutes.
//
// Signe de vie = le plus récent de :
//   - un battement de présence (`driver_presence`, toutes les 30 s tant que
//     le tableau de bord chauffeur est à l'écran) ;
//   - une position GPS (`driver_locations/{uid}.updated_at`, envoyée par le
//     service Android téléphone rangé, ou par le tableau de bord ouvert) ;
//   - la dernière écriture au profil (l'appui sur GO, une position reçue).
//
// Jamais touché : un chauffeur « en mission ». Rien d'autre n'est écrit que
// `online_status` (+ la raison et l'heure), une notification dans la cloche
// et une notification poussée. Le dispatch, les offres, les paiements et les
// taxes ne changent pas : le dispatch lisait déjà `online_status`.
// -----------------------------------------------------------------------------
import { onSchedule } from "firebase-functions/v2/scheduler";
import { admin, db } from "../lib/admin";
import {
  LIVE_SIGNAL_MAX_AGE_MS,
  ServiceEndReason,
  ServiceEndedLocale,
  latestSignalMs,
  serviceEndReason,
  serviceEndedPushCopy,
} from "../lib/driverLiveService";
import { STRIPE_SECRET_KEY, STRIPE_WEBHOOK_SECRET } from "../lib/secrets";
import type { StripeEnvironment } from "../lib/stripeEnvironment";
import { DriverOnlineStatuses } from "../lib/types";
import { getPaymentProvider } from "../payment/paymentProviderFactory";

/** Garde-fous de lecture par passage ; le balayage repasse 5 minutes plus tard. */
const MAX_ONLINE_DRIVERS = 500;
const MAX_PRESENCE_SESSIONS = 5000;

function millis(value: unknown): number | null {
  return value instanceof admin.firestore.Timestamp ? value.toMillis() : null;
}

/** Dernier battement de présence par chauffeur, sur la fenêtre utile seulement. */
async function recentPresenceByDriver(nowMs: number): Promise<Map<string, number>> {
  const snap = await db
    .collection("driver_presence")
    .where("updated_at", ">", admin.firestore.Timestamp.fromMillis(nowMs - LIVE_SIGNAL_MAX_AGE_MS))
    .limit(MAX_PRESENCE_SESSIONS)
    .get();
  const latest = new Map<string, number>();
  for (const doc of snap.docs) {
    const driverId = doc.data().driver_id;
    const at = millis(doc.data().updated_at);
    if (typeof driverId !== "string" || at === null) continue;
    if ((latest.get(driverId) ?? 0) < at) latest.set(driverId, at);
  }
  return latest;
}

/** Repasse le chauffeur hors service si la raison tient toujours, lue dans la transaction. */
async function endService(
  driverId: string,
  presenceMs: number | null,
  nowMs: number,
  environment: StripeEnvironment
): Promise<ServiceEndReason | null> {
  const profileRef = db.collection("driver_profiles").doc(driverId);
  const locationRef = db.collection("driver_locations").doc(driverId);
  return db.runTransaction(async (tx) => {
    const [profileSnap, locationSnap] = await Promise.all([tx.get(profileRef), tx.get(locationRef)]);
    if (!profileSnap.exists) return null;
    const reason = serviceEndReason({
      driver: profileSnap.data(),
      lastSignalMs: latestSignalMs(
        presenceMs,
        millis(locationSnap.data()?.updated_at),
        profileSnap.updateTime?.toMillis()
      ),
      nowMs,
      environment,
    });
    if (!reason) return null;
    const now = admin.firestore.Timestamp.fromMillis(nowMs);
    tx.update(profileRef, {
      online_status: DriverOnlineStatuses.OFFLINE,
      service_ended_at: now,
      service_ended_reason: reason,
    });
    const notifRef = db.collection("users").doc(driverId).collection("notifications").doc();
    tx.set(notifRef, {
      id: notifRef.id,
      type: "driver_service_ended",
      title_key: "notif_driver_service_ended_title",
      body_key: reason === "no_live_signal"
        ? "notif_driver_service_ended_body"
        : "notif_driver_service_incomplete_body",
      is_read: false,
      created_at: now,
      related_mission_id: null,
      metadata: { reason },
    });
    return reason;
  });
}

/** Notification poussée « Vous êtes hors service ». Une panne FCM ne casse jamais le balayage. */
async function pushServiceEnded(driverId: string, reason: ServiceEndReason): Promise<void> {
  try {
    const tokens = await db.collection("push_tokens").where("user_id", "==", driverId).get();
    const byLocale = new Map<ServiceEndedLocale, string[]>();
    for (const doc of tokens.docs) {
      const token = doc.data().token;
      if (typeof token !== "string" || token.length < 20) continue;
      const raw = doc.data().locale;
      const locale: ServiceEndedLocale = raw === "en" || raw === "es" ? raw : "fr";
      byLocale.set(locale, [...(byLocale.get(locale) ?? []), token]);
    }
    for (const [locale, list] of byLocale.entries()) {
      const copy = serviceEndedPushCopy(reason, locale);
      await admin.messaging().sendEachForMulticast({
        tokens: list.slice(0, 500),
        notification: copy,
        data: { type: "driver_service_ended", target: "driver_jobs", reason },
      });
    }
  } catch (error) {
    console.error("[driver-live-service] push failed", driverId, error instanceof Error ? error.message : String(error));
  }
}

/**
 * Un passage du balayage. Exporté pour les tests ; `environment` = mode
 * Stripe actif (les versements ne sont exigés qu'en mode réel).
 */
export async function sweepDriverLiveService(
  nowMs: number = Date.now(),
  environment: StripeEnvironment = getPaymentProvider().environment
): Promise<{ checked: number; ended: number }> {
  const online = await db
    .collection("driver_profiles")
    .where("online_status", "==", DriverOnlineStatuses.ONLINE)
    .limit(MAX_ONLINE_DRIVERS)
    .get();
  if (online.empty) return { checked: 0, ended: 0 };

  const presence = await recentPresenceByDriver(nowMs);
  const locations = await db.getAll(
    ...online.docs.map((doc) => db.collection("driver_locations").doc(doc.id))
  );

  let ended = 0;
  for (const [index, doc] of online.docs.entries()) {
    const presenceMs = presence.get(doc.id) ?? null;
    const suspect = serviceEndReason({
      driver: doc.data(),
      lastSignalMs: latestSignalMs(
        presenceMs,
        millis(locations[index]?.data()?.updated_at),
        doc.updateTime?.toMillis()
      ),
      nowMs,
      environment,
    });
    if (!suspect) continue;
    try {
      // La décision est reprise dans une transaction : un chauffeur qui vient
      // d'appuyer sur GO ou d'envoyer une position reste en service.
      const reason = await endService(doc.id, presenceMs, nowMs, environment);
      if (!reason) continue;
      ended++;
      console.log("[driver-live-service] service ended", doc.id, reason);
      await pushServiceEnded(doc.id, reason);
    } catch (error) {
      // Un chauffeur en erreur n'empêche pas les autres d'être vérifiés.
      console.error("[driver-live-service] failed", doc.id, error instanceof Error ? error.message : String(error));
    }
  }
  return { checked: online.size, ended };
}

export const endInactiveDriverService = onSchedule(
  { schedule: "every 5 minutes", secrets: [STRIPE_SECRET_KEY, STRIPE_WEBHOOK_SECRET] },
  async () => {
    await sweepDriverLiveService();
  }
);
