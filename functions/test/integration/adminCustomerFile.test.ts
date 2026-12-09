// -----------------------------------------------------------------------------
// Fiche client du service client (Daniel, 2026-11-10, phase 1).
// -----------------------------------------------------------------------------
import {
  addCustomerNote,
  getAdminCustomerFile,
  resendCustomerEmail,
  setCustomerNotePinned,
} from "../../src/functions/adminCustomerFile";
import { admin, db } from "../../src/lib/admin";
import { EmailSender, OutgoingEmail, setEmailSenderForTesting } from "../../src/lib/transactionalEmail";
import { setPaymentProviderForTesting } from "../../src/payment/paymentProviderFactory";
import { FakePaymentProvider } from "../testUtils/fakePaymentProvider";

const call = (data: unknown, uid = "cf_admin", roles = ["admin"]) =>
  ({ data, auth: { uid, token: { roles, role: roles[0] } }, rawRequest: {}, acceptsStreaming: false } as any);

const MISSION = "cf_mission_001";
let customer = "";

class FakeSender implements EmailSender {
  sent: Array<{ email: OutgoingEmail; key: string }> = [];
  async send(email: OutgoingEmail, key: string) {
    this.sent.push({ email, key });
    return { id: `re_fake_${this.sent.length}` };
  }
}
let sender: FakeSender;

beforeAll(async () => {
  customer = (await admin.auth().createUser({ email: "cf.client@example.test", password: "synthetic-password", emailVerified: true })).uid;
});
afterAll(async () => {
  await admin.auth().deleteUser(customer).catch(() => undefined);
});

beforeEach(async () => {
  sender = new FakeSender();
  setEmailSenderForTesting(sender);
  setPaymentProviderForTesting(new FakePaymentProvider());
  const now = admin.firestore.Timestamp.now();
  await db.doc(`users/${customer}`).set({ full_name: "Marie Tremblay", booking_contacts: { pickup_phone: "450 555-1234" } });
  await db.doc(`delivery_requests/${MISSION}`).set({
    customer_id: customer, customer_display_name: "Marie Tremblay", status: "completed", assignment_mode: "standard",
    customer_total_minor: 7243, deposit: { amount_minor: 2500, status: "captured" },
    pickup_address: { line1: "12 rue Principale", city: "Granby" }, dropoff_address: { line1: "45 boul. Leclerc", city: "Granby" },
    booking_snapshot: { load: { timing_mode: "scheduled", requested_at: "2026-11-12T19:00:00.000Z", items: [{ quantity: 1, label: "Divan" }] } },
    driver_display_name: "Marc Caron", created_at: now, completed_at: now,
  });
  await db.doc(`delivery_requests/${MISSION}/private/booking`).set({
    customer_email: "cf.client@example.test",
    consent: { terms_version: "V-2026-10", accepted_at: now, locale: "fr" },
    marketing_preference: { opt_in: true },
  });
  await db.doc("payments/cf_pay_deposit").set({
    customer_id: customer, mission_id: MISSION, purpose: "deposit", status: "captured", amount_captured_minor: 2500,
    amount_refunded_minor: 0, provider_charge_id: "ch_cf_deposit", provider_payment_intent_id: "pi_cf_deposit",
    stripe_environment: "test", created_at: now, captured_at: now,
  });
  await db.doc("payments/cf_pay_balance").set({
    customer_id: customer, mission_id: MISSION, status: "capture_failed", amount_authorized_minor: 4743,
    amount_captured_minor: 0, amount_refunded_minor: 0, stripe_environment: "test", created_at: now,
  });
  await db.doc("delivery_quotes/cf_quote_open").set({
    customer_id: customer, is_consumed: false, customer_total_minor: 9900, created_at: now, expires_at: now,
    stops: [{ address: { line1: "1 rue A", city: "Bromont" } }, { address: { line1: "2 rue B", city: "Granby" } }],
  });
  await db.doc("ratings/cf_rating").set({ mission_id: MISSION, rater_id: customer, rater_role: "customer", stars: 5 });
});

afterEach(async () => {
  setEmailSenderForTesting(null);
  setPaymentProviderForTesting(null);
  await db.recursiveDelete(db.doc(`delivery_requests/${MISSION}`));
  for (const path of ["payments/cf_pay_deposit", "payments/cf_pay_balance", "delivery_quotes/cf_quote_open", "ratings/cf_rating", `users/${customer}`]) {
    await db.doc(path).delete();
  }
  for (const name of ["customer_notes", "email_log"]) {
    const rows = await db.collection(name).where("user_id", "==", customer).get();
    for (const r of rows.docs) await r.ref.delete();
  }
});

it("admin : fiche complète — compte, chiffres, pastilles, livraisons, paiements, conditions", async () => {
  const file = await getAdminCustomerFile.run(call({ userId: customer }));
  expect(file).toMatchObject({ canAct: true, masked: false });
  expect(file.account).toMatchObject({
    fullName: "Marie Tremblay", email: "cf.client@example.test", emailVerified: true,
    phone: "450 555-1234", locale: "fr", cardOnFile: false,
  });
  expect(file.stats).toMatchObject({ deliveries: 1, completed: 1, spentMinor: 2500, problemPayments: 1, quotesNotBooked: 1, averageRatingGiven: 5 });
  expect(file.badges).toEqual(expect.arrayContaining(["new", "watch"]));
  expect(file.missions[0]).toMatchObject({ id: MISSION, pickup: "12 rue Principale, Granby", driverName: "Marc Caron" });
  expect(file.quotes[0]).toMatchObject({ id: "cf_quote_open", totalMinor: 9900, pickup: "1 rue A, Bromont" });
  expect(file.payments.map((p: any) => p.kind).sort()).toEqual(["delivery", "deposit"]);
  expect(file.consents[0]).toMatchObject({ termsVersion: "V-2026-10", marketing: true });

  // Loi 25 : chaque consultation est journalisée.
  const views = await db.collection("audit_logs").where("target_id", "==", customer)
    .where("action", "==", "customer_file_viewed").get();
  expect(views.size).toBeGreaterThanOrEqual(1);
});

// Daniel, 2026-12-09 : la fiche montre le km, la durée, la ventilation du
// prix, la part du chauffeur, la commission et la réservation avec ses photos.
it("admin : détail d'une livraison en recherche, part du chauffeur lue sur les offres", async () => {
  await db.doc(`delivery_requests/${MISSION}`).update({
    status: "offered", completed_at: null, driver_display_name: null, driver_offer_amount: 0,
    distance_km: 12.4, estimated_duration_minutes: 18, required_vehicle_category: "pickup_truck",
    quote_breakdown: {
      missionBaseValue: 60, handlingFeesTotal: 15, waitingFee: 0, additionalStopsFee: 0, surchargesTotal: 0,
      customerDiscountAmount: 0, subtotal: 75, customerServiceFee: 4, taxAmount: 11.83, customerTotal: 90.83,
    },
    booking_snapshot: {
      vehicle_assessment: "driver_judgement",
      load: {
        timing_mode: "scheduled", requested_at: "2026-11-12T19:00:00.000Z",
        items: [{ quantity: 1, label: "Divan", photos: [`booking_photos/${customer}/draft1/item1/0.jpg`] }],
      },
    },
  });
  await db.doc("delivery_offers/cf_offer_1").set({ mission_id: MISSION, driver_id: "cf_driver_1", status: "pending", driver_offer_minor: 6000 });
  await db.doc("delivery_offers/cf_offer_2").set({ mission_id: MISSION, driver_id: "cf_driver_2", status: "pending", driver_offer_minor: 6375 });
  try {
    const file = await getAdminCustomerFile.run(call({ userId: customer }));
    expect(file.missions[0]).toMatchObject({
      distanceKm: 12.4, durationMinutes: 18, vehicleCategory: "pickup_truck", offeredDrivers: 2,
      price: { baseMinor: 6000, handlingMinor: 1500, subtotalMinor: 7500, serviceFeeMinor: 400, taxMinor: 1183 },
      driverShare: { minMinor: 6000, maxMinor: 6375, estimated: true },
      commission: { minMinor: 1125, maxMinor: 1500 },
      platformKeeps: { minMinor: 1525, maxMinor: 1900 },
    });
    expect(file.missions[0].bookingSnapshot).toMatchObject({
      vehicle_assessment: "driver_judgement",
      load: { items: [{ quantity: 1, label: "Divan", photos: [`booking_photos/${customer}/draft1/item1/0.jpg`] }] },
    });

    // Un analyste voit les chiffres, pas le détail de la réservation.
    const masked = await getAdminCustomerFile.run(call({ userId: customer }, "cf_analyst", ["analyst"]));
    expect(masked.missions[0]).toMatchObject({ distanceKm: 12.4, bookingSnapshot: null });
  } finally {
    await db.doc("delivery_offers/cf_offer_1").delete();
    await db.doc("delivery_offers/cf_offer_2").delete();
  }
});

// Daniel, 2026-12-09 : la fiche dit toujours combien le client paie, combien
// le livreur reçoit et combien Movi-K reçoit, même avant la première offre.
it("admin : aucune offre encore partie, part du chauffeur au taux de commission standard", async () => {
  await db.doc("pricing_versions/cf_pricing_v1").set({
    commission: { standard_commission_rate: 0.2, minimum_platform_commission: 5, maximum_effective_commission_rate: 0.35 },
  });
  await db.doc(`delivery_requests/${MISSION}`).update({
    status: "searching_driver", completed_at: null, driver_display_name: null, driver_offer_amount: 0,
    pricing_version: "cf_pricing_v1", customer_total_minor: 9232,
    quote_breakdown: {
      missionBaseValue: 32.32, handlingFeesTotal: 60, waitingFee: 0, additionalStopsFee: 0, surchargesTotal: 0,
      customerDiscountAmount: 0, subtotal: 92.32, customerServiceFee: 0, taxAmount: 0, customerTotal: 92.32,
    },
  });
  try {
    const file = await getAdminCustomerFile.run(call({ userId: customer }));
    // 92,32 $ × 20 % = 18,46 $ de commission ; le livreur reçoit 73,86 $.
    expect(file.missions[0]).toMatchObject({
      totalMinor: 9232, offeredDrivers: 0,
      driverShare: { minMinor: 7386, maxMinor: 7386, estimated: true, basis: "standard" },
      commission: { minMinor: 1846, maxMinor: 1846 },
      platformKeeps: { minMinor: 1846, maxMinor: 1846 },
    });

    // Version de prix introuvable : aucun montant inventé.
    await db.doc(`delivery_requests/${MISSION}`).update({ pricing_version: "cf_pricing_missing" });
    const unknown = await getAdminCustomerFile.run(call({ userId: customer }));
    expect(unknown.missions[0]).toMatchObject({ driverShare: null, commission: null, platformKeeps: null });
  } finally {
    await db.doc("pricing_versions/cf_pricing_v1").delete();
  }
});

it("analyste : ville seulement, téléphone masqué, aucune action", async () => {
  const file = await getAdminCustomerFile.run(call({ userId: customer }, "cf_analyst", ["analyst"]));
  expect(file).toMatchObject({ canAct: false, masked: true });
  expect(file.account.phone).toBe("••• ••• 1234");
  expect(file.missions[0].pickup).toBe("Granby");
  await expect(addCustomerNote.run(call({ userId: customer, text: "x" }, "cf_analyst", ["analyst"])))
    .rejects.toMatchObject({ code: "permission-denied" });
});

it("un client ne peut pas lire une fiche", async () => {
  await expect(getAdminCustomerFile.run(call({ userId: customer }, customer, ["customer"])))
    .rejects.toMatchObject({ code: "permission-denied" });
});

it("notes internes : ajout, épinglage, ordre (épinglées d'abord)", async () => {
  const first = await addCustomerNote.run(call({ userId: customer, text: "Préfère être appelé" }));
  await addCustomerNote.run(call({ userId: customer, text: "Deuxième note" }));
  await setCustomerNotePinned.run(call({ noteId: first.id, pinned: true }));
  const file = await getAdminCustomerFile.run(call({ userId: customer }));
  expect(file.notes.map((n: any) => [n.text, n.pinned])).toEqual([["Préfère être appelé", true], ["Deuxième note", false]]);
  expect(file.staffActions.map((a: any) => a.action)).toEqual(expect.arrayContaining(["customer_note_added", "customer_note_pinned"]));
  await expect(addCustomerNote.run(call({ userId: customer, text: "   " }))).rejects.toMatchObject({ code: "invalid-argument" });
});

it("renvoyer la confirmation et le reçu", async () => {
  const confirmation = await resendCustomerEmail.run(call({ userId: customer, kind: "booking_confirmed", missionId: MISSION }));
  expect(confirmation).toEqual({ outcome: "sent" });
  const receipt = await resendCustomerEmail.run(call({ userId: customer, kind: "payment_receipt", paymentId: "cf_pay_deposit" }));
  expect(receipt).toEqual({ outcome: "sent" });
  expect(sender.sent.map((s) => s.email.category)).toEqual(["booking_confirmed", "payment_receipt"]);
  expect(sender.sent[1].email.text).toContain("https://pay.stripe.test/receipts/ch_cf_deposit");
  expect(sender.sent[1].email.to).toBe("cf.client@example.test");
  // Paiement jamais encaissé : pas de reçu.
  await expect(resendCustomerEmail.run(call({ userId: customer, kind: "payment_receipt", paymentId: "cf_pay_balance" })))
    .rejects.toMatchObject({ code: "failed-precondition" });
  // Paiement d'un autre client : refusé.
  await expect(resendCustomerEmail.run(call({ userId: "someone_else", kind: "payment_receipt", paymentId: "cf_pay_deposit" })))
    .rejects.toMatchObject({ code: "permission-denied" });
});
