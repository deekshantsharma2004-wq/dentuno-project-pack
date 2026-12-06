# M-141 — Session Storage Faisla (Build se PEHLE likhit)

**Date:** 2026-12-04 · **Status:** DECIDED — Lane A auth code isi par banega · **Registry:** M-141 (M-55 se juda) · **Rulebook:** A20/J13 (auth library-only), M-70 (CSRF), M-52 (OTP leak), M-01 (fail-closed)

> Simple Hindi me matlab: login ki chabi (session token) kahan rakhi jayegi — browser ki khuli almari (localStorage) me ya band taale wali cookie (httpOnly cookie) me? Galat chuna to rule kagaz par rahega aur code ulta chalega (Devil's Advocate A8/B12 tension). Isiliye ye faisla auth code se pehle likha gaya hai.

---

## FAISLA (ek line)

**Dentuno staff auth = Supabase Auth + `@supabase/ssr` cookie session, server-only pattern — session cookies `httpOnly` + `Secure` + `SameSite=Lax`, sign-in/out sirf Server Actions / Route Handlers se, browser me auth client (`createBrowserClient`) auth ke liye BAN. Har authorization check server par `getClaims()` se (signature verify), `getSession()` server par kabhi nahi. Asli taala hamesha Postgres RLS hai — redirect sirf UX hai.**

Patient portal isse alag hai: OTP verify → Edge Function short-lived JWT mint karegi (`jwt_patient_id()` claim) — staff session se mix kabhi nahi (Architecture §1.2).

---

## KYUN — fresh verify (2026-12-04, Local Bank rule: reference + fresh verify)

1. **Official Supabase docs (updated 2026-11-18, crawled 2026-12-04):** session cookies me ho (Next.js SSR) → `@supabase/ssr`; auth header me aaye → `@supabase/server`; base client → `supabase-js`. Dentuno Next.js App Router hai → `@supabase/ssr` sahi package hai. Source: https://supabase.com/docs/guides/auth/choosing-a-server-package
2. **httpOnly wali gotcha (fresh search 2026-12-04):** `@supabase/ssr` ke default pattern me browser client `document.cookie` se session padhta hai — wahan blanket `httpOnly: true` lagane se client auth toot jata hai (server theek, client logged-out). Iska matlab ye nahi ki httpOnly galat hai — matlab ye hai ki **do raaste hain aur mix karna galti hai**:
   - **Raasta A (browser-client pattern):** cookies httpOnly NAHI (Secure + SameSite=Lax), browser client session padhta hai. Official guide yahi dikhata hai.
   - **Raasta B (server-only pattern):** cookies httpOnly forced, koi browser auth client nahi, sign-in/out Server Actions se, JS token kabhi padhta nahi. Zyada surakshit, par har auth flow server se chalana padta hai.
   Dentuno ke liye **Raasta B** chuna gaya hai (medical data, Rulebook M-55 httpOnly salah, Security skill). Raasta A ko httpOnly ke saath mix karna hi wo galti hai jisse bachna hai — isiliye `createBrowserClient` auth ke liye banned hai.
3. **Library versions fresh-checked 2026-12-04 (npm):** Next.js 16.5.0 · `@supabase/ssr` 0.12.7 · `@supabase/supabase-js` 2.120.0 · zod 4.6.7 · Vitest 5.1.2. Legacy `@supabase/auth-helpers-nextjs` deprecated — use kabhi nahi, mix kabhi nahi.
4. **Next.js 16 note:** session refresh file `proxy.ts` hai (Next ≤15 me `middleware.ts` tha). Server Components cookies set nahi kar sakte — refresh sirf proxy + Server Actions / Route Handlers me hoga.

## KAISA CHALEGA (Lane A implementation contract)

| Cheez | Niyam |
|---|---|
| Packages | `@supabase/supabase-js` + `@supabase/ssr` only. Hand-roll banned: OTP/JWT/hashing/reset/refresh — sab library/platform (A20/J13). |
| Cookie options | Har auth cookie par forced: `httpOnly: true`, `secure: true` (production), `sameSite: 'lax'`, `path: '/'`. Ek hi jagah define (`AUTH_COOKIE_OPTIONS`), har jagah wahi. |
| Server client | Per-request `createServerClient` (cookies adapter ke saath). Module-level shared client kabhi nahi. `service_role` / secret key sirf server, kabhi client bundle me nahi (M-04). |
| Browser client | Auth ke liye **banned**. Anon booking INSERT publishable key se bina session ke chalega (Architecture §1.4 — anon sirf INSERT, padhna kabhi nahi). Client components ko user state server props se milega, cookie padhkar nahi. |
| Identity check | Server par `getClaims()` (JWT signature verify). Revoked-session wale kaam (password change, payment, account delete) par `getUser()`. `getSession()` server authorization ke liye **kabhi nahi** (cookie attacker-controlled hai). |
| Role/clinic claim | Sirf JWT `app_metadata` (user-editable metadata kabhi nahi) + membership table live check jahan immediate revocation chahiye (JWT stale risk likha rahega — Database skill SOP 3). Profile/membership row nahi = role null = **deny** (fail-closed M-01). |
| Refresh | Sirf `proxy.ts` (`updateSession`) + Server Actions. Ek hi refresher — do jagah refresh race = reuse detection session revoke kar dega. |
| PKCE callback | `/auth/callback` Route Handler server client (cookie adapter) se `exchangeCodeForSession`. Verifier cookie me hota hai — plain `supabase-js` client se callback chalana = "code verifier empty" bug (fresh verify). `next` redirect validate hoga (open redirect banned). |
| CSRF (M-70) | Cookie auth hai isliye lazmi: `SameSite=Lax` + har state-changing request par Origin/Referer check (Server Actions me framework protection ke upar bhi explicit check jahan custom Route Handler ho). JSON-CSRF via `text/plain` sub-guard test (Checker F-3) Lane A test suite me rahega. |
| OTP (M-52) | OTP value kabhi API response/log me nahi — response-scan test patient OTP ke saath Lane C me (Lane A me OTP flow hi nahi — rule abhi se lagu). Patient OTP Edge Function sirf JWT mint karegi, OTP logic platform/library ki. |
| Super Admin 2FA (M-60) | Launch gate hai (Stage 5) — Lane A me TOTP enrollment ka raasta design hoga (Supabase Auth MFA platform feature, build par verify), ON launch se pehle lazmi. Backup-code brute-force test (hunt-mfa-bypass Pattern 6) saath me. |
| Fail-closed | Unknown feature-id/role/clinic = OFF/deny + warn + audit row. Flag-store down = last-known + registry default (core ON, risky OFF), crash kabhi nahi. |

## KYA BAN HAI (is faisle ke baad)

- `localStorage` me session token rakhna (M-55) — kabhi nahi.
- `createBrowserClient` se auth state padhna / `onAuthStateChange` par bharosa karke authorization karna.
- Server par `getSession()` se authorization.
- `user_metadata` se role/clinic lena.
- Blanket httpOnly ko Raasta A (browser client) ke saath mix karna.
- Legacy `@supabase/auth-helpers-nextjs` import karna.
- Apna OTP/JWT/hashing/reset code likhna.

## TESTS JO LANE A ME PASS HONE CHAHIYE (Guardian Checklist 2.4 + Security gates)

1. Fail-closed: unknown role/id → deny + warn (M-01).
2. 2-clinic isolation (2 asli users) har nayi table par — hard gate (M-06/M-131 CI).
3. OTP response/log scan clean (M-52) — Lane C me, patient OTP ke saath.
4. CSRF: cross-origin POST + `text/plain` JSON-CSRF dono refuse (M-70).
5. Alg-none / kid tamper / role-claim tamper refuse (Checker F-3 sub-guards).
6. PKCE callback galat browser/verifier par saaf error, session nahi banta.
7. Secrets scan: bundle me secret/service key nahi (M-04).

## UNVERIFIED / BUILD PAR VERIFY

- Supabase Auth MFA (TOTP) exact API is project par — build par official docs fresh-open karke verify (M-60 design note).
- `getClaims()` ES256/JWKS behaviour is project ke signing keys par — pehle Supabase project bante hi verify.
- Custom Access Token Hook se clinic/role claims mint karna vs membership subquery — Lane A schema me membership table source-of-truth rahega; hook sirf performance ke liye, kabhi ekmatra taala nahi.

---
*M-141 DECIDED 2026-12-04. Auth code iske khilaf gaya to Guardian VETO (Checklist 2.4: fail-open / UI-only gating / secret in code). Shivaaye (d9a48f20) se alag — wahan ka demo auth yahan copy nahi hoga.*
