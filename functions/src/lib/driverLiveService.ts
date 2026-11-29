// -----------------------------------------------------------------------------
// driverLiveService.ts — « en service » veut dire connecté en direct
// (2026-11-28, demande de Daniel).
//
// Avant : un chauffeur qui appuyait sur GO restait « en service » pour
// toujours, application fermée comprise, et un chauffeur approuvé sans
// documents validés ou sans versements pouvait aussi appuyer sur GO. Le
// tableau Admin affichait « 9 en service » avec 0 application ouverte.
//
// Deux règles pures, lues par le balayage `endInactiveDriverService` :
//   1. inscription terminée = dossier approuvé + documents validés +
//      versements prêts (seulement quand Stripe est en mode réel, comme
//      `acceptDelivery`) ;
//   2. connecté en direct = un signal de l'application depuis moins de
//      `LIVE_SIGNAL_MAX_AGE_MS` (battement de présence, position GPS, ou
//      l'appui sur GO lui-même).
// Un chauffeur « en mission » n'est jamais touché ici.
// -----------------------------------------------------------------------------
import { isDriverPayoutReady } from "./stripeAccounts";
import type { StripeEnvironment } from "./stripeEnvironment";
import { DriverOnlineStatuses, DriverStatuses } from "./types";

/** Silence au-delà duquel le chauffeur n'est plus « en service » (décision du 19 nov. : 15 min). */
export const LIVE_SIGNAL_MAX_AGE_MS = 15 * 60_000;

export type RegistrationGap = "not_approved" | "documents" | "payouts";
export type ServiceEndReason = "registration_incomplete" | "no_live_signal";

type DriverFields = Record<string, unknown> | null | undefined;

/** Ce qui manque à l'inscription pour passer en service, ou null. */
export function registrationGap(driver: DriverFields, environment: StripeEnvironment): RegistrationGap | null {
  if (driver?.status !== DriverStatuses.APPROVED) return "not_approved";
  if (driver.documents_all_valid !== true) return "documents";
  if (
    environment === "live" &&
    !isDriverPayoutReady(driver as Parameters<typeof isDriverPayoutReady>[0], "live")
  ) return "payouts";
  return null;
}

/**
 * Pourquoi ce chauffeur « en service » doit repasser hors service, ou null
 * s'il reste en service. `lastSignalMs` = signal le plus récent connu
 * (null = aucun).
 */
export function serviceEndReason(params: {
  driver: DriverFields;
  lastSignalMs: number | null;
  nowMs: number;
  environment: StripeEnvironment;
}): ServiceEndReason | null {
  const { driver, lastSignalMs, nowMs, environment } = params;
  if (driver?.online_status !== DriverOnlineStatuses.ONLINE) return null;
  if (registrationGap(driver, environment)) return "registration_incomplete";
  if (lastSignalMs === null || nowMs - lastSignalMs > LIVE_SIGNAL_MAX_AGE_MS) return "no_live_signal";
  return null;
}

/** Le plus récent des signaux fournis (les valeurs absentes sont ignorées). */
export function latestSignalMs(...signals: Array<number | null | undefined>): number | null {
  let latest: number | null = null;
  for (const s of signals) {
    if (typeof s === "number" && Number.isFinite(s) && (latest === null || s > latest)) latest = s;
  }
  return latest;
}

export type ServiceEndedLocale = "fr" | "en" | "es";

/** Texte de la notification poussée envoyée au chauffeur remis hors service. */
export function serviceEndedPushCopy(
  reason: ServiceEndReason,
  locale: ServiceEndedLocale
): { title: string; body: string } {
  const title = { fr: "Vous êtes hors service", en: "You are off duty", es: "Está fuera de servicio" }[locale];
  const body = reason === "no_live_signal"
    ? {
      fr: "Movi-K ne recevait plus de signal de votre application. Ouvrez Movi-K et appuyez sur GO pour recevoir des demandes.",
      en: "Movi-K stopped receiving a signal from your app. Open Movi-K and press GO to receive requests.",
      es: "Movi-K dejó de recibir señal de su aplicación. Abra Movi-K y pulse GO para recibir solicitudes.",
    }[locale]
    : {
      fr: "Votre inscription n’est pas terminée. Ouvrez Movi-K pour voir ce qu’il reste à faire.",
      en: "Your registration is not complete. Open Movi-K to see what is left to do.",
      es: "Su inscripción no está completa. Abra Movi-K para ver lo que falta.",
    }[locale];
  return { title, body };
}
