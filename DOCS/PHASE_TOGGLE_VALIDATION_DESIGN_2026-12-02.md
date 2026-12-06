# Phase 1/2/3 + ON/OFF Toggle + Validation — Product Design (2026-12-02 night)

**Founder order (2026-12-02 night):** Complete product Phase 1 / Phase 2 / Phase 3 me banega. Har feature par ON/OFF toggle hoga. OFF ho ya ON — error kabhi nahi aana chahiye, sab aligned rahe. Saare features teeno phases me milakar included honge. Har feature ki deep research + validation hogi. List banao — kya-kya kar sakte hain.
**Status:** Design + lists only. Kuch build nahi hua. Master map par independent checker verdict **PASS-WITH-FIXES** aa chuka hai (2026-12-02 night); corrected counts (**213 rows / ~202 products / 122 catalogue rows / 113 unique features / 54 HAVE**) is file me update ho chuke hain — neeche ki ginati checker-verified hai. Research ki direction nahi badli.
**Do pending founder faisle (is file me decide nahi kiye gaye):** (1) Super Admin Option 1/2/3 (ek database / har clinic ka apna / dono), (2) Pehle Jaipur service lead kare ya worldwide self-serve listing lead kare (founder addition 2026-12-02 night: product startup-style worldwide listed hoga, dentist pay karke use karega — ye Jaipur full-provide service ke saath-saath chalega). Toggle design dono raasto par chalega, isliye design ruka nahi hai.

---

## 0. Ek line me samjho

Socho clinic ka system ek **bijli ke switch-board** jaisa hai. Har feature ek switch hai. Switch OFF karne se taar nahi kat-ti, sirf light band hoti hai — samaan (data) waisa ka waisa rehta hai. Switch ON karne se light jal jati hai, koi tod-phod nahi. Aur kuch switches par **taala** laga hai (NEVER wale) — wo switch board par hain hi nahi, koi ON kar hi nahi sakta.

Shivaaye me ye switch-board **pehle se bana hai** (`site/src/lib/features.js` — founder order 2026-12-02 night par hi bana tha): ek registry (list) jisme har feature ka naam, default ON/OFF, aur kaun si table usse band hai — sab likha hai. Product me wahi board bada hoga: Super Admin ka master switch upar judega, har clinic ka apna board hoga.

---

## 1. Phase 1 / Phase 2 / Phase 3 — har feature ek phase me

**Ginati ka hisaab (master map se, checker-verified 2026-12-02):** Master map catalogue me **122 rows / 113 unique features** hain (122 − 9 cross-reference/duplicates: A18=D3, A13=D1, A15=D4, I1=A9+A10, A27=B11, J5=A6/E9, J6=E1, F8=C10/C11, H3=D5). Unme se:
- **Phase 1: 62** (57 unique Core OS features + 5 product-layer — product-layer catalogue ke bahar hai). Shivaaye ke **54 HAVE** (file-reported, checker recount) iski neev hain. Note: A16 (voice-to-note) aur C13 (follow-up dashboard) bhi HAVE hain aur Phase 1 me Core ke saath chalte hain; checker ki ranges-based 57 wali ginati me ye do rows alag se shamil nahi hain — ginati conservative 57 rakhi gayi hai (master §4.1 me bhi yahi note hai).
- **Phase 2: 19 work-items** (gap ke 15 BUILDABLE + 4 naye: C7 brain, C13 automation, C17 caller-pehchan free, F12 website builder). Ye 19 items 22 catalogue features ko cover karte hain (C9+C12, A13+A14+D2, H1+H2, J1+J3+J4 grouped hain — neeche ki table me grouping saaf hai).
- **Phase 3: 7 Paid** (A17, C4, C5, E5, E6, J2, C18 OTP — jinme se OTP aur Meta send Phase 1 me hi *activate* honge kyunki bina inke Phase 1 live nahi hoga; neeche saaf likha hai)
- **NEVER: 12** (kabhi nahi, koi phase nahi)
- **N/A / clinic khud lega: 6** (US insurance A24/E11, US human answering C14, hardware D7/I6, US staffing marketplace G12) — ye software feature hi nahi hain, isliye phase me nahi hain
- **Agency services: 8** (F4 SEO, F5 Ads, F6 Website, G11 Compliance pack, G13 CA partner, I2 Lab CAD partner, I4 Buying group idea, E5 ka partner hissa) — ye software toggle nahi, humari service hai; phase ke saath kab offer hogi wo neeche diya hai
- **Kul hisaab:** Catalogue ke 113 unique features me se Phase 1 OS 57 + Phase 2 scope 22 + Paid 7 + NEVER 12 + N/A 6 + Agency 7 naye (E5 Paid ke saath shared) = 111; bache I3 (supplies tracker — Phase 2 candidate, abhi bucket nahi) aur I5 (integrations — E9 Tally CSV ka hi roop, Phase 1 me E9 ke saath chalta hai) = 113 ✓. C13 ek hi catalogue row hai jiska dashboard hissa Phase 1 me aur automation hissa Phase 2 me hai (do baar nahi gina gaya).

### Phase 1 — Sellable Pilot (Jaipur ki 1-2 chair clinic Day 1 se chala sake + worldwide listing se signup ho sake)
**Matlab:** Clinic subah khule, patient aaye, booking ho, ilaaj ho, bill bane, paisa mile, reminder jaye — ye poora din bina ruke chale. Saath me product duniya ke liye list ho (website/app page par signup + pay), taaki Jaipur ke bahar ka dentist bhi khud jud sake.

| Group | Features (master map ID) | Kyun Phase 1 |
|---|---|---|
| Patient file + chart | A1 records, A2 FDI chart, A3 perio chart, A4 plan+estimate, A5 calendar, A7 e-Rx, A8 Rx safety, A16 voice-to-note, A20 offline+sync, A21 export, A22 roles+audit | Roz ka kaam; bina iske clinic kagaz par rahegi |
| Booking + portal | B1 online booking, B2 booking link/widget (Raasta A), B3 waitlist, B4 portal, B5 intake/consent, B6 family, B7 smart slots, B8 no-show score, B10 journey, B11 QR check-in, A27 kiosk-QR | Chair bharna = paisa; Raasta A se purani website wala doctor bhi Day 1 jud jata hai |
| WhatsApp + reviews | C1 reminders, C2 recall, C3 missed-call rescue, C6 scoped bot, C8 broadcast, C10 review requests, C11 review replies, C13 follow-up dashboard | Yehi humari service ka dil hai (recall/reminder se booking = pilot ka pass/fail) |
| Clinical record | A9 lab tracker, A10 lab thread, A11 X-ray vault, A12 photo timeline, D8 symptom guide, D10 care cards | Ilaaj ka record; photo sirf record, marketing kabhi nahi |
| Paisa | A6 billing/GST, E1 UPI QR+pay-links, E2 packages, E7 expenses, E9 Tally CSV, E10 chair P&L, J5 GST, J6 UPI-first | Paisa chair par mile, hisaab saaf rahe |
| Growth basic | F1 GBP tab, F3 social calendar, F7 referral tracking, F9 book links, A25 morning huddle, A26 controlling dashboard | Naya patient aane ka raasta Day 1 se |
| Operations | G1 sterilization, G2 BMW, G3 checklist, G4 equipment, G5 licences, G6 attendance, G7 roster, G8 inventory, G9 DPDP, G10 analytics | Clinic band na ho (licence/waste), NABH-ready record |
| India base | J7 Hindi parity, J8 WhatsApp-first | Jaipur ke liye Hindi lazmi; worldwide ke liye English default + Hindi |
| Product layer (5) | Super Admin panel (basic), multi-tenant isolation, 5 roles, Phase-1 onboarding (Muse-assisted), Raasta A default | Bina iske ek se zyada clinic nahi chalegi; worldwide listing bhi isi par khadi hai |
| **Activation (feature nahi, live karna hai)** | **Meta WhatsApp send live, real OTP SMS, Supabase connect, Razorpay manual UPI pilot** | Code-ready hai par live nahi — Phase 1 "live" tabhi bolega jab ye chaaro chal jayein. OTP/Meta ka kharcha Paid list me hai par activation Phase 1 me hi hoga |

**Phase 1 ka toggle default:** Saare Core features ON (Shivaaye pattern: "jo pehle se tha = ON"). Integrations (Razorpay, Meta, SMS, telephony, social auto-post) OFF — clinic keys bhare tabhi ON honge (Shivaaye `INTEGRATION_DEFS` pattern, sab default OFF).

### Phase 2 — Growth (clinic badhe, paisa badhe — sab free code)
| # | Feature (ID) | Paisa asar | Dependency (pehle kya chahiye) |
|---|---|---|---|
| 1 | Membership / annual care plan (E3) | Pakki monthly income — sabse bada | Billing (P1) + packages (P1); lawyer check terms par |
| 2 | EMI instalments + auto pay-links (E4) | Bada ilaaj rukta nahi | Billing + UPI (P1) |
| 3 | WhatsApp brain hybrid — rules + LLM (C7) | Raat ko bhi booking, staff ka time bache | Bot (P1) + Meta live (P1 activation) |
| 4 | Unscheduled-treatment auto follow-up 3/10/30 din (C13 automation) | Sooye hue plans se booking | Dashboard (P1) + Meta live |
| 5 | Aligner tracking — tray + photo check-in (D5/H3) | Aligner case = bada ticket | Photo timeline (P1); AI judgement kabhi nahi |
| 6 | Teleconsult follow-ups (H1/H2) | Chair time bache | Doctor haan + lawyer check pehle |
| 7 | Team inbox (C9/C12) | Reception+doctor ek inbox | Meta live |
| 8 | Caller WhatsApp-pehchan (C17 — C4 free version) | Number se patient card | Patient records (P1); telephony bina |
| 9 | DICOM viewer (A13/D1) + X-ray organizer (A14/D2) | CBCT/RVG clinic ke liye zaroori | X-ray vault (P1) |
| 10 | Voice perio charting (A15/D4) | Doctor ka time bache | Perio chart (P1) + **Hindi accuracy test gate** |
| 11 | ABHA M1 (J1) + HFR/HPR guide (J3) + Ayushman tagging (J4) | Sarkari scheme se judna | Certification process (NHA) |
| 12 | Expense photo → category (E8) | Hisab asaan | Expenses (P1) |
| 13 | Social/GBP auto-posting (F2) | Staff ka time bache | Meta app approvals |
| 14 | Patient education library Hindi (D9) | Case acceptance badhe | Doctor-approved content |
| 15 | Multi-branch UI (A23) | 2+ jagah wale group | Structure P1 me ready; UI yahan |
| 16 | Website self-serve builder (F12) | Worldwide signup asaan | Onboarding P1 + templates |
| 17 | WhatsApp Embedded Signup (self-serve connect) | Bina humare setup ke clinic jude | **Meta Advanced Access approval (UNVERIFIED time)** |

### Phase 3 — Advanced / Paid (kharcha lagega, clinic ko pehle se saaf)
| # | Feature (ID) | Kharcha (master §5 se) | Gate (kab ON hoga) |
|---|---|---|---|
| 1 | AI voice receptionist Hindi (C5) | ₹4–6/min + telephony (Plivo ₹0.38/min + ₹200/mo) | 20 asli Hindi calls par accuracy test pass |
| 2 | Ambient AI scribe (A17) | LLM per-note cost | Recording consent + doctor sign-off flow |
| 3 | Caller-ID pop-up VoIP (C4 full) | Telephony per-month | Clinic virtual number le |
| 4 | Razorpay live cards/EMI (E6) | ~2% + GST/txn | Clinic KYC (clinic ke naam) |
| 5 | NBFC financing partner (E5) | Partner terms (Bajaj) | Written terms; commission kabhi nahi |
| 6 | ABDM M2/M3 gateway (J2) | Certification/gateway fees | M1 ke baad |
| 7 | Real OTP SMS (C18 — activation P1 me, kharcha yahan gina) | Per-SMS | Phase 1 live ke liye lazmi |

### NEVER — koi phase nahi, koi toggle nahi (12)
AI X-ray diagnosis (A18/D3) · Before-after/smile preview (A19/F11) · Per-lead/per-patient/per-member fee (E11/E13/G14/B9) · Discount inducements · Review gating · Referral rewards/loyalty points · School camps funnel (F10) · General-purpose AI on WhatsApp (C15, Meta §4.7 ban 15 Jan 2026) · Unofficial WhatsApp (C16) · AI aligner judgement (D6) · Deferred-interest "0%" traps (E12) · Fake reviews/superlative claims.
**Rule:** Ye features toggle registry me **honge hi nahi**. Jo cheez list me nahi hai, use koi ON kar hi nahi sakta — yahi sabse mazboot taala hai.

### Agency services (software nahi — kab offer hogi)
- **Phase 1 ke saath:** GBP management, Review Desk, weekly report (Tier 1 ₹7,999) — pilot se hi.
- **Phase 2 ke saath:** Local SEO + content pack (Tier 2 ₹12,999), website rebuild audit ke baad (₹9,999–14,999).
- **Phase 3 ke saath:** Ads management flat-fee (Tier 3 ₹19,999), NABH/DPDP compliance pack, CA partner (Tally CSV ready hai).
- **Kabhi nahi:** Lab chalana, supplies bechna, loan dena, per-lead marketing — partner/referral bhi commission bina.

---

## 2. Toggle System Design (switch-board ka poora naksha)

### 2.1 Chaar tarah ke switch (sabko ek mat samjho — research ki sabse badi seekh)
Duniya bhar ki multi-tenant SaaS research (2026-12-02 check) ek hi baat kehti hai: **release flag, entitlement, kill switch aur clinic toggle alag-alag cheezein hain** — inhe ek hi boolean me milana hi gadbad ki jad hai.
1. **Kill Switch (master taala)** — "Sabke liye abhi band karo." Sirf Super Admin (hum) chalaye. Har risky integration par hamesha rahega. Seconds me kaam kare, bina naya code bheje.
2. **Entitlement (plan ka haq)** — "Is clinic ne iske liye paisa diya hai kya?" Ye billing se aata hai (Pilot/Tier1/2/3), toggle se nahi. Flag ON ho par plan me na ho → feature "locked" dikhega (upsell page), error nahi.
3. **Clinic Toggle (dukaan ka switch)** — "Meri clinic me ye chalega ya nahi?" Clinic Admin apne haq (entitlement) ke andar ON/OFF kare. Shivaaye ka `features.js` registry yahi hai.
4. **Release Flag (naya kaam pehle dost clinic par)** — Naya feature pehle 1 pilot clinic par, phir dheere-dheere sab par. Ye asthai hai — kaam stable hote hi hata diya jata hai (owner + remove-by date lazmi, warna flag kabristan ban jata hai).

### 2.2 Switch kahan rakha jayega (dono Raasto par chalega)
- **Raasta 1 (ek database):** Do nayi tables — `feature_flags` (har switch ki list: key, kind, default, owner, remove_by) aur `flag_overrides` (kis clinic ke liye kya set hai, kisne set kiya, kab, kyun). Har row par `clinic_id`. Database lock (RLS) wahi purana: clinic dusri clinic ka switch dekh hi nahi sakti.
- **Raasta 2 (har clinic ka apna database):** Wahi JSON shape clinic ke apne `site_settings` me key `'features'` par (Shivaaye pattern: `site_settings` key/value jsonb, keys `'settings'/'treatment_overrides'/'blog_overrides'` — `'features'` usi me judega). Super Admin ko total numbers ke liye har clinic se sirf switch-status mangna padega (patient data nahi).
- **Dono me common:** Code sirf ek sawaal puchega — `featureOn('bot', {clinicId, branchId, role})` — jawab andar se aayega. Kal ko bahar ka flag-tool lagana pade to code nahi badlega (OpenFeature standard ka yahi matlab hai — CNCF project, vendor-neutral API; abhi hum apna hi rakhenge, tool STUDY-ONLY hai, neeche dekho).

### 2.3 Faisla ka order (takraav ho to kaun jeetega — hamesha yahi order)
1. **Kill switch ON hai?** → Sabke liye OFF. Baat khatam.
2. **NEVER hai?** → Switch hai hi nahi, hamesha OFF.
3. **Plan me haq hai?** → Nahi hai to OFF (locked dikhega).
4. **Clinic ne khud set kiya hai?** → Wahi chalega.
5. **Branch ne set kiya hai?** → Branch wala chalega (clinic wale ke andar).
6. **Release ring (naya feature dheere-dheere)?** → Clinic ke naam ke hash se tay hoga — wahi clinic har baar wahi jawab payegi, 10% se 25% badhane par pehle wale bane rahenge (random kabhi nahi).
7. **Default** → Registry wala default (purane features ON, naye integrations OFF — Shivaaye pattern).
**Role kabhi switch ko ulta nahi karega:** Role sirf *kam* kar sakta hai (reception ko Money tab nahi dikhega chahe clinic toggle ON ho). Role ON/OFF ka faisla nahi karta — ye Shivaaye ke data-layer guard (`roleAllowed` + `refuseFeature`) ka hi aage ka roop hai.

### 2.4 Kaun kya toggle karega
| Switch | Super Admin (hum) | Clinic Admin | Doctor | Reception | Patient |
|---|---|---|---|---|---|
| Kill switch (global) | ✅ Sirf hum | ❌ | ❌ | ❌ | ❌ |
| Plan entitlement | Billing se automatic | ❌ (plan kharide to badlega) | ❌ | ❌ | ❌ |
| Clinic feature toggle | Support-enter par (audit ke saath) | ✅ Apni clinic | ❌ | ❌ | ❌ |
| Branch toggle | Support-enter par | ✅ Apni branches | ❌ | ❌ | ❌ |
| Integration keys (Meta/Razorpay/SMS) | Guide karega, key nahi rakhega | ✅ Apni keys (secret kabhi humare paas nahi) | ❌ | ❌ | ❌ |
| Treatment ON/OFF (website par dikhe ya na) | ❌ | ✅ (Shivaaye pattern) | ❌ | ❌ | ❌ |
| NEVER features | ❌ Koi nahi — switch hai hi nahi | ❌ | ❌ | ❌ | ❌ |

### 2.5 Dependency rules (ek switch dusre par tika hai to kya hoga)
Har feature ke saath likha rahega: "ye kis par tika hai". Tika hua switch OFF ho to dependent feature **error nahi dega, ruk jayega** aur saaf bolega kyun ruka hai.
| Agar ye OFF ho… | To ye rukega (error nahi) | Data ka kya hoga |
|---|---|---|
| WhatsApp Meta integration | Bot, reminders send, recall send, broadcast, team inbox — sab queue me rukenge | Queue waisi ki waisi rahegi (PENDING_META pattern); ON hote hi wahi se chalegi |
| Automation (message_queue) | Reminder/recall/broadcast queue banna band | Purani queue dikhti rahegi, nayi nahi banegi |
| Bot | Sirf bot jawab band; booking/reminder chalte rahenge | Purani chats dikhengi, nayi nahi banegi |
| Booking | Website/portal/QR se nayi booking band; purani bookings dikhengi | Booking page par "clinic se sampark karein + number" — 404 kabhi nahi |
| Billing | Naya bill nahi banega; purane bills dikhenge + export hoga | Paisa data kabhi delete nahi |
| Membership | Naya plan nahi bikega; purane members ka balance dikhega | Member ka paisa/data surakshit rahega |
| Portal | Patient login band; clinic ka kaam chalta rahega | Patient data clinic ke paas rahega |
| Razorpay integration | Card payment band; UPI QR chalta rahega | — |
| Teleconsult | Video link nahi banega | Purani consult notes dikhengi |
| Koi bhi feature | Uska Admin tab gayab, uski entity par naya likhna band (data-layer guard) | **Padhna hamesha khula** (export/cleanup ke liye) |

### 2.6 OFF hone par kya dikhega (har jagah ek jaisa vyavhaar)
- **Admin me:** Tab hi nahi dikhega (khali page nahi, gayab tab — Shivaaye hard rule: "OFF renders nothing — no empty div, no dead link, no orphan CTA").
- **Website/Portal par:** Section gayab; purana link/QR khule to dostana page: "Ye seva abhi uplabdh nahi hai. Clinic se sampark karein: [number]." Error code kabhi nahi.
- **Data layer par:** Naya likhna mana hoga saaf jawab ke saath (`feature_off` + audit log — Shivaaye `refuseFeature` pattern). Padhna kabhi band nahi.
- **Automation me:** Message queue me nahi jayega; jo pehle se queue me hai wo ruka rahega, delete nahi hoga.
- **Reports me:** OFF feature ke purane numbers dikhenge (history mit-ti nahi), naye zero aayenge — report tootegi nahi.

### 2.7 ON hone par kya hoga
- Tables pehle se bani hongi (khali) — ON karne par koi tod-phod/migration error nahi.
- Jab tak clinic data na bhare, patient ko kuch nahi dikhega (Shivaaye pattern: "empty plans = no membership section anywhere").
- Defaults surakshit honge: naye integrations OFF se shuru, keys bharne + test pass hone par hi ON (Shivaaye Backend Connect pattern: badge "Keys saved" → test pass → "Connected ✓"; secret key panel khud reject karega).

### 2.8 Audit (har switch badlav ka record)
Har toggle change `audit_log` me jayega: kisne, kab, purana → naya, wajah (note). Super Admin ka support-enter bhi isi me. Bina log ke switch badalna = kabhi nahi. Ye DPDP + bharose dono ke liye hai.

### 2.9 Bahar ka tool lagega kya? (sach)
- **Abhi nahi.** Shivaaye ka apna registry pattern kaafi hai aur free hai. Product me wahi do tables (2.2) lagenge.
- **STUDY-ONLY:** Unleash (GitHub real page verified 2026-12-02: 14,354★, AGPL-3.0, 17,393 commits, 2014 se active) — licence AGPL hai (copyleft), isliye bina lawyer/licence review ke adopt nahi hoga. OpenFeature (CNCF standard API) ka *tareeka* apnayenge (ek `featureOn()` sawaal), tool nahi.

---

## 3. Error-Free Rules (15 hard rules — OFF ho ya ON, error kabhi nahi)

1. **OFF = data delete kabhi nahi.** Switch band karne se sirf dikhna/likhna rukta hai. Data, history, bills — sab rehta hai.
2. **Padhna kabhi band nahi.** OFF feature ka purana data staff dekh sakta hai, export kar sakta hai, saaf kar sakta hai. (Shivaaye rule: "Reads are never blocked.")
3. **Likhna data-layer par rukega, sirf button chhupane se nahi.** Button gayab hona kaafi nahi — andar se bhi mana hoga, saaf jawab + audit ke saath. (Shivaaye `refuseFeature`.)
4. **Core cheezein kabhi gated nahi hongi.** Patient, appointment, audit log — ye hamesha chalenge. (Shivaaye rule: core entities never gated.)
5. **Anjaan switch-id = surakshit jawab.** Registry me jo hai wahi sach hai; purani settings me pada anjaan naam ignore hoga (Shivaaye `loadFeatures` pattern — stale blob feature invent nahi kar sakta).
6. **Beach session me switch badle to kaam nahi tootega.** Jo form aadha bhara hai wo draft rahega; agla page naya jawab lega. Data gayab nahi hoga. (Research: mid-session flip test lazmi hai.)
7. **Switch ki jaankari na mile to bhi app chalega.** Last-known jawab + registry default chalega. Core features default ON, paid/risky default OFF — kabhi crash nahi. (Research: flag service down → safe default.)
8. **Dependency OFF = dependent ruka hua, toota hua nahi.** Saaf sandesh: "WhatsApp band hai isliye reminder ruka hai." Queue surakshit rahegi.
9. **Koi link/QR kabhi 404 nahi dega.** OFF feature ka purana link dostana page par jayega (clinic ka number ke saath).
10. **Role fail-closed hoga — fail-open kabhi nahi.** *Lesson (Shivaaye, 2026-11-30 independent check me pakda gaya): role fail-open bug tha — bina role wala session admin ban jata tha; fix hua, dobara kabhi nahi hoga.* Product rule: profile row nahi = koi access nahi (`staff_role()` null = deny — schema pehle se deny-by-default hai). Browser/session ke bharose role kabhi nahi, hamesha server par.
11. **NEVER ka switch hoga hi nahi.** Jo registry me nahi, wo ON ho hi nahi sakta — galti se bhi nahi.
12. **Plan ka haq aur switch alag rahenge.** Switch ON + plan me nahi = "locked" page (upgrade ka raasta), error nahi. Plan me hai + switch OFF = clinic ki marzi, hum zabardasti ON nahi karenge (kill switch sirf khatre par).
13. **Har switch ka malik + hatane ki tareekh.** Release flags asthai hain — stable hone ke 2-4 hafte me flag + purana code dono hatege. Bina malik wala switch nahi banega. (Research: flag debt sabse bada khatra hai.)
14. **Kill switch har risky integration par hamesha rahega aur test hota rahega.** Jo switch sirf emergency me use hota hai, use bina test ke bharosa nahi kar sakte.
15. **Ek clinic ka switch dusri clinic ko kabhi asar nahi karega.** Har nayi table/flag par 2-clinic isolation test lazmi (Clinic A ON, Clinic B OFF — B ko A ka kuch dikha to FAIL = launch nahi).

---

## 4. Validation System (har feature "ready" kab bolega)

### 4.1 Per-feature checklist (har feature par ye tick hoga, tabhi ready)
1. **Kaam karta hai** — main flow end-to-end (banana → dekhna → badalna → band karna)
2. **Toggle ON test** — feature chal raha hai, sahi data ban raha hai
3. **Toggle OFF test** — kuch dikh nahi raha, purana data dikh raha hai, naya likhna mana hai, link dostana page par hai
4. **Beach me flip test** — kaam ke beech OFF/ON karne par data nahi gaya, error nahi aaya
5. **Dependency test** — tika hua switch OFF karne par ye ruka (toota nahi), wapas ON par wahi se chala
6. **Role test** — patient/reception/doctor/admin/super — har ek ko wahi dikha jo dikhna chahiye, zyada kabhi nahi
7. **Hindi parity** — Hindi me wahi sab, aadha-adhura nahi; banned words (painless/best/100%/guaranteed/discount/free) kahin nahi
8. **DPDP test** — consent record, erasure (mitana), export — teeno chal rahe hain
9. **Khali haalat test** — bina data ke page saaf dikhta hai (toota nahi)
10. **Phone test** — 360px chhote phone se 1920px badi screen tak sahi (iPhone 15 Safari bar ke upar controls)
11. **Internet gaya test** — offline kaam + wapas aane par sync, data duplicate nahi
12. **Independent checker** — banane wala ≠ jaanchne wala (founder rule). Bina checker pass ke "ready" nahi.

### 4.2 Toggle test matrix (har feature par ye 8 test)
| Test | Kya check hoga |
|---|---|
| ON | Naya vyavhaar sahi hai |
| OFF | Purana vyavhaar waisa hi hai, naye feature ka nishan kahin nahi (UI + API dono) |
| Mid-session flip | Aadhe kaam me switch badla — data safe, error nahi |
| Flag-store down | Switch ki jaankari na mile — app safe default par chalti rahi |
| Data ON me bana, phir OFF | Purana data ab bhi khulta hai, purana raasta nahi tootta |
| Dependency OFF | Dependent ruka + saaf sandesh |
| Kill switch | Seconds me sabke liye band, bina naya code bheje |
| Clinic isolation | Clinic A ON / B OFF — dono ko apna-apna sahi jawab, ek dusre ka kuch nahi |
**Combination rule:** Saare switches ke saare combination (2^N) test nahi honge — sirf jo ek dusre ko chhoote hain unke jode test honge (pairwise). Baaki sab production wali haalat me test honge. (Research ka yahi tareeka hai.)

### 4.3 User-test roles (full deconstruction — har role ki nazar se)
| Role | Kya test karega |
|---|---|
| Patient | Booking, portal, WhatsApp jawab, link/QR, Hindi, phone par sab |
| Reception | Roz ka kaam tez hai ya nahi, galti par saaf sandesh, OFF feature par atka to nahi |
| Doctor | Chart/plan/Rx sahi, allergy alert, voice note approve flow |
| Clinic Admin | Toggle chalana, staff banana, billing, report — bina technical madad ke |
| Super Admin (hum) | Clinics list, paisa board, kill switch, support-enter audit, pause/export |
| Frontend developer | Har size par sahi, OFF par khali jagah/dead link nahi |
| Backend developer | Data-layer guard, RLS isolation, sync/outbox, audit |
| QA tester | Upar wala matrix har feature par, edge cases |
| Security | IDOR (dusri clinic ka data), role bypass, secret key leak — BugHunter skills sirf apne product par, defensive |
| SEO/Content | Website ke shabd, banned words, Hindi/English dono |
| Support | Clinic atke to hum kya dekhenge, audit log se jawab milega kya |
| Owner (founder) | Paisa board ek nazar me, kill rule numbers saaf |

### 4.4 Phase gates (agla phase kab khulega — kill rules ke saath)
- **Phase 1 gate (pilot pass):** 30 din me recall/reminder se **booked appointments aaye** (pricing file ka kill rule: na aaye to band/soch badlo). Saath me: Meta send live proven, OTP live, Supabase connect proven, 2-clinic isolation test pass, independent checker pass. **Bina iske Phase 2 ka vaada nahi hoga.**
- **Phase 2 gate:** Membership lene wale patients ki ginati + EMI se case acceptance badha ya nahi (numbers se, daave se nahi). Teleconsult lawyer check pass. Voice perio Hindi accuracy test pass.
- **Phase 3 gate:** Voice receptionist — 20 asli Hindi calls par booking success napna (master UNVERIFIED #33); scribe — doctor sign-off rate; har paid feature ka kharcha clinic ko pehle se saaf + pass-through bill me alag line.
- **Har phase par:** Bina verification "complete" nahi (founder CONFIRMATION RULE). Jo verify nahi hua wo saaf UNVERIFIED + verify step ke saath.

---

## 5. "Kya Kar Sakte Hain" — Final List

### 5.1 Kar sakte hain — free (sirf code, koi bahar ka kharcha nahi)
Phase 1 ke 62 + Phase 2 ke 19 = **81 features** (list Section 1 me). Inme Shivaaye ke **54 HAVE** (file-reported, checker recount) pehle se code me hain (live re-check + Meta/OTP/Supabase activation baki hai — ye activation hai, naya feature nahi). Naye banane wale free features: membership, EMI instalments, WhatsApp brain hybrid (LLM kharcha alag se neeche), aligner tracking, teleconsult workflow, DICOM viewer, voice perio, ABHA M1 (certification process ka samay lagega, paisa nahi), expense photo, team inbox, auto-posting (approvals lagege), X-ray organizer, education library, Ayushman tagging, HFR/HPR guide, multi-branch UI, website builder, Embedded Signup (approval lagega).

### 5.2 Kar sakte hain — paid (kharcha lagega, clinic ko pehle se saaf)
| Feature | Kharcha (2026-12-02 checks) | Kaun dega |
|---|---|---|
| WhatsApp messages (Meta direct) | Utility ₹0.115/msg, Marketing ₹0.8631/msg + GST; 1,000 service free/mo | Clinic (pass-through, bill me alag line) |
| WhatsApp bot brain (LLM) | ~₹0.30/reply; 300 chats/mo ≈ ₹859–1,352 all-in (model, Cybiqon 1 Nov 2026) | Clinic (pass-through) |
| AI voice receptionist | ₹4–6/min + telephony (Plivo ₹0.38/min + ₹200/mo) + STT/TTS | Clinic (add-on) |
| Ambient AI scribe | LLM per-note (vendor band: PatientSquare ₹1,299+/mo scribe) | Clinic (add-on) |
| Razorpay cards/EMI | ~2% + GST/txn; subscriptions +~0.99% | Clinic (apne collections par) |
| OTP SMS | Per-SMS (rate launch par confirm) | Clinic (pass-through) |
| Supabase (humara database, Raasta 1) | Free shuru; Pro $25/mo sab clinics milkar | Hum (product kharcha) |
| NBFC financing | Partner terms (Bajaj) — hum commission nahi lenge | Patient/partner ke beech |

### 5.3 Nahi kar sakte (law / technical — wajah + alternative ke saath)
| Nahi hoga | Kyun | Alternative jo hoga |
|---|---|---|
| AI X-ray diagnosis (12 NEVER me se) | Founder rule + India regulatory risk | Doctor khud dekhega; hum sirf vault + organizer denge. Pitch: "doctor khud dekhta hai, AI nahi" |
| Before-after / smile preview | DCI/NDC banned | Education content (bina patient photo) |
| Per-lead/per-patient fee | NDC/DCI/NMC flat-fee rule | Flat monthly tiers |
| Discount offers / review gating / referral inaam | Unethical inducement (DCI 8.1.2) | Neutral review mangna sabko; referral sirf tracking |
| Khula ChatGPT-style bot WhatsApp par | Meta §4.7 ban (15 Jan 2026) | Scoped bot (clinic ka kaam) + human handoff |
| Unofficial WhatsApp tool | Number ban | Official Meta Cloud API only |
| AI aligner judgement | Doctor ka faisla hai, AI ka nahi | Photo workflow, doctor review karega |
| US insurance billing/RCM | India me cash/UPI hai | UPI/EMI/membership (India version) |
| Loan dena / lab chalana / saman bechna | Hum software+service hain, bank/lab/supplier nahi | Partner onboarding help, commission bina |
| Hindi voice ka daava bina test ke | Accuracy UNVERIFIED hai | Pehle 20 calls ka test, phir daava |
| Self-serve WhatsApp ka vaada approval bina | Meta Advanced Access UNVERIFIED time | Phase 1 me "hum setup karte hain" saaf bolenge |

---

## 6. Coverage + Mistakes Check (is design ke liye)

**Coverage (plan ke 14 dimensions):** 1 Types ✅ (4 switch types + 3 phases) · 2 Roles ✅ (5 roles + 12 test roles) · 3 Pricing ✅ (paid list rates ke saath) · 4 Demand ⚠️ Partial (pilot proof baki — saaf likha) · 5 Competitors ✅ (master map se) · 6 Deliver tareeka ✅ (phases + onboarding) · 7 Tools verified ✅ (Shivaaye code khud padha; Unleash GitHub real page 14,354★ AGPL-3.0 STUDY-ONLY; OpenFeature CNCF standard) · 8 Legal ✅ (DCI/NDC/Meta §4.7/DPDP; final lawyer check launch se pehle baki) · 9 Risks ✅ (Section 3 ke 15 rules) · 10 Ulta case ✅ (5.3 cannot-do) · 11 Global benchmark ✅ (multi-tenant flag research 2026-12-02) · 12 Gaps ✅ (membership/voice/Hindi) · 13 Mistakes ✅ (neeche) · 14 Sources ✅ (har daava file/page + date).

**Possible mistakes is design me pehle se roki gayi:**
1. Switch aur plan ko ek samajhna → alag rakha (2.1).
2. Sirf button chhupana, andar se khula rehna → data-layer guard (Rule 3).
3. OFF par data ud jana → Rule 1+2.
4. Role fail-open dobara hona → Rule 10 (2026-11-30 lesson).
5. NEVER ko galti se toggle de dena → Rule 11 (registry me hi nahi).
6. Har combination test karne me phasna → pairwise rule (4.2).
7. Flag kabristan (purane switch pade rehna) → Rule 13 (malik + hatane ki tareekh).
8. Shivaaye ko product samajh lena → product alag build; Shivaaye pilot proof dega; chats alag rahengi.
9. Counts ko final bol dena checker bina → checker ho gaya (PASS-WITH-FIXES), counts corrected aur lock hain (213 / ~202 / 113 / 54 / 62-19-7-12) — is file ke upar saaf likha hai.
10. Worldwide listing ko Jaipur service se takrana → dono chalenge; kaun pehle lead karega ye founder faisla pending hai, design dono ko support karta hai (toggle + entitlement hi farak hai: Jaipur clinic ko service bundle, worldwide clinic ko self-serve plan).

*Sources: Master map + Super Admin design + Shivaaye `features.js`/`backend.js`/`Admin.jsx`/`supabase-schema.sql`/`ALGORITHMS.md` (code khud padha 2026-12-02), multi-tenant feature-flag research (dev.to/apbld/kihiujohn, Nov–Dec 2026), feature-flag testing guides (Stably/testline/yrkan, 2026), OpenFeature CNCF docs, Unleash GitHub real page (14,354★, AGPL-3.0, 2026-12-02). Vendor numbers vendor-reported hain. Design only — no build, no client contact.*


---

## ADDENDUM 2026-12-06 — 3-Tier Packaging (founder order 2026-12-06, ChatGPT re-audit points accepted)

*Tiering hai, cutting NAHI — founder ne saaf kaha. Koi feature hata nahi, koi phase chupke se badla nahi. Counts wahi: Phase 1=62, Phase 2=19, Phase 3=7, NEVER=12 (113 total). Pricing wahi DECIDED-NOT-PROVEN: Tier 1 ₹7,999 / Tier 2 ₹12,999 / Tier 3 ₹19,999 (GST extra).*

**Founder ke tier naam + andar kya (2026-12-06):**
- **Tier 1 — Core OS (₹7,999):** Website + Booking + Calendar + Patients + Billing + e-Rx + WhatsApp Reminders
- **Tier 2 — Growth OS (₹12,999):** Tier 1 + Review Engine + Recall/Reactivation + GBP + Blog/SEO + Patient Portal
- **Tier 3 — Full Clinic OS (₹19,999):** Tier 2 + Inventory + Lab/Aligner + EMI/Membership + Meta Ads/Comment-to-DM + Analytics

**Demo rule (founder 2026-12-06):** Demo me sab dikhega, pricing tier-wise hogi. Ye is file ke §2.1 entitlement model se milta hai — feature dikhega par plan me na ho to "locked" (upsell), error kabhi nahi.

### Mapping — founder Tier vs existing Phase (takraav saaf likha hai, chhupaya nahi)

| Founder Tier feature | Existing Phase (is file §1) | Sthiti |
|---|---|---|
| Website (booking link/QR/widget) | Phase 1 (B2 Raasta A) | ✅ milta hai |
| Booking + Calendar | Phase 1 (B1, A5) | ✅ milta hai |
| Patients (records) | Phase 1 (A1) | ✅ milta hai |
| Billing | Phase 1 (A6/E1) | ✅ milta hai |
| e-Rx | Phase 1 (A7) | ✅ milta hai |
| WhatsApp Reminders | Phase 1 (C1) | ✅ milta hai |
| Review Engine (requests+replies) | **Phase 1** (C10/C11) | ⚠️ **TAKRAAV** — founder Tier 2 me rakha, phase Phase 1 hai |
| Recall/Reactivation | **Phase 1** (C2, top-10) | ⚠️ **TAKRAAV** — Tier 2 vs Phase 1 |
| GBP (tab + management service) | Phase 1 (F1) + Tier-1 service | ⚠️ **TAKRAAV** — Tier 2 vs Phase 1 |
| Blog/SEO | Phase 2 service (Tier 2 ₹12,999) | ✅ milta hai |
| Patient Portal | **Phase 1** (B4/B6) | ⚠️ **TAKRAAV** — Tier 2 vs Phase 1 |
| Inventory | **Phase 1** (G8) | ⚠️ **TAKRAAV** — Tier 3 vs Phase 1 |
| Lab (tracker/thread) | **Phase 1** (A9/A10) | ⚠️ **TAKRAAV** — Tier 3 vs Phase 1 |
| Aligner tracking | Phase 2 (D5) | ⚠️ **TAKRAAV** — Tier 3 vs Phase 2 |
| EMI/Membership | Phase 2 (E3/E4) | ⚠️ **TAKRAAV** — Tier 3 vs Phase 2 |
| Meta Ads (management service) | Phase 3 service (Tier 3) | ✅ milta hai |
| Comment-to-DM | **113 catalogue me HAI HI NAHI** | 🆕 **NAYA** — founder decision chahiye (add karein? phase? Meta app-review/policy check) |
| Analytics | **Phase 1** (G10 + A26 dashboard) | ⚠️ **TAKRAAV** — Tier 3 vs Phase 1 |

**Founder decision needed (is addendum me decide NAHI kiya):** Upar ke 9 takraav par founder ko pick karna hai — (a) Phase waisa hi rahe, tier sirf *bechne* ka package ho (feature Phase 1 me bane, par Tier 2/3 plan me hi khule — entitlement se), ya (b) phase bhi tier ke hisaab se badle (build order badlega). Option (a) toggle/entitlement design se pehle se supported hai (§2.1: entitlement ≠ flag) aur pilot ke pass/fail (recall/reminder se booking) ko nahi todta — par final faisla founder ka hai. Master File §12 me item joda gaya hai.

**Sach:** Ye mapping kagaz par hai. Tier-wise pricing abhi bhi DECIDED-NOT-PROVEN hai — pilot ke haan/na se hi proven hogi. Comment-to-DM add hoga to counts badlenge (113 → 114) — wo badlav founder haan ke baad hi, is addendum me counts chhue nahi gaye.
