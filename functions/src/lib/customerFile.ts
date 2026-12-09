// -----------------------------------------------------------------------------
// customerFile.ts — fiche client du service client (Daniel, 2026-11-10).
//
// Calculs purs (testés en unitaire) à partir des documents lus par
// getAdminCustomerFile : chiffres clés, pastilles (Nouveau / Fidèle /
// À surveiller) et mise en forme des livraisons, paiements et devis.
// Lecture seulement : rien ici ne modifie un paiement, un tarif ou une mission.
// -----------------------------------------------------------------------------

type Doc = Record<string, any>;

export type CustomerBadge = "new" | "loyal" | "watch";

export type CustomerPaymentKind =
  | "deposit"
  | "delivery"
  | "tip"
  | "late_cancellation"
  | "failed_delivery"
  | "fee";

const PAID_STATUSES = ["captured", "partially_refunded", "refunded"];

export function millisOf(value: unknown): number | null {
  if (!value) return null;
  const v = value as { toMillis?: () => number };
  if (typeof v.toMillis === "function") return v.toMillis();
  if (typeof value === "string") {
    const ms = Date.parse(value);
    return Number.isFinite(ms) ? ms : null;
  }
  return null;
}

export function isoOf(value: unknown): string | null {
  const ms = millisOf(value);
  return ms === null ? null : new Date(ms).toISOString();
}

function int(value: unknown): number {
  return Number.isSafeInteger(value) ? (value as number) : 0;
}

export function paymentKind(payment: Doc): CustomerPaymentKind {
  if (payment.purpose === "deposit") return "deposit";
  if (payment.purpose === "tip") return "tip";
  if (payment.capture_purpose === "mission_fee") {
    if (payment.fee_kind === "late_cancellation") return "late_cancellation";
    if (payment.fee_kind === "customer_failed_delivery") return "failed_delivery";
    return "fee";
  }
  return "delivery";
}

/** Paiement à surveiller : capture refusée ou abandonnée après relances. */
export function isProblemPayment(payment: Doc): boolean {
  return payment.status === "capture_failed" ||
    (payment.status === "failed" && payment.failure_code === "capture_abandoned_after_retries");
}

/** « 12 rue Principale, Granby », ou la ville seule pour un analyste. */
export function addressText(address: unknown, cityOnly: boolean): string {
  if (!address || typeof address !== "object") return "";
  const a = address as Doc;
  const city = typeof a.city === "string" ? a.city.trim() : "";
  if (cityOnly) return city;
  return [a.line1, city].filter((v) => typeof v === "string" && v.trim()).join(", ");
}

/** « ••• ••• 1234 » : un analyste voit seulement les 4 derniers chiffres. */
export function maskPhone(phone: unknown): string | null {
  if (typeof phone !== "string" || !phone.trim()) return null;
  const digits = phone.replace(/\D/g, "");
  return digits.length >= 4 ? `••• ••• ${digits.slice(-4)}` : "•••";
}

export function stripePaymentUrl(payment: Doc): string | null {
  const pi = payment.provider_payment_intent_id;
  if (typeof pi !== "string" || !pi.startsWith("pi_")) return null;
  const test = payment.stripe_environment === "test" ? "test/" : "";
  return `https://dashboard.stripe.com/${test}payments/${pi}`;
}

export interface CustomerStats {
  deliveries: number;
  completed: number;
  cancelled: number;
  active: number;
  spentMinor: number;
  tipsMinor: number;
  refundedMinor: number;
  lateCancellations: number;
  problemPayments: number;
  ratingsGiven: number;
  averageRatingGiven: number | null;
  quotesNotBooked: number;
}

/** Chiffres clés. Les livraisons de test interne ne comptent pas. */
export function summarizeCustomer(params: {
  missions: Doc[];
  payments: Doc[];
  ratings: Doc[];
  quotesNotBooked: number;
}): CustomerStats {
  const real = params.missions.filter((m) => m.assignment_mode !== "internal_test");
  const paid = params.payments.filter((p) => PAID_STATUSES.includes(p.status));
  const net = (p: Doc) => Math.max(0, int(p.amount_captured_minor) - int(p.amount_refunded_minor));
  const stars = params.ratings
    .map((r) => r.stars)
    .filter((s) => Number.isInteger(s) && s >= 1 && s <= 5) as number[];
  return {
    deliveries: real.length,
    completed: real.filter((m) => m.status === "completed").length,
    cancelled: real.filter((m) => m.status === "cancelled").length,
    active: real.filter((m) => !["completed", "cancelled", "failed", "payment_failed"].includes(m.status)).length,
    spentMinor: paid.reduce((sum, p) => sum + net(p), 0),
    tipsMinor: paid.filter((p) => paymentKind(p) === "tip").reduce((sum, p) => sum + net(p), 0),
    refundedMinor: params.payments.reduce((sum, p) => sum + int(p.amount_refunded_minor), 0),
    lateCancellations: paid.filter((p) => paymentKind(p) === "late_cancellation").length,
    problemPayments: params.payments.filter(isProblemPayment).length,
    ratingsGiven: stars.length,
    averageRatingGiven: stars.length ? Math.round((stars.reduce((a, b) => a + b, 0) / stars.length) * 10) / 10 : null,
    quotesNotBooked: params.quotesNotBooked,
  };
}

/** Pastilles : Nouveau (moins de 30 jours, au plus 1 livraison), Fidèle (3+), À surveiller. */
export function customerBadges(stats: CustomerStats, createdAtMs: number | null, nowMs = Date.now()): CustomerBadge[] {
  const badges: CustomerBadge[] = [];
  if (createdAtMs !== null && nowMs - createdAtMs < 30 * 24 * 3600_000 && stats.completed <= 1) badges.push("new");
  if (stats.completed >= 3) badges.push("loyal");
  if (stats.problemPayments > 0 || stats.lateCancellations >= 2) badges.push("watch");
  return badges;
}

function itemsText(mission: Doc): string {
  const items = mission.booking_snapshot?.load?.items;
  if (Array.isArray(items) && items.length) {
    return items
      .filter((i) => i && typeof i === "object")
      .map((i) => `${Number(i.quantity) || 1} × ${String(i.label ?? "").trim()}`)
      .join(", ");
  }
  return typeof mission.description === "string" ? mission.description.replace(/;\s*/g, ", ") : "";
}

/** Dollars (nombre fini) → cents ; null sinon. */
function cents(value: unknown): number | null {
  return typeof value === "number" && Number.isFinite(value) ? Math.round(value * 100) : null;
}

function finiteOrNull(value: unknown): number | null {
  return typeof value === "number" && Number.isFinite(value) && value >= 0 ? value : null;
}

export interface MinorRange {
  minMinor: number;
  maxMinor: number;
}

/**
 * Ventilation du prix verrouillé d'une livraison, part du chauffeur et ce
 * que Movi-K garde (Daniel, 2026-12-09 : « voir tous les détails, combien
 * ça donne de commission »). Lecture seulement, à partir du devis verrouillé
 * (`quote_breakdown`) : rien n'est recalculé avec les tarifs du jour.
 *
 * Part du chauffeur : exacte une fois la livraison acceptée
 * (`driver_offer_amount`). Avant, elle dépend du chauffeur (commission
 * standard, promotion, Founding Driver) : on donne la fourchette des offres
 * envoyées, marquée « estimée ». Si aucune offre n'est encore partie, on
 * donne la part au taux de commission standard (`standardShareMinor`,
 * calculée par l'appelant avec la version de prix du devis), aussi marquée
 * « estimée » : Daniel veut toujours voir combien le client paie, combien
 * le livreur reçoit et combien Movi-K reçoit. Commission = sous-total − part du chauffeur
 * (pricingEngine.calculateDriverCompensation). Movi-K garde la commission et
 * les frais de service, avant les frais Stripe ; les taxes ne sont pas un
 * revenu.
 */
export function missionMoney(mission: Doc, offers: Doc[] = [], standardShareMinor: number | null = null) {
  const q = mission.quote_breakdown;
  const subtotalMinor = q && typeof q === "object" ? cents(q.subtotal) : null;
  const price = subtotalMinor === null ? null : {
    baseMinor: cents(q.missionBaseValue) ?? 0,
    handlingMinor: (cents(q.handlingFeesTotal) ?? 0) + (cents(q.waitingFee) ?? 0) + (cents(q.additionalStopsFee) ?? 0),
    surchargesMinor: cents(q.surchargesTotal) ?? 0,
    discountMinor: cents(q.customerDiscountAmount) ?? 0,
    subtotalMinor,
    serviceFeeMinor: cents(q.customerServiceFee) ?? 0,
    taxMinor: cents(q.taxAmount) ?? 0,
  };

  const accepted = cents(mission.driver_offer_amount);
  const offered = offers
    .map((o) => (Number.isSafeInteger(o.driver_offer_minor) ? (o.driver_offer_minor as number) : cents(o.driver_offer_amount) ?? 0))
    .filter((v) => v > 0);
  const standard = Number.isSafeInteger(standardShareMinor) && (standardShareMinor as number) > 0
    ? (standardShareMinor as number) : null;
  // basis : d'où vient le montant (accepté, offres envoyées, taux standard).
  const driverShare: (MinorRange & { estimated: boolean; basis: "accepted" | "offers" | "standard" }) | null =
    accepted !== null && accepted > 0
      ? { minMinor: accepted, maxMinor: accepted, estimated: false, basis: "accepted" }
      : offered.length
        ? { minMinor: Math.min(...offered), maxMinor: Math.max(...offered), estimated: true, basis: "offers" }
        : standard !== null
          ? { minMinor: standard, maxMinor: standard, estimated: true, basis: "standard" }
          : null;

  // Une plus grosse part au chauffeur laisse une plus petite commission.
  const commission: MinorRange | null = price && driverShare
    ? {
        minMinor: Math.max(0, price.subtotalMinor - driverShare.maxMinor),
        maxMinor: Math.max(0, price.subtotalMinor - driverShare.minMinor),
      }
    : null;
  const platformKeeps: MinorRange | null = price && commission
    ? { minMinor: commission.minMinor + price.serviceFeeMinor, maxMinor: commission.maxMinor + price.serviceFeeMinor }
    : null;

  return {
    price,
    driverShare,
    commission,
    platformKeeps,
    offeredDrivers: new Set(offers.map((o) => o.driver_id).filter((d) => typeof d === "string" && d)).size,
  };
}

/** Instantané Firestore → JSON simple pour l'écran (dates en ISO). */
export function plainJson(value: unknown, depth = 0): unknown {
  if (value === null || value === undefined || depth > 8) return null;
  if (typeof value === "string" || typeof value === "boolean") return value;
  if (typeof value === "number") return Number.isFinite(value) ? value : null;
  if (Array.isArray(value)) return value.map((v) => plainJson(v, depth + 1));
  if (typeof value === "object") {
    if (typeof (value as { toMillis?: unknown }).toMillis === "function") return isoOf(value);
    const proto = Object.getPrototypeOf(value);
    if (proto !== Object.prototype && proto !== null) return null;
    return Object.fromEntries(
      Object.entries(value as Doc).map(([key, v]) => [key, plainJson(v, depth + 1)])
    );
  }
  return null;
}

/** Vrai tant que la part du chauffeur n'est connue ni par l'acceptation ni par une offre. */
export function needsStandardShare(mission: Doc, offers: Doc[] = []): boolean {
  const money = missionMoney(mission, offers);
  return money.driverShare === null && money.price !== null;
}

/**
 * `offers` : offres envoyées aux chauffeurs pour cette livraison (part
 * estimée tant que personne n'a accepté). `standardShareMinor` : part au taux
 * standard quand aucune offre n'est partie. Un analyste (`cityOnly`) ne reçoit
 * pas l'instantané de la réservation (accès, notes, photos).
 */
export function missionRow(
  id: string, mission: Doc, cityOnly: boolean, offers: Doc[] = [], standardShareMinor: number | null = null
) {
  const requested = mission.booking_snapshot?.load?.requested_at;
  const snapshot = mission.booking_snapshot;
  return {
    id,
    distanceKm: finiteOrNull(mission.distance_km),
    durationMinutes: finiteOrNull(mission.estimated_duration_minutes),
    vehicleCategory: typeof mission.required_vehicle_category === "string" ? mission.required_vehicle_category : null,
    ...missionMoney(mission, offers, standardShareMinor),
    bookingSnapshot: !cityOnly && snapshot && typeof snapshot === "object"
      ? (plainJson(snapshot) as Record<string, unknown>)
      : null,
    status: String(mission.status ?? ""),
    internalTest: mission.assignment_mode === "internal_test",
    createdAt: isoOf(mission.created_at),
    pickupAt: typeof requested === "string" ? requested : null,
    immediate: mission.booking_snapshot?.load?.timing_mode === "immediate",
    pickup: addressText(mission.pickup_address, cityOnly),
    dropoff: addressText(mission.dropoff_address, cityOnly),
    items: itemsText(mission),
    totalMinor: int(mission.customer_total_minor),
    depositStatus: typeof mission.deposit?.status === "string" ? mission.deposit.status : null,
    tipMinor: mission.tip?.status === "paid" ? int(mission.tip.amount_minor) : 0,
    driverName: typeof mission.driver_display_name === "string" ? mission.driver_display_name : null,
    completedAt: isoOf(mission.completed_at),
    cancelledAt: isoOf(mission.cancelled_at),
    cancellationReason: typeof mission.cancellation_reason === "string" ? mission.cancellation_reason : null,
  };
}

export function paymentRow(id: string, payment: Doc) {
  return {
    id,
    missionId: typeof payment.mission_id === "string" ? payment.mission_id : null,
    kind: paymentKind(payment),
    status: String(payment.status ?? ""),
    authorizedMinor: int(payment.amount_authorized_minor),
    capturedMinor: int(payment.amount_captured_minor),
    refundedMinor: int(payment.amount_refunded_minor),
    createdAt: isoOf(payment.created_at),
    capturedAt: isoOf(payment.captured_at),
    environment: typeof payment.stripe_environment === "string" ? payment.stripe_environment : null,
    hasReceipt: typeof payment.provider_charge_id === "string" && PAID_STATUSES.includes(payment.status),
    problem: isProblemPayment(payment),
    stripeUrl: stripePaymentUrl(payment),
  };
}

export function quoteRow(id: string, quote: Doc, cityOnly: boolean) {
  const stops = Array.isArray(quote.stops) ? quote.stops : [];
  return {
    id,
    createdAt: isoOf(quote.created_at),
    expiresAt: isoOf(quote.expires_at),
    totalMinor: int(quote.customer_total_minor),
    pickup: addressText(stops[0]?.address, cityOnly),
    dropoff: addressText(stops[stops.length - 1]?.address, cityOnly),
  };
}

/** Plus récent d'abord. */
export function byNewest<T extends { createdAt: string | null }>(rows: T[]): T[] {
  return [...rows].sort((a, b) => (b.createdAt ?? "").localeCompare(a.createdAt ?? ""));
}
