# Dentuno — Dental Clinic Operating System
## Project Overview

**Pack date:** 6 December 2026 · **Product name:** Dentuno · **Product Lock:** APPROVED 4 December 2026, 23:58 IST

> This document is written for a reader with zero prior context. Every number in it is taken from the source files in this pack and labelled with its evidence status. Anything that has not been verified with a real customer or a live system is marked **UNVERIFIED** or **NOT PROVEN** — it must not be read as fact.

---

## 1. What we are building, why, and for whom

**Dentuno is a worldwide dental clinic operating system (SaaS)** — one system that runs the whole clinic day: patient records, dental charting, treatment plans, appointments, billing, lab tracking, X-ray records, and patient communication over WhatsApp.

**Core value (one line):** *"WhatsApp-first clinic OS, flat price, website badle bina"* — a WhatsApp-first clinic OS at a flat price, without changing the clinic's existing website (Product Lock §1.3).

**The three parts of one system** (Product Lock §1.4):
1. **Website** — only for clinics that have none (new website ₹9,999–14,999 one-time, audit first). Clinics that already have a website keep it untouched: Dentuno connects through a booking link, QR code, and optional one-line widget ("Raasta A" — the default, safest path).
2. **Clinic OS** — patient register, FDI/perio dental chart, treatment plan + estimate, billing + GST + UPI QR, lab tracker, X-ray vault, reminders/recall/reviews/waitlist, reports. Phase 1 = 62 features.
3. **WhatsApp Bot** — on the clinic's own number, **official Meta Cloud API only**: enquiry → booking, confirmation + reminders (−24h/−2h), missed-appointment follow-up (max 2), 6-month recall, review request (no incentive), emergency pain → same-day slot + human handoff.

**Form factor:** Web app + PWA (runs in the browser, installs on the phone, no app-store fee). Native app later. Extension in Phase 3.

**Who it is for:**
- **First customer:** 1–2 chair dental clinics in India (Jaipur first) with no website or a broken one, running on paper registers/Excel, with patients arriving on WhatsApp.
- **Worldwide customer:** Small clinics in WhatsApp-heavy countries — Middle East, South-East Asia, Latin America first; UK/EU after GDPR work; US last (HIPAA cost).
- **Who it is NOT for:** Large hospital chains (they have their own IT) and US insurance/RCM clinics (Dentuno does not file insurance claims — stated on day one).

**The pain it solves** (Product Lock §1.2):
- Patients ask on WhatsApp, replies come late → the patient goes to another clinic. (5-minute reply benchmark: 34% booking vs 3% at 24 hours — INDUSTRY BENCHMARK, vendor-reported.)
- Missed call = lost patient; nobody does 6-month recalls; half-finished treatments stall; bills stay unpaid. The **Leak Meter** shows this stuck money as one number (proven pattern from veterinary software — INDUSTRY BENCHMARK).
- Software exists in the market (MolarPlus ₹399/mo, VERIFIED 2026-12-02), but nobody *runs* WhatsApp booking-reminder-recall for the clinic. That gap is the opening.

**Target / aim:** Worldwide startup. India service revenue first (Jaipur clinics, flat-fee service), worldwide self-serve software second. The product must be built to a standard where flaws are found by our own independent checks before any customer finds them.

---

## 2. Current status (honest)

| Area | Status |
|---|---|
| **Planning** | **Complete.** Master File (35 departments, 96 roles, Mistake Registry M-01…M-143), Product Lock APPROVED 2026-12-04, 113 features phase-mapped, 14 algorithms designed, 32 skills written. |
| **Backend (Lanes A–D)** | **Built on staging, 58/58 tests PASS** (isolation, toggle, CSRF, OTP-bot, billing). Verified by code inspection 2026-12-05 (`03_WORKFLOW/first-response-2026-12-05/03_PRODUCT_DISCOVERY.md`). Staging Supabase (Mumbai). Test clinics A/B seeded. |
| **Frontend** | **NOT built.** Only placeholder `/` and `/login` pages exist in the repo — throwaway, not product UI. No design system/tokens in repo yet. |
| **Brand — Direction A** | **Concepts built, NOT FINAL.** Founder picked Direction A "Premium Precision" on 2026-12-05 05:08 IST. Concepts (brand DNA, 3 logo variants, tokens, 3 screens) are in `03_WORKFLOW/direction-a-concepts/` — all marked NOT FINAL. Directions B and C are closed. |
| **Founder picks still owed** | Logo variant **A1 / A2 / A3** (A1 Grid-D Node recommended; A2 strongest at 16px), tagline, dark-theme decision. Frontend build starts only after founder approval of the visuals. |
| **Live / production** | **Nothing is live.** No paying clinic yet. Real WhatsApp sending, Razorpay wiring, X-ray file storage are schema/contract-ready, not connected. |
| **Shivaaye Dental Hospital** | **Pilot-to-impress only — NOT a closed client** (founder correction 2026-12-02). Its build lives in a separate chat. **No Shivaaye client/patient data is included in this pack.** |

**Brand facts (delegated picks, founder may change):** Name **Dentuno** ("Dentu" is never used). Logo **L1 Molar Mark** (teal tile, white geometric molar + wordmark). Accent **deep teal #0B6E79**. Design **Mono Clinical + Dynamic layer**. Note: `dentuno.com` is taken; `.in/.io/.co` were available at check time (2026-12-04). IP India trademark search is **UNVERIFIED** (portal requires OTP) — lawyer/agent search + filing is a launch gate.

**Banned words in all client-facing text:** free (say "14-day trial — no card, no charge"), painless, best, 100%, guaranteed, discount, sasta.

---

## 3. Feature list — 113 unique features

The master catalogue has **122 rows = 113 unique features** (122 − 9 cross-references/duplicates), checker-verified 2026-12-02 (Master Categorized Map §1.1, §4). Full catalogue with per-feature "what it does + how it runs in India" is in `MASTER_CATEGORIZED_MAP_2026-12-02.md` §2 (Categories A–J).

### Phase 1 — Sellable Pilot: 62 features (57 Core OS + 5 product-layer)

A 1–2 chair Jaipur clinic can run its full day from Day 1: clinic opens, patient arrives, booking happens, treatment is done, bill is made, money is received, reminder goes out. Phase 1 rests on 54 HAVE features already proven in the Shivaaye pilot build (file-reported, checker recount).

| Group | Features (catalogue IDs) |
|---|---|
| Patient file + chart | A1 records, A2 FDI chart, A3 perio chart, A4 plan+estimate, A5 calendar, A7 e-Rx, A8 Rx safety, A16 voice-to-note, A20 offline+sync, A21 export, A22 roles+audit |
| Booking + portal | B1 online booking, B2 booking link/widget (Raasta A), B3 waitlist, B4 portal, B5 intake/consent, B6 family, B7 smart slots, B8 no-show score, B10 journey, B11 QR check-in, A27 kiosk-QR |
| WhatsApp + reviews | C1 reminders, C2 recall, C3 missed-call rescue, C6 scoped bot, C8 broadcast, C10 review requests, C11 review replies, C13 follow-up dashboard |
| Clinical record | A9 lab tracker, A10 lab thread, A11 X-ray vault, A12 photo timeline, D8 symptom guide, D10 care cards |
| Money | A6 billing/GST, E1 UPI QR + pay-links, E2 packages, E7 expenses, E9 Tally CSV, E10 chair P&L, J5 GST, J6 UPI-first |
| Growth (basic) | F1 Google Business Profile tab, F3 social calendar, F7 referral tracking, F9 book links, A25 morning huddle, A26 controlling dashboard |
| Operations | G1 sterilization, G2 biomedical waste, G3 checklist, G4 equipment, G5 licences, G6 attendance, G7 roster, G8 inventory, G9 DPDP, G10 analytics |
| India base | J7 Hindi parity, J8 WhatsApp-first |
| Product layer (5) | Super Admin panel (basic), multi-tenant isolation, 5 roles, Phase-1 onboarding (Muse-assisted), Raasta A default |

**Activation (not features — must go live for Phase 1 to be "live"):** Meta WhatsApp send, real OTP SMS, Supabase connect, Razorpay manual UPI pilot. Code-ready, not yet live.

### Phase 2 — Growth: 19 work-items (covering 22 catalogue features, all free code)

1. Membership / annual care plan (E3) · 2. EMI instalments + auto pay-links (E4) · 3. WhatsApp brain hybrid — rules + LLM (C7) · 4. Unscheduled-treatment auto follow-up 3/10/30 days (C13 automation) · 5. Aligner tracking — tray + photo check-in (D5/H3; AI judgement never) · 6. Teleconsult follow-ups (H1/H2) · 7. Team inbox (C9/C12) · 8. Caller WhatsApp-identification (C17) · 9. DICOM viewer (A13/D1) + X-ray organizer (A14/D2) · 10. Voice perio charting (A15/D4, Hindi accuracy test gate) · 11. ABHA M1 (J1) + HFR/HPR guide (J3) + Ayushman tagging (J4) · 12. Expense photo → category (E8) · 13. Social/GBP auto-posting (F2) · 14. Patient education library Hindi (D9) · 15. Multi-branch UI (A23) · 16. Website self-serve builder (F12) · 17. WhatsApp Embedded Signup (self-serve connect; Meta Advanced Access approval time **UNVERIFIED**).

### Phase 3 — Advanced / Paid: 7 features (cost stated upfront to the clinic)

1. AI voice receptionist Hindi (C5) — ₹4–6/min + telephony; gate: 20 real Hindi calls accuracy test · 2. Ambient AI scribe (A17) — LLM per-note cost; consent + doctor sign-off · 3. Caller-ID pop-up VoIP (C4 full) · 4. Razorpay live cards/EMI (E6) — ~2% + GST/txn, clinic KYC · 5. NBFC financing partner (E5) — written terms, commission never · 6. ABDM M2/M3 gateway (J2) · 7. Real OTP SMS (C18 — activated in Phase 1, cost counted here).

### NEVER — 12 features that will never be built (no phase, no toggle)

1. AI X-ray diagnosis / AI findings on image (A18/D3)
2. Before-after photos / smile preview / simulation (A19/F11)
3. Per-lead / per-patient / per-member fee (E11/E13/G14/B9)
4. Discount inducements
5. Review gating
6. Referral rewards / loyalty points
7. School-camps funnel (F10)
8. General-purpose AI on WhatsApp (C15 — Meta policy ban, 15 Jan 2026)
9. Unofficial WhatsApp (C16)
10. AI aligner judgement (D6)
11. Deferred-interest "0%" traps (E12)
12. Fake reviews / superlative claims

**Rule:** These features do not exist in the toggle registry at all. What is not on the board cannot be switched ON — the strongest lock. (Also: 6 N/A items that are not software features, and 8 agency services — GBP management, Review Desk, SEO, ads management, etc. — which are services, not software toggles.)

**Count check:** Phase 1 OS 57 + Phase 2 scope 22 + Paid 7 + NEVER 12 + N/A 6 + Agency 7 new (E5 shared with Paid) = 111; plus I3 (supplies tracker, Phase-2 candidate) and I5 (integrations, runs with E9 in Phase 1) = **113** ✓. C13 is one catalogue row split across Phase 1 (dashboard) and Phase 2 (automation), counted once.

---

## 4. The 14 working algorithms

Designed in `ARCHITECTURE_WORKFLOW_ALGORITHMS_2026-12-03.md` §2. Each is fixed logic the computer follows without discretion:

| # | Algorithm | What it does |
|---|---|---|
| 2.1 | **Booking** | Chair + duration aware, double-booking prevention (B1/B7) |
| 2.2 | **Reminders chain** | −24h / −2h reminders with dedupe (C1) |
| 2.3 | **Missed-call rescue** | Missed call → WhatsApp rescue (C3) + caller identification (C17, Phase 2) |
| 2.4 | **Recall** | 6-month check-up recall with max attempts (C2) |
| 2.5 | **Waitlist auto-fill** | Cancelled slot auto-offered to waitlist (B3) |
| 2.6 | **Toggle resolution** | The switch-board decision order (see §5) |
| 2.7 | **Billing / UPI QR / Pay-links** | Chair-side payment (A6/E1) + Razorpay (E6, Phase 3) |
| 2.8 | **Leak Meter** | Stuck-money calculation — overdue patients + unbooked plans as one number (Out-of-Box Rank 1) |
| 2.9 | **Morning huddle digest** | Daily clinic digest (A25) |
| 2.10 | **WhatsApp bot flows** | 6 flows, banned answers, human handoff (C6; C7 brain Phase 2) |
| 2.11 | **Onboarding / Migration pipeline** | Paper register → system, 14-day playbook (see §6) |
| 2.12 | **Support L0 → L3 routing** | Support escalation logic (see §6) |
| 2.13 | **Incident severity flow** | SEV1–SEV4 handling |
| 2.14 | **Release / Canary / Rollback flow** | Slow rollout, safe rollback |

**Architecture (Option 1 — LOCKED, founder decision 2026-12-03):** One shared database; every table carries `clinic_id` + `branch_id`; Row-Level Security deny-by-default; role comes only from JWT `app_metadata`; **fail-closed** (unknown role/feature = OFF, never open). A 2-clinic isolation test runs on every new table — **FAIL = no launch** (M-06). Five roles: Super Admin (platform — never sees patient medical data), Clinic Admin, Doctor, Reception, Patient.

---

## 5. Toggle system + build lanes (how features are built and managed)

### Toggle system — four different switches, never mixed into one boolean

1. **Kill Switch (master lock)** — "Turn it off for everyone, now." Super Admin only. Works in seconds, no new code.
2. **Entitlement (plan right)** — "Has this clinic paid for this?" Comes from billing (Pilot/Tier 1/2/3), not from a toggle. Flag ON but not in plan → feature shows "locked" (upsell), never an error.
3. **Clinic Toggle (shop switch)** — "Will this run in my clinic?" Clinic Admin controls within entitlement.
4. **Release Flag (pilot-first rollout)** — New feature goes to 1 pilot clinic first, then spreads. Temporary: owner + remove-by date mandatory.

**Decision order (always this order):** ① Kill switch ON → OFF for all. ② NEVER → no switch exists, always OFF. ③ Plan entitlement → no right = OFF (locked view). ④ Clinic setting → runs as set. ⑤ Branch setting → runs within clinic setting. ⑥ Release ring (deterministic hash of clinic — same clinic always gets the same answer; never random). ⑦ Registry default (old features ON, new integrations OFF).

**Hard rules:** Role can only *reduce* (reception never sees the Money tab even if the clinic toggle is ON); role never flips a switch. OFF = data is never deleted; reads are never blocked (export/cleanup always works); writes are refused at the data layer with a clear `feature_off` response + audit log (not just a hidden button). OFF feature's tab disappears completely — no empty page, no dead link, no 404 (old links show a friendly "not available, contact clinic" page). Every toggle change is audit-logged (who, when, old → new, reason). Code asks one question only — `featureOn(key, {clinicId, branchId, role})` — so a future flag tool can be adopted without code changes. (Full design: `PHASE_TOGGLE_VALIDATION_DESIGN_2026-12-02.md` §2–3; validation: 12-point per-feature checklist + 8-test toggle matrix + user-test in every role, §4.)

### Build lanes (Stage 2 — Phase 1 Build, in order)

| Lane | Scope | Status |
|---|---|---|
| **A — Foundation first** | DB schema (Option 1) → fail-closed auth → 2-clinic isolation test (FAIL = stop) → toggle engine | **Built (staging, tests PASS)** |
| **B — Core clinic flow** | Booking (chair+duration) → patient records + charts → billing/UPI | **Built (staging)** |
| **C — Patient contact** | Reminders → scoped WhatsApp bot (banned answers + human handoff) → recall/waitlist | **Built (staging); real send pending Meta** |
| **D — Platform** | Super Admin (never patient medical data) → signup/trial/pay (14-day, no-card, never auto-charge) → onboarding/migration pipeline | **Built (staging)** |

Every feature follows: alert card → build → 8-test toggle matrix → 12-point checklist → Guardian review. Build stages overall (Quality OS): Stage 0 Product Lock → 1 Brand Lock → 2 Phase 1 Build (62) → 3 Independent Check + User-Test → 4 Canary (1 clinic) → 5 Launch → 6 Operate → 7 Phase 2/3. **No date promises** — passing the gate is the time-box.

---

## 6. Operation model

### Support — L0 to L3 (skill `dentalos-support-l0-l3`, NOT PROVEN)

- **3 channels, one record:** WhatsApp business number + in-app chat + email — all into one ticket record. No record = it never happened.
- **L0 Self-service:** Hindi help pages + 30-second videos. Deflection measured.
- **L1 First response:** Login/settings/"how do I…". Ticket carries full context (clinic, screen, action, outcome, screenshot). First reply < 1 hour (INTERNAL TARGET).
- **L2 Technical:** Integration/data/billing faults, logs, reproduce. Resolution or clean L3 ticket in 4–8 hours.
- **L3 Code-level:** Code bug / database / security → fix team with evidence. Target < 5% of all tickets (INDUSTRY BENCHMARK).
- **SEV1** (everything down / data risk) → Incident Commander + founder immediately. Anyone can stop the line on danger.
- **Weekly loop:** Top-5 complaints → Product; every bug → Mistake Registry. Ticket closes only when the clinic confirms or evidence shows resolution.
- **SLA (INTERNAL TARGET):** P1 first reply 15 min · P2 1 hr · P3 4 hrs · P4 1 day. Hours 9am–9pm IST, 7 days — no false 24×7 promise. Patient medical details never in support chat (DPDP).

### Onboarding / Migration — 14-day activation playbook (skill `dentalos-onboarding-migration`, NOT PROVEN)

- **Day 0:** Clinic details (board name, timings, doctors), doctor-confirmed fees (never example values), rate-card import, staff logins (3 roles), WhatsApp connect begins (Muse-assisted in Phase 1).
- **Days 1–3:** Paper/Excel/old-PMS export → phone dedupe report shown to the clinic (phone = identity; duplicates merged in front of the clinic) → FDI conversion (**unknown stays unknown — never guessed**) → import → **clinic counts and signs off in writing** (no sign-off = not live).
- **Day 3:** First message — test on the clinic's own number, then first real reminder (approved template only).
- **Day 7:** Hands-on staff training (booking/billing/reminder) + Hindi 2-minute videos; first win (Google profile/review) shown early.
- **Day 14:** First real patient booking through the system = **activation PASS**. Not done = stuck step recorded, founder informed, churn-save begins.
- **Day 30:** Leak Meter report to the clinic; kill-rule review (30 days with no recall/reminder bookings = stop — decided rule, not yet proven).
- **Free Leak Audit** is built in Days 1–3: overdue patients + unbooked plans counted and shown to the owner (the clinic's own numbers).

Benchmarks: time-to-value < 7 days healthy / > 21 days danger (INDUSTRY BENCHMARK, vendor-reported); first message 3 days / first booking 14 days (INTERNAL TARGET).

---

## 7. Mistake Registry — 143 entries (M-01…M-143)

A permanent list of every mistake that has happened or could happen — written *before* the work, each entry stating: what the mistake is, why it happens, how it shows up, and which check catches it, at which stage. **Rule: a new mistake gets a same-day entry; a repeated registered mistake = STOP + REJECT.** Full list: Master File §9 (Part 1). Owner: Guardian Agent.

**Composition:** 50 initial (seeded from real incidents, 2026-12-03) + 27 Security Cross-Check (M-51…M-77) + 41 Checker Addendums (M-78…M-118) + 24 Devil's Advocate Attack (M-119…M-142) + 1 Rulebook Addendum (M-143, 2026-12-05) = **143**.

**Themes (23 groups, A–W):**

| Group | Theme | IDs |
|---|---|---|
| A | Security / Data (most dangerous — patient data) | M-01… |
| B | False success / Data loss (showing the patient a lie = worst) | … |
| C | Analytics / Numbers (wrong number = wrong decision) | … |
| D | Toggle / Feature-flag errors | … |
| E | Research / Claims (Pre-Claim Gate failures) | … |
| F | Product-specific dangers (not yet happened — written in advance) | …M-50 |
| G | Auth / Login | M-51…M-60 |
| H | Web/API security | M-61…M-71 |
| I | Reliability | M-72…M-77 |
| J | Deploy | M-78…M-88 |
| K | Scaling / Cost | M-89…M-92 |
| L | Handover / Contract | M-93…M-97 |
| M | Database-delete safety | M-98…M-102 |
| N | AI-agent access | M-103…M-107 |
| O | Observability | M-108…M-112 |
| P | Scale / crash | M-113…M-115 |
| Q | System design decisions | M-116…M-118 |
| R | Fraudster / Cheater — business abuse | M-119…M-124 |
| S | Regulator / legal gates | M-125…M-126 |
| T | Paying-user / adoption | M-127…M-130 |
| U | Hacker — technical (defensive, own product only) | M-131…M-136 |
| V | Process / system self-failure | M-137…M-142 |
| W | Visual error class (overlap, fold, spacing, wrap, duplication, overflow) | M-143 |

Protective systems around the registry: Guardian + QA Gate veto (only founder written risk-acceptance can override, and it is logged), Devil's Advocate (7 attack personas on every major decision), 14 preventive systems in 3 waves, 10 Never-Combine rules (builder is never own checker, etc.), 55 agent charters, kill criteria/tripwires, near-miss log, andon cord (anyone can stop). Details: Master File §9–10, `GUARDIAN_OPERATING_PACK_2026-12-03.md`, `QUALITY_OPERATING_SYSTEM_2026-12-03.md`.

---

## 8. Teams — 35 departments, 96 roles, 32 skills

**Departments: 35 unique** (Team 1 Product & Engineering = 15; Team 2 Business & Operations = 22 slots → 20 unique; 2 merged departments counted once). **Roles: 96 unique** (95 deduped 2026-12-03 + Phone Visual Auditor added 2026-12-05). Every role is Intermediate/Advanced level only — beginner never. Day 1 must-haves are 8 (Leadership, Product, Design, Engineering, QA + Independent Audit, DevOps, Sales, Onboarding/Migration + external CA/Lawyer); the rest switch ON stage-wise (Pilot → 10 → 100 → 1000 clinics). Full per-department detail: Master File §7.

**Team 1 — Product & Engineering (15):** 1 Research & Intelligence · 2 Product Management · 3 Design · 4 Frontend Engineering · 5 Backend Engineering · 6 Database/Data Engineering · 7 Mobile/PWA · 8 AI/LLM Engineering · 9 API/Integrations · 10 DevOps/SRE/Platform · 11 QA Engineering · 12 Security Engineering · 13 Independent Audit · 14 Release Management · 15 Technical Writing/Documentation *(merged with Team 2 Documentation/Help Centre — counted once)*.

**Team 2 — Business & Operations (20 unique):** 16 Leadership/Founder Office · 17 Sales · 18 Marketing · 19 Product Marketing · 20 SEO/GEO/AEO + Content · 21 Customer Success · 22 Onboarding & Migration *(Implementation merged — counted once)* · 23 Customer Support (L0–L3) · 24 Solutions/Sales Engineering · 25 Partnerships-as-Channels & Integrations · 26 RevOps · 27 Data Analytics/BI · 28 Finance & Accounting · 29 Billing Operations · 30 Legal & Compliance/GRC · 31 HR/People · 32 Internal IT/Admin · 33 Community · 34 Vendor Management · 35 Pricing & Packaging.

**Expert-Mandatory:** 17 work areas covering 21 roles (e.g. Auth & Roles Owner, CA, Lawyer + Compliance/Privacy Lead + DPO + GRC Lead) — these need expert sign-off, never intermediate judgement alone.

### The 32 skills (`~/workspace/custom-skills/dentalos-*/` — names + one-line purpose; full skill files are not copied into this pack)

| # | Skill | Purpose |
|---|---|---|
| 1 | dentalos-ai-llm-guardrails-voice | Scoped bot guardrails — banned answers never given |
| 2 | dentalos-backend-api-toggles | Fail-closed backend/API + toggle engine |
| 3 | dentalos-billing-ops | Collecting fees from clinics |
| 4 | dentalos-channels-intro-only | Distribution channels — introductions only, never partnerships |
| 5 | dentalos-community | Dentist community (1000-clinic stage) |
| 6 | dentalos-company-metrics | Company-facing analytics — reading our own numbers |
| 7 | dentalos-customer-success | Retention — keeping clinics |
| 8 | dentalos-database-multitenant-data | Multi-tenant data — one clinic's data never reaches another |
| 9 | dentalos-design-branding-system | Branded, aesthetic, easy design — never generic |
| 10 | dentalos-devops-sre-platform | Keeping it live, incident handling, cost watch |
| 11 | dentalos-finance-ca-pack | Company accounts with the CA |
| 12 | dentalos-frontend-engineering | Phone-perfect, fast frontend, every state clean |
| 13 | dentalos-help-centre-hindi | Hindi help centre — clinic staff self-serve |
| 14 | dentalos-hiring-first-roles | First hires (later stage) |
| 15 | dentalos-independent-audit-guardian | Builder ≠ checker, with veto |
| 16 | dentalos-internal-it-access | Internal IT & access security |
| 17 | dentalos-legal-compliance-check | Legal compliance checks (Expert-Mandatory) |
| 18 | dentalos-marketing-legal | Marketing within the law |
| 19 | dentalos-onboarding-migration | Paper register → system migration |
| 20 | dentalos-positioning-battlecards | Positioning — what to say, why clinics buy |
| 21 | dentalos-pricing-packaging | Pricing decisions (founder decision, with research) |
| 22 | dentalos-product-management | What gets built, in what order, what never |
| 23 | dentalos-qa-toggle-user-test | QA — toggle matrix + user-test in every role |
| 24 | dentalos-release-canary-rollback | Slow release, safe rollback |
| 25 | dentalos-research-intelligence | Coverage-first research — finding the truth |
| 26 | dentalos-revops | Revenue operations — full money flow in one system |
| 27 | dentalos-sales-engineering | Technical demos (implementation's technical side) |
| 28 | dentalos-sales-walkin | Walk-in sales at clinics (founder-led) |
| 29 | dentalos-security-defensive-audit | Defensive security audit of our own product |
| 30 | dentalos-seo-geo-content | SEO/GEO/AEO + content — found on Google and AI answers |
| 31 | dentalos-support-l0-l3 | Support L0–L3 with records |
| 32 | dentalos-vendor-register | Vendor management — Meta / Supabase / Razorpay / Telecom |

Skills are currently **DESIGNED**; they become **PROVEN** only through pilot + independent checker.

---

## 9. Pricing (all labelled — nothing is proven yet)

| Price | Status |
|---|---|
| Jaipur service pilot: **₹4,999 / 30 days** (first 2 clinics, advance UPI) | **DECIDED 2026-11-29, NOT PROVEN** |
| Tier 1 **₹7,999/mo** (floor — never below) · Tier 2 **₹12,999/mo** · Tier 3 **₹19,999/mo**; GST extra; message/ad costs pass-through at actuals; 3-month advance −10% | **DECIDED, NOT PROVEN** |
| New website **₹9,999–14,999** (only when no website exists; audit first) | **DECIDED, NOT PROVEN** |
| India software-only self-serve test **₹999/mo** | **PROPOSED test price** — to be proven by pilot |
| Worldwide **$29/mo** flat (Middle East first step) | **PROPOSED test price** — $19–49 band is empty (MolarPlus $5–15 VERIFIED vs Open Dental $89 VERIFIED, 2026-12-02) |
| Platform floor before first paying clinic: Vercel Pro $20 + Supabase Pro $25 ≈ $45/mo + domain | **VERIFIED prices 2026-12-03** |
| Razorpay: domestic 2% + GST, intl card 3% + GST, Subscriptions +~0.99% | **VERIFIED 2026-12-02** (official pages) |
| Meta WhatsApp India: utility ₹0.115, marketing ₹0.8631 + GST; first 1,000 service msgs free | **VERIFIED eff. 1 Oct 2026** |
| US HIPAA platform floor ~$1,320/mo | **UNVERIFIED** (secondary source) — hence US last |

**Pricing pick (PROPOSED, founder approval pending): Option C hybrid** — India service + global lite (₹999/$29 test). Option A ($5/$10/$15 MolarPlus-mirror) was **rejected by research** (MolarPlus already owns that space; $5 cannot fund solo support). 14-day no-card trial for self-serve — **never auto-charge**. Kill rule K-1: no booked appointments from recall/reminders in 30 days → STOP and rethink the model.

**First 10 customers:** (1) Shivaaye = pilot-to-impress (not a closed client); (2) Jaipur walk-ins (founder knows dentists personally; Free Leak Audit first, then pitch; vendor-gap check mandatory); (3) pilot offer ₹4,999/30 days. **Demand proof today: our own proof is zero** — market proof is vendor-reported (MolarPlus 500+ clinics, Clerri 25,000+ dentists). Pilot proof is still to come.

---

## 10. Rules (non-negotiable)

1. **NEVER list (§3)** — 12 features never built, no toggle, no exception. Any feature touching the NEVER list is killed.
2. **Flat-fee only.** Per-lead / per-patient / per-member fees are **banned** (law + our rule: DCI 2014 Code clauses 8.1–8.6 + NDC advisory 14 Oct 2026, as of 2026-12-03 — exact clause text for 8.1.3/8.6.1 still **UNVERIFIED**, lawyer to confirm). Discount inducements, before-after marketing, review gating, referral rewards — all banned.
3. **Official Meta WhatsApp Cloud API only.** Unofficial WhatsApp (C16) never. General-purpose AI on WhatsApp never (Meta policy ban 15 Jan 2026). Bot never gives diagnosis, medicine names/doses, prices/ranges, or result promises; clinical topics hand off to a human.
4. **Fail-closed security.** Unknown role/feature = OFF. Flags are never a security boundary — server-side RLS is the lock. Super Admin never sees patient medical data. Patient data is never deleted by toggling OFF; clinic data always belongs to the clinic (export guaranteed).
5. **No fake-live claims.** What is not connected is not called live. Every figure carries its label (VERIFIED / DECIDED-NOT-PROVEN / PROPOSED / UNVERIFIED / INTERNAL TARGET / INDUSTRY BENCHMARK).
6. **Independent check before "done."** Builder ≠ checker. Guardian holds written veto; only founder written risk-acceptance overrides (logged). Nothing is called ready until user-tested in every role (patient, doctor, reception, clinic admin, super admin, developer, designer, QA, support).
7. **No partnerships.** Solo-owned models only; channels are introductions only.
8. **Kill rules:** K-1 pilot (30 days, no recall/reminder bookings → STOP) · K-2 voice (20-call Hindi test fail → kill voice) · K-3 membership (lawyer check fail → no launch) · K-4 Meta (no Advanced Access → no self-serve promise) · Isolation test FAIL → no launch, no exception.

---

## 11. Terms & Conditions — status

**No Terms & Conditions / Privacy Policy file exists yet.** A search of the product workspace (excluding vendor code) on 2026-12-06 found no T&C, privacy-policy, or legal document file. **Status: draft — lawyer review pending.** CA + lawyer engagement is mandatory before launch (Master File §12, decision 6; fees still UNVERIFIED). Related open legal items: liability cap in client contracts (M-97 — a 10× pattern is proposed, lawyer to finalise), AI-disclosure policy (M-96 — founder policy decision), membership-plan terms (lawyer check gate K-3), DCI/NDC exact clause text (lawyer to confirm from source PDF).

---

## 12. Open decisions + UNVERIFIED items

### Founder decisions still owed (Master File §12 + Direction A round)

1. **Logo variant A1 / A2 / A3** (A1 recommended) + **tagline** (T1 "Precision for Every Practice." recommended) + **dark theme** yes/no + token-file merge — frontend build waits on these.
2. **Worldwide pricing pick** — Option C hybrid recommended (India service + ₹999/$29 test); not yet approved.
3. **Voice receptionist paid pilot** — small test on a test number (never a clinic number); Hindi accuracy must be proven on 20 real calls first (K-2).
4. **Membership + EMI first in Phase 2?** — recommended yes, after lawyer check (K-3).
5. **CA + lawyer engagement** — mandatory before launch; fees UNVERIFIED.
6. **Meta App Review application** — apply early; approval time UNVERIFIED (biggest blocker).
7. **AI-disclosure policy** (M-96) — founder's policy call.
8. **Liability cap** (M-97) — lawyer to finalise.
9. **Name clearance** — IP India trademark search + filing (launch gate; `dentuno.com` taken).

*Already decided:* Super Admin Option 1 (shared DB + RLS) 2026-12-03 · Product Lock APPROVED 2026-12-04 · Direction A picked 2026-12-05.

### UNVERIFIED register — 86 distinct items (Master File §11)

A product-critical 24 + B vendor prices 33 + C resources/tools 17 + D benchmarks/systems 12 = **86**. Highlights (full list in Master File §11 — none of these may be stated as fact):

- Meta Advanced Access approval time (A2) · US HIPAA platform floor ~$1,320/mo (A10, secondary source) · $29/$49 willingness-to-pay (A11) · Exotel per-minute rate (A12) · Bajaj subvention terms (A13) · affiliate commission legality (A14) · GST threshold/export GST-LUT-FIRC for our exact case (A15) · CA + lawyer Jaipur fees (A16) · Stripe India invite (A17) · Merchant-of-Record India eligibility + fees (A18) · UAE PDPL / Brazil LGPD / SE-Asia data laws (A19) · DCI/NDC exact clause text (A8) · IP India trademark availability for "Dentuno" · Hindi voice accuracy · onboarding/support playbooks (NOT PROVEN — first real clinic is the test) · real iPhone Safari behaviour (UNVERIFIED) · reception-role live test user (not yet created).

**Honest bottom line:** Planning is complete and the backend foundation is built and tested on staging. The frontend is not built, the brand is not final, pricing is decided-but-not-proven, and demand proof is zero until the pilot runs. This pack exists so an independent reviewer can attack exactly those gaps.

---

## Pack map (where everything is)

```
PROJECT_PACK_2026-12-06/
├── 01_Screenshots/            Direction A concept screenshots (laptop + phone) + First-Response direction boards
├── 02_Code/
│   └── dentuno-code.zip       Backend Lanes A–D code (staging-tested)
├── 03_DOCS/                   ← this folder
│   ├── PROJECT_OVERVIEW.md    ← you are here
│   ├── MASTER_FILE_DENTAL_OS_2026-12-03.md            (35 depts, 96 roles, Registry M-01…M-143, §11 UNVERIFIED, §12 decisions)
│   ├── PRODUCT_LOCK_DENTAL_OS_2026-12-04.md           (APPROVED lock: for whom, pain, price, kill rules)
│   ├── ARCHITECTURE_WORKFLOW_ALGORITHMS_2026-12-03.md (architecture + 14 algorithms + dept workflows)
│   ├── QUALITY_OPERATING_SYSTEM_2026-12-03.md         (roadmap, stages, Guardian/Devil's Advocate, lanes)
│   ├── GUARDIAN_OPERATING_PACK_2026-12-03.md          (alert cards, checklists, DA runbook, registry rules)
│   ├── MASTER_CATEGORIZED_MAP_2026-12-02.md           (122-row catalogue, pricing economics, UNVERIFIED register)
│   ├── PHASE_TOGGLE_VALIDATION_DESIGN_2026-12-02.md   (phases, toggle system, validation gates)
│   └── PRODUCT_SUMMARY_2026-12-02.md                  (first summary: ready vs to-build, Raasta A/B/C)
├── 03_Details/MD_Files/       (parallel copy set + brand files: BRAND_DNA_A, VDL_A, security cross-check, M-141 decision, production control)
└── CHATGPT_AUDIT_PROMPT.md    Ready-to-paste independent audit prompt
```

*Source files in 03_DOCS are copies of the originals (copied 2026-12-06; originals unmodified). For safe external sharing, the founder's personal phone number and personal GitHub username have been redacted in the copies (marked `[founder number redacted]` / `[founder GitHub redacted]` — 5 redactions across 3 files); no other content was changed. Language note: source files are in Hinglish (founder's working language); this overview is in professional English. Where a source figure is quoted, the section reference is given so any claim can be traced back.*
