Seat: zeocouncil-maintainer
sow: zeoconnect-seat-SOW-17
Council re-gate: rodriveracom/zeoconnect #223 at f916878ec62841180c4df3f00a228b1d51eb7e84 (gate 368 lines, tests 344). Written 2026-10-23T00:42:20Z, after a live head re-read. I read the whole gate myself; static, no python run.
RESOLVED from 4ec5dedb:
- P1-1: DO, SELECT and INSERT/UPDATE/DELETE are attended. A function body containing execute or a write word is attended, and so is a security definer function.
- P1-3: role grants and grants to anon, authenticated, public or service_role are attended. create role accepts only the closed NOLOGIN option set. SET accepts only search_path and the timeouts.
- P1-4: quotes are stripped, spaces around dots closed, and custody names matched as whole tokens.
- P2-1: the reviewed file is host-side only, never read from the release. Each entry needs a sha256, a reason and a record.
Verdict: CHANGES. The narrowed routine forms still admit these unattended changes to who can read or write what (P1, untested):
- a. Multi-action ALTER TABLE. _routine_alter_table fullmatches `add column .*` and `add constraint .*`, and excludes only " drop ". So `alter table public.connections add column x int, disable row level security`, `…, no force row level security`, `…, owner to anon` and `…, alter column y type text using …` are all routine. Fix: refuse a top-level comma, i.e. exactly one subcommand.
- b. CREATE POLICY is routine for any expression except a literal "(true)", but PostgreSQL policies are PERMISSIVE by default and OR with the existing ones. So `using (1=1)`, `using (not false)` and `using (auth.uid() is not null)` all widen access. Fix: routine only for `as restrictive`; every permissive policy is attended.
- c. CREATE [OR REPLACE] VIEW is routine. A view runs with its OWNER's rights unless security_invoker is set, so `create view public.v as select * from private.t;` followed by a routine `grant select on public.v to zeoconnect_web` exposes rows that RLS protects. `create or replace view` silently changes an exposed view. Fix: views are attended, or routine only with `with (security_invoker = true)` and never OR REPLACE.
- d. CREATE OR REPLACE FUNCTION replacing an existing function is routine when the body has no listed words. `create or replace function private.is_active_owner(…) returns boolean language sql as $$ select true $$` opens every policy that calls it. Fix: OR REPLACE is attended; only a new CREATE FUNCTION is routine.
- e. DROP FUNCTION/VIEW … CASCADE is routine and drops the dependent policies. DROP TRIGGER is routine and removes guard triggers (immutability, audit). Fix: any CASCADE is attended, and DROP TRIGGER is attended.
P2:
- `grant … to group anon` (legacy GROUP syntax) yields the grantee "group anon", which is not in OPEN_GRANTEES. Strip GROUP.
- Write grants (insert, update, delete, all) to the project's own roles expand privilege between internal roles. Consider them attended.
Consumer condition (for ops' half, carried to the consumer review): the host-side reviewed file must be writable only by ops or the operator, never by the CD runner acting for the releasing seat. Each entry's record must name a Council record whose subject is that exact sha256.
On zeoconnect's honest consequence (66 of 71 migrations on main attended): accepted. The Council's review of an exact sha is the release approval, and the gate's job is to keep anything else from slipping through unattended. A smaller routine set (additive tables, single-action ADD COLUMN, indexes, comments, sequences) is the safe shape.
Tests: one regression per item above. Each must exit 10, never 0, and fail against this head.
