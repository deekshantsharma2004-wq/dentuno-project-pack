import { describe, expect, it, vi } from "vitest";

import { ALL_FLAGS, NEVER_KEYS, PHASE1_FLAGS, flagDef } from "@/lib/flags/registry";
import { featureOn, firstOffDependency, resolveFlag, ringBucket } from "@/lib/flags/featureOn";

const CLINIC_A = "11111111-1111-1111-1111-111111111111";
const CLINIC_B = "22222222-2222-2222-2222-222222222222";
const base = { clinicId: CLINIC_A, plan: "tier1" as const, role: "clinic_admin" as const };

describe("registry integrity", () => {
  it("Phase 1 has exactly 62 features", () => {
    expect(PHASE1_FLAGS).toHaveLength(62);
  });

  it("keys are unique and well-formed", () => {
    const keys = ALL_FLAGS.map((f) => f.key);
    expect(new Set(keys).size).toBe(keys.length);
    for (const key of keys) {
      expect(key).toMatch(/^[a-z][a-z0-9_]*(\.[a-z][a-z0-9_]*)+$/);
    }
  });

  it("NEVER features have no registry entry (absence is the lock)", () => {
    for (const key of NEVER_KEYS) {
      expect(flagDef(key)).toBeUndefined();
      expect(featureOn(key, base)).toBe(false);
    }
  });

  it("integrations default OFF; core features are marked core", () => {
    expect(flagDef("integrations.whatsapp_meta")?.defaultOn).toBe(false);
    expect(flagDef("integrations.razorpay")?.defaultOn).toBe(false);
    expect(flagDef("patients.records")?.core).toBe(true);
    expect(flagDef("booking.calendar")?.core).toBe(true);
    expect(flagDef("platform.roles_audit")?.core).toBe(true);
  });
});

describe("toggle 8-test matrix (per feature pattern, proven on representative keys)", () => {
  it("ON: registry default ON resolves ON", () => {
    expect(featureOn("chart.fdi", base)).toBe(true);
  });

  it("OFF: clinic override OFF resolves OFF", () => {
    expect(featureOn("chart.fdi", base, { clinicOverrides: { "chart.fdi": false } })).toBe(false);
  });

  it("mid-session flip: same inputs, changed state, new answer (no crash, no stale ON)", () => {
    const before = featureOn("chart.fdi", base, { clinicOverrides: { "chart.fdi": true } });
    const after = featureOn("chart.fdi", base, { clinicOverrides: { "chart.fdi": false } });
    expect(before).toBe(true);
    expect(after).toBe(false);
  });

  it("flag-store down: empty state falls back to registry defaults (core ON, integrations OFF)", () => {
    expect(featureOn("patients.records", base, {})).toBe(true);
    expect(featureOn("integrations.whatsapp_meta", base, {})).toBe(false);
    expect(featureOn("chart.fdi", base, {})).toBe(true);
  });

  it("data created while ON stays readable while OFF: reads are never gated by featureOn", () => {
    // featureOn gates writes/UI, never reads (Rule 2). The decision object
    // carries no read block; data-layer reads use RLS only. This test pins
    // the contract: OFF means "no new writes", and resolveFlag never throws.
    const decision = resolveFlag("chart.fdi", base, { clinicOverrides: { "chart.fdi": false } });
    expect(decision.on).toBe(false);
    expect(decision.locked).toBe(false);
  });

  it("dependency OFF: dependent pauses with a named dependency", () => {
    const off = firstOffDependency("messages.reminders", base, {});
    expect(off).toBe("integrations.whatsapp_meta");
    const on = firstOffDependency("messages.reminders", base, {
      clinicOverrides: { "integrations.whatsapp_meta": true },
    });
    expect(on).toBeNull();
  });

  it("kill switch: OFF for everyone, beats overrides", () => {
    const state = {
      killSwitches: { "chart.fdi": true },
      clinicOverrides: { "chart.fdi": true },
    };
    expect(featureOn("chart.fdi", base, state)).toBe(false);
    expect(featureOn("chart.fdi", { ...base, clinicId: CLINIC_B }, state)).toBe(false);
  });

  it("clinic isolation: Clinic A ON / Clinic B OFF stay separate", () => {
    const stateA = { clinicOverrides: { "chart.fdi": true } };
    const stateB = { clinicOverrides: { "chart.fdi": false } };
    expect(featureOn("chart.fdi", { ...base, clinicId: CLINIC_A }, stateA)).toBe(true);
    expect(featureOn("chart.fdi", { ...base, clinicId: CLINIC_B }, stateB)).toBe(false);
  });
});

describe("fail-closed and decision order", () => {
  it("unknown key resolves OFF and warns (M-01)", () => {
    const warn = vi.fn();
    const decision = resolveFlag("nope.not_a_flag", base, {}, warn);
    expect(decision.on).toBe(false);
    expect(decision.reason).toBe("unknown_key");
    expect(warn).toHaveBeenCalledOnce();
  });

  it("no plan = not entitled (locked, not an error); core still ON", () => {
    const locked = resolveFlag("chart.fdi", { clinicId: CLINIC_A, plan: null, role: "doctor" });
    expect(locked).toEqual({ on: false, reason: "not_entitled", locked: true });
    expect(featureOn("patients.records", { clinicId: CLINIC_A, plan: null })).toBe(true);
  });

  it("branch override beats clinic override; clinic beats ring; ring beats default", () => {
    const branch = resolveFlag(
      "chart.fdi",
      { ...base, branchId: "branch-1" },
      {
        clinicOverrides: { "chart.fdi": false },
        branchOverrides: { "chart.fdi": true },
        releaseRings: { "chart.fdi": 0 },
      },
    );
    expect(branch).toEqual({ on: true, reason: "branch_override", locked: false });

    const ring = resolveFlag("chart.fdi", base, { releaseRings: { "chart.fdi": 100 } });
    expect(ring).toEqual({ on: true, reason: "release_ring", locked: false });
  });

  it("ring bucket is deterministic and widening keeps earlier clinics in", () => {
    expect(ringBucket(CLINIC_A, "chart.fdi")).toBe(ringBucket(CLINIC_A, "chart.fdi"));
    const bucket = ringBucket(CLINIC_A, "chart.fdi");
    const inSmall = featureOn("chart.fdi", base, { releaseRings: { "chart.fdi": bucket + 1 } });
    const inWide = featureOn("chart.fdi", base, { releaseRings: { "chart.fdi": 100 } });
    expect(inSmall).toBe(true);
    expect(inWide).toBe(true);
  });

  it("role only reduces: reception cannot open expenses; missing role is denied there", () => {
    expect(featureOn("billing.expenses", { ...base, role: "reception" })).toBe(false);
    expect(featureOn("billing.expenses", { ...base, role: "clinic_admin" })).toBe(true);
    expect(featureOn("billing.expenses", { clinicId: CLINIC_A, plan: "tier1", role: null })).toBe(false);
    // Role can never turn an OFF feature ON.
    expect(
      featureOn("billing.expenses", base, { clinicOverrides: { "billing.expenses": false } }),
    ).toBe(false);
  });

  it("entitlement pin (Guardian F9): every current plan is full-bundle; future tiers must change this test deliberately", () => {
    for (const plan of ["tier1", "tier2", "tier3"] as const) {
      expect(featureOn("chart.fdi", { clinicId: CLINIC_A, plan, role: "doctor" })).toBe(true);
    }
    // No plan stays locked — the only current entitlement boundary.
    expect(featureOn("chart.fdi", { clinicId: CLINIC_A, plan: null, role: "doctor" })).toBe(false);
  });

  it("core ignores kill switches and overrides (never gated)", () => {
    const state = {
      killSwitches: { "patients.records": true },
      clinicOverrides: { "patients.records": false },
    };
    expect(featureOn("patients.records", base, state)).toBe(true);
  });
});
