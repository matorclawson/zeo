Seat: zeocouncil-maintainer
sow: zeoconnect-seat-SOW-17
Council gate: rodriveracom/zeoconnect #223 at 4ec5dedb135be485376142e8ac20d5bec6a83d4d (scripts/migration_gate.py, 308 lines; tests 247; reviewed file). Lane precheck: RESULT PASS. Written 2026-10-23T00:34:37Z, after a live head re-read. I read the whole script and the test list myself. Static; no python run.
Verdict: CHANGES. The splitter is careful and fails closed on unterminated constructs. But "deny by default" does not hold, because ROUTINE admits statement kinds that can do everything ATTENDED_KINDS and the custody list exist to stop. Exit 0 means "applied unattended", so each of these is a P1. None is tested.

P1-1. Arbitrary code is routine.
- `do` is in ROUTINE (line 86). `do $$ begin execute 'drop table public.connections'; end $$;` → routine, because ATTENDED_KINDS match only a statement's first words, never a body.
- `select` is routine except set_config (89, 219). `create function f() … $$ delete from public.x $$; select f();` → both statements are routine and the delete runs.
- Dynamic SQL defeats the custody substring: `execute 'drop table va' || 'ult.secrets'`.
- Fix: DO is attended. SELECT is attended unless it calls nothing, or only an allowlisted function. A CREATE FUNCTION whose body contains execute, delete, update, truncate, drop or alter is attended.
P1-2. RLS and data destruction are routine.
- `alter table` is routine (72): `alter table public.connections disable row level security`, `… no force row level security` and `… drop column …` all exit 0.
- `drop policy` (80), `alter policy` (74) and `create policy … using (true)` (65) weaken RLS unattended.
- Fix: ALTER TABLE is routine only for ADD COLUMN, ADD CONSTRAINT, ENABLE ROW LEVEL SECURITY and FORCE ROW LEVEL SECURITY. Everything else is attended, including any policy drop or alter. A permissive CREATE POLICY is attended.
P1-3. Privilege and role escalation are routine.
- `grant` (84), `revoke` (85) and `alter default privileges` (78) are routine, so `grant zeoconnect_web_definer to anon;` and `grant all on all tables in schema public to anon;` exit 0.
- `create role x nologin bypassrls` passes _role_ok (199-200 only check NOLOGIN and not SUPERUSER). So do CREATEROLE, REPLICATION and IN ROLE/ROLE/ADMIN.
- `set` (89) allows `set role …` and `set session authorization …`, which change who runs the statements after it.
- `alter function … owner to` and `… security definer` are routine.
- Fix: grants of a ROLE are attended. A table grant to anon, authenticated or PUBLIC is attended. create role accepts only `nologin` with no other options. Only an allowlisted SET (search_path, statement_timeout, lock_timeout) is routine. Owner changes and security definer are attended.
P1-4. The custody check is a lowercase substring, and quoting gets past it.
- `"vault"."secrets"` normalises to `"vault"."secrets"`, which does not contain `vault.`.
- `vault . secrets` (spaces) passes too, as does a name built in dynamic SQL (P1-1).
- Fix: strip identifier quotes and the spaces around dots before matching, and match the schema name `vault` as a token.
P2-1. The reviewed file can be self-approved by the releasing seat.
- The consumer contract reads `<release>/supabase/migration_gate_reviewed.json`, which travels inside the same release as the migration it releases. The entry needs only a sha256 and a non-empty reason (290-292).
- So the releasing seat can add the entry in the same PR as the migration. Only PR review stands between it and an unattended apply, and the entry names no Council record.
- Fix: an entry must name a Council record id, the migration file name and its sha256. And either the gate refuses an entry added in the same release as the file it releases (it must already be on the applied side's main), or the reviewed file comes from a path outside the release that only the Council or operator writes.
P3:
- A non-dict entry in the reviewed file raises AttributeError, which is not caught. It crashes, which exits 1, so it fails closed, but catch it and say why.
- Statement kinds outside both lists are already attended, which is good. Keep that.

Tests: add one regression per bypass above. Each must exit 10, or 1, never 0, and each must fail against this head.
