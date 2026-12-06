import "server-only";

import { createClient } from "@/lib/supabase/server";
import type { StaffRole } from "@/lib/flags/featureOn";

export type { StaffRole };

export interface StaffContext {
  userId: string;
  clinicId: string;
  role: StaffRole;
}

/**
 * Fail-closed staff authorization (M-01).
 *
 * Identity comes from getClaims() (signature-verified JWT). Clinic + role
 * come from the membership table (source of truth) — never from
 * user_metadata, never from the browser, never from getSession().
 * No verified user, no membership row, or an inactive membership = deny.
 * Callers must treat a null return as "no access" and write an audit row
 * for refused attempts on sensitive actions.
 */
export async function getStaffContext(clinicId: string): Promise<StaffContext | null> {
  const supabase = await createClient();

  const { data: claimsData, error: claimsError } = await supabase.auth.getClaims();
  const userId = claimsData?.claims?.sub;
  if (claimsError || !userId) {
    return null;
  }

  const { data: membership, error } = await supabase
    .from("clinic_memberships")
    .select("role")
    .eq("clinic_id", clinicId)
    .eq("user_id", userId)
    .eq("is_active", true)
    .is("deleted_at", null)
    .maybeSingle();

  if (error || !membership) {
    return null;
  }

  return { userId, clinicId, role: membership.role as StaffRole };
}

/** Throws a plain error when the staff context is missing or the role is insufficient. */
export async function requireRole(
  clinicId: string,
  allowed: readonly StaffRole[],
): Promise<StaffContext> {
  const ctx = await getStaffContext(clinicId);
  if (!ctx || !allowed.includes(ctx.role)) {
    throw new Error("You do not have access to this action.");
  }
  return ctx;
}
