-- Dentuno Lane C fix — 0008 (2026-12-05)
-- Live test found: anon public-booking INSERT failed with 42501
-- (permission denied for table clinics) because the INSERT policy's
-- EXISTS subquery runs as the caller. Fix: grant SELECT on clinics to
-- anon (RLS still deny-by-default — no anon SELECT policy exists, so
-- anon reads zero clinic rows) and make the booking guard SECURITY
-- DEFINER so its pending-count query works for anon inserts.

grant select on public.clinics to anon;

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
