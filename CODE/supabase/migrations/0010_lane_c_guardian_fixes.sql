-- Dentuno Lane C Guardian fixes — 0010 (checker PASS-WITH-FIXES, 2026-12-05)
-- F1 online bookings cannot carry a chair or long duration (anon chair-block DoS)
-- F3 revoke the now-unneeded anon SELECT on clinics (0009 helper replaced it)
-- F5 message_queue.created_by same-clinic membership guard
-- F9 length caps on appointment free text

create or replace function private.guard_public_booking()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
declare
  pending_count int;
begin
  if new.source = 'online' then
    if new.status <> 'pending' or new.patient_id is not null then
      raise exception 'Online booking must start as pending without a patient link.';
    end if;
    if new.chair_id is not null then
      raise exception 'Online booking cannot pick a chair. The clinic assigns it.';
    end if;
    if new.duration_mins > 120 then
      raise exception 'Online booking duration is too long. Please call the clinic.';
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

drop policy appointments_public_insert on public.appointments;
create policy appointments_public_insert on public.appointments for insert to anon
  with check (
    source = 'online' and status = 'pending' and patient_id is null
    and chair_id is null and duration_mins <= 120
    and char_length(patient_name) >= 1
    and patient_phone ~ '^[0-9]{10}$'
    and private.clinic_is_live(clinic_id)
  );

revoke select on public.clinics from anon;

drop policy queue_insert on public.message_queue;
create policy queue_insert on public.message_queue for insert to authenticated
  with check (
    private.is_clinic_member(clinic_id)
    and (created_by is null or exists (
      select 1 from public.clinic_memberships m
      where m.clinic_id = message_queue.clinic_id
        and m.user_id = created_by and m.is_active and m.deleted_at is null
    ))
  );
drop policy queue_update on public.message_queue;
create policy queue_update on public.message_queue for update to authenticated
  using (private.is_clinic_member(clinic_id))
  with check (
    private.is_clinic_member(clinic_id)
    and (created_by is null or exists (
      select 1 from public.clinic_memberships m
      where m.clinic_id = message_queue.clinic_id
        and m.user_id = created_by and m.is_active and m.deleted_at is null
    ))
  );

alter table public.appointments add constraint appointments_reason_len
  check (char_length(reason) <= 1000);
alter table public.appointments add constraint appointments_notes_len
  check (char_length(notes) <= 1000);
alter table public.appointments add constraint appointments_patient_name_len
  check (char_length(patient_name) <= 120);
