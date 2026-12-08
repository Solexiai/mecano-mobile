// « En service » = inscription terminée + connecté en direct : règles pures.
import {
  LIVE_SIGNAL_MAX_AGE_MS,
  latestSignalMs,
  registrationGap,
  serviceEndReason,
  serviceEndedPushCopy,
} from "../../src/lib/driverLiveService";

const NOW = 1_800_000_000_000;
const ready = {
  status: "approved",
  online_status: "online",
  documents_all_valid: true,
  stripe_connected_account_id: "acct_live_1",
  stripe_connected_account_environment: "live",
  stripe_charges_enabled: true,
  stripe_payouts_enabled: true,
};

describe("registrationGap", () => {
  it("inscription terminée : rien ne manque", () => {
    expect(registrationGap(ready, "live")).toBeNull();
  });

  it.each(["registration_incomplete", "pending_review", "documents_required", "suspended", "rejected", "inactive"])(
    "dossier %s : non approuvé",
    (status) => {
      expect(registrationGap({ ...ready, status }, "live")).toBe("not_approved");
    }
  );

  it("profil absent : non approuvé", () => {
    expect(registrationGap(null, "live")).toBe("not_approved");
    expect(registrationGap(undefined, "test")).toBe("not_approved");
  });

  it("documents non validés", () => {
    expect(registrationGap({ ...ready, documents_all_valid: false }, "live")).toBe("documents");
    expect(registrationGap({ status: "approved", online_status: "online" }, "live")).toBe("documents");
  });

  it("versements exigés en mode réel seulement, comme acceptDelivery", () => {
    const noPayouts = { ...ready, stripe_payouts_enabled: false };
    expect(registrationGap(noPayouts, "live")).toBe("payouts");
    expect(registrationGap(noPayouts, "test")).toBeNull();
  });

  it("compte Stripe créé en test ou sans étiquette : pas prêt en mode réel", () => {
    expect(registrationGap({ ...ready, stripe_connected_account_environment: "test" }, "live")).toBe("payouts");
    expect(registrationGap({ ...ready, stripe_connected_account_environment: null }, "live")).toBe("payouts");
    expect(registrationGap({ ...ready, stripe_connected_account_id: null }, "live")).toBe("payouts");
  });
});

describe("serviceEndReason", () => {
  const at = (lastSignalMs: number | null, driver: Record<string, unknown> = ready) =>
    serviceEndReason({ driver, lastSignalMs, nowMs: NOW, environment: "live" });

  it("signal récent : reste en service", () => {
    expect(at(NOW - 30_000)).toBeNull();
    expect(at(NOW - LIVE_SIGNAL_MAX_AGE_MS)).toBeNull();
  });

  it("plus de 15 minutes sans signal, ou aucun signal : hors service", () => {
    expect(at(NOW - LIVE_SIGNAL_MAX_AGE_MS - 1)).toBe("no_live_signal");
    expect(at(null)).toBe("no_live_signal");
  });

  it("inscription non terminée : hors service même avec un signal récent", () => {
    expect(at(NOW, { ...ready, documents_all_valid: false })).toBe("registration_incomplete");
    expect(at(NOW, { ...ready, status: "pending_review" })).toBe("registration_incomplete");
    expect(at(NOW, { ...ready, stripe_charges_enabled: false })).toBe("registration_incomplete");
  });

  it("ne touche jamais un chauffeur en mission ni déjà hors service", () => {
    expect(at(null, { ...ready, online_status: "on_mission" })).toBeNull();
    expect(at(null, { ...ready, online_status: "offline" })).toBeNull();
    expect(at(null, { ...ready, online_status: "on_mission", documents_all_valid: false })).toBeNull();
  });
});

describe("latestSignalMs", () => {
  it("garde le plus récent et ignore les valeurs absentes", () => {
    expect(latestSignalMs(null, undefined)).toBeNull();
    expect(latestSignalMs(5, null, 9, undefined, 7)).toBe(9);
    expect(latestSignalMs(Number.NaN, 3)).toBe(3);
  });
});

describe("serviceEndedPushCopy", () => {
  it("un texte par raison et par langue", () => {
    for (const locale of ["fr", "en", "es"] as const) {
      const silent = serviceEndedPushCopy("no_live_signal", locale);
      const incomplete = serviceEndedPushCopy("registration_incomplete", locale);
      expect(silent.title).toBe(incomplete.title);
      expect(silent.body).not.toBe(incomplete.body);
      expect(silent.body).toContain("GO");
    }
    expect(serviceEndedPushCopy("no_live_signal", "fr").title).toBe("Vous êtes hors service");
  });
});
