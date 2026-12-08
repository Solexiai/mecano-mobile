// -----------------------------------------------------------------------------
// agendaDispatch.ts — réservations à l'avance offertes selon l'agenda
// (décision de Daniel, 2026-11-28 ; règle A du 2026-11-19).
//
// Deux chemins coexistent :
//   - en direct : une demande pour bientôt part aux chauffeurs EN SERVICE
//     (dispatchMissionToDrivers.ts, inchangé) ;
//   - à l'avance : une réservation dont le ramassage est dans au moins
//     `advance_minutes` part à tous les chauffeurs approuvés du rayon, en
//     service ou non, sauf ceux qui ont une réservation ou un blocage à cette
//     heure dans leur agenda.
//
// Interrupteur : `system_config/agenda_dispatch`, écrit seulement par la
// fonction admin `adminAgendaDispatch`. FERMÉ PAR DÉFAUT et en cas de doute :
// document absent, illisible ou invalide = `off`, donc l'envoi direct seul,
// exactement comme avant ce fichier.
//
// Ce fichier ne contient que des règles pures (aucune lecture de la base) :
// elles sont testées sans émulateur.
// -----------------------------------------------------------------------------

export const AGENDA_DISPATCH_DOC = "system_config/agenda_dispatch";

/** Valeur de `dispatch_mode` posée sur une mission envoyée par l'agenda. */
export const AGENDA_DISPATCH_MODE = "agenda";
/**
 * Version des règles de réservation par l'agenda. Elle est inscrite dans le
 * créneau confirmé par le chauffeur (`scheduling.policy_version`) : une
 * mission la porte tant qu'elle vit, même si l'interrupteur est refermé.
 */
export const AGENDA_POLICY_VERSION = "MOVIK-AGENDA-20261128-001";
/** Un chauffeur peut partir vers le ramassage jusqu'à ce temps avant le début de son créneau. */
export const AGENDA_START_LEAD_MS = 2 * 60 * 60_000;
/**
 * Livraison en direct acceptée par un chauffeur qui a des réservations : on
 * suppose qu'elle l'occupe du moment présent jusqu'au ramassage, plus le
 * trajet, plus cette marge (chargement et déchargement).
 */
export const DIRECT_MISSION_HANDLING_MS = 60 * 60_000;
/** Durée supposée d'une livraison en direct dont le trajet est inconnu. */
export const DIRECT_MISSION_UNKNOWN_MS = 3 * 60 * 60_000;

/** `off` : fermé. `pilot` : comptes testeurs seulement. `all` : tout le monde. */
export type AgendaDispatchMode = "off" | "pilot" | "all";

export interface AgendaDispatchSettings {
  mode: AgendaDispatchMode;
  /** Une réservation est « à l'avance » si le ramassage est dans au moins ce nombre de minutes. */
  advance_minutes: number;
  /** Personne n'a accepté après ce délai : la demande apparaît en alerte dans l'administration. */
  admin_alert_minutes: number;
  /** Le client est avisé au plus tard ce nombre de minutes avant le ramassage. */
  customer_notice_minutes: number;
}

export const DEFAULT_AGENDA_DISPATCH: Readonly<AgendaDispatchSettings> = Object.freeze({
  mode: "off",
  advance_minutes: 120,
  admin_alert_minutes: 120,
  customer_notice_minutes: 24 * 60,
});

/** Bornes des réglages (minutes). */
export const AGENDA_DISPATCH_LIMITS = Object.freeze({
  advance_minutes: [60, 24 * 60],
  admin_alert_minutes: [15, 24 * 60],
  customer_notice_minutes: [60, 72 * 60],
} as const);

/** Une offre à l'avance reste ouverte au moins ce temps, et se ferme au plus tard ce temps avant le ramassage. */
export const AGENDA_OFFER_MIN_OPEN_MS = 60 * 60_000;
export const AGENDA_OFFER_CLOSE_BEFORE_PICKUP_MS = 60 * 60_000;
/** Sans aucun chauffeur admissible, la recherche est retentée à cet intervalle. */
export const AGENDA_SEARCH_RETRY_MS = 30 * 60_000;
/** Offres par ronde (l'envoi direct en fait 15 ; une réservation à l'avance vise plus large). */
export const AGENDA_MAX_CANDIDATES = 25;

const MODES: AgendaDispatchMode[] = ["off", "pilot", "all"];

function minutes(
  raw: unknown,
  key: keyof typeof AGENDA_DISPATCH_LIMITS,
  label: string,
  errors: string[]
): number {
  const [min, max] = AGENDA_DISPATCH_LIMITS[key];
  if (typeof raw !== "number" || !Number.isSafeInteger(raw) || raw < min || raw > max) {
    errors.push(`${label} : entre ${min} et ${max} minutes.`);
    return DEFAULT_AGENDA_DISPATCH[key];
  }
  return raw;
}

/** Valide des réglages saisis par l'admin ; chaque refus est ajouté à `errors`. */
export function parseAgendaDispatch(raw: unknown, errors: string[]): AgendaDispatchSettings {
  const r = (raw && typeof raw === "object" && !Array.isArray(raw) ? raw : {}) as Record<string, unknown>;
  const mode = MODES.includes(r.mode as AgendaDispatchMode) ? (r.mode as AgendaDispatchMode) : null;
  if (!mode) errors.push("Mode : fermé, testeurs ou tous.");
  return {
    mode: mode ?? "off",
    advance_minutes: minutes(r.advance_minutes, "advance_minutes", "Réservation à l'avance", errors),
    admin_alert_minutes: minutes(r.admin_alert_minutes, "admin_alert_minutes", "Alerte dans l'administration", errors),
    customer_notice_minutes: minutes(r.customer_notice_minutes, "customer_notice_minutes", "Avis au client", errors),
  };
}

/**
 * Réglages en vigueur à partir du document enregistré. FAIL CLOSED : absent
 * ou invalide (même sur un seul champ) = fermé, valeurs par défaut.
 */
export function readAgendaDispatch(raw: unknown): AgendaDispatchSettings {
  if (!raw) return { ...DEFAULT_AGENDA_DISPATCH };
  const errors: string[] = [];
  const parsed = parseAgendaDispatch(raw, errors);
  return errors.length ? { ...DEFAULT_AGENDA_DISPATCH } : parsed;
}

/** Le ramassage est-il assez loin pour une offre « à l'avance » ? Sans heure demandée : non. */
export function isAdvanceBooking(
  pickupAtMs: number | null,
  nowMs: number,
  settings: Pick<AgendaDispatchSettings, "advance_minutes">
): boolean {
  return typeof pickupAtMs === "number" && Number.isFinite(pickupAtMs) &&
    pickupAtMs - nowMs >= settings.advance_minutes * 60_000;
}

/**
 * L'aiguillage : cette demande part-elle par l'agenda ?
 *   - interrupteur fermé : jamais ;
 *   - mode testeurs : seulement si le client est un compte testeur ;
 *   - dans tous les cas, seulement une réservation à l'avance.
 */
export function usesAgendaDispatch(input: {
  settings: AgendaDispatchSettings;
  pickupAtMs: number | null;
  nowMs: number;
  customerIsPilot: boolean;
}): boolean {
  const { settings } = input;
  if (settings.mode === "off") return false;
  if (settings.mode === "pilot" && !input.customerIsPilot) return false;
  return isAdvanceBooking(input.pickupAtMs, input.nowMs, settings);
}

/**
 * L'heure du dernier recours : `customer_notice_minutes` avant le ramassage,
 * mais jamais moins d'une heure après maintenant, et jamais à moins d'une
 * heure du ramassage. Depuis le 2026-12-08, c'est le moment où Movi-K est
 * alerté si personne n'a accepté (les offres, elles, restent ouvertes jusqu'à
 * `agendaSearchCloseAt`). Retourne null si le ramassage est trop proche :
 * l'appelant laisse alors la demande à l'envoi direct.
 */
export function agendaOfferUntil(
  pickupAtMs: number,
  nowMs: number,
  settings: Pick<AgendaDispatchSettings, "customer_notice_minutes">
): number | null {
  const latest = pickupAtMs - AGENDA_OFFER_CLOSE_BEFORE_PICKUP_MS;
  const earliest = nowMs + AGENDA_OFFER_MIN_OPEN_MS;
  if (!Number.isFinite(pickupAtMs) || latest < earliest) return null;
  const wanted = pickupAtMs - settings.customer_notice_minutes * 60_000;
  return Math.min(latest, Math.max(earliest, wanted));
}

// --- Boucle automatique (2026-12-08, Daniel : « que le site se gère sans que
// j'intervienne ») ---------------------------------------------------------
// Tant qu'une réservation à l'avance n'a pas de chauffeur, la recherche
// repasse toute seule (AGENDA_SEARCH_RETRY_MS) : elle offre la demande aux
// chauffeurs devenus admissibles, relance ceux qui n'ont pas répondu, et
// n'alerte Movi-K qu'en dernier recours. Les offres restent ouvertes jusqu'à
// ce que la réservation ne soit plus « à l'avance » ; l'envoi direct (aux
// chauffeurs en service) prend alors le relais tout seul.

/** Sous ce temps restant avant la fermeture, la demande part tout de suite en direct. */
export const AGENDA_MIN_OPEN_MS = 10 * 60_000;
/** Un chauffeur qui n'a pas répondu est relancé au plus à cet intervalle… */
export const AGENDA_REMINDER_INTERVAL_MS = 12 * 60 * 60_000;
/** …et au plus ce nombre de fois par réservation. */
export const AGENDA_MAX_REMINDERS = 4;
/** Les relances partent seulement entre ces heures (heure du Québec). */
export const AGENDA_REMINDER_HOURS = Object.freeze({ from: 8, to: 21 });

/**
 * Jusqu'à quand les offres à l'avance restent ouvertes : jusqu'au moment où
 * le ramassage est à `advance_minutes`. Retourne null si ce moment est trop
 * proche : l'appelant laisse la demande à l'envoi direct.
 */
export function agendaSearchCloseAt(
  pickupAtMs: number,
  nowMs: number,
  settings: Pick<AgendaDispatchSettings, "advance_minutes">
): number | null {
  if (!Number.isFinite(pickupAtMs)) return null;
  const closeAt = pickupAtMs - settings.advance_minutes * 60_000;
  return closeAt - nowMs >= AGENDA_MIN_OPEN_MS ? closeAt : null;
}

/** Heure locale du Québec (0-23). */
export function quebecHour(nowMs: number): number {
  const hour = new Intl.DateTimeFormat("en-CA", {
    timeZone: "America/Toronto", hour: "2-digit", hourCycle: "h23",
  }).formatToParts(nowMs).find((p) => p.type === "hour")?.value;
  return Number(hour ?? "0");
}

/** Faut-il relancer maintenant les chauffeurs qui n'ont pas répondu ? */
export function agendaReminderDue(input: {
  nowMs: number;
  /** Dernier avis envoyé pour cette réservation (offre ou relance). */
  lastNoticeMs: number | null;
  pendingCount: number;
}): boolean {
  if (input.pendingCount <= 0 || input.lastNoticeMs === null) return false;
  const hour = quebecHour(input.nowMs);
  if (hour < AGENDA_REMINDER_HOURS.from || hour >= AGENDA_REMINDER_HOURS.to) return false;
  return input.nowMs - input.lastNoticeMs >= AGENDA_REMINDER_INTERVAL_MS;
}

/** Dernier recours : personne n'a accepté à l'heure d'alerte, et Movi-K n'a pas encore été avisé. */
export function agendaAlertDue(input: { nowMs: number; alertAtMs: number | null; alreadyAlerted: boolean }): boolean {
  return !input.alreadyAlerted && input.alertAtMs !== null && input.nowMs >= input.alertAtMs;
}

export interface AgendaSlot { start: string; end: string }

function overlaps(a: AgendaSlot, b: AgendaSlot): boolean {
  const as = Date.parse(a.start), ae = Date.parse(a.end), bs = Date.parse(b.start), be = Date.parse(b.end);
  return [as, ae, bs, be].every(Number.isFinite) && as < be && bs < ae;
}

/**
 * Règle A (Daniel, 2026-11-19) : un chauffeur reçoit l'offre par défaut, sauf
 * s'il s'est bloqué ou s'il a déjà une réservation à cette heure. Les
 * disponibilités inscrites (`windows`) ne sont pas exigées.
 */
export function agendaHasConflict(
  slot: AgendaSlot,
  blocked: readonly AgendaSlot[],
  reservations: readonly AgendaSlot[]
): boolean {
  return blocked.some((b) => overlaps(slot, b)) || reservations.some((r) => overlaps(slot, r));
}

/**
 * Créneau supposé d'une livraison EN DIRECT (sans créneau confirmé), pour la
 * comparer aux réservations de l'agenda du chauffeur : de maintenant jusqu'à
 * la fin estimée.
 */
export function directMissionWindow(
  mission: { estimated_duration_minutes?: unknown },
  requestedAt: string | null,
  nowMs: number
): AgendaSlot {
  const requested = requestedAt ? Date.parse(requestedAt) : NaN;
  const pickup = Number.isFinite(requested) ? Math.max(nowMs, requested) : nowMs;
  const route = mission.estimated_duration_minutes;
  const end = typeof route === "number" && Number.isFinite(route) && route > 0
    ? pickup + route * 60_000 + DIRECT_MISSION_HANDLING_MS
    : pickup + DIRECT_MISSION_UNKNOWN_MS;
  return { start: new Date(nowMs).toISOString(), end: new Date(end).toISOString() };
}
