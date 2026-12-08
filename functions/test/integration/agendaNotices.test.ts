// Courriels de la boucle automatique des réservations à l'avance (2026-12-08).
// Émulateur demo-* seulement ; l'envoi passe par un expéditeur factice.
import { notifyAgendaAlert, notifyAgendaOffer } from "../../src/functions/agendaNotices";
import { admin, db } from "../../src/lib/admin";
import { EmailSender, OutgoingEmail, setEmailSenderForTesting } from "../../src/lib/transactionalEmail";
import { assertIsolatedFirebaseTests } from "../testUtils/emulatorSafety";

assertIsolatedFirebaseTests(process.env);

class FakeSender implements EmailSender {
  sent: Array<{ email: OutgoingEmail; key: string }> = [];
  async send(email: OutgoingEmail, key: string): Promise<{ id: string }> {
    this.sent.push({ email, key });
    return { id: `re_fake_${this.sent.length}` };
  }
}

const MISSION = "agn01_mission";
const OFFER = "agn01_offer";
const DRIVER_EMAIL = "agn01.driver@example.test";
const HOUR = 60 * 60_000;
let driverUid = "";
let sender: FakeSender;

const pickup = () => Date.now() + 72 * HOUR;
function mission(overrides: Record<string, unknown> = {}) {
  return {
    customer_id: "agn01_customer", status: "offered", dispatch_mode: "agenda",
    requested_at: new Date(pickup()).toISOString(),
    pickup_address: { line1: "1850 Chemin de Saint-Jean", city: "La Prairie" },
    dropoff_address: { line1: "1755 Rue Socrate", city: "Brossard" },
    offered_driver_ids: ["a", "b", "c"],
    ...overrides,
  };
}
function offer(overrides: Record<string, unknown> = {}) {
  return {
    mission_id: MISSION, driver_id: driverUid, status: "pending", agenda_offer: true,
    expires_at: admin.firestore.Timestamp.fromMillis(pickup() - 2 * HOUR),
    driver_offer_minor: 8500, driver_offer_amount: 85,
    ...overrides,
  };
}
async function clearLog() {
  const logs = await db.collection("email_log").where("mission_id", "==", MISSION).get();
  await Promise.all(logs.docs.map((d) => d.ref.delete()));
}

beforeAll(async () => {
  const existing = await admin.auth().getUserByEmail(DRIVER_EMAIL).catch(() => null);
  if (existing) await admin.auth().deleteUser(existing.uid);
  driverUid = (await admin.auth().createUser({ email: DRIVER_EMAIL, password: "synthetic-password" })).uid;
});
afterAll(async () => {
  await admin.auth().deleteUser(driverUid).catch(() => undefined);
  await clearLog();
  await db.doc("delivery_requests/" + MISSION).delete();
  setEmailSenderForTesting(null);
  await Promise.all(admin.apps.map((app) => app!.delete()));
});
beforeEach(async () => {
  sender = new FakeSender();
  setEmailSenderForTesting(sender);
  await clearLog();
  await db.doc("delivery_requests/" + MISSION).set(mission());
});

describe("courriel au chauffeur", () => {
  it("une offre à l'avance créée : un courriel, une seule fois", async () => {
    expect(await notifyAgendaOffer(OFFER, undefined, offer())).toBe("sent");
    expect(sender.sent).toHaveLength(1);
    const { email, key } = sender.sent[0];
    expect(key).toBe(`agenda_offer__${OFFER}`);
    expect(email.to).toBe(DRIVER_EMAIL);
    expect(email.subject).toContain("La Prairie → Brossard");
    expect(email.text).toContain("Votre part");
    expect(email.text).not.toContain("Saint-Jean");
    // L'événement rejoué n'envoie rien en double.
    expect(await notifyAgendaOffer(OFFER, undefined, offer())).toBe("duplicate");
    expect(sender.sent).toHaveLength(1);
    const log = (await db.doc(`email_log/agenda_offer__${OFFER}`).get()).data();
    expect(log).toMatchObject({ status: "sent", kind: "agenda_offer", user_id: driverUid, mission_id: MISSION });
  });

  it("le compteur de relance augmente : un courriel de relance par palier", async () => {
    expect(await notifyAgendaOffer(OFFER, offer(), offer({ reminder_count: 1 }))).toBe("sent");
    expect(await notifyAgendaOffer(OFFER, offer({ reminder_count: 1 }), offer({ reminder_count: 2 }))).toBe("sent");
    expect(sender.sent.map((s) => s.key)).toEqual([
      `agenda_offer_reminder__${OFFER}__1`,
      `agenda_offer_reminder__${OFFER}__2`,
    ]);
    expect(sender.sent[0].email.category).toBe("agenda_offer_reminder");
  });

  it("rien pour une offre en direct, une offre répondue, un autre changement ou une demande déjà prise", async () => {
    expect(await notifyAgendaOffer(OFFER, undefined, offer({ agenda_offer: undefined }))).toBe("skipped");
    expect(await notifyAgendaOffer(OFFER, offer(), offer({ status: "declined" }))).toBe("skipped");
    expect(await notifyAgendaOffer(OFFER, offer(), offer({ status: "expired" }))).toBe("skipped");
    expect(await notifyAgendaOffer(OFFER, offer(), offer({ seen: true }))).toBe("skipped");
    expect(await notifyAgendaOffer(OFFER, offer(), undefined)).toBe("skipped");
    await db.doc("delivery_requests/" + MISSION).update({ driver_id: "someone", status: "assigned" });
    expect(await notifyAgendaOffer(OFFER, undefined, offer())).toBe("skipped");
    expect(sender.sent).toHaveLength(0);
  });
});

describe("dernier recours : courriel à Movi-K", () => {
  const stamp = () => admin.firestore.Timestamp.now();

  it("part une seule fois quand l'alerte vient d'être inscrite", async () => {
    const before = mission();
    const after = mission({ agenda_admin_alert_at: stamp() });
    expect(await notifyAgendaAlert(MISSION, before, after)).toBe("sent");
    expect(sender.sent).toHaveLength(1);
    expect(sender.sent[0].email.to).toBe("info@movi-k.com");
    expect(sender.sent[0].email.subject).toContain("sans chauffeur");
    expect(sender.sent[0].email.text).toContain("Chauffeurs sollicités");
    expect(await notifyAgendaAlert(MISSION, before, after)).toBe("duplicate");
    expect(sender.sent).toHaveLength(1);
  });

  it("rien si l'alerte existait déjà, si elle n'existe pas ou si un chauffeur a accepté", async () => {
    const alerted = mission({ agenda_admin_alert_at: stamp() });
    expect(await notifyAgendaAlert(MISSION, alerted, alerted)).toBe("skipped");
    expect(await notifyAgendaAlert(MISSION, mission(), mission())).toBe("skipped");
    expect(await notifyAgendaAlert(MISSION, mission(), mission({ agenda_admin_alert_at: stamp(), driver_id: "d1" }))).toBe("skipped");
    expect(sender.sent).toHaveLength(0);
  });
});
