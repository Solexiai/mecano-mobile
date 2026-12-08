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

// --- Boucle automatique (2026-12-08) -----------------------------------------
import {
  AGENDA_MIN_OPEN_MS,
  AGENDA_REMINDER_INTERVAL_MS,
  agendaAlertDue,
  agendaReminderDue,
  agendaSearchCloseAt,
  quebecHour,
} from '../../src/lib/agendaDispatch';
import { agendaAdminAlertEmail, agendaOfferEmail, missionCity } from '../../src/lib/agendaEmails';

test('advance offers stay open until the booking stops being "in advance"', () => {
  const pickup = now + 72 * HOUR;
  expect(agendaSearchCloseAt(pickup, now, open)).toBe(pickup - 2 * HOUR);
  expect(agendaSearchCloseAt(pickup, now, { advance_minutes: 180 })).toBe(pickup - 3 * HOUR);
  // Trop proche de la fermeture : envoi direct.
  expect(agendaSearchCloseAt(now + 2 * HOUR + AGENDA_MIN_OPEN_MS, now, open)).toBe(now + AGENDA_MIN_OPEN_MS);
  expect(agendaSearchCloseAt(now + 2 * HOUR + AGENDA_MIN_OPEN_MS - 1, now, open)).toBeNull();
  expect(agendaSearchCloseAt(NaN, now, open)).toBeNull();
});

test('Quebec hour follows the Toronto time zone, winter and summer', () => {
  expect(quebecHour(Date.parse('2026-12-08T14:30:00Z'))).toBe(9); // heure normale, UTC-5
  expect(quebecHour(Date.parse('2026-07-08T14:30:00Z'))).toBe(10); // heure avancée, UTC-4
  expect(quebecHour(Date.parse('2026-12-08T04:59:00Z'))).toBe(23);
});

test('reminders: every 12 hours at most, daytime only, only with a pending offer', () => {
  const noon = Date.parse('2026-12-08T17:00:00Z'); // midi au Québec
  const night = Date.parse('2026-12-09T03:00:00Z'); // 22 h au Québec
  const early = Date.parse('2026-12-08T12:59:00Z'); // 7 h 59
  const eight = Date.parse('2026-12-08T13:00:00Z'); // 8 h
  const old = (at: number) => at - AGENDA_REMINDER_INTERVAL_MS;
  expect(agendaReminderDue({ nowMs: noon, lastNoticeMs: old(noon), pendingCount: 2 })).toBe(true);
  expect(agendaReminderDue({ nowMs: noon, lastNoticeMs: old(noon) + 1, pendingCount: 2 })).toBe(false);
  expect(agendaReminderDue({ nowMs: noon, lastNoticeMs: old(noon), pendingCount: 0 })).toBe(false);
  expect(agendaReminderDue({ nowMs: noon, lastNoticeMs: null, pendingCount: 2 })).toBe(false);
  expect(agendaReminderDue({ nowMs: night, lastNoticeMs: old(night), pendingCount: 2 })).toBe(false);
  expect(agendaReminderDue({ nowMs: early, lastNoticeMs: old(early), pendingCount: 2 })).toBe(false);
  expect(agendaReminderDue({ nowMs: eight, lastNoticeMs: old(eight), pendingCount: 2 })).toBe(true);
});

test('last-resort alert: once, at the planned time', () => {
  expect(agendaAlertDue({ nowMs: now, alertAtMs: now, alreadyAlerted: false })).toBe(true);
  expect(agendaAlertDue({ nowMs: now, alertAtMs: now + 1, alreadyAlerted: false })).toBe(false);
  expect(agendaAlertDue({ nowMs: now, alertAtMs: now - HOUR, alreadyAlerted: true })).toBe(false);
  expect(agendaAlertDue({ nowMs: now, alertAtMs: null, alreadyAlerted: false })).toBe(false);
});

const booking = {
  pickup_address: { line1: '1850 Chemin de Saint-Jean', city: 'La Prairie' },
  dropoff_address: { line1: '1755 Rue Socrate', city: 'Brossard' },
};
const friday9 = Date.parse('2026-12-11T14:00:00Z'); // vendredi 11 décembre, 9 h au Québec

test('driver email: cities only, the date, the share, a link to the dashboard', () => {
  const email = agendaOfferEmail({ mission: booking, pickupAtMs: friday9, driverOfferMinor: 8500, reminder: false, locale: 'fr' });
  expect(email.category).toBe('agenda_offer');
  expect(email.subject).toBe('Réservation disponible : La Prairie → Brossard, vendredi 11 décembre à 9 h 00');
  expect(email.text).toContain('La Prairie → Brossard');
  expect(email.text).toContain('Votre part');
  expect(email.html).toContain('https://movi-k.com/fr/');
  // Avant l'acceptation, jamais l'adresse exacte.
  for (const body of [email.html, email.text, email.subject]) {
    expect(body).not.toContain('Saint-Jean');
    expect(body).not.toContain('Socrate');
  }
});

test('driver email: reminder wording, other languages, unknown share or cities', () => {
  const reminder = agendaOfferEmail({ mission: booking, pickupAtMs: friday9, driverOfferMinor: null, reminder: true, locale: 'en' });
  expect(reminder.category).toBe('agenda_offer_reminder');
  expect(reminder.text).toContain('still available');
  expect(reminder.text).not.toContain('Your share');
  const bare = agendaOfferEmail({ mission: {}, pickupAtMs: friday9, driverOfferMinor: 0, reminder: false, locale: 'es' });
  expect(bare.subject.startsWith('Reserva disponible: ')).toBe(true);
  expect(bare.text).not.toContain('→');
  expect(missionCity({ city: '  Granby ' })).toBe('Granby');
  expect(missionCity(null)).toBe('');
});

test('last-resort email to Movi-K names the booking and says the search continues', () => {
  const email = agendaAdminAlertEmail({ missionId: 'm_1', mission: booking, pickupAtMs: friday9, offeredCount: 3 });
  expect(email.category).toBe('agenda_admin_alert');
  expect(email.subject).toContain('La Prairie → Brossard');
  expect(email.text).toContain('m_1');
  expect(email.text).toContain('La recherche continue toute seule');
  expect(email.html).toContain('https://movi-k.com/fr/admin/missions?filter=active');
});
