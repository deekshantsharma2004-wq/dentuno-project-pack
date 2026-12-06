// Generates supabase/migrations/0002_seed_feature_flags.sql from the single
// source of truth: src/lib/flags/registry.ts (Guardian F3 — no hand-copied rows).
// Run: node scripts/gen-seed.mjs
import { writeFileSync } from "node:fs";
import { ALL_FLAGS } from "../src/lib/flags/registry.ts";

const esc = (s) => s.replaceAll("'", "''");

const rows = ALL_FLAGS.map(
  (f) =>
    `  ('${esc(f.key)}', '${f.kind}', ${f.defaultOn ? "true" : "false"}, '${esc(f.owner)}', ${
      f.removeBy ? `'${f.removeBy}'` : "null"
    }, '${esc(f.description)}')`,
).join(",\n");

const sql = `-- Dentuno seed — feature_flags registry rows (generated, do not hand-edit)
-- Source: src/lib/flags/registry.ts via scripts/gen-seed.mjs (single source).
-- Phase 1 = 62 features + 4 integration switches. NEVER features have no row.
-- Idempotent: safe to re-run; registry changes flow through a new seed run.

insert into public.feature_flags (key, kind, default_on, owner, remove_by, description)
values
${rows}
on conflict (key) do update set
  kind = excluded.kind,
  default_on = excluded.default_on,
  owner = excluded.owner,
  remove_by = excluded.remove_by,
  description = excluded.description,
  updated_at = now();
`;

writeFileSync(new URL("../supabase/migrations/0002_seed_feature_flags.sql", import.meta.url), sql);
console.log(`seed written: ${ALL_FLAGS.length} flags`);
