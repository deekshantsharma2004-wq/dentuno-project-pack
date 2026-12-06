# SECURITY CROSS-CHECK — Founder ki 6 Lists vs Dental OS Design (2026-12-03)

> **Sach pehle:** Ye audit **design (kagaz) ke against** hai — product code abhi bana hi nahi hai (Stage 0, Product Lock pending). "GUARDED" ka matlab hai: design me pakka guard likha hai + kaun si jaanch use pakdegi, ye bhi likha hai. Asal proof build ke samay tests se aayega. Shivaaye = **pilot-to-impress**, closed client nahi. Uske demo ki kamzoriyan yahan sirf note ki gayi hain — fix uski apni chat me hoga.
>
> **Lists:** Founder ne 2026-12-03 ko 6 lists bheji — (1) Vibe coded login ki 20 galtiyan, (2) Why vibe coded apps FAIL (20), (3) 20 fixes ki checklist (10 visible), (4) Backend fundamentals (14 topics), (5) Architecture/backend (13), (6) Reliability/backend (13; pehli garbled line = Database Migrations, List 5 se dedupe). **Kul 90 rows (89 unique + 1 duplicate).**
>
> **Status ke matlab:** GUARDED = design me guard + jaanch dono likhe hain. PARTIAL = aadha hai — kuch likha hai, kuch missing (kya missing, saaf likha). MISSING = design me hai hi nahi — guard jodna padega. Platform-provided cheezon par "(platform)" likha hai — matlab Supabase/Vercel deta hai, humne banana nahi hai, par setup par verify karna hai.

## Ek nazar me verdict (founder ke liye simple shabdon me)

- **90 me se 51 GUARDED, 31 PARTIAL, 8 MISSING.**
- Humari sabse mazboot deewarein: **RLS + 2-clinic isolation test** (dusri clinic ka data leak = launch band), **fail-closed roles** (role samajh na aaye to band, khula kabhi nahi), **server-side taala** (screen par button chhupana suraksha nahi — ye galti hum pehle kar chuke hain, Registry M-02), **backup + monthly restore drill**, **staging-first + canary + rollback**.
- Sabse bade khaali hisse (8 MISSING): **Super Admin par 2FA nahi hai** (hum khud sabse bada target hain), **CSRF ka koi zikr hi nahi**, **OTP API response me leak** rokne ka likha rule nahi, **"email not found" se user pehchan** rokne ka rule nahi, **email change bina password + purani sessions** ka flow nahi, **pagination/limits** nahi, **circuit breaker** nahi.
- 31 PARTIAL me sabse zaroori: **rate limit + lockout ki pakki sankhya** (OTP par kitni koshish, kitni der band), **token kahan rakhega** (localStorage wala purana Shivaaye pattern product me nahi chalega), **fetch timeout** (Shivaaye me 2026-12-03 ko sync latka tha — timeout nahi tha), **OTP atomic consume** (Aangan me 2026-11-30 ko ek OTP se 5 sessions ban gaye the — wahi galti yahan nahi honi chahiye).
- Har PARTIAL/MISSING ke liye neeche **exact guard** (kahan judega) + **nayi Mistake Registry entry (M-51…M-77)** di gayi hai — kul **27 nayi entries** proposed hain.
- **Auth ka faisla pakka:** auth khud kabhi nahi banega — **Supabase Auth (library/platform)** chalega (Section 8 me fresh GitHub saboot ke saath).

---

## 1. LIST 1 — "Vibe coded login ki 20 galtiyan"

| # | Galti | Status | Humara design — saboot (file + section) |
|---|---|---|---|
| L1-01 | OTP par rate limit nahi (10K tries = 5 min) | **PARTIAL** | Public booking par rate-limit hai (Architecture §4.8: "ek number se din me max bookings" + mobile OTP verify) aur API dept me "rate-limit sambhalna" (Master §9). **Missing:** OTP *verify* par pakki limit (kitni galat koshish = kitni der band) kahin nahi likhi. Supabase Auth platform par `/token` rate-limit + email-sent limit hai (supabase/auth README, verified 2026-12-03) — par humara patient OTP Edge Function se mint hoga (Architecture §1.2), us par apni limit lagani padegi. → M-51 |
| L1-02 | OTP API response me dikh jaye | **MISSING** | Kahin likha rule nahi ki OTP kabhi response/log me nahi aayega. Library auth (Supabase) ye khud sambhalta hai, par humara custom patient-OTP flow (Architecture §1.2 `jwt_patient_id()`) is rule ke bina banega to ye galti ho sakti hai. → M-52 |
| L1-03 | OTP kabhi expire nahi hota | **PARTIAL** | Supabase Auth me OTP expiry platform setting hai (verify at setup), par humare design me expiry ki sankhya/rule (kitne minute, ek baar use, max attempts) kahin tay nahi. → M-53 |
| L1-04 | "Email not found" error se user pehchana jaye | **MISSING** | Generic error message ka rule design me nahi hai. BugHunter `hunt-forgot-password` (Class 1: Username Enumeration) + `hunt-brute-force` (Enumeration) dono isey pakadte hain — audit me hai, par design rule nahi. → M-54 |
| L1-05 | Galat password par lockout nahi | **PARTIAL** | Platform (Supabase Auth) rate-limit deta hai, par lockout/backoff policy + test humare design me nahi likha. Humara pehla login OTP se hai (Architecture §1.3), password surface chhota hai — phir bhi staff password login par policy chahiye. → M-51 |
| L1-06 | Login check sirf frontend par | **GUARDED** | Architecture §1.1: "Server side = asal taala. Screen par button chhupana suraksha nahi hai (M-02). Har likhna server/data-layer par check hoga." Backend skill SOP 2 (fail-closed), Guardian Checklist 2.4 item 2 (role guard data-layer par), Registry M-02 (asal incident se seeded). |
| L1-07 | JWT secret = "secret" | **GUARDED (platform)** | JWT Supabase Auth sign karta hai — hum secret likhte hi nahi. supabase/auth README (verified 2026-12-03): asymmetric keys (RS256 default; ECC/Ed25519 optional), HS256 sirf compatibility ke liye. Secrets env-only rule (Master §5, M-04). Setup par verify: signing key rotation on hai. |
| L1-08 | JWT decode hota hai, verify nahi | **GUARDED** | PostgREST/RLS har request par JWT verify karke hi data deta hai (PLATFORM REQUIREMENT — Master §5/§12 benchmarks). Backend skill SOP 2: "JWT claims sirf app_metadata/server-side". Custom patient JWT bhi PostgREST hi verify karega (Architecture §1.2). Security skill SOP 3 me "alg confusion" test pehle se likha hai (Checker Fix F-2, 2026-12-03). |
| L1-09 | Token localStorage me (XSS chura le) | **PARTIAL** | Design token-storage ka rule nahi deta. Khatra asal hai: Shivaaye pattern localStorage-based tha (M-04 plaintext PINs localStorage, M-24 flags per-device localStorage) aur Supabase JS client ka default storage bhi localStorage hota hai. Product ke liye pakka rule chahiye: session httpOnly cookie me (SSR pattern), token localStorage me kabhi nahi. → M-55. *Shivaaye demo — launch-time fix in its own chat.* |
| L1-10 | Refresh token kabhi rotate nahi | **PARTIAL** | Platform deta hai: `GOTRUE_SECURITY_REFRESH_TOKEN_ROTATION_ENABLED` — reuse pakda jaye to poori token family revoke (supabase/auth README, verified 2026-12-03). **Missing:** humare design me "ye ON rahega + reuse test hoga" likha nahi. → M-56 |
| L1-11 | Logout session ko maarta nahi | **PARTIAL** | Staff-exit par "sessions revoke" likha hai (Architecture §4.3), par aam logout par refresh-token revoke ka rule/test nahi likha. Supabase Auth me `/logout` endpoint hai (README, verified 2026-12-03) — use karna + test karna design me jodna hai. → M-56 |
| L1-12 | isAdmin frontend se bheja jata hai | **GUARDED** | Role sirf JWT **app_metadata** (server-set) se; user_metadata authorization ke liye kabhi nahi (Backend skill SOP 2, Database skill SOP 3, Architecture §1.2). Frontend kuch bhi bheje, server nahi manega. |
| L1-13 | Reset link do baar kaam kare | **PARTIAL** | Reset flow design me likha hi nahi (staff login OTP-first hai). Supabase Auth `/recover` platform flow hai — single-use platform deta hai, par humara test/rule nahi likha. → M-57 |
| L1-14 | Reset token guessable | **PARTIAL** | Platform-generated token random hota hai; humare design me reset token ka koi rule nahi. Guessable-id ki galti Registry me hai (M-07 QR token, M-18 id collisions) — wahi soch reset par lagani hai. → M-57 |
| L1-15 | Email change bina password | **MISSING** | Re-authentication (dobara password/OTP) ka rule design me nahi hai. Supabase Auth me Reauthentication config hai (README outline, verified 2026-12-03) — email/phone change par lagana padega. → M-58 |
| L1-16 | Reset ke baad purani sessions zinda | **MISSING** | Design silent hai. Reset/password-change par saari sessions revoke + audit — rule jodna padega. → M-58 |
| L1-17 | OAuth "state" check nahi | **PARTIAL** | Meta Embedded Signup OAuth token exchange server-side likha hai (Master §9, Integrations Engineer skill), par `state`/PKCE verification ka zikr nahi. BugHunter `hunt-oauth` me State CSRF test hai — audit checklist me jodna hai. → M-59 |
| L1-18 | Admin page sirf UI me chhupa | **GUARDED** | M-02/M-03/M-09 (Registry), Architecture §1.3 permission matrix + §1.1 server taala, Guardian Checklist 2.4 VETO condition "UI-only gating". Super Admin panel bhi server role se band (Architecture §1.3). |
| L1-19 | Default admin/admin123 chhoda | **GUARDED (product)** | Product design: "Demo PINs product me nahi honge (M-04); pehla login OTP se" (Architecture §1.3); Launch gate: server Auth + hashed PINs (Guardian 2.7 item 1). *Shivaaye demo me abhi admin123 hai — launch-time fix in its own chat (M-04).* |
| L1-20 | Admin par 2FA nahi | **MISSING** | Poore design me MFA/2FA ka koi zikr nahi (grep: zero hits). Super Admin (hum) + Clinic Admin sabse bade target hain. Supabase Auth MFA (TOTP) platform feature hai — verify at build. → M-60 |

**List 1 ginati: GUARDED 6 · PARTIAL 9 · MISSING 5 = 20.**

---

## 2. LIST 2 — "Why vibe coded apps FAIL"

| # | Galti | Status | Humara design — saboot |
|---|---|---|---|
| L2-01 | API keys frontend me | **GUARDED** | Frontend par sirf publishable key jayegi, aur usse patient data padhna band hai — anon sirf booking INSERT (Architecture §1.4A, §1.2 grants revoke-then-minimum). `service_role` sirf server-side (Master §5/§12 PLATFORM REQUIREMENT, Backend skill "Do NOT use"). Secret key panel khud reject karega (Master §3, Shivaaye Backend Connect pattern). Integration secret keys clinic ke paas, humare paas kabhi nahi (Architecture §1.1/§1.5). |
| L2-02 | Auth/role checks nahi | **GUARDED** | RLS deny-by-default har table par (Architecture §1.2), `staff_role()` fail-closed (profile nahi = deny), permission matrix (§1.3), role switch ko ulta kabhi nahi karega, har refusal audit me. Registry M-01/M-02 asal incidents se. |
| L2-03 | SQL injection khula | **GUARDED** | Data access PostgREST/Supabase client se (parameterized by platform); Security skill SOP 5 "parameterized queries"; BugHunter `hunt-sqli` audit me (Quality OS: BugHunter Day-1 ACTIVE). Raw SQL sirf migrations/Edge Functions me — wahan bhi parameterized rule + audit test (Section 9 gate). |
| L2-04 | XSS: input sanitize nahi | **GUARDED** | Registry M-08 (stored XSS print builder me, QA ne pakda — asal incident). Security skill SOP 5 output encoding + SOP 4 uploads (magic bytes, SVG XSS, signed URLs). Guardian Checklist 2.4 item 7 escape/XSS audit. BugHunter `hunt-xss` audit me. |
| L2-05 | Passwords hash nahi | **GUARDED** | M-04 launch gate: server Auth + hashed PINs. Password hashing Supabase Auth platform karta hai (algorithm setup par verify — Section 8). Pehla login OTP se, password surface chhota. *Shivaaye demo me plaintext PINs hain — launch-time fix in its own chat (M-04).* |
| L2-06 | CORS * sab origins khule | **PARTIAL** | Security skill SOP 5 me "CORS exact origins" likha hai aur BugHunter `hunt-cors` audit list me hai — par Architecture me humari API/Edge Functions ke liye CORS allowlist config tay nahi (kaun se origins, credentials kab). Skill ki ek line = aadha guard. → M-61 |
| L2-07 | .env GitHub par push | **PARTIAL** | Secrets env-only (Master §5) + N5 Dependency+Secrets Scanning in CI (Quality OS: gitleaks, high/critical = merge block) + Guardian merge checklist "Secrets scan?". **Missing:** .gitignore/.env hygiene ka likha rule + leak ho jaye to rotation playbook (Guardian GAP-4 me rotation cadence hai, leak-response nahi). N5 khud kehta hai "CI gate ke roop me pakka karna hai" — matlab abhi kagaz par hai. → M-62 |
| L2-08 | Rate limit nahi = DDoS asaan | **PARTIAL** | API dept "rate-limit sambhalna" (Master §9) + booking endpoint limit (§4.8) + Vercel/Supabase platform limits. **Missing:** global API rate-limit policy (kaun sa endpoint, kitni limit, 429 par kya). → M-51 (ek hi entry L1-01 ke saath) |
| L2-09 | IDOR: /user/2 data leak | **GUARDED** | Humari sabse mazboot deewar: RLS + clinic_id har row par + **2-clinic isolation test hard gate** (Architecture §1.2; fail = launch nahi). Security skill SOP 2: "IDOR test Clinic A/B". Registry M-06. BugHunter `hunt-idor` audit me. |
| L2-10 | Purane npm packages | **GUARDED** | Dependabot (Master §10 DevOps + §12 Security Reviewer CVE triage), N5 CI gate (high/critical = merge block). Note: N5 ko CI me "pakka karna hai" — build Day-1 wiring baki hai, design pakka hai. **GUARDED isliye hai kyunki Dependabot GitHub-native toggle hai** (Master §10/§12 me pehle se named — line 1286/1343); L2-07 PARTIAL hai kyunki gitleaks setup maangta hai — isliye ek GUARDED, dusra PARTIAL (Checker Fix F-1, 2026-12-03). |
| L2-11 | DB schema planning nahi | **GUARDED** | Database dept (Master §6): schema design clinic_id har table par, migrations, indexes. Architecture §1.2 tenancy table. Expand-contract (M-47). |
| L2-12 | N+1 queries, indexes nahi | **PARTIAL** | Indexes: DB dept deliverable "indexes" (Master §6), Database skill SOP 2 "policy columns par index", Architecture §1.2 patientId index. **N+1:** poore design me zikr hi nahi (grep zero). Query-review + RLS perf p95 napna Database skill ke Advanced proof me hai, par N+1 jaanch ka rule nahi. → M-63 |
| L2-13 | Caching layer nahi | **PARTIAL (stage-marked)** | Day-1 ke liye platform kaafi hai: Vercel CDN (static), PWA offline cache (Master §7), RLS `(select staff_role())` initPlan caching (Architecture §5.1). Performance Owner role me "caching" hai (Master §4). Apna server cache (Redis type) Day-1 par over-engineering hoga — 100+ clinics par sochna. Asal kami cache nahi, **cache invalidation** hai (List 5, M-72). |
| L2-14 | Error handling zero | **GUARDED** | Registry M-11/M-12/M-13 (jhoothi success + silent drop — asal incidents). Backend skill SOP 5: retry + dead-letter + clinic ko saaf status, "silent drop banned". Outbox cap par alert (Architecture §1.6). Honest failure screen test (M-11 FIXED pattern). |
| L2-15 | Logs/monitoring nahi | **GUARDED** | Sentry (errors), Better Stack (uptime + status page), PostHog (counts), audit_log append-only (Architecture §1.1), Golden Signals N7 + Synthetic Health Checks (Quality OS), incident flow §2.13. Note: structured log format/retention tay nahi — chhoti kami, M-64 me. |
| L2-16 | Backups/rollback nahi | **GUARDED** | Architecture §1.7: Supabase Pro auto-backup (launch gate, M-49) + **monthly restore drill** (M-48). Rollback §2.14: kill switch seconds me + code rollback + drill. DR runbook/RTO-RPO ki kami List 6 me (M-77). |
| L2-17 | Tests bilkul nahi | **GUARDED** | QA dept (Master §11): unit + integration + E2E, 8-test toggle matrix har feature, Playwright 101,615★ + Vitest 17,609★ (verified 2026-12-02). Quality OS N1 (property-based), N2 (contract), N3 (visual regression), N12 (smoke), N14 (flaky quarantine). |
| L2-18 | Copy-paste, structure nahi | **GUARDED** | Tech Lead/Architect (Expert-Mandatory) code standards + architecture pehle (Master §5). Architecture §1.2: Shivaaye schema "pattern study, code copy nahi". ADR (N10) har bade faisle ka dated kagaz. |
| L2-19 | Prompt fix = naye bugs | **GUARDED** | Regression tests (QA dept deliverable), Guardian veto (bina proof "done" nahi), independent checker (builder ≠ checker), expand-contract (M-47), canary ring (§2.14). Fix ke baad re-check lazmi (Guardian Pack). |
| L2-20 | Apna code debug nahi kar sakte | **PARTIAL** | Sentry + logs + audit log + ADR madad karenge, par "debug-ability" ka pakka standard nahi: har request par request-id, structured logs, error-code catalogue — API Designer skill me "error codes saaf" ek line hai, bas. → M-64 |

**List 2 ginati: GUARDED 14 · PARTIAL 6 · MISSING 0 = 20.**

---

## 3. LIST 3 — "20 fixes ki checklist" (founder ne 10 bheje)

| # | Fix | Status | Humara design — saboot |
|---|---|---|---|
| L3-01 | API keys backend mein | **GUARDED** | = L2-01 (publishable key + RLS; service_role/secret sirf server). |
| L3-02 | Auth + role check har route | **GUARDED** | = L2-02 + Guardian 2.4 item 2 (handler-level guard har operation par, M-02). |
| L3-03 | SQL: parameterized queries | **GUARDED** | = L2-03. |
| L3-04 | Passwords hash (bcrypt) | **GUARDED** | = L2-05. Note: hashing Supabase Auth platform karega — algorithm (bcrypt/argon2) setup par verify karke likha jayega; hum khud hash code nahi likhenge. |
| L3-05 | Validate input (zod) | **PARTIAL** | Form validation hai (Master §4 Frontend Developer), import validation hai (M-17), par **har API boundary par schema validation (zod)** ka rule nahi likha. Server par bina schema ke input = injection/mass-assignment ka raasta. → M-65 |
| L3-06 | DB schema + indexes | **GUARDED** | = L2-11 + indexes (L2-12 ka index hissa). |
| L3-07 | Pagination + limits | **MISSING** | Poore design me pagination ka zikr nahi (grep zero hits). Patient list, appointments, audit log, message queue — har list par page-size limit + cursor rule chahiye, warna ek clinic ka bada data = slow + mehenga. → M-66 |
| L3-08 | Logs + Sentry | **GUARDED** | = L2-15 (Sentry Day-1 stack me, Quality OS §2). |
| L3-09 | Tests: critical paths | **GUARDED** | QA E2E "booking→bill" (Master §11), N12 smoke tests post-deploy (login, booking, billing — Quality OS). |
| L3-10 | Staging pe test pehle | **GUARDED** | Dev/staging/production alag (Master §10), Staging Twin Wave 1 ACTIVE (Quality OS §5.1), shadow + canary (§2.14). Live par seedha test kabhi nahi. |

**List 3 ginati: GUARDED 8 · PARTIAL 1 · MISSING 1 = 10.**

---

## 4. LIST 4 — Backend fundamentals (14 topics)

| # | Topic | Status | Humara design — saboot |
|---|---|---|---|
| L4-01 | Environment Variables | **GUARDED** | "Secrets kabhi code/chat me nahi — platform env me" (Master §5); DevOps "env/secrets management" (Master §10); charter C-21 HOW step 4 "Secrets sirf env settings me". (.env file hygiene ki kami L2-07/M-62 me hai.) |
| L4-02 | Secrets Management | **GUARDED** | Env-only + Guardian GAP-4 rotation cadence (integration keys har 6 mahine review — INTERNAL TARGET) + access register monthly review (Guardian Pack Card, Internal IT) + secrets scan CI (N5). Note: alag vault tool naam se tay nahi — platform env + Secure Vault flow hi raasta hai (standing rule). |
| L4-03 | Authentication | **GUARDED** | Library-only: Supabase Auth (Architecture §1.1 AUTH box; Master §5 Auth & Roles Owner Expert-Mandatory). Poora faisla Section 8 me. |
| L4-04 | Authorization | **GUARDED** | = L2-02/L5-03 (RBAC + RLS + fail-closed). |
| L4-05 | Input Validation | **PARTIAL** | = L3-05 → M-65. |
| L4-06 | Error Handling | **GUARDED** | = L2-14 (honest failure, retry, outbox, dead-letter). |
| L4-07 | HTTP Status Codes | **PARTIAL** | Kuch sanket hain: webhook signature fail = 400 + log (Backend skill SOP 4); toggle OFF par `feature_off` jawab, 404 kabhi nahi (Architecture §2.6 — jaanboojh kar design); API Designer "error codes saaf" (Master §9). **Missing:** pakki convention table (401 kab, 403 kab, 409 conflict kab, 429 kab) — bina iske har developer apna matlab banayega. → M-67 |
| L4-08 | Async / Await | **GUARDED** | Design async-first hai: message_queue + outbox (Architecture §1.4/§1.6), background jobs reminder/recall (Master §5), queue failure booking ko kabhi nahi todegi (§1.6). Sync latke to timeout wala hissa List 6 (M-76) me hai. |
| L4-09 | Concurrency | **PARTIAL** | Pakke hisse: booking atomic guard (§2.1.8), waitlist first-confirm (§2.5), toggle mid-session (Phase/Toggle Rule 6 + 8-test matrix). **Missing:** do staff ek hi patient record ek saath edit karein to kya — abhi Shivaaye pattern "upsert by id, server updated_at hi sach" (Architecture §1.6) = last-write-wins, chupchaap overwrite ho sakta hai. Optimistic-lock/version rule chahiye. → M-68 |
| L4-10 | Race Conditions | **PARTIAL** | Cover hai: (1) booking double-submit — atomic check, haara hua saaf jawab (§2.1.8, M-41); (2) waitlist first-confirm race — pehla confirm jeetega, baaki expired (§2.5, M-41 guard); (3) toggle flip mid-session — draft safe, agla page naya jawab (Phase/Toggle Rule 6, M-11 honest failure). **Missing:** **OTP atomic consume** — Aangan me 2026-11-30 ko asal incident hua tha (parent-reported: non-atomic consume se ek OTP par 5 sessions ban gaye; fix = atomic consume). Humara patient OTP Edge Function (Architecture §1.2) is rule ke bina banega to wahi race yahan hogi. Rule: ek hi atomic UPDATE (consumed=false → true) jo jeete wahi session; parallel replay test lazmi. → M-69 |
| L4-11 | SQL Injection | **GUARDED** | = L2-03. |
| L4-12 | XSS | **GUARDED** | = L2-04. |
| L4-13 | CSRF | **MISSING** | Poore design me CSRF/SameSite/cookie ka zikr hi nahi (grep: zero hits). Abhi auth Bearer JWT (Authorization header) se hai — wo CSRF se zyada surakshit hai. **Par** M-55 me hum httpOnly cookie session ki salah de rahe hain — cookie aate hi CSRF guard (SameSite=Lax/Strict + state-changing requests par origin/CSRF token check) lazmi ho jayega. Dono faisle ek saath likhne padenge, warna ek fix dusri galti khol dega. → M-70 |
| L4-14 | HTTPS / TLS | **PARTIAL** | Platform deta hai: Vercel + Supabase HTTPS default; DevOps charter me "SSL" kaam likha hai (Master C-29). Webhook signature verify hai (Backend skill SOP 4) — par TLS ke pakke rules nahi: HSTS, http→https redirect, mixed-content ban, custom domain par SSL (M-05 custom domain gate se juda), webhook sirf HTTPS + signature dono. Security headers ek line me hai (Master §12) bina list ke. → M-71 |

**List 4 ginati: GUARDED 8 · PARTIAL 5 · MISSING 1 = 14.**

---

## 5. LIST 5 — Architecture/backend (13 topics)

| # | Topic | Status | Humara design — saboot + stage |
|---|---|---|---|
| L5-01 | JWT & Token Refresh | **PARTIAL** | = L1-07/08/10/11 ek saath: platform (Supabase Auth) JWT sign/verify + refresh rotation deta hai (README verified 2026-12-03); humare design me enable + test rules missing → M-56. Day-1 lazmi. |
| L5-02 | Session Management | **PARTIAL** | Staff-exit revoke hai (§4.3); logout invalidation, session timeout, ek user ki kitni sessions — tay nahi → M-56. Day-1 lazmi. |
| L5-03 | RBAC | **GUARDED** | Permission matrix (Architecture §1.3), role sirf kam kar sakta hai badha nahi, fail-closed (M-01), har refusal audit. Day-1 (Option 1 ka hissa). |
| L5-04 | Row-Level Security | **GUARDED** | Deny-by-default, per-operation policies USING + WITH CHECK, helper private schema me security definer + fixed search_path, `(select auth.uid())` wrap (Database skill SOP 1–2). 2-clinic test hard gate. Day-1 (Option 1 ki neev). |
| L5-05 | Rate Limiting | **PARTIAL** | = L1-01/L2-08 → M-51. Public booking endpoint par per-number daily cap hai (§4.8) — achha; OTP/auth/API limits tay karni hain. Day-1. |
| L5-06 | API Gateway | **GUARDED (platform)** | Day-1: Supabase (PostgREST/Kong) + Vercel functions hi gateway ka kaam karenge — apna gateway banana over-engineering hoga. Humara apna kaam: 1000-clinic stage / self-host par hi. Setup par verify: Kong rate-limit config. |
| L5-07 | Reverse Proxy | **GUARDED (platform)** | Vercel edge + Supabase Envoy/Kong (supabase README: "Envoy is a cloud-native, high-performance edge and service proxy" — verified 2026-12-03). Apna proxy sirf self-host stage par. |
| L5-08 | Load Balancing | **GUARDED (platform)** | Vercel/Supabase managed — Day-1 se 100 clinics tak humara kaam nahi. 1000+ clinics ya self-host par hi apna design lagega. |
| L5-09 | Caching | **PARTIAL (stage-marked)** | = L2-13. Day-1: CDN + PWA cache + initPlan caching kaafi. Server-side cache 100+ clinics par. |
| L5-10 | Cache Invalidation | **PARTIAL** | Aadha design hai: flag-store down = last-known + default (Architecture §1.6) — matlab purana jawab chalega, crash nahi. **Missing:** toggle flip dusre devices tak kitni der me pahunchega (realtime/poll/TTL) — M-24 asal incident tha (do devices disagree). Kill switch "seconds me band" (Guardian 2.7) ka daava hai par mechanism tay nahi. Rule + test chahiye: flag change ≤ X seconds me sab devices par, kill switch turant. → M-72 |
| L5-11 | Database Indexing | **GUARDED** | DB dept deliverable (Master §6), policy columns par index (Database skill SOP 2), patientId index (Architecture §1.2). Day-1. (N+1 ki kami L2-12/M-63 me alag hai.) |
| L5-12 | Database Transactions | **PARTIAL** | Booking atomic insert (§2.1.8 "database constraint/transaction") + import rollback (M-17) hai. **Missing:** pakki transaction policy — kaun se multi-write kaam ek transaction me honge (booking + queue + audit ek saath fail/succeed), aur kahan jaanboojh kar alag honge (queue failure booking ko nahi todegi — §1.6, ye ulta case bhi likhna hai). → M-73 |
| L5-13 | Database Migrations | **GUARDED** | Expand-contract (M-47, §2.14 step 4: schema badlav + flag flip ek deploy me kabhi nahi), Database skill SOP 4 "rollback plan bina migration nahi". Day-1. (List 6 ki garbled pehli line yahi topic tha — dedupe, ek hi baar gina.) |

**List 5 ginati: GUARDED 7 · PARTIAL 6 · MISSING 0 = 13.**

---

## 6. LIST 6 — Reliability/backend (13 topics)

| # | Topic | Status | Humara design — saboot + stage |
|---|---|---|---|
| L6-01 | Connection Pooling | **GUARDED (platform)** | Supabase ka pooler (Supavisor) platform deta hai — humara kaam sirf setup par verify karna hai: serverless/functions ke liye transaction mode, direct connection migrations ke liye. Ye setup-time verify item hai (fresh check build par hoga — abhi UNVERIFIED detail). Day-1 platform, apna pooler kabhi nahi (self-host stage alag). |
| L6-02 | Message Queues | **GUARDED** | message_queue + dedupe key (apptId+template+refId) (Architecture §1.4C, §2.2), cap par alert chupchaap drop nahi (M-14), PENDING_META pattern. |
| L6-03 | Background Jobs | **GUARDED** | Reminder/recall queues (Master §5), Backend skill SOP 5 (retry + dead-letter + clinic ko saaf status), waitlist expiry scheduled job (§2.5), outbox retry (§1.6). |
| L6-04 | Webhooks | **GUARDED** | Signature verify raw body par + timestamp tolerance + fail = 400 + log, process kabhi nahi (Backend skill SOP 4); duplicate event id store (SOP 3); Integrations Engineer skill me "webhook signature verify" (Master §9). **UNVERIFIED detail:** Razorpay/Meta ke exact signature fields — official docs fresh-open build par hoga (Backend skill khud ye kehta hai). |
| L6-05 | Idempotency | **PARTIAL** | Mazboot hissa: har mutating API idempotency key + webhook duplicate store (Backend skill SOP 3) — Razorpay/Meta webhook replays cover hain; message dedupe keys (§1.4C). **Missing:** public booking POST par idempotency key — atomic slot guard (§2.1.8) same-slot double-booking rokta hai, par patient double-tap karke do alag slots book kar de to? Booking submit par idempotency key + test chahiye. → M-74 |
| L6-06 | Circuit Breakers | **MISSING** | Design me circuit breaker kahin nahi (grep: zero hits). Kill switch manual hai (insaan band karega); retry+backoff hai (SOP 3) par "integration baar-baar fail ho raha hai to kuch der ruk jao" wala automatic breaker nahi. Meta/Razorpay down ho to queue retry loop + kharcha badhega. → M-75 |
| L6-07 | Timeouts & Retries | **PARTIAL** | Retries pakke hain: retry+backoff (SOP 3), outbox retry triggers (§1.6), dead-letter (SOP 5). **Timeouts gayab hain:** poore design me kisi bahari call (Supabase sync, Meta, Razorpay, LLM) par timeout ki sankhya nahi. Asal saboot: Shivaaye sync hung-fetch 2026-12-03 (Dentist OS chat — fetch latka raha, timeout nahi tha). Rule: har bahari call par timeout + latka-hua-call test. → M-76. *Shivaaye wala fix uski apni chat me.* |
| L6-08 | Docker | **GUARDED (decision — Day-1 nahi)** | Day-1 par Docker/self-host **nahi** hoga — Vercel + Supabase managed hi chalega (founder non-tech; Tools file verdict: platform floor ~$45/mo). Docker tabhi aayega jab self-host ka faisla ho (1000-clinic stage) — abhi usey jodna over-engineering + risk hai. Ye "missing" nahi, jaanboojh kar liya gaya faisla hai. |
| L6-09 | CI/CD | **GUARDED** | GitHub Actions CI/CD + branch protection + Dependabot (Master §10), N5 CI gates, single-deployer rule (Quality OS), staging-first (L3-10), canary rings (§2.14). |
| L6-10 | Unit vs Integration vs E2E Testing | **GUARDED** | QA dept: unit + integration + E2E (Master §11); Vitest (unit/component) + Playwright (E2E) verified; upar se N1 property-based, N2 contract (frontend↔backend/webhook), N12 smoke. Teeno paratein design me hain. |
| L6-11 | Logging & Monitoring | **GUARDED** | = L2-15 (Sentry + Better Stack + PostHog + audit_log + Golden Signals). |
| L6-12 | Distributed Tracing | **PARTIAL (stage-marked)** | Day-1 par Sentry performance traces kaafi hain (Sentry stack me hai). Poora distributed tracing (OpenTelemetry type) 100+ clinics par hi matlab rakhta hai — abhi jodna over-engineering. Design me tracing ka zikr nahi, isliye PARTIAL; registry entry nahi (stage note hi kaafi hai — 100-clinic gate par dobara dekha jayega). |
| L6-13 | Backup & Disaster Recovery | **PARTIAL** | Backup hissa GUARDED: Supabase Pro auto-backup + monthly restore drill + export hamesha khula (Architecture §1.7, M-48/M-49). **DR hissa missing:** poora project ud jaye to naye project par restore ka runbook, RTO (kitni der me wapas) / RPO (kitna data loss chalega) targets — kahin tay nahi. → M-77 (targets INTERNAL TARGET label ke saath) |

**List 6 ginati: GUARDED 8 · PARTIAL 4 · MISSING 1 = 13.**

---

## 7. PROPOSED MISTAKE REGISTRY ENTRIES — M-51…M-77 (27 nayi)

> Ye entries Master File §9 Part 1.2 ke format me hain (ID | Galti | Kyun hogi | Kaise dikhegi | Pakadne wali jaanch | Stage). Registry me asal entry Guardian (C-01) + Registry Keeper (C-04) same-day rule se hogi — ye proposed text hai, merge Guardian karega. "Guard kahan judega" har entry ke neeche diya hai.

**G. Auth / Login (List 1 se)**

| ID | Galti | Kyun hogi | Kaise dikhegi | Pakadne wali jaanch | Stage |
|---|---|---|---|---|---|
| M-51 | OTP/login/API par rate limit + lockout ki pakki sankhya nahi | Policy tay hi nahi ki | 10,000 koshish me OTP toot jaye; password brute-force | Rate-limit test: OTP par max attempts + lockout window (sankhya INTERNAL TARGET, build par tay); BugHunter hunt-brute-force 4-state classification. **Sub-guards (Checker F-3):** rate-limit concurrent-bypass (parallel requests counter race) test + X-Forwarded-For par blind trust nahi (hunt-brute-force / hunt-race-condition) | Build+Launch |
| M-52 | OTP API response ya log me aa jaye | Custom OTP flow me debug shortcut | Response body me OTP dikhe | Response-scan test: OTP value kabhi response/log me nahi; secrets scan | Build |
| M-53 | OTP expiry/single-use/max-attempts tay nahi | Platform default par chhod diya | Purana OTP ghanton baad bhi chale; ek OTP do baar chale | Expiry + single-use + attempts test (sankhya build par tay, INTERNAL TARGET) | Build |
| M-54 | Error message se user pehchana jaye ("email not found") | Madadgar error likhne ki aadat | Attacker ko pata chale kaun sa number/email registered hai | Enumeration test: registered vs unregistered par ek jaisa jawab + ek jaisi timing (hunt-forgot-password Class 1) | Build |
| M-55 | Session token localStorage me rakha | Supabase client default + purana Shivaaye pattern | XSS script token chura kar session hijack kare | Token-storage audit: httpOnly cookie hi; localStorage me token = REJECT (Guardian 2.4 me naya item). **Sub-guard (Checker F-3):** cookie flags poori list — Secure + HttpOnly + SameSite + `__Host-` prefix (hunt-session) | Build+Launch |
| M-56 | Refresh rotation / logout invalidation ON nahi | Platform feature hai par enable+test nahi kiya | Churaya refresh token baar-baar chale; logout ke baad purana token zinda | Rotation + reuse-detection test; logout ke baad purana token = deny test. **Sub-guard (Checker F-3):** custom patient JWT par `alg:none` + kid/jku header test (hunt-jwt-crypto) — patient JWT Edge Function se mint hota hai, isliye test naam se likha | Build+Launch |
| M-57 | Reset link do baar chale / guessable / expiry nahi | Reset flow design hi nahi kiya | Ek link se do baar password badle; id guess karke reset | Reset single-use + expiry + random-token test (M-07/M-18 pattern). **Sub-guard (Checker F-3):** reset-token parallel-use race test — do ek-saath request (hunt-race-condition "password-reset token race") | Build |
| M-58 | Email/phone change bina re-auth; reset ke baad purani sessions zinda | "Settings change" ko halka liya | Churaya session email badal kar account kabza kare | Re-auth test (change par dobara OTP/password); reset → saari sessions revoke test | Build |
| M-59 | OAuth state/PKCE check nahi (Embedded Signup) | Token exchange server-side hai, state bhool gaye | Attacker apna Meta account victim clinic se jod de | State CSRF test (hunt-oauth); redirect_uri allowlist test | Launch |
| M-60 | Super Admin / Clinic Admin par 2FA nahi | "Baad me karenge" | Ek password leak = saari clinics ka data | 2FA (TOTP) Super Admin + Clinic Admin par launch gate; backup-code brute-force test (hunt-mfa-bypass Pattern 6) | Launch |

*Guard kahan judega:* M-51…M-60 → Architecture §1.2/§1.3 (auth rules) + `dentalos-security-defensive-audit` SOP 3 (auth tests) + Guardian Checklist 2.4 (naye items) + Launch Checklist 2.7 (M-60 gate).

**H. Web/API suraksha (List 2/3/4 se)**

| ID | Galti | Kyun hogi | Kaise dikhegi | Pakadne wali jaanch | Stage |
|---|---|---|---|---|---|
| M-61 | CORS allowlist config tay nahi (* khul jaye) | Skill me ek line hai, config nahi | Koi bhi website humari API ko browser se padhe | CORS probe test: sirf apne origins + credentials rules (hunt-cors Phase 1–2) | Build |
| M-62 | .env/secret GitHub par chala jaye | .gitignore/scan gate pakka nahi | Secret public repo me; bot minutes me utha le | gitleaks pre-push + CI scan (N5); leak ho to turant rotation playbook | Build+Operate |
| M-63 | N+1 query — list screen par sauon chhoti queries | ORM/client loop me query | Patient list slow, database bill badha | Query-count test badi list par; RLS perf p95 record (Database skill) | Build |
| M-64 | Debug nahi kar sakte — request-id/structured log/error catalogue nahi | "Log hai" maan liya | Clinic ki shikayat par wajah dhoondhna mushkil | Har error par request-id + structured log; error-code catalogue review (API Designer) | Build+Operate |
| M-65 | API input bina schema validation (zod) | Form validation ko hi kaafi mana | Galat type/extra field (isAdmin type) server tak pahunche | Schema test har endpoint par: galat input = saaf 400, mass-assignment test. **Note (Checker):** ReDoS (hunt-brute-force) — humare product me user-input regex surface chhota hai; schema validation ke saath ye ek line kaafi hai (alag entry nahi) | Build |
| M-66 | Pagination/limits nahi — poori list ek saath | Chhote data par test kiya | Badi clinic par screen latke, egress bill badhe | List-limit test: har list endpoint par max page size + cursor | Build |
| M-67 | HTTP status code convention nahi | Har developer apna matlab banaye | Frontend galat jawab par galat vyavhaar | Status-code table (401/403/404/409/429) + contract test (N2) | Build |
| M-68 | Do staff ek record edit karein — chupchaap overwrite | Last-write-wins default | Pehle wale ka kaam gayab, pata bhi nahi | Concurrent-edit test: version mismatch = saaf takraav sandesh | Build |
| M-69 | OTP consume atomic nahi — ek OTP, kai sessions | Check-phir-use do kadam me | Parallel replay se 5 sessions (Aangan 2026-11-30 asal incident, parent-reported) | Parallel OTP replay test: ek OTP = ek hi session, baaki deny. **Sub-guard (Checker F-3):** account-create race — do simultaneous signup = duplicate clinic/account test (hunt-race-condition partial-construction pattern) | Build+Launch |
| M-70 | Cookie session par CSRF guard nahi | Cookie aaya, CSRF bhool gaye | Dusri site se clinic admin ke browser se kaam ho jaye | CSRF test: SameSite + origin/token check har state-change par. **Sub-guard (Checker F-3):** JSON-CSRF via `text/plain` content-type test (hunt-csrf — JSON endpoint bhi CSRF-resistant nahi agar simple content-type accept kare) | Build |
| M-71 | HTTPS/TLS rules tay nahi (HSTS, mixed content, webhook TLS) | "Platform HTTPS deta hai" maan liya | http link/mixed content se data beech me padha jaye | TLS/header scan: HSTS, redirect, security headers list; webhook HTTPS+signature dono | Launch |

*Guard kahan judega:* M-61/M-65/M-67/M-70/M-71 → Architecture §1.4 (data flows) + Backend skill SOP + Guardian 2.4. M-62 → DevOps/CI (N5) + Guardian GAP-4. M-63/M-66 → Database skill + QA. M-64 → DevOps/SRE skill. M-68/M-69 → Architecture §1.6/§2.1 + QA concurrency tests.

**I. Reliability (List 5/6 se)**

| ID | Galti | Kyun hogi | Kaise dikhegi | Pakadne wali jaanch | Stage |
|---|---|---|---|---|---|
| M-72 | Flag change dusre devices tak der se pahunche (cache invalidation) | Propagation mechanism tay nahi | Ek device ON, dusra OFF (M-24 dobara); kill switch "seconds" ka daava jhootha | Propagation-time test: flip → sab devices ≤ tay samay (INTERNAL TARGET); kill-switch drill | Build+Launch |
| M-73 | Multi-write kaam aadha ho jaye (transaction policy nahi) | Har write alag-alag | Booking bani, queue/audit nahi — ya ulta | Atomicity test: booking+queue+audit ek saath; jaanboojh kar alag wale (queue fail ≠ booking fail) likhe hue | Build |
| M-74 | Booking double-submit — do alag slots ek hi patient ke naam | Idempotency key booking POST par nahi | Double-tap = do bookings, chair block | Double-submit test: ek idempotency key = ek booking | Build |
| M-75 | Circuit breaker nahi — fail integration par retry loop | Retry hai, rukna nahi | Meta down → queue ghumti rahe, kharcha/alert bhadke | Breaker test: lagatar fail = kuch der rukna + saaf status clinic ko | Build+Operate |
| M-76 | Bahari call par timeout nahi — fetch latak jaye | Default par chhoda | Sync ghanton latka (Shivaaye 2026-12-03 asal incident, Dentist OS chat) | Timeout test har bahari call par (sankhya INTERNAL TARGET); latka-call drill | Build+Launch |
| M-77 | DR runbook + RTO/RPO targets nahi | Backup ko hi DR maan liya | Project ud jaye to wapas lane ka raasta/samay tay nahi | DR drill: naye project par restore + samay napna; RTO/RPO INTERNAL TARGET likha hua | Launch+Operate |

*Guard kahan judega:* M-72 → Toggle design (Phase/Toggle §2) + Architecture §1.6. M-73/M-74 → Architecture §2.1/§1.4 + Backend skill. M-75/M-76 → Backend skill SOP 3/5 + Architecture §1.5 integrations. M-77 → Architecture §1.7 + DevOps skill.

**Registry ginati:** maujooda 50 (M-01…M-50) + proposed 27 (M-51…M-77) = **77 entries** (Guardian merge ke baad).

---

## 8. AUTH FAISLA — Library-only, khud kabhi nahi (fresh GitHub saboot, 2026-12-03)

Founder ki List 1 ka fix tha: **"auth khud mat banao, library use karo."** Humara design pehle se yahi kehta hai (Architecture §1.1: Supabase Auth). Aaj (2026-12-03) teeno candidates ke asal GitHub pages khol kar dobara verify kiya:

| Candidate | GitHub saboot (2026-12-03, asal page) | Faisla |
|---|---|---|
| **Supabase Auth (GoTrue)** — github.com/supabase/auth | 2,616★ · MIT · 2,486 commits · 1,049 releases · active. README: JWT issuing, RLS with PostgREST, email/password/magic-link/phone sign-in, external providers; refresh-token rotation + reuse detection; asymmetric JWT keys (RS256 default); `/otp`, `/recover`, `/logout`, `/reauthenticate` endpoints; rate-limit settings. Poora Supabase (github.com/supabase/supabase): 115,821★ · Apache-2.0 · 40,467 commits · active | **CHALEGA (Day-1)** |
| **Better Auth** — github.com/better-auth/better-auth | 30,979★ · MIT · 8,180 commits · 1,006 releases · created 2024-05-19 · active. README: "Whether you need 2FA, multi-tenant support…" | **KEEP as backup** (purani verified research 2026-11-29 me bhi KEEP tha) |
| **Auth.js (NextAuth)** — github.com/nextauthjs/next-auth | 28,392★ · ISC · active. README khud kehta hai: "Auth.js is now part of Better Auth. We recommend new projects to start with Better Auth…" | **STUDY-ONLY for new build** (purana faisla barkarar) |

**Kyun Supabase Auth hi Option 1 ke saath fit hai (simple shabdon me):** Humara poora taala ek hi jagah hai — database (RLS) JWT ke `app_metadata` claim se clinic pehchanta hai (Architecture §1.2). Supabase Auth wahi JWT banata hai jo PostgREST verify karta hai — auth, database aur taala ek hi platform ke hain, beech me apna code ghusane ki jagah hi nahi. Better Auth achhi library hai, par use Supabase ke saath chalane ka matlab hoga do auth systems ka mel — wahi "do jagah sach" wali galti (M-25 pattern). Isliye: **ek hi auth = Supabase Auth.** Better Auth tabhi socha jayega jab kabhi Supabase chhodne ka faisla ho (1000-clinic stage ka sawal, abhi nahi).

**Kabhi khud nahi banega (hand-roll banned list):**
1. OTP banana/verify karna — platform/library (patient OTP bhi platform pattern par; humara Edge Function sirf JWT mint karega, OTP logic library ki — M-52/M-53/M-69 rules ke saath)
2. JWT sign/verify — platform (RS256 keys, rotation platform ki)
3. Password hashing — platform (algorithm setup par verify karke likha jayega)
4. Reset tokens banana/expire karna — platform (`/recover`)
5. Session/refresh rotation + reuse detection — platform (enable + test humara kaam, M-56)
6. MFA/TOTP (2FA) — platform feature (M-60; verify at build)
7. OAuth state/PKCE — library/platform flow (M-59 test humara kaam)

Humara apna kaam sirf ye hai: **sahi settings ON karna + har ek ka test likhna** (Section 9). Settings galat = library hote hue bhi galti hogi — isiliye M-51…M-60 entries bani hain.

---

## 9. BUILD-TIME SECURITY GATES — Launch se pehle ye sab PASS (warna launch nahi)

Ye Guardian Launch Checklist (2.7) + Code Module Checklist (2.4) ke upar **is cross-check se jude naye gates** hain. Har gate par saboot (test report/screenshot/log) lazmi hai — bina saboot Guardian VETO karega. Labels: PLATFORM REQUIREMENT = platform ki shart; INDUSTRY STANDARD = duniya ka maana hua niyam (source ke saath); INTERNAL TARGET = humara apna tay kiya niyam.

**Auth gates (M-51…M-60):**
- [ ] OTP rate limit + lockout test PASS (sankhya tay, INTERNAL TARGET) — M-51
- [ ] OTP response/log scan clean — M-52
- [ ] OTP expiry + single-use + max-attempts test PASS — M-53
- [ ] Enumeration test: registered/unregistered ek jaisa jawab — M-54
- [ ] Token storage audit: httpOnly cookie hi, localStorage me token zero — M-55
- [ ] Refresh rotation ON + reuse-detection test + logout-invalidation test — M-56 (PLATFORM REQUIREMENT: rotation setting)
- [ ] Reset single-use + expiry test — M-57
- [ ] Email/phone change par re-auth + reset par saari sessions revoke test — M-58
- [ ] OAuth state + redirect_uri allowlist test (Embedded Signup) — M-59
- [ ] **Super Admin + Clinic Admin par 2FA ON** — M-60 (launch blocker)

**API/Data gates (M-61…M-71):**
- [ ] CORS allowlist config + probe test — M-61
- [ ] Secrets scan (gitleaks) CI me + .gitignore verify + leak-rotation playbook ready — M-62 (N5)
- [ ] Badi list par query-count (N+1) test + RLS perf p95 recorded — M-63
- [ ] Request-id + structured logs + error-code catalogue review — M-64
- [ ] Har endpoint par schema validation (zod) + mass-assignment test — M-65
- [ ] Har list endpoint par pagination limit test — M-66
- [ ] Status-code convention table + contract test — M-67 (N2)
- [ ] Concurrent-edit takraav test — M-68
- [ ] **OTP parallel replay test: ek OTP = ek session** — M-69 (Aangan sabak)
- [ ] CSRF test (cookie session par SameSite + origin/token) — M-70
- [ ] TLS/header scan: HSTS + redirect + security headers; webhook HTTPS+signature — M-71

**Reliability gates (M-72…M-77):**
- [ ] Flag propagation-time test + kill-switch drill — M-72
- [ ] Multi-write atomicity test (booking+queue+audit) — M-73
- [ ] Booking double-submit idempotency test — M-74
- [ ] Circuit breaker test (integration down drill) — M-75
- [ ] **Har bahari call par timeout test + latka-call drill** — M-76 (Shivaaye sabak)
- [ ] DR drill: naye project par restore + RTO/RPO likha hua — M-77 (INTERNAL TARGET)

**Pehle se maujood gates (dohrao nahi, yaad ke liye):** 2-clinic isolation (M-06) · fail-closed role test (M-01) · handler-level role guard (M-02) · hashed PINs + custom domain + RLS (M-04/M-05) · Supabase Pro + Vercel Pro (M-49/M-50) · restore drill is mahine ka (M-48) · Meta templates + opt-in (EM-6) · rollback plan (M-47) · lawyer-review list clear (Guardian 2.7).

---

## 10. HONEST GAPS — Jo lists me hai par humare paas abhi nahi, aur lists se aage jo BugHunter pakadta hai

**Lists ke andar ke asal gap (upar ginaye gaye — yahan sirf saar):** 8 MISSING (2FA, CSRF, OTP-response rule, enumeration rule, re-auth/session-revoke flow, pagination, circuit breaker) + 31 PARTIAL. Inme se koi bhi "chhota" nahi hai — patient data hai. Achhi baat ye hai ki ye sab **build se pehle** pakde gaye hain; har ek ka guard + test upar likha hai. Buri baat imaandaari se: **design kagaz par mazboot hai, par ek bhi guard abhi test se proven nahi hai** — pehla proof build ke tests se aayega (skills sab DESIGNED—NOT PROVEN hain).

**Lists se aage — BugHunter patterns jo humare product par lagu hain (defensive, sirf apna product):**
1. **File upload (X-ray vault):** magic-bytes check, SVG XSS, size/type limits, private storage + signed URLs — Security skill SOP 4 me hai; `hunt-file-upload` audit me rahega. Status: design GUARDED, test baki.
2. **SSRF:** humari koi feature bahari URL fetch kare (website import, image URL) to allowlist lazmi — Security skill SOP 5 me hai; `hunt-ssrf` audit me. Status: GUARDED design.
3. **Business logic:** billing void, EMI, membership — paisa-logic par property-based tests (N1) + `hunt-business-logic`. Status: GUARDED design.
4. **LLM prompt injection:** WhatsApp bot se diagnosis/price nikalwane ki koshish — M-37 banned-answer detector + red-team prompts (AI Safety role, Master §8). Status: GUARDED design.
5. **Clickjacking / security headers:** headers ki list tay nahi (M-71 me jud gayi hai) — X-Frame-Options/CSP build par tay hogi.
6. **Session fixation:** login par session id badalna (hunt-session Phase 1) — platform sambhalta hai, test M-56 ke saath judega.
7. **Verbose errors:** error jawab me SQL/stack leak na ho — M-64 (error catalogue) me shamil; BugHunter `hunt-exceptional-conditions` audit me.
8. **2FA backup codes brute-force:** jab 2FA aayega (M-60), backup codes par bhi rate limit (hunt-mfa-bypass Pattern 6) — M-60 ke test me shamil rakha hai.

**Shivaaye demo ki haalat (sirf note — fix uski apni chat me, yahan kaam nahi hoga):** admin123 default password (L1-19/M-04), plaintext demo PINs (L2-05/M-04), localStorage-based session/flags (L1-09/M-55, M-24), sync fetch par timeout nahi (L6-07/M-76 — 2026-12-03 hung-fetch incident). Ye sab Shivaaye ke launch gates me pehle se likhe hain (M-04/M-05 launch blockers).

**UNVERIFIED items (is audit se jude — fact mat bolo):**
- Supabase Auth ke exact rate-limit numbers, OTP expiry defaults, password hashing algorithm — setup par official docs se verify honge (is audit me sirf GitHub README dekha gaya, 2026-12-03).
- Razorpay/Meta webhook signature ke exact fields — official docs fresh-open build par (Backend skill khud UNVERIFIED kehta hai).
- Supabase pooler mode (transaction vs session) — setup par verify.
- Aangan OTP race incident ki detail parent-reported hai (2026-11-30); is audit me uski file dobara nahi kholi gayi — fix pattern (atomic consume) M-69 me likha hai.
- Shivaaye hung-fetch incident Dentist OS chat se hai (2026-12-03, parent-reported) — yahan sirf cross-reference hai.

---

## 11. COMPLETENESS CHECKLIST (is audit ka — sach ke saath)

- [x] List 1 ke 20 items — har ek GUARDED/PARTIAL/MISSING + saboot (Section 1)
- [x] List 2 ke 20 items (Section 2)
- [x] List 3 ke 10 fixes (Section 3)
- [x] List 4 ke 14 topics (Section 4) — race conditions ke 4 case alag-alag (booking double-submit, OTP atomic consume, toggle mid-session, waitlist first-confirm)
- [x] List 5 ke 13 topics (Section 5) — platform vs humara kaam + stage (Day-1/100/1000) har ek par
- [x] List 6 ke 13 topics (Section 6) — Migrations dedupe (List 5 #13)
- [x] Kul ginati: **51 GUARDED · 31 PARTIAL · 8 MISSING = 90 rows** (89 unique + 1 duplicate)
- [x] Har PARTIAL/MISSING par exact guard (kahan judega) + Registry entry M-51…M-77 (27 entries, Section 7)
- [x] Auth library fresh GitHub verification 2026-12-03: Better Auth 30,979★ MIT · Supabase 115,821★ Apache-2.0 · supabase/auth 2,616★ MIT · Auth.js 28,392★ ISC (Section 8)
- [x] Build-time security gates checklist (Section 9)
- [x] Lists se aage BugHunter flags (Section 10) — defensive, sirf apna product
- [x] Shivaaye demo kamzoriyan note ki gayi, fix uski chat ke liye chhoda (chats mix nahi)
- [x] **Independent check is audit ka — HO GAYA (2026-12-03)** — verdict PASS-WITH-FIXES (`SECURITY_CROSSCHECK_CHECK_2026-12-03.md`); fixes F-1/F-2/F-3 is file me lagaye gaye (Registry Merger team, 2026-12-03)
- [x] Registry entries M-51…M-118 ka Master File me merge — **HO GAYA (2026-12-03)** (Registry Merger team; M-51…M-77 Section 7 se + M-78…M-118 checker addendums se; Master File §9 Part 1.2, kul 118 entries; merge log checker file ke end me)

*Sources: Master File (2026-12-03), Architecture Blueprint (2026-12-03, check PASS), Quality Operating System (2026-12-03), Guardian Operating Pack (2026-12-03), dentalos-security/backend/database skills, BugHunter skills (local text-only, 29,698★ MIT verified 2026-11-30), verified-resources research (2026-11-29), GitHub asal pages (better-auth/better-auth, supabase/supabase, supabase/auth, nextauthjs/next-auth — khole gaye 2026-12-03). Benchmark labels har jagah: PLATFORM REQUIREMENT / INDUSTRY STANDARD (source ke saath) / INTERNAL TARGET.*
