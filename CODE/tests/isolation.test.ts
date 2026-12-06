import { createClient, type SupabaseClient } from "@supabase/supabase-js";
import { describe, expect, it } from "vitest";

/**
 * 2-clinic isolation test (M-06 hard gate, M-131 regression gate).
 *
 * Needs a live STAGING Supabase project with two real staff users
 * (Clinic A and Clinic B, each a clinic_admin of their own clinic).
 * Skipped until DENTUNO_TEST_* env vars are set. A skip is UNVERIFIED,
 * never a pass — and with env vars set these assertions really run
 * (Guardian F2: no placeholder may ever fake-pass).
 *
 * Required env (staging only, never production):
 *   DENTUNO_TEST_SUPABASE_URL, DENTUNO_TEST_PUBLISHABLE_KEY,
 *   DENTUNO_TEST_USER_A_EMAIL, DENTUNO_TEST_USER_A_PASSWORD,
 *   DENTUNO_TEST_USER_B_EMAIL, DENTUNO_TEST_USER_B_PASSWORD,
 *   DENTUNO_TEST_CLINIC_A_ID, DENTUNO_TEST_CLINIC_B_ID
 *
 * Extend per tenant table as Lane B/C/D tables land (incl. file/X-ray
 * ownership, M-135). CI must run this on every schema/policy change.
 */

const env = {
  url: process.env.DENTUNO_TEST_SUPABASE_URL,
  key: process.env.DENTUNO_TEST_PUBLISHABLE_KEY,
  emailA: process.env.DENTUNO_TEST_USER_A_EMAIL,
  passwordA: process.env.DENTUNO_TEST_USER_A_PASSWORD,
  emailB: process.env.DENTUNO_TEST_USER_B_EMAIL,
  passwordB: process.env.DENTUNO_TEST_USER_B_PASSWORD,
  clinicA: process.env.DENTUNO_TEST_CLINIC_A_ID,
  clinicB: process.env.DENTUNO_TEST_CLINIC_B_ID,
};
const ready = Object.values(env).every(Boolean);

async function signedIn(email: string, password: string): Promise<SupabaseClient> {
  const client = createClient(env.url!, env.key!);
  const { error } = await client.auth.signInWithPassword({ email, password });
  if (error) throw new Error(`test sign-in failed: ${error.message}`);
  return client;
}

describe.skipIf(!ready)("2-clinic isolation (live staging Supabase)", { timeout: 60_000 }, () => {
  it("Clinic A reads zero Clinic B rows (branches, memberships, overrides)", async () => {
    const a = await signedIn(env.emailA!, env.passwordA!);
    for (const table of ["branches", "clinic_memberships", "flag_overrides"]) {
      const { data, error } = await a.from(table).select("*").eq("clinic_id", env.clinicB!);
      expect(error, `${table} select errored`).toBeNull();
      expect(data, `${table} leaked Clinic B rows to Clinic A`).toEqual([]);
    }
    const { data: clinics } = await a.from("clinics").select("id").eq("id", env.clinicB!);
    expect(clinics, "clinics leaked Clinic B to Clinic A").toEqual([]);
  });

  it("Clinic A can read its own clinic (sanity: RLS is not deny-all)", async () => {
    const a = await signedIn(env.emailA!, env.passwordA!);
    const { data, error } = await a.from("clinics").select("id").eq("id", env.clinicA!);
    expect(error).toBeNull();
    expect(data).toHaveLength(1);
  });

  it("Clinic A cannot insert into Clinic B (WITH CHECK refuses)", async () => {
    const a = await signedIn(env.emailA!, env.passwordA!);
    const { error } = await a
      .from("branches")
      .insert({ clinic_id: env.clinicB!, name: "Isolation probe — must fail" });
    expect(error, "cross-clinic insert was allowed").not.toBeNull();
  });

  it("Clinic A cannot update Clinic B rows", async () => {
    const a = await signedIn(env.emailA!, env.passwordA!);
    const { data, error } = await a
      .from("branches")
      .update({ name: "Isolation probe — must affect zero rows" })
      .eq("clinic_id", env.clinicB!)
      .select();
    // RLS hides other clinics' rows, so the update touches nothing.
    expect(error).toBeNull();
    expect(data).toEqual([]);
  });

  it("Anon reads zero rows from every Lane A table", async () => {
    const anon = createClient(env.url!, env.key!);
    for (const table of [
      "clinics",
      "branches",
      "profiles",
      "clinic_memberships",
      "feature_flags",
      "flag_overrides",
      "kill_switches",
      "audit_log",
    ]) {
      const { data } = await anon.from(table).select("*").limit(1);
      expect(data ?? [], `anon read rows from ${table}`).toEqual([]);
    }
  });
});

describe.skipIf(!ready)("Lane B clinic core isolation (live staging Supabase)", { timeout: 60_000 }, () => {
  const laneBTables = [
    "patients",
    "chairs",
    "appointments",
    "treatments_done",
    "invoices",
    "payments",
    "tooth_chart_entries",
    "treatment_plans",
    "treatment_plan_items",
    "prescriptions",
    "lab_cases",
    "xray_files",
  ];

  it("Clinic A reads zero Clinic B rows on every Lane B table", async () => {
    const a = await signedIn(env.emailA!, env.passwordA!);
    for (const table of laneBTables) {
      const { data, error } = await a.from(table).select("*").eq("clinic_id", env.clinicB!);
      expect(error, `${table} select errored`).toBeNull();
      expect(data, `${table} leaked Clinic B rows to Clinic A`).toEqual([]);
    }
  });

  it("Clinic A sees its own patient and appointment (sanity)", async () => {
    const a = await signedIn(env.emailA!, env.passwordA!);
    const { data: patients } = await a.from("patients").select("id").eq("clinic_id", env.clinicA!);
    expect(patients).toHaveLength(1);
    // Seeded confirmed appointment only — Lane C tests add pending online rows.
    const { data: appts } = await a
      .from("appointments")
      .select("id")
      .eq("clinic_id", env.clinicA!)
      .eq("status", "confirmed");
    expect(appts).toHaveLength(1);
  });

  it("Clinic A cannot insert into Clinic B on any Lane B table (Guardian F4)", async () => {
    const a = await signedIn(env.emailA!, env.passwordA!);
    const { data: branchesA } = await a.from("branches").select("id").eq("clinic_id", env.clinicA!);
    const branchA = branchesA![0]!.id;

    const probes: Array<[string, Record<string, unknown>]> = [
      ["patients", { clinic_id: env.clinicB!, full_name: "Isolation probe — must fail" }],
      ["chairs", { clinic_id: env.clinicB!, branch_id: branchA, name: "Probe chair" }],
      [
        "appointments",
        {
          clinic_id: env.clinicB!,
          branch_id: branchA,
          starts_at: "2027-02-01T04:30:00Z",
          duration_mins: 30,
          status: "confirmed",
        },
      ],
      [
        "treatments_done",
        {
          clinic_id: env.clinicB!,
          branch_id: branchA,
          patient_id: "bbbbbbbb-bbbb-4bbb-8bbb-bbbbbbbbbbbb",
          procedure: "Probe procedure",
        },
      ],
      [
        "invoices",
        {
          clinic_id: env.clinicB!,
          branch_id: branchA,
          patient_id: "bbbbbbbb-bbbb-4bbb-8bbb-bbbbbbbbbbbb",
          invoice_no: "PROBE-1",
          subtotal_paise: 100,
          total_paise: 100,
        },
      ],
      [
        "payments",
        {
          clinic_id: env.clinicB!,
          branch_id: branchA,
          invoice_id: "99999999-9999-4999-8999-999999999999",
          amount_paise: 100,
          method: "upi",
        },
      ],
      // Slice-2 tables (Guardian F2): same cross-clinic insert refusal.
      [
        "tooth_chart_entries",
        {
          clinic_id: env.clinicB!,
          branch_id: branchA,
          patient_id: "bbbbbbbb-bbbb-4bbb-8bbb-bbbbbbbbbbbb",
          tooth_fdi: 36,
          condition: "Probe condition",
        },
      ],
      [
        "treatment_plans",
        {
          clinic_id: env.clinicB!,
          branch_id: branchA,
          patient_id: "bbbbbbbb-bbbb-4bbb-8bbb-bbbbbbbbbbbb",
          title: "Probe plan",
        },
      ],
      [
        "treatment_plan_items",
        {
          clinic_id: env.clinicB!,
          branch_id: branchA,
          plan_id: "22222222-2222-4222-8222-222222222222",
          procedure: "Probe procedure",
        },
      ],
      [
        "prescriptions",
        {
          clinic_id: env.clinicB!,
          branch_id: branchA,
          patient_id: "bbbbbbbb-bbbb-4bbb-8bbb-bbbbbbbbbbbb",
        },
      ],
      [
        "lab_cases",
        {
          clinic_id: env.clinicB!,
          branch_id: branchA,
          patient_id: "bbbbbbbb-bbbb-4bbb-8bbb-bbbbbbbbbbbb",
          lab_name: "Probe Lab",
          work_type: "Probe work",
        },
      ],
      [
        "xray_files",
        {
          clinic_id: env.clinicB!,
          branch_id: branchA,
          patient_id: "bbbbbbbb-bbbb-4bbb-8bbb-bbbbbbbbbbbb",
          storage_path: "probe/x.jpg",
          file_name: "x.jpg",
          mime_type: "image/jpeg",
          size_bytes: 10,
        },
      ],
    ];
    for (const [table, row] of probes) {
      const { error } = await a.from(table).insert(row);
      expect(error, `cross-clinic insert into ${table} was allowed`).not.toBeNull();
    }

    const { data: branchesB } = await a.from("branches").select("id").eq("clinic_id", env.clinicB!);
    expect(branchesB).toEqual([]); // cannot even learn B's branch id
  });

  it("Clinic A cannot update Clinic B patient (Guardian F4)", async () => {
    const a = await signedIn(env.emailA!, env.passwordA!);
    const { data, error } = await a
      .from("patients")
      .update({ full_name: "Probe — must affect zero rows" })
      .eq("id", "bbbbbbbb-bbbb-4bbb-8bbb-bbbbbbbbbbbb")
      .select();
    expect(error).toBeNull();
    expect(data).toEqual([]);
  });

  it("double-booking on the same chair + time is refused by the database (M-41)", async () => {
    const a = await signedIn(env.emailA!, env.passwordA!);
    const { data: chairs } = await a.from("chairs").select("id, branch_id").eq("clinic_id", env.clinicA!);
    expect(chairs).toHaveLength(1);
    const { error } = await a.from("appointments").insert({
      clinic_id: env.clinicA!,
      branch_id: chairs![0]!.branch_id,
      chair_id: chairs![0]!.id,
      starts_at: "2027-01-10T04:30:00Z",
      duration_mins: 30,
      status: "confirmed",
    });
    expect(error, "overlapping appointment on same chair was allowed").not.toBeNull();
    expect(error!.code, "refusal must come from the exclusion constraint").toBe("23P01");
  });

  it("Anon reads zero rows from every Lane B table", async () => {
    const anon = createClient(env.url!, env.key!);
    for (const table of laneBTables) {
      const { data } = await anon.from(table).select("*").limit(1);
      expect(data ?? [], `anon read rows from ${table}`).toEqual([]);
    }
  });
});

describe.skipIf(!ready)("Lane C patient contact (live staging Supabase)", () => {
  it("anon can insert a PENDING public booking but cannot read anything back", async () => {
    const a = await signedIn(env.emailA!, env.passwordA!);
    const { data: branchesA } = await a.from("branches").select("id").eq("clinic_id", env.clinicA!);
    const branchA = branchesA![0]!.id;

    const anon = createClient(env.url!, env.key!);
    const phone = String(Date.now()).slice(-10);
    const future = new Date(Date.now() + 7 * 24 * 3600 * 1000).toISOString();
    const { error } = await anon.from("appointments").insert({
      clinic_id: env.clinicA!,
      branch_id: branchA,
      starts_at: future,
      duration_mins: 30,
      status: "pending",
      source: "online",
      patient_name: "Public Booking Probe",
      patient_phone: phone,
    });
    expect(error, "anon pending public booking was refused").toBeNull();

    const { data: readBack } = await anon.from("appointments").select("*").limit(1);
    expect(readBack ?? []).toEqual([]);
  });

  it("anon cannot insert a CONFIRMED booking (staff confirms)", async () => {
    const a = await signedIn(env.emailA!, env.passwordA!);
    const { data: branchesA } = await a.from("branches").select("id").eq("clinic_id", env.clinicA!);
    const anon = createClient(env.url!, env.key!);
    const future = new Date(Date.now() + 7 * 24 * 3600 * 1000).toISOString();
    const { error } = await anon.from("appointments").insert({
      clinic_id: env.clinicA!,
      branch_id: branchesA![0]!.id,
      starts_at: future,
      duration_mins: 30,
      status: "confirmed",
      source: "online",
      patient_name: "Public Booking Probe",
      patient_phone: String(Date.now()).slice(-10),
    });
    expect(error, "anon confirmed booking was allowed").not.toBeNull();
  });

  it("patient_otps is invisible to anon and to clinic staff (service-role only)", async () => {
    const anon = createClient(env.url!, env.key!);
    const { data: anonRows, error: anonError } = await anon.from("patient_otps").select("*").limit(1);
    expect(anonRows ?? []).toEqual([]);
    expect(anonError, "anon must be refused at grant level").not.toBeNull();
    const a = await signedIn(env.emailA!, env.passwordA!);
    const { data: staffRows, error: staffError } = await a.from("patient_otps").select("*").limit(1);
    expect(staffRows ?? []).toEqual([]);
    expect(staffError, "staff must be refused at grant level").not.toBeNull();
  });

  it("anon online booking cannot carry a chair (Guardian F1)", async () => {
    const a = await signedIn(env.emailA!, env.passwordA!);
    const { data: chairs } = await a.from("chairs").select("id, branch_id").eq("clinic_id", env.clinicA!);
    const anon = createClient(env.url!, env.key!);
    const future = new Date(Date.now() + 7 * 24 * 3600 * 1000).toISOString();
    const { error } = await anon.from("appointments").insert({
      clinic_id: env.clinicA!,
      branch_id: chairs![0]!.branch_id,
      chair_id: chairs![0]!.id,
      starts_at: future,
      duration_mins: 480,
      status: "pending",
      source: "online",
      patient_name: "Chair Block Probe",
      patient_phone: String(Date.now()).slice(-10),
    });
    expect(error, "anon chair-carrying booking was allowed").not.toBeNull();
  });

  it("message_queue is clinic-isolated", async () => {
    const a = await signedIn(env.emailA!, env.passwordA!);
    const { data } = await a.from("message_queue").select("*").eq("clinic_id", env.clinicB!).limit(1);
    expect(data ?? []).toEqual([]);
  });
});

describe.skipIf(!ready)("Lane D platform (live staging Supabase)", () => {
  it("clinic staff read only their own subscription and platform invoices", async () => {
    const a = await signedIn(env.emailA!, env.passwordA!);
    const { data: subsB } = await a
      .from("clinic_subscriptions")
      .select("*")
      .eq("clinic_id", env.clinicB!);
    expect(subsB ?? []).toEqual([]);
    const { data: subsA } = await a
      .from("clinic_subscriptions")
      .select("id")
      .eq("clinic_id", env.clinicA!);
    expect(subsA).toHaveLength(1);
    const { data: invB } = await a
      .from("platform_invoices")
      .select("*")
      .eq("clinic_id", env.clinicB!);
    expect(invB ?? []).toEqual([]);
  });

  it("clinic staff cannot write subscriptions or platform invoices (Super Admin only)", async () => {
    const a = await signedIn(env.emailA!, env.passwordA!);
    const { data: updated, error: subError } = await a
      .from("clinic_subscriptions")
      .update({ status: "active" })
      .eq("clinic_id", env.clinicA!)
      .select();
    // Staff UPDATE must affect zero rows (RLS) — the status assert is the gate.
    expect(updated ?? []).toEqual([]);
    expect(subError).toBeNull();
    const { data: after } = await a
      .from("clinic_subscriptions")
      .select("status")
      .eq("clinic_id", env.clinicA!);
    expect(after![0]!.status).not.toBe("active");
    const { error: invError } = await a.from("platform_invoices").insert({
      clinic_id: env.clinicA!,
      invoice_no: "PROBE-P1",
      period_start: "2027-01-01",
      period_end: "2027-01-31",
      amount_paise: 1,
      total_paise: 1,
    });
    expect(invError, "staff platform-invoice insert was allowed").not.toBeNull();
  });

  it("trial_claims is invisible to anon and staff (service-role only)", async () => {
    const anon = createClient(env.url!, env.key!);
    const { error: anonError } = await anon.from("trial_claims").select("*").limit(1);
    expect(anonError).not.toBeNull();
    const a = await signedIn(env.emailA!, env.passwordA!);
    const { error: staffError } = await a.from("trial_claims").select("*").limit(1);
    expect(staffError).not.toBeNull();
  });
});

describe("isolation gate bookkeeping", () => {
  it("records whether the live gate can run in this environment", () => {
    // Honest status: without a staging project this is UNVERIFIED, not PASS.
    expect(typeof ready).toBe("boolean");
  });
});
