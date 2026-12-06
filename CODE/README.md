# Dentuno

WhatsApp-first clinic OS for dental clinics. Flat pricing. Works alongside a
clinic's existing website (booking link + QR + optional one-line widget).

## Status

Lane A foundation: database schema with row-level security, fail-closed
authentication, and the feature toggle engine. Clinic screens (Lane B),
patient contact (Lane C) and platform tools (Lane D) follow in order.
Nothing here is a finished product yet.

## Stack

- Next.js 16 (App Router) + React 19, TypeScript strict
- Supabase (Postgres + Auth) — shared database, `clinic_id` + `branch_id` on
  every tenant table, RLS deny-by-default
- Auth: `@supabase/ssr` cookie sessions, server-only pattern (httpOnly
  cookies, `getClaims()` verification). See
  `docs/M141_SESSION_STORAGE_DECISION.md`.
- Tests: Vitest (toggle matrix, fail-closed rules) + live 2-clinic isolation
  suite (needs a staging Supabase project)

## Run locally

```bash
cp .env.example .env.local   # fill from your Supabase project settings
npm install
npm run dev
npm test
npm run typecheck
```

## Rules that shape this codebase

- One clinic's data must never reach another clinic. Every new table ships
  with the 2-clinic isolation test passing.
- Unknown feature, role or clinic always resolves to OFF / deny.
- Reads are never blocked by a toggle; writes are refused cleanly with an
  audit row. Turning a feature OFF never deletes data.
- Secrets live in environment variables only. The secret key never reaches
  the browser.
- Migrations run through CI only. Production is read-only for automation.
