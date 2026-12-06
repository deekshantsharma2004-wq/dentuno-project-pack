-- Dentuno Lane D — 0011 (2026-12-05): platform backend.
-- Clinic subscriptions + platform invoices (per-clinic billing records),
-- trial-claim guard (M-119 trial farming), Super Admin support-enter audit.
-- No payment provider wiring here (Razorpay = later founder step); billing
-- rows are the record the provider webhooks will reconcile against.
-- Super Admin 2FA (M-60) is an auth-layer launch gate, not schema.

create table public.clinic_subscriptions (
  id uuid primary key default gen_random_uuid(),
  clinic_id uuid not null unique references public.clinics(id),
  plan text not null default 'trial' check (plan in ('trial', 'paid')),
  status text not null default 'trialing'
    check (status in ('trialing', 'active', 'past_due', 'cancelled')),
  trial_ends_at timestamptz,
  current_period_end timestamptz,
  provider text not null default 'manual' check (provider in ('manual', 'razorpay')),
  provider_ref text check (char_length(provider_ref) <= 200),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
alter table public.clinic_subscriptions enable row level security;
revoke all on public.clinic_subscriptions from anon, authenticated;
grant select, insert, update on public.clinic_subscriptions to authenticated;
create policy subs_select on public.clinic_subscriptions for select to authenticated
  using (private.is_super_admin() or private.is_clinic_member(clinic_id));
create policy subs_insert on public.clinic_subscriptions for insert to authenticated
  with check (private.is_super_admin());
create policy subs_update on public.clinic_subscriptions for update to authenticated
  using (private.is_super_admin())
  with check (private.is_super_admin());
create trigger clinic_subscriptions_touch before update on public.clinic_subscriptions
  for each row execute function private.touch_updated_at();

create table public.platform_invoices (
  id uuid primary key default gen_random_uuid(),
  clinic_id uuid not null references public.clinics(id),
  invoice_no text not null check (char_length(invoice_no) between 1 and 40),
  period_start date not null,
  period_end date not null,
  amount_paise bigint not null check (amount_paise >= 0),
  tax_paise bigint not null default 0 check (tax_paise >= 0),
  total_paise bigint not null check (total_paise >= 0),
  status text not null default 'issued' check (status in ('issued', 'paid', 'void')),
  due_at date,
  paid_at timestamptz,
  provider_ref text check (char_length(provider_ref) <= 200),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  constraint platform_invoice_total_matches check (total_paise = amount_paise + tax_paise),
  constraint platform_invoice_period_valid check (period_end >= period_start),
  unique (clinic_id, invoice_no)
);
create index platform_invoices_clinic_idx on public.platform_invoices (clinic_id, status);
alter table public.platform_invoices enable row level security;
revoke all on public.platform_invoices from anon, authenticated;
grant select, insert, update on public.platform_invoices to authenticated;
create policy pinv_select on public.platform_invoices for select to authenticated
  using (private.is_super_admin() or private.is_clinic_member(clinic_id));
create policy pinv_insert on public.platform_invoices for insert to authenticated
  with check (private.is_super_admin());
create policy pinv_update on public.platform_invoices for update to authenticated
  using (private.is_super_admin())
  with check (private.is_super_admin());
create trigger platform_invoices_touch before update on public.platform_invoices
  for each row execute function private.touch_updated_at();

-- Trial-farming guard (M-119): one trial per phone and per email, ever.
-- Service-role only (signup runs through a server route); unique
-- constraints are the enforcement, not app checks.
create table public.trial_claims (
  id uuid primary key default gen_random_uuid(),
  clinic_id uuid not null references public.clinics(id),
  phone text not null unique check (phone ~ '^[0-9]{10}$'),
  email text not null unique check (email = lower(email) and char_length(email) between 3 and 254),
  claimed_at timestamptz not null default now()
);
alter table public.trial_claims enable row level security;
revoke all on public.trial_claims from anon, authenticated;

-- Super Admin support-enter audit: every entry into a clinic's data for
-- support is recorded with a reason (DPDP accountability). Super Admin
-- has NO routine policy on patient tables; this log is the exception path.
create table public.support_access_log (
  id uuid primary key default gen_random_uuid(),
  clinic_id uuid not null references public.clinics(id),
  super_admin_id uuid not null references public.profiles(id),
  reason text not null check (char_length(reason) between 5 and 500),
  entered_at timestamptz not null default now(),
  exited_at timestamptz
);
create index support_access_clinic_idx on public.support_access_log (clinic_id, entered_at desc);
alter table public.support_access_log enable row level security;
revoke all on public.support_access_log from anon, authenticated;
grant select, insert, update on public.support_access_log to authenticated;
create policy support_log_select on public.support_access_log for select to authenticated
  using (private.is_super_admin());
create policy support_log_insert on public.support_access_log for insert to authenticated
  with check (private.is_super_admin() and super_admin_id = (select auth.uid()));
create policy support_log_update on public.support_access_log for update to authenticated
  using (private.is_super_admin())
  with check (private.is_super_admin());
