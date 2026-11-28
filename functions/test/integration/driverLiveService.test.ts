// « En service » = connecté en direct (2026-11-28). Émulateur demo-* seulement.
//
// Le balayage reçoit une heure « plus tard » : l'émulateur horodate lui-même
// la dernière écriture au profil (l'appui sur GO), qu'on ne peut pas antidater.
import { sweepDriverLiveService } from "../../src/functions/endInactiveDriverService";
import { admin, db } from "../../src/lib/admin";
import { LIVE_SIGNAL_MAX_AGE_MS } from "../../src/lib/driverLiveService";
import { assertIsolatedFirebaseTests } from "../testUtils/emulatorSafety";

assertIsolatedFirebaseTests(process.env);

const IDS = ["live_silent", "live_presence", "live_gps", "live_mission", "live_docs", "live_payouts", "live_off"];
const ts = (ms: number) => admin.firestore.Timestamp.fromMillis(ms);
const profile = (id: string) => db.doc("driver_profiles/" + id);
const ready = {
  status: "approved",
  online_status: "online",
  documents_all_valid: true,
  stripe_connected_account_id: "acct_live_service",
  stripe_connected_account_environment: "live",
  stripe_charges_enabled: true,
  stripe_payouts_enabled: true,
};
const status = async (id: string) => (await profile(id).get()).get("online_status");
const bell = async (id: string) =>
  (await db.collection(`users/${id}/notifications`).get()).docs.map((d) => d.data());

async function clean() {
  for (const id of IDS) {
    await db.recursiveDelete(db.doc("users/" + id));
    await Promise.all([
      profile(id).delete(),
      db.doc("driver_locations/" + id).delete(),
      db.doc("driver_presence/session_" + id).delete(),
    ]);
  }
}

beforeEach(clean);
afterAll(async () => {
  await clean();
  await Promise.all(admin.apps.map((app) => app!.delete()));
});

describe("sweepDriverLiveService", () => {
  it("un chauffeur qui vient d'appuyer sur GO reste en service", async () => {
    await profile("live_silent").set(ready);
    await sweepDriverLiveService(Date.now() + 60_000, "live");
    expect(await status("live_silent")).toBe("online");
    expect(await bell("live_silent")).toEqual([]);
  });

  it("15 minutes sans signal : hors service, avec la raison et une notification", async () => {
    await profile("live_silent").set(ready);
    const later = Date.now() + LIVE_SIGNAL_MAX_AGE_MS + 5 * 60_000;
    await sweepDriverLiveService(later, "live");

    const after = (await profile("live_silent").get()).data()!;
    expect(after.online_status).toBe("offline");
    expect(after.service_ended_reason).toBe("no_live_signal");
    expect(after.service_ended_at.toMillis()).toBe(later);
    // Rien d'autre ne change au profil.
    expect(after.status).toBe("approved");
    expect(after.documents_all_valid).toBe(true);
    expect(after.stripe_connected_account_id).toBe("acct_live_service");

    const notes = await bell("live_silent");
    expect(notes).toHaveLength(1);
    expect(notes[0]).toMatchObject({
      type: "driver_service_ended",
      title_key: "notif_driver_service_ended_title",
      body_key: "notif_driver_service_ended_body",
      is_read: false,
      metadata: { reason: "no_live_signal" },
    });

    // Un deuxième passage ne renvoie pas de notification.
    await sweepDriverLiveService(later + 5 * 60_000, "live");
    expect(await bell("live_silent")).toHaveLength(1);
  });

  it("l'application ouverte (présence) ou une position récente garde le chauffeur en service", async () => {
    const later = Date.now() + LIVE_SIGNAL_MAX_AGE_MS + 5 * 60_000;
    await profile("live_presence").set(ready);
    await profile("live_gps").set(ready);
    await db.doc("driver_presence/session_live_presence").set({ driver_id: "live_presence", updated_at: ts(later - 30_000) });
    await db.doc("driver_locations/live_gps").set({ driver_id: "live_gps", latitude: 45.4, longitude: -72.7, updated_at: ts(later - 2 * 60_000) });

    await sweepDriverLiveService(later, "live");
    expect(await status("live_presence")).toBe("online");
    expect(await status("live_gps")).toBe("online");
  });

  it("un signal trop ancien ne compte plus", async () => {
    const later = Date.now() + LIVE_SIGNAL_MAX_AGE_MS + 5 * 60_000;
    await profile("live_presence").set(ready);
    await profile("live_gps").set(ready);
    await db.doc("driver_presence/session_live_presence").set({ driver_id: "live_presence", updated_at: ts(later - LIVE_SIGNAL_MAX_AGE_MS - 60_000) });
    await db.doc("driver_locations/live_gps").set({ driver_id: "live_gps", latitude: 45.4, longitude: -72.7, updated_at: ts(later - LIVE_SIGNAL_MAX_AGE_MS - 60_000) });

    await sweepDriverLiveService(later, "live");
    expect(await status("live_presence")).toBe("offline");
    expect(await status("live_gps")).toBe("offline");
  });

  it("ne touche jamais un chauffeur en mission ni un chauffeur déjà hors service", async () => {
    await profile("live_mission").set({ ...ready, online_status: "on_mission" });
    await profile("live_off").set({ ...ready, online_status: "offline" });
    await sweepDriverLiveService(Date.now() + 24 * 3_600_000, "live");
    expect(await status("live_mission")).toBe("on_mission");
    expect((await profile("live_off").get()).data()).toEqual({ ...ready, online_status: "offline" });
    expect(await bell("live_mission")).toEqual([]);
    expect(await bell("live_off")).toEqual([]);
  });

  it("inscription non terminée : hors service tout de suite, même application ouverte", async () => {
    const now = Date.now();
    await profile("live_docs").set({ ...ready, documents_all_valid: false });
    await profile("live_payouts").set({ ...ready, stripe_payouts_enabled: false });
    for (const id of ["live_docs", "live_payouts"]) {
      await db.doc("driver_presence/session_" + id).set({ driver_id: id, updated_at: ts(now) });
    }

    await sweepDriverLiveService(now + 1_000, "live");
    for (const id of ["live_docs", "live_payouts"]) {
      const after = (await profile(id).get()).data()!;
      expect(after.online_status).toBe("offline");
      expect(after.service_ended_reason).toBe("registration_incomplete");
      expect((await bell(id))[0]).toMatchObject({
        type: "driver_service_ended",
        body_key: "notif_driver_service_incomplete_body",
      });
    }
  });

  it("hors mode réel, les versements ne sont pas exigés (comme acceptDelivery)", async () => {
    const now = Date.now();
    await profile("live_payouts").set({ ...ready, stripe_payouts_enabled: false });
    await sweepDriverLiveService(now + 1_000, "test");
    expect(await status("live_payouts")).toBe("online");
  });
});
