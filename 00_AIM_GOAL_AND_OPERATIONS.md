# Dentuno — Aim, Goal & Operations

**Repo published:** 7 December 2026 · **Product:** Dentuno (Dental OS) · **Product Lock:** APPROVED 4 December 2026, 23:58 IST

> **Read this first.** This is the one-page operating picture: what we are building, why, how it will run day to day, and what is honestly NOT done yet. Every number carries its evidence label. Full detail: [DOCS/PROJECT_OVERVIEW.md](DOCS/PROJECT_OVERVIEW.md) and [DOCS/MASTER_FILE_DENTAL_OS_2026-12-03.md](DOCS/MASTER_FILE_DENTAL_OS_2026-12-03.md).

---

## 1. Aim & goal

**Aim:** Build **Dentuno** — a worldwide dental clinic operating system (SaaS) that runs the whole clinic day in one system: patient records, dental charting, treatment plans, appointments, billing, lab tracking, X-ray records, and patient communication over WhatsApp.

**Core value (one line):** *"WhatsApp-first clinic OS, flat price, website badle bina"* — a WhatsApp-first clinic OS at a flat price, without changing the clinic's existing website.

**Goal (sequence):**
1. **India first** — 1–2 chair clinics in Jaipur, flat-fee service model; prove the pilot (booked appointments from reminders/recall in 30 days, or stop — kill rule K-1).
2. **Worldwide second** — self-serve software for WhatsApp-heavy countries (Middle East, South-East Asia, Latin America first; UK/EU after GDPR work; US last because of HIPAA cost).

**The pain it solves:** patients ask on WhatsApp and replies come late, missed calls lose patients, 6-month recalls never happen, half-finished treatments stall, bills stay unpaid. The **Leak Meter** shows this stuck money as one number. Existing software (e.g. MolarPlus ₹399/mo, VERIFIED 2026-12-02) stores records but does not *run* WhatsApp booking-reminder-recall for the clinic — that gap is the opening.

**Honest status today:** Planning complete; backend Lanes A–D built and tested on staging (**58/58 tests PASS**); **frontend NOT built** (placeholder pages only); brand Direction A concepts built but **NOT FINAL**; **nothing is live, no paying clinic yet, demand proof is zero** until the pilot runs.

---

## 2. What we are doing — the product in three parts

1. **Website** — only for clinics that have none (₹9,999–14,999 one-time, audit first). Clinics with an existing website keep it untouched: Dentuno connects via booking link + QR + optional one-line widget ("Raasta A", the default).
2. **Clinic OS** — patient register, FDI/perio dental chart, treatment plan + estimate, billing + GST + UPI QR, lab tracker, X-ray vault, reminders/recall/reviews/waitlist, reports. **113 unique features** phase-mapped: Phase 1 = 62 (sellable pilot), Phase 2 = 19 work-items (growth), Phase 3 = 7 (paid, cost stated upfront), **NEVER = 12** (never built, no toggle exists).
3. **WhatsApp Bot** — on the clinic's own number, **official Meta Cloud API only**: enquiry → booking, confirmation + reminders (−24h/−2h), missed-appointment follow-up (max 2), 6-month recall, review request (no incentive), emergency pain → same-day slot + human handoff. The bot never gives diagnosis, medicine names/doses, prices, or result promises.

**Form factor:** Web app + PWA. **Architecture (locked):** one shared database, `clinic_id` + `branch_id` on every table, Row-Level Security deny-by-default, role only from JWT `app_metadata`, fail-closed. A 2-clinic isolation test runs on every new table — **FAIL = no launch**.

**How features are built and managed — the toggle system.** Four separate switches, never mixed: Kill Switch (Super Admin, off-for-everyone) → Entitlement (plan right from billing) → Clinic Toggle (clinic admin, within entitlement) → Release Flag (pilot-first rollout). Decision order is fixed; OFF never deletes data; reads are never blocked; writes are refused at the data layer with audit log. Code asks one question only: `featureOn(key, {clinicId, branchId, role})`. (Full design: [DOCS/PHASE_TOGGLE_VALIDATION_DESIGN_2026-12-02.md](DOCS/PHASE_TOGGLE_VALIDATION_DESIGN_2026-12-02.md).)

**Build lanes (in order):** Lane A Foundation (schema → fail-closed auth → isolation test → toggle engine) → Lane B Core clinic flow (booking, records, billing) → Lane C Patient contact (reminders, bot, recall/waitlist) → Lane D Platform (Super Admin, signup/trial/pay, onboarding pipeline). All four lanes are built on staging; real WhatsApp sending, Razorpay wiring and X-ray file storage are schema/contract-ready, **not connected**.

---

## 3. How it will operate day to day

### Support — L0 to L3 (playbook written, NOT PROVEN)

- **3 channels, one record:** WhatsApp business number + in-app chat + email → one ticket record. No record = it never happened.
- **L0 Self-service:** Hindi help pages + 30-second videos.
- **L1 First response:** login/settings/"how do I…" — first reply < 1 hour (INTERNAL TARGET).
- **L2 Technical:** integration/data/billing faults — resolve or hand a clean ticket to L3 in 4–8 hours.
- **L3 Code-level:** code/database/security → fix team with evidence; target < 5% of tickets.
- **SEV1** (down / data risk) → Incident Commander + founder immediately; anyone can stop the line.
- **SLA (INTERNAL TARGET):** P1 first reply 15 min · P2 1 hr · P3 4 hrs · P4 1 day; hours 9am–9pm IST, 7 days — no false 24×7 promise. Patient medical details never in support chat.

### Onboarding / Migration — 14-day activation playbook (written, NOT PROVEN)

- **Day 0:** clinic details, doctor-confirmed fees, rate-card import, staff logins, WhatsApp connect begins.
- **Days 1–3:** paper/Excel/old-PMS export → phone dedupe report shown to the clinic → import → **clinic counts and signs off in writing** (no sign-off = not live). Free Leak Audit built in here (clinic's own numbers).
- **Day 3:** first real reminder on the clinic's own number (approved template only).
- **Day 7:** hands-on staff training + Hindi videos; first visible win.
- **Day 14:** first real patient booking through the system = **activation PASS**.
- **Day 30:** Leak Meter report; kill-rule review.

### Quality operations (always on)

- **Mistake Registry: 148 entries (M-01…M-148)** — written before the work; new mistake = same-day entry; repeat of a registered mistake = STOP + REJECT.
- **Guardian + QA Gate veto** (builder ≠ checker; only founder written risk-acceptance overrides, logged), **Devil's Advocate** attacks every major decision, **Phone Visual Auditor** measured gate on every frontend screen, kill criteria/tripwires, near-miss log.
- **35 departments / 96 roles** mapped (day-1 must-haves: Leadership, Product, Design, Engineering, QA + Independent Audit, DevOps, Sales, Onboarding/Migration + external CA/Lawyer; the rest switch ON stage-wise).

---

## 4. Roadmap — 8 stages (gates, not dates)

| Stage | What happens | Exit gate |
|---|---|---|
| **0 — Product Lock** | Customer, pain, core value, price, first-10 source, kill rules | **APPROVED 2026-12-04** ✓ |
| **1 — Brand Lock** | Name, logo, design direction locked by founder | Direction A picked 2026-12-05; **logo A1/A2/A3 + tagline + dark-theme still owed** |
| **2 — Phase 1 Build (62 features)** | Lanes A→B→C→D | Backend built on staging (58/58 tests); **frontend not built** |
| **3 — Independent Check + User-Test** | Separate checker team; user-test in every role (patient, doctor, reception, admin, super admin, developer, designer, QA, support) | FAIL = back to Stage 2 |
| **4 — Canary (1 pilot clinic)** | One real clinic, real data, measured | Pilot metrics + founder phone verdict |
| **5 — Launch** | Staged flags, per-clinic activation | Trademark search (lawyer), T&C (lawyer), Meta approvals — all launch gates |
| **6 — Operate** | Support L0–L3, onboarding pipeline, weekly feedback → Product | Churn/retention measured |
| **7 — Phase 2 / 3** | Growth features, then paid features (voice, payments) | Each behind its own gate (e.g. K-2: 20-call Hindi voice test) |

**No date promises** — passing the gate is the time-box.

---

## 5. Pricing (all labelled — nothing is proven yet)

| Price | Status |
|---|---|
| Jaipur service pilot: **₹4,999 / 30 days** (first 2 clinics, advance UPI) | **DECIDED 2026-11-29, NOT PROVEN** |
| Tier 1 **₹7,999/mo** (floor) · Tier 2 **₹12,999/mo** · Tier 3 **₹19,999/mo**; GST extra; pass-through at actuals; 3-month advance −10% | **DECIDED, NOT PROVEN** |
| New website **₹9,999–14,999** (only when none exists; audit first) | **DECIDED, NOT PROVEN** |
| India software-only self-serve test **₹999/mo** | **PROPOSED test price** |
| Worldwide **$29/mo** flat (Middle East first step) | **PROPOSED test price** |
| Platform floor before first paying clinic: Vercel Pro $20 + Supabase Pro $25 ≈ $45/mo + domain | **VERIFIED prices 2026-12-03** |
| Razorpay domestic 2% + GST; Meta WhatsApp India utility ₹0.115 / marketing ₹0.8631 + GST | **VERIFIED 2026-12-02** |

14-day no-card trial for self-serve — **never auto-charge**. A **tier-vs-phase decision is pending** (Phase/Toggle tier addendum, 2026-12-06): whether tiers only package entitlement or also change build order — founder to pick.

---

## 6. Rules (non-negotiable)

1. **NEVER list (12)** — never built, no toggle: AI X-ray diagnosis, before-after/smile preview, per-lead/per-patient fees, discount inducements, review gating, referral rewards/loyalty points, school-camps funnel, general-purpose WhatsApp AI, unofficial WhatsApp, AI aligner judgement, "0%" deferred-interest traps, fake reviews/superlative claims.
2. **Flat-fee only.** Per-lead/per-patient/per-member fees are banned (DCI Code + NDC advisory; exact clause text still UNVERIFIED — lawyer to confirm).
3. **Official Meta WhatsApp Cloud API only**, each clinic on its own number. Bot never gives diagnosis, medicine, prices, or promises; clinical topics hand off to a human.
4. **Fail-closed security.** Unknown role/feature = OFF. Super Admin never sees patient medical data. Clinic data always belongs to the clinic (export guaranteed). No demo password in production (M-144). Patient portal stays OFF until real server OTP is live (M-145).
5. **No fake-live claims.** What is not connected is not called live. Every figure carries its label (VERIFIED / DECIDED-NOT-PROVEN / PROPOSED / UNVERIFIED / INTERNAL TARGET / INDUSTRY BENCHMARK).
6. **Independent check before "done."** Builder ≠ checker; nothing is called ready until user-tested in every role and passed by the Phone Visual Auditor measured gate.
7. **No partnerships.** Solo-owned models only; channels are introductions only.
8. **Kill rules:** K-1 pilot (30 days, no recall/reminder bookings → STOP) · K-2 voice (20-call Hindi test) · K-3 membership (lawyer check) · K-4 Meta (no Advanced Access → no self-serve promise) · Isolation test FAIL → no launch.

**Open items (honest):** founder logo pick A1/A2/A3 + tagline owed · tier-vs-phase decision pending · Comment-to-DM decision pending · trademark UNVERIFIED (lawyer search = launch gate) · T&C/privacy policy do not exist yet (lawyer review pending) · Meta Advanced Access approval time UNVERIFIED · Hindi voice accuracy untested · onboarding/support playbooks NOT PROVEN (first real clinic is the test).
