-- Dentuno Lane A foundation — 0001
-- Option 1 shared database: every tenant table carries clinic_id (+ branch_id where relevant).
-- RLS deny-by-default on every table. Grants: revoke-all, then minimum. No hard DELETE anywhere.
-- Auth: Supabase Auth library only (hand-roll banned). Role/clinic from app_metadata + membership table.
-- Hard gate: 2-clinic isolation test must PASS for every new table (M-06 / M-131). FAIL = stop.
-- Apply via Supabase migrations in CI only. Never run ad-hoc against production (Rulebook C11/C21).

create extension if not exists pgcrypto;

-- ---------------------------------------------------------------------------
-- Private helpers schema (never exposed to PostgREST)
-- ---------------------------------------------------------------------------
create schema if not exists private;
revoke all on schema private from public, anon, authenticated;

-- ---------------------------------------------------------------------------
-- Enums
-- ---------------------------------------------------------------------------
create type public.staff_role as enum ('clinic_admin', 'doctor', 'reception');
create type public.clinic_plan as enum ('pilot', 'tier1', 'tier2', 'tier3', 'software_test');
create type public.clinic_status as enum ('trial', 'active', 'paused', 'cancelled');
create type public.flag_kind as enum ('kill', 'entitlement', 'clinic_toggle', 'release');

-- ---------------------------------------------------------------------------
-- updated_at trigger helper
-- ---------------------------------------------------------------------------
create or replace function private.touch_updated_at()
returns trigger
language plpgsql
as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

-- ---------------------------------------------------------------------------
-- Clinics and branches
-- ---------------------------------------------------------------------------
create table public.clinics (
  id uuid primary key default gen_random_uuid(),
  name text not null check (char_length(btrim(name)) > 0),
  slug text not null unique check (slug ~ '^[a-z0-9]+(-[a-z0-9]+)*$'),
  plan public.clinic_plan not null default 'pilot',
  status public.clinic_status not null default 'trial',
  timezone text not null default 'Asia/Kolkata',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  deleted_at timestamptz
);

create table public.branches (
  id uuid primary key default gen_random_uuid(),
  clinic_id uuid not null references public.clinics (id),
  name text not null check (char_length(btrim(name)) > 0),
  is_primary boolean not null default false,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  deleted_at timestamptz
);
create index branches_clinic_id_idx on public.branches (clinic_id);
create unique index branches_one_primary_per_clinic
  on public.branches (clinic_id) where is_primary and deleted_at is null;

-- ---------------------------------------------------------------------------
-- Profiles + memberships (source of truth for access; JWT is a hint, never the lock)
-- ---------------------------------------------------------------------------
create table public.profiles (
  id uuid primary key references auth.users (id) on delete cascade,
  full_name text not null default '',
  phone text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table public.clinic_memberships (
  id uuid primary key default gen_random_uuid(),
  clinic_id uuid not null references public.clinics (id),
  branch_id uuid references public.branches (id),
  user_id uuid not null references public.profiles (id),
  role public.staff_role not null,
  is_active boolean not null default true,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  deleted_at timestamptz,
  unique (clinic_id, user_id)
);
create index clinic_memberships_user_idx on public.clinic_memberships (user_id) where is_active and deleted_at is null;
create index clinic_memberships_clinic_idx on public.clinic_memberships (clinic_id) where is_active and deleted_at is null;

create table public.super_admins (
  user_id uuid primary key references public.profiles (id),
  created_at timestamptz not null default now()
);

-- ---------------------------------------------------------------------------
-- Feature flags (toggle engine storage)
-- feature_flags: the registry. NEVER features have NO row here — absence is the lock.
-- flag_overrides: per-clinic (branch_id null) or per-branch value.
-- kill_switches: global emergency off. Super Admin only.
-- ---------------------------------------------------------------------------
create table public.feature_flags (
  key text primary key check (key ~ '^[a-z][a-z0-9_]*(\.[a-z][a-z0-9_]*)+$'),
  kind public.flag_kind not null,
  default_on boolean not null,
  owner text not null check (char_length(btrim(owner)) > 0),
  remove_by date,
  description text not null default '',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  constraint release_flags_need_remove_by check (kind <> 'release' or remove_by is not null)
);

create table public.flag_overrides (
  id uuid primary key default gen_random_uuid(),
  clinic_id uuid not null references public.clinics (id),
  branch_id uuid references public.branches (id),
  flag_key text not null references public.feature_flags (key),
  value boolean not null,
  set_by uuid not null references public.profiles (id),
  reason text not null default '',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create unique index flag_overrides_clinic_unique
  on public.flag_overrides (clinic_id, flag_key) where branch_id is null;
create unique index flag_overrides_branch_unique
  on public.flag_overrides (clinic_id, branch_id, flag_key) where branch_id is not null;
create index flag_overrides_clinic_idx on public.flag_overrides (clinic_id);

create table public.kill_switches (
  flag_key text primary key references public.feature_flags (key),
  is_on boolean not null default false,
  set_by uuid references public.profiles (id),
  reason text not null default '',
  updated_at timestamptz not null default now()
);

-- ---------------------------------------------------------------------------
-- Audit log (append-only; detail must never contain medical data or secrets)
-- ---------------------------------------------------------------------------
create table public.audit_log (
  id uuid primary key default gen_random_uuid(),
  clinic_id uuid references public.clinics (id),
  actor_id uuid references public.profiles (id),
  action text not null check (char_length(btrim(action)) > 0),
  entity text not null default '',
  entity_id text,
  detail jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now()
);
create index audit_log_clinic_created_idx on public.audit_log (clinic_id, created_at desc);
create index audit_log_actor_idx on public.audit_log (actor_id);

-- ---------------------------------------------------------------------------
-- Triggers
-- ---------------------------------------------------------------------------
create trigger clinics_touch before update on public.clinics
  for each row execute function private.touch_updated_at();
create trigger branches_touch before update on public.branches
  for each row execute function private.touch_updated_at();
create trigger profiles_touch before update on public.profiles
  for each row execute function private.touch_updated_at();
create trigger memberships_touch before update on public.clinic_memberships
  for each row execute function private.touch_updated_at();
create trigger feature_flags_touch before update on public.feature_flags
  for each row execute function private.touch_updated_at();
create trigger flag_overrides_touch before update on public.flag_overrides
  for each row execute function private.touch_updated_at();
create trigger kill_switches_touch before update on public.kill_switches
  for each row execute function private.touch_updated_at();

-- ---------------------------------------------------------------------------
-- RLS helpers (security definer, fixed search_path, fail-closed)
-- ---------------------------------------------------------------------------
create or replace function private.is_super_admin()
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select exists (
    select 1 from public.super_admins where user_id = (select auth.uid())
  );
$$;

create or replace function private.my_role(p_clinic_id uuid)
returns public.staff_role
language sql
stable
security definer
set search_path = ''
as $$
  select m.role
  from public.clinic_memberships m
  where m.clinic_id = p_clinic_id
    and m.user_id = (select auth.uid())
    and m.is_active
    and m.deleted_at is null
  limit 1;
$$;

-- staff_role(): role for the clinic in the JWT app_metadata claim.
-- No claim / no membership row = NULL = deny (fail-closed, M-01).
create or replace function private.staff_role()
returns public.staff_role
language sql
stable
security definer
set search_path = ''
as $$
  select private.my_role(
    nullif((select auth.jwt()) -> 'app_metadata' ->> 'clinic_id', '')::uuid
  );
$$;

create or replace function private.is_clinic_member(p_clinic_id uuid)
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select private.my_role(p_clinic_id) is not null;
$$;

revoke all on function private.is_super_admin() from public, anon, authenticated;
revoke all on function private.my_role(uuid) from public, anon, authenticated;
revoke all on function private.staff_role() from public, anon, authenticated;
revoke all on function private.is_clinic_member(uuid) from public, anon, authenticated;
-- RLS policy expressions run with the querying user's privileges, so the
-- authenticated role needs USAGE + EXECUTE to evaluate them (Guardian F1).
-- The functions stay SECURITY DEFINER (they read membership tables safely);
-- table grants below remain revoke-all-then-minimum. Anon gets nothing.
grant usage on schema private to authenticated;
grant execute on function private.is_super_admin() to authenticated;
grant execute on function private.my_role(uuid) to authenticated;
grant execute on function private.staff_role() to authenticated;
grant execute on function private.is_clinic_member(uuid) to authenticated;

-- ---------------------------------------------------------------------------
-- Enable RLS + revoke-all-then-minimum grants (deny-by-default)
-- ---------------------------------------------------------------------------
alter table public.clinics enable row level security;
alter table public.branches enable row level security;
alter table public.profiles enable row level security;
alter table public.clinic_memberships enable row level security;
alter table public.super_admins enable row level security;
alter table public.feature_flags enable row level security;
alter table public.flag_overrides enable row level security;
alter table public.kill_switches enable row level security;
alter table public.audit_log enable row level security;

revoke all on public.clinics, public.branches, public.profiles,
  public.clinic_memberships, public.super_admins, public.feature_flags,
  public.flag_overrides, public.kill_switches, public.audit_log
  from public, anon, authenticated;

-- Minimum grants. No DELETE grant anywhere (soft delete via UPDATE only).
grant select on public.clinics to authenticated;
grant select, insert, update on public.branches to authenticated;
grant select, insert, update on public.profiles to authenticated;
grant select, insert, update on public.clinic_memberships to authenticated;
grant select on public.feature_flags to authenticated;
grant select, insert, update on public.flag_overrides to authenticated;
grant select on public.kill_switches to authenticated;
grant select, insert on public.audit_log to authenticated;
-- super_admins: no direct grants (checked via private helper only).
-- anon: zero grants in Lane A. Public booking INSERT arrives in Lane C on appointments only.

-- ---------------------------------------------------------------------------
-- Policies (per operation, USING + WITH CHECK). No policy = no rows.
-- ---------------------------------------------------------------------------
-- clinics: members see their clinic; super admin sees all (no medical data here).
create policy clinics_select on public.clinics for select to authenticated
  using (private.is_super_admin() or private.is_clinic_member(id));

-- branches: members read; clinic_admin writes within own clinic.
create policy branches_select on public.branches for select to authenticated
  using (private.is_super_admin() or private.is_clinic_member(clinic_id));
create policy branches_insert on public.branches for insert to authenticated
  with check (private.my_role(clinic_id) = 'clinic_admin');
create policy branches_update on public.branches for update to authenticated
  using (private.my_role(clinic_id) = 'clinic_admin')
  with check (private.my_role(clinic_id) = 'clinic_admin');

-- profiles: self read/write; clinic_admin reads staff profiles in own clinic.
create policy profiles_select_self on public.profiles for select to authenticated
  using (id = (select auth.uid()));
create policy profiles_select_staff on public.profiles for select to authenticated
  using (
    exists (
      select 1 from public.clinic_memberships m
      where m.user_id = profiles.id
        and private.my_role(m.clinic_id) = 'clinic_admin'
    )
  );
create policy profiles_insert_self on public.profiles for insert to authenticated
  with check (id = (select auth.uid()));
create policy profiles_update_self on public.profiles for update to authenticated
  using (id = (select auth.uid()))
  with check (id = (select auth.uid()));

-- memberships: self + same-clinic members read; clinic_admin manages own clinic.
create policy memberships_select on public.clinic_memberships for select to authenticated
  using (user_id = (select auth.uid()) or private.is_clinic_member(clinic_id));
create policy memberships_insert on public.clinic_memberships for insert to authenticated
  with check (private.my_role(clinic_id) = 'clinic_admin');
create policy memberships_update on public.clinic_memberships for update to authenticated
  using (private.my_role(clinic_id) = 'clinic_admin')
  with check (private.my_role(clinic_id) = 'clinic_admin');

-- feature_flags: readable registry (keys/defaults are not secrets). Writes via service role / migrations only.
create policy feature_flags_select on public.feature_flags for select to authenticated
  using (true);

-- flag_overrides: members read own clinic; clinic_admin writes own clinic.
create policy flag_overrides_select on public.flag_overrides for select to authenticated
  using (private.is_super_admin() or private.is_clinic_member(clinic_id));
create policy flag_overrides_insert on public.flag_overrides for insert to authenticated
  with check (private.my_role(clinic_id) = 'clinic_admin' and set_by = (select auth.uid()));
create policy flag_overrides_update on public.flag_overrides for update to authenticated
  using (private.my_role(clinic_id) = 'clinic_admin')
  with check (private.my_role(clinic_id) = 'clinic_admin');

-- kill_switches: readable state; writes via service role only (Super Admin tooling).
create policy kill_switches_select on public.kill_switches for select to authenticated
  using (true);

-- audit_log: staff append for own clinic; clinic_admin + super admin read. No update/delete.
create policy audit_insert on public.audit_log for insert to authenticated
  with check (
    actor_id = (select auth.uid())
    and (clinic_id is null or private.is_clinic_member(clinic_id))
  );
create policy audit_select on public.audit_log for select to authenticated
  using (
    private.is_super_admin()
    or (clinic_id is not null and private.my_role(clinic_id) = 'clinic_admin')
    or actor_id = (select auth.uid())
  );

-- super_admins: RLS on, zero policies for authenticated = deny-all direct access (helper-only).
