# Lane B — Clinic Core Backend (slice 1)

Backend only. Screens wait for the founder's new design pick (2026-12-05
design rejection). Nothing here is a finished product surface.

## Delivered

Migration `0003_lane_b_clinic_core.sql`, applied to staging 2026-12-05:

- `patients` — group-shared record, home `branch_id`, allergy/medical alert
  fields, soft delete.
- `chairs` — per branch; booking is chair + duration aware (§2.1).
- `appointments` — `patient_id` nullable (public booking lands Pending,
  staff links later), `ends_at` maintained by trigger, **exclusion
  constraint refuses double-booking on the same chair + overlapping time
  at the database layer (M-41)**; cancelled/no-show/deleted never block.
- `treatments_done` — clinical record (doctor/admin write).
- `invoices` + `payments` — paise integers, per-clinic invoice number,
  void keeps the entry visible (§1.4D).

Locks (same as Lane A): `clinic_id` + `branch_id` everywhere, RLS
deny-by-default, revoke-all-then-minimum grants, no DELETE grants, anon
zero (public booking INSERT is Lane C). Super Admin has **no** routine
policy on patient tables (DPDP §1.3 — support-enter only, Lane D).
`patient_id` on child tables is plain uuid + index without FK
(Architecture §1.2 decision 2b — DPDP erasure hash-relink).

First apply attempt failed honestly (42P17: `make_interval` not IMMUTABLE
in the exclusion expression) and rolled back clean; fixed with
trigger-maintained `ends_at` + `tstzrange(starts_at, ends_at)`.

## Tests

Isolation suite extended (`tests/isolation.test.ts`, Lane B block):
cross-clinic reads zero on all 6 tables, own-clinic sanity, cross-clinic
patient insert refused, **double-booking refused by the database**,
anon zero. Full suite on staging 2026-12-05: **36/36 PASS**, typecheck
clean.

Appointments with `chair_id` null (public booking before chair assignment)
never block a slot by design (§2.1.4) — the app layer assigns the first
free chair (`freeChair()`) before confirmation; the exclusion constraint
only guards chair-assigned appointments.

Guardian round (2026-12-05, PASS-WITH-FIXES): fixes in migration `0004` —
ends_at trigger on every update (F1), composite same-clinic FKs (F2),
test seed committed at `supabase/seed/test-clinics.sql` + 23P01 assert
(F3), cross-clinic insert/update probes on all Lane B tables (F4),
search_path/revoke on trigger fn (F5), void-reason + invoice-total
checks (F6/F7), soft-delete role guard (F8). Role-gate live tests
(reception deny) pending a reception test user (F10).

Slice 2 (migration `0005`, live 2026-12-05): tooth chart (FDI), treatment
plans + items, prescriptions, lab cases, X-ray file metadata. Guardian
round PASS-WITH-FIXES → fixes in `0006`: `updated_at` touch triggers on
all 6 tables, same-clinic guards on recorded/created/uploaded-by, FDI
quadrant check, done-treatment composite FK; isolation insert probes now
cover payments + all slice-2 tables. **Storage gate (M-135):** when X-ray
files move to Supabase Storage, signed-URL issuance MUST verify the
caller's clinic owns the `storage_path` — metadata-only slice does not
yet enforce path ownership.

## Not yet (later slices)

Chart (FDI/perio), treatment plans/estimates, prescriptions, lab, X-ray
vault, packages, expenses, message queue (Lane C), public booking anon
INSERT (Lane C), invoice FY sequence function (§2.7), screens (design
pick first). Independent Guardian check of this slice: dispatched.
