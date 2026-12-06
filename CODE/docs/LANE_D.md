# Lane D — Platform Backend

Backend only. No screens, no payment provider wiring (Razorpay is a
later founder step). Nothing here is a finished product surface.

## Delivered (migrations 0011–0012, live 2026-12-05)

- **clinic_subscriptions:** one row per clinic (trial/paid). Clinic
  staff read their own; only Super Admin writes. No DELETE grant —
  `status='cancelled'` is the off-switch (Guardian F5, by design).
- **platform_invoices:** per-clinic billing records, paise integers,
  `total = amount + tax` and period checks, unique invoice number per
  clinic. Super Admin writes; clinic reads its own.
- **trial_claims (M-119):** one trial per phone AND per email, ever —
  unique constraints, zero grants (service-role only, signup runs
  through a server route).
- **support_access_log:** every Super Admin support entry into a
  clinic's data is logged with a mandatory reason; entries are
  immutable except `exited_at`, and only by their own author (0012).
  Super Admin still has NO routine policy on patient tables (DPDP).
- **billing.ts:** 14-day trial → 7-day grace → read-only. Reads are
  never blocked (toggle hard rule). Bad data fails closed (0012/F3).

## Launch gates (not schema)

1. **Trial farming (M-119):** rotating BOTH phone and email still gets
   a new trial. The signup server route must add device/IP signals +
   a manual-review flag before public signup opens.
2. **Super Admin 2FA (M-60):** auth-layer gate at Stage 5; schema
   cannot cover it.
3. **Razorpay:** provider webhooks must reconcile into
   platform_invoices/subscriptions with signature + replay checks
   (M-133) before any real charge.
