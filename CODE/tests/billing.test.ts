import { describe, expect, it } from "vitest";
import {
  effectiveStatus,
  accessLevel,
  trialEndFrom,
  TRIAL_DAYS,
  type SubscriptionRow,
} from "../src/lib/billing";

const day = 24 * 3600 * 1000;
const start = new Date("2026-12-05T00:00:00Z");

function trialRow(): SubscriptionRow {
  return {
    plan: "trial",
    status: "trialing",
    trialEndsAt: trialEndFrom(start),
    currentPeriodEnd: null,
  };
}

describe("billing state (Lane D)", () => {
  it("trial lasts exactly TRIAL_DAYS", () => {
    expect(trialEndFrom(start).getTime() - start.getTime()).toBe(TRIAL_DAYS * day);
  });

  it("trialing clinic has full access until trial end", () => {
    const row = trialRow();
    expect(effectiveStatus(row, new Date(start.getTime() + 13 * day))).toBe("trialing");
    expect(accessLevel(row, new Date(start.getTime() + 13 * day))).toBe("full");
  });

  it("after trial end: grace, then read-only (reads never blocked)", () => {
    const row = trialRow();
    const afterEnd = new Date(row.trialEndsAt!.getTime() + 3 * day);
    expect(effectiveStatus(row, afterEnd)).toBe("past_due");
    expect(accessLevel(row, afterEnd)).toBe("grace");
    const afterGrace = new Date(row.trialEndsAt!.getTime() + 8 * day);
    expect(accessLevel(row, afterGrace)).toBe("read_only");
  });

  it("paid clinic past period end follows the same grace rule", () => {
    const row: SubscriptionRow = {
      plan: "paid",
      status: "active",
      trialEndsAt: null,
      currentPeriodEnd: new Date(start.getTime() + 30 * day),
    };
    expect(accessLevel(row, new Date(start.getTime() + 29 * day))).toBe("full");
    expect(accessLevel(row, new Date(start.getTime() + 35 * day))).toBe("grace");
    expect(accessLevel(row, new Date(start.getTime() + 40 * day))).toBe("read_only");
  });

  it("paid row without a period end fails closed (Guardian F3)", () => {
    const row: SubscriptionRow = {
      plan: "paid",
      status: "active",
      trialEndsAt: null,
      currentPeriodEnd: null,
    };
    expect(effectiveStatus(row, start)).toBe("past_due");
    expect(accessLevel(row, start)).toBe("read_only");
  });

  it("cancelled is read-only immediately", () => {
    const row: SubscriptionRow = { ...trialRow(), status: "cancelled" };
    expect(accessLevel(row, start)).toBe("read_only");
  });
});
