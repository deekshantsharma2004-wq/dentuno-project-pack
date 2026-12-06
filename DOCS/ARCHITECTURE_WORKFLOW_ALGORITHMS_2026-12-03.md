# Dental OS — Architecture + Workflow + Algorithms Blueprint (2026-12-03)

**Status:** Blueprint/design only — **koi product code nahi likha gaya**. Ye file founder order (2026-12-03) par bani hai: har department ka poora architecture, workflow, logic aur working-algorithm charts — kuch bhi "baad me dekhenge" par nahi chhoda gaya.
**Founder decisions jo is file me LOCKED maane gaye hain:** Super Admin **Option 1 (ek shared database, `clinic_id` + RLS)** — Design spec `DESIGN_PHASE1_VISUALS_2026-12-03.md` (2026-12-03) me founder-lock recorded hai. *Imaandaar note:* Master File §12/§4.5 ka purana text abhi bhi "pick pending" kehta hai — Master File Product Lock par update hoga; is blueprint ka aadhar Design spec wala lock hai.
**Sach pehle:** Shivaaye = **pilot-to-impress**, closed client NAHI. Pricing **decided, NOT proven**. Shivaaye 54 HAVE **file-reported** (checker recount), live re-check baki. Supabase SQL **UNVERIFIED** (real project par run nahi hua). Real WhatsApp send / OTP / Razorpay live / Supabase connect — sab pending activation hain, is file me "live" kahin nahi bola gaya.

**Kaise padho (founder ke liye):** Section 1 = system ka naksha (building kaisi hai). Section 2 = har kaam ka step-by-step logic (machine kaise chalegi) — har algorithm ke saath chart hai. Section 3 = 35 departments ka kaam-flow (kaun kya lega, kya dega). Section 4 = jo cheezein plan me thi hi nahi, humne jodi hain (wajah ke saath). Section 5 = benchmarks + jo abhi verify nahi hua uski list.

**Shabd decode:** Architecture = system ki banawat. Workflow = kaam ka kram (pehle ye, phir ye). Algorithm = pakka hisaab/logic (computer bina soche wahi karega jo likha hai). RLS = database ka taala (clinic dusri clinic ka data dekh hi nahi sakti). JWT = login ka digital pass jisme clinic/role likha hota hai. Queue = line me rakhe messages (bhejne ke liye taiyaar). M-xx = Mistake Registry ki galti number (Master File §9).

**Sources (sab 2026-12-02/03 files):** Master File (35 depts, 113 features, toggles, Registry M-01…M-50, 55 charters) · Phase/Toggle Design · Super Admin Design · Shivaaye `ALGORITHMS.md` (§1–31, tests ke saath) · `WHATSAPP_BOT_STRUCTURE.md` (6 flows) · `supabase-schema.sql` (~40 tables, RLS deny-by-default — **SQL UNVERIFIED**) · Design spec (Mono Clinical + Dynamic + Brand §9) · Onboarding/Support skills (NOT PROVEN — pilot pending).

---

## 0. INTENT — Construction → Deconstruction

**Construction (asal matlab):** Founder ko "baad me figure out kar lenge" wala koi hissa nahi chahiye. Product banne se pehle har department, har feature, har flow ka pakka naksha chahiye — taaki build ke samay koi faisla andhere me na ho, aur launch ke baad koi issue surprise na bane.

**Deconstruction (domain ke tukde):** (1) System architecture — data kahan rahega, taala kahan lagega. (2) Working algorithms — har core kaam ka step-by-step logic + chart. (3) Department workflows — 35 departments ka input→steps→output→handoff. (4) Missing-things hunt — jo plan me socha hi nahi gaya, wo bhi jodna. (5) Benchmarks + UNVERIFIED sach. Har tukda is file ka ek section hai.

---

## 1. SYSTEM ARCHITECTURE — Option 1 (LOCKED)

### 1.1 Badi tasveer (building ka naksha)

```mermaid
flowchart TB
    subgraph USERS["Log (phone/computer)"]
        P[Patient<br/>booking link / portal]
        R[Reception]
        D[Doctor]
        CA[Clinic Admin]
        SA[Super Admin — hum]
    end
    subgraph APP["Web App + PWA (browser-first, ek hi code)"]
        WEB[Clinic website + booking page<br/>Raasta A link/QR/widget]
        OS[Clinic OS screens<br/>Mono Clinical design]
        SUP[Super Admin panel<br/>clinics / paisa / health]
        TOG[featureOn switch-board<br/>kill→NEVER→entitlement→clinic→branch→ring→default]
    end
    subgraph SERVER["Server side (taala yahan hai)"]
        AUTH[Supabase Auth<br/>staff login + patient OTP JWT]
        API[Data layer + guards<br/>refuseFeature / roleAllowed]
        Q[Message queue + outbox<br/>PENDING_META → send]
        BOT[WhatsApp bot engine<br/>scoped flows + banned guard]
        AUD[audit_log<br/>append-only]
    end
    subgraph DB["Ek shared database (Option 1)"]
        T1[(~40 entity tables<br/>har row par clinic_id + branch_id)]
        T2[(feature_flags + flag_overrides)]
        T3[(site_settings<br/>settings / overrides / features)]
        T4[(profiles — role server par)]
    end
    subgraph EXT["Bahari connections (clinic ke apne)"]
        META[Meta WhatsApp Cloud API<br/>clinic ka apna number]
        RAZ[Razorpay<br/>clinic ke naam KYC]
        LLM[LLM API<br/>bot brain — Phase 2]
        TEL[Telephony Plivo/Exotel<br/>Phase 3 voice]
    end
    P --> WEB
    R --> OS
    D --> OS
    CA --> OS
    SA --> SUP
    WEB --> API
    OS --> API
    SUP --> API
    OS --> TOG
    API --> AUTH
    API --> DB
    API --> Q
    Q --> META
    BOT --> META
    BOT --> LLM
    API --> RAZ
    API --> AUD
    TEL --> BOT
```

**Har hissa simple shabdon me:**
- **Web App + PWA:** Ek hi code browser me chalega, phone par app jaisa lagega (install ho sakta hai). Native app baad me (Startup Model: browser-first duniya ke saare naye dental software ka pattern hai — INDUSTRY BENCHMARK, vendor pages checked 2026-12-02).
- **Server side = asal taala:** Screen par button chhupana suraksha nahi hai (M-02). Har likhna server/data-layer par check hoga (role + toggle + clinic match).
- **Ek database:** Saari clinics ek hi Supabase project me; har row par `clinic_id` (group) + `branch_id` (jagah) — database khud dusri clinic ki row dikhayega hi nahi (RLS).
- **Bahari connections clinic ke apne:** WhatsApp number clinic ka, Razorpay KYC clinic ke naam, secret keys humare paas kabhi nahi (Super Admin Design §6 mistake #3).

### 1.2 Tenancy model — data alag kaise rahega

| Cheez | Niyam | Kahan se aaya |
|---|---|---|
| Har entity table par `clinic_id` (group) + `branch_id` (jagah) | Bina clinic_id wali nayi table launch nahi hogi | Super Admin Design §2 Raasta 1 + §2 multi-branch |
| RLS **deny-by-default** har table par pehle din se | Policy match nahi = zero rows (padhna bhi nahi) | Shivaaye schema (UNVERIFIED SQL) — pattern study, code copy nahi |
| Clinic/role JWT ke **app_metadata** me (user-editable metadata kabhi nahi) | Server har request par JWT claim se clinic match karega | Supabase official RLS guidance (checked 2026-12-02) — PLATFORM REQUIREMENT (vendor guidance) |
| `staff_role()` security-definer helper | Profile row nahi = role null = **deny** (fail-closed, M-01/M-02) | Shivaaye schema §18 |
| `jwt_patient_id()` portal claim | OTP verify → Edge Function JWT mint karegi; claim nahi = portal deny | Shivaaye schema §18 (Phase B3 stub) |
| Patient record group me shared, branch filter report par | Patient dusri branch jaye to history dikhe; bill/report branch-wise + combined | MolarPlus/Ascend pattern (vendor-reported, 2026-12-02) |
| Soft delete har jagah (`deletedAt`) | Medical record hard-delete kabhi nahi; sirf inventory hard-delete (Shivaaye pattern) | ALGORITHMS §11 |
| `patientId` bina FK (plain text + index) | DPDP erasure hash-relink ko FK tod dega — app layer integrity rakhega | Schema design decision 2b |
| Grants: revoke-all, phir minimum | anon = sirf booking INSERT; staff = select/insert/update; hard DELETE kahin nahi | Schema RLS section |

**Isolation gate (hard):** Har nayi table/feature par **2-clinic isolation test** — Clinic A ON, Clinic B OFF; B ko A ka kuch dikha = FAIL = launch nahi (Phase/Toggle Rule 15, M-06). Ye gate QA + Security dono ke checklist me hai.

### 1.3 Roles + permission matrix

| Kaam | Super Admin (hum) | Clinic Admin | Doctor | Reception | Patient |
|---|---|---|---|---|---|
| Clinics list / MRR / health | ✅ | ❌ | ❌ | ❌ | ❌ |
| Kill switch (global) | ✅ sirf hum | ❌ | ❌ | ❌ | ❌ |
| Support-enter (audit ke saath) | ✅ | ❌ | ❌ | ❌ | ❌ |
| Clinic toggle / branch toggle | support-enter par | ✅ apni clinic | ❌ | ❌ | ❌ |
| Staff banana / roles | ❌ | ✅ | ❌ | ❌ | ❌ |
| Expenses | ❌ | ✅ admin-only | ❌ | ❌ | ❌ |
| Erasure / patient export | ❌ | ✅ | ✅ | ❌ | ❌ |
| Payment void | ❌ | ✅ | ✅ | ❌ | ❌ |
| Full backup export / import / migration | ❌ | ✅ admin-only | ❌ | ❌ | ❌ |
| Booking / register / reminders | ❌ | ✅ | ✅ | ✅ | apna hi |
| Patient portal (apna record) | ❌ | ❌ | ❌ | ❌ | ✅ sirf apna |
| Patient medical data roz dekhna | ❌ (DPDP — sirf support-enter) | ✅ apni clinic | ✅ | ✅ kaam bhar | sirf apna |

Niyam: **Role kabhi switch ko ulta nahi karega** — role sirf *kam* kar sakta hai (Phase/Toggle §2.3). Har refusal `role_refused` audit row likhega — band koshish chup nahi rahegi (ALGORITHMS §12). Demo PINs product me nahi honge (M-04); pehla login OTP se.

### 1.4 Data flows — paisa/data ka raasta

**A. Booking write path (sabse zyada use hoga):**
```mermaid
flowchart LR
    A[Patient booking page<br/>anon] -->|INSERT sirf Pending<br/>mobile check| B[(appointments<br/>patientId = null)]
    B --> C[Staff/app session<br/>patient link fill kare]
    C --> D[queueAppointmentMessages<br/>confirm + −24h + −2h]
    D --> E[(message_queue<br/>PENDING_META)]
    E -->|Meta live hone par| F[Meta Cloud API<br/>clinic number]
    C --> G[(audit_log)]
```
Anon sirf INSERT kar sakta hai — patient data padhna publishable key se kabhi nahi (IDOR band, schema RLS Stage 0).

**B. Staff write path:** Screen → `featureOn()` check → role guard → local-first save (offline chale) → server push (upsert) → fail ho to **outbox** (kabhi chupchaap drop nahi — M-13) → audit row. Outbox cap par alert (M-14).

**C. Message path:** Har bhejna pehle `message_queue` me row banta hai (dedupe key: apptId + template + refId). Meta live nahi = `PENDING_META` (staff copy-send kare). Toggle OFF = queue ruki hui, delete nahi (Phase/Toggle §2.5).

**D. Paisa path:** Bill (entries jsonb) → due = total − non-voided entries (floor 0) → UPI QR/pay-link (Phase 1) ya Razorpay (Phase 3, clinic KYC) → payment entry → Tally CSV export. Void = reason + audit, entry dikhti rehti hai (ALGORITHMS §9).

### 1.5 Integrations

| Integration | Phase | Kaise chalega | Gate / sach |
|---|---|---|---|
| **Meta WhatsApp (Embedded Signup)** | P1 Muse-assisted → P2 self-serve | Clinic "Connect WhatsApp" → Facebook popup → token server-side → WABA/phone auto-discover; number WhatsApp Business app par bhi chalta rahe (coexistence) | Meta **Advanced Access** (`whatsapp_business_messaging` + `whatsapp_business_management`) approval lagega — time **UNVERIFIED**. Bina approval self-serve ka vaada nahi (M-38) |
| **Meta templates** | P1 | Utility templates pehle approve (confirmation, reminder, missed, recall, review) — bot structure §5 | Template pipeline Section 4 me joda gaya hai (missing tha) |
| **Razorpay** | P3 (P1 manual UPI pilot) | Subscriptions + UPI AutoPay (<₹15,000 sabse sasta rail); ~2% + ~0.99% + GST (verified 2026-12-02) | KYC clinic ke naam; fail = pause, data delete kabhi nahi (M-45) |
| **Supabase** | P1 activation | Ek project (humara), Mumbai ap-south-1 salah; Free → Pro $25/mo launch gate | Free = 1 hafta inactive pause + no auto-backup (M-49) — asli patient data Pro par hi |
| **LLM (bot brain)** | P2 hybrid | Rules pehle, LLM baad me — guardrail band: diagnosis/price/dawa kabhi nahi (M-37) | ~₹0.30/reply model (secondary source, 2026-11-01); pilot par asal cost napna baki |
| **Telephony (Plivo/Exotel)** | P3 voice | Virtual number + voice receptionist stack (Pipecat/Dograh — STUDY/verified GitHub) | Hindi accuracy 20-call test gate (M-36); Exotel rate likhit me baki (UNVERIFIED) |
| **Hosting** | P1 | Vercel Pro $20/mo (Hobby par commercial allowed nahi — M-50) | Platform floor ~$45/mo pehle paying clinic se pehle (Tools file) |

### 1.6 Offline / queue behaviour

- **Local-first:** Har write pehle device par land karegi (clinic ka net gaya to kaam nahi rukega) — ALGORITHMS §11 pattern.
- **Outbox:** Server push fail = outbox me park (ek entry per record, cap 500 + **alert** — M-14 fix); retry: next successful push / browser `online` event / "Retry sending" button.
- **Message queue:** Due buckets IST day se — overdue / due today / upcoming (ALGORITHMS §3). Queue failure booking ko kabhi nahi todegi (try/catch call site par).
- **Flag-store down:** Last-known jawab + registry default chalega — core ON, paid/risky OFF, crash kabhi nahi (Phase/Toggle Rule 7).
- **Sync conflict:** Upsert by id (merge-duplicates) — server `updated_at` trigger hi sach; client `createdAt` forge nahi kar sakta (data layer stamp karega).

### 1.7 Backup / restore

| Cheez | Niyam | Label |
|---|---|---|
| Database backup | Supabase Pro auto-backup (launch gate — Free par asli data nahi) | PLATFORM REQUIREMENT (Supabase pricing, verified Nov 2026) |
| Restore drill | **Har mahine** restore karke dekho — backup hai par restore test nahi = backup nahi (M-48) | INTERNAL TARGET (Tools file §3) |
| Clinic export | Clinic kabhi bhi apna poora data le sake (pause par bhi) — format Section 4 me tay kiya gaya hai | INTERNAL TARGET (bharosa + DPDP) |
| Import/restore safety | Backup shape validate pehle, malformed = abort, unknown keys ignore, admin-only (ALGORITHMS §11) | INTERNAL TARGET |
| Audit history | Server audit_log device cap (1,000) se aage — cap par alert/archive (M-10) | INTERNAL TARGET |

---

## 2. WORKING ALGORITHMS — har core kaam ka pakka logic

> **Scope note (checker observation, 2026-12-03):** ye section sirf **Phase 1 core** hai. Phase 2 features (membership, EMI, aligner tracking, teleconsult, ABHA) ka logic **Phase 2 gate par** banega — abhi unka algorithm yahan nahi hai, aur ye blueprint aisa daava bhi nahi karta.

> Har algorithm: **numbered logic + chart + Mistake Registry cross-ref** (kaun si galti ye guard rokta hai). Shivaaye `ALGORITHMS.md` ke test-backed patterns (test reports file-reported) ko multi-tenant product me evolve kiya gaya hai — jahan Shivaaye se alag hai, wahan saaf likha hai.

### 2.1 Booking — chair + duration aware, double-booking prevention (B1/B7)

**Logic:**
1. Har appointment interval **[slot, slot + durationMins)** ek chair par. Back-to-back allowed (10:00 + 60min = 11:00 free).
2. Clash iff `start1 < end2 AND start2 < end1` **aur same chair + same branch**.
3. Cancelled/NoShow/Deleted kabhi block nahi karte.
4. Public booking (chair nahi chuna): slot "booked" tabhi jab **saari chairs** clash karein; `freeChair()` pehli free chair dega.
5. Admin booking/reschedule: specific chair par check; reschedule khud ko ignore kare (`ignoreId`).
6. Past slot (IST): purani date = past; aaj + slot time ≤ now (IST) = past.
7. Duration missing/invalid = 30 min default. Grid 30-min starts, open→close.
8. **Product addition (race guard):** Server par booking insert se pehle **atomic check** — ek hi slot+chair par do simultaneous requests me sirf ek jeetega (database constraint/transaction); haara hua request saaf jawab lega ("ye time abhi bhar gaya, dusra chunein") — jhoothi success kabhi nahi.
9. Smart slots (B7): har bookable start score hoga — exact gap fill +40, booking ko chhuye +25, day-edge +15, orphan gap <30m −30, chair-pack bonus; top 3 par "Suggested" badge. Availability rule §2.1.1–4 hi rahegi (ALGORITHMS §24).
10. No-show score (B8): transparent points formula (past no-show +25 cap 50, cancel +8 cap 16, naya patient +10, lead time, Monday +5, completed visits −5 cap −20; clamp 0–100). High (≥50) → `confirm_please` message visit se 4h pehle. Score ke reasons doctor ko tooltip me dikhenge (ALGORITHMS §23).

```mermaid
flowchart TD
    A[Booking request<br/>date + slot + duration] --> B{Slot past hai?<br/>IST check}
    B -->|Haan| X1[Saaf mana + agla slot dikhao]
    B -->|Nahi| C{Chair chuna hai?}
    C -->|Admin: haan| D[Us chair par overlap check<br/>ignoreId reschedule par]
    C -->|Public: nahi| E[Har chair par overlap check]
    D --> F{Clash hai?}
    E --> F
    F -->|Haan| X2[Slot booked dikhao<br/>waitlist offer karo]
    F -->|Nahi| G[Atomic insert<br/>race guard]
    G -->|Haar gaya race| X2
    G -->|Jeet gaya| H[Booking Pending + chair assign<br/>patient find-or-create by mobile]
    H --> I[Reminder chain queue karo §2.2]
```

**Registry guards:** M-41 (double-booking race) · M-11 (jhoothi success — success screen save-confirm ke baad hi) · M-42 (booking me "Kiske liye?" step — parent/child galat chart par na jaye) · M-18 (id collision — server-side unique id).

### 2.2 Reminders chain — −24h / −2h, dedupe (C1)

**Logic:**
1. **Ek hi canonical chain** — `queueAppointmentMessages(appt, lang, now)` hi booking chain banayega; dusri jagah chain banana mana hai.
2. Booking success par 3 messages queue: **confirm** (turant due), **reminder_1day** (appt − 24h, sirf agar future me hai), **reminder_2hr** (appt − 2h, same rule). Same-day booking ko 1-day reminder nahi milega.
3. **review_request** appointment Done hone par due +2h. Incentive kabhi nahi.
4. **Dedupe:** same `apptId` + same `template` + same `refId` = ek hi baar queue. CANCELLED row re-queue ko nahi rokta.
5. Queue cap 500/device (Shivaaye) → product me server queue; cap par **alert**, chupchaap drop nahi.
6. Queue failure booking ko kabhi nahi todegi.
7. Meta live nahi = sab `PENDING_META` (staff copy-send). Meta live = utility template se send (₹0.115/msg + GST, eff. 1 Oct 2026 — PLATFORM REQUIREMENT, Meta India pricing as of 2026-12-02).

```mermaid
flowchart TD
    A[Booking save hua] --> B[confirm queue — due abhi]
    A --> C{appt − 24h<br/>future me hai?}
    C -->|Haan| D[reminder_1day queue]
    C -->|Nahi| E[Skip — same-day booking]
    A --> F{appt − 2h<br/>future me hai?}
    F -->|Haan| G[reminder_2hr queue]
    F -->|Nahi| E
    B --> H[(message_queue<br/>dedupe check)]
    D --> H
    G --> H
    H --> I{Meta live hai?}
    I -->|Nahi| J[PENDING_META<br/>staff copy-send]
    I -->|Haan| K[Utility template send<br/>clinic number se]
```

**Registry guards:** M-14 (cap par silent drop) · M-27 (refusal silent — har refusal audit me) · M-37 (template body banned-word guard se guzregi).

### 2.3 Missed-call rescue (C3) + Caller pehchan (C17, Phase 2)

**Logic (Phase 1 — manual log wala raasta):**
1. Missed call staff log kare (`missed_calls`: mobile, at, status `logged`) ya telephony webhook (Phase 3) auto-log kare.
2. Mobile se patient match karo (one mobile = one household — ALGORITHMS §13 dedupe rule). Match mile to `patientId` link.
3. Rescue message queue: "Aapki call miss ho gayi, appointment chahiye to ye link hai" + booking link (Raasta A). Utility template, opt-in rules lagu.
4. **Ek number par din me ek hi rescue** (spam nahi — INTERNAL TARGET, checker fix F2); patient ne mana kiya (opt-out) to kabhi nahi.
5. **C17 (Phase 2, free):** number dalte hi patient card khul jaye (telephony bina) — reception ke liye. C4 full VoIP pop-up Phase 3 paid.

```mermaid
flowchart TD
    A[Missed call<br/>staff log / webhook] --> B{Mobile se patient<br/>match hua?}
    B -->|Haan| C[patientId link + card dikhao]
    B -->|Nahi| D[Naya number — naam poochhne ka note]
    C --> E{Aaj is number par<br/>rescue gaya hai?}
    D --> E
    E -->|Haan| X[Ruko — spam nahi]
    E -->|Nahi| F{Opt-out hai?}
    F -->|Haan| X
    F -->|Nahi| G[Rescue message queue<br/>booking link ke saath]
```

**Registry guards:** M-39 (bina opt-in broadcast/message → number ban) · M-37 (message me price/diagnosis kabhi nahi).

### 2.4 Recall — 6-month check-up, max attempts (C2)

**Logic:**
1. Last visit = max date across **treatments_done** AND appointments status **Done** (sirf appointment me recorded visit bhi count hogi).
2. Cutoff = today (IST) − 6 calendar months (date keys par, UTC off-by-one nahi).
3. Recall-due iff `lastVisit ≤ cutoff` **AND** koi future active booking nahi (Cancelled/NoShow/Deleted future rows suppress nahi karte).
4. Message: utility template, booking link ke saath. **Max 2 attempts/cycle** (INTERNAL TARGET — checker fix F2; bot structure Flow C/D ke max-2 missed-follow-up pattern se liya gaya, recall par humara apna faisla; 2 baar se zyada peeche nahi, spam nahi); jawab na aaye to agle cycle (6 mahine) tak chup.
5. Family recall (Out-of-Box Rank 9): ek ghar = ek message (familyMobile par ek hi, har member ko alag nahi) — Phase 2 candidate, design note.
6. Recall se booking aayi = pilot ka pass/fail number (Phase gate §4.4 — 30 din me booking nahi = kill rule).

```mermaid
flowchart TD
    A[Roz ka recall scan] --> B[Har patient ka last visit<br/>treatments_done + Done appts]
    B --> C{lastVisit ≤ aaj − 6 mahine?}
    C -->|Nahi| X[Skip]
    C -->|Haan| D{Future active booking hai?}
    D -->|Haan| X
    D -->|Nahi| E{Is cycle me attempts<br/>2 ho gaye?}
    E -->|Haan| X
    E -->|Nahi| F[Recall message queue<br/>attempt count +1]
```

**Registry guards:** M-39 (opt-in/STOP honour) · M-40 (sabko ek jaisa rule — sirf "achhe" patients ko nahi).

### 2.5 Waitlist auto-fill (B3)

**Logic:**
1. Trigger: appointment **Cancelled** ya **NoShow**.
2. Slot ka start time beet gaya ho to **kabhi offer nahi** (return 0).
3. Pool: `waiting` rows jinka `preferredDate` khali hai ya freed date ke barabar.
4. Order: **same-treatment matches pehle** (case-insensitive; khali treatment = match), phir baaki, insertion order bana rahe.
5. Top **3** ko `waitlist_slot` message queue (dedupe refId = waitlist id); status → `offered`, `offerExpiresAt` = **min(appointment start, now + 4h)**.
6. **Pehla confirm karne wala jeetega.** Staff winner ko `booked` mark kare; baaki `offered` rows usi appointment ke liye `expired`.
7. `expireWaitlistOffers` stale offers flip kare (Today/Automation tab khulne par + product me scheduled job). Statuses: `waiting → offered → booked | expired`.

```mermaid
flowchart TD
    A[Appointment Cancel / NoShow] --> B{Slot start beet gaya?}
    B -->|Haan| X[Offer nahi — return 0]
    B -->|Nahi| C[Pool: waiting + date match]
    C --> D[Same-treatment pehle<br/>phir baaki, order bana rahe]
    D --> E[Top 3 ko message queue<br/>status = offered]
    E --> F[Expiry = min slot start, ab + 4h]
    F --> G{Pehla confirm?}
    G -->|Haan| H[Winner booked<br/>baaki expired]
    G -->|Expiry beet gayi| I[Offer expired<br/>agla round staff decide kare]
```

**Registry guards:** M-41 (offered slot do logo ko pakka na ho — pehla confirm hi jeetega, booking atomic §2.1.8) · M-14 (queue cap alert).

### 2.6 Toggle resolution — faisla ka order (switch-board ka dimaag)

**Logic (hamesha yahi order — Phase/Toggle §2.3):**
1. **Kill switch ON?** → sabke liye OFF. Baat khatam.
2. **NEVER feature?** → switch hai hi nahi, hamesha OFF.
3. **Plan entitlement hai?** → nahi to OFF ("locked" dikhega, error nahi).
4. **Clinic override set hai?** → wahi chalega.
5. **Branch override set hai?** → branch wala (clinic ke andar).
6. **Release ring?** → clinic-id hash se tay (wahi clinic = wahi jawab; 10%→25% par pehle wale bane rahenge; random kabhi nahi).
7. **Registry default** (purane ON, naye integrations OFF).
8. **Role** sirf *kam* kar sakta hai — ON/OFF ka faisla role kabhi nahi karega.
9. **Anjaan feature-id** = OFF + warn (fail-closed — M-01). **Flag-store down** = last-known + default (core ON, risky OFF).

```mermaid
flowchart TD
    A[featureOn key, clinic, branch, role] --> B{Kill switch ON?}
    B -->|Haan| OFF1[OFF — sabke liye]
    B -->|Nahi| C{NEVER hai?}
    C -->|Haan| OFF1
    C -->|Nahi| D{Plan me haq hai?}
    D -->|Nahi| LOCK[OFF — locked page<br/>upgrade raasta]
    D -->|Haan| E{Clinic override?}
    E -->|Set hai| F[Wahi jawab]
    E -->|Nahi| G{Branch override?}
    G -->|Set hai| F
    G -->|Nahi| H{Release ring?<br/>clinic hash}
    H -->|Ring me hai| F
    H -->|Nahi| I[Registry default]
    F --> J{Role allow karta hai?}
    I --> J
    J -->|Nahi| OFF2[OFF — role ne kam kiya]
    J -->|Haan| ON[ON]
```

**OFF ka vyavhaar (har jagah ek jaisa):** Admin tab gayab · patient link dostana page (404 kabhi nahi) · data-layer par likhna mana (`feature_off` + audit) · **padhna hamesha khula** · queue ruki hui (delete nahi) · report me purane numbers dikhenge. **Dependency OFF** = dependent ruka + saaf sandesh ("WhatsApp band hai isliye reminder ruka hai" — M-29).

**Registry guards:** M-01 (fail-open) · M-03 (toggle role floor) · M-09 (client flag = security nahi) · M-16 (corrupt blob → last-known-good backup) · M-24 (per-device divergence — product me server hi sach) · M-25 (do switches divergence — ek hi source `featureOn()`) · M-28 (zombie flags — owner + remove-by date lazmi) · M-30 (static copy OFF feature ka zikr — dynamic copy + all-OFF screenshot audit).

### 2.7 Billing / UPI QR / Pay-links (A6/E1) + Razorpay (E6, Phase 3)

**Logic:**
1. Bill due = total − Σ **non-voided** entries, floor 0. Voided entries dikhti rahengi (audit trail) par paid kabhi nahi ginegi.
2. Void: reason lazmi, `voidedAt`/`voidReason` stamp, audit row, **admin/doctor only** (data-layer guard).
3. GST split sirf jab clinic GSTIN + rate set ho: taxable = total/(1+r), CGST/SGST rounding hamesha total par wapas mile.
4. Invoice number: `<PREFIX>/<FY>/<seq>` (Indian FY April–March) — **PREFIX per-clinic configurable hai** (clinic settings se, default = clinic code; Shivaaye ka `SDH/` sirf usi clinic ka example hai, product me hardcode nahi hoga — checker fix F1, 2026-12-03). **Product me server-side sequence per clinic per FY** (Shivaaye on-device limit C2 yahan fix hoga).
5. UPI QR on-device bane (vendored encoder, koi bahari QR API nahi); `upi://pay?pa=&pn=&am=&cu=INR&tn=` — VPA clinic settings se, khali ho to QR chhupa.
6. "Send pay link" → `payment_due` template queue + bill par `payLinkSentAt` stamp. Paid status payment entries se derive hoga jab tak Razorpay reconciliation na aaye.
7. Razorpay (P3): clinic KYC ke naam, ~2% + GST/txn; webhook par **amount verify lazmi** (bina verify paid mark nahi — Dentist OS audit lesson, memory 2026-11-30). Fail/dunning flow Section 4 me hai.

```mermaid
flowchart TD
    A[Bill banao<br/>total + entries] --> B[Due = total − non-voided<br/>floor 0]
    B --> C{Clinic UPI set hai?}
    C -->|Haan| D[QR dikhao + pay-link queue<br/>payLinkSentAt stamp]
    C -->|Nahi| E[Cash/UPI manual entry]
    D --> F[Patient pay kare]
    F --> G[Payment entry jodo<br/>mode + amount]
    E --> G
    G --> H{Due = 0?}
    H -->|Haan| I[Bill Paid]
    H -->|Nahi| J[Partial — due dikhta rahe]
    G --> K{Void karna hai?}
    K -->|Admin/Doctor + reason| L[Void stamp + audit<br/>entry dikhti rahegi]
```

**Registry guards:** M-26 (OFF me settle — billing OFF par purana bill settle karne ka whitelist faisla Section 4 me) · M-45 (payment fail par data delete kabhi nahi).

### 2.8 Leak Meter calculation (Out-of-Box Rank 1)

**Logic (har hafte, owner ko ek number — clinic ke apne numbers, koi daava nahi):**
1. **No-show leak** = is hafte NoShow appointments ki ginati × clinic ka **apna average visit value** (clinic settings se — doctor-filled rate card se derive; hum koi fee invent nahi karenge).
2. **Bina-book plans leak** = `proposed/accepted` plans (7 din se purane — ALGORITHMS §5) ke `totalEstimate` ka jod.
3. **Overdue recall** = §2.4 se recall-due patients ki ginati × average check-up value (clinic settings).
4. **Missed calls** = is hafte `missed_calls` ginati (number hi dikhega; paisa tabhi judega jab clinic apna average value bhare — warna sirf ginati).
5. **Baki dues** = Σ bill dues (total − non-voided entries) jo 7 din se purane hain.
6. **Total "₹X phansa hai"** = 1+2+3+5 (4 tabhi judega jab value set ho). Har leak ke saamne **owner** (reception/doctor) + ek-tap action (reminder bhejo / call list kholo).
7. Demo board ka hisaab (₹9,000+₹8,500+₹4,000+₹2,500 = ₹24,000) sirf DEMO DATA hai — product me har number clinic ke asal data se aayega, jod hamesha verify hoga.

```mermaid
flowchart TD
    A[Hafta khatam — Monday report] --> B[NoShow ginati × clinic avg value]
    A --> C[7+ din purane plans ka totalEstimate jod]
    A --> D[Recall-due ginati × check-up value]
    A --> E[7+ din purane bill dues ka jod]
    A --> F[Missed calls ginati]
    B --> G[Total ₹X phansa hai]
    C --> G
    D --> G
    E --> G
    F --> H[Ginati alag dikhegi<br/>value set ho to judegi]
    G --> I[Owner ko screen + WhatsApp<br/>har leak par owner + action]
```

**Registry guards:** M-19/M-20 (galat number = galat faisla — har number ka source data dikhega, jod test lazmi) · M-22 (vendor number ko fact nahi — ye clinic ke apne numbers hain, label saaf) · D-16 (count-up final number asal hi hoga).

### 2.9 Morning huddle digest (A25)

**Logic:**
1. Subah clinic khulne se pehle ek screen + ek WhatsApp-ready text (EN+HI): aaj ki appointments + pehla slot, naye patients, kal ki collection, baki dues, lab pending + licence alerts (jo licence expiry ke paas hai — checker fix F3, chart se mel), recall due, chair % (ALGORITHMS §15).
2. Chair utilization: bookedMins = Σ durationMins (Cancelled/NoShow/Deleted chhodkar); openMins = (close−open)×60×chairs; pct = round(booked/open×100), **cap 100** (ALGORITHMS §8).
3. Doctor ko daily summary copy-ready milegi; Meta live hone par wahi text auto-send hogi (utility template).
4. Huddle me aaj ke **risk-high** patients (no-show score ≥50) alag dikhenge — reception pehle confirm karegi.

```mermaid
flowchart TD
    A[Subah — clinic khulne se pehle] --> B[Aaj ki appointments + pehla slot]
    A --> C[Naye patients + recall due]
    A --> D[Kal ki collection + baki dues]
    A --> E[Lab pending + licence alerts]
    A --> F[Chair % + risk-high list]
    B --> G[Ek screen + WhatsApp text EN/HI]
    C --> G
    D --> G
    E --> G
    F --> G
    G --> H[Doctor + reception<br/>din ki shuruaat yahin se]
```

**Registry guards:** M-19 (analytics numbers galat na jayein — digest ke numbers seedha data se, koi estimate nahi).

### 2.10 WhatsApp bot flows — 6 flows, banned answers, human handoff (C6; C7 Phase 2)

**Logic (bot = digital receptionist, sirf official Meta route):**
1. **Intent pehchan:** Rule-based intents (Phase 1) bot-knowledge se hi. Phase 2 hybrid (C7) me LLM sirf samajhne ke liye — jawab knowledge se hi, guardrail band.
2. **Handoff intents hamesha jeetenge:** emergency, medicine/dawa, medical/diagnosis, money/price-argument, complaint, "insaan se baat", unknown — bot jawab nahi dega, staff ko alert + patient ko "ek minute, clinic se confirm karke batata hoon".
3. **Banned (kabhi nahi):** diagnosis, dawa ka naam/dose, koi price/range ("exact fee doctor check karke written estimate denge" — ek hi jawab), result promise, banned words (painless/best/100%/guaranteed/discount/free/sasta). Har reply banned-word guard se guzregi; guard fail = reply ruke, handoff.
4. **Flow A Enquiry→Booking:** sympathy + general jaankari (bina diagnosis) → slot offer → naam+mobile → booking (§2.1) → confirm message.
5. **Flow B Confirm+Reminders:** §2.2 chain. Patient "Haan" = pakka; "Nahi" = naya time offer.
6. **Flow C Missed follow-up:** agle din 10:00 IST polite poochho; **max 2 baar**.
7. **Flow D Recall:** §2.4. **Flow E Review request:** Done +2h, sabko ek jaisa, incentive kabhi nahi (M-40). **Flow F Emergency:** same-day slots + call option + staff alert; red-flag symptoms (soojan+buhar, toota daant, na rukne wala khoon) par emergency screen (ALGORITHMS §25) — jawab nahi, seedha clinic/call.
8. **Learning loop:** Har chat log; hafte me human review; fix knowledge me **insaan ke approve ke baad hi** jayega. "Bot khud seekh jayega" daava kabhi nahi.
9. **Scope band:** Bot sirf clinic ka kaam karega — general-purpose AI WhatsApp par Meta §4.7 se ban hai (15 Jan 2026, PLATFORM REQUIREMENT as of 2026).

```mermaid
flowchart TD
    A[Patient message aaya] --> B{Intent kya hai?}
    B -->|Emergency / dawa / diagnosis<br/>complaint / insaan / unknown| H[HANDOFF<br/>staff alert + polite rukawat]
    B -->|Booking enquiry| C[General jaankari<br/>bina diagnosis]
    C --> D[Slot offer → naam + mobile]
    D --> E[Booking §2.1 → confirm]
    B -->|Confirm / Haan-Nahi| F[Booking pakki / naya time]
    B -->|Price poochha| P[Ek hi jawab: written estimate<br/>doctor check ke baad]
    E --> G[Banned-word guard]
    F --> G
    P --> G
    G -->|Pass| S[Jawab bhejo + chat log]
    G -->|Fail| H
    S --> L[Hafte ka human review<br/>approve ke baad hi knowledge update]
```

**Registry guards:** M-37 (diagnosis/dawa/price) · M-38 (general-purpose AI ban) · M-40 (review gating) · M-36 (Hindi voice — voice note na samjhe to text me confirm maango, guess kabhi nahi).

### 2.11 Onboarding / Migration pipeline — paper → system (sabse bada gap)

**Logic (14-din activation playbook — skill `dentalos-onboarding-migration`, NOT PROVEN):**
1. **Din 0:** Clinic details (board wala naam, timing, doctors), doctor-confirmed fees (example values nahi), rate card import, staff logins (3 roles), WhatsApp connect shuru (P1 Muse-assisted).
2. **Din 1–3:** Paper/Excel/old-PMS export → **phone dedupe report clinic ko dikhao** (phone = pehchan; duplicate merge clinic ke saamne) → FDI conversion (**unknown = unknown, guess kabhi nahi**) → import → **clinic gin kar likhit sign-off** (bina sign-off live nahi).
3. **Din 3:** Pehla message — test clinic ke apne number par, phir pehla asli reminder (approved template hi).
4. **Din 7:** Staff training haath se (booking/billing/reminder) + Hindi 2-minute videos; pehla win (GBP/review) pehle dikhao.
5. **Din 14:** Asli patient ki booking system se = **activation PASS**. Nahi hui = atka step likho, founder ko khabar, churn-save shuru.
6. **Din 30:** Leak Meter report clinic ko; kill rule (30 din me recall/reminder se booking nahi = band — decided rule, proven nahi).
7. **Free Leak Audit** Din 1–3 me hi banta hai: overdue patients + bina-book plans gin kar owner ko dikhao (clinic ke apne numbers).

```mermaid
flowchart TD
    A[Din 0: Signup + details<br/>doctor-confirmed fees] --> B[Din 1-3: Purana data lo<br/>paper / Excel / old PMS]
    B --> C[Phone dedupe report<br/>clinic ko dikhao]
    C --> D[FDI conversion<br/>unknown = unknown]
    D --> E[Import]
    E --> F{Clinic gin kar<br/>sign-off diya?}
    F -->|Nahi| B
    F -->|Haan| G[Din 3: Pehla message<br/>approved template]
    G --> H[Din 7: Staff training<br/>Hindi videos]
    H --> I[Din 14: Pehli asli booking?]
    I -->|Haan| J[Activation PASS<br/>Support/CS handoff note]
    I -->|Nahi| K[Atka step likho<br/>founder khabar + churn-save]
    J --> L[Din 30: Leak Meter report<br/>kill rule review]
```

**Registry guards:** M-42 (family/member galat chart) · M-45 (data hamesha clinic ka) · skill ke 10 possible errors (sign-off bina live, dedupe bina import, FDI guess, bina opt-in message — sab gate me hain). Benchmarks: time-to-value <7 din healthy / >21 din danger — INDUSTRY BENCHMARK (vendor-reported, apni clinics par proven nahi); pehla message 3 din / pehli booking 14 din — INTERNAL TARGET.

### 2.12 Support L0 → L3 routing (skill `dentalos-support-l0-l3`, NOT PROVEN)

**Logic:**
1. **3 channels, ek record:** WhatsApp business number + in-app chat + email — sab ek hi ticket record me. Bina record jawab = hua hi nahi.
2. **L0 Self-service:** Hindi help pages + 30-sec videos (Documentation dept shared owner). Deflection napo (kitne bina ticket band hue).
3. **L1 (pehla jawab):** login/settings/"kaise karein". Ticket me **poora context** (clinic, screen, kya kiya, kya hua, screenshot). Pehla jawab <1 ghanta (INTERNAL TARGET).
4. **L2 (technical):** integration/data/billing gadbad, logs, reproduce. Hal ya L3 ko saaf ticket 4–8 ghante me.
5. **L3 (code-level):** code bug/database/security → Fix dept ko ticket + saboot. L3 kul tickets ka <5% (INDUSTRY BENCHMARK).
6. **SEV1** (sab band / data risk) → Incident Commander + founder turant. **Stop-the-line:** koi bhi member khatra dekhe to kaam rok sakta hai.
7. **Weekly loop:** Top-5 shikayatein Product ko + har bug Mistake Registry me. Ticket band tabhi jab clinic bole theek hai ya saboot dikhe.
8. **SLA table (likha vaada — INTERNAL TARGET):** P1 pehla jawab 15 min · P2 1 ghanta · P3 4 ghante · P4 1 din. Hours: subah 9 – raat 9 IST, 7 din (24×7 ka jhootha vaada kabhi nahi).

```mermaid
flowchart TD
    A[Sawaal / problem<br/>3 channels, ek record] --> B{L0 help se<br/>band hua?}
    B -->|Haan| X[Band — deflection gina gaya]
    B -->|Nahi| C[L1: context ke saath ticket<br/>pehla jawab <1h]
    C --> D{L1 se hal?}
    D -->|Haan| Y[Clinic confirm → band]
    D -->|Nahi| E[L2: logs + reproduce<br/>4-8h]
    E --> F{L2 se hal?}
    F -->|Haan| Y
    F -->|Nahi| G[L3: code-level<br/>Fix dept + saboot]
    G --> Y
    C -->|SEV1: sab band/data risk| IC[Incident Commander<br/>+ founder turant §2.13]
    Y --> W[Weekly top-5 → Product<br/>bug → Mistake Registry]
```

**Registry guards:** M-46 (support-enter audit) · patient medical detail support chat me kabhi nahi (DPDP) · status page sach bolega.

### 2.13 Incident severity flow (SEV1–SEV4)

**Logic:**
1. **Severity tay karo:** SEV1 = sab band / data leak risk / galat message bade paimane par gaya. SEV2 = ek clinic ka kaam ruka. SEV3 = pareshaani, kaam chal raha. SEV4 = sawaal/sujhav.
2. **SEV1:** Incident Commander (C-31) declare kare — **early declare** (SRE practice), founder ko turant khabar, status page par sach, kill switch se risky integration band (§2.6), patient/clinic communication ek hi awaaz se.
3. **SEV2:** Support L2 owner, 1 ghante me pehla jawab, workaround pehle (clinic ka kaam na ruke — offline/local-first §1.6).
4. **SEV3/4:** Normal queue (SLA §2.12).
5. **Band karna:** Hal + clinic confirm + **blameless postmortem** (kya hua, kyun, dobara kaise nahi) → nayi galti Mistake Registry me same-day entry → Guardian scan.
6. **Error budget:** Har mahine ka allowed downtime/error budget (Google SRE pattern — INDUSTRY STANDARD, Google SRE Book); budget khatam = naye releases rukenge, sirf stability kaam hoga.

```mermaid
flowchart TD
    A[Gadbad mili / alert aaya] --> B{Severity?}
    B -->|SEV1 sab band / data risk| C[IC declare + founder khabar<br/>status page sach]
    C --> D[Kill switch: risky hissa band<br/>clinic ko ek awaaz se batao]
    D --> E[Hal + verify]
    B -->|SEV2 ek clinic ruka| F[L2 owner + workaround pehle]
    F --> E
    B -->|SEV3/SEV4| G[Normal queue SLA §2.12]
    G --> E
    E --> H[Clinic confirm]
    H --> I[Blameless postmortem<br/>Registry entry same-day]
    I --> J[Error budget update<br/>khatam = releases ruke]
```

**Registry guards:** M-13/M-14 (silent failure — alert lazmi) · M-48 (restore drill) · M-49/M-50 (platform limits pehle se gate me).

### 2.14 Release / Canary / Rollback flow

**Logic:**
1. **Release flag ring:** Naya feature pehle 1 pilot clinic (hash ring 10%) → stable → 25% → 50% → 100% (§2.6 step 6). Har ring par toggle test matrix (8 tests) + user-test roles pass lazmi.
2. **Shadow pehle (jahan mumkin):** Naya logic purane ke saath chupchaap chale, jawab compare ho — farak dikhe to release ruke (Team 3 §4.9 Shadow+Canary, Wave 2).
3. **Guardian + QA Gate:** Har release se pehle Guardian Registry scan + QA Gate checklist (written veto — override sirf founder ka **likhit risk acceptance**, logged).
4. **Expand-contract:** Schema badlav aur flag flip **ek deploy me kabhi nahi** (M-47) — pehle naya column/table jodo (expand), phir code, phir purana hatao (contract).
5. **Rollback:** Kill switch = seconds me band (bina naya code). Code rollback = pichla version + data waisa hi (tables pehle se bani hain — §2.6 ON rule). Rollback drill release se pehle test hoga.
6. **Flag safai:** Stable hone ke 2–4 hafte me flag + purana code dono hatege (owner + remove-by date — M-28).

```mermaid
flowchart TD
    A[Naya feature taiyaar] --> B[Toggle test matrix 8 test<br/>+ user-test roles]
    B --> C{Guardian + QA Gate<br/>PASS?}
    C -->|Veto| X[Ruko — fix karo<br/>override sirf founder likhit]
    C -->|Pass| D[Shadow mode<br/>purane se compare]
    D --> E{Farak dikha?}
    E -->|Haan| X
    E -->|Nahi| F[Canary 10% clinics<br/>hash ring]
    F --> G[Error budget + numbers dekho]
    G -->|Theek| H[25% → 50% → 100%]
    G -->|Gadbad| R[Kill switch / rollback<br/>seconds me band]
    H --> I[2-4 hafte stable → flag + purana code hatao]
    R --> J[Postmortem → Registry]
```

**Registry guards:** M-28 (zombie flags) · M-47 (expand-contract) · M-11 (canary me bhi jhoothi success nahi).

---

## 3. DEPARTMENT WORKFLOWS — 35 departments, har ek ka flow

> Har department: **Input → Steps → Output → Handoff** + ek hi format ka stage tag (`Stage: Day-1 / Stage: 10 / Stage: 100 / Stage: 1000` — clinics ki ginti par department kab sakriya hoga). Charter numbers (C-xx) Master File §10 se hain. "Hats" matlab solo founder + Muse agent teams — fake employees nahi dikhaye gaye hain.
>
> **Stage paribhasha (checker fix F8):** Master File activation calendar ke **5 stages** hain — Day-1 / **Pilot (1–2 clinics)** / 10 / 100 / 1000. Is blueprint ke tags unhi stages ke chhote roop hain: **"Day-1" yahan matlab department hat ke roop me sakriya hai** (design/playbook ready, Muse+founder chalate hain); Pilot-stage kaam (pehli 1–2 clinics par haath se chalana) Day-1 tag ke andar hi aata hai. Master File ke **must-have 8** (Leadership, Product, Design, Engineering, QA+Independent Audit, DevOps, Sales, Onboarding/Migration + bahar se CA/Lawyer) alag se hain — wo "pehle din bina khule kaam nahi chalega" wali list hai; baaki Day-1-tagged departments hats ke roop me sakriya hain par must-have nahi.
>
> **Consistency standard (founder reaffirmation 2026-12-03 — big-developer level, chhota-bada kahin nahi):** har algorithm ek hi template par hai (numbered logic + Mermaid chart + Registry guards); har department ek hi template par hai (Input→Steps→Output→Handoff + Stage tag + charter ref); har benchmark ek hi label system par hai (INDUSTRY STANDARD / INDUSTRY BENCHMARK / PLATFORM REQUIREMENT / INTERNAL TARGET); har UNVERIFIED cheez ek hi register (§5.2) me hai. Koi hissa chhota ya halka nahi chhoda gaya — jo stage-wise baad me aayega wo bhi abhi likha hai, sirf stage tag alag hai.

### 3.1 Product & Engineering (15)

**D1. Research & Intelligence** (C-05…C-11 + C-12 Checker) — Stage: Day-1
Input: founder sawaal/idea → Steps: coverage checklist pehle → 6 sub-teams (Market/Competitor/User/Technical-Legal/Pricing) parallel research → Independent Checker recount → Output: verified report (sources+dates, UNVERIFIED alag) → Handoff: Product (C-13).

**D2. Product Management** (C-13 PM, C-14 BA, C-15 Product Ops) — Stage: Day-1
Input: research report + founder intent → Steps: Construction→Deconstruction → feature list + phase tag → ulta case (why-not) → kill rule likho → Output: Product Lock pack → Handoff: Design + Engineering. Gate: bina founder Product Lock build nahi.

**D3. Design** (C-17 UX/Visual, C-18 UX Writer/Localization) — Stage: Day-1
Input: locked features → Steps: mistakes-first list → visuals (Mono Clinical + Dynamic + Brand) → founder dekh-kar haan → multi-device (360–1920) audit → Output: design system + screens → Handoff: Frontend. Gate: design-first — bina haan build nahi.

**D4. Frontend Engineering** (C-20) — Stage: Day-1
Input: approved visuals → Steps: shadcn/ui base par tokens → har screen ke states (empty/loading/error/OFF) → Hindi parity → Output: screens → Handoff: QA. Guard: OFF = render nothing (M-01/M-30).

**D5. Backend Engineering** (C-21, C-24 Toggle Engineer) — Stage: Day-1
Input: feature spec + toggle design → Steps: data-layer guards (`refuseFeature`, role) → queue/outbox → audit har refusal par → Output: API + logic → Handoff: QA/Security. Guard: handler-level role check (M-02).

**D6. Database / Data Engineering** (C-22 — EXPERT-MANDATORY) — Stage: Day-1
Input: entity list → Steps: schema (clinic_id+branch_id har table) → RLS deny-by-default → 2-clinic isolation test → Output: schema + policies → Handoff: Backend/QA. Gate: isolation FAIL = launch nahi (M-06).

**D7. Mobile / PWA** (C-25) — Stage: Day-1 (PWA; native baad me)
Input: web app → Steps: PWA install + offline cache → Safari safe-area test (iPhone 15) → Output: phone-ready app → Handoff: QA. Guard: cheap-phone perf budget (D-13).

**D8. AI / LLM Engineering** (C-23 — guardrails EXPERT-MANDATORY) — Stage: Day-1 (rules Phase 1, LLM hybrid Phase 2)
Input: bot-knowledge files → Steps: scoped intents → banned-answer detector → simulator tests → human handoff → Output: bot engine → Handoff: QA + Guardian. Guard: M-37/M-38 — diagnosis/price/dawa kabhi nahi.

**D9. API / Integrations** (C-21/C-24 ke saath) — Stage: Day-1
Input: integration list (Meta/Razorpay/SMS/telephony) → Steps: keys clinic ke paas (secret kabhi humare paas nahi) → test-pass badge pattern → kill switch har integration par → Output: connected integrations → Handoff: DevOps. Guard: secret key panel reject kare (M-04).

**D10. DevOps / SRE / Platform** (C-29, C-30) — Stage: Day-1
Input: release candidate → Steps: deploy (Vercel Pro) → monitoring/alerts (Better Stack) → backup drill monthly → Output: live system + health board → Handoff: SRE on-call. Guard: M-49/M-50 platform gates.

**D11. QA Engineering** (C-26) — Stage: Day-1
Input: build → Steps: per-feature 12-point checklist → toggle matrix 8 tests → pairwise combinations → user-test 12 roles → Output: PASS/FAIL report → Handoff: QA Gate. Guard: builder ≠ checker.

**D12. Security Engineering** (C-28 — EXPERT-MANDATORY) — Stage: Day-1
Input: build + schema → Steps: BugHunter skills (defensive, sirf apna product) → IDOR/role-bypass/secret-leak tests → Output: security report → Handoff: Guardian. Gate: FAIL = release nahi.

**D13. Independent Audit** (C-27 Auditor REJECT power; C-12 Checker D1 Research par hi hai — checker fix F5) — Stage: Day-1
Input: koi bhi "ready" daava → Steps: builder se alag jaanch → recount/re-test khud → Output: PASS / PASS-WITH-FIXES / FAIL (severity ke saath) → Handoff: Founder. Guard: builder ka "sab pass" kabhi bharosa nahi.

**D14. Release Management** (C-32, C-33 Pilot Coordinator) — Stage: Day-1
Input: QA PASS → Steps: shadow → canary rings → error budget watch → rollback taiyaar → Output: live feature → Handoff: Support/CS. Flow: §2.14.

**D15. Technical Writing / Documentation** (C-52 — Team 2 #19 ke saath merged, counted once) — Stage: Day-1
Input: features + support top-5 → Steps: Hindi help pages + 30-sec videos → banned-word check → Output: Help Centre (L0) → Handoff: Support. Guard: har band hue sawaal par deflection napo.

### 3.2 Business & Operations (20 unique)

**D16. Leadership / Founder Office** (founder office — charter nahi; C-34 Founder-Led Sales sirf D17 Sales par hai — checker fix F4) — Stage: Day-1
Input: sab reports → Steps: faisla (Product Lock, pricing, override likhit) → connections/permissions → Output: haan/na + direction → Handoff: sab departments. Niyam: founder production engineer kabhi nahi; override sirf likhit risk acceptance (logged).

**D17. Sales** (C-34 walk-in, C-35 Sales Ops) — Stage: Day-1
Input: clinic list (vendor-gap check pehle — M-31) → Steps: Free Leak Audit pehle → pitch (rate card floor/ceiling) → pilot ₹4,999 → Output: pilot clinic → Handoff: Onboarding. Guard: per-lead fee kabhi nahi; pricing "decided-not-proven" label (M-35).

**D18. Marketing** (C-54, C-55 Ads — abhi nahi) — Stage: 10
Input: positioning (D19) → Steps: content calendar → GBP/SEO apne liye → Output: leads → Handoff: Sales. Guard: discount/before-after kabhi nahi.

**D19. Product Marketing** (C-16) — Stage: Day-1
Input: features + research → Steps: "kyun kharidein" ek line (WhatsApp-first, flat price, website badle bina) → claims har ek source ke saath → Output: pitch material → Handoff: Sales/Marketing. Guard: claims approver growth se alag (Never-Combine).

**D20. SEO / GEO / AEO + Content** (C-54) — Stage: 10
Input: keyword/answer research → Steps: pages + blogs (admin click par publish, auto-publish nahi) → Output: organic leads → Handoff: Sales. Guard: banned words zero.

**D21. Customer Success** (C-40) — Stage: Day-1 (Master File se mel — checker fix F7: Day-1 Muse score/report + founder churn-save call; live system 10 clinics se proven hoga, charter C-40)
Input: clinic health (Leak Meter, usage, support) → Steps: 30-din review → churn signal par founder call → Output: renewal → Handoff: RevOps (baad me). Guard: clinic chhodne lage to playbook (Section 4 me joda gaya hai).

**D22. Onboarding & Migration** (C-36, C-37, C-38 Trainer — Implementation merged) — Stage: Day-1 ⭐ sabse bada gap
Flow: §2.11 (14-din playbook). Output: activated clinic (pehli booking) → Handoff: Support/CS (handoff note lazmi).

**D23. Customer Support L0–L3** (C-39) — Stage: Day-1
Flow: §2.12. Output: band ticket (clinic confirm) → Handoff: Product (weekly top-5) + Registry.

**D24. Solutions / Sales Engineering** (C-35 ke saath, badi stage par alag) — Stage: 100
Input: complex deal (multi-branch/group) → Steps: technical demo + proof (isolation test dikhao) → Output: deal support → Handoff: Sales/Onboarding.

**D25. Partnerships-as-Channels & Integrations** (charter abhi nahi — stage par banega; role Master File §7 me hai — checker fix F6) — Stage: 100
Input: channel list (labs, IDA, consultants — intro only) → Steps: intro process (commission kabhi nahi) → Output: intros → Handoff: Sales. Guard: co-owner/partnership structure kabhi nahi (solo-owned rule).

**D26. RevOps** (C-43) — Stage: 100
Input: sales+marketing+CS numbers → Steps: funnel/forecast ek system me → Output: revenue board → Handoff: Leadership.

**D27. Data Analytics / BI** (C-44) — Stage: 10
Input: apne numbers (MRR, churn, activation, support time, CAC) → Steps: dashboard + hafte ki report → Output: faisla-numbers → Handoff: Leadership/Product. Guard: vendor numbers ko fact nahi (M-22).

**D28. Finance & Accounting** (C-49 — CA external) — Stage: Day-1 (pehle invoice se pehle)
Input: bills/expenses → Steps: GST/invoice/Tally CSV → CA review → Output: saaf hisaab → Handoff: Billing Ops. Gate: CA engage bina pehla invoice nahi.

**D29. Billing Operations** (charter abhi nahi — stage par banega; Billing Ops Owner role Master File §7 me hai — checker fix F6) — Stage: Day-1
Input: plan + payment status → Steps: invoice → UPI/manual (P1) → Razorpay AutoPay (P3) → fail par dunning (Section 4) → pause (data delete kabhi nahi) → Output: collected fees → Handoff: Finance. Guard: M-45.

**D30. Legal & Compliance / GRC** (C-50 — EXPERT-MANDATORY) — Stage: Day-1 (public launch se pehle)
Input: har public daava/feature → Steps: NEVER scan (12) → DPDP notices/consent → region gates (HIPAA/GDPR launch sequence) → lawyer review list → Output: PASS/FAIL + lawyer items → Handoff: Guardian. Guard: skill legal advice nahi hai — lawyer check mandatory items alag list.

**D31. HR / People** (C-51) — Stage: 1000
Input: hiring need (stage table) → Steps: role → hire → onboarding (day-one pack sign) → Output: member → Handoff: department owner. Guard: fake employee profiles kabhi nahi.

**D32. Internal IT / Admin** (C-53) — Stage: Day-1
Input: company tools/accounts → Steps: access list (kis ke paas kya) → staff-exit par access band (Section 4) → Output: saaf access register → Handoff: Security.

**D33. Community** (charter abhi nahi — stage par banega; Community Manager role Master File §7 me hai — checker fix F6) — Stage: 1000
Input: dentists ka group → Steps: moderated group (Trust & Safety owner: Security C-28 + Support L2) → Output: retention/learning → Handoff: CS. Guard: patient data group me kabhi nahi.

**D34. Vendor Management** (charter abhi nahi — stage par banega; Vendor Manager + Meta/Platform Ops roles Master File §7 me hain — checker fix F6) — Stage: Day-1
Input: vendor list (Meta/Supabase/Razorpay/telephony/LLM) → Steps: rate-check calendar → backup vendor note → template-approval pipeline (Section 4) → Output: vendor health board → Handoff: DevOps/Finance. Guard: rate badle to pehle verify, purana number fact nahi.

**D35. Pricing & Packaging** (C-47 — EXPERT-MANDATORY owner) — Stage: Day-1
Input: cost sheet + competitor bands → Steps: tier design (flat, per-group) → pilot haan/na napna → Output: rate card (floor/ceiling) → Handoff: Sales/Billing. Guard: pricing "proven" tabhi jab pilot numbers bole (M-35).

### 3.3 Protective layer (har department ke upar)

**Guardian (C-01)** har naya kaam Registry + rules se milakar dekhega → **QA Gate (C-02)** written veto (override sirf founder likhit risk acceptance, logged) → **Devil's Advocate (C-03)** 7 roop (fraudster, cheater, regulator, reviewer, competitor, gussa-wala user, hacker) me attack karega → **Registry Keeper (C-04)** nayi galti same-day entry karega. **Conflict ladder:** Founder (likhit override, NEVER par override bhi nahi) > QA Gate VETO > Guardian BLOCK > Security/Isolation FAIL > Independent Checker FAIL > Incident Commander > Domain Owner (DRI) > Builder. **Stop-the-line:** koi bhi member khatra dekhe to kaam rok sakta hai.

---

## 4. MISSING-THINGS HUNT — jo plan me tha hi nahi, humne joda

Founder order: *"kuch bhi miss ho raha ho to tum wo bhi add karo."* Neeche har addition wajah ke saath hai. (Out-of-Box Audit §4 ke 18 missing concepts me se jo architecture-level hain, wo yahan algorithm banakar jode gaye hain.) **Imaandaar label (checker fix F9):** in 14 me se **4 (§4.4 pause policy, §4.5 dunning, §4.9 company metrics, §4.10 churn-save) pehle se Master File me the** — yahan unka flow banakar **operationalized** kiya gaya hai, nayi khoj nahi. Baaki 10 asal naye/operational hain.

### 4.1 Data export guarantee (full format tay kiya gaya)
**Kya joda:** Clinic kabhi bhi — pause par bhi — apna poora data le sake: patients, appointments, bills, plans, prescriptions, lab, photos/X-ray list — **CSV (tables) + PDF (bills/prescriptions)** me, ek "Export all" button se (admin-only, audit logged). **Wajah:** "Aapka data aapka" vaada design me tha par format decide nahi tha (Missing Concept #5). **Guard:** M-45 (pause par export band kabhi nahi).

### 4.2 Account deletion / DPDP erasure flow (patient + clinic dono)
**Kya joda:** (a) **Patient erasure:** admin/doctor only → anonymise har jagah (ALGORITHMS §10: hash id + clinical/financial skeleton, free-text scrub, sibling rows surakshit §13) → server copy bhi scrub push → audit. (b) **Clinic account band:** clinic band/sold ho to retention policy — data kitne din, kisko (Missing Concept #15) — **lawyer se confirm karke likha jayega (UNVERIFIED abhi)**. **Wajah:** DPDP erasure right + clinic-exit ka koi flow plan me nahi tha. **Benchmark:** DPDP duties deadline 13 May 2027 (PLATFORM REQUIREMENT — DPDP Rules, as of 2026).

### 4.3 Staff exit access removal checklist
**Kya joda:** Staff jaaye → usi din: login band (profile row disable), sessions revoke, export permission band, WhatsApp/support access band, audit entry. **Wajah:** Role system tha, exit checklist nahi thi (Missing Concept #10) — jaane wala receptionist register le ja sakta tha. **Guard:** M-04/M-02.

### 4.4 Clinic pause / cancel flow (likhi policy) — Master File se operationalized (Super Admin §5 me pehle se; checker fix F9)
**Kya joda:** Payment fail → 7 din grace (reminder) → login pause (**data delete kabhi nahi, export hamesha khula**) → 90 din baad archive (lawyer-confirmed retention §4.2). Cancel = clinic khud band kare → export pehle offer → pause. Ek-page policy clinic ko signup par milegi. **Wajah:** Design me pause tha, clinic ko dene wali policy nahi thi (Missing Concept #4). **Guard:** M-45.

### 4.5 Failed-payment dunning (Razorpay phase) — Master File se operationalized (Billing Ops Day 0/3/7 pehle se; checker fix F9)
**Kya joda:** AutoPay fail → Day 0 polite WhatsApp/email → Day 3 dusri koshish + naya pay-link → Day 7 grace khatam → pause (§4.4). Har step audit + bill me saaf line. **Wajah:** Razorpay live hone par fail-flow socha hi nahi gaya tha. **Guard:** dunning message me discount/dhamki kabhi nahi (NEVER list).

### 4.6 Meta template approval pipeline
**Kya joda:** Template likho → banned-word check → Meta submit → approve/reject record → quality rating weekly check → tier limit (roz kitne message) monitor. Reject ho to wajah likho, sudhaar kar dobara. **Wajah:** Ek galat marketing message = number band (Missing Concept #12); pipeline hi nahi thi. **Guard:** M-38/M-39.

### 4.7 Billing OFF par settle-whitelist (M-26 ka faisla)
**Kya joda:** Billing toggle OFF ho tab bhi **purane bill ka paisa lena (settle) aur membership cancel** allowed rahega (whitelist) — naya bill nahi banega. **Wajah:** M-26 documented trade-off tha, faisla pending tha; staff atka hua kaam na kar sake ye galat hai. **Guard:** whitelist sirf settle/cancel; baaki writes band (Rule 3).

### 4.8 Fake booking / spam filter
**Kya joda:** Public booking par: mobile OTP verify (Phase 1 activation ke saath) + rate-limit (ek number se din me max bookings) + honeypot field. **Wajah:** Website booking par bot/spam aayega, decide nahi tha (Missing Concept #13). **Guard:** captcha patient ko pareshan kare to OTP hi kaafi — dono ek saath nahi (friction test user-test me).

### 4.9 Clinic ke numbers ka dashboard (company-facing metrics) — Master File se operationalized (Analytics + paisa board pehle se; checker fix F9)
**Kya joda:** Day-1 se napo: activation din (signup→pehli booking), MRR, churn %, support tickets/time, ek clinic laane ka kharcha (CAC). **Wajah:** Clinic-facing analytics tha, company-facing nahi (Missing Concept #16) — bina number "sales badh rahi hai" sirf feeling hai. **Guard:** M-22 (apne numbers bhi label ke saath).

### 4.10 Churn-save playbook — Master File se operationalized (CS department Day-1 pehle se; checker fix F9)
**Kya joda:** Signal (14 din booking nahi / support ticket badhe / Leak Meter gir raha) → CS alert → founder call → atka step fix → 7 din watch. **Wajah:** Clinic chhodne lage to kya karna hai — koi playbook nahi tha (Missing Departments Map). **Guard:** churn-save me discount offer kabhi nahi (NEVER).

### 4.11 Telemedicine "kabhi nahi (abhi)" saaf line
**Kya joda:** Video consult abhi feature nahi hai — NEVER-adjacent list me saaf: jab tak Telemedicine Practice Guidelines + lawyer check na ho, video consult nahi banega (Phase 2 teleconsult H1/H2 isi gate se guzrega). **Wajah:** Galti se ban jane ka risk (Missing Concept #14).

### 4.12 Hardware jawab (printer / RVG)
**Kya joda:** Bill print = browser print (thermal printer clinic khud lega, hum guide karenge); RVG/X-ray sensor photo = upload vault me (seedha device integration Phase 3+ tak nahi — jhootha vaada nahi). **Wajah:** Clinic ye poochhegi, jawab plan me nahi tha (Missing Concept #11).

### 4.13 Multi-language roadmap (Hindi/English se aage)
**Kya joda:** Patient messages ke liye Marathi/Gujarati/Bengali/Tamil/Telugu/Urdu — phase-wise, har bhasha par banned-word + parity test lazmi. **Wajah:** Worldwide + India expansion (Missing Concept #7); abhi sirf Hindi/English hai — daava utna hi hoga jitna ready hai.

### 4.14 Accessibility baseline
**Kya joda:** Buzurg patient ke liye bada-text mode (patient page), voice-note se booking request (bot voice-note samjhe to theek, na samjhe to text maange — guess kabhi nahi), icon+shabd dono (icon-only kabhi nahi). **Wajah:** Plan me kahin nahi tha (Missing Concept #8). **Benchmark:** WCAG 2.1 AA (INDUSTRY STANDARD).

---

## 5. BENCHMARKS + UNVERIFIED + CHECKLIST

### 5.1 Benchmarks used (labelled honestly)

| Benchmark | Label | Source (checked) |
|---|---|---|
| Shared schema + tenant_id + RLS matching JWT claim; never trust client filtering | PLATFORM REQUIREMENT (vendor official guidance) | Supabase RLS docs, 2026-12-02 |
| RLS deny-by-default; grants revoke-then-minimum; `(select staff_role())` initPlan caching | PLATFORM REQUIREMENT (vendor official guidance) | Supabase docs via Shivaaye schema, 2026-12-02 |
| Meta general-purpose AI ban on WhatsApp (India) | PLATFORM REQUIREMENT | Meta Terms §4.7, eff. 15 Jan 2026 (as of 2026) |
| Meta India message rates: utility ₹0.115 / marketing ₹0.8631 + GST, 1,000 service free | PLATFORM REQUIREMENT | Meta pricing eff. 1 Oct 2026, checked 2026-12-02 |
| DPDP duties deadline | PLATFORM REQUIREMENT (law) | DPDP Rules — duties 13 May 2027 (as of 2026) |
| Error budgets (budget khatam = releases ruke) | INDUSTRY STANDARD | Google SRE Book |
| Blameless postmortem | INDUSTRY STANDARD | Google SRE / Atlassian Incident Handbook (Master File Team 1) |
| WCAG 2.1 AA (contrast 4.5:1, rang akela matlab nahi) | INDUSTRY STANDARD | W3C WCAG 2.1 |
| RACI / DRI (ek kaam ek malik) | INDUSTRY STANDARD (general practice) | PMBOK convention; GitLab Handbook (Master File §10) |
| Support tiers L1 60–80% / L2 15–25% / L3 <5% | INDUSTRY BENCHMARK (compilation, standard nahi) | skillzs.dev via Team 2 §8, 2026-12-03 |
| FRT P1 <15min / P2 <1h / P3 <4h / P4 <24h | INDUSTRY BENCHMARK (triangulation) | forgeflowkit via Team 2 §8, 2026-12-03 |
| Time-to-value <7 din healthy / >21 din danger | INDUSTRY BENCHMARK (vendor-reported) | Lifecycle B frameworks, 2026-12-03 |
| Chair utilization / no-show score / smart slots patterns | INDUSTRY BENCHMARK (vendor patterns) | Dentrix/Dental Intelligence/NexHealth via ALGORITHMS §8/§23/§24 |
| Leak Meter (har leak par paisa + owner) | INDUSTRY BENCHMARK (vendor page) | Victor Vauss (vet), checked 2026-12-02 |
| 5-minute jawab = 34% booking vs 24h = 3% | INDUSTRY BENCHMARK (vendor-reported, apni clinics par proven nahi) | ICG India 40 engagements 2024–26 via Out-of-Box Audit |
| Pehla message 3 din / pehli booking 14 din / SLA table / 9–9 hours | INTERNAL TARGET | Lifecycle B playbooks (humare lakshya, standard nahi) |
| Buttons ≥48px, 360–1920 responsive, count-up ≤700ms | INTERNAL TARGET | Founder rules + Design spec §8 |

### 5.2 UNVERIFIED (is blueprint se jude — fact mat bolo)

1. **Supabase SQL** — real project par run nahi hua (schema file khud kehti hai). Verify: Shivaaye runbook checklist real project par.
2. **Meta Advanced Access approval time** — kitne din lagega UNVERIFIED. Verify: App Review apply karke asal jawab.
3. **Hindi voice accuracy** — 20 asli Hinglish calls ka test baki (M-36). Verify: Phase 3 gate test.
4. **LLM per-clinic asal cost** — model hai (secondary source), pilot par napna baki.
5. **Membership plan DCI legal status** — lawyer check mandatory (Phase 2 gate).
6. **Clinic band hone par data retention** — lawyer se confirm karke likhna baki (§4.2).
7. **Exotel per-minute rate** — unpublished; likhit me lena baki. Plivo ₹0.38/min published hai.
8. **Teleconsult lawyer check** — Telemedicine Guidelines ke andar confirm baki (Phase 2 gate).
9. **Skills proven nahi hain** — onboarding/support skills NOT PROVEN (pilot pending); personas proto hain (interviews baki: 3 patient + 2 receptionist + 1 doctor).
10. **Pricing proven nahi** — pilot haan/na se hi proven hogi (M-35).

### 5.3 Completeness checklist (founder order ke hisaab se)

- [x] System architecture — Option 1 multi-tenant (clinic_id + branch_id + RLS deny-by-default, JWT app_metadata) — §1.1–1.2
- [x] Roles (Super Admin / Clinic Admin / Doctor / Reception / Patient) + permission matrix — §1.3
- [x] Data flows (booking / staff write / message / paisa) — §1.4
- [x] Integrations (Meta Embedded Signup, Razorpay, Supabase, LLM, telephony) — §1.5
- [x] Offline/queue behaviour — §1.6
- [x] Backup/restore — §1.7
- [x] Booking algorithm (chair+duration, double-booking prevention) — §2.1
- [x] Reminders chain (−24h/−2h, dedupe) — §2.2
- [x] Missed-call rescue — §2.3
- [x] Recall (6-month, max attempts) — §2.4
- [x] Waitlist auto-fill — §2.5
- [x] Toggle resolution order (kill→NEVER→entitlement→clinic→branch→ring→default) — §2.6
- [x] Billing / UPI QR / pay-links — §2.7
- [x] Leak Meter calculation — §2.8
- [x] Morning huddle digest — §2.9
- [x] WhatsApp bot 6 flows + banned answers + human handoff — §2.10
- [x] Onboarding/migration pipeline (paper→system, dedupe, sign-off) — §2.11
- [x] Support L0→L3 routing — §2.12
- [x] Incident severity flow — §2.13
- [x] Release/canary/rollback flow — §2.14
- [x] 35 departments workflows (input→steps→output→handoff + stage) — §3
- [x] Missing-things hunt (14 additions, wajah ke saath) — §4
- [x] Benchmarks labelled (INDUSTRY STANDARD / BENCHMARK / PLATFORM REQUIREMENT / INTERNAL TARGET) — §5.1
- [x] Policy "as of" dates (Meta §4.7 15 Jan 2026, Meta rates 1 Oct 2026, DPDP 13 May 2027) — §1.5/§2.10/§4.2
- [x] Mistake Registry cross-refs har algorithm par — §2 (har section ke neeche)
- [x] NEVER list kahin nahi tooti — poori file me scan karke likha hai
- [x] Shivaaye pilot-to-impress hi hai, closed client kahin nahi
- [x] **Consistency audit (founder reaffirmation 2026-12-03):** 35/35 departments ek hi template + uniform `Stage:` tag (Day-1×27, 10×3, 100×3, 1000×2 — D21 CS Day-1 fix ke baad recount, checker fix F7); 14/14 algorithms ek hi template (numbered logic + chart + Registry guards — 16 Mermaid charts kul, 14 Registry-guard lines); ek hi benchmark label system; "proven" jaisa overclaim shabd saaf karke "test-backed (file-reported)" kiya gaya — scan se verify hua
- [x] **Independent check is blueprint ka** — PASS-WITH-FIXES (2026-12-03, `ARCHITECTURE_CHECK_2026-12-03.md`); 9/9 fixes lag gaye, re-check PASS (fix log usi file me)
- [ ] **Master File §12 update** (Option 1 lock record) — Product Lock par hoga

*Sources: upar "Sources" wali list + har section ke andar diye gaye file references. Vendor numbers vendor-reported hain. Kuch build nahi hua — blueprint only.*


---

## ADDENDUM 2026-12-06 — Founder-ordered concept groups (ChatGPT re-audit points, founder accepted 2026-12-06 via Dentist OS chat)

*Ye addendum hai — upar ka original text badla nahi gaya. Source: founder order 2026-12-06. Shivaaye build chat d9a48f20 me hi rahega; Shivaaye learnings baad me product me aayengi.*

### A1. Clinical Core depth (Group 1)

**Pehle se hai (evidence):** A2 FDI chart + A3 perio chart + A4 treatment plan/estimate/approval + A7 e-Rx + A8 Rx safety + A11 X-ray vault + A12 photo timeline — sab Phase 1 (`PHASE_TOGGLE_VALIDATION_DESIGN` §1 "Patient file + chart" + "Clinical record"; `MASTER_CATEGORIZED_MAP` A2/A3/A4/A7/A11). RVG photo = upload vault me, seedha device integration Phase 3+ tak nahi (is file §4.12).

**2026-12-06 deepen (jo patla tha):**
1. **Per-tooth procedure status model:** Har daant (FDI number) par har procedure ka status ek hi enum se chalega — `Planned → In-Progress → Done` (+ `Cancelled` wajah ke saath). Status badalna audit-logged hoga; ek daant par ek hi procedure ek time par `In-Progress` (galat daant par galat status = patient-safety galti, Registry M-147). Treatment plan screen isi status ko dikhayegi — plan, chart aur bill ek hi sach bolenge.
2. **e-Rx print/WhatsApp spec:** Har e-Rx par **doctor ka registration number + clinic letterhead** lazmi (bina reg no ke Rx generate block — Registry M-146). Print (browser print) + WhatsApp share dono raaste; dawa doctor hi likhega, bot/system dawa suggest kabhi nahi (NEVER discipline, A8 Rx safety ke saath). "30-second Rx" = INTERNAL TARGET (speed ka hedef, daava nahi — pilot me napna hoga).
3. **RVG X-ray / intraoral photo upload — patient profile me:** Upload hamesha patient profile se judega (patient + date lazmi; tooth-number link optional par recommended). Storage = Supabase Storage private + signed URLs (M-84), file-access ownership test isolation suite me (M-135). Photo sirf record — marketing kabhi nahi (A12 rule barkarar). AI diagnosis kabhi nahi (NEVER).

### A2. Role-based views + Persistent Patient Header (Group 3)

**Pehle se hai:** 5-role permission matrix (§1.3 is file) — kaun kya kar sakta hai, ye tay hai. Role switch ko ulta nahi karega; refusal audit row likhega.

**2026-12-06 add (jo missing tha — "kaun kya DEKHEGA" ka home-screen spec):**
1. **Receptionist view:** Today / Calendar / Bookings / Patients / Billing / Inbox — pehla screen "Aaj" (aaj ki list + booking + billing), clinical chart sirf dekhna, badalna nahi.
2. **Doctor view:** Today / Patients (Tooth Chart + e-Rx) / Lab / Stats — pehla screen aaj ke patients + chart ek tap par.
3. **Owner/Clinic Admin view:** sab kuch (matrix ke andar) — reports, settings, staff, billing settings.
4. **Persistent Patient Header (Curve Dental pattern, founder-accepted 2026-12-06):** Ek patient select = header har module me pinned (naam + umar + phone + allergy banner). Patient badalna = header se hi; logout/role-change par header clear. Family/member galat chart wala risk (M-42) header par member-naam saaf dikhakar roka jayega — header kabhi doosre patient ka data nahi dikhayega.
*Sach: ye view specs kagaz par hain — frontend abhi bana nahi hai (Direction A concepts NOT FINAL, founder logo pick A1/A2/A3 + tagline baki).*

### A3. Frontend architecture decision — SEO/routing (Group 4)

**2026-12-06 decision (pehle likhit nahi tha):** Public/SEO pages (clinic website, booking page, blog) **Next.js App Router par SSR/prerender** se banenge — asli URL, server-rendered HTML, Google index kar sake. **HashRouter (hash `#` wale URL) public pages par BANNED** (Registry M-148) — hash URL Google sahi se index nahi karta, clinic ki website invisible ho jayegi. Login-wala OS hissa client-rendered chal sakta hai (SEO ki zaroorat nahi), par routing ek hi framework (Next.js) me rahegi.
**Conflict check (2026-12-06):** `~/workspace/dentuno/` code Next.js hai (`next.config.ts`, `src/app/`) — HashRouter/BrowserRouter code me nahi mila. **Koi conflict nahi** — decision maujooda code se milta hai. (Code is task me chhua nahi gaya.)

### A4. Security gates deepen (Group 5)

**Pehle se hai:** Role sirf JWT `app_metadata` se (is file §1.2 — user-editable metadata kabhi nahi); `staff_role()` fail-closed; 2-clinic isolation hard gate (M-06) + har schema/policy change par regression (M-131); invoice number server-side sequence per clinic per FY (is file §2.7 note 4); OTP-in-response ban (M-52); Super Admin 2FA launch gate (M-60); session storage decision (M-141, `M141_SESSION_STORAGE_DECISION_2026-12-04.md` — httpOnly cookie, localStorage kabhi nahi).

**2026-12-06 add (jo saaf nahi tha):**
1. **NO demo password in production (Registry M-144):** Prod seed me koi demo/default user nahi; launch gate par grep + auth audit (M-04 se juda, par ye seed-data wala alag raasta hai).
2. **Patient Portal = real server OTP bina OFF (Registry M-145):** Portal tabhi ON hoga jab OTP provider live ho aur `jwt_patient_id()` claim OTP-verify ke baad server (Edge Function) mint kare. OTP live nahi = portal toggle ON hi nahi hoga (entitlement + activation dono gate).
3. **Live RLS penetration test (launch gate):** Sirf 2-clinic isolation test kaafi nahi — launch se pehle staging copy par penetration-style test: anon key se patient data padhna, dusri clinic ka ID ghusana, role badalna, file-id se X-ray kholna (M-135) — sab FAIL hona chahiye (matlab band hona chahiye). BugHunter skills (defensive, apne product par hi) is test ki checklist dengi. Result Guardian ko, bina pass launch nahi.
