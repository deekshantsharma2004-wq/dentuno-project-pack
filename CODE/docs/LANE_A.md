# Lane A — Foundation (build log)

Lane A is the foundation every later lane stands on. Nothing in Lane B/C/D
starts until the isolation gate passes on a live staging project.

## Delivered in this lane

1. **Schema** (`supabase/migrations/0001_lane_a_foundation.sql`)
   - `clinics`, `branches`, `profiles`, `clinic_memberships`, `super_admins`
   - `feature_flags`, `flag_overrides`, `kill_switches`, `audit_log`
   - Every tenant table carries `clinic_id` (+ `branch_id` where relevant),
     soft delete (`deleted_at`), `updated_at` trigger.
   - RLS enabled on every table, revoke-all-then-minimum grants, no DELETE
     grant anywhere, anon has zero grants in Lane A.
   - Helpers in `private` schema: `is_super_admin()`, `my_role()`,
     `staff_role()` (null = deny), `is_clinic_member()` — security definer,
     fixed `search_path`, anchored to `auth.uid()`.

2. **Session decision** (`docs/M141_SESSION_STORAGE_DECISION.md`, Registry M-141)
   - Supabase Auth + `@supabase/ssr`, server-only pattern, httpOnly cookies,
     `getClaims()` for authorization, single refresher in `src/proxy.ts`.
   - `createBrowserClient` banned for auth; `getSession()` banned on server.

3. **Fail-closed auth helpers** (`src/lib/auth/`)
   - `getStaffContext()` / `requireRole()` — membership table is the source
     of truth; missing or inactive membership = deny (M-01).
   - `isSameOrigin()` CSRF guard for custom handlers (M-70), including the
     `text/plain` JSON-CSRF sub-guard (check runs before body parsing).

4. **Toggle engine** (`src/lib/flags/`)
   - Registry: Phase 1 = 62 features + 4 integration switches (default OFF).
     NEVER features have no entry — absence is the lock.
   - `featureOn()` decision order: kill → unknown/NEVER → entitlement →
     branch → clinic → ring → default → role (reduce-only). Core features
     (patients, appointments, audit) are never gated.
   - Dependency helper: dependency OFF = paused with a named reason.

5. **PKCE callback** (`src/app/auth/callback/route.ts`) via the cookie-aware
   server client, with local-path validation for `next`.

## Tests

- `tests/toggle.test.ts` — registry integrity (62 count, unique keys, NEVER
  absence) + full 8-test matrix + fail-closed/order cases. Pure, runs anywhere.
- `tests/csrf.test.ts` — CSRF guard unit tests (M-70), incl. `text/plain`
  JSON-CSRF refusal. Pure, runs anywhere.
- `tests/isolation.test.ts` — live 2-clinic isolation suite with real
  per-table assertions (cross-clinic select/insert/update + anon zero).
  **Skipped until a staging Supabase project + two test users exist.** A skip
  is UNVERIFIED, never a pass. CI must run it on every schema/policy change
  (M-131).

## Guardian check round (2026-12-05)

Independent checker verdict: **PASS-WITH-FIXES**. All fixes applied before any
live migration: F1 `private` schema USAGE + helper EXECUTE granted to
`authenticated` (RLS policies need them; tables stay locked), F2 isolation
placeholder replaced with real assertions, F3 seed migration
`0002_seed_feature_flags.sql` generated from `registry.ts`
(`scripts/gen-seed.mjs`), F4 CSRF tests added + OTP-scan lane reconciled to
Lane C in both M-141 copies, F5 cookie-failure logging, F6 fail-loud env in
proxy, F7 `kill_switches` touch trigger, F8 callback `next` hardening +
friendly `/login` page, F9 entitlement pin test, F10 `profiles.id` FK to
`auth.users`. Live gate PASSED 2026-12-05: migrations 0001 + 0002 applied to staging
project `dentuno` (fdvhsmpnvqvsnriazmje, Mumbai) via SQL Editor
("Success. No rows returned" ×3), 2 test clinics + admin users seeded, and
the live 2-clinic isolation suite passed 6/6 (cross-clinic select = zero
rows, cross-clinic insert refused, cross-clinic update = zero rows, anon =
zero rows on every Lane A table, own-clinic read works). Full suite with
staging env: all tests pass. M-06 hard gate is clear for Lane A tables;
every new Lane B/C/D table must extend this suite and pass before use
(M-131). Lane A foundation = built + live-verified; product is NOT done —
Lane B/C/D, design pick, and Stage 3 checks remain.

## Design pause (founder order 2026-12-05)

Founder rejected the current design visuals/brand board as generic
(Master File Decision Log 2026-12-05). **No frontend/screen building until
founder picks a new design direction** (team dispatched from Product chat).
The `/` and `/login` pages in this repo are throwaway placeholders only —
not product screens; they will be replaced by the picked design. Backend
Lane A work (schema, auth, toggles, isolation) is unaffected. Product Lock
(features/pricing/kill rules) stays approved; only the look was rejected.

## Gates carried into later lanes (not dropped)

- M-52 OTP response-scan test — lands with patient OTP (Lane C).
- M-60 Super Admin + Clinic Admin 2FA (TOTP) — Stage 5 launch gate.
- M-119 trial farming (phone-OTP uniqueness + message cap) — signup flow (Lane D).
- M-120 fake booking caps (per-number daily + OTP cost cap) — booking (Lane C).
- M-126 bot scope-guard + Meta quality monitor — bot (Lane C).
- M-135 file/X-ray ownership in isolation suite — X-ray vault (Lane B).

## Next connection step (founder, one step)

Create the Dentuno Supabase project (Mumbai region) and share the project URL
+ publishable key through the secure flow — then migrations apply to staging,
the isolation suite runs with two test clinics, and Lane B begins.
Production stays untouched until Stage 3 checks pass.
