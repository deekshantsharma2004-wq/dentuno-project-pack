# Dentuno — Visual Design Language, Direction A Premium Precision

**Status: NOT FINAL — Proposed for owner review.** Companion to BRAND_DNA_A.md. Concept pack only; no screens, no build, no deploy in this pack. Product name: **Dentuno** only. No trademark symbol appears in this pack.

Palette lock: Ink #0F1E33 · Paper #FAFAF7 · Teal #0E7C86 · Muted #5B6B85 · Border #E3E6EA. Type lock: Plus Jakarta Sans with Noto Sans Devanagari fallback. Tokens: tokens-direction-a-NOT-FINAL.css (an earlier screens-team tokens.css in this folder is preserved untouched — see Section 9).

---

## 1. Geometry — logo construction

### 1.1 Shared grid

All three variants evolve the Quadrant-D concept (square grid D with one teal node) on a shared **120-unit square canvas**. Shared D box for every variant:

- Stem left edge x = 36; stem width 14 units (36 to 50).
- Cap top y = 28; baseline y = 92; D height 64 units.
- Bowl outer right edge x = 92; vertical midline y = 60.
- D outer path: `M36,28 H60 C78,28 92,42 92,60 C92,78 78,92 60,92 H36 Z`
- Corner language: square outer geometry with softened corners only on frames and tiles (radius 12–24 units by context). The D itself keeps a flat stem and a single smooth bowl curve — no tooth silhouette in any variant.

All logo files use filled paths only. No live text, no raster images, no stroke-dependent artwork. The wordmark in lockups is Plus Jakarta Sans SemiBold (weight 600) converted to outlines (Section 3.4).

### 1.2 Variant A1 — Grid-D Node (recommended primary, Proposed)

- Frame ring: outer rounded square x10 y10 w100 h100 r16; inner cut x16 y16 w88 h88 r12; ring weight 6 units. Fill Ink, even-odd.
- D: shared outer path with counter `M50,42 H59 C69,42 78,50 78,60 C78,70 69,78 59,78 H50 Z`. Fill Ink, even-odd.
- Node: circle centre (43, 60), radius 6, on the stem midline. Fill Teal.
- Single-colour behaviour: node becomes a knockout hole in the stem (even-odd), so the mark survives one-colour print without a second ink.
- Character: closest to the approved Quadrant-D idea; frame gives badge structure for app icon and signage.

### 1.3 Variant A2 — Solid D Quadrant Block (close alternate, Proposed)

- No frame. Solid D: shared outer path with tighter counter `M52,44 H58 C67,44 74,51 74,60 C74,69 67,76 58,76 H52 Z`. Fill Ink, even-odd.
- Quadrant block: rectangle x36 y54 w16 h12 replacing the stem segment at mid-height. Fill Teal.
- Single-colour behaviour: block becomes a stem gap (even-odd cut). The gap reads at very small sizes.
- Character: boldest of the three; strongest presence at 16 pixels and in single-colour reproduction.

### 1.4 Variant A3 — Minimal D Node (held option, Proposed)

- No frame. D ring: shared outer path with inner edge `M48,40 H59 C71,40 80,49 80,60 C80,71 71,80 59,80 H48 Z` (ring weight 12 units). Fill Ink, even-odd.
- Node: circle centre (64, 60), radius 6, centred inside the counter. Fill Teal.
- Single-colour behaviour: node prints in the same single colour as the ring; no knockout needed.
- Character: quietest and lightest; ring weight is the small-size risk.

### 1.5 Lockup, clear space, minimum sizes

- Horizontal lockup: symbol (120 units tall) + 28-unit gap + outlined wordmark. Wordmark cap height 48 units, baseline y = 92 (aligned to D baseline), tracking −6 font units per gap at weight 600. Lockup viewBox width 414.4 units.
- Clear space on all sides: **x = 14 units** (one stem width) at symbol scale. Nothing enters clear space — no text, rules, or image edges.
- Minimum sizes (Proposed, from contact-sheet evidence):
  - Symbol colour: 16 px digital with favicon geometry below 24 px for A1; A2 and A3 symbols hold to 16 px as drawn.
  - Lockup: 120 px wide digital; 30 mm wide print. Below that, use the symbol alone.
  - App icon: master at 1024 px from the SVG; symbol scaled 0.78 and centred on the Ink tile with 13.2-unit inset on the 120 grid.
- Favicon geometry (separate files, not a scaled symbol): frame removed for A1, D enlarged to a 22–98 box, node radius enlarged to 8, ring thickened for A3, block height enlarged for A2. Favicon SVG plus transparent PNG at 32 px supplied per variant.

### 1.6 Misuse (never)

- Never recolour the node, move the node, or add a second accent colour.
- Never stretch, outline, add shadow or gradient to the mark, or place it on photography without a solid Paper or Ink panel.
- Never redraw the wordmark in another typeface or weight; use the outlined lockup files.
- Never add a trademark symbol, tagline inside clear space, or clinic name inside the lockup. Clinic identity sits outside clear space.
- Never use the symbol below minimum size; switch to favicon geometry instead.

### 1.7 Recommendation (Proposed)

**Adopt A1 Grid-D Node as the primary mark**, with its favicon geometry for tab and small-size use. Reasoning from the contact sheet: A1 carries the approved grid idea most literally, the frame gives immediate badge structure for the app icon, and the stem node tells the precision story in one glance. **If the owner weights 16-pixel tab presence above all else, pick A2 instead** — it is the strongest at the smallest size and in single-colour print. A3 remains a valid held option for a quieter, lighter expression. Owner pick required; no variant is final.

## 2. Colour

### 2.1 Core palette — computed values

HEX is the lock. RGB and CMYK were computed by script from HEX (CMYK by the standard naive conversion, rounded to whole numbers). Press proofing is still required before print production — CMYK values are starting points, marked UNVERIFIED for press until a proof is approved.

| Token | HEX | RGB | CMYK (C, M, Y, K) | Role |
|---|---|---|---|---|
| Ink | #0F1E33 | 15, 30, 51 | 71, 41, 0, 80 | Primary text, symbol, dark ground |
| Paper | #FAFAF7 | 250, 250, 247 | 0, 0, 1, 2 | Page ground, text on Ink |
| Teal | #0E7C86 | 14, 124, 134 | 90, 7, 0, 47 | Single accent: node, links, primary action |
| Muted | #5B6B85 | 91, 107, 133 | 32, 20, 0, 48 | Secondary text, strong lines |
| Border | #E3E6EA | 227, 230, 234 | 3, 2, 0, 8 | Hairline dividers, card edges |
| White | #FFFFFF | 255, 255, 255 | 0, 0, 0, 0 | Card surface on Paper |
| Black | #000000 | 0, 0, 0 | 0, 0, 0, 100 | Single-colour logo version only |

### 2.2 Dark theme — Proposed

Dark is an alternate theme, not the default. Light Paper remains the primary product theme for all-day reception use.

| Token | HEX | RGB | CMYK (C, M, Y, K) | Role |
|---|---|---|---|---|
| Dark ground | #0F1E33 | 15, 30, 51 | 71, 41, 0, 80 | Page ground (same as Ink) |
| Dark surface | #16283F | 22, 40, 63 | 65, 37, 0, 75 | Cards and panels |
| Dark raised | #1D3352 | 29, 51, 82 | 65, 38, 0, 68 | Menus, dialogs |
| Dark border | #2A3F5F | 42, 63, 95 | 56, 34, 0, 63 | Hairlines on dark |
| Dark muted | #9AA8C0 | 154, 168, 192 | 20, 12, 0, 25 | Secondary text on dark |
| Dark teal | #2AA5B2 | 42, 165, 178 | 76, 7, 0, 30 | Accent fills on dark (Ink label) |
| Dark teal text | #5FC4CF | 95, 196, 207 | 54, 5, 0, 19 | Accent text and links on dark |

### 2.3 Gradient rules

- **Product UI: no gradients.** Flat Ink, Paper, White, and Teal only. Data tables, forms, and schedule views never sit on a gradient.
- **Marketing only:** a single hairline gradient may appear as a thin rule (Ink to Teal, left to right, maximum 2 px tall) under a hero headline. No gradient fills, no gradient text, no gradient behind the logo.
- **Logo: never gradient.** Flat fills only, in colour and single-colour versions.

### 2.4 Contrast — computed ratios

Method: WCAG 2.x relative luminance, computed by script from the HEX locks. AA normal text needs 4.5:1; AA large text (24 px regular or 19 px bold and up) needs 3:1. Ratios below are foreground on background.

| Pair | Ratio | AA normal | AA large | Usage rule |
|---|---|---|---|---|
| Ink on Paper | 16.02:1 | Pass | Pass | Body text default |
| Paper on Ink | 16.02:1 | Pass | Pass | Text on dark ground |
| Teal on Paper | 4.73:1 | Pass | Pass | Links and accent text; keep at 14 px and up |
| Paper on Teal | 4.73:1 | Pass | Pass | Primary button label |
| White on Teal | 4.95:1 | Pass | Pass | Primary button label on White cards |
| Muted on Paper | 5.17:1 | Pass | Pass | Secondary text |
| Ink on Border | 13.38:1 | Pass | Pass | Text on Border-tinted panels |
| Ink on White | 16.75:1 | Pass | Pass | Text on cards |
| Teal on Ink | 3.39:1 | Fail | Pass | Graphics and large text only on dark; never small text |
| Muted on Ink | 3.10:1 | Fail | Pass | Do not use; use Dark muted on dark instead |
| Paper on Dark surface | 14.25:1 | Pass | Pass | Dark-theme body text |
| Dark muted on Ink | 6.97:1 | Pass | Pass | Dark-theme secondary text |
| Dark muted on Dark surface | 6.20:1 | Pass | Pass | Dark-theme secondary text on cards |
| Dark teal on Ink | 5.68:1 | Pass | Pass | Accent fills on dark |
| Dark teal text on Ink | 8.20:1 | Pass | Pass | Dark-theme links and accent text |
| Dark teal text on Dark surface | 7.30:1 | Pass | Pass | Dark-theme links on cards |
| Ink on Dark teal | 5.68:1 | Pass | Pass | Dark-theme primary button label |
| Paper on Dark teal | 2.82:1 | Fail | Fail | Never; dark primary buttons take an Ink label |
| Muted on Border | 4.32:1 | Fail | Pass | Large text only; avoid body text on Border fills |
| Border on Paper | 1.20:1 | Fail | Fail | Divider only; never text, never the sole boundary of an input |
| Dark border on Ink | 1.57:1 | Fail | Fail | Divider only on dark |

Input and focus boundaries need stronger lines than the Border token: use Muted (light) or Dark muted (dark) for input edges, and Teal or Dark teal text for the focus ring at 2 px. Status colours (success, warning, error) are outside this pack and need a separate accessible set before build — UNVERIFIED, do not invent from the accent palette.

## 3. Typography

### 3.1 Families and licences

- **Plus Jakarta Sans** — Latin UI and wordmark. Variable weight axis 200–800. SIL Open Font License 1.1, verified 2026-12-05: https://typecask.app/fonts/plus-jakarta-sans/ (full licence text on page; upstream https://github.com/tokotype/PlusJakartaSans).
- **Noto Sans Devanagari** — Hindi and Devanagari patient surfaces, fallback in the stack. SIL Open Font License 1.1, verified 2026-12-05: https://fontsource.org/fonts/noto-sans-devanagari/about (page states provider as Google Fonts; upstream https://github.com/notofonts/devanagari).

Stack: `"Plus Jakarta Sans", "Noto Sans Devanagari", system-ui, -apple-system, "Segoe UI", Roboto, sans-serif`. Self-host the font files with licence text retained; do not rely on a third-party font CDN for product surfaces.

### 3.2 Hierarchy (Proposed)

| Style | Size / line-height | Weight | Letter-spacing | Use |
|---|---|---|---|---|
| Display | 40 / 44 px | 700 | −0.02em | Marketing hero only |
| H1 | 32 / 38 px | 700 | −0.02em | Page title |
| H2 | 24 / 30 px | 600 | −0.01em | Section title |
| H3 | 20 / 26 px | 600 | −0.01em | Card title |
| Body | 16 / 24 px | 400 | 0 | Default text, inputs |
| Small | 14 / 20 px | 400 | 0 | Table cells, helper text |
| Caption | 12 / 16 px | 500 | +0.02em | Timestamps, meta |
| Label | 12 / 16 px | 600 | +0.04em, uppercase | Eyebrows, field labels |

Rules: inputs render at 16 px minimum so phone browsers do not auto-zoom on focus. Headings use tight tracking; body tracking stays at zero. No weight below 400 in product UI. ExtraBold 800 is reserved for the wordmark context and large numerals in marketing only.

### 3.3 Numerals

Money, counts, times, and table data use tabular figures: `font-variant-numeric: tabular-nums` with OpenType `tnum` enabled. The local Plus Jakarta Sans file was checked by script and does carry the `tnum` feature (alongside `pnum`, `frac`, and stylistic sets). Currency format: `Rs 1,500` with Indian digit grouping for India surfaces; dates in full (`12 Dec 2026`); times in 12-hour form with AM/PM on patient surfaces. Devanagari digit rendering in Hindi surfaces is UNVERIFIED until tested on device.

### 3.4 Wordmark setting (concept files)

Wordmark text "Dentuno" set in Plus Jakarta Sans at weight 600, cap height 48 units on the 120-unit lockup grid, baseline aligned to the D baseline (y = 92), tracking −6 font units per gap, then converted to outlines with fontTools from the local variable font file. Advances come from the instantiated weight-600 font; pair kerning beyond advance spacing was not hand-tuned in this concept round — optical kerning review is a final-lockup task, marked UNVERIFIED here.

## 4. Surfaces and materials

- **Ground:** Paper #FAFAF7 for product pages; White #FFFFFF cards on Paper; Ink #0F1E33 panels for emphasis (owner summary, login brand panel). One Ink panel per view maximum.
- **Edges:** 1 px hairlines in Border (light) or Dark border (dark) define cards before any shadow is added. Radius: 8 px controls, 12 px cards, 16 px large panels, pill for tags and segmented controls.
- **Elevation:** soft shadow only (tokens `--dn-shadow-card`, `--dn-shadow-raised`). No hard drop shadows, no glow, no glass blur in product UI.
- **Texture:** none. Flat colour and hairlines carry the premium feel. Photography, when used in marketing, sits in full-bleed panels with a solid Ink or Paper caption bar — never text directly on a photo.
- **Print:** Paper ground prints as uncoated white stock; Ink and Teal as spot-equivalent CMYK starting points in Section 2.1, proof required. Single-colour logo versions are the print default for invoices and prescriptions.

## 5. Iconography

- Grid: **24 × 24 px** master, 2 px safe padding on all sides (live area 20 × 20).
- Stroke: **1.5 px**, round caps and round joins, consistent across the set. No filled icons except the logo node and status dots.
- Geometry: built from circles, straight lines, and quarter arcs aligned to the grid; optical corrections allowed at 16 px render size only.
- Sizes: 24 px default, 20 px dense tables, 16 px inline with Small text. Never scale the 24-grid artwork below 16 px; redraw simplified at 16 if detail is lost.
- Colour: Ink for default icons, Muted for secondary, Teal only for the active or primary action in a view (one accent per view rule).
- No tooth, cross, or medical-bag clichés as navigation icons. Appointment, patient, billing, lab, and message icons use neutral geometric metaphors (calendar, person, receipt, flask outline, speech lines) drawn on the same grid.

## 6. Composition, grid, spacing

- **Spacing system: 8pt.** Scale 4, 8, 12, 16, 24, 32, 40, 48, 64, 80 px. The 4 px step is a half-step for tight icon-to-label pairs only; layout gaps use 8 px and up.
- **Margins:** 16 px page margin on phones (360–430 px widths), 32 px on desktop. Content maximum width 1200 px.
- **Columns:** phone single column; desktop 12-column grid with 24 px gutters inside the 1200 px maximum. Cards align to the grid; no floating off-grid panels.
- **Density:** calm by default — one primary action per view, secondary actions as text buttons. Tables may run denser (Small type, 12 px cell padding) but keep row height at 48 px minimum for touch.
- **Tap targets:** 48 px minimum height on phone surfaces. Sticky action bars respect phone safe areas and sit above browser chrome; key actions stay inside the visible fold on first load.
- **Alignment:** left-aligned text everywhere except centred empty states. Numbers right-aligned in tables with tabular figures.

## 7. Motion

- **Band: 160–240 ms.** Fast 160 ms (hover, toggle), Base 200 ms (panel enter, tab change), Slow 240 ms (dialog, page-section reveal). Nothing in product UI runs longer than 240 ms.
- **Easing:** standard and enter `cubic-bezier(0.2, 0, 0, 1)`; exit `cubic-bezier(0.4, 0, 1, 1)`. No bounce, no overshoot, no elastic curves.
- **Properties:** opacity and transform (translate up to 8 px, scale from 0.98) only. No layout-shifting animation, no animated gradients, no looping motion in product UI.
- **Reduced motion:** all durations collapse to 0 ms under `prefers-reduced-motion: reduce` (tokens handle this).
- **Marketing exception:** logo node may pulse once on hero load (240 ms, opacity only). No orbit or glow animation in Direction A.

## 8. Logo files in this pack

All files carry NOT FINAL in the filename. Per variant (A1, A2, A3), in `logos/`:

- `dentuno-{A}-symbol-NOT-FINAL.svg` — colour symbol, paths only.
- `dentuno-{A}-lockup-horizontal-NOT-FINAL.svg` — colour lockup, outlined wordmark.
- `dentuno-{A}-symbol-mono-black-NOT-FINAL.svg` and `-symbol-mono-white-NOT-FINAL.svg` — single-colour symbols.
- `dentuno-{A}-lockup-mono-black-NOT-FINAL.svg` and `-lockup-mono-white-NOT-FINAL.svg` — single-colour lockups.
- `dentuno-{A}-app-icon-NOT-FINAL.svg` — Ink tile, Paper symbol, Teal node.
- `dentuno-{A}-favicon-NOT-FINAL.svg` plus `dentuno-{A}-favicon-32-NOT-FINAL.png` — small-size geometry.

Contact sheet: `contact-sheet-NOT-FINAL.png` (source `contact-sheet-NOT-FINAL.html`), rendered with headless Chromium from the Playwright browser build. Size tests at 96 / 48 / 24 / 16 px per variant, plus lockups, single-colour versions, app icons, and favicons.

## 9. Token files — read before building

This folder contains two token files. Neither overwrites the other:

1. `tokens.css` (earlier, screens team) — palette plus `--dn-s1` to `--dn-s8` spacing and `--dn-font` names. Preserved untouched by this pack.
2. `tokens-direction-a-NOT-FINAL.css` (this pack) — full Proposed set: semantic colour, dark theme, type scale, spacing, radius, shadow, icon, and motion tokens, with aliases keeping the earlier `--dn-s*` names working.

At build stage the owner or build lead picks one canonical file and merges. Until then, screens work should state which file it references. Variable values for the five palette locks are identical in both files.

## 10. QA notes and UNVERIFIED list

Checked in this pack:

- Contact sheet rendered and inspected by eye: all three symbols legible at 96 and 48 px; A2 and A3 hold at 24 px; at 16 px A1 needs its favicon geometry (frame merges), A2 stem gap and A3 node remain readable in favicon geometry. Wordmark outlines render clean with no distortion; lockup baseline alignment holds across variants.
- Logo SVGs contain path artwork only — no text elements, no image elements (verified by grep over the logo folder).
- Colour RGB, CMYK, and contrast numbers computed by script from the HEX locks (method in Sections 2.1 and 2.4).
- Font feature check by script: `tnum` present in the local Plus Jakarta Sans file. Weight axis 200–800 confirmed; wordmark instantiated at 600.
- Favicon PNGs exported at 32 × 32 with transparency (corner pixel alpha 0 verified).

UNVERIFIED — do not claim until each step completes:

- Name clearance: official trademark registry search and lawyer review pending (see BRAND_DNA_A.md Section 13).
- Press CMYK: naive conversion only; physical proof required.
- Optical kerning of the wordmark: advance-based setting in this round; hand kerning review at final lockup.
- Devanagari rendering, Hindi patient copy, and Devanagari digits: device test with real Hindi content pending.
- Status colour set (success, warning, error): not in this pack; accessible set still to be designed and contrast-checked.
- Dark theme: token-level proposal only; no dark screens tested for fatigue or hierarchy in this pack.
- Real-device checks: phone Safari fold, app-icon masking on iOS and Android, and favicon display in browser tabs need device confirmation after owner picks a variant.
- Linear benchmark observed through a measured third-party spec page, not a direct fetch of linear.app in this pack; treat Linear figures as secondary observation.

**End of VDL — Direction A. NOT FINAL.**
