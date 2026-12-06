# QUALITY OPERATING SYSTEM — Dental OS (Worldwide Startup) — 2026-12-03

> **Ye kya hai (ek line me):** Poora solution ek jagah — roadmap (scratch se launch tak) → 35 departments → teams/members → 32 badi skills + resources → build ka order — aur har kadam par **Guardian Angel + Devil's Advocate full power ke saath** + saare quality systems jo galti ko pehle rokenge, phir pakdenge, phir fix karwayenge.
>
> **Founder order (2026-12-03):** Guardian Angel aur Devil's Advocate top-notch / high-intermediate level par, full powers — "bakshe na kisi ko, galtiyan nikale aur sahi karwaye". Muse khud aur quality systems suggest + apply karega (AGENTS.md Quality Systems Rule). Errors na aayein; aayein to dhoondh kar fix hon — har user angle se, har persona angle se.
>
> **Sach pehle (brutal truth):**
> - Product code **abhi build nahi hua**. Ye document solution ka naksha hai, build nahi.
> - Saari 32 skills **DESIGNED hain, PROVEN ek bhi nahi** — pilot evidence + independent checker PASS ke baad hi proven bolengi.
> - Zero-issue guarantee koi nahi de sakta (badi companies bhi nahi). Ye system galti ko **launch se pehle** pakadne ke liye hai, taaki clinic tak na pahunche.
> - Shivaaye = **pilot-to-impress**, closed client nahi. Uska build alag chat me hai — is document se wo nahi badlega.
> - Benchmark labels: **INDUSTRY STANDARD** (asal source named) / **INDUSTRY BENCHMARK** (secondary/vendor) / **PLATFORM REQUIREMENT** / **LAW** / **INTERNAL TARGET** (humara apna lakshya — standard ka daava nahi).

## Shabd decode (founder ke liye)
- **Roadmap** = scratch se launch tak ka poora raasta, stage by stage.
- **Gate** = darwaza. Gate pass hue bina kaam agle stage me nahi jayega.
- **Kill criteria** = pehle se tay lakir — ye hua to kaam band/soch badlo. Beech me "ek aur chance" nahi.
- **Guardian Angel** = chaukidaar jo har "done" daave ko saboot se jaanchta hai; saboot na ho to **VETO** (rok).
- **Devil's Advocate (Enemy)** = dushman bankar har plan par hamla karne wala — 7 roop me.
- **Canary** = pehle 1 clinic par chhota test, phir sab par.
- **Rollback** = gadbad ho to turant pichhle sahi version par wapas.
- **Persona** = nakli par asal-jaisa user/team-member character, jiske nazariye se test hota hai.
- **Registry** = galtiyon ki kitaab — har galti usi din likhi jati hai; repeat = STOP + REJECT.

---

## 1. THE ROADMAP — Scratch se Launch tak (poora raasta)

**Niyam (Master File §1):** Complete product, kabhi MVP nahi. Launch staged hoga — admin flags (toggles) se, authentication + validation + saare benchmarks pass hone ke baad hi.

### 1.1 Poora roadmap chart

```mermaid
flowchart TD
    A["STAGE 0: Product Lock<br/>(founder-approved kagaz)"] --> B["STAGE 1: Brand Lock<br/>(naam + logo + rang + registry check)"]
    B --> C["STAGE 2: Phase 1 Build<br/>(62 features, Option 1 shared DB)"]
    C --> D["STAGE 3: Independent Check + User-Test<br/>(builder se alag team, 9 user personas)"]
    D -->|"FAIL / VETO"| C
    D -->|"PASS"| E["STAGE 4: Canary<br/>(1 pilot clinic, shadow + canary ring)"]
    E -->|"gadbad"| F["ROLLBACK<br/>(pichhla sahi version)"]
    F --> C
    E -->|"30-din gate PASS"| G["STAGE 5: Launch<br/>(Phase 1 public, staged flags)"]
    G --> H["STAGE 6: Operate<br/>(support, incidents, weekly registry review)"]
    H --> I["STAGE 7: Phase 2 (19 growth features)<br/>+ Phase 3 (7 paid) — gate ke baad hi"]
    I --> H
    A -.->|"Kill rule: lock na lage"| X["BUILD NAHI<br/>(soch badlo)"]
    E -.->|"Kill K-1: 30 din me<br/>booked appointments nahi"| X
```

### 1.2 Har stage — entry gate, exit gate, sign-off, kill criteria

| Stage | Kya hoga | Entry gate (shuru kab) | Exit gate (aage kab) | Sign-off kaun | Kill criteria |
|---|---|---|---|---|---|
| **0. Product Lock** | Kagaz: kis ke liye, dard kya, core value, price, pehle 10 customers kahan se, kill rule, time-box (Master File §12.2). PR/FAQ bhi yahin (Wave 1). | Research complete (Master File audit PASS 2026-12-03) | Founder-approved lock + Devil's Advocate attack ka jawab likha hua | **Founder** (Expert-Mandatory #11) | Lock na lage → build nahi. Koi shortcut nahi. |
| **1. Brand Lock** | Naam **Dentuno** + logo **L1 Molar Mark** + accent **deep teal #0B6E79** — founder-delegated picks (2026-12-04 23:55 IST, "karo tum tumhare hisaab se"; founder baad me change kar sakta hai). Registry checks done 2026-12-04: dentuno.com TAKEN, .in/.io/.co available, IP India official TM search UNVERIFIED (OTP portal). **AMENDMENT 2026-12-04 (Final Pre-Build Check §5):** Stage 1 exit = delegated picks + checks-done + brand board final; **lawyer se IP India official trademark search (classes 9/42/44) = Stage 5 launch gate** — blocking mark mila to naam badlega, launch nahi hoga. Domain purchase (dentuno.in + .io) founder payment step hai, build me khareedna nahi. | Founder ke 3 picks (delegated 2026-12-04) | Delegated picks + name checks done + brand board final (TM official search Stage 5 gate par) | **Founder** (delegation recorded) | Naam registry fail → dusra naam, lock nahi. TM blocking mark (Stage 5) → naam badlo, launch nahi. |
| **2. Phase 1 Build** | 62 features, Option 1 (ek shared DB, `clinic_id`+`branch_id`, RLS deny-by-default). Har feature: alert card → build → toggle 8-test matrix → per-feature 12-point checklist. | Stage 0+1 pass + Guardian/DA active (Section 3–4) | Har feature ka checklist PASS + 2-clinic isolation test PASS + BugHunter defensive audit PASS | QA Gate (C-02) + Guardian (C-01); **builder khud sign nahi karega** (NC-1) | Isolation test FAIL = launch nahi (Master §4.4). Koi feature NEVER list chhue → feature kill. |
| **3. Independent Check + User-Test** | Builder se alag team: counts re-gin, screenshots khud dekhkar, 9 user personas ke test scripts, multi-device 360–1920 visual audit, 12 worker personas ki nazar. | Stage 2 exit PASS | Checker PASS + user-test PASS (har role) + Guardian verdict PASS | Independent Auditor (C-27, Expert-Mandatory) + Guardian | Checker REJECT → Stage 2 wapas. "Done" shabd bina iske nahi. |
| **4. Canary** | 1 pilot clinic par shadow + canary ring (Wave 2). Pehle asli clinic ka data migration (playbook + sign-off). | Stage 3 PASS + onboarding playbook ready | **30-din gate:** recall/reminder se booked appointments aaye (K-1) + Meta send live + OTP live + Supabase connect proven (Master §4.4) | Founder + Pilot Coordinator (C-33) | **K-1:** 30 din me booked appointments nahi → STOP, model dobara socho (Pricing file 2026-11-29). |
| **5. Launch** | Phase 1 public listing, staged flags (ring by ring), rollback taiyaar, status page live. | Stage 4 PASS + Launch checklist (Guardian Pack §2.7) PASS + **lawyer IP India TM search clear (Dentuno, classes 9/42/44 — Amendment 2026-12-04)** + CA/lawyer engagement + Supabase Pro + Vercel Pro + Super Admin 2FA (M-60) | Pehle bahar ke clinics signup + activate (14-din activation) | QA Gate VETO power ke saath; founder final | Security FAIL / isolation FAIL → launch rukega (conflict ladder #2/#4). TM blocking mark → naam badlo, launch nahi. |
| **6. Operate** | Support L0→L3, incidents (SEV1–4), weekly registry review, error budgets (Wave 2), monthly restore drill. | Launch | — (ye chalta rahega) | Incident Commander (C-31) incidents par; Guardian weekly | Error budget khatam → naye features freeze, reliability pehle (Section 5.3). |
| **7. Phase 2 / 3** | Phase 2: 19 growth features (free code). Phase 3: 7 paid (voice receptionist, scribe — kharcha clinic ko pehle saaf). | Phase 1 gate PASS (bina iske Phase 2 ka vaada nahi — Master §4.4) | Phase 2 gate: membership ginati + EMI se case-acceptance numbers; Phase 3 gate: 20 asli Hindi calls test (K-2), doctor sign-off rate | Founder + QA Gate | **K-2:** Hindi voice test fail → feature kill, claim kabhi nahi. **K-3:** Membership DCI lawyer check fail → plan launch nahi. **K-4:** Meta Advanced Access na mile → self-serve vaada nahi, Muse-assisted hi chalega. |

**Ek nazar me sach (updated 2026-12-04):** Stage 0 Product Lock **APPROVED** (2026-12-04 23:58 IST, Final Pre-Build Check PASS-WITH-FIXES) aur Stage 1 Brand Lock delegated picks par pass hai (Dentuno / L1 / #0B6E79; TM official search Stage 5 gate par — Amendment upar). **Ab Stage 2 Phase 1 Build chal raha hai** — build chat "Dental OS — Build (Dentuno)", Lane A foundation first. Research/design/skills/guardian taiyaar hain; skills abhi DESIGNED hain, pilot + checker se PROVEN honge.

---

## 2. TEAMS + MEMBERS + SKILLS + RESOURCES MAP — 35 Departments

**Sach pehle:** Day-1 par ye 35 departments 35 alag teams **nahi** hain — solo founder + Muse ke hats hain (Master File §7.0). "Members" = role slots/hats, fake employees nahi. Har role minimum Intermediate/Advanced — beginner kahin nahi. Jahan Intermediate chalega hi nahi, wahan **Expert-Mandatory** (Master §8: 17 work areas / 21 roles).

**Ginati (honest):** 35 unique departments · 95 unique roles (Master §7.0 dedupe) · 32 badi skills on disk (Team 1: 12 + Team 2: 4 + Team 3: 16) · Day-1 build slots 40 (Skill Day-1 index) + remaining slots 39 (Skill REST index) + Team-2 ke 4 departments ke roles (Sales 4, Onboarding 4, Support 5, Legal 3 — Worker Personas map). Leadership/Founder Office (#16) ki koi skill nahi hai — founder ke faisle charters (C-34, Master §12) se chalte hain.

**Resources:** Har department ke tools Master File §7 me per-role verified hain (checked 2026-12-03, source+date ke saath). Neeche sirf main tool likha hai — poori list Master File me hai. Day-1 ka 15-tool free stack (GitHub, Vercel Hobby, Supabase Free, Sentry, Better Stack, PostHog, Resend, Crisp, HubSpot, Zoho Books, Figma, Vitest, Playwright, BugHunter, Pipecat/Dograh) Tools file me VERIFIED hai; pehle paying clinic se pehle ~$45/mo platform floor (Vercel Pro $20 + Supabase Pro $25) lazmi hai (Tools file verdict).

| # | Department | Members (slots) | Badi skill | Main resources (VERIFIED) | Stage |
|---|---|---:|---|---|---|
| 1 | Research & Intelligence | 6 | `dentalos-research-intelligence` | GitHub real pages, official docs, coverage checklist | Day-1 |
| 2 | Product Management | 3 | `dentalos-product-management` | Product Lock kagaz, Cagan 4-risks (INDUSTRY STANDARD) | Day-1 |
| 3 | Design / Branding | 6 | `dentalos-design-branding-system` | Figma, Mono Clinical tokens, shadcn/ui ~129,824★ MIT (VERIFIED 2026-12-03) | Day-1 |
| 4 | Frontend Engineering | 3 | `dentalos-frontend-engineering` | Next.js 143,925★ MIT, Vitest 17,609★ MIT, Playwright 101,615★ Apache-2.0 (VERIFIED) | Day-1 |
| 5 | Backend Engineering | 4 | `dentalos-backend-api-toggles` | Supabase 115,774★ Apache-2.0, toggle engine (OpenFeature pattern) | Day-1 |
| 6 | Database / Data Engineering | 3 | `dentalos-database-multitenant-data` | Supabase Postgres + RLS, 2-clinic isolation test | Day-1 |
| 7 | Mobile / PWA | — (Frontend me subsumed Day-1) | `dentalos-frontend-engineering` (alag PWA skill Phase 2 par — Section 8 gap) | PWA (web app + PWA primary — Startup Model) | Day-1 (hat), alag skill baad me |
| 8 | AI / LLM Engineering | 3 | `dentalos-ai-llm-guardrails-voice` | Pipecat 17,565★ BSD-2, LiveKit Agents 15,442★ Apache-2.0 (VERIFIED); Hindi voice UNVERIFIED (20-call test baki) | Day-1 (bot), voice Phase 3 |
| 9 | API / Integrations | — (Backend me subsumed Day-1) | `dentalos-backend-api-toggles` | Meta Embedded Signup (Advanced Access UNVERIFIED), Razorpay (VERIFIED rails) | Day-1 (hat) |
| 10 | DevOps / SRE / Platform | 3 | `dentalos-devops-sre-platform` | Vercel, Sentry, Better Stack, PostHog 41,316★ (licence NOASSERTION — savdhaan) | Day-1 |
| 11 | QA Engineering | 3 | `dentalos-qa-toggle-user-test` | Vitest, Playwright, 8-test toggle matrix, 12-point checklist | Day-1 |
| 12 | Security Engineering | 2 | `dentalos-security-defensive-audit` | BugHunter 85 skills (29,698★ MIT, text-only, defensive, own product) | Day-1 |
| 13 | Independent Audit | 2 | `dentalos-independent-audit-guardian` | Recount + coverage check + registry scan (Master File audit PASS pattern) | Day-1 |
| 14 | Release Management | 2 | `dentalos-release-canary-rollback` | Canary rings, kill switch, rollback plan per deploy | Day-1 |
| 15 | Technical Writing / Documentation (= Help Centre, merged) | 2 | `dentalos-help-centre-hindi` | Hindi parity exact, L0 docs/videos | Pilot |
| 16 | Leadership / Founder Office | Founder | — (charters C-34 + Master §12; skill nahi) | Decision log, kill/continue likhit | Day-1 |
| 17 | Sales | 4 | `dentalos-sales-walkin` | One-page Hindi rate card, Free Leak Audit hook | Day-1 |
| 18 | Marketing | 4 | `dentalos-marketing-legal` | DCI legal gate + banned-word lint (flat-fee only) | Day-1 plan, Pilot skill |
| 19 | Product Marketing | 3 | `dentalos-positioning-battlecards` | Fact-only battlecards (vendor numbers labelled) | Day-1 plan, Pilot skill |
| 20 | SEO / GEO / AEO + Content | 3 | `dentalos-seo-geo-content` | SEO→AEO→GEO paratein, Hindi parity | Day-1 plan, 10 clinics |
| 21 | Customer Success | 3 | `dentalos-customer-success` | Health score + Leak Meter report, churn-save (discount kabhi nahi) | Pilot plan, 10 clinics |
| 22 | Onboarding & Migration (+ Implementation merged) ⭐ sabse bada gap | 4 | `dentalos-onboarding-migration` | 14-din activation playbook, dedupe/FDI, data sign-off gate | Day-1 (must-have 8 me) |
| 23 | Customer Support (L0–L3) | 5 | `dentalos-support-l0-l3` | Crisp + WhatsApp + email (3 channels, 1 record), SLA INTERNAL TARGET | Pilot |
| 24 | Solutions / Sales Engineering | 2 | `dentalos-sales-engineering` | PoC likhit criteria, demo pattern | Day-1 (founder+Muse), hire 100 |
| 25 | Partnerships-as-Channels | 2 | `dentalos-channels-intro-only` | Allowed/Banned checklist — co-owner/commission kabhi nahi (solo-owned) | Day-1 listings, team 1000 |
| 26 | RevOps | 3 | `dentalos-revops` | HubSpot Free (2 users/1,000 contacts — VERIFIED 2026-12-03), ek number ek definition | 100 clinics |
| 27 | Data Analytics / BI | 2 | `dentalos-company-metrics` | PostHog, company numbers (patient data zero) | Day-1 basic, hire 100 |
| 28 | Finance & Accounting | 3 | `dentalos-finance-ca-pack` | Zoho Books (Free <₹25L, Standard ₹749 — VERIFIED 2026-12-03); CA Expert-Mandatory (bahar ka) | Day-1 (CA pehle invoice se pehle) |
| 29 | Billing Operations | 2 | `dentalos-billing-ops` | Razorpay Subscriptions, dunning Day 0/3/7, data-delete kabhi nahi | Pilot |
| 30 | Legal & Compliance / GRC | 3 | `dentalos-legal-compliance-check` | NEVER-12 scan, DPDP/Meta gates; Lawyer Expert-Mandatory — skill legal advice NAHI | Day-1 (lawyer launch se pehle) |
| 31 | HR / People | 3 | `dentalos-hiring-first-roles` | First-hire process + exit checklist; "legal advice nahi" guard | 10 clinics pehla hire, HR ~100 |
| 32 | Internal IT / Admin | 2 | `dentalos-internal-it-access` | Vault + access list + decision/mistakes logs | Day-1 |
| 33 | Community | 1 | `dentalos-community` | Recognition-only champions, Trust & Safety owner | 100 shuruaat, hire 1000 |
| 34 | Vendor Management | 2 | `dentalos-vendor-register` | 22-column register, Meta Tech Provider ops, DPA/exit plans | Pilot |
| 35 | Pricing & Packaging | 2 | `dentalos-pricing-packaging` | Decided-not-proven discipline, NC-4 (sales approve nahi karega) | Day-1 plan (faisla founder ka) |

**Must-have 8 (Day-1 bina inke shuru nahi — Master §7.0):** Leadership, Product, Design, Engineering, QA + Independent Audit, DevOps, Sales, Onboarding/Migration + bahar se CA/Lawyer advisors. Baaki stage-wise ON honge (Master §10 activation calendar).

**Har team ka "looking-good + use-good" standard (Worker Personas file):** output phone par pehle check; generic/AI-dikhta = REJECT; banned shabd zero (grep gate); DEMO data hamesha labelled; agla banda bina poochhe kaam aage badha sake; Hindi/English parity exact; error user ko kabhi na dikhe (saaf sandesh + agla step). Ye INTERNAL TARGET hai (founder rules se bana).

---

## 3. GUARDIAN ANGEL — Top-Notch Spec (full power)

> **Ek line me:** Guardian har team ke "done" daave ko **saboot** se jaanchta hai. Saboot nahi = **VETO**. Koi team isse bachi nahi — founder ke order se ye "kisi ko bakhse na" wala role hai.
>
> **Charter:** Master File C-01 (Guardian) + C-02 (QA Gate) — is section me unka **upgraded, build-time roop** hai. Skill: `dentalos-independent-audit-guardian`. Persona: **A1 Suspicious Auditor + A12 Honesty-Keeper** (Worker Personas).

### 3.1 Level — Expert-Mandatory, Intermediate nahi
- Final verdict (PASS/VETO) sirf **Advanced/Expert level** par hoga (Master §8: Independent Quality Auditor Expert-Mandatory; NC-3: Auditor ≠ Builder aur ≠ Guardian).
- Guardian khud builder kabhi nahi (NC-1). Jo banaye wo pass nahi karega — **Maker-Checker / Four-Eyes** (INDUSTRY STANDARD, banking internal control; Master §9 Part 2.2).
- Separation asli hona chahiye: alag agent, alag sources, alag identity — do prompts ek identity par = ek hi identity (Master §9 Part 2.2 verified pattern).

### 3.2 Powers (founder ne di hui — poori list)
| Power | Matlab simple shabdon me |
|---|---|
| **VETO any "done"** | Saboot bina "ho gaya" nahi chalega. Veto likha hua hoga (wajah ke saath). |
| **STOP any deploy** | Deploy Guardian ke PASS bina nahi hoga. Single-deployer (Section 5.4) bhi gate se bandha hai. |
| **Demand re-test** | "Test dobara chalao, mere saamne" — builder ki report par bharosa nahi, Guardian khud re-run karega ya alag team se karwayega. |
| **Block launch** | QA Gate (C-02) ka veto launch rok sakta hai — launch date aa gayi ho tab bhi (Master §10.7.3 example 3). |
| **Demand evidence** | Screenshots khud dekhkar, numbers dobara gin kar, source+date har daave par. "Verified" shabd sirf usi par jo asal me check hua. |
| **Registry scan har release par** | Release se pehle poori Mistake Registry (50 entries + nayi) ke against scan — purani galti dobara dikhi to STOP + REJECT. |

### 3.3 Evidence standard (saboot ka matlab)
1. **Tests re-run** — builder ke numbers nahi, Guardian/alag team ke re-run ke numbers.
2. **Screenshots personally viewed** — Guardian khud har page ka screenshot dekhega (Perfect-Frontend Rule: builder apni galti chhod kar "done" nahi bolega).
3. **Numbers re-counted** — har ginati dobara (Master Map incident: builder ke 194/56 galat nikle, checker ke 202/54 sahi — yahi wajah hai).
4. **Source + date har daave par** — jo fresh verify nahi hua, wo daava nahi banega; verify step likha jayega.
5. **Checklists tick saboot ke saath** — Guardian Pack ki 7 checklists (Design Visual, Skill File, Research Report, Code Module, Client-Facing Text, Pricing/Claims, Launch), har item ≤9 killer items.

### 3.4 Veto log format (copy-paste ready — Guardian Pack §2.8)
```
VETO LOG ENTRY
Date: ___ | Kaam: ___ | Builder team: ___
Gate: Guardian (C-01) / QA Gate (C-02)
Veto wajah (saboot ke saath): ___
Registry entry (M-xx) / Rule: ___
Fix chahiye: ___
Builder ka jawab: fix / disagree (wajah)
Final: PASS / VETO khada / Founder risk acceptance (neeche)
```

### 3.5 Override — sirf ek raasta
- Veto override **sirf founder ke written risk acceptance** se hoga: "Main [kaam] ko [gate] fail hone ke bawjud aage badhata hoon. Risk: ___. Wajah: ___. Date: ___." — ye log hoga (decision log + Registry reference) (Master §10.7.2).
- **NEVER list override kabhi nahi hogi** — kanoon founder ke kagaz se nahi badalta (flat-fee only, AI diagnosis kabhi nahi, per-lead kabhi nahi…).
- Override baar-baar ho to Guardian hafte ki report me pattern dikhayega (system ki galti, founder ko khabar).

### 3.6 Guardian ko kaun check karega (koi unchecked nahi)
- **QA Gate** Guardian ke verdicts ki monthly sample audit karega (C-01 "Checked by").
- **Independent Auditor (C-27)** gate ke PASS hue kaam ki har release par sample re-jaanch karega (C-02).
- **Founder** har veto dekh sakta hai; weekly gate-log review (INTERNAL TARGET cadence).
- **Fresh-Eyes Review** (Section 5.2): rotating zero-context naya agent Guardian ke purane PASS bhi dobara dekhega.
- Guardian ki apni galti (miss) → Registry entry, entry Keeper (C-04) karega, Guardian khud nahi.

### 3.7 Honest limitations (Master §9 Part 2.4)
1. Guardian bhi agent hai — galti kar sakta hai; isiliye use bhi checker hai.
2. Registry me jo galti likhi hi nahi, Guardian use nahi pakdega — nayi galtiyan Devil's Advocate dhoondhega (Section 4). Dono chahiye.
3. Veto zyada = kaam rukega; veto kam = gate theatre. Balance weekly gate-log review se.

---

## 4. DEVIL'S ADVOCATE — Top-Notch Spec (full power)

> **Ek line me:** Har plan par dushman bankar hamla — taaki asal duniya hamla kare usse pehle hum kamzori jaan lein. **Guardian purani galti rokta hai, Devil's Advocate nayi galti dhoondhta hai.**
>
> **Charter:** Master File C-03. Runbook: Guardian Pack §3 (7 roop, attack scripts, output format). Persona: **A7 Prototyper + A1 Suspicious Auditor**. Origin: Pre-mortem (Klein, HBR Sep 2007 — INDUSTRY STANDARD method; "30%" figure Klein-reported, UNVERIFIED — Master §9 Part 3.2) + Red team practice (INDUSTRY STANDARD).

### 4.1 Powers (founder ne di hui — poori list)
| Power | Matlab |
|---|---|
| **Block any plan until negatives answered** | Har attack ka jawab lazmi: fix / accept-with-reason / founder risk acceptance. Bina jawab plan aage nahi (C-03 HOW step 5). |
| **Demand fixes** | Attack report me fix demands; Guardian verify karega ki jawab asal hai (Master §9 Part 3.3 step 6). |
| **Registry entry ka haq** | Har naya negative → **usi din** Mistake Registry me nayi entry (C-04 ke through). |
| **Stop-the-line (exception)** | Attack me NEVER-list todna ya pakka data-leak raasta mile → seedha stop-the-line (C-03 Authority exception). Block ka final faisla Guardian/QA Gate lega — DA khud block nahi karta, warna har plan ruk jayega. |
| **Har bade faisle par chalega** | Product Lock, pricing, launch, nayi feature, naya daava, har release par ek round, monthly "enemy review" of live system (INTERNAL TARGET). |

### 4.2 Saat roop — attack script (har roop: hamla kya, nuksan kitna, saboot)
1. **Fraudster (dhokha dene wala):** Fake booking se slot band? Dusri clinic ka data? OTP/number ka misuse? — Fake-booking filter (Architecture §4.8) test hoga.
2. **Cheater (system ko cheat karne wala staff/patient):** Bina bill kaam? Discount ghumana? Review gating? — NEVER list + billing audit log se jawab.
3. **Regulator (DCI / DPDP / Meta / Google):** Per-lead fee? Before-after? Bot ne dawa boli? Template bina opt-in? — Legal skill + lawyer sign-off (EM-3); DA ka regulator roop legal advice NAHI hai.
4. **Reviewer (public review likhne wala patient):** "Booking hua bola, asal me nahi" (M-11)? Reminder spam laga? — Honest failure screen + dedupe se jawab.
5. **Competitor (MolarPlus / US suites / local agency):** Humari kamzori kahan marega — price, Hindi, migration? — Battlecards fact-only (PMM skill).
6. **Angry Paying User (paisa dene wala doctor):** "Paisa vasool nahi", "data band ho gaya", "staff ne paisa ghumaya" — Leak Meter + export guarantee + audit log se jawab (U5 persona fears).
7. **Hacker (sirf apne product par, defensive):** Role fail-open (M-01 asal incident)? Dusri clinic ki id se data? Demo PIN live? — BugHunter skills (defensive, own product only — AGENTS.md rule).

### 4.3 Output format (har run par — Guardian Pack §3)
```
DEVIL'S ADVOCATE ATTACK REPORT
Plan/Feature/Daava: ___ | Date: ___
Har roop (7): Hamla ___ | Severity (High/Med/Low) ___ | Asal duniya me kab hoga ___ | Saboot/reasoning ___
Naye negatives → Registry entries (M-xx naye): ___
Fix demands: ___
Plan owner ke jawab (fix / accept-with-reason / founder risk): ___
Guardian verdict: jawab asal hai / nahi
```
Bina severity ki list reject hogi (C-03 Limitations). Har roop se kam se kam 1 attack, saboot ke saath — hawa me nahi.

### 4.4 DA ko kaun check karega
- **Guardian** verify karega ki DA ke findings asal hain aur plan owner ke jawab asal hain (Master §9 Part 3.3).
- **QA Gate** har attack report ki quality check karega (severity + saboot hai ya nahi).
- **Founder** launch-level reports dekhega aur takraav par final arbitrate karega (conflict ladder: DA ADVISE hai, BLOCK Guardian/QA Gate ka — Master §10.7.1).
- DA ke miss kiye hue asal incidents Registry me jayenge aur uski attack list me judenge.

### 4.5 Honest limitations (Master §9 Part 3.4)
1. DA imagination par chalta hai — asal fraudster/hacker zyada creative ho sakta hai. Guarantee nahi, pehle ki taiyaari hai.
2. Zyada hamle = noise/time kharab — severity filter lazmi.
3. Builder, Guardian, DA teeno Muse-family agents hain — ek jaise blind spots ho sakte hain. **Asal user-test aur asal pilot hi final sach hai.**

---

## 5. ALL QUALITY SYSTEMS — Suggest + Apply (founder order)

> **Niyam (AGENTS.md Quality Systems Rule, 2026-12-03):** Muse sirf order follow nahi karega — quality badhane wale systems **khud suggest karega aur saath me apply bhi karega**. Har bade kaam me jo system lagu ho, bina kahe lagao aur ek line me batao kya lagaya.
>
> **Waves (Master §9 Part 6 — Team 3 waves jeetti hain):** Wave 1 = Day-1 build se active. Wave 2 = Pilot (pehli 1–2 clinics). Wave 3 = Scale (10+ clinics / worldwide). Jo system sirf kagaz par rahega wo theatre hai — har system ke saath "kab chalega, kaun malik, saboot kya" likha hai.

### 5.1 Master File ke 14 preventive systems

| # | System | Kya pakdega | Kab chalega | Owner | Saboot (evidence) | Wave |
|---|---|---|---|---|---|---|
| 1 | **Mistake Registry** (50 entries seeded, M-01…M-50) | Purani galti ka repeat | Har galti/near-miss par usi din entry; weekly review | Registry Keeper (C-04) | Versioned entries + weekly repeat-pattern report (5-line Hindi founder ko) | **1 — ACTIVE** |
| 2 | **Guardian + QA Gate veto** | Bina saboot "done", rules/NEVER takraav | Har handoff, har release, har daava | Guardian (C-01) + QA Gate (C-02) | Written verdict + veto log | **1 — ACTIVE** |
| 3 | **Devil's Advocate** (7 roop) | Nayi galtiyan jo kisi ko dikhi nahi | Har bada faisla + har release round | Enemy Agent (C-03) | Attack report + nayi Registry entries | **1 — ACTIVE** |
| 4 | **Kill Criteria + Tripwires** (K-1…K-4 live) | Fail hote kaam ko time par band karna | Product Lock par tay; har gate par check | Founder / Guardian | Kill log (Schelling precommitment — INDUSTRY STANDARD practice, Guardian Pack §4.1) | **1 — ACTIVE** |
| 5 | **Light FMEA** (har feature failure-mode list) | Feature kahan tootega, pehle se | Har feature build se pehle | QA (C-26) | FMEA template bhara hua (IEC 60812:2018 — INDUSTRY STANDARD; humara roop qualitative) | **1 — ACTIVE** |
| 6 | **Second-Order / Incentive Audit** (3 sawaal) | "Isse kiska ulta fayda hoga?" — perverse incentive | Har bade faisle par (DA ka ek roop) | DA (C-03) | 3 sawaalon ke likhe jawab | **1 — ACTIVE** |
| 7 | **Near-Miss Reporting** | Galti hote-hote bachi — pattern pehle dikhe | Har near-miss par form; weekly review | Registry Keeper (C-04) | Near-miss log (NASA ASRS 1976 — INDUSTRY STANDARD; cadence INTERNAL TARGET) | **1 — ACTIVE** |
| 8 | **Andon Cord** (stop-the-line) | Khatra dikhte hi kaam rokna | Koi bhi, kabhi bhi; two-challenge rule | Sab (rokne wala) → Guardian faisla | Andon log (Toyota/Ohno — INDUSTRY STANDARD) | **1 — ACTIVE** |
| 9 | **Killer Checklists** (≤9 items per stage) | Bhoolne wali galtiyan | Har stage gate par | QA Gate (C-02) | Tick saboot ke saath (Gawande/WHO method — INDUSTRY STANDARD) | **1 — ACTIVE** |
| 10 | **Amazon PR/FAQ** (Working Backwards) | Galat product banana | Product Lock se pehle, ek baar full | PM (C-13) | PR/FAQ kagaz (Amazon — INDUSTRY STANDARD) | **1 — ACTIVE** |
| 11 | **Staging Twin** (Digital Twin ka halka roop) | Live par seedha test karne ki galti | Har build staging par pehle | DevOps (C-29/30) | Staging test results | **1 — ACTIVE** |
| 12 | **Free Responsible Disclosure** | Bahar wala pehle galti bataye, public na kare | Launch se (security@ email) | Security (C-28) | Disclosure log (paid bounty Wave 3, revenue ke baad) | **1 — ACTIVE** |
| 13 | **Never-Combine (NC-1…10) + Expert-Mandatory (EM-1…10)** | Ek haath me judge+jury; kamzor haath me khatarnak kaam | Har kaam assignment par | Guardian | Charter/assignment record (Segregation of Duties — INDUSTRY STANDARD) | **1 — ACTIVE** |
| 14 | **STPA halka** (3 khatarnak control actions) | System-level khatre (sirf part nahi) | Pilot par | Security + QA | STPA worksheet | 2 — Pilot |
| 15 | **HAZOP** (bade flows par) | "Kya ho agar ulta ho jaye" flows | Pilot par bade flows | QA | HAZOP notes | 2 — Pilot |
| 16 | **Chaos Game Days** | System asal gadbad me kaisa behave karega | Wave 2 tabletop drills; Wave 3 staging drills (network cut, corrupt data) | SRE (C-30) | Drill report + fix list | 2→3 |
| 17 | **Shadow + Canary Launch** | Nayi cheez sab par ek saath todna | Pilot: 1 clinic ring pehle | Release Mgr (C-32) | Canary metrics + go/no-go record | 2 — Pilot |
| 18 | **Error Budgets** | Reliability vs speed ka jhagda | Pilot se pehla asal data; budget khatam = features freeze | SRE (C-30) | SLO/budget dashboard (Google SRE — INDUSTRY STANDARD) | 2 — Pilot |
| 19 | **Monte Carlo** (pricing) | Ek number par bharosa karke price tay karna | Pricing faisle par (Pilot) | Pricing (C-47) | Range wala hisaab, ek number nahi | 2 — Pilot |
| 20 | **Swiss Cheese Audit** | Saari safety paratein ek saath fail hona | Wave 2 pehla audit; Wave 3 quarterly | Independent Auditor (C-27) | Audit report (har parat ki jaanch) | 2→3 |

*(14 preventive systems Master File me hain; upar ginati 20 hai kyunki Registry/Guardian/DA/Never-Combine alag gine gaye hain — Master §9 Part 4 ke 14 + protective core. Wave plan Master §9.6.1 se aligned hai.)*

### 5.2 Founder ke standing systems (AGENTS.md se) + user/persona testing

| System | Kya pakdega | Kab | Owner | Saboot | Stage |
|---|---|---|---|---|---|
| **Pre-Mortem** | Launch fail ki wajahen pehle | Har launch/phase gate se pehle | DA (C-03) | Fail-reasons list → Registry (Klein HBR 2007 — INDUSTRY STANDARD method) | **Day-1 ACTIVE** |
| **Chaos Testing** (jaan-boojhkar todna) | Network cut, corrupt data, flag-store down par behaviour | Wave 2 tabletop → Wave 3 staging | SRE + QA | Drill report; 8-test toggle matrix ka store-down test Day-1 se | Day-1 (toggle matrix) → Pilot (drills) |
| **Fresh-Eyes Review** | Builder/Guardian ke blind spots | Har bade deliverable par (zero-context naya agent) | Independent Auditor | Fresh-eyes report (INTERNAL TARGET system, founder order) | **Day-1 ACTIVE** |
| **Mutation Spot-Check** | Tests jo asal me kuch pakadte hi nahi | Weekly / major release se pehle (har PR par nahi — mehenga hai) | QA (C-26) | Mutation score (INDUSTRY BENCHMARK — secondary sources, checked 2026-12-03: yashveerlabs test-toolbox; dev.to advanced testing) | Day-1 (spot-check), Pilot (regular) |
| **Synthetic Health Checks** | System chup-chaap mar jana | Launch se continuous (Better Stack — Tools file VERIFIED) | SRE (C-30) | Uptime/alert log | Launch |
| **Rollback Plan per deploy** | Bura deploy sab jagah phailna | Har deploy ke saath (bina rollback deploy nahi) | Release Mgr (C-32) | Rollback record (Architecture §2.14) | **Day-1 ACTIVE** |
| **Single-Deployer rule** | Do log ek saath deploy = race, aadha version | Hamesha — deploy sirf ek hi karega | Release Mgr (C-32) | Deploy log | **Day-1 ACTIVE** |
| **Coordination-error guards** | Duplicate edits, deploy races, stale context, double-counting | Har multi-agent kaam se pehle list + guards likhe jayenge (AGENTS.md rule) | Captain/PM (C-15) + Guardian | Coordination list + single-writer file ownership | **Day-1 ACTIVE** |
| **User-test — 9 user personas** (U1 patient … U9 support hat) | Asli user ke liye tootta flow | Har "ready/done" daave par (founder rule 2026-11-30) | QA (C-26) | Persona test scripts ke results (User Personas file; personas PROTO — interviews baki, UNVERIFIED) | **Day-1 ACTIVE** |
| **Worker-persona nazar — 12 archetypes** (A1…A12) | Team ke har role ki nazar se kami | Har user-test round me (developer, designer, owner, QA, security, support…) | QA + Auditor | Role-wise findings (Worker Personas file) | **Day-1 ACTIVE** |
| **Multi-device visual audit** (360/390/768/1280/1920) | Phone par tootta layout, chhupa button | Har frontend delivery se pehle; screenshots khud dekhkar | Design (C-17) + QA | Screenshot set + visual audit report (Perfect-Frontend Rule) | **Day-1 ACTIVE** |
| **BugHunter defensive security audit** | XSS/IDOR/auth-bypass/JWT/upload/CORS/SSRF/SQLi/business-logic | Har product-edit round + launch se pehle (EM-10) | Security (C-28) | Audit report (85 skills, 29,698★ MIT VERIFIED 2026-11-30; sirf apne product par) | **Day-1 ACTIVE** |

### 5.3 Naye systems — research se (founder ne "aur suggestions" maange the)

Ye systems Master File/AGENTS.md me nahi the. Research karke (2026-12-03, sources neeche) ye jode ja rahe hain — har ek ke saath wajah ki humare product me kyun zaroori hai:

| # | Naya system | Kya pakdega / humare liye kyun | Kab | Owner | Label + source |
|---|---|---|---|---|---|
| N1 | **Property-Based Testing** (fast-check) | Booking/billing logic ke woh edge cases jo haath ke tests kabhi sochte hi nahi (rounding, duplicate, negative). Humara paisa-logic (due floor 0, FY sequence) iske liye perfect hai. | Har paisa/logic module par, Day-1 build se | QA (C-26) | INDUSTRY BENCHMARK — yashveerlabs "Modern Test Toolbox" (checked 2026-12-03): "property-based tests generate hundreds of random inputs and find edge cases"; guidedeck Advanced Testing (checked 2026-12-03) |
| N2 | **Contract Testing** (Pact pattern) | Frontend-backend ke beech chup-chaap tootta agreement (field badla, dusri side tooti — unit test nahi pakadta). Meta/Razorpay webhook contracts ke liye khaas. | API/webhook modules par, Day-1 | Backend (C-21) + QA | INDUSTRY BENCHMARK — yashveerlabs (2026-12-03): "contract tests ensure the API contract matches on both sides"; guidedeck (2026-12-03) |
| N3 | **Visual Regression Testing** (Playwright screenshot baseline) | CSS/font/alignment ki chhoti gadbad jo aankh se miss ho jati hai — Perfect-Frontend Rule ka machine roop. Baseline se pixel diff, badlav dikhe to review. | Har PR par key screens | Frontend (C-20) + QA | INDUSTRY BENCHMARK — NextGen TechEdge QA page + Kernshell QA (checked 2026-12-03): "pixel-by-pixel visual diff… before production" |
| N4 | **Accessibility CI Gate** (axe-core, WCAG AA) | Buzurg/kam-padha patient (U2 persona) ke liye tootta contrast/button — machine har PR par roke. | Har PR par, Day-1 | Frontend + Design | WCAG 2.1/2.2 AA = INDUSTRY STANDARD (W3C); axe-core tooling = INDUSTRY BENCHMARK (NextGen/Oynx QA pages, checked 2026-12-03) |
| N5 | **Dependency + Secrets Scanning in CI** (Dependabot + secrets scan) | Purani library me chhupa CVE; galti se commit hua secret. Master Security dept me Dependabot pehle se hai — CI gate ke roop me pakka karna hai (high/critical = merge block). | Har PR par, Day-1 | Security (C-28) | INDUSTRY BENCHMARK — xavisavvy SDLC roadmap + Kernshell (checked 2026-12-03): "CodeQL blocks PRs with high/critical findings; gitleaks detect secrets before push" |
| N6 | **Blameless Postmortem** (har incident ke baad) | Incident se seekhna bina ilzaam ke — ilzaam hoga to log galti chhupayenge (Registry Keeper ki limitation). Timeline → impact → root cause → action items. | Har SEV1/SEV2 incident ke baad | Incident Commander (C-31) | INDUSTRY STANDARD — Google SRE book Ch.15 (free online, sre.google; secondary summaries checked 2026-12-03) |
| N7 | **Golden Signals Monitoring** (latency, traffic, errors, saturation) | "System chal raha hai" ka jhootha bharosa — user ko jo mehsoos hota hai wahi napo, CPU graph nahi. | Launch se | SRE (C-30) | INDUSTRY STANDARD — Google SRE book Ch.6 (checked 2026-12-03) |
| N8 | **Feature Flag Hygiene** (har flag ka owner + expiry date) | Toggle kabhi saaf na ho to system me ghumavdaar states — support confuse, galtiyan badhti hain. Humara poora product toggle-based hai, ye humare liye sabse zaroori naye systems me se ek hai. | Har flag banne par; monthly flag review | Toggle Engineer (C-24) + Tech Debt Owner (C-42) | INDUSTRY BENCHMARK — ReliablePenguin tech-debt guide (2025-10-31, checked 2026-12-03): "feature flags left on in production create confusing states"; DoD me flag cleanup/expiry plan |
| N9 | **Technical Debt Register + DORA metrics** | Shortcut ka byaaj (har change mehenga hota jana) dikhe hi nahi. Register + lead time/change-failure-rate napna. | Day-1 register; metrics Pilot se | Tech Lead (C-19) | INDUSTRY BENCHMARK — Netguru tech-debt guide (checked 2026-12-03): register + delivery measurement + CI gates loop |
| N10 | **ADR — Architecture Decision Records** | "Ye faisla kyun liya tha" bhool jana — naya agent purana faisla ulta kar deta hai. Har bada technical faisla ek chhota dated kagaz. | Har bade technical faisle par | Tech Lead (C-19) | INDUSTRY BENCHMARK — Real Python glossary + BixTech guide (checked 2026-12-03) |
| N11 | **Definition of Done (DoD) per deliverable** | "Done" ka matlab har team ke liye alag hona. Ek shared checklist: tests + docs + observability + flag expiry — tabhi done. | Har kaam par (Guardian checklist se juda) | QA Gate (C-02) | INDUSTRY BENCHMARK — Real Python glossary; ReliablePenguin (checked 2026-12-03): "A change isn't done until… logs/metrics/traces are in place" |
| N12 | **Smoke Tests post-deploy** | Deploy ke turant baad critical paths (login, booking, billing) toote hain ya nahi — 5 minute me pata. | Har deploy ke baad | Release Mgr (C-32) | INDUSTRY BENCHMARK — Real Python glossary (checked 2026-12-03) |
| N13 | **Performance Budgets** (Lighthouse CI + k6 load test) | Sasta phone (2GB RAM, U1 persona) par slow page = patient bhaaga. Budget se zyada slow = merge block. | Har PR (Lighthouse), Pilot se pehle load test | Frontend + SRE | INDUSTRY BENCHMARK — Oynx QA page (checked 2026-12-03): "k6 to simulate peak traffic, Lighthouse CI Core Web Vitals budgets" |
| N14 | **Flaky Test Quarantine** (24h me fix ya delete) | Kabhi-pass-kabhi-fail test = CI par bharosa khatam, asal galti bhi ignore hone lagti hai. | Hamesha | QA (C-26) | INDUSTRY BENCHMARK — Royal Glow testing docs (checked 2026-12-03): "flaky tests get quarantined immediately, fixed within 24h, or deleted" |

**Naye systems ka sach:** Ye sab **INDUSTRY BENCHMARK** hain (secondary/vendor sources, 2026-12-03 checked) — industry standard ka daava nahi, siwaye WCAG (W3C) aur Google SRE practices ke jo INDUSTRY STANDARD hain. Har naya system pehle ek module par pilot hoga, phir sab par — bina test ke "apply ho gaya" nahi bolenge (skills wali hi imaandari).

---

## 6. ERROR LIFECYCLE — Galti ka poora safar (rokna → pakadna → fix → record → seekhna)

```mermaid
flowchart TD
    A["1. ROKNA (Prevention)<br/>Alert card + checklist + skill SOP<br/>kaam shuru hone se PEHLE"] --> B["2. KAAM<br/>Builder banata hai<br/>(apna kaam khud pass nahi karega)"]
    B --> C["3. PAKADNA (Detection)<br/>Tests + Guardian + Devil's Advocate<br/>+ user-test (9 personas) + BugHunter"]
    C -->|"galti mili"| D["4. FIX<br/>Fix team (builder se alag recheck)<br/>Guardian re-test demand kar sakta hai"]
    D --> C
    C -->|"sab PASS"| E["5. GATE PASS<br/>QA Gate PASS → aage badha<br/>(veto = rukna, override = founder kagaz)"]
    D --> F["6. RECORD (usi din)<br/>Mistake Registry entry<br/>repeat = STOP + REJECT"]
    F --> G["7. SEEKHNA<br/>Skill / checklist / alert card update<br/>taaki wahi galti dobara na ho"]
    G --> A
    E --> H["Live ke baad bhi:<br/>monitoring + near-miss + postmortem<br/>→ Registry → seekhna"]
    H --> F
```

### Har kadam ka matlab (simple shabdon me)
1. **Rokna (Prevention):** Har department ko kaam se pehle uska **alert card** milta hai (Guardian Pack §1 — 35 cards, Registry ki relevant galtiyan simple Hindi me + guard). Skill SOP me "possible mistakes pehle" likhe hain. Pre-Work Rule: kaam se pehle us kaam ki galti-list banao (Universal Pre-Work Rule, AGENTS.md).
2. **Kaam:** Builder charter ke andar kaam karta hai. Apna kaam khud pass karna NC-1 se band hai.
3. **Pakadna (Detection):** Tests (unit/integration/E2E + property-based N1 + contract N2 + visual regression N3 + a11y N4) → Guardian registry scan → Devil's Advocate attack → user-test 9 personas + 12 worker-persona nazar → BugHunter security audit → multi-device screenshots. **Har parat alag galti pakadti hai** (Swiss Cheese ka matlab yahi hai).
4. **Fix:** Fix builder karega, **recheck alag team** karegi (QA Gate HOW step 7). Guardian re-test demand kar sakta hai. Fix ke baad wapas detection par — loop tab tak jab tak PASS na ho.
5. **Gate pass:** QA Gate PASS = aage. VETO = rukna. Override sirf founder written risk acceptance (NEVER list kabhi nahi).
6. **Record (usi din):** Har galti + near-miss usi din Registry me (C-04 format: kya hua, kab, asar, root cause — system ki galti, insaan ko ilzaam nahi). **Repeat galti = STOP + REJECT** (permanent rule) + founder ko khabar.
7. **Seekhna:** Har galti se skill/checklist/alert-card update hoga — taaki wahi galti dobara ho hi na sake. Weekly registry review me repeat pattern dhoondha jayega; founder ko 5-line Hindi report.

**Live ke baad bhi yahi cycle:** Synthetic health checks + golden signals (N7) → incident → blameless postmortem (N6) → Registry → seekhna. Error budget khatam = naye features freeze.

**Ek imaandaar baat:** Ye cycle galti ko **zero** nahi karega. Ye karega: (a) zyada tar galtiyan clinic tak pahunchnay se pehle pakdi jayengi, (b) jo pahunchegi wo ek baar hogi — record + seekh se dobara nahi hogi, (c) har galti ka saboot aur zimmedari saaf hogi. Badi companies ka bhi yahi sach hai.

---

## 7. BUILD-FROM-SCRATCH SEQUENCE — Kaam kis order me shuru hoga

### 7.1 Parallel lanes (ek saath chalne wale raaste)

```mermaid
flowchart LR
    subgraph LANE_A["LANE A — Neenv (pehle, sab is par tika hai)"]
        A1["Option 1 DB schema<br/>clinic_id + RLS + roles"] --> A2["Auth fail-closed<br/>+ 2-clinic isolation test"]
        A2 --> A3["Toggle engine<br/>featureOn ek hi raasta"]
    end
    subgraph LANE_B["LANE B — Clinic ka roz ka kaam"]
        B1["Booking + slots"] --> B2["Records + FDI/perio chart"]
        B2 --> B3["Billing / UPI QR"]
    end
    subgraph LANE_C["LANE C — Patient se sampark"]
        C1["Reminders chain"] --> C2["WhatsApp bot (scoped, 6 flows)"]
        C2 --> C3["Recall + waitlist"]
    end
    subgraph LANE_D["LANE D — Platform"]
        D1["Super Admin panel"] --> D2["Signup → trial → pay"]
        D2 --> D3["Onboarding/migration pipeline"]
    end
    A3 --> B1
    A3 --> C1
    A3 --> D1
```

### 7.2 Order (exact sequence)
1. **Pehle neenv (Lane A):** DB schema (Option 1) → auth fail-closed → **2-clinic isolation test** (FAIL = aage nahi) → toggle engine. *Kyun pehle:* galat neenv = poora product dobara (Expert-Mandatory #1, #3). Ye Architecture §1–2 se chalega.
2. **Phir core clinic flow (Lane B):** Booking (chair+duration, double-booking prevention) → patient records + charts → billing/UPI. Har feature par: alert card → build → 8-test toggle matrix → 12-point checklist → Guardian.
3. **Saath me patient sampark (Lane C):** Reminders → scoped WhatsApp bot (banned answers + human handoff; Meta template pipeline Architecture §4.6) → recall/waitlist. Bot ke jawab doctor-approved templates hi (NC-5).
4. **Saath me platform (Lane D):** Super Admin (patient medical data KABHI nahi) → signup/trial/pay (14-din, no-card, kabhi auto-charge nahi) → onboarding/migration pipeline (14-din activation, sign-off gate).
5. **Har lane ke saath-saath:** Design system (Mono Clinical + brand) har screen par; QA tests har module ke saath (baad me nahi); Security audit har edit round par; Guardian har handoff par; DA har bade faisle par.
6. **Phase 1 ke 62 features** is order me khatam honge → Stage 3 independent check + user-test → Stage 4 canary (1 clinic) → 30-din gate → launch.

### 7.3 Coordination guards (multi-agent kaam ke niyam — AGENTS.md rule)
- **Single-deployer:** deploy sirf ek hi karega (Release Manager C-32). Do deploy ek saath = race = aadha version live.
- **Single-writer per file:** ek file ko ek samay par ek hi team edit karegi (duplicate edits rokna).
- **Stale context guard:** har team kaam shuru karne se pehle current file version padhegi; purani copy par kaam nahi.
- **Double-counting guard:** har ginati (features, roles, departments) ek hi jagah (Master File) se chalegi; checker dobara ginega.
- **Handoff record lazmi:** har handoff likha hua (kya diya, kya baki, saboot kahan) — bina record "faisla ho gaya" nahi mana jayega (Master §10.7.1).

### 7.4 Founder ko har gate par kya dikhega (ek simple step ek baar me)
| Gate | Founder ko kya dikhega | Founder ka kaam (sirf itna) |
|---|---|---|
| Product Lock | Ek page ka kagaz (kis ke liye, dard, price, kill rule) | Haan/naa — sign |
| Brand Lock | Brand board (naam/logo/rang visuals) | 3 picks dekhkar |
| Phase 1 build (beech me) | Sirf gate verdicts (PASS/VETO) ek line me — roz ka shor nahi | Kuch nahi (Muse chalega) |
| Independent check | Checker report ka saar (PASS / fixes ki list) | Kuch nahi |
| Canary | 30-din ke numbers (booked appointments aaye ya nahi) | Kill/continue ka faisla (K-1) |
| Launch | Launch checklist PASS + rollback taiyaar | Final haan |
| Koi veto override | Written risk acceptance ka kagaz | Sign (sirf tab jab founder khud risk le) |
| Accounts (Supabase/Meta/Razorpay) | Ek-ek step, simple shabdon me | Connect + OTP/password secure card se (chat me kabhi nahi) |

**Founder ka kaam sirf itna hai:** faisle, picks, account connections, permissions. Production ka kaam Muse ki teams ka hai.

---

## 8. MISSING-THINGS HUNT — Quality domain deconstruct karke jo mila

Poora quality domain kholkar dekha — Master File + Guardian Pack + Architecture + Skills + Personas ke baad bhi ye cheezein missing/adhuri mili. Har ek ke saath wajah:

| # | Missing cheez | Wajah / kyun zaroori | Hal (kya joda jayega) | Kab |
|---|---|---|---|---|
| Q1 | **PWA/Mobile ki alag skill nahi hai** (dept #7 Frontend me subsumed) | PWA ke apne failure modes hain (offline, install, cache) — Frontend skill me ghula hua hai, alag SOP nahi | `dentalos-pwa-offline` skill Frontend se split karke | Phase 1 build shuru par |
| Q2 | **API/Integrations ki alag skill nahi** (dept #9 Backend me subsumed) | Meta/Razorpay webhook contracts alag discipline hai (N2 contract testing) | Backend skill me webhook/contract section pakka + alag skill Phase 2 par | Day-1 (section), Phase 2 (skill) |
| Q3 | **User personas PROTO hain** — asal interviews zero | Proto persona par design daava fact nahi ho sakta (NN/g — INDUSTRY STANDARD method) | Pilot ke pehle hafte: 3 patient + 2 receptionist + 1 doctor interview → personas v2 | Pilot |
| Q4 | **Hindi voice accuracy UNVERIFIED** | Galat sunna = galat booking/note (EM-8, K-2) | 20 asli Hinglish calls test — bina pass claim nahi | Phase 3 gate |
| Q5 | **Meta Advanced Access timeline UNVERIFIED** | Self-serve ka poora vaada is par tika hai (K-4) | App Review apply karke asal timeline napna | Phase 1 ke saath apply |
| Q6 | **CA/lawyer abhi engage nahi** | Finance/Legal skills ke positions UNVERIFIED jab tak sign-off na mile (EM-3/EM-4) | Founder gate: pehle invoice/launch se pehle CA + lawyer | Launch se pehle |
| Q7 | **Apne asal numbers zero** (churn, NRR, health-score weights…) | Bina apne data ke benchmarks sirf vendor/benchmark numbers hain (labelled) | Pilot ke 3–6 mahine ka data → apne numbers | Pilot → 10 clinics |
| Q8 | **Onboarding/Migration playbook NOT PROVEN** | Sabse bada gap (har audit ne kaha) — skill bani hai par pehli clinic ka migration hi asal test hai | Pehli clinic migration = skill ka proof test (sign-off gate ke saath) | Canary |
| Q9 | **Guardian ka load** — har handoff par check = bottleneck risk | Veto zyada = kaam ruke; kam = theatre (Master §9.2.4) | Weekly gate-log review + sample audit (monthly) — balance napna | Day-1 se review |
| Q10 | **Ek hi model ke blind spots** (builder/Guardian/DA teeno Muse-family) | Ek jaise andhe hisse — teeno ek hi galti miss kar sakte hain (Master §9.3.4) | Asal user-test + asal pilot hi final sach; fresh-eyes rotating agent | Har round |
| Q11 | **Founder key-person risk** (Guardian Pack GAP-7) | Sab kuch ek insaan par tika — hal founder ka faisla hai, team decide nahi karegi | Founder ke saamne rakha gaya — faisla pending | Founder decision |
| Q12 | **Naye systems (N1–N14) abhi kagaz par hain** | Bina pilot ke "apply ho gaya" jhooth hoga (skills wali imaandari) | Har naya system pehle 1 module par pilot → checker PASS → sab par | Phase 1 build ke saath |
| Q13 | **Screenshot tooling VM par nahi thi** (design phase) | Visual audit asal screenshots se hoga, mockup se nahi | Build-time multi-device audit (360–1920) — Stage 3 me lazmi | Stage 3 |
| Q14 | **DPDP breach runbook lawyer-review pending** (Guardian Pack GAP-2) | 72h clock wala runbook legal advice nahi hai | Lawyer review launch se pehle (EM-3) | Launch se pehle |

**Jo missing NAHI mila (imaandaari se):** departments (35/35), roles (95), charters (55), skills (32), personas (12+9), algorithms (14), alert cards (35), checklists (7), kill criteria (K-1…K-4), conflict ladder, wave plan — ye sab pehle se maujood aur checked hain. Is document ne unhe **ek operating system me joda** hai, dobara nahi banaya.

---

## 9. COMPLETENESS CHECKLIST (founder order ka har item — sach ke saath)

- [x] **Roadmap scratch se** — Product Lock → Brand Lock → Phase 1 (62) → independent check + user-test → canary → launch → operate → Phase 2/3, har stage entry/exit gate + sign-off + kill criteria + Mermaid chart (Section 1)
- [x] **Departments ki list** — 35 unique, honest ginati (Master §7.0 dedupe) (Section 2)
- [x] **Teams + members** — 95 roles, slots/hats (fake employees nahi), must-have 8 (Section 2)
- [x] **Top-notch skills + resources** — 32 badi skills mapped, resources VERIFIED sources ke saath; skills DESIGNED not proven (Section 2)
- [x] **Guardian Angel top-notch + full powers** — VETO/STOP/re-test/block launch, evidence standard, veto log, override sirf founder kagaz, Guardian ko checker bhi (Section 3)
- [x] **Devil's Advocate top-notch + full powers** — 7 roop attack scripts, block-until-answered, registry entry haq, output format, DA ko checker (Section 4)
- [x] **Quality systems suggest + apply** — 14 preventive (waves) + founder standing systems + **14 naye research systems (N1–N14)** sources ke saath, Day-1 ACTIVE marked (Section 5)
- [x] **Error lifecycle** — rokna → pakadna → fix → record (usi din, repeat = STOP+REJECT) → seekhna, chart ke saath (Section 6)
- [x] **Build-from-scratch sequence** — lanes, order, dependencies, single-deployer, coordination guards, founder ko har gate par kya dikhega (Section 7)
- [x] **Missing-things hunt** — 14 gaps (Q1–Q14) wajah + hal ke saath (Section 8)
- [x] **Har user/persona angle** — 9 user personas + 12 worker personas user-test me (Section 5.2)
- [x] **Benchmarks labelled** — INDUSTRY STANDARD / BENCHMARK / PLATFORM REQUIREMENT / LAW / INTERNAL TARGET har jagah
- [x] **NEVER list intact** — kahin nahi tooti; override bhi NEVER par nahi chalega
- [ ] **Build** — NAHI hua. Product Lock + brand picks founder ke paas hain; unke baad hi Stage 2 shuru hoga.

---

## 10. Sources (is document ke naye daave — sab checked 2026-12-03)

**Research (Section 5.3 ke naye systems):**
- Yashveer Labs, "Snapshots, Property Tests, and the Modern Test Toolbox" — https://yashveerlabs.vercel.app/blog/snapshots-property-tests-and-the-modern-test-toolbox (N1, N2)
- Guide Deck, "Advanced Testing" — https://www.guidedeck.org/topics/testing-advanced (N1, N2)
- DEV Community, "5 Advanced Java Testing Strategies" — https://Dev.To/aaravjoshi/5-advanced-java-testing-strategies-to-boost-code-quality-and-reliability-26hb (N1, mutation)
- NextGen TechEdge, QA/Test Automation — https://www.nextgentechedge.com/qa-test-automation-engineering.html (N3, N4, N5)
- Kernshell, QA Automation Services — https://www.kernshell.com/services/qa-automation/ (N3, N5)
- Oynx Interactive, Quality Engineering — https://www.oynxinteractive.com/services/quality-engineering (N4, N13)
- Royal Glow docs, Testing — https://docs.theroyalglow.in/content/docs/testing (N14, CI gates)
- xavisavvy/scrum-monsters SDLC roadmap (GitHub) — https://github.com/xavisavvy/scrum-monsters/blob/HEAD/.planning/milestones/v1.2-ROADMAP.md (N5)
- Google SRE practices summaries: PODTECH — https://podtech.com/blogs/sre-best-practices ; ClickHouse — https://clickhouse.com/resources/engineering/what-is-sre ; DevOps Training Institute — https://www.devopstraininginstitute.com/blog/top-18-sre-practices-devops-teams-should-adopt (N6, N7, error budgets)
- Netguru, "How to reduce technical debt" — https://www.netguru.com/blog/managing-technical-debt (N9)
- ReliablePenguin, "Technical Debt: Definition, Costs, and How to Pay It Down" — https://blogs.reliablepenguin.com/2025/10/31/technical-debt-definition-costs-and-how-to-pay-it-down (N8, N11)
- BixTech, "Technical Debt, Demystified" — https://bixtech.ai/technical-debt-demystified-a-practical-guide-to-identifying-prioritizing-and-paying-it-down-without-slowing-product-delivery/ (N10)
- Real Python, Software Engineering Glossary — https://realpython.com/ref/software-engineering-glossary/ (N10, N11, N12 definitions)

**Pehle se verified (Master File / Guardian Pack / Architecture / Skills files se):** Maker-Checker (banking INDUSTRY STANDARD), Klein Pre-mortem (HBR 2007; 30% figure UNVERIFIED), BugHunter 29,698★ MIT (2026-11-30), GitHub stars (Playwright/Vitest/Supabase/Next.js/Pipecat/LiveKit/PostHog — 2026-12-03), HubSpot Free + Zoho Books (2026-12-03), NN/g persona method (2026-12-03), WCAG AA contrast #0B6E79 ≈5.4:1 (Design §7).

---
*Quality Operating System v1 (2026-12-03). Design/operating document only — product code zero, koi build/hiring/contact nahi. Shivaaye = pilot-to-impress (alag chat). Skills DESIGNED not proven. Ye file legal advice nahi hai — launch se pehle lawyer + CA check mandatory hai (EM-3/EM-4). Agla step: founder ke Product Lock + 3 brand picks (naam/logo/rang) — tabhi Stage 2 build shuru hoga.*
