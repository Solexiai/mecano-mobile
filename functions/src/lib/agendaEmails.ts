// -----------------------------------------------------------------------------
// agendaEmails.ts — courriels de la boucle automatique des réservations à
// l'avance (2026-12-08). Fonctions pures : aucun accès à la base.
//
//   - au chauffeur : « Une réservation est disponible dans votre secteur »
//     (première offre) puis « Toujours disponible » (relance). Avant
//     l'acceptation, le courriel ne donne que les villes, pas les adresses.
//   - à Movi-K, en dernier recours : personne n'a accepté à l'approche du
//     ramassage.
// -----------------------------------------------------------------------------
import { driverDashboardUrl } from "./bookingEmails";
import {
  EmailLocale,
  OutgoingEmail,
  formatEmailDateTime,
  formatEmailMoney,
  renderEmailHtml,
  renderEmailText,
} from "./transactionalEmail";

type Mission = Record<string, unknown>;

function tr(locale: EmailLocale, fr: string, en: string, es: string): string {
  return locale === "en" ? en : locale === "es" ? es : fr;
}

/** Ville d'une adresse de mission, ou chaîne vide. */
export function missionCity(address: unknown): string {
  const city = (address as { city?: unknown } | null | undefined)?.city;
  return typeof city === "string" ? city.trim() : "";
}

function route(mission: Mission): string {
  const from = missionCity(mission.pickup_address);
  const to = missionCity(mission.dropoff_address);
  return from && to ? `${from} → ${to}` : from || to;
}

function footer(locale: EmailLocale): string {
  return tr(
    locale,
    "Movi-K — vous recevez ce courriel parce que vous êtes chauffeur approuvé. Une question ? Écrivez à info@movi-k.com.",
    "Movi-K — you receive this email because you are an approved driver. A question? Write to info@movi-k.com.",
    "Movi-K — recibe este correo porque es conductor aprobado. ¿Una pregunta? Escriba a info@movi-k.com."
  );
}

/** Offre (ou relance) d'une réservation à l'avance, envoyée au chauffeur. */
export function agendaOfferEmail(params: {
  mission: Mission;
  pickupAtMs: number;
  /** Part du chauffeur en cents, si elle est connue. */
  driverOfferMinor: number | null;
  reminder: boolean;
  locale: EmailLocale;
}): Omit<OutgoingEmail, "to"> {
  const { mission, pickupAtMs, driverOfferMinor, reminder, locale } = params;
  const when = formatEmailDateTime(pickupAtMs, locale);
  const trip = route(mission);
  const title = reminder
    ? tr(locale, "Cette réservation est toujours disponible", "This booking is still available", "Esta reserva sigue disponible")
    : tr(locale, "Une réservation est disponible dans votre secteur", "A booking is available in your area", "Hay una reserva disponible en su zona");
  const rows: Array<[string, string]> = [[tr(locale, "Quand", "When", "Cuándo"), when]];
  if (trip) rows.push([tr(locale, "Trajet", "Trip", "Trayecto"), trip]);
  const content = {
    title,
    intro: tr(
      locale,
      "Un client a réservé une livraison à l'avance. Le premier chauffeur qui accepte l'obtient.",
      "A customer booked a delivery in advance. The first driver to accept gets it.",
      "Un cliente reservó una entrega con antelación. El primer conductor que acepte la obtiene."
    ),
    rows,
    highlight: driverOfferMinor !== null && driverOfferMinor > 0
      ? [[tr(locale, "Votre part", "Your share", "Su parte"), formatEmailMoney(driverOfferMinor, locale)] as [string, string]]
      : undefined,
    paragraphs: [
      tr(
        locale,
        "Ouvrez Movi-K pour voir les détails et accepter. Pas besoin d'être en service pour une réservation à l'avance.",
        "Open Movi-K to see the details and accept. You do not need to be on duty for an advance booking.",
        "Abra Movi-K para ver los detalles y aceptar. No necesita estar en servicio para una reserva anticipada."
      ),
    ],
    button: {
      label: tr(locale, "Voir la réservation", "See the booking", "Ver la reserva"),
      url: driverDashboardUrl(locale),
    },
    footer: footer(locale),
  };
  return {
    subject: trip
      ? tr(locale, `Réservation disponible : ${trip}, ${when}`, `Booking available: ${trip}, ${when}`, `Reserva disponible: ${trip}, ${when}`)
      : tr(locale, `Réservation disponible : ${when}`, `Booking available: ${when}`, `Reserva disponible: ${when}`),
    html: renderEmailHtml(content),
    text: renderEmailText(content),
    category: reminder ? "agenda_offer_reminder" : "agenda_offer",
  };
}

/** Dernier recours : aucune acceptation à l'approche du ramassage. Envoyé à Movi-K, en français. */
export function agendaAdminAlertEmail(params: {
  missionId: string;
  mission: Mission;
  pickupAtMs: number;
  offeredCount: number;
}): Omit<OutgoingEmail, "to"> {
  const { missionId, mission, pickupAtMs, offeredCount } = params;
  const when = formatEmailDateTime(pickupAtMs, "fr");
  const trip = route(mission);
  const content = {
    title: "Une réservation n'a pas encore de chauffeur",
    intro: "Le site a offert cette réservation aux chauffeurs du secteur et les a relancés, mais personne n'a encore accepté.",
    rows: [
      ["Ramassage", when],
      ...(trip ? [["Trajet", trip]] : []),
      ["Chauffeurs sollicités", String(offeredCount)],
      ["Demande", missionId],
    ] as Array<[string, string]>,
    paragraphs: [
      "La recherche continue toute seule. Si vous voulez l'aider, appelez un chauffeur du secteur ou assignez-en un dans Administration › Missions.",
    ],
    button: { label: "Ouvrir les missions", url: "https://movi-k.com/fr/admin/missions?filter=active" },
    footer: "Movi-K — alerte automatique des réservations à l'avance.",
  };
  return {
    subject: `Réservation sans chauffeur : ${trip || missionId}, ${when}`,
    html: renderEmailHtml(content),
    text: renderEmailText(content),
    category: "agenda_admin_alert",
  };
}
