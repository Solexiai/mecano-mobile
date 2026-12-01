// Réservations à l'avance par l'agenda (2026-11-28) : règles pures de
// l'interrupteur et de l'aiguillage. Aucune base de données.
import {
  AGENDA_OFFER_CLOSE_BEFORE_PICKUP_MS,
  AGENDA_OFFER_MIN_OPEN_MS,
  DEFAULT_AGENDA_DISPATCH,
  agendaHasConflict,
  agendaOfferUntil,
  isAdvanceBooking,
  parseAgendaDispatch,
  readAgendaDispatch,
  usesAgendaDispatch,
} from '../../src/lib/agendaDispatch';

const now = Date.parse('2026-11-28T15:00:00Z');
const HOUR = 60 * 60_000;
const open = { ...DEFAULT_AGENDA_DISPATCH, mode: 'all' as const };

test('closed by default, with the values Daniel was shown', () => {
  expect(DEFAULT_AGENDA_DISPATCH).toEqual({
    mode: 'off', advance_minutes: 120, admin_alert_minutes: 120, customer_notice_minutes: 1440,
  });
});

test('a missing, unreadable or partly invalid document means closed', () => {
  for (const raw of [undefined, null, {}, 'all', [], { mode: 'all' }, { ...open, mode: 'everyone' },
    { ...open, advance_minutes: 5 }, { ...open, advance_minutes: 90.5 }, { ...open, admin_alert_minutes: '120' },
    { ...open, customer_notice_minutes: 100000 }]) {
    expect(readAgendaDispatch(raw)).toEqual(DEFAULT_AGENDA_DISPATCH);
  }
  expect(readAgendaDispatch(open)).toEqual(open);
  // Extra fields written by the admin function are ignored.
  expect(readAgendaDispatch({ ...open, mode: 'pilot', updated_by_user_id: 'admin-1' })).toEqual({ ...open, mode: 'pilot' });
});

test('admin values are validated field by field', () => {
  const ok: string[] = [];
  expect(parseAgendaDispatch({ mode: 'pilot', advance_minutes: 180, admin_alert_minutes: 60, customer_notice_minutes: 720 }, ok))
    .toEqual({ mode: 'pilot', advance_minutes: 180, admin_alert_minutes: 60, customer_notice_minutes: 720 });
  expect(ok).toEqual([]);
  const bad: string[] = [];
  parseAgendaDispatch({ mode: 'yes', advance_minutes: 59, admin_alert_minutes: 14, customer_notice_minutes: 4321 }, bad);
  expect(bad).toHaveLength(4);
  const empty: string[] = [];
  parseAgendaDispatch(null, empty);
  expect(empty.length).toBeGreaterThan(0);
});

test('"in advance" starts at the configured notice, and needs a requested time', () => {
  expect(isAdvanceBooking(now + 2 * HOUR, now, open)).toBe(true);
  expect(isAdvanceBooking(now + 2 * HOUR - 1, now, open)).toBe(false);
  expect(isAdvanceBooking(now - HOUR, now, open)).toBe(false);
  expect(isAdvanceBooking(null, now, open)).toBe(false);
  expect(isAdvanceBooking(NaN, now, open)).toBe(false);
});

test('routing: closed never, testers only for a tester customer, all for everyone', () => {
  const far = now + 3 * 24 * HOUR, soon = now + HOUR;
  const route = (mode: 'off' | 'pilot' | 'all', pickupAtMs: number | null, customerIsPilot = false) =>
    usesAgendaDispatch({ settings: { ...open, mode }, pickupAtMs, nowMs: now, customerIsPilot });
  expect(route('off', far, true)).toBe(false);
  expect(route('pilot', far, false)).toBe(false);
  expect(route('pilot', far, true)).toBe(true);
  expect(route('all', far)).toBe(true);
  // A request for soon always stays on the direct path.
  expect(route('all', soon)).toBe(false);
  expect(route('pilot', soon, true)).toBe(false);
  expect(route('all', null)).toBe(false);
});

test('an advance offer stays open until the customer must be told, within bounds', () => {
  // Three days ahead: open until 24 h before the pickup.
  const far = now + 72 * HOUR;
  expect(agendaOfferUntil(far, now, open)).toBe(far - 24 * HOUR);
  // Ten hours ahead: the 24 h notice is already past, so at least one hour.
  expect(agendaOfferUntil(now + 10 * HOUR, now, open)).toBe(now + AGENDA_OFFER_MIN_OPEN_MS);
  // Never closer than one hour to the pickup.
  const twoHours = now + 2 * HOUR;
  expect(agendaOfferUntil(twoHours, now, open)).toBe(twoHours - AGENDA_OFFER_CLOSE_BEFORE_PICKUP_MS);
  expect(agendaOfferUntil(far, now, { customer_notice_minutes: 60 })).toBe(far - HOUR);
  // Too close for an advance offer: the caller keeps the direct path.
  expect(agendaOfferUntil(now + 2 * HOUR - 1, now, open)).toBeNull();
  expect(agendaOfferUntil(NaN, now, open)).toBeNull();
});

test('rule A: offered by default, unless blocked or already reserved at that time', () => {
  const slot = { start: '2026-12-01T19:00:00.000Z', end: '2026-12-01T19:40:00.000Z' };
  const before = { start: '2026-12-01T17:00:00.000Z', end: '2026-12-01T19:00:00.000Z' };
  const during = { start: '2026-12-01T19:30:00.000Z', end: '2026-12-01T21:00:00.000Z' };
  expect(agendaHasConflict(slot, [], [])).toBe(false);
  // Touching intervals do not overlap.
  expect(agendaHasConflict(slot, [before], [before])).toBe(false);
  expect(agendaHasConflict(slot, [during], [])).toBe(true);
  expect(agendaHasConflict(slot, [], [during])).toBe(true);
  // An unreadable interval is ignored rather than blocking the driver.
  expect(agendaHasConflict(slot, [{ start: 'x', end: 'y' }], [])).toBe(false);
});
