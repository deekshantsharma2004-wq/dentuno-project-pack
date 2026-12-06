-- Dentuno Lane C fix — 0009 (2026-12-05)
-- Live test: anon insert still refused (42501 RLS violation). Cause: the
-- INSERT policy's EXISTS subquery on clinics is itself subject to clinics
-- RLS, and anon has no clinics policy, so EXISTS was always false.
-- Fix: SECURITY DEFINER helper (same pattern as other private.* helpers),
-- used by the anon INSERT policy. Anon still reads zero clinic rows.

create or replace function private.clinic_is_live(p_clinic_id uuid)
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select exists (
    select 1 from public.clinics c
    where c.id = p_clinic_id and c.deleted_at is null
  );
$$;
revoke all on function private.clinic_is_live(uuid) from public;
grant execute on function private.clinic_is_live(uuid) to anon, authenticated;

drop policy appointments_public_insert on public.appointments;
create policy appointments_public_insert on public.appointments for insert to anon
  with check (
    source = 'online' and status = 'pending' and patient_id is null
    and char_length(patient_name) >= 1
    and patient_phone ~ '^[0-9]{10}$'
    and private.clinic_is_live(clinic_id)
  );
