/**
 * Dentuno feature registry — Phase 1 (62 features).
 *
 * Source: 02_RESEARCH/PHASE_TOGGLE_VALIDATION_DESIGN_2026-12-02.md §1 (checker PASS).
 * NEVER features have NO entry here. Absence is the lock: what is not in the
 * registry can never be switched ON (Phase/Toggle Rule 11).
 *
 * Defaults: core/clinic features ON; integrations OFF until the clinic adds
 * keys and a connection test passes (Backend Connect pattern).
 */

export type FlagKind = "kill" | "entitlement" | "clinic_toggle" | "release";

export interface FlagDef {
  /** Stable key, e.g. "patients.records". Never reuse a retired key. */
  key: string;
  /** Master Map ID for traceability, e.g. "A1". */
  masterId: string;
  kind: FlagKind;
  defaultOn: boolean;
  /** Core entities are never gated (Rule 4): patients, appointments, audit. */
  core?: boolean;
  /** Integration keys this feature depends on; dependency OFF = paused, never broken. */
  dependsOn?: readonly string[];
  owner: string;
  /** Release flags only: date the flag + old code path are removed (Rule 13). */
  removeBy?: string;
  description: string;
}

const OWNER = "Dentuno Platform";

function f(
  key: string,
  masterId: string,
  description: string,
  opts: Partial<Pick<FlagDef, "defaultOn" | "core" | "dependsOn">> = {},
): FlagDef {
  return {
    key,
    masterId,
    kind: "clinic_toggle",
    defaultOn: opts.defaultOn ?? true,
    ...(opts.core ? { core: true } : {}),
    ...(opts.dependsOn ? { dependsOn: opts.dependsOn } : {}),
    owner: OWNER,
    description,
  };
}

/** Integration switches (not counted in the 62). Default OFF, always. */
export const INTEGRATION_FLAGS: readonly FlagDef[] = [
  {
    key: "integrations.whatsapp_meta",
    masterId: "INT-META",
    kind: "clinic_toggle",
    defaultOn: false,
    owner: OWNER,
    description: "Official Meta WhatsApp Cloud API send on the clinic number. Unofficial WhatsApp is banned.",
  },
  {
    key: "integrations.razorpay",
    masterId: "INT-RZP",
    kind: "clinic_toggle",
    defaultOn: false,
    owner: OWNER,
    description: "Razorpay payments (Phase 3 live cards/EMI; Phase 1 uses manual UPI).",
  },
  {
    key: "integrations.sms_otp",
    masterId: "INT-SMS",
    kind: "clinic_toggle",
    defaultOn: false,
    owner: OWNER,
    description: "Real SMS OTP delivery. OTP values never appear in API responses or logs (M-52).",
  },
  {
    key: "integrations.telephony",
    masterId: "INT-TEL",
    kind: "clinic_toggle",
    defaultOn: false,
    owner: OWNER,
    description: "Telephony / virtual number (voice features are Phase 3, gated by the 20-call Hindi test).",
  },
];

/** Phase 1 — 62 features. Count is asserted in tests. */
export const PHASE1_FLAGS: readonly FlagDef[] = [
  // Patient file + chart (11)
  f("patients.records", "A1", "Patient register and records.", { core: true }),
  f("chart.fdi", "A2", "FDI dental chart."),
  f("chart.perio", "A3", "Periodontal chart."),
  f("treatment.plan_estimate", "A4", "Treatment plan with estimate and approval."),
  f("booking.calendar", "A5", "Clinic calendar and appointments.", { core: true }),
  f("clinical.erx", "A7", "Electronic prescriptions."),
  f("clinical.rx_safety", "A8", "Prescription safety checks and allergy banner."),
  f("clinical.voice_note", "A16", "Voice-to-note with doctor approval."),
  f("platform.offline_sync", "A20", "Offline-first writes with outbox sync."),
  f("platform.export", "A21", "Full clinic data export. Always available, even when paused."),
  f("platform.roles_audit", "A22", "Roles and audit log.", { core: true }),

  // Booking + portal (11)
  f("booking.online", "B1", "Online booking with chair + duration checks."),
  f("booking.link_widget", "B2", "Booking link, QR and optional one-line widget (Raasta A)."),
  f("booking.waitlist", "B3", "Waitlist with auto-fill on cancellation."),
  f("portal.patient", "B4", "Patient portal (own record only)."),
  f("portal.intake_consent", "B5", "Online intake and consent forms."),
  f("patients.family", "B6", "Family accounts."),
  f("booking.smart_slots", "B7", "Smart slot suggestions."),
  f("booking.noshow_score", "B8", "No-show risk score (operational signal, never a diagnosis)."),
  f("portal.journey", "B10", "Treatment journey tracker for patients."),
  f("booking.qr_checkin", "B11", "QR check-in at the clinic."),
  f("booking.kiosk_qr", "A27", "Kiosk QR for walk-ins."),

  // WhatsApp + reviews (8) — sends depend on the Meta integration.
  f("messages.reminders", "C1", "Appointment reminders (-24h / -2h, deduplicated).", {
    dependsOn: ["integrations.whatsapp_meta"],
  }),
  f("messages.recall", "C2", "Six-month recall (maximum 2 attempts).", {
    dependsOn: ["integrations.whatsapp_meta"],
  }),
  f("messages.missed_call", "C3", "Missed-call rescue reply.", {
    dependsOn: ["integrations.whatsapp_meta"],
  }),
  f("bot.scoped", "C6", "Scoped WhatsApp bot (6 flows, banned answers blocked, human handoff).", {
    dependsOn: ["integrations.whatsapp_meta"],
  }),
  f("messages.broadcast", "C8", "Opt-in broadcast with STOP handling.", {
    dependsOn: ["integrations.whatsapp_meta"],
  }),
  f("reviews.requests", "C10", "Review requests to every patient equally (no gating).", {
    dependsOn: ["integrations.whatsapp_meta"],
  }),
  f("reviews.replies", "C11", "Review reply assistance."),
  f("messages.followup_dashboard", "C13", "Follow-up dashboard for pending treatment and dues."),

  // Clinical record (6)
  f("clinical.lab_tracker", "A9", "Lab work tracker."),
  f("clinical.lab_thread", "A10", "Lab communication thread."),
  f("clinical.xray_vault", "A11", "X-ray vault (record only; AI diagnosis is NEVER)."),
  f("clinical.photo_timeline", "A12", "Clinical photo timeline (record only; never marketing)."),
  f("clinical.symptom_guide", "D8", "Symptom guide (information only, never a diagnosis)."),
  f("clinical.care_cards", "D10", "Post-treatment care cards."),

  // Money (8)
  f("billing.invoices", "A6", "Billing with GST-ready invoices."),
  f("payments.upi_qr", "E1", "UPI QR and pay-links."),
  f("billing.packages", "E2", "Prepaid treatment packages."),
  f("billing.expenses", "E7", "Expense and payables ledger (clinic admin only)."),
  f("billing.tally_csv", "E9", "Tally CSV export."),
  f("billing.chair_pnl", "E10", "Chair-wise profit and loss."),
  f("billing.gst", "J5", "GST handling for India."),
  f("payments.upi_first", "J6", "UPI-first payment flow."),

  // Growth basics (6)
  f("growth.gbp", "F1", "Google Business Profile tab and tools."),
  f("growth.social_calendar", "F3", "Social content calendar."),
  f("growth.referral_tracking", "F7", "Referral tracking (no rewards, no loyalty points)."),
  f("growth.book_links", "F9", "Book links and QR codes."),
  f("ops.morning_huddle", "A25", "Morning huddle digest."),
  f("ops.controlling_dashboard", "A26", "Controlling dashboard including Leak Meter."),

  // Operations (10)
  f("ops.sterilization", "G1", "Sterilization log."),
  f("ops.biomedical_waste", "G2", "Biomedical waste log."),
  f("ops.checklist", "G3", "Daily clinic checklist."),
  f("ops.equipment", "G4", "Equipment log."),
  f("ops.licences", "G5", "Licence tracker with expiry alerts."),
  f("ops.attendance", "G6", "Staff attendance."),
  f("ops.roster", "G7", "Staff roster."),
  f("ops.inventory", "G8", "Inventory tracking."),
  f("ops.dpdp", "G9", "DPDP consent, export and erasure flows."),
  f("ops.analytics", "G10", "Clinic analytics (own numbers only)."),

  // India base (2)
  f("platform.hindi_parity", "J7", "Full Hindi/English parity."),
  f("platform.whatsapp_first", "J8", "WhatsApp-first patient contact."),
];

export const ALL_FLAGS: readonly FlagDef[] = [...PHASE1_FLAGS, ...INTEGRATION_FLAGS];

const BY_KEY = new Map(ALL_FLAGS.map((d) => [d.key, d]));

export function flagDef(key: string): FlagDef | undefined {
  return BY_KEY.get(key);
}

export function isKnownFlag(key: string): boolean {
  return BY_KEY.has(key);
}

/**
 * NEVER list — these keys must never exist in the registry.
 * Kept as data so tests can assert absence and reviewers can see the boundary.
 * (Phase/Toggle §1 NEVER-12 + Product Lock §5.)
 */
export const NEVER_KEYS: readonly string[] = [
  "ai.xray_diagnosis",
  "marketing.before_after",
  "marketing.smile_preview",
  "billing.per_lead_fee",
  "billing.per_patient_fee",
  "marketing.discount_inducement",
  "reviews.gating",
  "growth.referral_rewards",
  "growth.loyalty_points",
  "marketing.school_camp_funnel",
  "bot.general_purpose",
  "integrations.whatsapp_unofficial",
  "ai.aligner_judgement",
  "billing.zero_percent_trap",
  "insurance.us_verification",
];
