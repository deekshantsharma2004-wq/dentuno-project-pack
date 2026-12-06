-- Dentuno Lane C — 0007 (2026-12-05): patient contact backend.
-- Public booking (anon INSERT only, Pending, fake-booking caps M-120),
-- patient OTP store (hash only, service-role only, M-52), message queue.
-- Uses the 0003 columns: source='online', patient_name, patient_phone.
-- No real WhatsApp sending here — Meta connection is a later founder step;
-- the queue is the contract the sender will drain.

-- Fake-booking cap (M-120): max 3 pending online bookings per phone per
-- clinic per day; online bookings must be in the future.
create or replace function private.guard_public_booking()
returns trigger
language plpgsql
set search_path = ''
as $$
declare
  pending_count int;
begin
  if new.source = 'online' then
    if new.status <> 'pending' or new.patient_id is not null then
      raise exception 'Online booking must start as pending without a patient link.';
    end if;
    if new.starts_at <= now() then
      raise exception 'Online booking time must be in the future.';
    end if;
    select count(*) into pending_count
    from public.appointments a
    where a.clinic_id = new.clinic_id
      and a.patient_phone = new.patient_phone
      and a.source = 'online' and a.status = 'pending'
      and a.created_at >= now() - interval '1 day';
    if pending_count >= 3 then
      raise exception 'Too many pending bookings for this number. Please call the clinic.';
    end if;
  end if;
  return new;
end;
$$;
revoke all on function private.guard_public_booking() from public, anon, authenticated;
create trigger appointments_guard_public before insert on public.appointments
  for each row execute function private.guard_public_booking();

-- Anon may INSERT a pending online booking only. No anon SELECT anywhere.
grant insert on public.appointments to anon;
create policy appointments_public_insert on public.appointments for insert to anon
  with check (
    source = 'online' and status = 'pending' and patient_id is null
    and char_length(patient_name) >= 1
    and patient_phone ~ '^[0-9]{10}$'
    and exists (select 1 from public.clinics c where c.id = clinic_id and c.deleted_at is null)
  );

-- Patient OTP store: hashes only; no grants to anon/authenticated at all.
-- Only the service role (Edge Function, M-141 patient lane) touches this.
create table public.patient_otps (
  id uuid primary key default gen_random_uuid(),
  clinic_id uuid not null references public.clinics(id),
  phone text not null check (phone ~ '^[0-9]{10}$'),
  code_hash text not null check (char_length(code_hash) between 32 and 200),
  expires_at timestamptz not null,
  attempts int not null default 0 check (attempts >= 0),
  consumed_at timestamptz,
  created_at timestamptz not null default now()
);
create index patient_otps_lookup_idx on public.patient_otps (clinic_id, phone, created_at desc);
alter table public.patient_otps enable row level security;
revoke all on public.patient_otps from anon, authenticated;

-- Message queue ---------------------------------------------------------------
create table public.message_queue (
  id uuid primary key default gen_random_uuid(),
  clinic_id uuid not null references public.clinics(id),
  branch_id uuid not null,
  patient_id uuid,
  phone text not null check (phone ~ '^[0-9]{10}$'),
  channel text not null default 'whatsapp' check (channel in ('whatsapp', 'sms')),
  template_key text not null check (char_length(template_key) between 1 and 80),
  payload jsonb not null default '{}'::jsonb check (jsonb_typeof(payload) = 'object'),
  status text not null default 'queued'
    check (status in ('queued', 'sending', 'sent', 'failed', 'cancelled')),
  scheduled_at timestamptz not null default now(),
  attempts int not null default 0 check (attempts >= 0),
  last_error text check (char_length(last_error) <= 500),
  created_by uuid references public.profiles(id),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  deleted_at timestamptz,
  constraint queue_branch_same_clinic foreign key (clinic_id, branch_id)
    references public.branches (clinic_id, id)
);
create index message_queue_due_idx on public.message_queue (status, scheduled_at);
create index message_queue_clinic_idx on public.message_queue (clinic_id, patient_id);
alter table public.message_queue enable row level security;
revoke all on public.message_queue from anon, authenticated;
grant select, insert, update on public.message_queue to authenticated;
create policy queue_select on public.message_queue for select to authenticated
  using (private.is_clinic_member(clinic_id));
create policy queue_insert on public.message_queue for insert to authenticated
  with check (private.is_clinic_member(clinic_id));
create policy queue_update on public.message_queue for update to authenticated
  using (private.is_clinic_member(clinic_id))
  with check (private.is_clinic_member(clinic_id));
create trigger message_queue_touch before update on public.message_queue
  for each row execute function private.touch_updated_at();
create trigger message_queue_guard_delete before update on public.message_queue
  for each row execute function private.guard_soft_delete();
