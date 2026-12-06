-- Dentuno staging test seed (Guardian F3: seed lives in repo, reproducible).
-- Prerequisite: two auth users created in the dashboard (Authentication > Users):
--   dentuno-clinic-a@example.com, dentuno-clinic-b@example.com
-- (passwords live only in the gitignored .env.local — never commit them).
-- Run once via SQL Editor on a STAGING project after migrations 0001-0006.
-- Idempotent where practical; safe to re-run.

insert into public.clinics (id, name, slug) values
  ('119e56f3-5f45-4b67-9b5c-fd1f304c3c7b', 'Test Clinic A', 'test-clinic-a'),
  ('f9d4bffb-d4bb-43b1-b96f-fb5bf53676ea', 'Test Clinic B', 'test-clinic-b')
on conflict (slug) do nothing;

insert into public.branches (clinic_id, name, is_primary)
  select id, 'Main Branch', true from public.clinics
  where slug in ('test-clinic-a', 'test-clinic-b')
  and not exists (select 1 from public.branches b where b.clinic_id = clinics.id);

insert into public.profiles (id, full_name)
  select id, 'Test Admin A' from auth.users where email = 'dentuno-clinic-a@example.com'
on conflict (id) do nothing;
insert into public.profiles (id, full_name)
  select id, 'Test Admin B' from auth.users where email = 'dentuno-clinic-b@example.com'
on conflict (id) do nothing;

insert into public.clinic_memberships (clinic_id, user_id, role)
  select c.id, u.id, 'clinic_admin' from public.clinics c, auth.users u
  where c.slug = 'test-clinic-a' and u.email = 'dentuno-clinic-a@example.com'
on conflict (clinic_id, user_id) do nothing;
insert into public.clinic_memberships (clinic_id, user_id, role)
  select c.id, u.id, 'clinic_admin' from public.clinics c, auth.users u
  where c.slug = 'test-clinic-b' and u.email = 'dentuno-clinic-b@example.com'
on conflict (clinic_id, user_id) do nothing;

insert into public.chairs (clinic_id, branch_id, name)
  select clinic_id, id, 'Chair 1' from public.branches
  where clinic_id in ('119e56f3-5f45-4b67-9b5c-fd1f304c3c7b', 'f9d4bffb-d4bb-43b1-b96f-fb5bf53676ea')
  and not exists (select 1 from public.chairs ch where ch.branch_id = branches.id);

insert into public.patients (id, clinic_id, full_name, phone) values
  ('aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaaa', '119e56f3-5f45-4b67-9b5c-fd1f304c3c7b', 'Test Patient A', '9000000001'),
  ('bbbbbbbb-bbbb-4bbb-8bbb-bbbbbbbbbbbb', 'f9d4bffb-d4bb-43b1-b96f-fb5bf53676ea', 'Test Patient B', '9000000002')
on conflict (id) do nothing;

-- Seeded appointment the double-booking test overlaps: 2027-01-10T04:30:00Z, 30 min.
insert into public.appointments (clinic_id, branch_id, patient_id, chair_id, starts_at, duration_mins, status)
  select b.clinic_id, b.id, 'aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaaa', ch.id, '2027-01-10T04:30:00Z', 30, 'confirmed'
  from public.branches b join public.chairs ch on ch.branch_id = b.id
  where b.clinic_id = '119e56f3-5f45-4b67-9b5c-fd1f304c3c7b'
  and not exists (select 1 from public.appointments a where a.clinic_id = b.clinic_id);
insert into public.appointments (clinic_id, branch_id, patient_id, chair_id, starts_at, duration_mins, status)
  select b.clinic_id, b.id, 'bbbbbbbb-bbbb-4bbb-8bbb-bbbbbbbbbbbb', ch.id, '2027-01-10T04:30:00Z', 30, 'confirmed'
  from public.branches b join public.chairs ch on ch.branch_id = b.id
  where b.clinic_id = 'f9d4bffb-d4bb-43b1-b96f-fb5bf53676ea'
  and not exists (select 1 from public.appointments a where a.clinic_id = b.clinic_id);

insert into public.invoices (clinic_id, branch_id, patient_id, invoice_no, subtotal_paise, gst_paise, total_paise, status)
  select clinic_id, id, 'aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaaa', 'TEST-1', 100000, 0, 100000, 'issued'
  from public.branches where clinic_id = '119e56f3-5f45-4b67-9b5c-fd1f304c3c7b'
on conflict (clinic_id, invoice_no) do nothing;
insert into public.invoices (clinic_id, branch_id, patient_id, invoice_no, subtotal_paise, gst_paise, total_paise, status)
  select clinic_id, id, 'bbbbbbbb-bbbb-4bbb-8bbb-bbbbbbbbbbbb', 'TEST-1', 200000, 0, 200000, 'issued'
  from public.branches where clinic_id = 'f9d4bffb-d4bb-43b1-b96f-fb5bf53676ea'
on conflict (clinic_id, invoice_no) do nothing;

-- Slice 2 seed (0005): one row per new table per clinic, fixed plan UUIDs.
insert into public.tooth_chart_entries (clinic_id, branch_id, patient_id, tooth_fdi, condition)
  select clinic_id, id, 'aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaaa', 36, 'Test condition A'
  from public.branches where clinic_id = '119e56f3-5f45-4b67-9b5c-fd1f304c3c7b'
  and not exists (select 1 from public.tooth_chart_entries t where t.clinic_id = branches.clinic_id);
insert into public.tooth_chart_entries (clinic_id, branch_id, patient_id, tooth_fdi, condition)
  select clinic_id, id, 'bbbbbbbb-bbbb-4bbb-8bbb-bbbbbbbbbbbb', 36, 'Test condition B'
  from public.branches where clinic_id = 'f9d4bffb-d4bb-43b1-b96f-fb5bf53676ea'
  and not exists (select 1 from public.tooth_chart_entries t where t.clinic_id = branches.clinic_id);

insert into public.treatment_plans (id, clinic_id, branch_id, patient_id, title, total_estimate_paise)
  select '11111111-1111-4111-8111-111111111111', clinic_id, id, 'aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaaa', 'Test plan A', 500000
  from public.branches where clinic_id = '119e56f3-5f45-4b67-9b5c-fd1f304c3c7b'
on conflict (id) do nothing;
insert into public.treatment_plans (id, clinic_id, branch_id, patient_id, title, total_estimate_paise)
  select '22222222-2222-4222-8222-222222222222', clinic_id, id, 'bbbbbbbb-bbbb-4bbb-8bbb-bbbbbbbbbbbb', 'Test plan B', 600000
  from public.branches where clinic_id = 'f9d4bffb-d4bb-43b1-b96f-fb5bf53676ea'
on conflict (id) do nothing;

insert into public.treatment_plan_items (clinic_id, branch_id, plan_id, procedure, estimate_paise)
  select clinic_id, id, '11111111-1111-4111-8111-111111111111', 'Test procedure A', 500000
  from public.branches where clinic_id = '119e56f3-5f45-4b67-9b5c-fd1f304c3c7b'
  and not exists (select 1 from public.treatment_plan_items i where i.plan_id = '11111111-1111-4111-8111-111111111111');
insert into public.treatment_plan_items (clinic_id, branch_id, plan_id, procedure, estimate_paise)
  select clinic_id, id, '22222222-2222-4222-8222-222222222222', 'Test procedure B', 600000
  from public.branches where clinic_id = 'f9d4bffb-d4bb-43b1-b96f-fb5bf53676ea'
  and not exists (select 1 from public.treatment_plan_items i where i.plan_id = '22222222-2222-4222-8222-222222222222');

insert into public.prescriptions (clinic_id, branch_id, patient_id, instructions)
  select clinic_id, id, 'aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaaa', 'Test instructions A'
  from public.branches where clinic_id = '119e56f3-5f45-4b67-9b5c-fd1f304c3c7b'
  and not exists (select 1 from public.prescriptions r where r.clinic_id = branches.clinic_id);
insert into public.prescriptions (clinic_id, branch_id, patient_id, instructions)
  select clinic_id, id, 'bbbbbbbb-bbbb-4bbb-8bbb-bbbbbbbbbbbb', 'Test instructions B'
  from public.branches where clinic_id = 'f9d4bffb-d4bb-43b1-b96f-fb5bf53676ea'
  and not exists (select 1 from public.prescriptions r where r.clinic_id = branches.clinic_id);

insert into public.lab_cases (clinic_id, branch_id, patient_id, lab_name, work_type, cost_paise)
  select clinic_id, id, 'aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaaa', 'Test Lab A', 'Test work A', 100000
  from public.branches where clinic_id = '119e56f3-5f45-4b67-9b5c-fd1f304c3c7b'
  and not exists (select 1 from public.lab_cases l where l.clinic_id = branches.clinic_id);
insert into public.lab_cases (clinic_id, branch_id, patient_id, lab_name, work_type, cost_paise)
  select clinic_id, id, 'bbbbbbbb-bbbb-4bbb-8bbb-bbbbbbbbbbbb', 'Test Lab B', 'Test work B', 200000
  from public.branches where clinic_id = 'f9d4bffb-d4bb-43b1-b96f-fb5bf53676ea'
  and not exists (select 1 from public.lab_cases l where l.clinic_id = branches.clinic_id);

insert into public.xray_files (clinic_id, branch_id, patient_id, storage_path, file_name, mime_type, size_bytes)
  select clinic_id, id, 'aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaaa', 'test/a/xray-a.jpg', 'xray-a.jpg', 'image/jpeg', 1024
  from public.branches where clinic_id = '119e56f3-5f45-4b67-9b5c-fd1f304c3c7b'
  and not exists (select 1 from public.xray_files x where x.clinic_id = branches.clinic_id);
insert into public.xray_files (clinic_id, branch_id, patient_id, storage_path, file_name, mime_type, size_bytes)
  select clinic_id, id, 'bbbbbbbb-bbbb-4bbb-8bbb-bbbbbbbbbbbb', 'test/b/xray-b.jpg', 'xray-b.jpg', 'image/jpeg', 2048
  from public.branches where clinic_id = 'f9d4bffb-d4bb-43b1-b96f-fb5bf53676ea'
  and not exists (select 1 from public.xray_files x where x.clinic_id = branches.clinic_id);

-- Lane C seed (0007): one queued message per clinic (isolation test must not be vacuous).
insert into public.message_queue (clinic_id, branch_id, patient_id, phone, template_key)
  select clinic_id, id, 'aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaaa', '9000000001', 'test_reminder'
  from public.branches where clinic_id = '119e56f3-5f45-4b67-9b5c-fd1f304c3c7b'
  and not exists (select 1 from public.message_queue q where q.clinic_id = branches.clinic_id);
insert into public.message_queue (clinic_id, branch_id, patient_id, phone, template_key)
  select clinic_id, id, 'bbbbbbbb-bbbb-4bbb-8bbb-bbbbbbbbbbbb', '9000000002', 'test_reminder'
  from public.branches where clinic_id = 'f9d4bffb-d4bb-43b1-b96f-fb5bf53676ea'
  and not exists (select 1 from public.message_queue q where q.clinic_id = branches.clinic_id);

-- Lane D seed (0011): trial subscription + one platform invoice per clinic.
insert into public.clinic_subscriptions (clinic_id, plan, status, trial_ends_at) values
  ('119e56f3-5f45-4b67-9b5c-fd1f304c3c7b', 'trial', 'trialing', now() + interval '14 days'),
  ('f9d4bffb-d4bb-43b1-b96f-fb5bf53676ea', 'trial', 'trialing', now() + interval '14 days')
on conflict (clinic_id) do nothing;
insert into public.platform_invoices (clinic_id, invoice_no, period_start, period_end, amount_paise, tax_paise, total_paise) values
  ('119e56f3-5f45-4b67-9b5c-fd1f304c3c7b', 'TEST-P1', '2026-12-01', '2026-12-31', 99900, 0, 99900),
  ('f9d4bffb-d4bb-43b1-b96f-fb5bf53676ea', 'TEST-P1', '2026-12-01', '2026-12-31', 99900, 0, 99900)
on conflict (clinic_id, invoice_no) do nothing;
