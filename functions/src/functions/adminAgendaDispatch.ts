// -----------------------------------------------------------------------------
// adminAgendaDispatch — admin seulement (Centre de commande › Interrupteurs).
// Seul point d'écriture de `system_config/agenda_dispatch` (règles Firestore :
// aucune écriture client sur system_config).
//   - "get" : les réglages en vigueur (enregistrés, ou fermé par défaut) ;
//   - "save" { mode, advance_minutes, admin_alert_minutes,
//     customer_notice_minutes } : valide, écrit et journalise.
// Règles et valeurs par défaut : lib/agendaDispatch.ts.
// -----------------------------------------------------------------------------
import { onCall } from "firebase-functions/v2/https";
import { admin, db } from "../lib/admin";
import { AGENDA_DISPATCH_DOC, parseAgendaDispatch, readAgendaDispatch } from "../lib/agendaDispatch";
import { writeAuditLogInTransaction } from "../lib/audit";
import { requireAdminOrAbove, requireSignedIn } from "../lib/auth";
import { invalidArgument } from "../lib/errors";

// eslint-disable-next-line @typescript-eslint/no-explicit-any
export async function handleAdminAgendaDispatch(request: any): Promise<Record<string, unknown>> {
  const ctx = requireSignedIn(request);
  requireAdminOrAbove(ctx);
  const data = (request.data ?? {}) as Record<string, unknown>;
  const ref = db.doc(AGENDA_DISPATCH_DOC);

  if (data.action === "get") {
    const snap = await ref.get();
    return { saved: snap.exists, ...readAgendaDispatch(snap.data()) };
  }

  if (data.action === "save") {
    const errors: string[] = [];
    const settings = parseAgendaDispatch(data, errors);
    if (errors.length) throw invalidArgument(errors.join(" "));
    const previous = await db.runTransaction(async (tx) => {
      const before = readAgendaDispatch((await tx.get(ref)).data());
      tx.set(ref, {
        ...settings,
        updated_at: admin.firestore.FieldValue.serverTimestamp(),
        updated_by_user_id: ctx.uid,
      });
      writeAuditLogInTransaction(tx, {
        actorUserId: ctx.uid, actorRole: ctx.role ?? "admin", action: "agenda_dispatch_saved",
        sourceFunction: "adminAgendaDispatch", targetId: "agenda_dispatch",
        metadata: { previous_mode: before.mode, ...settings },
      });
      return before;
    });
    return { success: true, saved: true, previous_mode: previous.mode, ...settings };
  }

  throw invalidArgument("Action inconnue.");
}

export const adminAgendaDispatch = onCall(handleAdminAgendaDispatch);
