# Dentuno — Complete Project Pack

**Published:** 7 December 2026 · **Purpose:** independent audit pack (founder shares this repo with ChatGPT) · **Status:** this repo is public for the audit and will be made private after it (founder decision).

> **Start here → [00_AIM_GOAL_AND_OPERATIONS.md](00_AIM_GOAL_AND_OPERATIONS.md)** — aim, goal, how it operates, roadmap, pricing, rules in one page.
> **Audit instructions → [CHATGPT_AUDIT_PROMPT.md](CHATGPT_AUDIT_PROMPT.md)** — paste into ChatGPT, then point it at this repo.

---

## What Dentuno is

**Dentuno is a worldwide dental clinic operating system (SaaS)** — one system that runs the whole clinic day: patient records, dental charting, treatment plans, appointments, billing, lab tracking, X-ray records, and patient communication over WhatsApp.

**Core value:** *"WhatsApp-first clinic OS, flat price, website badle bina"* — a WhatsApp-first clinic OS at a flat price, without changing the clinic's existing website.

**For whom:** first, 1–2 chair dental clinics in India (Jaipur first) running on paper registers/Excel with patients arriving on WhatsApp; then small clinics in WhatsApp-heavy countries worldwide. Not for large hospital chains or US insurance/RCM clinics.

**Honest status (read before anything else):**
- Planning **complete**: 35 departments, 96 roles, Mistake Registry **M-01…M-148**, 113 features phase-mapped (62 / 19 / 7 / 12 NEVER), 14 algorithms, Product Lock APPROVED 2026-12-04.
- Backend Lanes A–D **built on staging, 58/58 tests PASS** (code in [CODE/](CODE/)).
- **Frontend NOT built** — placeholder pages only. Every screen image below is a **concept mockup with DEMO data**, not a live product.
- Brand Direction A "Premium Precision" concepts are built and Guardian-checked (PASS-WITH-FIXES) but **NOT FINAL** — founder's logo pick (A1/A2/A3) + tagline still owed.
- Pricing is **DECIDED-NOT-PROVEN**; trademark **UNVERIFIED**; **no T&C/privacy policy exists yet** (lawyer review pending). Nothing is live; no paying clinic yet.
- Shivaaye Dental Hospital is a **pilot-to-impress only, not a closed client** — no Shivaaye client/patient data is in this repo.

**Update note (2026-12-07 repo publish):** this repo refreshes three documents past the 2026-12-06 pack build — Master File now carries the **2026-12-06 fold-in (Registry M-144…M-148, total 148)**, Architecture carries **addenda A1–A4**, and Phase/Toggle carries the **tier addendum** (tier-vs-phase decision pending). Everything else is byte-identical to the 2026-12-06 pack. For safe public sharing, the founder's personal phone number and one pilot-project URL are redacted in the Master File copy (marked in place); no other content was changed.

---

## Screenshot gallery

Every image is captioned in [SCREENSHOTS/SCREENSHOTS_INDEX.md](SCREENSHOTS/SCREENSHOTS_INDEX.md) (202 images: 153 PNG + 49 SVG). All screens are static HTML mockups with DEMO data. Widths: 360 = small phone, 393 = iPhone 15, 430 = large phone, 1280 = laptop.

### A — CURRENT: Direction A "Premium Precision" concepts — NOT FINAL

Clinic Home (laptop) · Clinic Home (iPhone 15) · Patient Booking (iPhone 15):

![Clinic Home — Direction A concept, laptop 1280px](SCREENSHOTS/A_CURRENT_DirectionA_Concepts_NOT-FINAL/screens/screen-clinic-home-1280.png)
![Clinic Home — Direction A concept, iPhone 15 393px](SCREENSHOTS/A_CURRENT_DirectionA_Concepts_NOT-FINAL/screens/screen-clinic-home-393.png)
![Patient Booking — Direction A concept, iPhone 15 393px](SCREENSHOTS/A_CURRENT_DirectionA_Concepts_NOT-FINAL/screens/screen-booking-393.png)

Marketing page (laptop) · Logo variants A1/A2/A3 contact sheet (founder pick pending):

![Marketing page — Direction A concept, laptop 1280px](SCREENSHOTS/A_CURRENT_DirectionA_Concepts_NOT-FINAL/screens/screen-marketing-1280.png)
![Logo contact sheet — A1/A2/A3, NOT FINAL](SCREENSHOTS/A_CURRENT_DirectionA_Concepts_NOT-FINAL/contact-sheet-NOT-FINAL.png)

### B — First Response pack (2026-12-05): the 3 directions Direction A was picked from

A Premium Precision (picked) · B Future Health Technology (closed) · C Cinematic Digital Luxury (closed):

![Direction A Premium Precision — First Response screen](SCREENSHOTS/B_FIRST_RESPONSE_2026-12-05_SourceOfDirectionA/screens/screen-A-precision-1280.png)
![Direction B Future Health Technology — closed](SCREENSHOTS/B_FIRST_RESPONSE_2026-12-05_SourceOfDirectionA/screens/screen-B-futurehealth-1280.png)
![Direction C Cinematic Digital Luxury — closed](SCREENSHOTS/B_FIRST_RESPONSE_2026-12-05_SourceOfDirectionA/screens/screen-C-cinematic-1280.png)

### C — REJECTED earlier design directions (audit context only)

Design V2 Aurora · Design V2 Porcelain · Mono Clinical brand board (all rejected as generic/plain):

![Design V2 Aurora — rejected](SCREENSHOTS/C_REJECTED_Earlier_Directions/design-visuals-v2/direction-a-aurora-desktop-top.png)
![Design V2 Porcelain — rejected](SCREENSHOTS/C_REJECTED_Earlier_Directions/design-visuals-v2/direction-b-porcelain-desktop-top.png)
![Mono Clinical brand board — rejected](SCREENSHOTS/C_REJECTED_Earlier_Directions/design-visuals-mono-clinical/mono-clinical-brand-board-1280-FRESH.png)

### D — REJECTED brand rounds (audit context only)

Brand V2 "Bite" logo · Brand V4 board-faithful round (founder-supplied reference boards, inspiration only):

![Brand V2 Bite logo — rejected](SCREENSHOTS/D_REJECTED_Brand_Rounds/brand-v2/logos/logo-v2-3-bite.png)
![Brand V4 board — rejected](SCREENSHOTS/D_REJECTED_Brand_Rounds/brand-v4/shots/board-1280-top.png)

---

## Pack map

```
dentuno-project-pack/
├── README.md                        ← you are here
├── 00_AIM_GOAL_AND_OPERATIONS.md    Aim, goal, operations, roadmap, pricing, rules
├── CHATGPT_AUDIT_PROMPT.md          Ready-to-paste independent audit prompt
├── PACK_MANIFEST.md                 Original 2026-12-06 pack manifest + verification evidence
├── SCREENSHOTS/                     202 images (153 PNG + 49 SVG), all captioned in SCREENSHOTS_INDEX.md
│   ├── A_CURRENT_DirectionA_Concepts_NOT-FINAL/   Current concepts (NOT FINAL)
│   ├── B_FIRST_RESPONSE_2026-12-05_SourceOfDirectionA/  3-direction exploration round
│   ├── C_REJECTED_Earlier_Directions/             Rejected design directions
│   └── D_REJECTED_Brand_Rounds/                   Rejected brand rounds
├── CODE/                            Backend Lanes A–D source (48 files, staging-tested 58/58)
│   ├── CODE_README.md               Lanes, stack, run/test commands, exclusions
│   ├── CODE_MAP.md                  Structure map, migrations, what to audit first
│   ├── src/ · supabase/ · tests/    Next.js + Supabase (Option 1: shared DB + clinic_id + RLS)
│   └── .env.example                 Empty template only — no real keys anywhere in this repo
└── DOCS/                            18 planning documents (start with PROJECT_OVERVIEW.md)
    ├── PROJECT_OVERVIEW.md          Zero-context overview: features, algorithms, operations, pricing, rules
    ├── MASTER_FILE_DENTAL_OS_2026-12-03.md   Master plan: 35 depts, 96 roles, Registry M-01…M-148
    ├── PRODUCT_LOCK_DENTAL_OS_2026-12-04.md  APPROVED lock: customer, pain, price, kill rules
    ├── ARCHITECTURE_WORKFLOW_ALGORITHMS_2026-12-03.md  Architecture + 14 algorithms + addenda A1–A4
    ├── PHASE_TOGGLE_VALIDATION_DESIGN_2026-12-02.md    Phases, toggle system, tier addendum
    ├── QUALITY_OPERATING_SYSTEM_2026-12-03.md          Roadmap/stages, Guardian + Devil's Advocate
    ├── GUARDIAN_OPERATING_PACK_2026-12-03.md           Alert cards, checklists, DA runbook
    ├── MASTER_CATEGORIZED_MAP_2026-12-02.md            122-row feature catalogue (113 unique)
    ├── SECURITY_40_CROSSCHECK_2026-12-03.md            90-item security cross-check
    └── … brand DNA/VDL, production control, M-141 decision, product summary, supplements
```

## How ChatGPT should audit this repo

1. Paste [CHATGPT_AUDIT_PROMPT.md](CHATGPT_AUDIT_PROMPT.md) into ChatGPT (it is self-contained).
2. Point it at this repo — browse files directly; images open from the gallery above or via [SCREENSHOTS/SCREENSHOTS_INDEX.md](SCREENSHOTS/SCREENSHOTS_INDEX.md).
3. Ground rules (also in the prompt): evidence-based findings with file/section citations; no invented facts; respect every label (VERIFIED / DECIDED-NOT-PROVEN / PROPOSED / UNVERIFIED); mark UNVERIFIED honestly; never assume the frontend exists; never treat Shivaaye as a client; never recommend violating the NEVER list, flat-fee rule, official-Meta-only rule, or fail-closed security.
4. Report format: verdict → HIGH/MED/LOW findings with citations → coverage checklist → number-verification table → top-10 fixes ranked → UNVERIFIED list.

## What is NOT in this repo (and why)

- `.env.local` / any real credential — excluded, contents never read; secret scan clean (only `.env.example` empty template is included).
- `node_modules/`, `.next/`, `.git/`, build artifacts — not source.
- Founder's personal phone number — redacted in the Master File copy.
- Shivaaye clinic/patient data — separate pilot project; mentioned only as context.
- Skill files (32 dentalos skills) — listed with one-line purposes in PROJECT_OVERVIEW.md §8; files not copied.
