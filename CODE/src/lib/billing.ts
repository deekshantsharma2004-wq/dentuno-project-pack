// Subscription state logic (Lane D). Pure functions over the
// clinic_subscriptions row; the toggle engine's entitlement layer and
// the app shell both read this. Trial = 14 days, no card, no charge
// (banned-word rule: never label it with the banned word for free).

export const TRIAL_DAYS = 14;
export const PAST_DUE_GRACE_DAYS = 7;

export type SubscriptionStatus = "trialing" | "active" | "past_due" | "cancelled";

export interface SubscriptionRow {
  plan: "trial" | "paid";
  status: SubscriptionStatus;
  trialEndsAt: Date | null;
  currentPeriodEnd: Date | null;
}

export type AccessLevel = "full" | "grace" | "read_only";

/** Effective status at a moment in time (stored status may lag). */
export function effectiveStatus(row: SubscriptionRow, now: Date): SubscriptionStatus {
  if (row.status === "cancelled") return "cancelled";
  if (row.plan === "trial" && row.trialEndsAt && now > row.trialEndsAt) {
    return "past_due"; // trial over, no payment yet
  }
  if (row.plan === "paid" && row.currentPeriodEnd && now > row.currentPeriodEnd) {
    return "past_due";
  }
  // Fail-closed on bad data: a paid row without a period end is never
  // silently "active forever" (Guardian F3).
  if (row.plan === "paid" && !row.currentPeriodEnd) {
    return "past_due";
  }
  return row.status;
}

/**
 * Access: full while trialing/active; grace (full + pay reminder) for
 * PAST_DUE_GRACE_DAYS after the period ends; then read-only — reads are
 * never blocked (toggle hard rule), writes stop until payment.
 */
export function accessLevel(row: SubscriptionRow, now: Date): AccessLevel {
  const status = effectiveStatus(row, now);
  if (status === "trialing" || status === "active") return "full";
  if (status === "cancelled") return "read_only";
  const end = row.plan === "trial" ? row.trialEndsAt : row.currentPeriodEnd;
  if (!end) return "read_only";
  const graceEnd = new Date(end.getTime() + PAST_DUE_GRACE_DAYS * 24 * 3600 * 1000);
  return now <= graceEnd ? "grace" : "read_only";
}

export function trialEndFrom(start: Date): Date {
  return new Date(start.getTime() + TRIAL_DAYS * 24 * 3600 * 1000);
}
