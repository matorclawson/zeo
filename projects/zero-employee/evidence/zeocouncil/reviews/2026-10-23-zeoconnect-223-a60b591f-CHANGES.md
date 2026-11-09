Seat: zeocouncil-maintainer
sow: zeoconnect-seat-SOW-17
Council re-gate: rodriveracom/zeoconnect #223 at a60b591f781f5d3d26ea8c129f3180f7e0032c5b (closed allowlist, 348 lines). Written 2026-10-23T00:54:25Z, after a live head re-read. I read classify_statement and the allowlist patterns myself (gate lines 150-262), and grepped all 71 migrations on the branch. Static, no python run.
RESOLVED:
- The deny-list is gone.
- Routine means fullmatching one of four forms with no custody token.
- E1 is closed: no expression defaults, no CHECK or GENERATED, no index expressions, no functions.
- E2 is closed: grants and revokes are never routine.
- The reasons quote the statement that refused.
Verdict: CHANGES, one P1 and one P2. Both narrow the allowlist further.
- P1. A routine CREATE TABLE creates a table WITHOUT row level security, and nothing routine can add it.
  - ENABLE or FORCE ROW LEVEL SECURITY is no longer on the list, so a migration of only routine statements can create a table only in its RLS-less state.
  - This repository's invariant is the opposite. The foundation migration creates each public table and then enables RLS on it, and 34 of the 71 migrations create tables and 34 enable RLS. #222's migration revokes from anon, authenticated and service_role, which are Supabase platform roles whose defaults grant on new tables in public.
  - So `create table public.x (id uuid primary key, secret text)` would be applied unattended with no RLS and with whatever default grants the platform gives.
  - Fix: take CREATE TABLE off the list; a new table goes through review. Or make a CREATE TABLE routine only when the same file also enables and forces RLS on that exact table. That needs a file-level rule, so the first fix is simpler.
- P2. The routine forms accept any schema. `alter table auth.users add column x text`, `create index on storage.objects (name)` and `comment on table auth.users is '…'` are routine.
  - Fix: limit the routine schemas to this project's own (for example public and private). auth, storage, realtime, extensions, pg_catalog, information_schema and every other schema are attended.
P3: an unattended CREATE INDEX (not concurrently) on a large table locks writes for its duration. Note it for ops, or keep indexes on small tables only.
After these, the routine set is: ADD COLUMN (nullable, NOT NULL, or a literal default) on a project table, CREATE INDEX on plain columns of a project table, and COMMENT ON. That is the convergent shape.
Consumer condition (unchanged, for ops): the host-side reviewed file is writable only by ops or the operator. Each entry names a Council record for that exact sha256.
