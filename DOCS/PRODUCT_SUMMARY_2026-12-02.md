# Dental OS Product — Summary (2026-12-02 night, is chat ka pehla kaam)

**Chat:** Dental OS Product (ye chat) — Shivaaye build chat d9a48f20 se ALAG. Chats mix nahi hongi (founder order).
**Pilot #1:** Shivaaye Dental Hospital, Mansarovar — **NOT a closed client** (founder correction 2026-12-02 voice call: "Shiva mera close client nahi hai"). Pilot-to-impress hai. Kuch purani files me "client CLOSED" likha hai — wo purana hai, ye correction final hai.
**Concept (founder words):** Ek complete Dental OS product — website + clinic OS + WhatsApp chatbot (apna brain, resources, human-like jawab, patient ko convert karne ki koshish) — aisa ki dentist ko kahin aur jaane ki zaroorat hi na pade. Website bhi hum hi bana ke denge.
**Addition (founder, 2026-12-02 night):** Multi-branch + Super Admin — hum product list karenge, clinics khud connect karke use karengi (self-serve). Poora design: `02_RESEARCH/SUPER_ADMIN_MULTI_BRANCH_DESIGN_2026-12-02.md`.

---

## 1. Product kya hoga (simple shabdon me)

Dentist ko 3 cheezein ek saath milegi, ek hi jagah se:

1. **Website** — clinic ki apni website, booking ke saath. Jiski website pehle se hai, uske liye neeche wala "existing-website" plan (Section 5).
2. **Clinic OS** — clinic chalane ka poora system: patient register, daant chart, treatment plan, billing, lab, X-ray vault, reminders, recall, reviews, reports. Doctor/reception phone-computer par chalaye.
3. **WhatsApp Bot (digital receptionist)** — clinic ke apne WhatsApp number par 24x7: enquiry ka jawab, booking, reminder, 6-month recall, review maangna. Sirf official Meta route. Kabhi diagnosis/price/dawa nahi.

Upar se **agency service** (hum chalate hain): Google Profile sambhalna, reviews, content, follow-up report. Software humara hathiyaar hai, product service hai — kyunki India me software ₹399/mo se milta hai (MolarPlus, verified 2026-12-02), sirf software bechne par paisa nahi banega.

**Jo kabhi nahi hoga:** AI X-ray diagnosis, before-after photos, per-patient fee, discount offers, fake reviews, unofficial WhatsApp tool. (DCI/NDC rules + founder rule.)

---

## 2. Kya READY hai (sach, file + live check se)

Source files (sab 2026-12-02 ko bane/padhe gaye):
- `~/workspace/shivaaye-dental/13_RESEARCH/41-global-dental-os-benchmark-2026-12-02.md` — US/Russia/EU/India benchmark
- `~/workspace/shivaaye-dental/13_RESEARCH/43-more-features-2026-12-02.md` — 40 features selection list
- `~/workspace/shivaaye-dental/13_RESEARCH/44-worldwide-dental-tools-2026-12-02.md` — 60+ tools landscape
- `~/workspace/shivaaye-dental/13_RESEARCH/45-gap-analysis-2026-12-02.md` — 82 capabilities: **56 HAVE, 15 BUILDABLE, 6 PAID, 5 NEVER**
- `~/workspace/shivaaye-dental/06_WORKFLOW/` — ALGORITHMS.md, WHATSAPP_BOT_STRUCTURE.md, ANALYTICS_PLAN.md, supabase-schema.sql, BACKEND_LAUNCH_RUNBOOK.md, bot-knowledge/ (5 files)
- `~/workspace/dentist-os-work/` — research 01-12, PRICING_AND_JAIPUR_SELL_PLAN.md, META_WHATSAPP_SETUP_GUIDE.md
- Shivaaye live build: https://[founder GitHub redacted].github.io/shivaaye-dental-site/ (36+ features reported live in Dentist OS chat; is chat me live re-check baki hai — bina check ke "live verified" nahi bolenge)

**Ready hai:**
- Clinic OS ke 56 features code me hain (gap analysis): patient records, FDI + perio chart, billing + GST + UPI QR, e-Rx + safety check, lab tracker + thread, X-ray vault, portal + family account, booking, reminders/recall/review/waitlist/missed-call queues, analytics, sterilization/BMW/licence/attendance/chair P&L, GBP tab, packages, voice-to-note, symptom guide, no-show score, smart slots.
- WhatsApp bot ka **structure + knowledge ready hai** (bot-knowledge files, banned answers, 6 flows). Bot engine + simulator hai.
- Backend ka **runbook + Supabase schema ready hai** (19 tables, RLS). Data abhi device-local hai; server connect baki hai.
- Pricing **decided hai** (proven nahi): Pilot ₹4,999/30 din (pehle 2 clinics), Tier1 ₹7,999/mo, Tier2 ₹12,999/mo, Tier3 ₹19,999/mo — sab full-bundle, GST extra, message/ad actuals alag. (PRICING file)

**Ready NAHI hai (saf bolna hai):**
- Real WhatsApp send — Meta Business + clinic number + template approval baki hai. Abhi messages queue me `PENDING_META` hain.
- Real OTP SMS, real Razorpay payment, Supabase live connect — baki hai.
- Membership/EMI auto pay-links, voice receptionist, ABHA M1 — buildable/paid list me hain, bane nahi hain.
- Multi-tenant (ek OS sab clinics ke liye) — abhi Shivaaye single-clinic build hai; product version ke liye tenant_id + RLS design karna hoga (Section 6).

---

## 3. Kya BANANA hai (gap analysis se, paisa impact ke order me)

**Buildable (free, sirf code) — top 5:**
1. **Membership / Annual care plan** — har mahine pakki income. US me Clerri (25,000+ dentists, vendor claim) ka proven model; India me koi dental PMS nahi deta.
2. **EMI / instalment plans with auto pay-links** — bada treatment kishto me bika, case acceptance badhega. UPI links se free.
3. **Aligner case tracking** — tray schedule + photo check-in.
4. **Teleconsult follow-ups** — Telemedicine Guidelines ke andar, doctor haan + lawyer check pehle.
5. **DICOM viewer, voice perio charting, ABHA M1, expense photo-category, team inbox** — medium effort.

**Paid (paisa lagega, founder haan lagegi):**
1. **AI voice receptionist (Hindi)** — missed call = gaya patient. India me Edesy ₹50,000 setup + ₹5,000/mo (vendor page, verified 2026-12-02) ya ₹4-6/min. Open-source route neeche Section 4 me hai.
2. Ambient AI scribe (baatcheet → SOAP note) — LLM API cost per note.
3. Razorpay live (~2%/txn), NBFC financing, caller-ID pop-up (telephony), real OTP SMS.

**Never (kabhi nahi):** AI X-ray diagnosis, before-after/smile preview, per-lead fee, discount offers, review gating, school camps funnel.

---

## 4. Research Task 1 — AI Voice Receptionist (open-source, GitHub real page verified 2026-12-02)

| Tool | Stars (verified) | Licence | Activity | Hindi / India | Verdict |
|---|---|---|---|---|---|
| **Pipecat** (pipecat-ai/pipecat) | **17,565★** | BSD-2-Clause | 16,201 commits, created 2023-12-27, active | Sarvam STT/TTS supported (Indian languages), Exotel/Plivo/Twilio serializers | **KEEP — framework.** Sabse bada community. Platform khud banana padega (telephony, dashboard). |
| **LiveKit Agents** (livekit/agents) | **15,442★** | Apache-2.0 (turn detector alag LiveKit Model License) | 4,612 commits, created 2023-10-19, active | Deepgram multi-language, telephony stack hai | **KEEP — framework.** WebRTC strong. Turn-detector licence dhyaan se padhna hoga. |
| **Dograh** (dograh-hq/dograh) | **6,313★** | BSD-2-Clause | 1,022 commits, created 2025-09-09, weekly releases | BYOK LLM/STT/TTS, Twilio/Vonage/Telnyx/Plivo/Vobiz/Asterisk | **KEEP — platform.** Visual builder hai, Vapi/Retell ka open-source jawab. Self-host Docker se. |
| **Bolna** (bolna-ai/bolna) | **839★** | MIT (core); hosted APIs/dashboard closed | 3,007 commits, created 2024-08-24 | India-first, 10+ Indian languages claim (vendor), Sarvam models | **STUDY.** Core open hai par asal dashboard band hai. Hosted rate $0.06/min (₹5.52) + telephony + platform fee (vendor docs, Nov 2026). |

**Paid compare (vendor pages, Nov-Dec 2026):**
- Edesy: ₹50,000 setup + ₹5,000/mo (Solo), ya ₹6/min pay-as-you-go, ₹4-5/min plans par. Hindi+English default.
- Vachanam: ₹2,000-7,000/mo range reported (third-party summary, vendor page se final confirm baki).
- India band: ₹4-6/min + GST, chhoti clinic ka all-in ₹2,000-10,000/mo (100-300 calls).

**Sach:** Open-source "free" nahi hai — telephony (Exotel/Plivo number + per-minute), STT/TTS/LLM API, aur server ka kharcha lagega hi. Fayda hai: vendor lock-in nahi, data apne paas (DPDP), per-minute platform fee nahi. Risk hai: ban/policy — telephony provider ke rules, call recording consent, DPDP (data India me rahe to behtar). **Recommendation (founder haan ke baad pilot):** Dograh (platform ready hai) ya Pipecat+Sarvam (Hindi ke liye sabse sahi) par ek chhota pilot — pehle test number par, clinic number par nahi. Edesy ko benchmark rakho, kharido mat abhi.

*Full verified report (telephony cost table, Hindi accuracy test plan, ban risk) — founder haan ke baad alag file me banega.*

---

## 5. Research Task 3 — Founder ka confusion: Existing-website wala doctor

**Founder ka sawal (yaad dilaya ja raha hai):** "Agar kisi doctor ki pehle se website bani hui hai aur hum OS service denge, to EMI/membership jaise features ke liye uski website bhi edit karni padegi — isme bahut saare flaws nikal sakte hain."

**Research ka jawab (NexHealth/Dentally/Open Dental ke asal tareeke, 2026-12-02 check):**

Duniya bhar me koi bhi bada system doctor ki purani website ko edit karke OS nahi chalata. Teen saaf raaste hain:

### Raasta A — Bina website-edit ke OS chalao (default, sabse safe)
- **Booking link:** Humari booking page ka ek link — Google Profile, Instagram bio, Justdial, WhatsApp, counter QR par lagta hai. Doctor ki website ko haath hi nahi lagta.
- **Widget embed (optional):** Agar doctor chahe to uski website par ek chhota "Book Appointment" button (NexHealth style pre-coded widget) — ek line code, purani site ka design nahi badalta. Vendor (jo site banata hai) se permission lekar hi.
- **EMI/Membership website par nahi hota:** Ye features **OS ke andar + patient portal + WhatsApp pay-link** par chalte hain. Patient ko bill/plan WhatsApp par jata hai, wahi se pay karta hai. Website par EMI page banane ki zaroorat hi nahi hai. Founder ka darr yahin khatam hota hai — website edit = zero.
- **Patient portal:** Alag link (portal.clinic-name ya humara subdomain) — reports, bills, next visit. Purani website se alag, koi takraav nahi.

**Fayda:** Flaws ka risk zero, vendor se ladai nahi, 1 din me live. **Nuksan:** Website aur OS ka look alag-alag lag sakta hai (par patient ko farak nahi padta — booking link clinic ke naam se khulta hai).

### Raasta B — Website rebuild offer karo (sirf jab audit bole)
Kab offer karein:
- Website hai hi nahi (Shivaaye jaisa case — Google par hai, website nahi) → nayi website hum banayenge (₹9,999-14,999 one-time, pricing file).
- Website hai par **tooti hui hai** (Anupama .in broken layout, SYC/Harman DNS dead — humare audited cases) → rebuild ka case banta hai, audit dikha kar.
- Website hai, chal rahi hai, vendor active hai → **rebuild mat becho.** Raasta A chalao. Rebuild bechna = vendor se takraav + doctor ka bharosa jayega.

### Raasta C — Existing vendor wale doctor ko handle karna
- **Pehle check karo:** Footer credit ("Design & Developed by..."), page source, Google Profile kis ke paas hai. (Dr Alice lesson: vendor "Eptins" active tha, isliye Client #1 se demote hua. Ye check har clinic par mandatory hai — PRE-CLAIM GATE.)
- **Vendor hai to:** Uske kaam ko duplicate mat karo. Gap offer karo — "aapki website waisi hi rahegi, hum sirf booking + reminder + recall + reviews chalate hain." Vendor ko dushman mat banao; doctor ko bolo vendor ko ek line code lagane ko (widget) — vendor ka kaam badhta nahi.
- **Vendor nahi hai / site tooti hai to:** Audit report do, phir rebuild ya fix ka price audit ke baad (pricing file ka rule: pehle audit, phir price).
- **Kabhi mat karo:** Bina permission website edit, vendor ki site par apna logo, doctor ke domain/hosting par kabza. Domain/hosting hamesha clinic ke naam.

**Ek line me:** OS website se alag chalta hai. EMI/membership OS + WhatsApp par hota hai, website par nahi. Isliye existing website wale doctor ke liye koi flaw nahi niklega — hum uski website ko chhoote hi nahi.

---

## 6. Research Task 2 + 4 — WhatsApp Brain + Product Packaging (summary, full report haan ke baad)

### WhatsApp bot ka "brain" (rule-based se aage)
- **Abhi hai:** Rule-based engine (bot.js) — sirf bot-knowledge files se jawab, banned-word guard, handover triggers. Safe hai, par "human-like" nahi hai.
- **Aage ka raasta (hybrid, sabse safe):** Pehle rules (booking, timing, address — pakke jawab), phir LLM sirf samjhane ke liye (patient ki baat ko sahi flow me le jana), har jawab banned-word + guardrail check se guzre. LLM kabhi diagnosis/price/dawa nahi bolega — ye system prompt + output filter dono se band hoga.
- **Cost (1 Nov 2026 worked example, Cybiqon):** 300 chats/mo par ~₹859-1,352/mo all-in (Meta fees + LLM tokens + server). Per AI reply ~₹0.30 (custom bot) vs Meta Business Agent ₹3.87-4.84/reply. Matlab LLM brain sasta hai — asal kharcha Meta message fees hai (utility ₹0.115, marketing ₹0.8631 + GST; pehle 1,000 service msgs free).
- **Meta rule (Jan 2026 se):** General-purpose AI assistant (ChatGPT-style khuli baat) WhatsApp Business par banned hai India me. Bot sirf clinic ke kaam tak seemit rahega, human route hamesha khula rahega. Humara design pehle se yahi hai.
- **Conversion flows:** Enquiry → general jaankari → booking offer → slot → confirm. Dard wala patient → same-day slot + call option. "Sochke batata hoon" wala → 3/10/30 din polite follow-up (unscheduled treatment). Ye flows WHATSAPP_BOT_STRUCTURE.md me ready hain.

### Product packaging (ek OS, sab clinics)
- **Multi-tenant design:** Ek hi system, har clinic ka data alag — Supabase me har table par `clinic_id`, Row Level Security (RLS) database level par rokta hai ki ek clinic dusri ka data dekhe (Supabase official docs, verified 2026-12-02). Shivaaye ka schema iski neev hai; product version me tenant_id har jagah lagega.
- **Pricing (decided, proven nahi):** Pilot ₹4,999/30 din → Tier1 ₹7,999 → Tier2 ₹12,999 → Tier3 ₹19,999. Market sach: MolarPlus ₹399-1,500/mo (software only), agencies ₹5,000-20,000/mo. Hum beech me hain — software + chalana (ops) dono. Pilot ke haan/na se hi proven hoga.
- **Onboarding flow (proposed):** Audit (1 page, free) → Pilot 30 din → Meta WhatsApp setup (clinic number) → data import (paper register se) → staff training (reception scripts) → weekly report (sent/delivered/replied/booked). Kill rule: 30 din me recall/reminder se booked appointments na aaye to band.

---

## 7. Coverage Checklist (COMPLETE-RESEARCH rule — tick karke dikhaya)

| # | Dimension | Status |
|---|---|---|
| 1 | Cheez kya hai + types/variants | ✅ Research/41,44 me hai; is summary me dobara saaf kiya |
| 2 | Kaun — customers/players/roles | ✅ 1-2 chair Jaipur clinics; players MolarPlus/Practo/US-Russia-EU list ready |
| 3 | Pricing/economics | ✅ MolarPlus ₹399 verified aaj; humara pricing decided; voice ₹4-6/min verified |
| 4 | Demand ka proof | ⚠️ Partial — MolarPlus 500+ clinics (vendor claim), US/Russia numbers reported; Jaipur pilot proof baki hai |
| 5 | Competitors har category alag | ✅ PMS / WhatsApp / AI / Imaging / Payments / Marketing — research/44 me alag-alag |
| 6 | Bechne/deliver ka tareeka | ✅ Pricing file ka sell playbook; existing-website plan is summary me naya |
| 7 | Tools/stack verified (GitHub real page) | ✅ Voice tools aaj real page se verified (stars/licence upar); Apexo/Open Dental research/41 me verified |
| 8 | Legal/rules official source se | ✅ DCI/NDC, DPDP (13 May 2027 duties), Meta WhatsApp policy — research files me; final lawyer check launch se pehle baki |
| 9 | Risks/failure reasons | ✅ Gap analysis + "founder bhool raha hai" list (research/44 Section 10) |
| 10 | Ulta case (why-not/missing/extra) | ✅ NEVER list + missing-buildable/paid alag; existing-website ulta case Section 5 |
| 11 | Global benchmark | ✅ US/Russia/EU/UK — research/41 |
| 12 | Gaps/opportunities | ✅ Membership, voice receptionist, Hindi voice — India me khali jagah |
| 13 | Possible mistakes list | ⚠️ Partial — bot banned answers + pre-claim gate hai; product-level mistake register haan ke baad banega |
| 14 | Har daave ka live source + date | ✅ Is summary ke naye daave aaj (2026-12-02) ke checks se hain; purane daave file + date ke saath hain. Jo verify nahi hua wo upar "baki hai" likha hai |

---

## 8. Agla step — founder ki haan chahiye

Is chat me aage ye hoga (haan ke baad):
1. Full research reports (4 files): Voice Receptionist deep-dive, WhatsApp Brain design, Existing-Website Playbook, Multi-tenant Packaging + Onboarding.
2. Product folder poora (START HERE, rules, mistakes, team, skills, workflow, status) — PROJECT FOLDER STANDARD se.
3. Independent checker se is summary ki jaanch (builder ≠ checker rule).

**Bina haan ke kuch build nahi hoga. Shivaaye ka kaam usi chat (d9a48f20) me rahega.**

*Sources: upar har section me file/page + date diya hai. Vendor numbers (Clerri 76%, MolarPlus 500+) vendor-reported hain — client ko quote karne se pehle verify karna.*
