# Dentuno — Backend Code Package (Lanes A–D)

**Packaged:** 2026-12-06 · **Source:** `~/workspace/dentuno/` (git HEAD `2be3b7e`, clean working tree, no remote)
**Zip:** `dentuno-code.zip` — 48 files, SHA-256 `163b9018d2e9424949b5940c534d1511d5d800f141dd7421a53e3ffae28d677f`
**Status: backend only, staging-verified. This is NOT a finished product — see "Honest status" below.**

Dentuno is a WhatsApp-first clinic OS for dental clinics (flat pricing, works alongside a clinic's existing website via booking link + QR + optional widget). This package contains the complete backend built in four lanes (A–D). Product screens are **not** in this code — the only pages present are throwaway placeholders (see below).

---

## Stack

- **Next.js 16** (App Router) + **React 19**, TypeScript strict, Node ≥ 20
- **Supabase** (Postgres + Auth), Mumbai region — **Option 1: one shared database**, every tenant table carries `clinic_id` (+ `branch_id` where relevant), Row-Level Security deny-by-default, revoke-all-then-minimum grants, no DELETE grants
- **Auth (fail-closed):** Supabase Auth via `@supabase/ssr`, server-only pattern — httpOnly cookie sessions, `getClaims()` verification, single session refresher in `src/proxy.ts`; `getSession()` and browser-client auth are banned server-side. Membership table is the source of truth: missing/inactive membership = deny. See `docs/M141_SESSION_STORAGE_DECISION.md`.
- **Toggle engine:** `featureOn()` in `src/lib/flags/featureOn.ts` — registry of 62 Phase-1 features + 4 integration switches (default OFF); decision order: kill switch → unknown/NEVER → entitlement → clinic override → branch override → release ring → registry default → role (reduce-only). Core features (patients, appointments, audit) are never gated; reads are never blocked by a toggle.
- **Tests:** Vitest (`vitest.config.mts`)

## What each lane does

### Lane A — Foundation (`0001`–`0002`, `src/lib/auth/`, `src/lib/flags/`, `src/lib/supabase/`)
Schema for `clinics`, `branches`, `profiles`, `clinic_memberships`, `super_admins`, `feature_flags`, `flag_overrides`, `kill_switches`, `audit_log`; RLS helpers in a `private` schema (`is_super_admin()`, `my_role()`, `staff_role()`, `is_clinic_member()`). Fail-closed auth helpers (`getStaffContext()` / `requireRole()`), CSRF same-origin guard (`isSameOrigin()`, runs before body parsing), PKCE auth callback, and the toggle engine above. Anon has zero grants in this lane.

### Lane B — Clinic core (`0003`–`0006`)
`patients` (group-shared, allergy/medical alerts, soft delete), `chairs`, `appointments` (trigger-maintained `ends_at`; a database exclusion constraint refuses double-booking on the same chair + overlapping time), `treatments_done`, `invoices` + `payments` (paise integers, void keeps the entry visible). Slice 2 adds FDI tooth chart, treatment plans + items, prescriptions, lab cases, X-ray file metadata. Super Admin has **no** routine policy on patient tables (support-enter only, Lane D).

### Lane C — Patient contact (`0007`–`0010`, `src/lib/otp.ts`, `src/lib/bot/scopedReply.ts`)
Public booking: anon may INSERT only a `pending`, online booking (no chair, duration ≤ 120, fake-booking cap of 3 pending per phone per clinic per day); anon reads zero rows everywhere. Patient OTP stored as HMAC hashes only (service-role only, never returned in any API response). Message queue (`queued → sending → sent/failed`). Scoped rule-based bot: four intents only (timings, address, booking, human handoff); diagnosis/drugs/prices/symptoms always hand off; banned-word scan fails closed to handoff. **No real WhatsApp sending** — Meta connection is a later founder step.

### Lane D — Platform (`0011`–`0012`, `src/lib/billing.ts`)
`clinic_subscriptions` (one row per clinic; Super Admin writes, clinic reads its own), `platform_invoices` (paise integers, period/total checks), `trial_claims` (one trial per phone AND per email, service-role only), `support_access_log` (every Super Admin support entry logged with mandatory reason, immutable except `exited_at`). Billing state: 14-day trial → 7-day grace → read-only (reads never blocked; bad data fails closed). **No payment provider wiring** — Razorpay is a later founder step.

## How to run

```bash
unzip dentuno-code.zip && cd dentuno
cp .env.example .env.local   # fill from YOUR Supabase project settings — never commit real keys
npm install
npm run dev                  # local dev server
npm run typecheck            # tsc --noEmit
npm test                     # vitest run (see test notes below)
```

Apply `supabase/migrations/0001`–`0012` in order to a **staging** Supabase project first. Production stays untouched until Stage 3 checks pass.

## Tests — 58 total

| File | Tests | Needs live DB? |
|---|---|---|
| `tests/toggle.test.ts` | 19 | No — pure unit tests |
| `tests/csrf.test.ts` | 6 | No — pure unit tests |
| `tests/otp-bot.test.ts` | 7 | No — pure unit tests |
| `tests/billing.test.ts` | 6 | No — pure unit tests |
| `tests/isolation.test.ts` | 20 | **Yes** — live 2-clinic isolation suite against staging |

- **38 pure tests** were re-run during packaging (2026-12-06, staged copy, no database): **38/38 passed**.
- **20 isolation tests** need a staging Supabase project + two test users (`DENTUNO_TEST_*` env vars; `supabase/seed/test-clinics.sql` seeds two dummy test clinics). Without those vars the suite **skips** — a skip is unverified, never a pass. Git history records the full suite at **58/58 on staging** at HEAD `2be3b7e` (each lane's Guardian fix round re-ran it: 36/36 → 37/37 → 47/47 → 49/49 → 57/57 → 58/58).

## What was excluded from this zip — and why

| Excluded | Why |
|---|---|
| `node_modules/` | Rebuild with `npm install`; not source code |
| `.next/` | Build output |
| `.git/` | Version history stays in the source repo |
| `.env.local` | **Contains real staging credentials — never packaged, contents not read during packaging.** It exists in the source folder (641 bytes) and was never committed to git. |
| `tsconfig.tsbuildinfo` | TypeScript build cache |

Included on purpose: `.env.example` (template only — all three values verified empty, length 0), `package-lock.json` (reproducible installs), `supabase/seed/test-clinics.sql` (**dummy data only**: "Test Clinic A/B", `example.com` emails, fake phone numbers `9000000001/2` — no real patient data).

**Secret scan (2026-12-06, source + final zip):** no real-key-shaped strings found (no JWTs, no `sk-` keys, no private keys, no cloud tokens); the words `service_role` / `SUPABASE_SECRET_KEY` / `password` appear only as env-var names, comments, and test code reading `process.env` — never as values. One honest note: `docs/LANE_A.md` names the staging Supabase project ref. A project ref alone is not a credential (keys are still required), but rotate keys if this pack ever leaves trusted hands.

## Honest status

- **Backend lanes A–D are built and were verified live on a staging Supabase project** (migrations applied, isolation suite passing). Nothing here has run in production.
- **Frontend is NOT in this code.** `src/app/page.tsx` and `src/app/login/page.tsx` are throwaway placeholders from before the founder's 2026-12-05 design rejection ("Foundation build in progress…"). Real clinic screens wait for the founder's design pick. The repo `README.md` still describes "Lane A foundation" only — it is stale; lanes B–D landed after it was written (see `docs/LANE_B.md`–`LANE_D.md` and git log).
- **Open launch gates (from lane docs, not yet done):** booking must submit through a server route with OTP + honeypot + IP rate-limit (DB cap alone is not launch-sufficient); Super Admin + Clinic Admin 2FA (TOTP); Razorpay webhook reconciliation before any real charge; X-ray Storage signed-URL ownership check when files move to Supabase Storage; trial-farming device/IP signals before public signup.
- No Shivaaye code or data is in this package (separate project; the single word "Shivaaye" appears once in `docs/M141_SESSION_STORAGE_DECISION.md` as a "do not copy from there" note).

## File map

```
dentuno/
├── package.json / package-lock.json / tsconfig.json / next.config.ts / vitest.config.mts
├── .env.example          # template only, empty values
├── src/
│   ├── proxy.ts          # session refresher
│   ├── app/              # placeholders + auth callback ONLY
│   └── lib/              # auth, flags (toggle engine), supabase, otp, bot, billing
├── supabase/
│   ├── migrations/       # 0001–0012 (lanes A–D + Guardian fixes)
│   └── seed/             # dummy 2-clinic test seed
├── tests/                # 58 tests (38 pure + 20 live isolation)
├── scripts/gen-seed.mjs  # regenerates 0002 from registry.ts
└── docs/                 # LANE_A–D build logs + M141 session decision
```
