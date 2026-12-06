/**
 * Toggle resolution — one question, one answer: featureOn(key, ctx).
 *
 * Decision order (always this order — Phase/Toggle §2.3, Architecture §2.6):
 *   1. Kill switch ON            -> OFF for everyone. End of discussion.
 *   2. NEVER / unknown key       -> OFF (unknown also warns; fail-closed M-01).
 *   3. Plan entitlement missing  -> OFF ("locked", never an error).
 *   4. Clinic override set       -> that value wins.
 *   5. Branch override set       -> branch value wins inside the clinic.
 *   6. Release ring              -> deterministic clinic-hash bucket.
 *   7. Registry default.
 *   8. Role may only reduce      -> role never turns a feature ON.
 *
 * Core features (patients, appointments, audit) are never gated (Rule 4):
 * they ignore overrides and always resolve ON.
 *
 * This module is pure (no I/O) so the full 8-test matrix runs in unit tests.
 * Callers load kill/override/entitlement state from the database and pass it in.
 * Flag-store down: callers pass last-known state; with no state at all the
 * registry default applies (core ON, integrations OFF) and nothing crashes.
 */

import { flagDef } from "./registry";

export type StaffRole = "clinic_admin" | "doctor" | "reception";
export type ClinicPlan = "pilot" | "tier1" | "tier2" | "tier3" | "software_test";

export interface FlagContext {
  clinicId: string;
  branchId?: string | null;
  role?: StaffRole | null;
  plan?: ClinicPlan | null;
}

export interface FlagState {
  /** Global kill switches: flag key -> true means killed for everyone. */
  killSwitches?: Readonly<Record<string, boolean>>;
  /** Clinic-level overrides: flag key -> value. */
  clinicOverrides?: Readonly<Record<string, boolean>>;
  /** Branch-level overrides: flag key -> value (for ctx.branchId). */
  branchOverrides?: Readonly<Record<string, boolean>>;
  /** Release ring percentage per flag key (0-100). Deterministic by clinic hash. */
  releaseRings?: Readonly<Record<string, number>>;
}

export type FlagReason =
  | "core"
  | "kill_switch"
  | "unknown_key"
  | "not_entitled"
  | "clinic_override"
  | "branch_override"
  | "release_ring"
  | "registry_default"
  | "role_reduced";

export interface FlagDecision {
  on: boolean;
  reason: FlagReason;
  /** True when the feature exists but the plan does not include it (show upgrade path). */
  locked: boolean;
}

/**
 * Plan entitlement. Phase 1 is a full bundle on every plan (Product Lock §1.5:
 * flat fee, no per-patient charges). The function exists so future tiers slot
 * in here without touching call sites. Unknown plan = entitled to nothing
 * except core (fail-closed).
 */
export function isEntitled(key: string, plan: ClinicPlan | null | undefined): boolean {
  const def = flagDef(key);
  if (!def) return false;
  if (def.core) return true;
  if (!plan) return false;
  return true;
}

/** Deterministic bucket 0-99 for a clinic + flag (same clinic, same answer; never random). */
export function ringBucket(clinicId: string, key: string): number {
  let hash = 0;
  const input = `${clinicId}:${key}`;
  for (let i = 0; i < input.length; i++) {
    hash = (hash * 31 + input.charCodeAt(i)) >>> 0;
  }
  return hash % 100;
}

/** Roles that may use each feature. Absent = every staff role. Role only reduces. */
const ROLE_ALLOW: Readonly<Record<string, readonly StaffRole[]>> = {
  "billing.expenses": ["clinic_admin"],
  "billing.chair_pnl": ["clinic_admin"],
  "ops.licences": ["clinic_admin", "doctor"],
};

function roleAllows(key: string, role: StaffRole | null | undefined): boolean {
  const allowed = ROLE_ALLOW[key];
  if (!allowed) return true;
  if (!role) return false; // No role = deny for restricted features (fail-closed).
  return allowed.includes(role);
}

export function resolveFlag(
  key: string,
  ctx: FlagContext,
  state: FlagState = {},
  warn: (message: string) => void = () => {},
): FlagDecision {
  const def = flagDef(key);

  // 2. Unknown / NEVER key: fail-closed OFF + warn (M-01).
  if (!def) {
    warn(`featureOn: unknown flag key "${key}" resolved OFF`);
    return { on: false, reason: "unknown_key", locked: false };
  }

  // Core entities are never gated (Rule 4).
  if (def.core) {
    return { on: true, reason: "core", locked: false };
  }

  // 1. Kill switch wins over everything else.
  if (state.killSwitches?.[key] === true) {
    return { on: false, reason: "kill_switch", locked: false };
  }

  // 3. Entitlement (billing truth, not a toggle).
  if (!isEntitled(key, ctx.plan)) {
    return { on: false, reason: "not_entitled", locked: true };
  }

  let on: boolean;
  let reason: FlagReason;

  const clinicValue = state.clinicOverrides?.[key];
  const branchValue = ctx.branchId ? state.branchOverrides?.[key] : undefined;
  const ring = state.releaseRings?.[key];

  if (branchValue !== undefined) {
    // 5. Branch override (inside the clinic).
    on = branchValue;
    reason = "branch_override";
  } else if (clinicValue !== undefined) {
    // 4. Clinic override.
    on = clinicValue;
    reason = "clinic_override";
  } else if (ring !== undefined) {
    // 6. Release ring (deterministic; widening keeps earlier clinics in).
    on = ringBucket(ctx.clinicId, key) < ring;
    reason = "release_ring";
  } else {
    // 7. Registry default.
    on = def.defaultOn;
    reason = "registry_default";
  }

  // 8. Role may only reduce.
  if (on && !roleAllows(key, ctx.role)) {
    return { on: false, reason: "role_reduced", locked: false };
  }

  return { on, reason, locked: false };
}

/** Convenience boolean form used across the app. */
export function featureOn(key: string, ctx: FlagContext, state: FlagState = {}): boolean {
  return resolveFlag(key, ctx, state).on;
}

/**
 * Dependency check: a feature whose dependency is OFF is paused, never broken.
 * Returns the first OFF dependency key, or null when all dependencies are ON.
 */
export function firstOffDependency(
  key: string,
  ctx: FlagContext,
  state: FlagState = {},
): string | null {
  const def = flagDef(key);
  if (!def?.dependsOn) return null;
  for (const dep of def.dependsOn) {
    if (!featureOn(dep, ctx, state)) return dep;
  }
  return null;
}
