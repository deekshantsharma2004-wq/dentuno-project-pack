# GUARDIAN OPERATING PACK — Dental OS — 2026-12-03

**Status:** Operating pack (chalane ka kagaz) — kuch build nahi hua. Master File ki design ko roz ke istemal wale roop me badla gaya hai.
**Founder order (2026-12-03):** "mistakes wagairah errors wagairah unke pehle se unko sachet karo, Guardian jo bhi" — har team ko kaam se PEHLE apni galtiyon ki chetaavni milegi, Guardian system aaj se active hoga.
**Aadhar files:** `MASTER_FILE_DENTAL_OS_2026-12-03.md` §9 (Protective Systems) + §10 (55 charters, conflict ladder, activation calendar) · `02_RESEARCH/raw-master/team3-protective-systems.md` · `03_WORKFLOW/SKILL_SYSTEM_DAY1_2026-12-03.md` · `03_WORKFLOW/SKILL_SYSTEM_PERSONAS_REST_2026-12-03.md` · `~/workspace/UNIVERSAL_MISTAKE_RULES.md` (11 categories).
**Sach pehle:** Shivaaye = pilot-to-impress (closed client NAHI). Pricing decided, NOT proven. Skills DESIGNED hain, PROVEN nahi — pilot evidence + independent checker PASS bina "proven" nahi bolenge.

**Shabd decode:** Alert Card = kaam shuru karne se pehle mili chetaavni list. Veto = "ye kaam aage nahi jayega" wala adhikaar. Gate = darwaza jahan jaanch hoti hai. Registry = galtiyon ki permanent kitaab (M-01…M-143, Master File §9 Part 1 — 2026-12-03 security + Devil's Advocate merges + 2026-12-05 Rulebook Addendum M-143 ke baad). Override = gate ke fail hone par bhi founder ka likhit risk lena.

**Is pack me kya hai:** 1) Department Alert Cards (35) · 2) Guardian Checklists (7 deliverable types) · 3) Devil's Advocate Runbook (7 roop) · 4) Wave 1 SOPs (6 systems, copy-paste ready) · 5) Mistake Registry Live Rules · 6) Missing-Things Hunt (nayi cheezein jo Master File me nahi theen) · 7) Completeness checklist.

---

## 0. KAUN KYA KAREGA — ek nazar me (Master File charters se)

| Kaam | Owner (charter) | Checker |
|---|---|---|
| Har naye kaam ki jaanch (Registry + rules) | **Guardian Agent (C-01)** | Independent Auditor (C-27) + founder spot-check |
| Gate pass/fail + written veto | **QA Gate (C-02)** | Founder (override sirf written risk acceptance se) |
| Nayi galtiyan dhundhna (hamla) | **Devil's Advocate (C-03)** | Guardian (hamle ka jawab asal hai ya nahi) |
| Registry ki kitaab sambhalna | **Mistake Registry Keeper (C-04)** | Guardian (weekly review) |
| Takraav ho to faisla | Conflict Ladder §7 (Founder > QA Gate VETO > Guardian BLOCK > Security/Isolation FAIL > Checker/Auditor FAIL > IC > Domain Owner > Builder) | — |

**Niyam (permanent):**
1. Har nayi team/agent ko kaam shuru karne se pehle uske department ka **Alert Card** (Section 1) milega + day-one pack (Master File §10 §1) acknowledge karna hoga. Bina card padhe kaam shuru nahi.
2. Har deliverable Guardian Gate se guzrega (Section 2 checklist). Gate fail = kaam aage nahi.
3. Registry wali galti repeat = **STOP + REJECT** (UNIVERSAL_MISTAKE_RULES + Master §9 Part 1.3).
4. Veto override sirf **founder written risk acceptance** se, log ke saath. NEVER list par override kabhi nahi.

---

## 1. DEPARTMENT ALERT CARDS — kaam se pehle ki chetaavni (35 departments)

**Padhne ka tareeka:** Har card me 4 cheezein hain — (a) Tumhare kaam me pehle ho chuki / ho sakne wali galtiyan (Registry M-ID ke saath), (b) Kaise dikhti hai, (c) Guard jo pehle se lagana hai, (d) Kaun si checklist tumhare deliverable par lagegi (Section 2). Registry ki poori detail Master File §9 Part 1.2 me hai — card sirf chetaavni hai, kitaab wahi rahegi.

### Team 1 — Product & Engineering (15)

**CARD 1 — Research & Intelligence (C-05…C-11)**
- Galtiyan: M-20 (builder counts galat — 194/56/115), M-21 (USD→INR bina rate/date), M-22 (vendor number ko fact bolna), M-31 (Dr Alice vendor-credit miss), M-32 (.com hijack vs .in mix), M-33 (Shivaaye ko closed client record karna), M-34 (list sirf memory se), M-35 (pricing ko proven bolna).
- Guard: 14-point coverage checklist pehle; har number par source + date + label (VERIFIED/UNVERIFIED/vendor-reported); domain facts alag-alag file me; Independent Checker (C-12) PASS bina "complete" mat bolo.
- Checklist: Research Report (Section 2.3).

**CARD 2 — Product Management (C-13, C-14, C-15)**
- Galtiyan: M-23 (file-reported ko live bolna), M-34 (memory se list), M-35 (pricing proven bolna), M-36 (Hindi voice claim bina 20-call test).
- Guard: Har feature par PR/FAQ (Wave 1) + kill criteria pehle likho; "live" shabd tabhi jab activation checklist pass ho; acceptance rules testable likho (QA check karega).
- Checklist: Pricing/Claims (2.6) + Research (2.3) jahan lagu.
- **Nayi entries (2026-12-03 security merge):** M-96 (AI-use disclosure policy — founder decision pending), M-113 (scaling-path ADR — vertical → replicas → sharding), M-114 (graceful degradation table), M-116 (ADR pack #1 — bade technical faisle likhit me).
- **Nayi entries (2026-12-03 DA merge):** M-121 (EMI/membership default policy Phase 2 design me lazmi — stage-wise treatment + advance rule).

**CARD 3 — Design (C-17, C-18)**
- Galtiyan: M-11 (success screen save-check bina), M-30 (FAQ/static copy OFF feature ka zikr kare), M-32 (personalized build bina logo/website dekhe), M-44 (GBP price vs website fee-silence alag).
- Guard: Har screen par honest failure state design karo; all-OFF state ka screenshot audit; personalized kaam se pehle clinic ka logo/website/footer-credit dekho (Personalized-Build Gate); price ka ek hi source rakho.
- Checklist: Design Visual (2.1).
- **Nayi entries (2026-12-03 security merge):** M-85 (timezone — UTC storage + IST display; date/time dikhane wali har screen par 3-timezone test).
- **Nayi entries (2026-12-05 Rulebook Addendum):** M-143 (visual error class — overlap/fold/spacing/wrap/duplication/overflow; guard = Measured Visual Gate + Phone Visual Auditor, checklist 2.1A).

**CARD 4 — Frontend Engineering (C-20)**
- Galtiyan: M-01 (unknown id → ON fail-open), M-02 (role gating sirf UI par), M-08 (stored XSS print builder), M-11 (jhoothi "Booking Received"), M-30 (OFF feature ki copy dikhti rahe).
- Guard: Unknown id = OFF + warn (fail-closed test); tab chhupana permission nahi — data-layer guard backend se lazmi; har print/HTML builder me escapeHtml audit; success screen sirf save-confirm ke baad.
- Checklist: Code Module (2.4) + Design Visual (2.1) jahan screen badle.
- **Nayi entries (2026-12-03 security merge):** M-55 (session token localStorage me kabhi nahi — httpOnly cookie hi), M-66 (har list par pagination limit), M-81 (file-name case — Logo vs logo, Linux par 404).
- **Nayi entries (2026-12-03 DA merge):** M-134 (PDF/print output encoding test — naam/notes har field), M-141 (session storage faisla cookie-SSR vs token — build se pehle likhit).
- **Nayi entries (2026-12-05 Rulebook Addendum):** M-143 (visual error class — responsive ek site, 8pt spacing tokens, Measured Visual Gate; frontend "done" bina Phone Visual Auditor measured report ke nahi — checklist 2.1A).

**CARD 5 — Backend Engineering (C-21, C-24)**
- Galtiyan: M-01, M-02, M-03 (toggle flip par role floor nahi), M-12 (missing-id par saved:true), M-13 (sync fail chupchaap drop), M-17 (import bina rollback), M-18 (id collision/guessable), M-25 (booking ke do switches), M-27 (automation refusal silent), M-41 (double-booking race), M-47 (migration + flag flip ek deploy me).
- Guard: Har handler par role guard test; missing-id → saved:false unit test; sync fail = retry + error surface (chupchaap kabhi nahi); import = validation + rollback; ek feature = ek switch (single source); har refusal audit log me; concurrency test booking par; expand-contract migration.
- Checklist: Code Module (2.4).
- **Nayi entries (2026-12-03 security merge):** M-51 (OTP/API rate limit + lockout ki pakki sankhya), M-57 (reset-token parallel race), M-61 (CORS allowlist config), M-65 (har endpoint par zod schema validation), M-67 (HTTP status code convention), M-68 (concurrent edit — chupchaap overwrite nahi), M-69 (OTP atomic consume + account-create race), M-73 (transaction policy), M-74 (booking double-submit idempotency), M-75 (circuit breaker), M-76 (har bahari call par timeout), M-98 (safe-delete SOP), M-100 (migration sirf CI se), M-104 (app role se DDL revoke), M-118 (event ordering rule).
- **Nayi entries (2026-12-03 DA merge):** M-120 (public booking abuse — per-number daily cap + OTP cost cap + fake-pattern alert), M-131 (policy/schema change par isolation regression test CI gate), M-132 (patient JWT minting — platform claims raasta pehle, custom mint par double review), M-133 (webhook signature + replay tests — Razorpay + Meta).

**CARD 6 — Database / Data Engineering (C-22, EXPERT-MANDATORY EM-1)**
- Galtiyan: M-06 (cross-tenant leak), M-15 (localStorage ~5MB bhar jaye), M-16 (corrupt settings → defaults, OFF choices ON), M-17 (aadha import), M-18 (id collision), M-24 (flags per-device disagree), M-48 (backup hai, restore test nahi), M-49 (Supabase Free pause/no-backup par patient data).
- Guard: Har nayi table par clinic_id + RLS + **2-clinic isolation test (hard gate)**; settings ka last-known-good backup; monthly restore drill + log (Section 6, GAP-3); asli patient data par Pro plan launch gate.
- Checklist: Code Module (2.4) + Launch (2.7).
- **Nayi entries (2026-12-03 security merge):** M-63 (N+1 query), M-66 (pagination limits), M-68 (concurrent edit), M-73 (transaction policy), M-98 (safe-delete SOP — bina WHERE DELETE block), M-99 (DB access policy — default read-only), M-101 (backup alag account + PITR faisla), M-102 (FK CASCADE policy), M-104 (DDL revoke), M-113 (scaling-path ADR).
- **Nayi entries (2026-12-03 DA merge):** M-131 (policy/schema change par 2-clinic isolation regression test — CI gate), M-135 (file/X-ray access ownership test isolation suite me).

**CARD 7 — Mobile / PWA (C-25)**
- Galtiyan: M-15 (device storage bharna), M-24 (per-device flags disagree).
- Guard: Quota test har upload type par; flags server se aayein, device par sach mat rakho; PWA offline state me bhi honest screen (jhoothi success nahi — M-11).
- Checklist: Code Module (2.4).
- **Nayi entries (2026-12-03 security merge):** M-55 (token localStorage me nahi), M-72 (flag change dusre devices tak ≤ tay samay me), M-84 (uploads ephemeral FS par nahi — Supabase Storage hi).

**CARD 8 — AI / LLM Engineering (C-23, guardrails EXPERT-MANDATORY EM-2)**
- Galtiyan: M-36 (Hindi accuracy daava bina 20-call test), M-37 (bot diagnosis/dawa/price bol de), M-38 (bot general-purpose ban jaye → Meta ban, Terms §4.7, 15 Jan 2026).
- Guard: Banned-answer detector + bot simulator tests har release par; doctor-approved templates hi chalenge (NC-5: bot jawab approver ≠ bot builder); 20 asli Hinglish calls test pass bina voice claim nahi; prompt badalna = code change = Guardian gate (Section 6, GAP-5).
- Checklist: Code Module (2.4) + Client-facing Text (2.5) bot copy par.
- **Nayi entries (2026-12-03 security merge):** M-76 (LLM call par bhi timeout lazmi), M-114 (LLM down ho to degradation mode — bot band, manual raasta saaf).
- **Nayi entries (2026-12-03 DA merge):** M-126 (bot scope-guard — clinic-topic bahar = refuse + handoff; Meta quality-rating monitor + auto-pause), M-136 (price-pattern guard — digit + Hindi/English number-words; 20 jailbreak simulator tests).

**CARD 9 — API / Integrations (C-21 ke saath)**
- Galtiyan: M-13 (webhook/sync fail silent), M-38 (Meta scope creep), M-39 (bina opt-in broadcast → ban), M-47 (migration + flip ek saath).
- Guard: Har integration ka fail-mode likho (retry, alert, manual fallback — Section 6, GAP-9); Meta templates par platform check har baar (EM-6); opt-in + STOP check har broadcast par.
- Checklist: Code Module (2.4) + Launch (2.7) integration ON karne par.
- **Nayi entries (2026-12-03 security merge):** M-59 (OAuth state/PKCE check — Embedded Signup), M-61 (CORS allowlist), M-75 (circuit breaker), M-76 (timeouts), M-111 (third-party outage watching), M-118 (event ordering + idempotent consumer).
- **Nayi entries (2026-12-03 DA merge):** M-126 (Meta quality-rating daily check + girne par clinic alert + marketing auto-pause), M-133 (webhook signature + replay tests — Razorpay + Meta).

**CARD 10 — DevOps / SRE / Platform (C-29, C-30, C-31)**
- Galtiyan: M-10 (audit log cap 1,000 silent drop), M-14 (outbox >500 silent drop), M-48 (restore test nahi), M-49 (Supabase Free pause), M-50 (Vercel Hobby par commercial site — allowed nahi).
- Guard: Har cap par alert/archive test; monthly restore drill; launch gates: Supabase Pro + Vercel Pro (commercial) bina launch nahi; incident par IC (C-31) ek channel, ek record.
- Checklist: Launch (2.7).
- **Nayi entries (2026-12-03 security merge):** M-62 (secrets scan CI me + leak-rotation playbook), M-64 (request-id + structured logs), M-76 (timeouts), M-77 (DR runbook + RTO/RPO), M-78 (boot env validation), M-79 (localhost/absolute-path lint), M-80 (schema-version probe post-deploy), M-81 (file-name case), M-82 (lockfile + npm ci + CI typecheck), M-83 (Node version pin), M-84 (uploads sirf Supabase Storage), M-88 (deploy-guard + prod banner), M-89 (retry jitter), M-91 (alert thresholds + phone routing), M-92 (pre-scale + sterile deploy freeze), M-100 (migration sirf CI se), M-101 (backup alag account + PITR faisla), M-103 (AI agents = read-only prod), M-106 (delete protection ON), M-107 (mass-delete alert), M-108 (health endpoint — DB+queue+Meta), M-109 (SSL/domain expiry watcher), M-110 (deploy markers), M-112 (status page launch gate), M-115 (load test — sirf staging par), M-117 (domain + DNS checklist).
- **Nayi entries (2026-12-03 DA merge):** M-131 (schema/policy change par isolation regression test CI me auto — bina pass deploy nahi), M-142 (AI prod-write exception: founder likhit haan + staging-first + log; bina iske kabhi nahi).

**CARD 11 — QA Engineering (C-26)**
- Galtiyan: M-01, M-02, M-08, M-11, M-12, M-19 (analytics 3 defects), M-25, M-29 (dependency hint nahi), M-41 (double-booking), M-42 (parent-booked child parent ke chart par).
- Guard: Toggle 8-test matrix har feature par; family-flow user-test; analytics ke liye headless event verify (expected count pehle likho); QA apna test khud pass nahi karega — auditor recheck karega.
- Checklist: Code Module (2.4) — QA iska checker hai, owner nahi.
- **Nayi entries (2026-12-03 security merge):** M-63 (N+1 query-count test), M-66 (pagination limit test), M-68 (concurrent-edit test), M-69 (OTP parallel replay + account-create race tests), M-72 (flag propagation-time test), M-74 (booking double-submit test), M-115 (load-test gate — breaking point + p95 record).
- **Nayi entries (2026-12-03 DA merge):** M-134 (PDF/print encoding test), M-135 (file/X-ray ownership test), M-136 (bot 20 jailbreak simulator tests).
- **Nayi entries (2026-12-05 Rulebook Addendum):** M-143 (Phone Visual Auditor — QA ke andar permanent hat; measured visual audit har frontend "done" se pehle, Playwright measurements jahan mumkin; founder ko screenshot bhejna pade = gate fail — checklist 2.1A).

**CARD 12 — Security Engineering (C-28, EXPERT-MANDATORY EM-1/EM-10)**
- Galtiyan: M-01, M-02, M-04 (plaintext PINs, password bundle me), M-05 (PHI shared github.io origin), M-06 (cross-tenant leak), M-07 (QR token = guessable id), M-09 (client flag ko security samajhna), M-43 (lab list me patient naam default).
- Guard: Launch gate: server Auth + hashed PINs + custom domain + RLS; QR = random token test; flags kabhi security boundary nahi; lab default = case-ID, naam nahi; BugHunter audit (defensive, own product only) har launch se pehle; secrets rotation cadence (Section 6, GAP-4).
- Checklist: Launch (2.7) — Security FAIL = launch nahi (Conflict Ladder #4).
- **Nayi entries (2026-12-03 security merge):** M-51…M-60 (poora auth pack — rate limit/lockout, OTP response leak, OTP expiry, enumeration, token storage, refresh rotation, reset, re-auth, OAuth state, **2FA launch blocker**), M-61 (CORS), M-62 (secrets leak), M-65 (schema validation), M-70 (CSRF), M-71 (HTTPS/TLS rules), M-99 (DB access policy), M-103 (AI = read-only prod), M-104 (DDL revoke), M-105 (shared DB password ban), M-106 (delete protection), M-107 (mass-delete alert).
- **Nayi entries (2026-12-03 DA merge):** M-131 (isolation regression CI gate), M-132 (patient JWT minting review), M-133 (webhook signature + replay), M-135 (file/X-ray ownership), M-141 (session storage faisla likhit).

**CARD 13 — Independent Audit (C-27, EXPERT-MANDATORY; C-12 Checker)**
- Galtiyan: M-20 (counts galat), M-23 (file-reported ko live bolna), M-34 (research bina bahar dekhe).
- Guard: Auditor builder se alag (NC-3), Guardian se bhi alag; apni ginati khud karo (grep/count), builder ki arithmetic par bharosa nahi; "final/done" shabd auditor PASS bina nahi.
- Checklist: sab checklists ka recheck — Auditor har gate ka doosra checker hai.
- **Nayi entries (2026-12-03 DA merge):** M-138 (risk-based evidence levels — chhota kaam halka check, paisa/data/launch full evidence), M-140 (har bade kaam par lagu-rulebook-sections ki ek-line ghoshna — checker verify karega).

**CARD 14 — Release Management (C-32, C-33)**
- Galtiyan: M-47 (migration + flag flip ek deploy), M-28 (zombie/stale flags), M-24 (server settings unwired — top launch risk).
- Guard: Expand-contract rule; har flag ka owner + remove-by date; release ring (shadow → canary 1 clinic → 10% → 25% → 100%, Wave 2); rollback plan bina release nahi.
- Checklist: Launch (2.7).
- **Nayi entries (2026-12-03 security merge):** M-72 (flag propagation-time + kill-switch drill), M-80 (post-deploy schema probe), M-82 (lockfile/CI build gate), M-92 (launch-window freeze — sterile deploy), M-110 (deploy markers), M-112 (status page launch gate), M-115 (load-test gate).

**CARD 15 — Technical Writing / Documentation (C-52; Team 2 #19 ke saath merged, ek baar gina)**
- Galtiyan: M-30 (static copy OFF feature ka zikr), M-22 (vendor number fact jaisa).
- Guard: Docs feature-flag se judein (OFF feature ka section auto-hide ya note); har number par label; Hindi/English parity check har release par.
- Checklist: Client-facing Text (2.5).

### Team 2 — Business & Operations (20 unique; #22 Onboarding+Implementation merged)

**CARD 16 — Leadership / Founder Office**
- Galtiyan: M-33 (galat status record), M-35 (pricing proven bolna), M-31 (prospect daava bina check).
- Guard: Founder ke faisle Section 12 list se hi honge — koi team founder ka faisla khud nahi legi; status badle to purani entry usi jagah sudhaaro (UNIVERSAL Category 4); override sirf written risk acceptance (Section 2.8 log format).
- Checklist: Pricing/Claims (2.6) har bade daave par.
- **Nayi entries (2026-12-03 DA merge):** M-137 (pilot ke pehle 30 din weekly founder physical audit — register vs system), M-138 (risk-based evidence levels), M-139 (founder-absent mode likhit — hal founder faisla), M-140 (lagu-rulebook-sections ghoshna har bade kaam par).

**CARD 17 — Sales (C-34, C-35)**
- Galtiyan: M-22 (vendor ROI fact bolna), M-31 (vendor-credit miss → galat prospect), M-35 (pricing proven), M-44 (price inconsistency).
- Guard: Har clinic par pehle vendor-gap check (footer credit + page source — Dr Alice lesson); Leak Audit pehle, pitch baad me; pricing floor ₹7,000 (NC-4: sales pricing approve nahi karega); kill rule likhit me.
- Checklist: Pricing/Claims (2.6) + Client-facing Text (2.5).
- **Nayi entries (2026-12-03 security merge):** M-93 (handover checklist — clinic ka sab clinic ke naam), M-95 (scope + support period likhit me), M-96 (AI-use disclosure — founder decision pending), M-97 (milestones + liability cap — lawyer/CA review bina nahi).
- **Nayi entries (2026-12-03 DA merge):** M-119 (trial farming — ek number = ek trial), M-130 (ek-page pilot written agreement: scope + kill rule + refund + data-export — sign karke hi pilot).

**CARD 18 — Marketing (C-54, C-55 OFF abhi)**
- Galtiyan: M-22, M-35, M-40 (review gating), M-44.
- Guard: Flat-fee only; banned words zero (painless/best/100%/guaranteed/discount/free — bot-knowledge list); review request sabko ek jaisa (gating = NEVER); claims approver ≠ growth (NC-2).
- Checklist: Client-facing Text (2.5) + Pricing/Claims (2.6).

**CARD 19 — Product Marketing (C-16)**
- Galtiyan: M-22, M-35, M-40.
- Guard: Positioning sirf checker-passed facts par; Pre-Claim Gate har public daave par; DCI 8.1–8.6 legal check (C-50) launch copy par.
- Checklist: Client-facing Text (2.5).

**CARD 20 — SEO / GEO / AEO + Content (C-54)**
- Galtiyan: M-22 (number fact jaisa), M-30 (OFF feature ki copy), M-44 (price do jagah alag).
- Guard: Content feature-state se jude; price ka ek source; answer-first content me bhi banned words nahi.
- Checklist: Client-facing Text (2.5).

**CARD 21 — Customer Success (C-40)**
- Galtiyan: M-39 (bina opt-in broadcast), M-40 (gating/suppress galti), M-45 (payment fail par data band).
- Guard: Opt-in + STOP har broadcast par; unhappy patient ko bhi ek jaisa review rule (suppress logic test); payment fail = login pause, data + export hamesha khula.
- Checklist: Client-facing Text (2.5) har clinic-facing message par.
- **Nayi entries (2026-12-03 DA merge):** M-127 (staff-adoption metric — hafte ki booking system se %; kam ho to Day-7 alert, Day-30 ka intezaar nahi).

**CARD 22 — Onboarding & Migration (C-36, C-37, C-38; Implementation merged) ⭐ sabse bada gap**
- Galtiyan: M-17 (aadha import = toota data), M-32 (clinic facts mix), M-42 (family member galat chart), M-45 (data bandh hona).
- Guard: 14-din activation playbook; import = validation + rollback + count sign-off (purane register ki ginati = naye system ki ginati, doctor sign); dedupe/FDI check; pehli booking test bina "live" nahi; clinic exit par export + deletion proof (Section 6, GAP-6).
- Checklist: Launch (2.7) har nayi clinic par + Code Module (2.4) migration tool par.
- **Nayi entries (2026-12-03 security merge):** M-86 (seed/master data counts verify — symptom guides, templates, defaults), M-93 (handover checklist per engagement).
- **Nayi entries (2026-12-03 DA merge):** M-128 (sign-off se pehle doctor 5 random patient records khud verify kare, tab sign).

**CARD 23 — Customer Support L0–L3 (C-39)**
- Galtiyan: M-14 (outbox drop — reminder gaya hi nahi), M-27 (refusal silent — wajah pata nahi), M-37 (bot galat jawab → human handoff fail), M-39 (broadcast complaint).
- Guard: 3 channels ek record; L0 Hindi docs → L1 (<1h) → L2 (<4h) → L3 (<8h) SLA (INTERNAL TARGET); har refusal ka audit reason support ko dikhe; bot se human handoff ek tap par.
- Checklist: Client-facing Text (2.5) canned replies par.
- **Nayi entries (2026-12-03 DA merge):** M-129 (support hours + SEV1 raasta onboarding par likhit — jo sach hai wahi vaada).

**CARD 24 — Solutions / Sales Engineering**
- Galtiyan: M-22 (demo me vendor number fact), M-35 (price proven bolna).
- Guard: Demo data hamesha DEMO labelled; security jawab sirf verified facts se (C-28 se lo); price quote founder/Pricing Owner se hi (NC-4).
- Checklist: Pricing/Claims (2.6).

**CARD 25 — Partnerships-as-Channels & Integrations**
- Galtiyan: M-31 (existing vendor ko dushman banana), M-35 (commission/daava).
- Guard: Solo-owned rule — co-owner kabhi nahi, sirf intro channels; vendor wali clinic ko gap offer, duplicate kaam nahi; commission per-patient = NEVER.
- Checklist: Pricing/Claims (2.6).

**CARD 26 — RevOps (C-43, 100 clinics se ON)**
- Galtiyan: M-20 (counts galat), M-21 (conversion bina rate).
- Guard: Funnel numbers par source + date; USD/INR alag; ek metric ka ek owner (RACI A).
- Checklist: Research Report (2.3) numbers wali report par.

**CARD 27 — Data Analytics / BI (C-44)**
- Galtiyan: M-19 (section-time 3 defects), M-20, M-21, M-22.
- Guard: Analytics logic par headless verify (expected events pehle likho); har chart par honesty label (demo/estimate/verified); axis zero se (chart honesty rule, design §9).
- Checklist: Research Report (2.3).
- **Nayi entries (2026-12-03 DA merge):** M-124 (Leak Meter input integrity — status-change audit report + value-change note).

**CARD 28 — Finance & Accounting (C-49, CA external — EM-4)**
- Galtiyan: M-21 (bina rate conversion), M-35 (pricing proven).
- Guard: GST/export treatment CA written salah bina UNVERIFIED (A15/A16); har number shabd+digits+math teeno match (UNIVERSAL Category 3); paisa wala step founder haan bina nahi.
- Checklist: Pricing/Claims (2.6).

**CARD 29 — Billing Operations**
- Galtiyan: M-45 (payment fail par data delete/export band), M-26 (OFF me EMI paid/membership cancel freeze).
- Guard: Dunning = login pause sirf, data kabhi delete nahi, export hamesha khula; OFF-state settle-whitelist (paid/cancel OFF me bhi ho) — decision pending, tab tak manual raasta likha rahe.
- Checklist: Pricing/Claims (2.6) + Launch (2.7) billing ON par.
- **Nayi entries (2026-12-03 security merge):** M-74 (booking double-submit idempotency — paisa/booking do baar na bane).
- **Nayi entries (2026-12-03 DA merge):** M-119 (trial farming — trial par message cap), M-121 (EMI default policy — stage-wise treatment), M-122 (void daily owner report + spike alert + cash-match), M-123 (Done-bina-bill mismatch report roz), M-124 (Leak Meter input integrity).

**CARD 30 — Legal & Compliance / GRC (C-50, EXPERT-MANDATORY EM-3/EM-6)**
- Galtiyan: M-37 (bot medical salah), M-38 (Meta ban), M-40 (gating), M-43 (lab ko zyada data), M-45 (data bandh).
- Guard: Legal skill advice nahi hai — LAWYER-REVIEW list har launch par (DCI clauses exact text A8, DPDP Rule 7 A9, membership A5); breach runbook ready rakho (Section 6, GAP-2 — DPDP 72h clock); NEVER list ka koi override nahi.
- Checklist: Launch (2.7) + Client-facing Text (2.5).
- **Nayi entries (2026-12-03 security merge):** M-96 (AI-use disclosure policy — founder decision pending), M-97 (contract template: milestones + liability cap, lawyer/CA review), M-101 (PITR/backup retention faisla — price UNVERIFIED, verify karke), M-117 (domain + DNS checklist — clinic ke naam).
- **Nayi entries (2026-12-03 DA merge):** M-125 (DPDP consent notice + retention policy lawyer sign-off = launch hard gate), M-126 (Meta ban risk — bot scope-guard + quality-rating monitor).

**CARD 31 — HR / People (C-51, 100 clinics se ON)**
- Galtiyan: Registry me seedha M-ID nahi — khatra: bina skill-verified hire (M-34 ka roop: list memory se). Existing skill koi nahi (gap likha hai, Skill System Team 2 §4).
- Guard: Har hire par level test (Intermediate/Advanced proof — pilot task); Expert-Mandatory roles par intermediate hire = REJECT; staff-exit access checklist (Section 6, GAP-7).
- Checklist: Skill File (2.2) hiring rubric par.

**CARD 32 — Internal IT / Admin (C-53)**
- Galtiyan: M-04 (secrets plaintext/bundle me), M-10 (audit log cap silent).
- Guard: Secrets kabhi code/file/memory me nahi — Secure Vault/connector flow hi; access register (kis ke paas kya hai) monthly review; founder key-person risk plan (Section 6, GAP-8).
- Checklist: Launch (2.7) access changes par.
- **Nayi entries (2026-12-03 security merge):** M-62 (secrets leak + rotation playbook), M-103 (AI agents = read-only prod), M-105 (shared DB password ban — per-person access), M-106 (delete protection ON).
- **Nayi entries (2026-12-03 DA merge):** M-142 (AI prod-write exception raasta: founder likhit haan + staging-first + log).

**CARD 33 — Community**
- Galtiyan: M-37 ka roop (community me medical advice), M-40 (review/referral lalach).
- Guard: Community me medical advice kabhi nahi (Trust & Safety owner: Security C-28 + Support L2 — Master §7 audit fix M-6); referral rewards = NEVER.
- Checklist: Client-facing Text (2.5).

**CARD 34 — Vendor Management**
- Galtiyan: M-49 (free plan limits), M-50 (platform shart), M-38 (Meta policy badlav miss).
- Guard: Vendor register (plan, limit, rate, renewal date) — har vendor ki limit launch se pehle check; Meta/Supabase/Razorpay policy change par monthly nazar; Exotel-type rate likhit me (A12).
- Checklist: Launch (2.7) vendor switch/plan change par.
- **Nayi entries (2026-12-03 security merge):** M-101 (PITR/backup retention — Supabase pricing se verify), M-109 (SSL/domain expiry watcher), M-111 (Supabase/Meta/Razorpay status pages watching), M-113 (read replica cost — verify karke faisla).

**CARD 35 — Pricing & Packaging (C-47, EXPERT-MANDATORY EM-9)**
- Galtiyan: M-21 (bina rate conversion), M-35 (proven bolna), M-44 (do jagah alag price).
- Guard: Price faisla founder ka (NC-4 — sales approve nahi karega); har price par "decided, NOT proven" label jab tak pilot proof na ho; ek price source (website/GBP/bill sab wahi se).
- Checklist: Pricing/Claims (2.6).

**Card delivery rule:** Nayi team/agent spawn hote hi uske department ka card + relevant checklist uske brief me jayegi. Guardian weekly check karega ki koi active team bina card ke to nahi (INTERNAL TARGET cadence).

---

## 2. GUARDIAN CHECKLISTS — har deliverable type par (QA Gate C-02)

**Gate ka niyam:** Har checklist ≤ 9 "killer items" (Gawande/WHO method — INDUSTRY STANDARD method; % numbers surgery ke hain, software par daava nahi). Har tick ke saath **saboot** lagega (screenshot / log / count / source link) — sirf tick = theatre. Verdict teen hi honge: **PASS / PASS-WITH-FIXES / VETO** (wajah likhi hui). Veto override sirf founder written risk acceptance se (Section 2.8).

### 2.1 Design Visual checklist
1. Screen par koi fake number/claim to nahi? (Demo data = DEMO chip lazmi) — M-22
2. Banned words zero? (painless/best/100%/guaranteed/discount/free) — grep saboot
3. Honest failure screen hai? (save fail ho to patient ko kya dikhega) — M-11
4. OFF state me screen saaf hai? (tab gayab, dead link nahi, FAQ me OFF feature ka zikr nahi) — M-30
5. Rang + shabd + icon teeno? (rang akela kabhi nahi; WCAG AA contrast) — INDUSTRY STANDARD (WCAG 2.1 AA)
6. Hindi/English parity? (dono bhasha me same matlab, same lambai check)
7. Phone 360px + Safari bottom bar safe? (buttons ≥48px — INTERNAL TARGET)
8. Personalized design hai to clinic ka logo/website/footer-credit dekha gaya? — M-32 (Personalized-Build Gate)
9. Chart hai to axis zero se, jod verify, DEMO label? (chart honesty rule)
**VETO conditions:** fake claim/number · banned word · jhoothi success screen · personalized bina clinic check ke.

#### 2.1A Measured Visual Gate — Phone Visual Auditor (added 2026-12-05, founder order — Rulebook Addendum 2026-12-05)
**Owner:** Phone Visual Auditor (QA department role, Master File §7 + charter C-26 hat; builder se alag). **Trigger:** koi bhi frontend "done" bolne se PEHLE — har page, har release. **Authority:** BLOCK delivery — measured report bina frontend delivery nahi.
**Method:** Browser me asli phone sizes (360 / 393 iPhone 15 / 430 + Safari fold = viewport minus browser chrome) par har page khud kholkar, screenshots own-eyes dekhkar, measured report. Jahan mumkin ho checks **automated Playwright measurements** me honge (tooling `~/workspace/tools/pw/`) taaki build khud roke; mutation-check se prove karo ki test sach me pakadta hai.
**Measured checks (sab pass lazmi):**
(a) Koi interactive element sticky/fixed bar ke neeche chhupa nahi — max-scroll par bhi.
(b) Key cheezein (CTA, photo face, price) asli Safari fold (viewport minus browser chrome) ke upar.
(c) Spacing ek hi system se — 8pt grid (4/8/16/24/32/48), 16px phone side margins, tap targets ≥44px. Manmana gap = defect.
(d) Text wrap/alignment saaf (2-line tedha wrap nahi).
(e) Duplicate element nahi (ek hi cheez do jagah nahi).
(f) 360/393/430 par zero horizontal overflow.
**VETO conditions:** upar ka koi bhi measured check fail · bina measured report ke "done" daava · **founder ko screenshot bhejna pade = gate fail = STOP + REJECT** (M-143).

### 2.2 Skill File checklist
1. Status saaf hai? (DESIGNED/NOT PROVEN + review date) — proven tabhi jab pilot evidence + checker PASS
2. Possible Errors section SOP se PEHLE hai? (Universal Pre-Work Rule)
3. Har benchmark labelled? (INDUSTRY STANDARD source-named / INDUSTRY BENCHMARK / PLATFORM REQUIREMENT / INTERNAL TARGET)
4. Resources VERIFIED (source+date) ya UNVERIFIED (verify step) — koi label bina fresh check upgrade nahi
5. Generic skill to nahi? ("good communication" type filler = REJECT)
6. Repo code run karne ka nirdesh to nahi? (text only — BugHunter rule)
7. Registry ke relevant M-ID skill me bandhe hain?
8. Independent verification checklist skill ke end me hai?
**VETO conditions:** invented resource/benchmark · proven daava bina evidence · repo-code execution instruction.

### 2.3 Research Report checklist
1. Coverage checklist (14 points) report se pehle bana aur tick ke saath hai? (N/A par wajah)
2. Har daave par live source + date? (snippet = verified nahi — asal page khula ho)
3. Numbers ki ginati dobara gin sakte hain? (method likha hai — M-20 lesson)
4. USD/INR conversion rate+date ke saath hai, warna UNVERIFIED? — M-21
5. Vendor numbers "vendor-reported" labelled? — M-22
6. Ulta case (why-not/missing/extra) section hai?
7. Possible mistakes list pehle likhi thi?
8. UNVERIFIED register verify steps ke saath hai?
**VETO conditions:** ek bhi lagu coverage box miss · number bina method · vendor claim fact jaisa.

### 2.4 Code Module checklist
1. Fail-closed hai? (unknown id/role → OFF + warn, kabhi ON nahi) — M-01
2. Role guard data-layer par hai (sirf UI hide nahi)? — M-02/M-03
3. Cross-tenant isolation test pass? (2-clinic test — hard gate) — M-06
4. Jhoothi success kahin nahi? (missing-id → saved:false; success screen save ke baad) — M-11/M-12
5. Fail silent to nahi? (sync/webhook/refusal — retry + error surface + audit log) — M-13/M-27
6. Toggle 8-test matrix pass? (ON/OFF/mid-flip/store-down/data-ON-then-OFF/dependency/kill/isolation)
7. Escape/XSS audit (print/HTML builders)? — M-08
8. Id random + unique (guessable nahi)? — M-07/M-18
9. Secrets code/bundle me to nahi? (PIN/password plaintext = launch blocker) — M-04
**VETO conditions:** fail-open · UI-only gating · isolation test fail · silent failure · secret in code.

### 2.5 Client-Facing Text checklist (bot copy, website, WhatsApp template, pitch, docs)
1. Banned words zero? (grep saboot)
2. Diagnosis/dawa/price/result-promise to nahi? (bot ke liye — M-37; templates doctor-approved, NC-5)
3. Har daava verified ya labelled? (number/rating live dekha ya UNVERIFIED — Pre-Claim Gate)
4. Existing vendor/credit check hua? (prospect daave par — M-31)
5. Hindi/English parity (matlab same)?
6. Opt-in/STOP language broadcast copy me hai? — M-39
7. Review maangna sabko ek jaisa hai (gating nahi)? — M-40
8. Founder ka personal naam/number business surface par to nahi? (NC-10 + no-name rule)
**VETO conditions:** medical/price daava bot me · gating · unverified number fact jaisa · personal naam/number.

### 2.6 Pricing / Claims checklist
1. Price "decided, NOT proven" labelled hai jab tak pilot proof na ho? — M-35
2. Floor rule safe hai? (₹7,000 floor; sales approve nahi karega — NC-4)
3. Pass-through alag line me hai? (Meta/ad/telephony fees tier me chhupi nahi)
4. GST/CA treatment UNVERIFIED hai ya CA-signed? (A15/A16 — bina CA ke fact nahi)
5. Per-patient/per-lead fee kahin nahi? (NEVER #3)
6. Discount inducement kahin nahi? (NEVER #4)
7. Price ek hi source se aa raha hai (website/GBP/bill same)? — M-44
8. EMI terms saaf hain ("0%" trap nahi — NEVER #11)?
**VETO conditions:** per-lead fee · discount inducement · floor todna · proven daava bina pilot.

### 2.7 Launch checklist (clinic live / feature ON / release)
1. Security launch gates pass? (server Auth + hashed PINs + custom domain + RLS — M-04/M-05)
2. 2-clinic isolation test is release par dobara pass? — M-06
3. Supabase Pro + Vercel Pro (commercial) active? — M-49/M-50
4. Backup restore drill is mahine ka log hai? — M-48
5. Meta templates approved + opt-in flow test? (EM-6) — M-38/M-39
6. Kill switch test hua? (seconds me band ho — bina deploy)
7. Rollback plan likha hai? (expand-contract — M-47)
8. LAWYER-REVIEW list clear hai? (DCI/DPDP/membership/teleconsult — jo lagu ho)
9. Incident runbook + clinic communication template ready? (Section 6, GAP-1)
**VETO conditions:** koi bhi 1–4 fail · isolation fail (Conflict Ladder #4 — launch nahi) · lawyer-review item open.

### 2.8 Override — Founder Written Risk Acceptance (ekmatra raasta) + Log Format

Veto/BLOCK/FAIL ko override karne ka sirf ek raasta hai (Master §10 §7.2). Kagaz bina override nahi. **NEVER list par override kabhi nahi** — kanoon founder ke kagaz se nahi badalta.

**Log format (copy-paste ready — har override is format me decision log + Registry reference ke saath jayega):**
```
OVERRIDE LOG — [date, IST]
Kaam: [kya aage badhaya ja raha hai]
Gate: [QA Gate VETO / Guardian BLOCK / Security FAIL — kisne, kab, wajah]
Risk (founder ke shabdon me): [kya ho sakta hai]
Wajah: [kyun risk liya ja raha hai]
Mitigation: [risk kam karne ke liye kya kiya gaya]
Review date: [kab dobara dekha jayega]
Founder sign (likhit): [haan — main ye risk apne upar leta hoon]
Guardian note: [override ka matlab gate galat tha nahi hai]
```
**Pattern rule:** Hafte me 2+ overrides → Guardian founder ko pattern report dega (system ki galti hai, banda ki nahi — INTERNAL TARGET). Override count monthly review hoga (Master §9 Part 2.4).

---

## 3. DEVIL'S ADVOCATE RUNBOOK — 7 roop, har bade faisle par (C-03)

**Method:** Pre-mortem (Klein, HBR Sep 2007 — INDUSTRY STANDARD method; "30%" figure Klein-reported, UNVERIFIED) + red-team practice. Enemy Agent ka kaam hamla karna hai; BLOCK ka faisla Guardian/QA Gate lega (Conflict Ladder). Har hamle ka jawab lazmi hai — fix / accept-with-reason / founder risk acceptance. Bina jawab plan aage nahi.

**Kab chalega (trigger):** Product Lock · pricing/packaging faisla · har phase gate · nayi badi feature (bot, payments, voice, membership) · launch · naya public daava. **Cadence:** event-based + monthly enemy review of live system (INTERNAL TARGET).

### Roop 1 — Fraudster (dhokha dene wala)
- Hamla script: "Main nakli clinic bankar signup karunga, trial abuse karunga, dusri clinic ka data nikaalunga, refund fraud karunga, referral/coupon game karunga. Batao kahan rukunga?"
- Check: trial limits, identity/KYC gates, rate limits, refund policy, per-clinic isolation (M-06).
- Output: fraud scenarios list (severity ke saath) → registry entries.

### Roop 2 — Cheater (system ko cheat karne wala staff/patient)
- Hamla script: "Main receptionist hoon — bill bina kaam karunga, toggle flip karke band feature kholunga, review sirf khush ko bhejunga, queue se apna number aage karunga."
- Check: M-02/M-03 (data-layer guards), M-40 (gating), audit log completeness (M-10), bina-bill kaam pakadne wala report (Out-of-Box #4).
- Output: cheat paths + guard demands.

### Roop 3 — Regulator (DCI / DPDP / Meta / Google)
- Hamla script: "Main inspector hoon — tumhara bot diagnosis bol raha hai? Per-patient fee le rahe ho? Before-after dikha rahe ho? Bina opt-in broadcast? Patient data kahan hai, breach par 72 ghante me kya karoge?"
- Check: NEVER 12 scan, EM-3/EM-6 gates, breach runbook (GAP-2), Meta §4.7 scoped-bot audit.
- Output: violation list with clause/policy reference (lawyer-review list me jayegi — Enemy legal advice nahi dega, EM-3).

### Roop 4 — Reviewer (public review likhne wala patient)
- Hamla script: "Main 1-star review likhunga: 'booking confirm bola, clinic ko pata hi nahi', 'reminder spam aata hai', 'price website par kuch, clinic par kuch'. Tumhara jawab kya hai — aur ye review sach kyun nahi hoga?"
- Check: M-11 (jhoothi success), M-39 (spam), M-44 (price inconsistency), honest failure screens.
- Output: review-risk list → design/copy fixes.

### Roop 5 — Competitor (MolarPlus / US suites / local agency)
- Hamla script: "Main MolarPlus hoon ₹399 me — tum ₹7,999 kyun? Main tumhari sabse kamzor feature par hamla karunga, tumhare pilot clinic ko sasta offer dunga. Tumhara jawab kya hai jo copy nahi ho sakta?"
- Check: differentiation (WhatsApp-first + Hindi + done-for-you layer), Leak Meter proof, migration lock-in (data export guarantee ke saath — bharosa hi moat hai).
- Output: competitor attack points → positioning fixes (C-16).

### Roop 6 — Angry Paying User (paisa dene wala doctor)
- Hamla script: "Maine ₹7,999 diye — pehle hafte me kya mila? Mera data purane register se kaise aayega? Staff ko kaun sikhayega? System band ho gaya to mera din kaise chalega? Band karna ho to data milega?"
- Check: 14-din activation (Onboarding skill), first-week win (GBP + missed-call), offline/manual fallback (GAP-9), export guarantee (M-45).
- Output: churn-risk list → onboarding/support fixes.

### Roop 7 — Hacker (sirf apne product par, defensive — BugHunter rule)
- Hamla script: "Main tumhare login, QR check-in, print builder, file upload, bot API par hamla karunga — IDOR, XSS, guessable token, role bypass. Kahan ghusunga?"
- Check: M-01/M-02/M-07/M-08, BugHunter hunt-* skills (defensive text only, scripts kabhi run nahi — AGENTS.md rule), isolation test.
- Output: attack surface list → Security (C-28) fix demands. **Scope rule:** dusro ke system par kabhi nahi.

### Output format (har run par — copy-paste ready)
```
ENEMY REPORT — [plan/feature ka naam] — [date, IST]
Roop: [1-7 me se kaun]
Hamla: [kya kiya jayega, step-by-step]
Nuksan: [kya bigdega, kis par asar]
Severity: [BLOCKER / MAJOR / MINOR]
Saboot/Scenario: [kaise hoga — concrete]
Builder ka jawab: [fix / accept-with-reason / founder risk acceptance — khali = plan aage nahi]
Registry entry: [nayi M-ID ya existing M-ID reference]
Guardian verdict: [jawab asal hai ya nahi]
```
**Niyam:** Naya negative mile → **usi din** Mistake Registry me entry (Section 5 format). Enemy ke hamle par naraazgi nahi — hamla kaam ka hissa hai.

---

## 4. WAVE 1 SOPs — copy-paste ready (Day 1 se chalenge)

### 4.1 Kill Criteria + Tripwires (Schelling precommitment — INDUSTRY STANDARD practice)
**Niyam:** Kaam shuru hone se pehle, thande dimaag se likho: "Agar X na hua to hum rukenge." Tripwire fire = debate nahi, faisla apne aap. Checker project advocate nahi hoga (NC-8) — Guardian check karega.

**Pehle se maujood kill rules (Master File se):**
| # | Kaam | Kill criteria (lakir) | Tripwire (kab fire) | Consequence | Owner/Checker |
|---|---|---|---|---|---|
| K-1 | Pilot (pehli 1–2 clinics) | 30 din me recall/reminder se booked appointments na aaye | Day 30 review | Stop — model dobara socho (Pricing file 2026-11-29) | Founder / Guardian |
| K-2 | Hindi voice receptionist | 20 asli Hinglish calls par accuracy test fail | Test day | Feature kill — claim kabhi nahi (M-36) | AI Lead / QA |
| K-3 | Membership plan | Lawyer DCI check fail (A5) | Launch se pehle | Plan launch nahi | Legal / Founder |
| K-4 | Self-serve WhatsApp (Embedded Signup) | Meta Advanced Access na mile (A2) | App Review result | Phase 1 Muse-assisted hi chalega — self-serve vaada nahi | Vendor Mgmt / Guardian |

**Naya kill criteria likhne ka format:**
```
KILL CRITERIA — [kaam/feature] — [date]
Lakir: [measurable condition — leading signal, vanity metric nahi]
Gate date: [kab check hoga]
Consequence: [stop / pivot / scale-down — pehle se tay]
Checker: [Guardian — advocate kabhi nahi]
```

### 4.2 Light FMEA Template (IEC 60812:2018 — INDUSTRY STANDARD; humara roop qualitative hai)
Har Phase-1 feature par ek row. Numbers guess karke fake RPN nahi banayenge — Severity/Detection H/M/L me.
```
FMEA ROW — [feature ID + naam]
Failure mode: [ye kaise fail ho sakta hai]
Cause: [kyun]
Local effect: [turant asar]
End effect: [patient/clinic par antim asar]
Severity (H/M/L): [ ]  Detection (H/M/L): [ ]  (Detection L = pakda mushkil = zyada khatra)
Guard/Test: [kaun si jaanch pakdegi]
Registry: [M-ID — naya ho to entry banao]
```
**Example (bhara hua):** Feature C1 Reminders — Failure: reminder gaya hi nahi; Cause: outbox cap silent drop (M-14); End effect: no-show, chair khali; Severity H, Detection L; Guard: cap alert test + delivery-rate SLO (Wave 2 error budget).

### 4.3 Near-Miss Reporting (NASA ASRS 1976 — INDUSTRY STANDARD; humara roop INTERNAL TARGET cadence)
**Niyam:** Galti hote-hote bachi = entry lazmi, bina sazaa/dant ke. Har gate verdict me sawaal mandatory: "Is kaam me near-miss tha kya?"
**Form (copy-paste ready):**
```
NEAR-MISS — [date, IST] — [department/agent]
Kya hote-hote bacha: [ek line]
Kaise pakda gaya: [kisne/kis check ne]
Agar ho jata to: [nuksan]
Pattern hai kya: [pehle bhi hua? M-ID reference]
Guardian review: [registry entry bani? fix kya?]
```
**Cadence:** Entry turant (event-based) · Guardian review weekly (INTERNAL TARGET) · Pattern dikhe (3+ same type) → registry entry + fix lazmi.

### 4.4 Andon Cord (Toyota/Ohno — INDUSTRY STANDARD)
**Niyam:** Koi bhi agent/team/founder khatra dekhe to **"ANDON"** bol sakta hai — bina permission ke. Pehla pull = madad ki pukar (kaam turant nahi rukta, Guardian turant dekhta hai); fix na ho to kaam rukega. Andon bolne par sazaa kabhi nahi — tareef hogi. Live clinic operations me andon = turant escalation (patient saamne hai, "line" rokna hamesha possible nahi).
**Log format:**
```
ANDON — [date/time, IST] — [kisne bola]
Khatra: [kya dikha]
Kaam ruka/madad aayi: [kya hua]
Resolution: [fix / founder decision — kitni der me]
Registry: [M-ID / near-miss entry]
```
**Two-challenge rule:** Andon ignore ho to doosri baar bolna lazmi; do baar ignore → seedha Guardian/QA Gate (Conflict Ladder emergency rule).

### 4.5 Killer Checklists per Stage (Gawande/WHO method — INDUSTRY STANDARD method)
Har stage ki checklist ≤ 9 items, har item "bhool gaye to hadsa" wala, tick + saboot.
| Stage | Checklist (killer items) |
|---|---|
| Research shuru | Coverage checklist bana? · Possible mistakes list pehle? · Ulta case plan hai? |
| Design pass | Honest failure screen? · Banned words grep? · OFF-state screenshot? |
| Code merge | Fail-closed test? · Isolation test? · Silent-fail scan? · Secrets scan? |
| Feature ON | Toggle 8-test matrix? · Kill switch test? · Dependency hint? |
| Clinic onboarding | Data count sign-off? · Pehli booking test? · Staff training done? |
| Launch | Section 2.7 ke 9 items (sab) |
| Public daava | Pre-Claim Gate 5 points (page khola? vendor credit? number live? ulta case? UNVERIFIED saaf?) |

### 4.6 PR/FAQ Template (Amazon Working Backwards — INDUSTRY STANDARD)
Har badi feature/phase se pehle. PR < 1 page, FAQ ≤ 5 pages (humara roop: 1 draft + 1 enemy review — solo scale).
```
PRESS RELEASE (dentist ke shabdon me, launch wale din ki khabar jaisi)
Headline: [ek line — problem + hal]
Problem: [dentist ka dard, usi ki bhasha me]
Hal: [kya milega, kitne me — price par honesty label]
Quote (clinic owner ki awaaz, demo): [sirf demo — asal quote kabhi invent nahi]

EXTERNAL FAQ (customer puchega)
- Mera data kahan jayega? [jawab]
- Band karna ho to data milega? [jawab — export hamesha khula]
- Meri purani website ka kya hoga? [Raasta A jawab]
- Kitne din me chalega? [jawab — jo proven hai wahi]

INTERNAL FAQ (hum puchege)
- Meta/DPDP/DCI gate kya hai? · Per-clinic cost kya hai? · Kill criteria kya hai? · Sabse bada risk?
Har daave par honesty label (VERIFIED/UNVERIFIED) — PR/FAQ Guardian gate se guzrega.
```

**Waves 2–3 (designed hain, abhi ON nahi — Activation Calendar Master §10 §8.1):**
- **Wave 2 (Pilot):** STPA halka (3 khatarnak control actions: message bhejna, paisa kaatna, data dikhana) · HAZOP bade flows · Chaos tabletop drills · Shadow + Canary (1 clinic ring) · Error Budgets (pehla asal data) · Monte Carlo pricing · Swiss Cheese pehla audit.
- **Wave 3 (Scale):** Chaos staging drills · Paid failure bounty (revenue ke baad, Legal + Founder gate) · Full STPA update · Quarterly Swiss Cheese audits.
- Har wave system ka charter lagega (Master §10 template) — bina charter ke koi system ON nahi hoga.

---

## 5. MISTAKE REGISTRY — LIVE RULES (C-04 Registry Keeper)

**Owner:** Mistake Registry Keeper (C-04). **Checker:** Guardian (C-01) weekly review. **Kitaab:** Master File §9 Part 1.2 (M-01…M-143) — ye operating pack usi kitaab ko chalane ke niyam hai; nayi entries Master File me hi judengi (ek hi Master File rule).

### 5.1 Same-day entry format (copy-paste ready)
```
REGISTRY ENTRY — M-[next number] — [date, IST]
Galti: [kya hua / ho sakta hai]
Kyun: [jad wajah]
Kaise dikhti hai: [pehchan]
Kaun si jaanch ab pakdegi: [test/check — naam ke saath]
Stage: [Research / Design / Build / Launch / Operate / Sales]
Status: OPEN (→ FIXED → VERIFIED; entry kabhi delete nahi)
Departments affected: [Alert Cards update hue? haan/nahi]
```
**Rules:**
1. Nayi galti mile → **usi din** entry. Kal par talna = rule todna.
2. Entry ke saath us department ka **Alert Card update** hoga (Section 1) — nayi team ko purani chetaavni milegi.
3. Status flow: OPEN → FIXED (fix laga) → VERIFIED (independent checker ne dobara test karke pass kiya). FIXED bolna builder ka kaam, VERIFIED bolna checker ka (NC-3).
4. Entry kabhi delete nahi — galat entry ho to correction note judega, history rahegi.

### 5.2 Repeat = STOP + REJECT (permanent)
Registry me likhi galti dobara hui to: (1) kaam wahi **STOP**, (2) deliverable **REJECT**, (3) Guardian root-cause likhega (guard kyun fail hua), (4) guard sudhrega, (5) tabhi kaam dobara shuru. Repeat par "sorry, dhyan nahi diya" jawab nahi chalega — system ki galti mani jayegi.

### 5.3 Weekly Registry Review (INTERNAL TARGET cadence)
- **Kab:** Har hafte ek baar (Guardian + Registry Keeper; founder ko 5-line summary).
- **Kya dekha jayega:** nayi entries · OPEN entries ki umar (7 din se purani OPEN = escalation) · near-miss patterns (3+ same type) · overrides count (Section 2.8) · andon log · alert cards update hue ya nahi.
- **Output:** Weekly 5-line report founder ko (simple Hindi): "Is hafte X nayi galtiyan, Y fix, Z repeat (hona nahi chahiye), sabse bada khula risk: ___."

### 5.4 Pre-Work Rule (har kaam se pehle)
1. Kaam se judi registry entries padho (apna Alert Card).
2. Us kaam ki possible mistakes list pehle likho (jo registry me nahi, wo nayi entry banegi).
3. Phir kaam karo — har guard step-by-step lagu.
(UNIVERSAL_MISTAKE_RULES Universal Pre-Work Rule + Master §9 Part 1.3 — ek hi niyam, do jagah likha hai taaki miss na ho.)

---

## 6. MISSING-THINGS HUNT — Master File me jo nahi tha, ab joda gaya

Founder order: "kuch bhi miss ho raha ho to tum wo bhi add karo." Neeche ke gaps protective domain me mile — har ek ke saath wajah + operating rule. Ye Master File ki galti nahi hai (wo design file hai) — ye chalane ke liye zaroori hissa hai jo wahan template/roop me nahi tha.

**GAP-1 — Clinic-facing incident communication (system down ho to clinic ko kya bolein?)**
- Wajah: IC charter (C-31) hai, par clinic ko bhejne wala message template nahi hai. Down-time me clinic andhere me rahegi to bharosa jayega.
- Rule: Har SEV1/SEV2 par 30 min ke andar (INTERNAL TARGET) clinic ko WhatsApp + status note: "Kya hua, kab tak theek hoga, abhi kya karein (manual raasta)." Template Support skill (dentalos-support-l0-l3) me judega; jhoothi "sab theek hai" kabhi nahi.

**GAP-2 — Data breach response runbook (DPDP 72-ghante clock)**
- Wajah: M-06 leak ka guard hai, par leak ho jaye to pehle 72 ghante ke steps kahin likhe nahi. DPDP Rule 7 (UNVERIFIED A9 — lawyer se asal text confirm karna hai) ke hisab se Board ko bina delay + 72h detailed notice ka clock hai.
- Rule: Breach runbook: (1) contain (access band, kill switch), (2) Guardian + founder ko turant khabar, (3) lawyer ko same-day, (4) affected clinics ko sach batao (kya data, kab), (5) registry entry + Swiss Cheese audit. Runbook launch se pehle lawyer-reviewed hoga (EM-3).

**GAP-3 — Restore drill evidence log (M-48 ka saboot format)**
- Wajah: "Monthly restore drill" likha hai, par drill pass ka saboot kaisa dikhega ye nahi tha — bina saboot drill theatre hai.
- Rule: Har drill ka log: date, backup date, restore time, record counts match (patients/bills/bookings), kisne kiya, kisne verify kiya (checker alag — NC-3). Log bina drill = drill nahi hua.

**GAP-4 — Secrets/credential rotation schedule (M-04 ka aage ka roop)**
- Wajah: Launch gate par hashed PINs hain, par keys kab badlegi (rotation) aur staff jaane par access kaise band hoga — ye nahi tha.
- Rule: Integration keys (Meta/Razorpay/SMS) har 6 mahine review (INTERNAL TARGET); staff exit par same-day access band + PIN reset + audit log entry (HR checklist, Card 31); secrets kabhi chat/file/memory me nahi (Secure Vault/connector flow hi).

**GAP-5 — AI prompt-change control (bot ka dimaag badalna = code change)**
- Wajah: M-37 guard hai, par bot ka prompt/template koi bhi kabhi bhi badal de to guard bekaar hai.
- Rule: Bot prompt/template me har badlav = code change jaisa: version number, simulator tests dobara, doctor-approved template check (NC-5), Guardian gate. Bina test prompt live nahi jayega.

**GAP-6 — Clinic exit/offboarding checklist (voluntary band karna)**
- Wajah: M-45 payment-fail cover karta hai; clinic khud chhode to data export + deletion proof ka raasta likha nahi tha.
- Rule: Exit par: (1) full data export (clinic ko), (2) export receipt sign, (3) deletion/deactivation proof, (4) WhatsApp number clinic ka hi rahega (humara kabhi nahi), (5) registry/audit log me exit entry. Data bandh rakhna kabhi nahi — yehi bharosa moat hai.

**GAP-7 — Staff-exit access checklist (clinic ke staff ke liye bhi)**
- Wajah: Receptionist/doctor clinic chhode to uska login/PIN band karna kisi checklist me nahi tha (M-02/M-04 se juda).
- Rule: Clinic Admin ke liye ek-tap "staff deactivate" + product me exit checklist (login band, PIN reset, audit log). Onboarding skill me judega.

**GAP-8 — Founder key-person risk (sab accounts ek insaan ke paas)**
- Wajah: Solo founder + Muse model me saare approvals/accounts founder ke paas hain — founder unavailable ho to company ruk jayegi. Ye protective domain ka sabse bada latent risk hai (Swiss Cheese latent condition).
- Rule: (1) Saare business accounts ki list (kahan, kis naam, recovery raasta) — secrets list me nahi, sirf raasta; (2) Guardian ko "founder unavailable" mode: sirf suraksha/rok wale faisle chalenge, naye daave/launch nahi; (3) Ye gap founder ko saaf bataya gaya hai — iska poora hal (dusra trusted insaan) founder ka faisla hai, team decide nahi karegi.

**GAP-9 — Vendor outage manual fallback (Meta/Supabase/Razorpay down)**
- Wajah: M-49/M-50 plan gates hain, par vendor down ho to clinic ka din kaise chalega — manual raasta likha nahi tha.
- Rule: Har critical vendor ka "down ho to" ek-page raasta: WhatsApp down → clinic apne phone se manual reminder list (system se export); Supabase down → offline mode + paper register backup; Razorpay down → UPI QR direct. Fallback har launch checklist (2.7) me test hoga (tabletop, Wave 2 chaos se judega).

**GAP-10 — Accessibility regression in QA (WCAG)**
- Wajah: Design benchmarks me WCAG AA hai, par QA checklist me accessibility test item nahi tha — buzurg patient (User Persona U2) ke liye ye asal zaroorat hai.
- Rule: QA checklist (2.4) me ek item joda gaya hai is pack se: contrast + bada font + screen-reader labels ka spot-check har release par (INDUSTRY STANDARD WCAG 2.1 AA).

**Note:** Upar ke 10 gaps is pack ke saath **operating rules** ban gaye hain. Inme se jo Master File me jodne layak hain (GAP-2, GAP-6, GAP-8), wo Master File ke agle update me Registry Keeper jodega — is pack me unka chalne wala roop hai taaki aaj se lagu hon.

---

## 7. COMPLETENESS CHECKLIST (is pack ka — sach ke saath)

| Founder ki maang | Kahan hai | Status |
|---|---|---|
| Har team ko pehle se mistakes/errors ki chetaavni | Section 1 — 35 Alert Cards (Registry M-ID + guard + checklist link) | ✅ |
| Guardian system active (working roop) | Section 0 + 2 (7 checklists, veto conditions, override log format) | ✅ |
| Devil's Advocate chalane ka tareeka | Section 3 (7 roop, attack scripts, output format) | ✅ |
| Wave 1 systems operational | Section 4 (Kill Criteria K-1…K-4 + format, FMEA template, Near-Miss form, Andon log, Killer Checklists per stage, PR/FAQ template) | ✅ |
| Waves 2–3 ka activation saaf | Section 4 end (Master §10 §8.1 se aligned) | ✅ |
| Registry live rules (same-day, repeat=STOP, weekly review, Keeper) | Section 5 (C-04 owner, format, cadence) | ✅ |
| Missing cheezein add karna | Section 6 (GAP-1…GAP-10, wajah + rule ke saath) | ✅ |
| Benchmarks labelled, kuch invented nahi | Har section me label; UNVERIFIED items Master §11 se linked | ✅ |
| Product code NAHI | Is pack me sirf operating kagaz hai — code zero | ✅ |
| Simple Hindi/Hinglish | Alert cards + templates founder-readable | ✅ |

**Sach jo baki hai (chhupaya nahi):**
- Ye pack **kagaz par active** hai — asal me chalega tab jab pehla kaam isse guzrega (pehla gate verdict + pehla weekly review hi iska proof hoga). Kagaz ko "system chal raha hai" mat bolo.
- GAP-2 (breach runbook) aur GAP-8 (key-person) ka poora hal lawyer/founder ke paas hai — yahan sirf operating raasta likha hai, legal advice nahi.
- Registry ki 143 entries Master File me hain (50 initial + 68 security merge + 24 Devil's Advocate merge 2026-12-03 — M-51…M-142; + M-143 Rulebook Addendum 2026-12-05); is pack ne unhe departments se joda hai — nayi entries Master File me hi judengi (ek hi Master File rule).

---
*End of Guardian Operating Pack v1 (2026-12-03). Operating/design only — no product code, no hiring, no vendor/client contact. Shivaaye = pilot-to-impress. NEVER list (12) kahin nahi tooti. Agla step: pehla asal kaam is pack ke gate se guzre — wahi is pack ka pilot proof hoga.*
