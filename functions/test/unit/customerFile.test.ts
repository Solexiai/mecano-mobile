// Fiche client du service client (Daniel, 2026-11-10) — calculs purs.
import {
  addressText,
  customerBadges,
  maskPhone,
  missionMoney,
  missionRow,
  needsStandardShare,
  paymentKind,
  paymentRow,
  plainJson,
  summarizeCustomer,
} from "../../src/lib/customerFile";

const DAY = 24 * 3600_000;

describe("customerFile", () => {
  it("type de paiement : dépôt, livraison, pourboire, frais", () => {
    expect(paymentKind({ purpose: "deposit" })).toBe("deposit");
    expect(paymentKind({ purpose: "tip" })).toBe("tip");
    expect(paymentKind({ capture_purpose: "mission_fee", fee_kind: "late_cancellation" })).toBe("late_cancellation");
    expect(paymentKind({ capture_purpose: "mission_fee", fee_kind: "customer_failed_delivery" })).toBe("failed_delivery");
    expect(paymentKind({})).toBe("delivery");
  });

  it("chiffres clés : net payé, pourboires, remboursements ; les tests internes ne comptent pas", () => {
    const stats = summarizeCustomer({
      missions: [
        { status: "completed" }, { status: "completed" }, { status: "cancelled" },
        { status: "assigned" }, { status: "completed", assignment_mode: "internal_test" },
      ],
      payments: [
        { purpose: "deposit", status: "captured", amount_captured_minor: 2500 },
        { status: "partially_refunded", amount_captured_minor: 4743, amount_refunded_minor: 1000 },
        { purpose: "tip", status: "captured", amount_captured_minor: 945 },
        { status: "authorized", amount_authorized_minor: 5000 },
        { capture_purpose: "mission_fee", fee_kind: "late_cancellation", status: "captured", amount_captured_minor: 3000 },
        { status: "capture_failed" },
      ],
      ratings: [{ stars: 5 }, { stars: 4 }, { stars: 9 }],
      quotesNotBooked: 2,
    });
    expect(stats).toEqual({
      deliveries: 4, completed: 2, cancelled: 1, active: 1,
      spentMinor: 2500 + 3743 + 945 + 3000, tipsMinor: 945, refundedMinor: 1000,
      lateCancellations: 1, problemPayments: 1, ratingsGiven: 2, averageRatingGiven: 4.5, quotesNotBooked: 2,
    });
  });

  it("pastilles : Nouveau, Fidèle, À surveiller", () => {
    const base = summarizeCustomer({ missions: [], payments: [], ratings: [], quotesNotBooked: 0 });
    const now = Date.now();
    expect(customerBadges(base, now - 5 * DAY, now)).toEqual(["new"]);
    expect(customerBadges(base, now - 90 * DAY, now)).toEqual([]);
    expect(customerBadges({ ...base, completed: 3 }, now - 90 * DAY, now)).toEqual(["loyal"]);
    expect(customerBadges({ ...base, problemPayments: 1 }, null, now)).toEqual(["watch"]);
    expect(customerBadges({ ...base, lateCancellations: 2 }, null, now)).toEqual(["watch"]);
  });

  it("un analyste voit la ville seulement et les 4 derniers chiffres du téléphone", () => {
    expect(addressText({ line1: "12 rue Principale", city: "Granby" }, false)).toBe("12 rue Principale, Granby");
    expect(addressText({ line1: "12 rue Principale", city: "Granby" }, true)).toBe("Granby");
    expect(maskPhone("(450) 555-1234")).toBe("••• ••• 1234");
    expect(maskPhone("")).toBeNull();
    const row = missionRow("m1", {
      status: "completed", customer_total_minor: 7243, pickup_address: { line1: "12 rue", city: "Granby" },
      tip: { status: "paid", amount_minor: 945 }, deposit: { status: "captured" },
      booking_snapshot: { load: { items: [{ quantity: 2, label: "Chaise" }] } },
    }, true);
    expect(row).toMatchObject({ pickup: "Granby", totalMinor: 7243, tipMinor: 945, depositStatus: "captured", items: "2 × Chaise" });
  });

  // Daniel, 2026-12-09 : « voir tous les détails, le km, le temps, combien ça
  // donne de commission, même les photos ».
  const QUOTE = {
    missionBaseValue: 60, handlingFeesTotal: 15, waitingFee: 0, additionalStopsFee: 0, surchargesTotal: 5,
    customerDiscountAmount: 0, subtotal: 80, customerServiceFee: 4, taxAmount: 12.58, customerTotal: 96.58,
  };

  it("détail d'une livraison : distance, durée, véhicule et ventilation du prix", () => {
    const row = missionRow("m2", {
      status: "searching_driver", distance_km: 12.4, estimated_duration_minutes: 18,
      required_vehicle_category: "pickup_truck", quote_breakdown: QUOTE, customer_total_minor: 9658,
    }, false);
    expect(row).toMatchObject({ distanceKm: 12.4, durationMinutes: 18, vehicleCategory: "pickup_truck" });
    expect(row.price).toEqual({
      baseMinor: 6000, handlingMinor: 1500, surchargesMinor: 500, discountMinor: 0,
      subtotalMinor: 8000, serviceFeeMinor: 400, taxMinor: 1258,
    });
    // Personne n'a reçu d'offre : part du chauffeur et commission inconnues.
    expect(row).toMatchObject({ driverShare: null, commission: null, platformKeeps: null, offeredDrivers: 0 });
    // Ancienne livraison sans devis détaillé : rien d'inventé.
    expect(missionRow("m3", { status: "completed" }, false))
      .toMatchObject({ distanceKm: null, durationMinutes: null, price: null, driverShare: null, bookingSnapshot: null });
  });

  it("part du chauffeur : exacte une fois acceptée, sinon la fourchette des offres", () => {
    const accepted = missionMoney({ quote_breakdown: QUOTE, driver_offer_amount: 64 });
    expect(accepted.driverShare).toEqual({ minMinor: 6400, maxMinor: 6400, estimated: false, basis: "accepted" });
    expect(accepted.commission).toEqual({ minMinor: 1600, maxMinor: 1600 });
    // Movi-K garde la commission et les frais de service, pas les taxes.
    expect(accepted.platformKeeps).toEqual({ minMinor: 2000, maxMinor: 2000 });

    const offered = missionMoney({ quote_breakdown: QUOTE, driver_offer_amount: 0 }, [
      { driver_id: "d1", driver_offer_minor: 6400 },
      { driver_id: "d2", driver_offer_minor: 6800 },
      { driver_id: "d2", driver_offer_minor: 6800 },
      { driver_id: "d3" },
    ]);
    expect(offered.driverShare).toEqual({ minMinor: 6400, maxMinor: 6800, estimated: true, basis: "offers" });
    // Une plus grosse part au chauffeur laisse une plus petite commission.
    expect(offered.commission).toEqual({ minMinor: 1200, maxMinor: 1600 });
    expect(offered.platformKeeps).toEqual({ minMinor: 1600, maxMinor: 2000 });
    expect(offered.offeredDrivers).toBe(3);
    // La commission n'est jamais négative.
    expect(missionMoney({ quote_breakdown: QUOTE, driver_offer_amount: 90 }).commission)
      .toEqual({ minMinor: 0, maxMinor: 0 });
  });

  // Daniel, 2026-12-09 : « il manque combien le client paie, combien le
  // livreur reçoit et combien Movi-K reçoit », même avant la première offre.
  it("aucune offre encore partie : part du chauffeur au taux standard, marquée estimée", () => {
    const waiting = missionMoney({ quote_breakdown: QUOTE, driver_offer_amount: 0 }, [], 6400);
    expect(waiting.driverShare).toEqual({ minMinor: 6400, maxMinor: 6400, estimated: true, basis: "standard" });
    expect(waiting.commission).toEqual({ minMinor: 1600, maxMinor: 1600 });
    expect(waiting.platformKeeps).toEqual({ minMinor: 2000, maxMinor: 2000 });
    // Une offre envoyée ou une acceptation passe avant le taux standard.
    expect(missionMoney({ quote_breakdown: QUOTE }, [{ driver_id: "d1", driver_offer_minor: 6800 }], 6400).driverShare)
      .toMatchObject({ minMinor: 6800, basis: "offers" });
    expect(missionMoney({ quote_breakdown: QUOTE, driver_offer_amount: 70 }, [], 6400).driverShare)
      .toMatchObject({ minMinor: 7000, estimated: false, basis: "accepted" });
    // Taux standard inconnu : aucun montant inventé.
    expect(missionMoney({ quote_breakdown: QUOTE }, [], null).driverShare).toBeNull();
    expect(needsStandardShare({ quote_breakdown: QUOTE })).toBe(true);
    expect(needsStandardShare({ quote_breakdown: QUOTE, driver_offer_amount: 64 })).toBe(false);
    expect(needsStandardShare({ status: "completed" })).toBe(false);
    expect(missionRow("m5", { quote_breakdown: QUOTE }, false, [], 6400).driverShare)
      .toMatchObject({ basis: "standard" });
  });

  it("réservation et photos : pour un admin seulement, en JSON simple", () => {
    const stamp = { toMillis: () => Date.UTC(2026, 11, 9, 19, 43) };
    const mission = {
      status: "searching_driver",
      booking_snapshot: {
        vehicle_assessment: "driver_judgement",
        load: { items: [{ quantity: 1, label: "Miroir", photos: ["booking_photos/c1/d1/i1/0.jpg"], weight_kg: null }], saved_at: stamp },
      },
    };
    const admin = missionRow("m4", mission, false);
    expect(admin.bookingSnapshot).toEqual({
      vehicle_assessment: "driver_judgement",
      load: {
        items: [{ quantity: 1, label: "Miroir", photos: ["booking_photos/c1/d1/i1/0.jpg"], weight_kg: null }],
        saved_at: "2026-12-09T19:43:00.000Z",
      },
    });
    expect(missionRow("m4", mission, true).bookingSnapshot).toBeNull();
    expect(plainJson({ a: Number.NaN, b: [1, "x", true], c: new Map() })).toEqual({ a: null, b: [1, "x", true], c: null });
  });

  it("paiement : lien Stripe (test ou réel) et reçu seulement si encaissé", () => {
    expect(paymentRow("p1", { status: "captured", provider_charge_id: "ch_1", provider_payment_intent_id: "pi_1", stripe_environment: "live" }))
      .toMatchObject({ hasReceipt: true, stripeUrl: "https://dashboard.stripe.com/payments/pi_1" });
    expect(paymentRow("p2", { status: "authorized", provider_payment_intent_id: "pi_2", stripe_environment: "test" }))
      .toMatchObject({ hasReceipt: false, stripeUrl: "https://dashboard.stripe.com/test/payments/pi_2" });
  });
});
