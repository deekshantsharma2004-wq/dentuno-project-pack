# Dentuno (Dental OS) — Screenshots Index

**Pack:** Dentuno Project Pack, 2026-12-06 · **Section:** 01_SCREENSHOTS
**Purpose:** Every image in this folder is listed below with a caption, so the pack can be audited from text alone (for example by an AI reviewer that cannot receive photos).

## Read this first — what these images are

- **The Dentuno frontend is NOT built.** Nothing in this folder is a screenshot of a live product. Every screen image is a screenshot of a **static HTML design mockup** taken in a browser (Playwright/Chromium).
- **All data is DEMO data.** Clinic name "Sample Clinic (DEMO)" / "Demo Dental Clinic", patients "Patient A–E" or sample initials, sample money figures (for example ₹24,500 collected, ₹24,000 Leak Meter). No real clinic, patient, or financial data appears anywhere. No Shivaaye clinic screens or photos are included.
- **Status labels used in this index:**
  - **CURRENT — NOT FINAL** = Direction A "Premium Precision" concept mockup. Frontend build is pending the founder's pick (logo variant A1/A2/A3, tagline, dark theme). Not a built product.
  - **SOURCE OF DIRECTION A** = First Response pack (2026-12-05) from which Direction A was picked. Directions B and C in that pack were NOT picked.
  - **REJECTED — audit context only** = earlier directions/brand rounds that were superseded or rejected. Included so an auditor can see what was tried and dropped.
- **Width legend (numbers in filenames):** `360` = small phone (360px wide), `393` = iPhone 15 (393px), `430` = large phone (430px), `1280` = laptop (1280px). `desktop` = laptop 1280px, `phone` = 390px phone. Screenshots are first-viewport captures unless the caption says "full page" or "section".
- **File types:** PNG = screenshot/render. SVG = original vector logo/mascot file (opens in any browser; included because the PNG renders derive from them).
- **Sources:** copied (never modified) from `~/workspace/dental-os-product/03_WORKFLOW/`. Original filenames kept. Four screenshots were taken fresh for this pack and are marked **FRESH** (see Section C2).

**Totals:** 200 image files — 151 PNG + 49 SVG. Every PNG was verified to open as a valid PNG image; every SVG verified as valid SVG markup; zero empty files.

---

## A — CURRENT: Direction A "Premium Precision" concepts — NOT FINAL

**Folder:** `A_CURRENT_DirectionA_Concepts_NOT-FINAL/` (20 PNG + 25 SVG)
**Status for every file in this section: Direction A concept mockup — NOT FINAL, frontend build pending founder pick.**
**Visual language:** Ink navy `#0F1E33` on Paper `#FAFAF7`, one Teal `#0E7C86` accent per view, ruled ledger lists, tabular numbers, Plus Jakarta Sans. Every screen carries a dark top strip reading "DEMO — SAMPLE DATA ONLY · DIRECTION A CONCEPT, NOT FINAL". Demo date shown: Saturday, 5 December 2026.

### A1. Screens — `screens/` (16 PNG)

**Clinic Home — the day ledger** (clinic-staff view: today's appointments as one ruled list, money lines, Leak Meter footnote). Content in all four widths: left/top "Dentuno" masthead with Quadrant-D mark; headline "5 appointments today — 3 confirmed, 2 pending"; Today's list with 5 DEMO rows (10:00 Patient A Cleaning Chair 1 Confirmed; 11:00 Patient B Filling Chair 1 Confirmed; 12:30 Patient C Review Chair 2 Pending; 16:00 Patient D Crown fit Chair 1 Confirmed; 17:30 Patient E Consult Chair 2 Pending); below the fold: "Money today — Collected today ₹24,500 (UPI ₹16,000 + Cash ₹8,500)", invoice lines, and "Leak Meter — this week (DEMO) ₹24,000 to recover" (Missed recalls ₹9,000 · No-shows ₹8,500 · Unbilled ₹4,000 · Lab delays ₹2,500). Laptop layout adds a left index rail (01 Today / 02 Calendar / 03 Patients / 04 Billing / 05 Reports / 06 Concepts index); phone layout replaces the rail with a bottom nav (Today / Calendar / Patients / Billing / More).

- `screen-clinic-home-1280.png` — Clinic Home, laptop 1280px, first viewport (rail + top of ledger visible).
- `screen-clinic-home-360.png` — Clinic Home, small phone 360px, first viewport (bottom nav visible).
- `screen-clinic-home-393.png` — Clinic Home, iPhone 15 width 393px, first viewport.
- `screen-clinic-home-430.png` — Clinic Home, large phone 430px, first viewport.

**Patient Booking** (patient-facing view: pick day → pick time → name + mobile, one-time-code note in English and Hindi, fixed confirm bar at the bottom). Content: "Book an appointment — Sample Clinic (DEMO)"; Step 1 day chips (Sat 5 Dec selected … Wed 9 Dec); Step 2 time grid (10:00 AM, 11:00 AM selected, 12:30 PM struck through, 4:00 PM, 5:30 PM, 6:30 PM); Step 3 name/mobile fields with OTP explanation; fixed bottom bar "Sat, 5 Dec 2026 · 11:00 AM · Sample Clinic (DEMO) — Confirm booking — Concept only, no real booking, no charge."

- `screen-booking-1280.png` — Patient Booking, laptop 1280px, first viewport.
- `screen-booking-360.png` — Patient Booking, small phone 360px, first viewport (confirm bar visible).
- `screen-booking-393.png` — Patient Booking, iPhone 15 width 393px, first viewport.
- `screen-booking-430.png` — Patient Booking, large phone 430px, first viewport.

**Marketing — overview page** (public product page concept). Content: top links (Clinic day / Booking / Concepts); hero headline "Run the clinic day from one clear ledger." with "ledger" in teal; sub-line about appointments, billing and follow-ups in one ruled list; buttons "Start 14-day Trial — no card, no charge" (wording for design review only) and "See the clinic day"; a product-ledger visual card "Today at Sample Clinic" repeating the 5 DEMO appointments and ₹24,500 collected; three numbered feature lines below the fold.

- `screen-marketing-1280.png` — Marketing page, laptop 1280px, first viewport (hero + top of ledger card).
- `screen-marketing-360.png` — Marketing page, small phone 360px, first viewport.
- `screen-marketing-393.png` — Marketing page, iPhone 15 width 393px, first viewport.
- `screen-marketing-430.png` — Marketing page, large phone 430px, first viewport.

**Concepts index page** (the pack's own contents page linking the three screens, token file, measured audit, and logo concept; masthead "Dentuno — Direction A Premium Precision", intro "Three screens in one visual language… Nothing here is final and no real clinic data is used").

- `index-1280.png` — Concepts index, laptop 1280px, first viewport.
- `index-360.png` — Concepts index, small phone 360px, first viewport.
- `index-393.png` — Concepts index, iPhone 15 width 393px, first viewport.
- `index-430.png` — Concepts index, large phone 430px, first viewport.

### A2. Logo contact sheet (1 PNG)

- `contact-sheet-NOT-FINAL.png` — Full-page sheet of the three Direction A logo variants, all NOT FINAL. Top banner states palette (Ink `#0F1E33`, Paper `#FAFAF7`, Teal `#0E7C86`) and "No production use until owner approval". **A1 — Grid-D Node** (recommended; square frame ring, precision D, teal node on stem midline), **A2 — Solid D Quadrant Block** (boldest; solid D with teal quadrant block; strongest at 16px), **A3 — Minimal D Node** (lightest; D ring without frame, teal node centred in counter). Each variant shown at symbol sizes 96/48/24/16px, mono white 48, mono black 48, app icon, horizontal colour lockup, mono black lockup, mono white-on-ink lockup, favicon 32/16, enlarged favicon geometry, favicon PNG 32.

### A3. Logo files — `logos/` (3 PNG + 25 SVG)

Per variant (A1, A2, A3) the same 9 files; all carry NOT FINAL in the filename. Founder pick between A1/A2/A3 is pending.

- `dentuno-A1-symbol-NOT-FINAL.svg` / `dentuno-A2-symbol-NOT-FINAL.svg` / `dentuno-A3-symbol-NOT-FINAL.svg` — colour symbol only (A1 framed D with teal node; A2 solid D with teal block; A3 D ring with teal node).
- `dentuno-A1-lockup-horizontal-NOT-FINAL.svg` / `dentuno-A2-lockup-horizontal-NOT-FINAL.svg` / `dentuno-A3-lockup-horizontal-NOT-FINAL.svg` — symbol + "Dentuno" wordmark horizontal lockup, colour.
- `dentuno-A1-symbol-mono-black-NOT-FINAL.svg` / `dentuno-A2-symbol-mono-black-NOT-FINAL.svg` / `dentuno-A3-symbol-mono-black-NOT-FINAL.svg` — symbol, single-colour black.
- `dentuno-A1-symbol-mono-white-NOT-FINAL.svg` / `dentuno-A2-symbol-mono-white-NOT-FINAL.svg` / `dentuno-A3-symbol-mono-white-NOT-FINAL.svg` — symbol, single-colour white (for dark backgrounds).
- `dentuno-A1-lockup-mono-black-NOT-FINAL.svg` / `dentuno-A2-lockup-mono-black-NOT-FINAL.svg` / `dentuno-A3-lockup-mono-black-NOT-FINAL.svg` — full lockup, single-colour black.
- `dentuno-A1-lockup-mono-white-NOT-FINAL.svg` / `dentuno-A2-lockup-mono-white-NOT-FINAL.svg` / `dentuno-A3-lockup-mono-white-NOT-FINAL.svg` — full lockup, single-colour white.
- `dentuno-A1-app-icon-NOT-FINAL.svg` / `dentuno-A2-app-icon-NOT-FINAL.svg` / `dentuno-A3-app-icon-NOT-FINAL.svg` — app-icon version (white mark on ink rounded square).
- `dentuno-A1-favicon-NOT-FINAL.svg` / `dentuno-A2-favicon-NOT-FINAL.svg` / `dentuno-A3-favicon-NOT-FINAL.svg` — favicon geometry (frame dropped / strokes thickened for tiny sizes).
- `dentuno-A1-favicon-32-NOT-FINAL.png` / `dentuno-A2-favicon-32-NOT-FINAL.png` / `dentuno-A3-favicon-32-NOT-FINAL.png` — 32px favicon PNG exports.
- `logo-quadrantD.svg` — the earlier single Quadrant-D concept mark that A1–A3 refine (precision D on a square grid with one accent node).

---

## B — First Response pack (2026-12-05) — source of Direction A

**Folder:** `B_FIRST_RESPONSE_2026-12-05_SourceOfDirectionA/` (16 PNG + 3 SVG)
**Status:** Direction A below was picked by the founder on 2026-12-05 and developed into Section A. Directions B and C were NOT picked — audit context only. All three use identical DEMO content (Clinic Home: 5 appointments, ₹24,500 collected, ₹24,000 Leak Meter, same Patient A–E schedule) so only the visual skin differs. Every screen carries "DEMO PREVIEW — SAMPLE DATA ONLY · CONCEPT EXPLORATION, NOT FINAL DESIGN".

### B1. Screens — `screens/` (16 PNG)

- `screen-A-precision-1280.png` / `screen-A-precision-360.png` / `screen-A-precision-393.png` / `screen-A-precision-430.png` — **Direction A "Premium Precision"** (PICKED): paper background, ink text, white cards, one ink accent card; KPI cards row (Appointments 5 / Collected ₹24,500 / Leak Meter ₹24,000), schedule table, bottom nav (Home / Calendar / Patients / Billing / More). Laptop + three phone widths, first viewport.
- `screen-B-futurehealth-1280.png` / `screen-B-futurehealth-360.png` / `screen-B-futurehealth-393.png` / `screen-B-futurehealth-430.png` — **Direction B "Future Health Technology"** (NOT PICKED): deep navy background `#071426`, glass cards with sky-blue borders, teal-blue gradient Leak Meter card, orbit-style logo. Same layout/content as A. Laptop + three phone widths.
- `screen-C-cinematic-1280.png` / `screen-C-cinematic-360.png` / `screen-C-cinematic-393.png` / `screen-C-cinematic-430.png` — **Direction C "Cinematic Digital Luxury"** (NOT PICKED): black background `#0A0A0B`, dark cards, gold accent `#C9A86A` on Leak Meter card and DEMO strip, ring-style logo. Same layout/content as A. Laptop + three phone widths.
- `index-1280.png` / `index-360.png` / `index-393.png` / `index-430.png` — First Response index page: three direction cards (A Recommended / B / C) each with logo + "See screen" button, plus document links. Laptop + three phone widths.

### B2. Logo concepts — `logos/` (3 SVG)

- `logo-A-quadrantD.svg` — Direction A mark: Quadrant-D (the ancestor of Section A logos).
- `logo-B-orbit.svg` — Direction B mark: orbit/tooth glyph in teal-blue.
- `logo-C-ring.svg` — Direction C mark: chrome ring glyph.

---

## C — REJECTED earlier design directions — audit context only

**Folder:** `C_REJECTED_Earlier_Directions/` (40 PNG + 3 SVG)
**Status for every file in this section: REJECTED — audit context only. None of these is the current direction.**

### C1. Design Visuals V2 — four directions (`design-visuals-v2/`, 33 PNG)

Each direction is ONE long HTML page containing three stacked screens: **1 Clinic Home** (Leak Meter ₹24,000 ring/bars, "Today at a glance" 14 bookings / 34 recall due / 4 waitlist, chair usage bars, Morning Huddle alerts), **2 Doctor Day View** (Dr. Meera Sharma, Chair 1 — timeline of 4 DEMO patients, next-patient panel with treatment/last visit/balance, red "ALLERGY — Penicillin" banner, Open patient record / Add note buttons), **3 Patient Booking**. Demo clinic "Demo Dental Clinic, Jaipur", demo date Friday 5 December. Per direction: `-top` = first viewport (header + Clinic Home top), `-s1` = Clinic Home section, `-s2` = Doctor Day View section, `-s3` = Patient Booking section; `desktop` = 1280px, `phone` = 390px.

- `direction-a-aurora-desktop-top.png`, `direction-a-aurora-desktop-s1.png`, `direction-a-aurora-desktop-s2.png`, `direction-a-aurora-desktop-s3.png` — **Direction A "Aurora — Dark Glass"** (dark ink canvas, aurora light, frosted glass panels, glowing Leak Meter ring; tooth-in-rounded-square logo, lowercase "dentuno" wordmark), laptop: header/top, Clinic Home, Doctor Day View, Patient Booking.
- `direction-a-aurora-phone-top.png`, `direction-a-aurora-phone-s1.png`, `direction-a-aurora-phone-s2.png`, `direction-a-aurora-phone-s3.png` — same Aurora direction, phone 390px: top, Clinic Home, Doctor Day View, Patient Booking.
- `direction-b-porcelain-desktop-top.png`, `direction-b-porcelain-desktop-s1.png`, `direction-b-porcelain-desktop-s2.png`, `direction-b-porcelain-desktop-s3.png` — **Direction B "Porcelain — Light Material"** (warm light paper, enamel cards, serif display numbers, teal accents), laptop: top, Clinic Home, Doctor Day View, Patient Booking.
- `direction-b-porcelain-phone-top.png`, `direction-b-porcelain-phone-s1.png`, `direction-b-porcelain-phone-s2.png`, `direction-b-porcelain-phone-s3.png` — Porcelain direction, phone 390px: top, Clinic Home, Doctor Day View, Patient Booking.
- `direction-c-pulse-desktop-top.png`, `direction-c-pulse-desktop-s1.png`, `direction-c-pulse-desktop-s2.png`, `direction-c-pulse-desktop-s3.png` — **Direction C "Pulse — Data-Vivid"** (bright data-forward styling, uppercase status labels), laptop: top, Clinic Home, Doctor Day View, Patient Booking.
- `direction-c-pulse-phone-top.png`, `direction-c-pulse-phone-s1.png`, `direction-c-pulse-phone-s2.png`, `direction-c-pulse-phone-s3.png` — Pulse direction, phone 390px: top, Clinic Home, Doctor Day View, Patient Booking.
- `direction-d-studio-desktop-top.png`, `direction-d-studio-desktop-s1.png`, `direction-d-studio-desktop-s2.png`, `direction-d-studio-desktop-s3.png` — **Direction D "Studio — Editorial Mono"** (monochrome editorial styling, numbered sections), laptop: top, Clinic Home, Doctor Day View, Patient Booking.
- `direction-d-studio-phone-top.png`, `direction-d-studio-phone-s1.png`, `direction-d-studio-phone-s2.png`, `direction-d-studio-phone-s3.png` — Studio direction, phone 390px: top, Clinic Home, Doctor Day View, Patient Booking.
- `index-desktop.png` — V2 picker page at laptop width: four direction cards with signature/type/feel notes and links to full design + phone shots; honest note that these are DEMO mockups, not the live product.

### C2. Mono Clinical — earliest direction (`design-visuals-mono-clinical/`, 7 PNG + 3 SVG)

The first design round (Phase 1). Its HTML mockup is one long page with seven role sections (A Super Admin, B Clinic Admin, C Doctor, D Reception Booking, E Patient Booking Page, F Signup → Trial → Pay, G Feature Toggles) plus a brand board page (5 name options, 3 logo options, 3 colour options — founder pick pending at the time). No screenshots existed in the source; the four **FRESH** full-page screenshots below were taken for this pack on 2026-12-06 from the unchanged source HTML.

- `logo-direction-1.png` + `logo-direction-1.svg` — Logo option 1: white tooth silhouette inside a teal rounded square + lowercase "dentuno" wordmark.
- `logo-direction-2.png` + `logo-direction-2.svg` — Logo option 2 (alternate tooth/wordmark lockup from the same board).
- `logo-direction-3.png` + `logo-direction-3.svg` — Logo option 3 (third alternate lockup from the same board).
- `mono-clinical-index-1280-FRESH.png` — **FRESH** full-page screenshot of the Mono Clinical mockup page, laptop 1280px (all seven role sections A–G in one tall image).
- `mono-clinical-index-393-FRESH.png` — **FRESH** full-page screenshot of the same page, iPhone 15 width 393px.
- `mono-clinical-brand-board-1280-FRESH.png` — **FRESH** full-page screenshot of the Phase 1 brand board (name/logo/colour options), laptop 1280px.
- `mono-clinical-brand-board-393-FRESH.png` — **FRESH** full-page screenshot of the brand board, iPhone 15 width 393px.

---

## D — REJECTED brand rounds — audit context only

**Folder:** `D_REJECTED_Brand_Rounds/` (75 PNG + 18 SVG)
**Status for every file in this section: REJECTED / superseded — audit context only.**

### D1. Brand V2 — five logo directions (`brand-v2/`, 29 PNG + 5 SVG)

Five hand-constructed vector logo directions (old L1/L2/L3 rejected before this round). Wordmark is lowercase "dentuno" in this round.

**Board screenshots — `brand-v2/shots/` (19 PNG).** Sections of the V2 brand board page; `desktop` = laptop, `phone` = phone width.

- `board-desktop-top.png` / `board-phone-top.png` — Board header: "Dentuno — Brand Identity V2, 5 new logo directions… Pick by seeing."
- `board-desktop-v21.png` / `board-phone-v21.png` — **V2-1 Uno Line** (Shortlist B): molar drawn in one unbroken stroke ("Uno = one system"), left cusp 1.2px higher; font pairings A·B·C; "line draws itself" motion note.
- `board-desktop-v22.png` / `board-phone-v22.png` — **V2-2 Crown D**: geometric D monogram with two-cusp crown profile cut into the counter; ink-only mark.
- `board-desktop-v23.png` / `board-phone-v23.png` — **V2-3 Bite** (Shortlist A, recommended in that round): molar as negative-space hole cut out of a solid rounded square.
- `board-desktop-v24.png` / `board-phone-v24.png` — **V2-4 Jaw Arcs**: two arcs imply the bite; serif wordmark.
- `board-desktop-v25.png` / `board-phone-v25.png` — **V2-5 Custom Wordmark**: Archivo 900 wordmark with hand-built crown-"o".
- `board-desktop-identity-unoline.png` / `board-phone-identity-unoline.png` — Full identity application set for V2-1 Uno Line (Shortlist B).
- `board-desktop-identity-bite.png` / `board-phone-identity-bite.png` — Full identity application set for V2-3 Bite (Shortlist A).
- `board-desktop-pairing.png` / `board-phone-pairing.png` — Typography pairing section (pairings A/B/C shown across directions).
- `contact-sheet.png` — All five V2 logos on one sheet, each on light and on black (V2-1 teal line molar; V2-2 black D; V2-3 black square with white tooth hole; V2-4 teal/black arcs + serif; V2-5 black wordmark with teal crown-o).

**Logo files — `brand-v2/logos/` (10 PNG + 5 SVG).** Each design: solid-background PNG, transparent PNG, SVG source.

- `logo-v2-1-unoline.png`, `logo-v2-1-unoline-transparent.png`, `logo-v2-1-unoline.svg` — V2-1 Uno Line lockup.
- `logo-v2-2-crownd.png`, `logo-v2-2-crownd-transparent.png`, `logo-v2-2-crownd.svg` — V2-2 Crown D lockup.
- `logo-v2-3-bite.png`, `logo-v2-3-bite-transparent.png`, `logo-v2-3-bite.svg` — V2-3 Bite lockup.
- `logo-v2-4-jawarcs.png`, `logo-v2-4-jawarcs-transparent.png`, `logo-v2-4-jawarcs.svg` — V2-4 Jaw Arcs lockup.
- `logo-v2-5-wordmark.png`, `logo-v2-5-wordmark-transparent.png`, `logo-v2-5-wordmark.svg` — V2-5 Custom Wordmark.

### D2. Brand V4 — board-faithful round (`brand-v4/`, 46 PNG + 13 SVG)

Built faithfully from two founder reference boards (IMG_6722 / IMG_6723). Tagline in this round: "Smarter Dental Care. Together." Locked palette: Deep Navy `#0A1F44`, Dentuno Blue `#0B5FFF`, Tech Teal `#00E6C3`, Accent Purple `#8B5CF6` (sparing), Soft White `#F8FAFF`, Graphite `#1E293B`. Font: Plus Jakarta Sans + Noto Sans Devanagari. Mascot "Dentu" (tooth character; Happy/Thinking/Excited/Helping) for booking/WhatsApp/onboarding/marketing only — never clinical screens, invoices, or the logo. **Superseded by the later master order that produced Direction A (Section A).**

**Brand board sections — `brand-v4/shots/board-*` (20 PNG).** Same board page sectioned at laptop (`1280`) and phone (`393`) widths.

- `board-1280-top.png` / `board-393-top.png` — Board header: blue glass tooth logo + "Dentuno" + tagline "Smarter Dental Care. Together."; source note IMG_6722/IMG_6723.
- `board-1280-logo-system.png` / `board-393-logo-system.png` — Logo system: glass icon for 32px+, small flat version below 32px/favicon, mono for print.
- `board-1280-logo-dark.png` / `board-393-logo-dark.png` — Reverse lockup on Deep Navy.
- `board-1280-real-places.png` / `board-393-real-places.png` — Logo in real places: app icon, WhatsApp DP, login, invoice header.
- `board-1280-size-tests.png` / `board-393-size-tests.png` — Size tests: glass icon 96/48, small flat 24/16 (same shape, solid fill).
- `board-1280-palette.png` / `board-393-palette.png` — Colour palette swatches with hex codes (listed above).
- `board-1280-typography.png` / `board-393-typography.png` — Typography: Plus Jakarta Sans specimen + Hindi companion note.
- `board-1280-dentu.png` / `board-393-dentu.png` — Dentu mascot expressions (Happy · Thinking · Excited · Helping) + usage rules.
- `board-1280-screens.png` / `board-393-screens.png` — Pilot screens preview strip (Clinic Home / Patient booking / Marketing hero thumbnails).
- `board-1280-rules.png` / `board-393-rules.png` — Brand rules: Always / Never lists ("One palette, one font, one tagline", trademark-symbol note).

**Pilot screens — `brand-v4/shots/` (12 PNG).** Same DEMO content family as elsewhere (Sample Clinic, Sat 5 Dec 2026).

- `dashboard-1280.png` / `dashboard-360.png` / `dashboard-393.png` / `dashboard-430.png` — Clinic Home with navy sidebar (Clinic Home / Calendar / Patients / Billing / Messages / Reports / Settings), KPI cards (5 appointments / ₹24,500 / Leak Meter ₹24,000), schedule table (Patient A–E; Patient C "Root canal review"), Invoice card (Crown fitting ₹8,000 + Lab ₹4,500 = ₹12,500, Record payment button). Laptop + three phone widths (phones render at 2× pixel density).
- `booking-1280.png` / `booking-360.png` / `booking-393.png` / `booking-430.png` — Patient booking: day chips (Sat 5 … Wed 9), time chips, name + mobile fields, one-time-code note in English + Hindi ("बुकिंग पक्की करने के लिए मोबाइल पर कोड आएगा।"), "Powered by Dentuno" footer, Confirm appointment button.
- `marketing-1280.png` / `marketing-360.png` / `marketing-393.png` / `marketing-430.png` — Marketing hero: "Run your clinic on one calm screen.", tagline, "Start 14-day Trial — no card, no charge" + "Book a demo" buttons, "Meet Dentu" helper line, three feature blocks (Never miss a recall / See every rupee / Book in seconds), Clinic Home preview card with DEMO figures.

**Logo + mascot renders — `brand-v4/shots/` (10 PNG).** PNG exports rendered from the SVG sources in `brand-v4/logos/`.

- `logo-contact-sheet.png` — Full contact sheet: primary lockup (light), reverse lockup (Deep Navy), glass icon + app icon, mono black/white, size tests (glass 96/48/24/16 and small-flat 96/48/24/16), Dentu main + expressions.
- `logo-v4-icon.png` — Glass tooth icon (blue gradient tooth with swirl).
- `logo-v4-icon-small.png` — Small flat icon (same shape, solid fill, for <32px).
- `logo-v4-appicon.png` — App icon version.
- `logo-v4-lockup.png` — Primary lockup (icon + "Dentuno" + tagline), light background.
- `logo-v4-lockup-reverse.png` — Reverse lockup for dark backgrounds.
- `dentu-main.png` — Dentu mascot, main pose.
- `dentu-thinking.png` — Dentu mascot, thinking expression.
- `dentu-excited.png` — Dentu mascot, excited expression.
- `dentu-helping.png` — Dentu mascot, helping expression.

**Logo + mascot vector sources — `brand-v4/logos/` (13 SVG).**

- `logo-v4-icon.svg`, `logo-v4-icon-small.svg`, `logo-v4-appicon.svg`, `logo-v4-lockup.svg`, `logo-v4-lockup-reverse.svg`, `logo-v4-mono-black.svg`, `logo-v4-mono-white.svg`, `favicon.svg` — V4 logo system vectors.
- `dentu-main.svg`, `dentu-happy.svg`, `dentu-thinking.svg`, `dentu-excited.svg`, `dentu-helping.svg` — Dentu mascot vectors (main + 4 expressions).

**Founder reference board crops — `brand-v4/reference/` (4 PNG).** Reference material supplied on the founder's boards (IMG_6722 / IMG_6723); the V4 round was built to match these. Not Dentuno production artwork.

- `dentu-sheet-6722.png` — Character sheet crop: Expressions (Happy, Wink, Surprised, Cool, In Love), Actions (Pointing, Explaining, Presenting, Working, Celebrating), Props (tablet, calendar, tooth, shield, medical cross) — 3D-style blue tooth character.
- `dentu-front-6722.png` — Front-view character crop from board IMG_6722.
- `dentu-hero-6723.png` — Hero character crop from board IMG_6723.
- `dentu-sheet-6723.png` — Character sheet crop from board IMG_6723.

---

## Verification + honesty notes

- **Verification (2026-12-06):** all 151 PNGs pass a PNG-format check (`file` reports "PNG image data" with dimensions); all 49 SVGs contain valid SVG markup; 0 zero-byte files. Key images were also opened and visually checked against these captions (Direction A clinic home/booking/marketing/contact sheet, First Response B and C, V2 Aurora top + Doctor view, V4 board top + dashboard, V2 contact sheet, Mono Clinical logo 1, V4 reference sheet).
- **Fresh screenshots taken for this pack (4):** the Mono Clinical FRESH files in C2 — the only screens that existed as HTML with no PNG. Direction A needed none: all three screens + index already had PNGs at 360/393/430/1280 in the source `shots/` folder (produced by `shoot-direction-a.js`). The Direction A `favicon-strip-NOT-FINAL.html` is an export intermediate (three 32px favicon SVGs side by side), not a screen; its output already exists as the three `favicon-32` PNGs in A3.
- **Known gaps (stated, not hidden):** (1) Mono Clinical screen screenshots did not exist before this pack — only logo PNGs; the FRESH full-page shots now cover it, but at full-page height they are reference-grade, not per-screen crops. (2) Design Visuals V2 index page has a laptop shot only (no phone shot existed; the four direction pages have full phone sets). (3) Brand V2/V4 phone board shots are section crops of the board pages, not separate phone designs.
- **Not included (by design):** Shivaaye clinic screens/photos, any patient data, secrets/credentials, and non-image source files (HTML/CSS/docs live in the pack's code/details sections). Source files were copied only — never modified.
