-- Dentuno Lane B Guardian fixes — 0004 (checker PASS-WITH-FIXES, 2026-12-05)
-- F1 ends_at trigger on EVERY update (no hand-edit bypass of double-booking guard)
-- F2 composite FKs: a row can only reference branch/chair/invoice/appointment
--    of its OWN clinic (plain FK only checked existence)
-- F5 set_appointment_end search_path + revoke execute
-- F6 void requires reason · F7 invoice total = subtotal + gst
-- F8 deleted_at (soft delete) only by clinic_admin/doctor (Architecture §1.3)

-- F1 + F5 -------------------------------------------------------------------
create or replace function private.set_appointment_end()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
  new.ends_at = new.starts_at + make_interval(mins => new.duration_mins);
  return new;
end;
$$;
revoke all on function private.set_appointment_end() from public, anon, authenticated;
drop trigger appointments_set_end on public.appointments;
create trigger appointments_set_end before insert or update on public.appointments
  for each row execute function private.set_appointment_end();

-- F2 composite FKs -----------------------------------------------------------
create unique index branches_clinic_id_key on public.branches (clinic_id, id);
create unique index chairs_clinic_id_key on public.chairs (clinic_id, id);
create unique index appointments_clinic_id_key on public.appointments (clinic_id, id);
create unique index invoices_clinic_id_key on public.invoices (clinic_id, id);

alter table public.patients drop constraint if exists patients_branch_id_fkey;
alter table public.patients add constraint patients_branch_same_clinic
  foreign key (clinic_id, branch_id) references public.branches (clinic_id, id);

alter table public.chairs drop constraint if exists chairs_branch_id_fkey;
alter table public.chairs add constraint chairs_branch_same_clinic
  foreign key (clinic_id, branch_id) references public.branches (clinic_id, id);

alter table public.appointments drop constraint if exists appointments_branch_id_fkey;
alter table public.appointments add constraint appointments_branch_same_clinic
  foreign key (clinic_id, branch_id) references public.branches (clinic_id, id);
alter table public.appointments drop constraint if exists appointments_chair_id_fkey;
alter table public.appointments add constraint appointments_chair_same_clinic
  foreign key (clinic_id, chair_id) references public.chairs (clinic_id, id);

alter table public.treatments_done drop constraint if exists treatments_done_branch_id_fkey;
alter table public.treatments_done add constraint treatments_branch_same_clinic
  foreign key (clinic_id, branch_id) references public.branches (clinic_id, id);
alter table public.treatments_done drop constraint if exists treatments_done_appointment_id_fkey;
alter table public.treatments_done add constraint treatments_appointment_same_clinic
  foreign key (clinic_id, appointment_id) references public.appointments (clinic_id, id);

alter table public.invoices drop constraint if exists invoices_branch_id_fkey;
alter table public.invoices add constraint invoices_branch_same_clinic
  foreign key (clinic_id, branch_id) references public.branches (clinic_id, id);

alter table public.payments drop constraint if exists payments_branch_id_fkey;
alter table public.payments add constraint payments_branch_same_clinic
  foreign key (clinic_id, branch_id) references public.branches (clinic_id, id);
alter table public.payments drop constraint if exists payments_invoice_id_fkey;
alter table public.payments add constraint payments_invoice_same_clinic
  foreign key (clinic_id, invoice_id) references public.invoices (clinic_id, id);

-- Same F2 class in Lane A: membership branch must belong to the same clinic.
alter table public.clinic_memberships drop constraint if exists clinic_memberships_branch_id_fkey;
alter table public.clinic_memberships add constraint memberships_branch_same_clinic
  foreign key (clinic_id, branch_id) references public.branches (clinic_id, id);

-- F2 (doctor_id): profiles has no clinic_id, so guard via policy WITH CHECK.
drop policy treatments_insert on public.treatments_done;
create policy treatments_insert on public.treatments_done for insert to authenticated
  with check (
    private.my_role(clinic_id) in ('clinic_admin', 'doctor')
    and (doctor_id is null or exists (
      select 1 from public.clinic_memberships m
      where m.clinic_id = treatments_done.clinic_id
        and m.user_id = doctor_id and m.is_active and m.deleted_at is null
    ))
  );
drop policy treatments_update on public.treatments_done;
create policy treatments_update on public.treatments_done for update to authenticated
  using (private.my_role(clinic_id) in ('clinic_admin', 'doctor'))
  with check (
    private.my_role(clinic_id) in ('clinic_admin', 'doctor')
    and (doctor_id is null or exists (
      select 1 from public.clinic_memberships m
      where m.clinic_id = treatments_done.clinic_id
        and m.user_id = doctor_id and m.is_active and m.deleted_at is null
    ))
  );

-- F6 + F7 --------------------------------------------------------------------
alter table public.payments add constraint payments_void_needs_reason
  check (voided_at is null or btrim(void_reason) <> '');
-- Staging test rows predate the totals rule; normalize before enforcing.
update public.invoices set subtotal_paise = total_paise - gst_paise
  where total_paise <> subtotal_paise + gst_paise;
alter table public.invoices add constraint invoices_total_matches
  check (total_paise = subtotal_paise + gst_paise);

-- F8 deleted_at guard ---------------------------------------------------------
create or replace function private.guard_soft_delete()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
  if new.deleted_at is distinct from old.deleted_at
     and (select auth.uid()) is not null
     and private.my_role(new.clinic_id) not in ('clinic_admin', 'doctor') then
    raise exception 'Only clinic admin or doctor can delete this record.';
  end if;
  return new;
end;
$$;
revoke all on function private.guard_soft_delete() from public, anon, authenticated;
create trigger patients_guard_delete before update on public.patients
  for each row execute function private.guard_soft_delete();
create trigger appointments_guard_delete before update on public.appointments
  for each row execute function private.guard_soft_delete();
