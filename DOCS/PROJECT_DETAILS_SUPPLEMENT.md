# Dentuno — Complete Project Details

Prepared 2026-12-06 for an independent audit. Everything below is labelled honestly: **Implemented** (built + tested), **Planned** (specified, not built), **Proposed** (idea/pricing, not decided or not proven), **UNVERIFIED** (not yet checked). Nothing planned or proposed is presented as working.

## 1. What / Why / For whom

**Dentuno** is a dental practice management software (a "Dental OS") for dental clinics — WhatsApp-first, flat monthly price, sold as a complete package (clinic website stays unchanged; Dentuno adds a booking link + QR + optional one-line widget). Web app + PWA is the primary form.

- **Users:** dentists, clinic owners, receptionists, clinic admins, dental assistants, multi-doctor practices, dental hospitals/groups. Patients interact only through the public booking page and WhatsApp messages.
- **First market:** 1–2 chair clinics in Jaipur, India; then other WhatsApp-heavy countries; US last (HIPAA compliance cost).
- **Aim:** a premium, globally credible dental technology brand — one consistent visual language across logo, website, dashboard, mobile, components, icons, motion and documents, implementable by developers without changing the identity.
- **Pain it solves:** clinics lose money silently — missed recalls, no-shows, unbilled work, lab delays (the product's "Leak Meter" idea), scattered paper/WhatsApp chaos, double-bookings, no follow-up system.

## 2. Architecture + algorithms/logic

- **Stack:** Next.js 16 (App Router) + TypeScript strict, Supabase (Postgres + Auth, Mumbai region staging), `@supabase/ssr` server-only cookie sessions, Zod validation, Vitest tests. Versions fresh-verified at build time.
- **Tenancy (Option 1, shared database):** every entity table carries `clinic_id` + `branch_id`; Row-Level Security deny-by-default; role only from JWT `app_metadata` / membership table; fail-closed everywhere. A 2-clinic isolation test runs on every new table — failure = no launch.
- **Grants model:** revoke-all-then-minimum; no DELETE grant anywhere (soft delete only; medical records never hard-deleted); anonymous users can only INSERT a pending online booking.
- **Feature toggles:** resolution order = kill switch → NEVER list → entitlement → clinic override → branch override → rollout ring → default → role (reduce-only). 15 hard rules incl.: OFF never deletes data, reads never blocked, writes blocked at the data layer, core never gated, unknown flag id safe, mid-session flip safe, dependency OFF = paused with a clear message, no 404 ever, NEVER features have no switch at all.
- **Booking algorithm:** database exclusion constraint per chair on the time range prevents double-booking; `ends_at` is trigger-maintained so it cannot be hand-edited to bypass the guard; online (patient) bookings cannot reserve a chair and are capped at 120 minutes (anti-spam/DoS).
- **OTP:** patient mobile OTP stored only as HMAC-SHA256 (server-secret keyed); API response never contains the code.
- **WhatsApp bot:** scoped to 4 intents (timings, address, booking, human handoff); medical/price/result questions always hand off to a human; if a composed reply contains a banned word it fails closed to handoff. Official Meta Cloud API only, each clinic its own number.
- **Billing:** 14-day trial → paid; 7-day past-due grace → read-only (reads never blocked); one trial per phone and per email enforced in the database; platform invoices with `total = amount + tax` checks; support-access audit log with mandatory reason.
- **Session security (decision M-141):** httpOnly + Secure + SameSite=Lax cookies; auth only via server actions/route handlers; `getClaims()` for authorization; RLS is the real lock.

## 3. Feature inventory

113 unique features specified in total:

- **Phase 1 — 62 features** (registry implemented in code; backend tables for the core ones are live — see CODE_MAP; product screens not yet built): clinic/branch setup, staff roles, patient records, FDI tooth chart, appointments + calendar, chairs, treatment plans, prescriptions, lab case tracking, X-ray file metadata, invoices + payments, public online booking, patient OTP, WhatsApp message queue + scoped bot, reminders/recall queues, feature toggles + kill switches, subscriptions/trials, platform billing, support audit log, audit log.
- **Phase 2 — 19 features** (Planned): deeper automation, reports/analytics expansion, inventory depth, multi-branch operations.
- **Phase 3 — 7 features** (Planned): advanced/global expansion items.
- **NEVER — 12 features** (banned forever, no toggle exists): AI X-ray diagnosis · smile preview / before-after marketing · per-lead or per-patient fees (flat-fee only) · discount inducements · school-camp funnels · US insurance verification · review gating · referral rewards · loyalty points · general-purpose WhatsApp AI · unofficial WhatsApp automation · AI aligner judgement. Also never: fake claims/numbers, 0% financing traps.

## 4. Operations / how work runs

- **Quality system (8 stages):** 0 Product Lock → 1 Brand → 2 Build → 3 Independent Check + User-Test → 4 Canary (1 clinic) → 5 Launch → 6 Operate → 7 Phase 2/3.
- **Builder ≠ checker:** every build round is verified by a separate independent checker (Guardian) with veto power; a Devil's Advocate attacks the work (edge cases, abuse paths); a Bar Raiser can no-ship.
- **Gates:** 3-Pause Gate (Sign In / Time Out / Sign Out), Andon Cord (anyone can stop a deploy on defect), automated Jidoka gates (tests, banned-word grep, isolation probes), defect budget, blameless postmortems that must end in a system fix.
- **Phone Visual Auditor + Measured Visual Gate:** every frontend screen is screenshot-checked at real phone sizes (360/393/430 + laptop) with measured checks (overlap, fold, spacing tokens, tap targets ≥48px, wrap, duplication, overflow) before it can be called done.
- **5-Thing Agent Pack:** every delegated work package carries (1) Context, (2) Orchestration, (3) Evaluation, (4) Guardrails, (5) Human Oversight — no pack, no work.
- **Skills:** 32 purpose-built `dentalos-*` skill playbooks (backend/toggles, database multi-tenancy, security defensive audit, QA/user-test, design/branding, onboarding/migration, billing ops, legal compliance check, etc.) — designed and documented; each is marked proven only after a real pilot test.
- **Brand production control:** specialist roles per deliverable, P0/P1/P2 priority order (never start lower priority with an incomplete dependency), Gates A Visual / B Technical / C Consistency / D Reusability / E Delivery, version + rejection management (rejected designs are never silently reused).

## 5. Mistakes avoided (summary)

A mistake registry (M-01…M-142) is maintained; every past incident becomes a permanent gate. Examples already enforced in code/tests: cross-clinic data leakage (isolation probes on every table), double-booking via hand-edited end times (trigger guard), anonymous chair-blocking spam (chair-null + duration cap), OTP code leaking in API responses (response-scan test), trial farming (unique phone/email), CSRF via text/plain JSON (pre-parse origin check), session fixation/storage errors (M-141 server-only pattern), fake-live claims (banned; everything labelled Implemented/Planned/Proposed/UNVERIFIED), AI-looking generic design (rejected twice by the owner; benchmark-first + own-eye screenshot checks), presenting mockups as product (DEMO/NOT FINAL labels mandatory).

Guardian findings history (independent checks): Lane A PASS-WITH-FIXES (1 blocker + 3 major, all fixed), Lane B slice 1 + 2 PASS-WITH-FIXES (all fixed), Lane C PASS-WITH-FIXES (chair-block hole closed), Lane D PASS-WITH-FIXES (support-log locked, billing fails closed), First Response brand pack PASS-WITH-FIXES (composition risk fixed in Direction A round), Direction A concepts PASS-WITH-FIXES (remaining items are build-stage minors). Current test state: **58/58 passing** on staging.

## 6. Pricing (all PROPOSED, none proven)

- Jaipur service pilot: ₹4,999 / 30 days (first 2 clinics, advance UPI). Tiers: ₹7,999/mo floor, ₹12,999/mo, ₹19,999/mo (GST extra, message/ad costs at actuals, flat-fee only — per-patient fees banned).
- India software test price ₹999/mo — PROPOSED. Worldwide $29/mo — PROPOSED.
- Platform cost floor before first paying clinic ≈ $45/mo (Vercel Pro $20 + Supabase Pro $25, verified Dec 2026) — launch gate, not yet purchased.
- Kill rule: if a 30-day pilot produces no booked appointments from recall/reminders, stop.

## 7. Current status + what is pending

**Done (Implemented):** backend lanes A–D live on staging (12 migrations, 58/58 tests), toggle engine, auth/session pattern, OTP + bot libraries, billing logic, seed + isolation test harness. Brand: Direction A "Premium Precision" concepts (brand DNA, 3 logo variants, colour/type system, VDL, 3 concept screens) — Guardian PASS-WITH-FIXES.

**Pending (honest):**
- Owner picks: logo variant A1/A2/A3, tagline ("Precision for Every Practice." recommended), dark theme yes/no.
- Frontend build: starts only after the owner's visual approval. Booking screen must go through a server route (OTP verify + honeypot + IP rate-limit); signup must add device/IP anti-trial-farming signals.
- Trademark: name "Dentuno" — dentuno.com is taken (registered 2017); .in/.io/.co/.app showed no registration record (RDAP check Dec 2026); official IP India trademark search is UNVERIFIED (needs lawyer/agent — Stage 5 launch gate). No ™ is used anywhere until cleared.
- Figma not connected (owner OAuth step). Real iPhone Safari test pending (checks so far are Chromium). Production 3D not verified (only a primitive pipeline test passed).
- Launch gates: Super Admin 2FA, Supabase Pro + Vercel Pro plans, domain purchase (owner payment step), Meta WhatsApp approval, lawyer + CA engagement.

**Documents in `MD_Files/`:** Master File, Product Lock, Architecture/Workflows/Algorithms, Quality Operating System, Guardian Operating Pack, Security 40 Cross-Check, M-141 Session Storage Decision, Master Brand VDL Ecosystem prompt, Production Control Upgrade, Brand DNA A, VDL A. (Owner's personal name/number redacted in these copies.)
