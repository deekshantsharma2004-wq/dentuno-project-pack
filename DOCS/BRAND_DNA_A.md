# Dentuno — Brand DNA, Direction A Premium Precision

**Status: NOT FINAL — Proposed for owner review.** Concept pack only. No production use, no public claim, and no trademark symbol anywhere in this pack. Product name used throughout: **Dentuno** only.

Direction A in one line: clinical precision treated as a premium craft — calm, exact, and quiet, so a clinic owner handling patient records and money feels steady control from the first screen.

---

## 1. Positioning (Proposed)

Dentuno is a dental practice operating system for small clinics that run on phones, paper registers, and messaging apps today. Direction A positions Dentuno as the precise, composed system of record for the whole clinic day: appointments, patient records, billing, lab tracking, and patient communication in one place, with money visibility the owner can check in under a minute.

Positioning statement (Proposed, for internal alignment — not approved public copy):

> For owners of one- and two-chair dental clinics who need daily operations under control without enterprise complexity, Dentuno is the practice system that keeps schedule, records, billing, and patient follow-up in one precise workspace — built for phone-first teams and honest, flat pricing.

What Dentuno is not: not a marketplace, not a patient-acquisition promise, not a clinical diagnosis tool. Clinical decisions stay with the treating doctor. Dentuno organises the work around care; it does not replace clinical judgement.

## 2. Purpose (Proposed)

To give small dental clinics the same operational clarity that large hospitals take for granted — every appointment accounted for, every rupee traceable, every patient follow-up owned by a named team member — without forcing the clinic to hire an IT team or change how care is delivered.

## 3. Promise (Proposed)

**Nothing falls through the cracks, and the owner can prove it.**

In product terms the promise breaks into three checkable commitments:

1. **Schedule integrity** — one chair, one patient, one time. Double-booking is refused at the data layer, not left to memory.
2. **Record integrity** — each clinic sees only its own patients. Access is role-based, and sensitive actions leave an audit trail.
3. **Money visibility** — invoices, payments, and pending balances reconcile in plain numbers the owner can read at day end.

Each commitment maps to verified backend capability described in Section 8. Where a surface is still Proposed (for example a Leak Meter reporting view), this document says so plainly and makes no launch claim.

## 4. Personality (Proposed)

Five traits, in priority order:

1. **Precise** — exact numbers, exact times, exact status. No vague rounding in money or schedule views.
2. **Calm** — low visual noise, steady language, no alarm styling for routine states.
3. **Composed** — premium restraint. Confidence shown through spacing and typography, not decoration.
4. **Direct** — short sentences, plain English, one clear next action per view.
5. **Respectful** — patient-facing language stays courteous and unhurried; staff-facing language respects a busy reception desk.

Direction A is deliberately not playful, not futuristic, and not cinematic. Those territories belong to Directions B and C, which are closed for this round.

## 5. Values (Proposed)

- **Accuracy over speed of claim.** A number ships only when it reconciles.
- **Privacy by default.** Clinic data stays separated; access follows role, and support access is logged.
- **Honest status.** Implemented, in progress, and Proposed are labelled as such. Example values are marked as examples.
- **Owner control.** The clinic owner decides pricing, schedules, and patient communication. Dentuno provides the workspace and the records.
- **Calm craft.** Premium means fewer, better-finished elements — each one earning its place.

## 6. Voice (Proposed)

Voice rules for every Dentuno surface (product UI, patient messages, documents, support replies):

- Professional English only on product and client-facing surfaces. Hindi appears only where the clinic or patient has chosen Hindi, rendered in Noto Sans Devanagari (see VDL_A.md).
- Short, complete sentences. Verb first for actions: "Confirm appointment", "Record payment", "Send reminder".
- Numbers with units and dates in full: "Rs 1,500 due on 12 Dec 2026", never a bare figure without context.
- No hype, no superlative claims, no outcome promises about treatment results. Describe what the system does; let the clinic describe care.
- Patient messages: courteous, specific, one action per message. Staff messages: terse, scannable, status first.

Voice examples (Proposed, illustrative):

| Situation | Dentuno voice | Avoid |
|---|---|---|
| Appointment confirmed | "Appointment confirmed for Tue 9 Dec, 11:30 AM. Reply CHANGE to reschedule." | Vague or overlong confirmations |
| Payment recorded | "Payment of Rs 2,000 recorded. Balance due: Rs 1,500." | Celebratory or sales-led wording |
| Reminder due | "Reminder: cleaning due this month. Tap to pick a time." | Pressure language or repeated nudges in one day |
| Error state | "This slot is already booked. Pick another time." | Blame language or technical error codes shown to patients |

## 7. Audience (Proposed)

**Primary buyer: clinic owner-doctor, one to two chairs, India first.** Runs the clinic and the business together. Decides on trust, clarity of price, and whether the front desk can learn the system in a day. Cares most about: no missed appointments, no lost payments, no patient data mix-ups between clinics or branches.

**Daily users: reception and chairside staff.** Phone-first, interrupted often, need large tap targets, fast search, and status that reads at a glance. Direction A density and type sizes are set for this group first (see VDL_A.md).

**Patient surface users: patients booking and confirming visits.** Need a short booking path, clear time and place details, and reminders in a language they read comfortably. Patient surfaces carry the clinic identity first and Dentuno second.

**Later audiences (not launch focus):** multi-branch groups and non-India markets. The system is designed to extend there without a rebrand — see Section 10 — but launch messaging speaks to the primary buyer only.

## 8. Messaging (Proposed)

Three message pillars. Each pillar lists the proof available today and the proof still to build, so sales language never runs ahead of the product.

### Pillar 1 — One precise workspace for the clinic day

- Claim shape: schedule, records, billing, lab, and messages in one login, on phone and desktop.
- Proof today (verified in code, staging): clinic/branch/role foundation with row-level separation; patients, chairs, appointments with double-booking refusal; tooth chart, treatment plans, prescriptions, lab cases, X-ray file records; invoices and payments in paise; public booking intake; message queue with a scoped assistant that hands clinical topics to a human; subscription and trial logic. Source: product discovery record in the First Response pack (03_PRODUCT_DISCOVERY.md), verified 2026-12-05.
- Still to build: full product screens, live messaging delivery, payment provider wiring. Messaging must not present these as live.

### Pillar 2 — Money the owner can reconcile

- Claim shape: day-end totals that match invoices and payments, with pending balances visible per patient.
- Proof today: invoice/payment schema and billing logic on staging; platform subscription invoicing logic.
- Still Proposed: owner-facing leakage reporting view. Until that view ships and is tested with real clinic data, external copy describes reconciliation only.

### Pillar 3 — Patient communication without desk overload

- Claim shape: confirmations, reminders, and follow-ups sent from the clinic workspace, with human handoff for anything clinical.
- Proof today: booking intake rules, one-time-code handling, message queue contract, scoped replies for four non-clinical intents.
- Still to build: live WhatsApp delivery through the official provider path. Until then, copy says "reminders from your clinic number" only where the clinic has completed provider setup.

Messaging guardrails: flat, published pricing language only; no per-patient or per-lead fee language; no treatment-outcome claims; no comparison claims against named competitors in public copy. Competitor names in this document are for internal positioning only.

## 9. Differentiation (Proposed)

Internal comparison based on public pages accessed 2026-12-05. Vendor figures are vendor-reported and are treated as claims, not facts.

| System | Public position observed | Gap Direction A addresses |
|---|---|---|
| Dentrix (Henry Schein One) | Long-established practice management ecosystem; scale and integration breadth. Source: https://www.dentrix.com/en-ca/about/ (accessed 2026-12-05) | Enterprise weight and server heritage. Dentuno speaks to the one- to two-chair owner with a calmer, phone-first workspace and published flat pricing intent. |
| Open Dental | Independent system with a fully published fee schedule; US licence and support listed at $199 per month per location for 12 months, then $149. Source: https://www.opendental.com/site/fees.html (accessed 2026-12-05) | Windows and self-hosted heritage with paid add-on layers. Dentuno is web and phone first, with clinic data separation and audit built into the foundation. |
| Curve Dental | Cloud all-in-one platform with built-in patient engagement (Curve GRO). Source: https://www.curvedental.com/dental-patient-engagement-software (accessed 2026-12-05) | US-market cloud suite with broad feature depth. Dentuno starts narrower: India small-clinic workflows, Hindi-ready patient surfaces, and money visibility as a headline. |

Premium technology benchmarks (outside dental, for craft reference only — no identity copying):

- **Linear** — restrained typography, single accent discipline, precise spacing. Observed via measured design spec: https://tastekit.dev/gallery/apps/linear (accessed 2026-12-05; page states source as the linear.app homepage). Direction A borrows the discipline (one accent per view, tight display tracking), not the dark theme or palette.
- **Vercel** — plain-language product storytelling, preview-and-review workflow emphasis. Source: https://vercel.com/for/marketing-sites (accessed 2026-12-05). Direction A borrows the clarity of explanation, not the visual identity.

Differentiation summary: incumbents compete on breadth and ecosystem; cloud challengers compete on engagement depth. Direction A competes on precision and trust for the small-clinic owner — exact schedule, separated records, reconcilable money — expressed in a calm premium identity that incumbents do not claim and generic blue software does not own.

## 10. Scalability (Proposed)

- **Clinic scale:** one chair to multi-branch groups. Branch and role separation already exists in the data foundation; identity holds because the mark and palette carry no chair-count or city reference.
- **Language scale:** English product surfaces with Devanagari fallback today; additional Indic scripts can join through the Noto family without changing the Latin wordmark.
- **Surface scale:** phone, desktop, print (single-colour logo versions), and app icon are all specified in VDL_A.md. The Quadrant-D geometry survives single-colour reproduction, which protects invoices, prescriptions, and signage.
- **Market scale:** no India-only symbol, colour, or word in the core identity. Pricing and compliance language localises per market; the brand core does not change.
- **Product scale:** new modules (for example memberships or lab partner views) inherit the same tokens, icon grid, and motion band. One accent per view keeps added modules from turning into visual noise.

## 11. Tagline evaluation (all options Proposed)

Criteria: clarity for the primary buyer, fit with Direction A precision, claim risk, length for lockup use, and translatability.

| Option | Reading | Strengths | Risks |
|---|---|---|---|
| **T0 — "Smarter Dental Care. Together."** (provided line) | Warm, collaborative, patient-inclusive | Human tone; suits patient-facing material; short | "Smarter" is a comparative claim that invites proof questions; "Care" edges toward treatment-outcome territory; weaker link to the precision idea that defines Direction A |
| **T1 — "Precision for Every Practice."** (proposed here) | Owner-focused, craft-led | Names the Direction A idea directly; speaks to the buyer who pays; no outcome claim; holds at small sizes in a lockup | Cooler tone; needs supporting copy to add warmth on patient surfaces |
| **T2 — "Care, Coordinated."** (proposed here) | Workflow-focused, minimal | Very short; describes coordination value; calm | Abstract without context; "Care" again leans clinical; less ownable as a distinctive line |

**Recommendation (Proposed): adopt T1 "Precision for Every Practice." as the brand tagline** for owner-facing use (website hero, proposals, product login), because it states the Direction A position in four words, carries no comparative or outcome claim, and pairs cleanly with the Quadrant-D mark. Retain T0 as an optional patient-facing campaign line only, where warmth matters more than precision, and only with owner approval per use. Hold T2 as a section headline candidate, not a tagline.

No tagline in this pack is approved for public use. Owner pick is required before any external placement.

## 12. Mascot position — recommendation: no mascot for Direction A

**Recommendation (Proposed): Direction A ships with no mascot.** Written reasoning only; no mascot artwork is produced in this pack.

Reasons:

1. **Trust register.** The buyer hands Dentuno patient records and money data. A character-led identity lowers the perceived seriousness of that handover. Premium Precision earns trust through restraint.
2. **No generic tooth default.** A tooth character is the most common dental cliché and would pull Dentuno toward the crowded clinic-logo territory Direction A exists to avoid.
3. **Production cost and consistency risk.** A character that must stay identical across app, print, and motion needs locked geometry and ongoing art direction. That spend earns nothing for schedule or billing clarity in Phase 1.
4. **Patient-surface fit.** Patient trust comes from the clinic identity and clear appointment details. A software mascot between patient and clinic adds noise.

Conditions if a mascot is ever revisited (future round, owner approval required first): written concept and brand justification before any drawing; sophisticated, non-childish language; real geometric construction on the same grid as the logo; patient-surface testing with clinic owners before any production. Until those gates pass, the Quadrant-D mark and typography carry the brand alone.

## 13. Name and legal status (preliminary — not clearance)

- Name in use for concepts: **Dentuno** only. No short form is used as a name anywhere in this pack.
- No trademark symbol appears in this pack, and none may be added until formal clearance completes.
- Preliminary checks recorded in the First Response pack (04_COMPETITOR_RESEARCH.md, 2026-12-05): domain records checked for several extensions with mixed results; web search found no exact-name dental software; official trademark registry search remains UNVERIFIED because the portal requires sign-in. A lawyer-led search in relevant classes is a launch gate.
- This document makes no claim that the name is cleared, available, or registrable. Owner and legal review decide before any public launch, filing, or signage spend.

## 14. Type licence verification

Both families are under the SIL Open Font License 1.1, which permits commercial use, web and app embedding, and logo use, with the licence text kept alongside redistributed font files. Verified 2026-12-05:

- **Plus Jakarta Sans** — full licence text and upstream repository link: https://typecask.app/fonts/plus-jakarta-sans/ (accessed 2026-12-05). Upstream: https://github.com/tokotype/PlusJakartaSans (as linked on that page). Copyright line on page: Copyright 2020 The Plus Jakarta Sans Project Authors.
- **Noto Sans Devanagari** — licence stated as OFL-1.1 with full text: https://fontsource.org/fonts/noto-sans-devanagari/about (accessed 2026-12-05; page states provider as Google Fonts). Upstream: https://github.com/notofonts/devanagari (as linked on that page). Copyright line on page: Copyright 2022 The Noto Project Authors.

Local font file used for wordmark outlines in this pack: PlusJakartaSans.ttf (variable, weight axis 200–800), instantiated at weight 600. Devanagari rendering on end-user devices remains UNVERIFIED until tested on a real phone with Hindi patient content.

## 15. Open decisions for owner

1. Tagline pick: T1 recommended; T0 and T2 held as options. All Proposed until picked.
2. Logo variant pick: A1, A2, or A3 (see VDL_A.md and contact sheet). Recommendation in VDL_A.md.
3. Name clearance: authorise lawyer-led trademark search before any public use.
4. Dark theme: approve Proposed dark tokens or keep light-only for launch.
5. Token file merge: this folder holds an earlier screens-team tokens.css plus the fuller Proposed tokens-direction-a-NOT-FINAL.css. One canonical file to be chosen at build stage; neither file in this pack overwrites the other.

## 16. Sources

All web sources accessed 2026-12-05. Vendor statements are vendor-reported.

- Dentrix: https://www.dentrix.com/en-ca/about/
- Open Dental fees: https://www.opendental.com/site/fees.html
- Curve Dental engagement: https://www.curvedental.com/dental-patient-engagement-software
- Linear measured spec: https://tastekit.dev/gallery/apps/linear
- Vercel: https://vercel.com/for/marketing-sites
- Plus Jakarta Sans licence: https://typecask.app/fonts/plus-jakarta-sans/
- Noto Sans Devanagari licence: https://fontsource.org/fonts/noto-sans-devanagari/about
- Internal: First Response pack 03_PRODUCT_DISCOVERY.md, 04_COMPETITOR_RESEARCH.md, 05_DIRECTIONS_VDL.md (2026-12-05).

**End of Brand DNA — Direction A. NOT FINAL.**
