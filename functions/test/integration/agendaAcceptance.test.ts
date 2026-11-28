// ---------------------------------------------------------------------------
// Réservation par l'agenda, étape 2 : l'acceptation (2026-11-28).
//
// Une mission envoyée par l'agenda porte `dispatch_mode: 'agenda'`. AUCUNE
// politique globale de planification (`system_config/driver_scheduling`
// absent, comme en production). Règle A : le chauffeur accepte hors service,
// sans base vérifiée ni disponibilités inscrites ; un blocage ou une autre
// réservation à la même heure refusent toujours.
//
// L'envoi direct reste identique pour un chauffeur sans réservation ; avec
// une réservation, seule une livraison qui la chevauche est refusée.
// Émulateur Firestore, fournisseur de paiement fictif.
// ---------------------------------------------------------------------------
jest.mock('../../src/lib/pushNotifications', () => ({ sendDeliveryOfferPush: jest.fn(async () => ({ attempted: 0, sent: 0 })) }));
import { db, admin } from '../../src/lib/admin';
import { acceptDelivery } from '../../src/functions/acceptDelivery';
import { updateMissionTrackingStatus } from '../../src/functions/updateMissionTrackingStatus';
import { saveDriverAgenda } from '../../src/functions/driverAgenda';
import { prepareDriverMissionAcceptance } from '../../src/functions/driverCalendars';
import { reconcileMissionSchedule } from '../../src/functions/driverScheduleLifecycle';
import { AGENDA_DISPATCH_MODE, AGENDA_POLICY_VERSION } from '../../src/lib/agendaDispatch';
import { buildPricingConfig } from '../unit/fixtures';
import { seedOfficialLegacyQuote } from '../testUtils/officialQuoteFixture';
import { seedDefaultRuntimeFlagsEnabled } from '../testUtils/runtimeFlagsFixture';
import { FakePaymentProvider, buildFakePaymentProfile } from '../testUtils/fakePaymentProvider';
import { setPaymentProviderForTesting } from '../../src/payment/paymentProviderFactory';

const uid = 'agd02_driver_a', uid2 = 'agd02_driver_b', customer = 'agd02_customer';
const advance = 'agd02_advance', advance2 = 'agd02_advance_2', direct = 'agd02_direct';
const missions = [advance, advance2, direct];
const HOUR = 3600000;
let fake: FakePaymentProvider, start: string, end: string;

const req = (who: string, data: unknown) =>
  ({ data, auth: { uid: who, token: { roles: ['driver'] } }, rawRequest: {}, acceptsStreaming: false } as any);
/** Acceptation d'une mission envoyée par l'agenda : créneau complet confirmé. */
const accept = (missionId = advance, who = uid, slot: { start?: string; end?: string } = {}) => req(who, {
  missionId, acceptanceRequestId: 'agenda-request-' + missionId + '-' + who,
  reservation: { start: slot.start ?? start, pickup_at: start, end: slot.end ?? end, policy_version: AGENDA_POLICY_VERSION, full_duration_confirmed: true },
});

/** `stamped: false` = une demande de l'envoi direct (pas de `dispatch_mode`). */
async function seedMission(id: string, overrides: Record<string, unknown> = {}, stamped = true) {
  const pricing = buildPricingConfig({ pricing_version: 'AGD02-PRICE' });
  const q = await seedOfficialLegacyQuote({ missionId: id, customerId: customer, pricingConfig: pricing, distanceKm: 10, estimatedDurationMinutes: 20 });
  await db.doc('delivery_requests/' + id).set({
    customer_id: customer, driver_id: null, status: 'offered', item_category_key: 'furniture', description: 'Synthetic agenda test',
    required_vehicle_category: 'cargoVan',
    pickup_address: { line1: 'TEST', city: 'TEST', lat: 45.4, lng: -72.7 }, dropoff_address: { line1: 'TEST', city: 'TEST', lat: 45.41, lng: -72.7 },
    distance_km: 10, estimated_duration_minutes: 20, requested_at: start, pricing_version: 'AGD02-PRICE', driver_offer_amount: 0,
    customer_total: q.pricingResult.customerTotal, customer_total_minor: Math.round(q.pricingResult.customerTotal * 100),
    quote_breakdown: q.pricingResult, customer_discount_amount: 0, payment_status: 'pending', active_quote_id: q.quoteId,
    active_financial_snapshot_id: null, created_at: admin.firestore.Timestamp.now(), dispatch_zone_geohash: 'f2',
    ...(stamped ? { dispatch_mode: AGENDA_DISPATCH_MODE } : {}),
    ...overrides,
  });
  for (const driver of [uid, uid2]) {
    await db.doc('delivery_offers/' + id + '_' + driver).set({
      mission_id: id, driver_id: driver, status: 'pending', expires_at: admin.firestore.Timestamp.fromMillis(Date.now() + 20 * HOUR),
    });
  }
}
async function clear() {
  for (const name of ['delivery_offers', 'financial_snapshots', 'payments', 'audit_logs', 'calendar_sync_jobs']) {
    const docs = await db.collection(name).get();
    for (const d of docs.docs) {
      if (missions.includes(d.data().mission_id ?? d.data().target_id ?? d.id)) await db.recursiveDelete(d.ref);
    }
  }
  const paths = ['system_config/driver_scheduling', 'payment_profiles/' + customer, 'pricing_versions/AGD02-PRICE'];
  for (const id of [uid, uid2]) paths.push('driver_agendas/' + id, 'driver_calendar_busy/' + id, 'driver_profiles/' + id, 'driver_locations/' + id);
  for (const id of missions) paths.push('delivery_requests/' + id, 'delivery_quotes/quote_' + id);
  for (const path of paths) await db.recursiveDelete(db.doc(path));
}
const missionDoc = async (id: string) => (await db.doc('delivery_requests/' + id).get()).data()!;
const driverDoc = async (id: string) => (await db.doc('driver_profiles/' + id).get()).data()!;
const reservationOf = async (driver: string, id: string) => (await db.doc('driver_agendas/' + driver + '/reservations/' + id).get()).data();

beforeEach(async () => {
  await clear();
  fake = new FakePaymentProvider();
  setPaymentProviderForTesting(fake);
  // Ramassage dans 3 heures, créneau complet d'une heure.
  start = new Date(Date.now() + 3 * HOUR).toISOString();
  end = new Date(Date.now() + 4 * HOUR).toISOString();
  await seedDefaultRuntimeFlagsEnabled();
  await db.doc('pricing_versions/AGD02-PRICE').set(buildPricingConfig({ pricing_version: 'AGD02-PRICE' }));
  await db.doc('payment_profiles/' + customer).set(buildFakePaymentProfile(customer));
  // Chauffeurs HORS SERVICE, sans base vérifiée et sans agenda.
  for (const id of [uid, uid2]) {
    await db.doc('driver_profiles/' + id).set({
      status: 'approved', documents_all_valid: true, online_status: 'offline', full_name: 'TEST',
      accepted_vehicle_categories: ['cargoVan'], service_radius_km: 20, base_lat: 45.4, base_lng: -72.7,
    });
  }
  await seedMission(advance);
});
afterEach(async () => { setPaymentProviderForTesting(null); await clear(); });

test('a driver off duty, with no agenda, accepts: slot reserved, still off duty, one payment', async () => {
  const prepared = await prepareDriverMissionAcceptance.run(req(uid, { missionId: advance }));
  expect(prepared).toMatchObject({ enabled: true, agenda: true, policy_version: AGENDA_POLICY_VERSION, requested_at: start });

  await acceptDelivery.run(accept());
  const m = await missionDoc(advance);
  expect(m).toMatchObject({ driver_id: uid, status: 'assigned', schedule_state: 'reserved' });
  expect(m.scheduling).toMatchObject({ start, end, pickup_at: start, policy_version: AGENDA_POLICY_VERSION });
  expect(await reservationOf(uid, advance)).toMatchObject({ active: true, start, end, policy_version: AGENDA_POLICY_VERSION });
  // Not "on a job" until departure, and no live tracking yet.
  expect((await driverDoc(uid)).online_status).toBe('offline');
  expect((await db.doc('driver_locations/' + uid).get()).data()?.active_delivery_id).toBeUndefined();
  expect((await db.doc('delivery_offers/' + advance + '_' + uid).get()).data()!.status).toBe('accepted');
  expect((await db.doc('delivery_offers/' + advance + '_' + uid2).get()).data()!.status).toBe('expired');
  expect(fake.createdPaymentParams).toHaveLength(1);
  expect(fake.createdPaymentParams[0].amountMinor).toBe(m.customer_total_minor);
});

test('two drivers race for the same advance booking: exactly one wins', async () => {
  const outcomes = await Promise.allSettled([acceptDelivery.run(accept()), acceptDelivery.run(accept(advance, uid2))]);
  expect(outcomes.filter((x) => x.status === 'fulfilled')).toHaveLength(1);
  expect((await db.collection('financial_snapshots').where('mission_id', '==', advance).get()).size).toBe(1);
});

test('the full period must be confirmed, with the rules shown to the driver', async () => {
  await expect(acceptDelivery.run(req(uid, { missionId: advance }))).rejects.toMatchObject({ code: 'invalid-argument' });
  const stale = accept();
  stale.data.reservation.policy_version = 'SOMETHING-ELSE';
  await expect(acceptDelivery.run(stale)).rejects.toMatchObject({ code: 'failed-precondition' });
  const unconfirmed = accept();
  unconfirmed.data.reservation.full_duration_confirmed = false;
  await expect(acceptDelivery.run(unconfirmed)).rejects.toMatchObject({ code: 'invalid-argument' });
  expect((await missionDoc(advance)).driver_id).toBeNull();
  expect(fake.createdPaymentParams).toHaveLength(0);
});

test('a period the driver blocked refuses the booking', async () => {
  await db.doc('driver_agendas/' + uid).set({ revision: 1, windows: [], blocked: [{ start, end }], driver_id: uid });
  await expect(acceptDelivery.run(accept())).rejects.toMatchObject({ code: 'failed-precondition' });
  expect((await missionDoc(advance)).driver_id).toBeNull();
  // The other driver, who blocked nothing, can still take it.
  await acceptDelivery.run(accept(advance, uid2));
  expect((await missionDoc(advance)).driver_id).toBe(uid2);
});

test('a second advance booking at the same time is refused; another time is accepted', async () => {
  await seedMission(advance2);
  await acceptDelivery.run(accept(advance));
  await expect(acceptDelivery.run(accept(advance2))).rejects.toMatchObject({ code: 'failed-precondition' });
  expect((await missionDoc(advance2)).driver_id).toBeNull();

  const later = new Date(Date.now() + 6 * HOUR).toISOString();
  await db.doc('delivery_requests/' + advance2).update({ requested_at: later });
  const request = accept(advance2);
  request.data.reservation = { ...request.data.reservation, start: later, pickup_at: later, end: new Date(Date.now() + 7 * HOUR).toISOString() };
  await acceptDelivery.run(request);
  expect((await missionDoc(advance2)).driver_id).toBe(uid);
  expect((await db.collection('driver_agendas/' + uid + '/reservations').where('active', '==', true).get()).size).toBe(2);
});

test('direct path, driver without any reservation: unchanged (on a job at once, no slot)', async () => {
  await db.doc('driver_profiles/' + uid).update({ online_status: 'online' });
  await seedMission(direct, { requested_at: null }, false);
  expect(await prepareDriverMissionAcceptance.run(req(uid, { missionId: direct }))).toMatchObject({ enabled: false });
  await acceptDelivery.run(req(uid, { missionId: direct }));
  const m = await missionDoc(direct);
  expect(m).toMatchObject({ driver_id: uid, status: 'assigned' });
  expect(m.scheduling).toBeUndefined();
  expect((await driverDoc(uid)).online_status).toBe('on_mission');
  expect((await db.doc('driver_locations/' + uid).get()).data()!.active_delivery_id).toBe(direct);
  expect((await db.doc('driver_agendas/' + uid).get()).exists).toBe(false);
});

test('direct path, driver with a reservation in 3 hours: a delivery now is accepted', async () => {
  await acceptDelivery.run(accept(advance));
  await db.doc('driver_profiles/' + uid).update({ online_status: 'online' });
  // Immediate request, 20 minutes of route: over well before the reserved slot.
  await seedMission(direct, { requested_at: null }, false);
  await acceptDelivery.run(req(uid, { missionId: direct }));
  expect((await missionDoc(direct)).driver_id).toBe(uid);
  expect((await driverDoc(uid)).online_status).toBe('on_mission');
  expect((await reservationOf(uid, advance))!.active).toBe(true);
});

test('direct path, driver with a reservation: a delivery that overlaps it is refused', async () => {
  await acceptDelivery.run(accept(advance));
  await db.doc('driver_profiles/' + uid).update({ online_status: 'online' });
  // Pickup 10 minutes before the reserved slot: it would run into it.
  const justBefore = new Date(Date.parse(start) - 10 * 60000).toISOString();
  await seedMission(direct, { requested_at: justBefore }, false);
  await expect(acceptDelivery.run(req(uid, { missionId: direct }))).rejects.toMatchObject({ code: 'failed-precondition' });
  expect((await missionDoc(direct)).driver_id).toBeNull();
  // The other driver has no reservation and takes it as before.
  await db.doc('driver_profiles/' + uid2).update({ online_status: 'online' });
  await acceptDelivery.run(req(uid2, { missionId: direct }));
  expect((await missionDoc(direct)).driver_id).toBe(uid2);
});

test('a driver delivering right now can still reserve a slot that starts after that delivery', async () => {
  await db.doc('driver_profiles/' + uid).update({ online_status: 'online' });
  await seedMission(direct, { requested_at: null }, false);
  await acceptDelivery.run(req(uid, { missionId: direct }));
  // The direct delivery is assumed to end within 80 minutes; the slot starts in 3 hours.
  await acceptDelivery.run(accept(advance));
  expect((await missionDoc(advance)).driver_id).toBe(uid);
});

test('departure: allowed up to two hours before the slot, then the driver is on the job', async () => {
  // Slot in 3 hours: too early to leave.
  await acceptDelivery.run(accept(advance));
  await expect(updateMissionTrackingStatus.run(req(uid, { missionId: advance, targetStatus: 'driver_to_pickup' })))
    .rejects.toMatchObject({ code: 'failed-precondition' });
  expect((await driverDoc(uid)).online_status).toBe('offline');

  // Same booking with a slot that starts in 90 minutes: the driver may leave now.
  const soon = new Date(Date.now() + 1.5 * HOUR).toISOString();
  await db.doc('delivery_requests/' + advance).update({ 'scheduling.start': soon });
  await updateMissionTrackingStatus.run(req(uid, { missionId: advance, targetStatus: 'driver_to_pickup' }));
  const m = await missionDoc(advance);
  expect(m).toMatchObject({ status: 'driver_to_pickup', schedule_state: 'in_progress' });
  expect((await driverDoc(uid)).online_status).toBe('on_mission');
  expect((await db.doc('driver_locations/' + uid).get()).data()!.active_delivery_id).toBe(advance);
});

test('agenda edits: the driver can block another period, never the reserved one', async () => {
  await acceptDelivery.run(accept(advance));
  const elsewhere = { start: new Date(Date.now() + 30 * HOUR).toISOString(), end: new Date(Date.now() + 32 * HOUR).toISOString() };
  // No availability windows at all: under rule A they were never required.
  await saveDriverAgenda.run(req(uid, { revision: 0, agenda: { windows: [], blocked: [elsewhere] } }));
  await expect(saveDriverAgenda.run(req(uid, { revision: 1, agenda: { windows: [], blocked: [elsewhere, { start, end }] } })))
    .rejects.toMatchObject({ code: 'failed-precondition' });
  expect((await reservationOf(uid, advance))!.active).toBe(true);
});

test('a cancelled booking releases the slot', async () => {
  await acceptDelivery.run(accept(advance));
  await db.doc('delivery_requests/' + advance).update({ status: 'cancelled' });
  await reconcileMissionSchedule(advance);
  expect((await reservationOf(uid, advance))!.active).toBe(false);
  // The slot is free again for another advance booking.
  await seedMission(advance2);
  await acceptDelivery.run(accept(advance2));
  expect((await missionDoc(advance2)).driver_id).toBe(uid);
});
