# Measured Audit — Direction A Premium Precision Concepts (2026-12-05)

Tool: Playwright (playwright-core, Chromium) via `~/workspace/tools/pw/shoot-direction-a.js`.
Raw numbers: `shots/audit-results.json`. Screenshots: `shots/` — 4 pages × 4 widths = 16 shots
(360 / 393 / 430 / 1280; phone height 844, laptop height 900).
Safari fold line used for content items: viewport height − 90px (approx. Safari chrome allowance).
Fixed bottom bars pass when fully inside the viewport without scrolling, with safe-area padding in CSS.

## Results (final run, after fix round 2)

| Page | Overflow 360/393/430/1280 | Min tap (phone) | Logos per viewport | Nowrap overflow | Overlap at max scroll | Verdict |
|---|---|---|---|---|---|---|
| screen-clinic-home | none / none / none / none | 48px | 1 | 0 | 0px (phone; no fixed bar at 1280) | PASS |
| screen-booking | none / none / none / none | 48px | 1 | 0 | 0px (all widths) | PASS |
| screen-marketing | none / none / none / none | 48px | 1 | 0 | n/a (no fixed bar) | PASS |
| index | none / none / none / none | 84–103px | 1 | 0 | n/a (no fixed bar) | PASS |

Fold measurements:
- Marketing hero CTA bottom: 596px (360), 596px (393), 552px (430), 487px (1280) — all above the fold line (754px phone / 810px laptop). PASS.
- Booking confirm button: 755–803px inside the 844px phone viewport (811–859px inside 900px at 1280) — fully visible without scrolling. PASS in Chromium; real Safari behaviour UNVERIFIED (see below).
- Clinic Home bottom nav: 779–844px inside the 844px phone viewport — fully visible; hidden at 1280 where the left index rail shows instead. PASS in Chromium.

## Fix log
- Round 1: booking overlap at max scroll measured 38px (last content hidden under the fixed confirm bar). Body bottom clearance raised from `--dn-s8 + --dn-s4` to `--dn-s8 + --dn-s8 + --dn-s2` (plus safe-area inset). Round 2 re-measure: 0px at every width. All 16 screenshots re-shot after the fix.

## Token + copy gates (grep, this pack)
- Spacing: every `margin` / `padding` / `gap` value in the 4 HTML files uses `var(--dn-s1…s8)` — 151 token uses, 0 hardcoded spacing px. Position offsets use 0 / `auto` / safe-area calc only.
- Colour: hex values appear only in `tokens.css` (Ink #0F1E33, Paper #FAFAF7, Teal #0E7C86, Muted #5B6B85, Border #E3E6EA). Screens reference `var(--dn-*)` only.
- Banned words in copy: zero (full M-37 banned-word list checked, including the percent claim in text). The only percent strings in the pack are two CSS `width` values in screen-booking.html — layout code, not copy.
- Name locks: Dentuno only; no standalone short mascot name; no trademark symbol; no founder name; no mascot imagery; cost ₹0 (local files only).
- English product copy throughout, with exactly one Hindi helper line on the booking screen (one-time code note), rendered in Noto Sans Devanagari.

## DEMO data — sums checked three ways (words + digits + arithmetic)
- Appointments: 5 = 3 confirmed + 2 pending = 5 schedule rows (Patient A–E).
- Collected: ₹24,500 = UPI ₹16,000 + Cash ₹8,500.
- Leak Meter: ₹24,000 = ₹9,000 + ₹8,500 + ₹4,000 + ₹2,500.
- Invoice INV-DEMO-01: ₹12,500 = ₹8,000 + ₹4,500.
- Date on every screen: Saturday, 5 December 2026 (weekday verified with system date in Asia/Kolkata).
- Every figure carries a DEMO label on its screen.

## Own-eye check
All 16 viewport screenshots opened and read personally, plus full-page captures of the 3 screens at 393px (below-fold money lines, Leak Meter footnote, OTP note, feature lines). Spelling clean; date line, five rows, and totals match the sums above; one logo per view; no cut or hidden key item at max scroll after the fix. One accepted nit: the marketing trial button wraps to two lines at 360px (height still 48px+, no overflow).

## UNVERIFIED
- Real iPhone Safari (iPhone 15): all measurements are Chromium. Actual Safari toolbar overlap, safe-area behaviour, and font rendering on device still need a phone check before any build decision.
- Interactive behaviour (day/time selection state changes, form submit) is static concept markup — not wired, by design for this pack.
- No frontend build was made in any product folder and nothing was deployed.
