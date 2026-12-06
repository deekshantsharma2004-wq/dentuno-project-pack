-- Dentuno Lane D Guardian fixes — 0012 (checker PASS-WITH-FIXES, all MINOR)
-- F2 support_access_log: a Super Admin may update ONLY their own log row,
--    and only to set exited_at — the audit trail cannot be rewritten.

drop policy support_log_update on public.support_access_log;
create policy support_log_update on public.support_access_log for update to authenticated
  using (private.is_super_admin() and super_admin_id = (select auth.uid()))
  with check (private.is_super_admin() and super_admin_id = (select auth.uid()));

create or replace function private.guard_support_log_update()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
  if new.clinic_id is distinct from old.clinic_id
     or new.super_admin_id is distinct from old.super_admin_id
     or new.reason is distinct from old.reason
     or new.entered_at is distinct from old.entered_at then
    raise exception 'Support log entries are immutable except exited_at.';
  end if;
  return new;
end;
$$;
revoke all on function private.guard_support_log_update() from public, anon, authenticated;
create trigger support_log_guard_update before update on public.support_access_log
  for each row execute function private.guard_support_log_update();
