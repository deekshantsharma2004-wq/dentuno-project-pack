# Code Map — Dentuno (dentuno-code.zip)

**What this is:** The Dentuno backend + foundation codebase (Next.js 16 App Router, TypeScript strict, Supabase/Postgres). The backend lanes A–D are built and live on a staging Supabase project with 58/58 tests passing. The frontend product screens are NOT built yet — the app currently has only two placeholder pages (`/` and `/login`). This zip is the real code, minus secrets and build artifacts.

**Excluded from the zip (deliberately):** `.env.local` (real credentials — never shared), `node_modules/`, `.git/`, `.next/`, `package-lock.json`, `*.tsbuildinfo`. `.env.example` IS included (empty template, no values).

## How to run

```bash
npm install
cp .env.example .env.local   # fill with YOUR OWN Supabase project values
npm run dev                  # local dev server
npm test                     # vitest suite (live isolation tests need staging env)
npm run typecheck            # tsc --noEmit
npm run build                # production build check
```

Requirements: Node ≥ 20. Apply `supabase/migrations/` in order to your Supabase project, then optionally `supabase/seed/test-clinics.sql` for the two test clinics used by the isolation tests.

## Structure

```
src/
  app/
    page.tsx                 placeholder home (throwaway, NOT a product screen)
    login/page.tsx           placeholder login (throwaway)
    auth/callback/route.ts   PKCE auth callback (hardened `next` param)
    layout.tsx
  proxy.ts                   single session refresher (server-only auth pattern)
  lib/
    flags/registry.ts        feature registry: Phase 1 = 62 flags + 4 integration flags (default OFF) + NEVER_KEYS (16)
    flags/featureOn.ts       toggle resolution engine (see order below)
    auth/requireRole.ts      fail-closed staff context / role checks
    auth/csrf.ts             same-origin CSRF guard (incl. text/plain JSON-CSRF sub-guard)
    supabase/server.ts       server Supabase client (cookie session)
    supabase/cookies.ts      cookie handling
    supabase/proxy.ts        session refresh helper
    otp.ts                   patient OTP: HMAC-SHA256 hashed, response returns only ok+message
    bot/scopedReply.ts       WhatsApp scoped bot: 4 intents, banned-word fail-closed to human handoff
    billing.ts               trial/paid status, past-due grace, fail-closed on missing period end
supabase/
  migrations/                0001–0012 (see list below)
  seed/test-clinics.sql      two test clinics + rows for isolation tests
tests/
  isolation.test.ts          2-clinic RLS isolation probes (cross-clinic select/insert/update, anon)
  toggle.test.ts             feature-toggle resolution matrix
  csrf.test.ts               CSRF guard tests
  otp-bot.test.ts            OTP response scan + bot scope tests
  billing.test.ts            subscription status/access tests
docs/                        LANE_A.md … LANE_D.md build logs + M141 session decision
scripts/gen-seed.mjs         generates the feature-flag seed migration from registry.ts
```

## Migrations (applied to staging in order)

| File | Contents |
|---|---|
| 0001_lane_a_foundation.sql | clinics, branches, profiles, clinic_memberships, super_admins, feature_flags, flag_overrides, kill_switches, audit_log; RLS deny-by-default; private-schema helpers |
| 0002_seed_feature_flags.sql | 66 flag rows generated from registry.ts |
| 0003_lane_b_clinic_core.sql | patients, chairs, appointments, treatments_done, invoices, payments; double-booking exclusion constraint per chair |
| 0004_lane_b_guardian_fixes.sql | ends_at guard trigger, composite same-clinic FKs, doctor membership guard, void/total checks |
| 0005_lane_b_slice2.sql | tooth_chart_entries (FDI), treatment_plans + items, prescriptions, lab_cases, xray_files metadata |
| 0006_lane_b_slice2_fixes.sql | touch triggers, membership guards, FDI quadrant checks, done-treatment FK |
| 0007_lane_c_patient_contact.sql | public booking (anon INSERT only), patient_otps (hash-only, zero grants), message_queue |
| 0008_lane_c_anon_grants_fix.sql | anon grant + guard trigger fix |
| 0009_lane_c_anon_policy_fix.sql | `private.clinic_is_live()` helper for anon policy |
| 0010_lane_c_guardian_fixes.sql | online booking ⇒ chair_id null, duration ≤ 120; anon SELECT revoked; text length caps |
| 0011_lane_d_platform.sql | clinic_subscriptions, platform_invoices, trial_claims (one-trial-per-phone/email), support_access_log |
| 0012_lane_d_guardian_fixes.sql | support log own-row-only + only exited_at may change |

## Core logic an auditor should check first

- **Tenancy/RLS:** every tenant table carries `clinic_id` (+ `branch_id` where relevant); RLS deny-by-default; revoke-all-then-minimum grants; no DELETE grant anywhere (soft delete); anon can only INSERT a pending online booking (chair_id must be null, duration ≤ 120 min). Role comes only from JWT `app_metadata`/membership table — never from client input.
- **Toggle order** (`featureOn.ts`): kill switch → NEVER list → entitlement → clinic override → branch override → ring → default → role (reduce-only). Core features are never gated. Unknown flag = safe default. OFF never deletes data; reads are never blocked.
- **Booking:** double-booking prevented at the database by an exclusion constraint on `tstzrange(starts_at, ends_at)` per chair; `ends_at` is trigger-maintained on every update (cannot be hand-edited to bypass).
- **OTP:** codes stored only as HMAC-SHA256 keyed by a server secret; the request response returns only `ok` + message (the code never appears in any response). TTL/attempt limits are enforced at the endpoint layer (to be built with the booking screen — documented launch gate).
- **Billing:** 14-day trial, 7-day past-due grace, then read-only (reads never blocked); paid plan with missing period end fails closed to past_due. One trial per phone + per email at the database (`trial_claims` unique constraints); rotating BOTH phone and email is a known gap to close at the signup route (device/IP signals + manual review) — documented, not hidden.
- **Auth/session (M-141):** Supabase Auth + `@supabase/ssr` cookie session, server-only pattern, httpOnly + Secure + SameSite=Lax cookies, sign-in/out only via Server Actions/Route Handlers, authorization via `getClaims()` (never `getSession()` on the server), `createBrowserClient` banned for auth.

## Test status

58/58 tests pass against the staging project (isolation, toggle, CSRF, OTP/bot, billing). Typecheck clean. The staging project's URL/keys are NOT in this pack — they live only in the owner's local `.env.local`.
