-- Dentuno Lane B clinic core — 0003 (backend only; screens wait for design pick)
-- Tables: patients, chairs, appointments, treatments_done, invoices, payments.
-- Same locks as Lane A: clinic_id (+branch_id) on every table, RLS deny-by-default,
-- revoke-all-then-minimum grants, NO DELETE grant anywhere (soft delete), anon zero
-- (public booking INSERT arrives in Lane C). Money in paise integers, never floats.
-- patient_id on child tables is a plain uuid + index WITHOUT FK (Architecture §1.2
-- decision 2b: DPDP erasure hash-relink must not break FKs; app layer keeps integrity).
-- Double-booking race guard (M-41): exclusion constraint per chair on time range.
-- Hard gate: isolation suite extended for every table here; FAIL = stop (M-06/M-131).

create extension if not exists btree_gist;

create type public.appointment_status as enum ('pending', 'confirmed', 'done', 'noshow', 'cancelled');
create type public.invoice_status as enum ('draft', 'issued', 'paid', 'partially_paid', 'void');
create type public.payment_method as enum ('cash', 'upi', 'card', 'bank_transfer', 'other');

-- ---------------------------------------------------------------------------
-- Patients (group-shared record; branch_id = home branch, reports filter by branch)
-- ---------------------------------------------------------------------------
create table public.patients (
  id uuid primary key default gen_random_uuid(),
  clinic_id uuid not null references public.clinics (id),
  branch_id uuid references public.branches (id),
  full_name text not null check (char_length(btrim(full_name)) > 0),
  phone text,
  date_of_birth date,
  gender text check (gender in ('female', 'male', 'other')),
  allergies text not null default '',
  medical_alerts text not null default '',
  notes text not null default '',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  deleted_at timestamptz
);
create index patients_clinic_idx on public.patients (clinic_id) where deleted_at is null;
create index patients_clinic_phone_idx on public.patients (clinic_id, phone) where deleted_at is null;

-- ---------------------------------------------------------------------------
-- Chairs (booking is chair + duration aware, Architecture §2.1)
-- ---------------------------------------------------------------------------
create table public.chairs (
  id uuid primary key default gen_random_uuid(),
  clinic_id uuid not null references public.clinics (id),
  branch_id uuid not null references public.branches (id),
  name text not null check (char_length(btrim(name)) > 0),
  is_active boolean not null default true,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  deleted_at timestamptz
);
create index chairs_clinic_branch_idx on public.chairs (clinic_id, branch_id) where deleted_at is null;

-- ---------------------------------------------------------------------------
-- Appointments. patient_id nullable: public booking lands as Pending with
-- patient_id null + phone, staff links the patient later (Architecture §1.4A).
-- ---------------------------------------------------------------------------
create table public.appointments (
  id uuid primary key default gen_random_uuid(),
  clinic_id uuid not null references public.clinics (id),
  branch_id uuid not null references public.branches (id),
  patient_id uuid,
  chair_id uuid references public.chairs (id),
  starts_at timestamptz not null,
  duration_mins integer not null default 30 check (duration_mins between 5 and 480),
  ends_at timestamptz not null default now(), -- maintained by trigger; exclusion needs an immutable range
  status public.appointment_status not null default 'pending',
  source text not null default 'clinic' check (source in ('clinic', 'online', 'whatsapp', 'walk_in')),
  patient_name text not null default '',
  patient_phone text,
  reason text not null default '',
  notes text not null default '',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  deleted_at timestamptz,
  constraint appointments_no_double_booking exclude using gist (
    chair_id with =,
    tstzrange(starts_at, ends_at) with &&
  ) where (chair_id is not null and status not in ('cancelled', 'noshow') and deleted_at is null)
);
create index appointments_clinic_start_idx on public.appointments (clinic_id, starts_at) where deleted_at is null;
create index appointments_patient_idx on public.appointments (patient_id) where deleted_at is null;
create index appointments_branch_start_idx on public.appointments (branch_id, starts_at) where deleted_at is null;

-- ---------------------------------------------------------------------------
-- Treatments done (clinical record; soft delete only, never hard delete)
-- ---------------------------------------------------------------------------
create table public.treatments_done (
  id uuid primary key default gen_random_uuid(),
  clinic_id uuid not null references public.clinics (id),
  branch_id uuid not null references public.branches (id),
  patient_id uuid not null,
  appointment_id uuid references public.appointments (id),
  doctor_id uuid references public.profiles (id),
  tooth_fdi text,
  procedure text not null check (char_length(btrim(procedure)) > 0),
  notes text not null default '',
  done_at timestamptz not null default now(),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  deleted_at timestamptz
);
create index treatments_patient_idx on public.treatments_done (patient_id, done_at desc) where deleted_at is null;
create index treatments_clinic_idx on public.treatments_done (clinic_id) where deleted_at is null;

-- ---------------------------------------------------------------------------
-- Invoices + payments (paise integers; void keeps the entry visible, §1.4D)
-- ---------------------------------------------------------------------------
create table public.invoices (
  id uuid primary key default gen_random_uuid(),
  clinic_id uuid not null references public.clinics (id),
  branch_id uuid not null references public.branches (id),
  patient_id uuid not null,
  invoice_no text not null,
  items jsonb not null default '[]'::jsonb,
  subtotal_paise bigint not null default 0 check (subtotal_paise >= 0),
  gst_paise bigint not null default 0 check (gst_paise >= 0),
  total_paise bigint not null default 0 check (total_paise >= 0),
  status public.invoice_status not null default 'draft',
  issued_at timestamptz,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  deleted_at timestamptz,
  unique (clinic_id, invoice_no)
);
create index invoices_clinic_idx on public.invoices (clinic_id, created_at desc) where deleted_at is null;
create index invoices_patient_idx on public.invoices (patient_id) where deleted_at is null;

create table public.payments (
  id uuid primary key default gen_random_uuid(),
  clinic_id uuid not null references public.clinics (id),
  branch_id uuid not null references public.branches (id),
  invoice_id uuid not null references public.invoices (id),
  amount_paise bigint not null check (amount_paise > 0),
  method public.payment_method not null default 'cash',
  reference text not null default '',
  voided_at timestamptz,
  void_reason text not null default '',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  deleted_at timestamptz
);
create index payments_invoice_idx on public.payments (invoice_id) where deleted_at is null;
create index payments_clinic_idx on public.payments (clinic_id) where deleted_at is null;

-- ---------------------------------------------------------------------------
-- Triggers
-- ---------------------------------------------------------------------------
create trigger patients_touch before update on public.patients
  for each row execute function private.touch_updated_at();
create trigger chairs_touch before update on public.chairs
  for each row execute function private.touch_updated_at();
create or replace function private.set_appointment_end()
returns trigger
language plpgsql
as $$
begin
  new.ends_at = new.starts_at + make_interval(mins => new.duration_mins);
  return new;
end;
$$;
create trigger appointments_set_end before insert or update of starts_at, duration_mins on public.appointments
  for each row execute function private.set_appointment_end();
create trigger appointments_touch before update on public.appointments
  for each row execute function private.touch_updated_at();
create trigger treatments_touch before update on public.treatments_done
  for each row execute function private.touch_updated_at();
create trigger invoices_touch before update on public.invoices
  for each row execute function private.touch_updated_at();
create trigger payments_touch before update on public.payments
  for each row execute function private.touch_updated_at();

-- ---------------------------------------------------------------------------
-- RLS + grants (deny-by-default; anon zero in Lane B)
-- ---------------------------------------------------------------------------
alter table public.patients enable row level security;
alter table public.chairs enable row level security;
alter table public.appointments enable row level security;
alter table public.treatments_done enable row level security;
alter table public.invoices enable row level security;
alter table public.payments enable row level security;

revoke all on public.patients, public.chairs, public.appointments,
  public.treatments_done, public.invoices, public.payments
  from public, anon, authenticated;

grant select, insert, update on public.patients to authenticated;
grant select, insert, update on public.chairs to authenticated;
grant select, insert, update on public.appointments to authenticated;
grant select, insert, update on public.treatments_done to authenticated;
grant select, insert, update on public.invoices to authenticated;
grant select, insert, update on public.payments to authenticated;

-- ---------------------------------------------------------------------------
-- Policies. Super Admin has NO routine access to patient medical data
-- (DPDP, Architecture §1.3 — support-enter only, audited, Lane D).
-- ---------------------------------------------------------------------------
-- patients: any member of the clinic reads/writes own-clinic patients.
create policy patients_select on public.patients for select to authenticated
  using (private.is_clinic_member(clinic_id));
create policy patients_insert on public.patients for insert to authenticated
  with check (private.is_clinic_member(clinic_id));
create policy patients_update on public.patients for update to authenticated
  using (private.is_clinic_member(clinic_id))
  with check (private.is_clinic_member(clinic_id));

-- chairs: members read; clinic_admin manages.
create policy chairs_select on public.chairs for select to authenticated
  using (private.is_clinic_member(clinic_id));
create policy chairs_insert on public.chairs for insert to authenticated
  with check (private.my_role(clinic_id) = 'clinic_admin');
create policy chairs_update on public.chairs for update to authenticated
  using (private.my_role(clinic_id) = 'clinic_admin')
  with check (private.my_role(clinic_id) = 'clinic_admin');

-- appointments: any member books/manages own-clinic appointments.
create policy appointments_select on public.appointments for select to authenticated
  using (private.is_clinic_member(clinic_id));
create policy appointments_insert on public.appointments for insert to authenticated
  with check (private.is_clinic_member(clinic_id));
create policy appointments_update on public.appointments for update to authenticated
  using (private.is_clinic_member(clinic_id))
  with check (private.is_clinic_member(clinic_id));

-- treatments_done: members read; doctor + clinic_admin write clinical record.
create policy treatments_select on public.treatments_done for select to authenticated
  using (private.is_clinic_member(clinic_id));
create policy treatments_insert on public.treatments_done for insert to authenticated
  with check (private.my_role(clinic_id) in ('clinic_admin', 'doctor'));
create policy treatments_update on public.treatments_done for update to authenticated
  using (private.my_role(clinic_id) in ('clinic_admin', 'doctor'))
  with check (private.my_role(clinic_id) in ('clinic_admin', 'doctor'));

-- invoices: members read; clinic_admin + doctor create/update (reception views dues).
create policy invoices_select on public.invoices for select to authenticated
  using (private.is_clinic_member(clinic_id));
create policy invoices_insert on public.invoices for insert to authenticated
  with check (private.my_role(clinic_id) in ('clinic_admin', 'doctor'));
create policy invoices_update on public.invoices for update to authenticated
  using (private.my_role(clinic_id) in ('clinic_admin', 'doctor'))
  with check (private.my_role(clinic_id) in ('clinic_admin', 'doctor'));

-- payments: members read; clinic_admin + doctor record/void (void = update, §1.3).
create policy payments_select on public.payments for select to authenticated
  using (private.is_clinic_member(clinic_id));
create policy payments_insert on public.payments for insert to authenticated
  with check (private.my_role(clinic_id) in ('clinic_admin', 'doctor'));
create policy payments_update on public.payments for update to authenticated
  using (private.my_role(clinic_id) in ('clinic_admin', 'doctor'))
  with check (private.my_role(clinic_id) in ('clinic_admin', 'doctor'));
