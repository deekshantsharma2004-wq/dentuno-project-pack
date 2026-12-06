# PRODUCT LOCK DRAFT — Dental OS (Worldwide Startup)

**Status: DRAFT — founder ki ek "haan" baki hai.** Founder ne 2026-12-04 ko faisle Muse ko delegate kiye ("karo tum tumhare hisaab se, changes sahi nahi lagेंगे to karwa dunga"), lekin unka apna Website System rule hai: **Product Lock founder-approved hue bina build shuru nahi hoga.** Ye draft usi ek haan ke liye hai. Haan ke baad hi Master File decision log update hoga — abhi nahi chhua gaya.

---

## FOUNDER KE LIYE SIMPLE SUMMARY (pehle ye padho)

**Kya lock ho raha hai:** Ek complete Dental OS product — website + clinic chalane ka poora system + WhatsApp bot (digital receptionist) — jo duniya bhar ke dentist khud signup karke, khud pay karke, khud chala sakein. Naam **Dentuno** rakha hai — registry checks ho gaye (2026-12-04): naam sabse saaf hai, ek dikkat hai ki dentuno.com pehle se kisi ke paas hai (.in/.io/.co khaali hain), aur sarkari trademark search lawyer se launch se pehle karwana hai (Section 2 dekho).

**Paisa kaise aayega:** Do raaste ek saath — (1) **Jaipur service:** hum clinic ka kaam chalakar dete hain, ₹7,999/mo se shuru (ye pehle paisa dega). (2) **Worldwide software:** doctor khud signup kare, India me ₹999/mo test, bahar $29/mo — ye baad me scale dega. Flat fee hi hogi, per-patient/per-lead fee **kabhi nahi** (kanoon + humara rule).

**Pehla step haan ke baad:** Naam ki registry check (trademark + domain + handles) → brand pakka → nayi fresh chat me build shuru (pehle neev: database + login + data-suraksha test) → alag team check karegi → 1 clinic par test (canary) → launch.

**Ek sach:** Design/research sab taiyaar aur checked hai, par **software abhi bana nahi hai**. Ye kagaz haan ke baad build ka darwaza kholega.

---

## 1. PRODUCT LOCK FIELDS (research se bhare hue, har number labelled)

### 1.1 Kis ke liye (For whom)
- **Pehla customer:** India ke 1–2 chair wale dental clinics (Jaipur pehle) — jinke paas website nahi hai ya tooti hui hai, paper register/Excel par kaam chal raha hai, aur WhatsApp par patient aate hain. (PRODUCT_SUMMARY §7 coverage checklist, 2026-12-02)
- **Worldwide customer:** WhatsApp countries ke chhote clinics — Middle East, SE Asia, LatAm pehle; UK/EU GDPR ke baad; US sabse baad me (HIPAA kharcha). (WORLDWIDE_STARTUP_MODEL §4 launch sequence)
- **Kaun nahi:** Bade hospital chains (unke apne IT hain), US insurance/RCM wale clinics (hum insurance claim nahi denge — pehle din saaf bolna padega).

### 1.2 Dard kya (Pain)
- Patient WhatsApp par poochta hai, jawab der se milta hai → patient dusri clinic chala jata hai. (5-Minute Jawab: vendor-reported ICG India — 5-min reply 34% booking vs 3% at 24h; **INDUSTRY BENCHMARK, vendor-reported**)
- Missed call = gaya patient; 6-month recall koi nahi karta; aadha treatment beech me ruk jata hai; bill baki reh jata hai — **Leak Meter** isi phanse paise ko ek number me dikhayega (vet software Victor Vauss ka proven pattern; **INDUSTRY BENCHMARK**).
- Software bazaar me hai (MolarPlus ₹399/mo **VERIFIED 2026-12-02**) par koi clinic ke liye WhatsApp par booking-reminder-recall **chalakar** nahi deta — yahi khali jagah hai.

### 1.3 Core value (ek line)
**"WhatsApp-first clinic OS, flat price, website badle bina"** — doctor ki purani website ko haath nahi lagta (Raasta A: booking link + QR + optional 1-line widget; EMI/membership OS + WhatsApp pay-links par, website par kabhi nahi). (PRODUCT_SUMMARY §5; WORLDWIDE_STARTUP_MODEL §5 lead wedge)

### 1.4 Product kya hoga (3 hisse, ek system)
1. **Website** (jiski nahi hai uski nayi ₹9,999–14,999 one-time, audit pehle — pricing file; jinki hai unki waisi hi, hum chhoote nahi).
2. **Clinic OS** — patient register, daant chart (FDI/perio), treatment plan + estimate, billing + GST + UPI QR, lab tracker, X-ray vault, reminders/recall/reviews/waitlist, reports. Phase 1 = **62 features** (Master Map, checker PASS 2026-12-03).
3. **WhatsApp Bot** — clinic ke apne number par, sirf official Meta Cloud API: enquiry → booking, confirm + reminder (−24h/−2h), missed-appointment follow-up (max 2), 6-month recall, review request (bina incentive), emergency pain → same-day slot + human handoff. **Kabhi nahi:** diagnosis, dawa ka naam/dose, price/range, result ka vaada, banned words (painless/best/100%/guaranteed/discount/free/sasta).

**Form factor:** Web app + PWA primary (browser me chale, phone par install ho jaye, koi store fee nahi). Native app baad me (store 15–30% kaat leta hai). Extension Phase 3. (WORLDWIDE_STARTUP_MODEL §1)
**Architecture:** Option 1 — ek shared database, har table par `clinic_id` + `branch_id`, RLS deny-by-default, role sirf JWT app_metadata se, fail-closed. 2-clinic isolation test har nayi table par — **FAIL = launch nahi** (M-06). (Founder decision 2026-12-03 09:58 IST)

### 1.5 Price (sab labelled — proven kuch nahi hai)
| Price | Status |
|---|---|
| Jaipur service: Pilot ₹4,999/30 din (pehle 2 clinics, advance UPI) | **DECIDED 2026-11-29, NOT PROVEN** (pricing file) |
| Tier 1 ₹7,999/mo (floor — isse neeche kabhi nahi), Tier 2 ₹12,999/mo, Tier 3 ₹19,999/mo; GST extra; message/ad actuals pass-through; 3-mo advance −10% | **DECIDED, NOT PROVEN** |
| Nayi website ₹9,999–14,999 (sirf jab website na ho; audit pehle) | **DECIDED, NOT PROVEN** |
| India software-only self-serve test ₹999/mo | **PROPOSED test price** (WORLDWIDE §9) — pilot se proven hoga |
| Worldwide $29/mo flat (Middle East pehla kadam) | **PROPOSED test price** — $19–49 band khali hai (MolarPlus $5–15 **VERIFIED** vs Open Dental $89 **VERIFIED**, 2026-12-02) |
| Platform floor pehle paying clinic se pehle: Vercel Pro $20 + Supabase Pro $25 = ~$45/mo + domain | **VERIFIED prices 2026-12-03** (Tools file) — build + demo ₹0 par, paying clinic se pehle ye lazmi |
| Razorpay: domestic 2% + GST, intl card 3% + GST, Subscriptions +~0.99% | **VERIFIED 2026-12-02** (official pages) |
| Meta WhatsApp India: utility ₹0.115, marketing ₹0.8631 + GST; pehle 1,000 service msgs free | **VERIFIED eff. 1 Oct 2026** (Track 3) |
| US HIPAA platform floor ~$1,320/mo | **UNVERIFIED** (secondary source) — isiliye US sabse baad me |
| 10 Jaipur clinics × ₹7,999 ≈ ₹80k/mo; wahi paisa $29 par ≈ 95 clinics | Arithmetic on decided prices (order samjhane ke liye; USD→INR convert nahi kiya) |

**Pricing pick (PROPOSED — Section 3 me founder haan): Option C hybrid** — India service + global lite. Option A ($5/$10/$15 MolarPlus-mirror) research ne **reject** kiya (MolarPlus wahan pehle se hai; $5 par solo support nahi de payega).

### 1.6 Pehle 10 customers kahan se (source)
1. **Shivaaye Dental Hospital = pilot #1** — **pilot-to-impress, closed client NAHI** (founder correction 2026-12-02). Uska build alag chat (d9a48f20) me hai; wahan se proof milega, yahan se product banega.
2. **Jaipur walk-in** — founder khud dentists ko jaanta hai, roz unke paas se guzarta hai; rate card (floor–ceiling) + pitch lines taiyaar hain; pehle **Free Leak Audit** (clinic ka phansa paisa ek number me dikhao) phir pitch. Vendor-gap check mandatory (footer credit + page source — Dr Alice lesson).
3. **Pilot offer:** ₹4,999/30 din, advance UPI, pehle 2 clinics. 14-day no-card trial self-serve ke liye (auto-charge kabhi nahi).
4. **Demand proof status (sach):** MolarPlus 500+ clinics (**vendor-reported**), Clerri 25,000+ dentists (**vendor-reported**) — bazaar asal hai; **humara apna proof abhi zero hai** — pilot se aayega. Jaipur pilot proof baki hai (PRODUCT_SUMMARY coverage #4).

### 1.7 Kill rule (kab band karna)
- **K-1 (pilot):** 30 din me recall/reminder se booked appointments na aaye → **STOP**, model dobara socho. (Pricing file 2026-11-29; Quality OS Stage 4 gate)
- **K-2 (voice):** Hindi voice 20 asli Hinglish calls test fail → voice feature kill, claim kabhi nahi.
- **K-3 (membership):** DCI lawyer check fail → membership plan launch nahi.
- **K-4 (Meta):** Meta Advanced Access na mile → self-serve ka vaada nahi, Muse-assisted onboarding hi chalega.
- **Isolation:** 2-clinic data-isolation test FAIL → launch nahi, koi exception nahi.
- **NEVER leak:** Koi feature NEVER list chhue → feature kill.

### 1.8 Time-box
- **Pilot window:** 30 din (K-1 gate) — uske andar booked appointments ka proof chahiye.
- **Activation target:** Clinic signup ke **14 din** ke andar live (onboarding playbook; **INTERNAL TARGET** — playbook abhi NOT PROVEN hai, pehla asli clinic hi test hoga).
- **Build stages (Quality OS):** Stage 0 Product Lock (ye kagaz) → 1 Brand Lock → 2 Phase 1 Build (62) → 3 Independent Check + User-Test → 4 Canary (1 clinic) → 5 Launch → 6 Operate → 7 Phase 2/3. Har stage ka entry/exit gate Quality OS §1.2 me hai. **Build ke din gin kar koi vaada nahi** — gate pass hona hi time-box hai; shortcut nahi.

---

## 2. BRAND PICKS (delegated 2026-12-04 — founder badal sakta hai)

| Pick | Chuna gaya | Status |
|---|---|---|
| **Naam** | **Dentuno** (5 options me se best; exact-name company/trademark web search me nahi mila; padosi: DentoNovo, Dento365, DentSync) | **RISKY (mild) — jaan-bujhkar accept** (founder delegation 2026-12-04; checks: NAME_REGISTRY_CHECKS_2026-12-04.md). dentuno.com **TAKEN** (2017, GoDaddy, exp Sep 2027); dentuno.in/.io/.co **available** (who.is 2026-12-04). IP India official trademark search **UNVERIFIED** (portal OTP maangta hai) — lawyer/agent se search + filing **launch gate** hai (Stage 5 se pehle lazmi; blocking mark mila to naam badlega). Handles (@dentuno) claim-time par confirm honge. Backup: Zyvera (kamzor — India TM App. 7002096 Class 21 + US healthcare namesake); Dentova/Vexora/Zylio **FAIL** |
| **Logo** | **L1 Molar Mark** — teal tile par safed geometric molar + wordmark (3 directions me se; Shivaaye trishul copy nahi) | Founder review par badla ja sakta hai (L2 Cusp Arc / L3 Wordmark board par hain) |
| **Accent rang** | **Deep teal #0B6E79** (contrast ≈5.4:1, Mono Clinical me pehle se proven) — ek-accent rule: logo + CTA + charts sab yahi | Recommended of 3 (navy-only / forest green #0E5E4A backup) |
| **Design** | **Mono Clinical + Dynamic layer** — mono shell (bg #FAFAFA, safed cards, kaale primary buttons) + clinical trust layer (navy/teal sirf jahan earned: patient page, doctor view, safety states — rang hamesha shabd+icon ke saath, akela kabhi nahi); motion: press scale 0.98, toggle 220ms, Leak Meter count-up ≤700ms; glass/command-bar sirf Super Admin par | Design spec + 7 screens + brand board taiyaar (03_WORKFLOW/DESIGN_PHASE1_VISUALS_2026-12-03.md) |

**Banned words (har client-facing text me):** free (→ "14-din Trial — bina card, bina charge"), painless, best, 100%, guaranteed, discount, sasta.

---

## 3. BAKI FOUNDER FAISLE (Master §12) — sab PROPOSED, decided NAHI

| # | Faisla | Muse ki salah | Ek line kyun |
|---|---|---|---|
| 1 | Worldwide pricing A/B/C | **C hybrid** (India service + global lite ₹999/$29 test) | India me paisa service me hai, bahar software scale karega; A = MolarPlus se ladna, bewakoofi |
| 2 | Voice receptionist paid pilot | **Haan, test number par chhota pilot** (Dograh ya Pipecat+Sarvam) — clinic number par nahi | Missed call = gaya patient; par Hindi accuracy pehle 20 asli calls se prove hogi (K-2) |
| 3 | Membership + EMI Phase 2 me pehle? | **Haan, Phase 2 ke pehle features** — lawyer check ke baad hi | Har mahine pakki income + bade treatment kishto me bikenge; India me koi PMS nahi deta |
| 4 | CA + lawyer engagement | **Launch se pehle mandatory** — fees pehle quote me (abhi UNVERIFIED) | GST/DPDP/DCI — kagaz taiyaar rakhna hi bachaav hai |
| 5 | Meta App Review apply | **Jaldi apply karo** (Advanced Access: whatsapp_business_messaging + management) | Approval ka time UNVERIFIED hai — yahi sabse bada blocker hai, ghadi abhi se chalegi |
| 6 | AI-disclosure policy (M-96) — client ko batayein ki AI use hua? | **Founder ka policy faisla** — Muse policy invent nahi karega | Ye bharose ka sawal hai, technique ka nahi |
| 7 | Liability cap (M-97) — client contract me zimmedari ki hadd | **ClothLab wala 10× pattern** (cleaning charge ka 10 guna) dental par adapt karo, lawyer se pakka karke | Bina hadd ke ek galti poora business kha sakti hai |

---

## 4. STAGE 1 → 2 ENTRY CHECKLIST (haan ke turant baad kya hoga)

1. **Naam registry checks — HO GAYE (2026-12-04):** Dentuno RISKY-mild accept (dentuno.com taken; .in/.io/.co available) → Brand Lock (Stage 1 exit) delegated picks par. **Lawyer se IP India official trademark search (classes 9/42/44) = Stage 5 launch gate** — blocking mark mila to naam badlega, launch nahi hoga. Domain register (dentuno.in + .io, founder payment step) + handles claim brand setup me.
2. **Master File decision log update** — sirf haan ke baad (abhi untouched).
3. **Fresh build chat** (token rules: ye chat lambi hai; build nayi chat me shuru hoga, is file + Master File + Architecture blueprint ke saath).
4. **Lane A — Foundation pehle:** schema (clinic_id+branch_id har table) → auth fail-closed (Supabase Auth verdict; hand-roll banned) → **2-clinic isolation test** → toggle engine (`featureOn(id, ctx)`, decision order: kill → NEVER → entitlement → clinic → branch → ring → default).
5. **Lane B — Clinic core:** patients, chart, treatment plan, billing/UPI QR, lab, X-ray vault.
6. **Lane C — Patient contact:** booking (chair+duration aware, atomic race guard), reminders chain, recall, waitlist auto-fill, WhatsApp bot 6 flows.
7. **Lane D — Platform:** Super Admin (patient medical data kabhi nahi), Leak Meter, morning huddle, onboarding/migration pipeline (dedupe report + clinic sign-off gate).
8. **Har feature par:** alert card → build → toggle 8-test matrix → 12-point checklist → Guardian verdict. Single-deployer rule. Builder khud sign nahi karega (NC-1).
9. **Stage 3 gate:** independent checker + 9 user personas user-test + multi-device 360–1920 screenshots (build-time; design phase me VM par screenshot tooling nahi tha — ye kami wahan poori hogi).
10. **Stage 4 canary:** 1 pilot clinic, 30-din K-1 gate. PASS → Stage 5 launch (staged flags, rollback taiyaar, status page live).

**Launch blockers pehle se likhe hain (Registry):** Super Admin 2FA (M-60), CSRF (M-70), OTP-in-response leak rule (M-52), user-enumeration rule (M-54), pagination limits (M-66), circuit breaker (M-75), RLS regression gate (M-131), WhatsApp number-ban guard (M-126), trial farming guard — phone-OTP uniqueness + trial message cap (M-119, Build+Launch), fake booking caps — per-number daily cap + OTP cost cap (M-120, Build+Launch; Architecture §4 filter hai, sankhya build me tay hogi).
**Build se PEHLE ka ek likhit faisla (M-141):** Session storage raasta (Supabase SSR cookie/httpOnly vs JS client token) — Lane A auth se pehle likhit me tay hoga, warna rule kagaz par aur code ulta chalega (M-55 se juda).

---

## 5. NEVER LIST (lock ka hissa — kabhi nahi tooti)

AI X-ray diagnosis · smile preview/before-after marketing · per-lead/per-patient fee · discount inducements · school-camp funnel · US insurance verification · review gating · referral rewards · loyalty points · general-purpose WhatsApp AI (+91 par Meta rule, 15 Jan 2026 se) · unofficial WhatsApp · AI aligner judgement · 0% financing traps · fake claims. **Flat-fee only.** WhatsApp sirf official Meta Cloud API; har clinic ka apna number (founder ka number [founder number redacted] sirf test/agency).

---

## 6. SOURCES (har daava yahan se)

- `MASTER_FILE_DENTAL_OS_2026-12-03.md` — §12 pending decisions, §4.4 launch gates, counts (35 depts / 95 roles / 142 registry / 113 features), audit PASS 2026-12-03
- `01_START_HERE/PRODUCT_SUMMARY_2026-12-02.md` — product definition, Raasta A/B/C, pricing decided-not-proven, voice tools GitHub-verified
- `02_RESEARCH/WORLDWIDE_STARTUP_MODEL_2026-12-02.md` — form factor, pricing A/B/C, launch sequence, economics, 12-item UNVERIFIED register
- `03_WORKFLOW/QUALITY_OPERATING_SYSTEM_2026-12-03.md` — 8 stages, K-1…K-4, Guardian/DA powers
- `~/workspace/website-development-system/FULL_ROUTE_WORKFLOW.md` — Product Lock template (Track A/B)
- `03_WORKFLOW/ARCHITECTURE_WORKFLOW_ALGORITHMS_2026-12-03.md` — Option 1 design, 14 algorithms (checker PASS)
- `03_WORKFLOW/SECURITY_40_CROSSCHECK_2026-12-03.md` + DA attack — launch blockers M-52…M-142
- Pricing file: `~/workspace/dentist-os-work/PRICING_AND_JAIPUR_SELL_PLAN.md` (2026-11-29)

**Honest status:** Ye DRAFT hai. Build nahi shuru hua. Skills DESIGNED hain, PROVEN nahi. Personas proto hain (pilot interviews baki). Hindi voice UNVERIFIED (20-call test baki). Meta approval time UNVERIFIED. Naam UNVERIFIED (registry team chal rahi hai). Founder ki haan ke baad hi Stage 1→2 chalega.
