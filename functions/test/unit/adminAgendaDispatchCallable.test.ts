// adminAgendaDispatch — the only writer of system_config/agenda_dispatch.
jest.mock('firebase-functions/v2/https', () => {
  class HttpsError extends Error { constructor(public code: string, message: string) { super(message); } }
  return { HttpsError, onCall: (...a: unknown[]) => a[a.length - 1] };
});
jest.mock('../../src/lib/admin', () => ({
  db: { doc: jest.fn(), collection: jest.fn(), runTransaction: jest.fn() },
  admin: { firestore: { FieldValue: { serverTimestamp: () => 'SERVER_TIME' } } },
}));
import { db } from '../../src/lib/admin';
import { handleAdminAgendaDispatch } from '../../src/functions/adminAgendaDispatch';
import { DEFAULT_AGENDA_DISPATCH } from '../../src/lib/agendaDispatch';

const PATH = 'system_config/agenda_dispatch';
const data: Record<string, any> = {};
const call = (payload: unknown, roles: string[] = ['super_admin']) =>
  ({ auth: { uid: 'admin-1', token: { roles, role: roles[0] } }, data: payload }) as any;

beforeEach(() => {
  for (const key of Object.keys(data)) delete data[key];
  jest.clearAllMocks();
  const ref = (path: string) => ({ path, get: async () => ({ exists: data[path] !== undefined, data: () => data[path] }) });
  (db.doc as jest.Mock).mockImplementation(ref);
  let audit = 0;
  (db.collection as jest.Mock).mockImplementation((name: string) => ({ doc: () => ({ id: `a${++audit}`, path: `${name}/a${audit}` }) }));
  (db.runTransaction as jest.Mock).mockImplementation(async (fn: any) => fn({
    get: async (r: any) => ({ exists: data[r.path] !== undefined, data: () => data[r.path] }),
    set: (r: any, value: any) => { data[r.path] = value; },
  }));
});

test('nothing saved yet: closed, with the defaults', async () => {
  await expect(handleAdminAgendaDispatch(call({ action: 'get' })))
    .resolves.toEqual({ saved: false, ...DEFAULT_AGENDA_DISPATCH });
});

test('saving opens the switch, records who did it and writes an audit entry', async () => {
  const settings = { mode: 'pilot', advance_minutes: 120, admin_alert_minutes: 120, customer_notice_minutes: 1440 };
  await expect(handleAdminAgendaDispatch(call({ action: 'save', ...settings })))
    .resolves.toMatchObject({ success: true, saved: true, previous_mode: 'off', ...settings });
  expect(data[PATH]).toEqual({ ...settings, updated_at: 'SERVER_TIME', updated_by_user_id: 'admin-1' });
  const audit = Object.entries(data).filter(([path]) => path.startsWith('audit_logs/')).map(([, value]) => value);
  expect(audit).toHaveLength(1);
  expect(audit[0]).toMatchObject({
    actor_user_id: 'admin-1', action: 'agenda_dispatch_saved',
    metadata: { previous_mode: 'off', mode: 'pilot' },
  });
  await expect(handleAdminAgendaDispatch(call({ action: 'get' }))).resolves.toEqual({ saved: true, ...settings });
  // Closing it again is one more audited save.
  await expect(handleAdminAgendaDispatch(call({ action: 'save', ...settings, mode: 'off' })))
    .resolves.toMatchObject({ previous_mode: 'pilot', mode: 'off' });
});

test('invalid values and unknown actions write nothing', async () => {
  await expect(handleAdminAgendaDispatch(call({ action: 'save', mode: 'all', advance_minutes: 10, admin_alert_minutes: 120, customer_notice_minutes: 1440 })))
    .rejects.toMatchObject({ code: 'invalid-argument' });
  await expect(handleAdminAgendaDispatch(call({ action: 'save', mode: 'maybe' }))).rejects.toMatchObject({ code: 'invalid-argument' });
  await expect(handleAdminAgendaDispatch(call({ action: 'open' }))).rejects.toMatchObject({ code: 'invalid-argument' });
  expect(data[PATH]).toBeUndefined();
  expect(db.runTransaction).not.toHaveBeenCalled();
});

test('only an admin may read or change it', async () => {
  for (const roles of [['customer'], ['driver'], ['analyst']]) {
    await expect(handleAdminAgendaDispatch(call({ action: 'get' }, roles))).rejects.toMatchObject({ code: 'permission-denied' });
    await expect(handleAdminAgendaDispatch(call({ action: 'save', ...DEFAULT_AGENDA_DISPATCH, mode: 'all' }, roles)))
      .rejects.toMatchObject({ code: 'permission-denied' });
  }
  await expect(handleAdminAgendaDispatch({ data: { action: 'get' } } as any)).rejects.toMatchObject({ code: 'unauthenticated' });
  await expect(handleAdminAgendaDispatch(call({ action: 'get' }, ['admin']))).resolves.toMatchObject({ mode: 'off' });
  expect(data[PATH]).toBeUndefined();
});
