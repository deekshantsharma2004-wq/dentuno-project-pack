-- Dentuno Lane B slice 2 — 0005 (2026-12-05)
-- Chart, treatment plans, prescriptions, lab tracker, X-ray vault metadata.
-- Same locks as Lane A/B: clinic_id + branch_id, RLS deny-by-default,
-- revoke-then-minimum, no DELETE grants, anon zero, composite same-clinic
-- FKs, soft-delete guard (admin/doctor), patient_id plain uuid + index
-- (Architecture §1.2 decision 2b). X-ray FILES live in Storage later;
-- this table is metadata only (path + ownership for signed-URL checks).

create table public.tooth_chart_entries (
  id uuid primary key default gen_random_uuid(),
  clinic_id uuid not null references public.clinics(id),
  branch_id uuid not null,
  patient_id uuid not null,
  tooth_fdi int not null check (tooth_fdi between 11 and 48),
  surface text not null default '' check (char_length(surface) <= 20),
  condition text not null check (char_length(condition) between 1 and 120),
  notes text not null default '' check (char_length(notes) <= 1000),
  recorded_by uuid references public.profiles(id),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  deleted_at timestamptz,
  constraint chart_branch_same_clinic foreign key (clinic_id, branch_id)
    references public.branches (clinic_id, id)
);
create index chart_patient_idx on public.tooth_chart_entries (clinic_id, patient_id);

create table public.treatment_plans (
  id uuid primary key default gen_random_uuid(),
  clinic_id uuid not null references public.clinics(id),
  branch_id uuid not null,
  patient_id uuid not null,
  title text not null check (char_length(title) between 1 and 160),
  status text not null default 'proposed'
    check (status in ('proposed','accepted','in_progress','completed','cancelled')),
  total_estimate_paise bigint not null default 0 check (total_estimate_paise >= 0),
  created_by uuid references public.profiles(id),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  deleted_at timestamptz,
  constraint plans_branch_same_clinic foreign key (clinic_id, branch_id)
    references public.branches (clinic_id, id)
);
create unique index plans_clinic_id_key on public.treatment_plans (clinic_id, id);
create index plans_patient_idx on public.treatment_plans (clinic_id, patient_id);

create table public.treatment_plan_items (
  id uuid primary key default gen_random_uuid(),
  clinic_id uuid not null references public.clinics(id),
  branch_id uuid not null,
  plan_id uuid not null,
  procedure text not null check (char_length(procedure) between 1 and 160),
  tooth_fdi int check (tooth_fdi between 11 and 48),
  estimate_paise bigint not null default 0 check (estimate_paise >= 0),
  status text not null default 'pending'
    check (status in ('pending','done','cancelled')),
  done_treatment_id uuid,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  deleted_at timestamptz,
  constraint plan_items_branch_same_clinic foreign key (clinic_id, branch_id)
    references public.branches (clinic_id, id),
  constraint plan_items_plan_same_clinic foreign key (clinic_id, plan_id)
    references public.treatment_plans (clinic_id, id)
);
create index plan_items_plan_idx on public.treatment_plan_items (clinic_id, plan_id);

create table public.prescriptions (
  id uuid primary key default gen_random_uuid(),
  clinic_id uuid not null references public.clinics(id),
  branch_id uuid not null,
  patient_id uuid not null,
  doctor_id uuid references public.profiles(id),
  medicines jsonb not null default '[]'::jsonb check (jsonb_typeof(medicines) = 'array'),
  instructions text not null default '' check (char_length(instructions) <= 2000),
  issued_at timestamptz not null default now(),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  deleted_at timestamptz,
  constraint rx_branch_same_clinic foreign key (clinic_id, branch_id)
    references public.branches (clinic_id, id)
);
create index rx_patient_idx on public.prescriptions (clinic_id, patient_id);

create table public.lab_cases (
  id uuid primary key default gen_random_uuid(),
  clinic_id uuid not null references public.clinics(id),
  branch_id uuid not null,
  patient_id uuid not null,
  lab_name text not null check (char_length(lab_name) between 1 and 160),
  work_type text not null check (char_length(work_type) between 1 and 160),
  status text not null default 'sent'
    check (status in ('sent','in_lab','received','fitted','cancelled')),
  sent_at timestamptz not null default now(),
  expected_at timestamptz,
  received_at timestamptz,
  cost_paise bigint not null default 0 check (cost_paise >= 0),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  deleted_at timestamptz,
  constraint lab_branch_same_clinic foreign key (clinic_id, branch_id)
    references public.branches (clinic_id, id)
);
create index lab_patient_idx on public.lab_cases (clinic_id, patient_id);

create table public.xray_files (
  id uuid primary key default gen_random_uuid(),
  clinic_id uuid not null references public.clinics(id),
  branch_id uuid not null,
  patient_id uuid not null,
  storage_path text not null check (char_length(storage_path) between 1 and 500),
  file_name text not null check (char_length(file_name) between 1 and 200),
  mime_type text not null check (mime_type in ('image/jpeg','image/png','image/webp','application/dicom')),
  size_bytes bigint not null check (size_bytes > 0 and size_bytes <= 26214400),
  taken_at timestamptz,
  uploaded_by uuid references public.profiles(id),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  deleted_at timestamptz,
  constraint xray_branch_same_clinic foreign key (clinic_id, branch_id)
    references public.branches (clinic_id, id)
);
create index xray_patient_idx on public.xray_files (clinic_id, patient_id);

-- RLS + grants ---------------------------------------------------------------
alter table public.tooth_chart_entries enable row level security;
alter table public.treatment_plans enable row level security;
alter table public.treatment_plan_items enable row level security;
alter table public.prescriptions enable row level security;
alter table public.lab_cases enable row level security;
alter table public.xray_files enable row level security;

revoke all on public.tooth_chart_entries, public.treatment_plans,
  public.treatment_plan_items, public.prescriptions, public.lab_cases,
  public.xray_files from anon, authenticated;
grant select, insert, update on public.tooth_chart_entries, public.treatment_plans,
  public.treatment_plan_items, public.prescriptions, public.lab_cases,
  public.xray_files to authenticated;

-- Clinical tables: doctor/admin write; any member read.
create policy chart_select on public.tooth_chart_entries for select to authenticated
  using (private.is_clinic_member(clinic_id));
create policy chart_insert on public.tooth_chart_entries for insert to authenticated
  with check (private.my_role(clinic_id) in ('clinic_admin', 'doctor'));
create policy chart_update on public.tooth_chart_entries for update to authenticated
  using (private.my_role(clinic_id) in ('clinic_admin', 'doctor'))
  with check (private.my_role(clinic_id) in ('clinic_admin', 'doctor'));

create policy plans_select on public.treatment_plans for select to authenticated
  using (private.is_clinic_member(clinic_id));
create policy plans_insert on public.treatment_plans for insert to authenticated
  with check (private.my_role(clinic_id) in ('clinic_admin', 'doctor'));
create policy plans_update on public.treatment_plans for update to authenticated
  using (private.my_role(clinic_id) in ('clinic_admin', 'doctor'))
  with check (private.my_role(clinic_id) in ('clinic_admin', 'doctor'));

create policy plan_items_select on public.treatment_plan_items for select to authenticated
  using (private.is_clinic_member(clinic_id));
create policy plan_items_insert on public.treatment_plan_items for insert to authenticated
  with check (private.my_role(clinic_id) in ('clinic_admin', 'doctor'));
create policy plan_items_update on public.treatment_plan_items for update to authenticated
  using (private.my_role(clinic_id) in ('clinic_admin', 'doctor'))
  with check (private.my_role(clinic_id) in ('clinic_admin', 'doctor'));

create policy rx_select on public.prescriptions for select to authenticated
  using (private.is_clinic_member(clinic_id));
create policy rx_insert on public.prescriptions for insert to authenticated
  with check (
    private.my_role(clinic_id) in ('clinic_admin', 'doctor')
    and (doctor_id is null or exists (
      select 1 from public.clinic_memberships m
      where m.clinic_id = prescriptions.clinic_id
        and m.user_id = doctor_id and m.is_active and m.deleted_at is null
    ))
  );
create policy rx_update on public.prescriptions for update to authenticated
  using (private.my_role(clinic_id) in ('clinic_admin', 'doctor'))
  with check (
    private.my_role(clinic_id) in ('clinic_admin', 'doctor')
    and (doctor_id is null or exists (
      select 1 from public.clinic_memberships m
      where m.clinic_id = prescriptions.clinic_id
        and m.user_id = doctor_id and m.is_active and m.deleted_at is null
    ))
  );

-- Lab tracker: any member writes (reception tracks lab work).
create policy lab_select on public.lab_cases for select to authenticated
  using (private.is_clinic_member(clinic_id));
create policy lab_insert on public.lab_cases for insert to authenticated
  with check (private.is_clinic_member(clinic_id));
create policy lab_update on public.lab_cases for update to authenticated
  using (private.is_clinic_member(clinic_id))
  with check (private.is_clinic_member(clinic_id));

-- X-ray metadata: any member uploads/reads; soft-delete guard below.
create policy xray_select on public.xray_files for select to authenticated
  using (private.is_clinic_member(clinic_id));
create policy xray_insert on public.xray_files for insert to authenticated
  with check (private.is_clinic_member(clinic_id));
create policy xray_update on public.xray_files for update to authenticated
  using (private.is_clinic_member(clinic_id))
  with check (private.is_clinic_member(clinic_id));

-- Soft-delete guard on every new table (0004 F8 pattern).
create trigger chart_guard_delete before update on public.tooth_chart_entries
  for each row execute function private.guard_soft_delete();
create trigger plans_guard_delete before update on public.treatment_plans
  for each row execute function private.guard_soft_delete();
create trigger plan_items_guard_delete before update on public.treatment_plan_items
  for each row execute function private.guard_soft_delete();
create trigger rx_guard_delete before update on public.prescriptions
  for each row execute function private.guard_soft_delete();
create trigger lab_guard_delete before update on public.lab_cases
  for each row execute function private.guard_soft_delete();
create trigger xray_guard_delete before update on public.xray_files
  for each row execute function private.guard_soft_delete();
