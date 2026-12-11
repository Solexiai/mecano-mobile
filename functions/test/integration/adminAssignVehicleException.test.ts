// Exception véhicule à l'assignation manuelle (Daniel, 2026-12-11) : un admin
// assigne un chauffeur dont le véhicule inscrit ne correspond pas à la
// demande, parce qu'il fera la livraison avec un autre véhicule (camionnette
// louée). Firestore Emulator réel ; FakePaymentProvider ; aucun provider externe.
import type { CallableRequest, Request } from "firebase-functions/v2/https";
import type { DecodedIdToken } from "firebase-admin/auth";
import { db } from "../../src/lib/admin";
import { adminAssignDelivery } from "../../src/functions/adminAssignDelivery";
import { setPaymentProviderForTesting } from "../../src/payment/paymentProviderFactory";
import { FakePaymentProvider, buildFakePaymentProfile } from "../testUtils/fakePaymentProvider";
import { seedOfficialLegacyQuote } from "../testUtils/officialQuoteFixture";
import { seedDefaultRuntimeFlagsEnabled } from "../testUtils/runtimeFlagsFixture";
import { buildPricingConfig } from "../unit/fixtures";
import { assertIsolatedFirebaseTests } from "../testUtils/emulatorSafety";
assertIsolatedFirebaseTests(process.env);

const DRIVER = "vex_driver";
const CUSTOMER = "vex_customer";
const ADMIN = "vex_admin";
const PRICING = "vex_pricing";
const MISSION = "vex_mission";
const REASON = "Il loue une camionnette pour cette livraison.";

const profile = db.doc(`driver_profiles/${DRIVER}`);
const location = db.doc(`driver_locations/${DRIVER}`);
const mission = db.doc(`delivery_requests/${MISSION}`);

function call<T>(data: T, role = "admin"): CallableRequest<T> {
  return {
    data,
    auth: { uid: ADMIN, token: { role } as unknown as DecodedIdToken, rawToken: "fictitious" },
    rawRequest: {} as Request,
    acceptsStreaming: false,
  };
}

async function seedMission(extra: Record<string, unknown> = {}) {
  const pricing = buildPricingConfig({ pricing_version: PRICING });
  const { quoteId, pricingResult } = await seedOfficialLegacyQuote({
    missionId: MISSION, customerId: CUSTOMER, pricingConfig: pricing, distanceKm: 10, estimatedDurationMinutes: 20,
  });
  await mission.set({
    customer_id: CUSTOMER, driver_id: null, status: "searching_driver",
    required_vehicle_category: "cargoVan", pricing_version: PRICING,
    customer_total: pricingResult.customerTotal,
    customer_total_minor: Math.round(pricingResult.customerTotal * 100),
    quote_breakdown: pricingResult, active_quote_id: quoteId,
    active_financial_snapshot_id: null, active_payment_id: null, assignment_mode: "standard",
    ...extra,
  });
}

beforeEach(async () => {
  setPaymentProviderForTesting(new FakePaymentProvider());
  await seedDefaultRuntimeFlagsEnabled();
  // Le chauffeur a inscrit un VUS ; la demande exige un fourgon.
  await profile.set({
    uid: DRIVER, full_name: "Chauffeur au VUS", status: "approved", online_status: "online",
    documents_all_valid: true, accepted_vehicle_categories: ["suv"], completed_missions: 0,
  });
  await db.doc(`payment_profiles/${CUSTOMER}`).set(buildFakePaymentProfile(CUSTOMER));
  await db.doc(`pricing_versions/${PRICING}`).set(buildPricingConfig({ pricing_version: PRICING }));
  await seedMission();
});

afterEach(async () => {
  setPaymentProviderForTesting(null);
  await db.recursiveDelete(mission);
  await db.doc(`delivery_quotes/quote_${MISSION}`).delete();
  for (const name of ["financial_snapshots", "transaction_ledger", "payments"]) {
    const docs = await db.collection(name).where("mission_id", "==", MISSION).get();
    await Promise.all(docs.docs.map((d) => d.ref.delete()));
  }
  const logs = await db.collection("audit_logs").where("target_id", "==", MISSION).get();
  await Promise.all(logs.docs.map((d) => d.ref.delete()));
  await Promise.all([
    profile.delete(), db.recursiveDelete(location),
    db.doc(`payment_profiles/${CUSTOMER}`).delete(), db.doc(`pricing_versions/${PRICING}`).delete(),
  ]);
});

it("sans exception, un véhicule inscrit qui ne correspond pas est refusé", async () => {
  await expect(adminAssignDelivery.run(call({ missionId: MISSION, driverId: DRIVER, assignmentMode: "standard" as const })))
    .rejects.toThrow(/Catégorie de véhicule non acceptée/);
  expect((await mission.get()).data()).toMatchObject({ status: "searching_driver", driver_id: null });
});

it("la raison est obligatoire, et l'exception ne s'applique pas à un test interne", async () => {
  for (const vehicleExceptionReason of ["", "trop court", "x".repeat(301), 42 as unknown as string]) {
    await expect(adminAssignDelivery.run(call({ missionId: MISSION, driverId: DRIVER, vehicleExceptionReason })))
      .rejects.toThrow(/raison de l'exception véhicule/);
  }
  await expect(adminAssignDelivery.run(call(
    { missionId: MISSION, driverId: DRIVER, assignmentMode: "internal_test" as const, vehicleExceptionReason: REASON },
    "super_admin"
  ))).rejects.toThrow(/ne s'applique pas à un test interne/);
  expect((await mission.get()).data()).toMatchObject({ status: "searching_driver", driver_id: null });
});

it("avec une raison : assignation réelle, paiement autorisé, exception gardée au dossier", async () => {
  const result = await adminAssignDelivery.run(call({
    missionId: MISSION, driverId: DRIVER, assignmentMode: "standard" as const, vehicleExceptionReason: `  ${REASON}  `,
  }));
  expect(result).toMatchObject({ success: true, missionId: MISSION });

  const saved = (await mission.get()).data()!;
  expect(saved).toMatchObject({
    status: "assigned", driver_id: DRIVER, assignment_mode: "standard",
    vehicle_exception: { reason: REASON, by: ADMIN },
  });
  expect(saved.vehicle_exception.at.toMillis()).toBeGreaterThan(0);
  expect(saved.assigned_vehicle_id).toBeUndefined();
  expect(saved.driver_offer_amount).toBeGreaterThan(0);
  expect(typeof saved.active_payment_id).toBe("string");
  expect((await profile.get()).get("online_status")).toBe("on_mission");

  const logs = await db.collection("audit_logs").where("target_id", "==", MISSION).get();
  const assignment = logs.docs.map((d) => d.data()).find((l) => l.action === "adminAssignDelivery");
  expect(assignment).toMatchObject({
    actor_user_id: ADMIN,
    metadata: { driverId: DRIVER, vehicleException: true, vehicleExceptionReason: REASON },
  });
});

it("les autres contrôles restent : un chauffeur non approuvé est refusé malgré l'exception", async () => {
  await profile.update({ status: "pending_review" });
  await expect(adminAssignDelivery.run(call({ missionId: MISSION, driverId: DRIVER, vehicleExceptionReason: REASON })))
    .rejects.toThrow(/chauffeur approuvé/);
  await profile.update({ status: "approved", documents_all_valid: false });
  await expect(adminAssignDelivery.run(call({ missionId: MISSION, driverId: DRIVER, vehicleExceptionReason: REASON })))
    .rejects.toThrow(/Documents chauffeur/);
});

it("réservation au jugement du chauffeur : sans véhicule inscrit admissible, seule l'exception passe", async () => {
  await db.recursiveDelete(mission);
  await db.doc(`delivery_quotes/quote_${MISSION}`).delete();
  await seedMission({
    booking_snapshot: { vehicle_assessment: "driver_judgement", category: "pickup_truck", eligible_categories: ["pickup_truck", "cargo_van"] },
  });
  await expect(adminAssignDelivery.run(call({ missionId: MISSION, driverId: DRIVER })))
    .rejects.toThrow(/Aucun véhicule réel vérifié/);

  await adminAssignDelivery.run(call({ missionId: MISSION, driverId: DRIVER, vehicleExceptionReason: REASON }));
  expect((await mission.get()).data()).toMatchObject({
    status: "assigned", driver_id: DRIVER, vehicle_exception: { reason: REASON },
  });
});
