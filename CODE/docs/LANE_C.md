# Lane C — Patient Contact Backend

Backend only. No screens, no real WhatsApp sending (Meta connection is a
later founder step). Nothing here is a finished product surface.

## Delivered (migrations 0007–0010, live 2026-12-05)

- **Public booking:** anon may INSERT only a `pending`, `online` booking
  (name + 10-digit phone, future time, **no chair, duration ≤ 120** —
  Guardian F1). Staff confirms and assigns the chair. Fake-booking caps
  (M-120): max 3 pending per phone per clinic per day, enforced by a
  SECURITY DEFINER trigger. Anon reads zero rows everywhere.
- **Patient OTP:** `patient_otps` stores HMAC hashes only, zero grants to
  anon/staff (service role only). `src/lib/otp.ts`: code generated
  server-side, delivered only via the message channel, **never in any
  API response** (M-52 scan test). The endpoint (not built yet) must
  enforce the 5-minute TTL and 5-attempt cap from the lib constants.
- **Message queue:** WhatsApp/SMS contract (`queued → sending → sent/
  failed`), clinic-isolated, composite branch FK, no DELETE.
- **Scoped bot** (`src/lib/bot/scopedReply.ts`, M-126): rule-based, four
  intents only (timings, address, booking, human handoff). Diagnosis,
  drugs, prices and symptoms always hand off. Composed replies are
  banned-word scanned; a hit fails closed to handoff.

## Launch gates before the booking screen (Guardian F2/F4)

1. Booking screen must submit through a **server route**, not direct
   anon PostgREST: mobile OTP verification + honeypot + IP rate-limit
   (Architecture §1.4A). The DB cap alone is not launch-sufficient.
2. The 3/day cap is count-then-insert; simultaneous requests can race
   past it. The server route's IP/phone rate-limit is the real guard.
3. OTP endpoint must run the M-52 response scan against its real
   responses, not only the lib helper.

## Tests

Live isolation covers: anon pending insert OK + read-back zero, anon
confirmed refused, anon chair-carrying refused, `patient_otps` refused
at grant level for anon + staff, message queue clinic-isolated (seeded,
non-vacuous). Unit: OTP generation/HMAC/verify + M-52 scan, bot intents
+ NEVER handoff + banned-word fail-closed.
