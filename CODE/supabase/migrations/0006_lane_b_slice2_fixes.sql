-- Dentuno Lane B slice 2 Guardian fixes — 0006 (checker PASS-WITH-FIXES, 2026-12-05)
-- F1 touch_updated_at triggers on all 6 slice-2 tables (sync freshness, M-13)
-- F3 recorded_by/created_by/uploaded_by same-clinic membership guards
-- F4 FDI tooth numbers tightened to real quadrants (permanent + deciduous)
-- F5 done_treatment_id composite same-clinic FK

create trigger tooth_chart_entries_touch before update on public.tooth_chart_entries
  for each row execute function private.touch_updated_at();
create trigger treatment_plans_touch before update on public.treatment_plans
  for each row execute function private.touch_updated_at();
create trigger treatment_plan_items_touch before update on public.treatment_plan_items
  for each row execute function private.touch_updated_at();
create trigger prescriptions_touch before update on public.prescriptions
  for each row execute function private.touch_updated_at();
create trigger lab_cases_touch before update on public.lab_cases
  for each row execute function private.touch_updated_at();
create trigger xray_files_touch before update on public.xray_files
  for each row execute function private.touch_updated_at();

-- F3 -------------------------------------------------------------------------
drop policy chart_insert on public.tooth_chart_entries;
create policy chart_insert on public.tooth_chart_entries for insert to authenticated
  with check (
    private.my_role(clinic_id) in ('clinic_admin', 'doctor')
    and (recorded_by is null or exists (
      select 1 from public.clinic_memberships m
      where m.clinic_id = tooth_chart_entries.clinic_id
        and m.user_id = recorded_by and m.is_active and m.deleted_at is null
    ))
  );
drop policy chart_update on public.tooth_chart_entries;
create policy chart_update on public.tooth_chart_entries for update to authenticated
  using (private.my_role(clinic_id) in ('clinic_admin', 'doctor'))
  with check (
    private.my_role(clinic_id) in ('clinic_admin', 'doctor')
    and (recorded_by is null or exists (
      select 1 from public.clinic_memberships m
      where m.clinic_id = tooth_chart_entries.clinic_id
        and m.user_id = recorded_by and m.is_active and m.deleted_at is null
    ))
  );

drop policy plans_insert on public.treatment_plans;
create policy plans_insert on public.treatment_plans for insert to authenticated
  with check (
    private.my_role(clinic_id) in ('clinic_admin', 'doctor')
    and (created_by is null or exists (
      select 1 from public.clinic_memberships m
      where m.clinic_id = treatment_plans.clinic_id
        and m.user_id = created_by and m.is_active and m.deleted_at is null
    ))
  );
drop policy plans_update on public.treatment_plans;
create policy plans_update on public.treatment_plans for update to authenticated
  using (private.my_role(clinic_id) in ('clinic_admin', 'doctor'))
  with check (
    private.my_role(clinic_id) in ('clinic_admin', 'doctor')
    and (created_by is null or exists (
      select 1 from public.clinic_memberships m
      where m.clinic_id = treatment_plans.clinic_id
        and m.user_id = created_by and m.is_active and m.deleted_at is null
    ))
  );

drop policy xray_insert on public.xray_files;
create policy xray_insert on public.xray_files for insert to authenticated
  with check (
    private.is_clinic_member(clinic_id)
    and (uploaded_by is null or exists (
      select 1 from public.clinic_memberships m
      where m.clinic_id = xray_files.clinic_id
        and m.user_id = uploaded_by and m.is_active and m.deleted_at is null
    ))
  );
drop policy xray_update on public.xray_files;
create policy xray_update on public.xray_files for update to authenticated
  using (private.is_clinic_member(clinic_id))
  with check (
    private.is_clinic_member(clinic_id)
    and (uploaded_by is null or exists (
      select 1 from public.clinic_memberships m
      where m.clinic_id = xray_files.clinic_id
        and m.user_id = uploaded_by and m.is_active and m.deleted_at is null
    ))
  );

-- F4 -------------------------------------------------------------------------
alter table public.tooth_chart_entries drop constraint if exists tooth_chart_entries_tooth_fdi_check;
alter table public.tooth_chart_entries add constraint chart_tooth_fdi_valid check (
  tooth_fdi between 11 and 18 or tooth_fdi between 21 and 28
  or tooth_fdi between 31 and 38 or tooth_fdi between 41 and 48
  or tooth_fdi between 51 and 55 or tooth_fdi between 61 and 65
  or tooth_fdi between 71 and 75 or tooth_fdi between 81 and 85
);
alter table public.treatment_plan_items drop constraint if exists treatment_plan_items_tooth_fdi_check;
alter table public.treatment_plan_items add constraint plan_items_tooth_fdi_valid check (
  tooth_fdi is null
  or tooth_fdi between 11 and 18 or tooth_fdi between 21 and 28
  or tooth_fdi between 31 and 38 or tooth_fdi between 41 and 48
  or tooth_fdi between 51 and 55 or tooth_fdi between 61 and 65
  or tooth_fdi between 71 and 75 or tooth_fdi between 81 and 85
);

-- F5 -------------------------------------------------------------------------
create unique index treatments_clinic_id_key on public.treatments_done (clinic_id, id);
alter table public.treatment_plan_items add constraint plan_items_done_treatment_same_clinic
  foreign key (clinic_id, done_treatment_id) references public.treatments_done (clinic_id, id);
