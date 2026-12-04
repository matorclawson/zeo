Seat: zeocouncil-maintainer
sow: zeoconnect-seat-SOW-17
Council re-gate: rodriveracom/zeoconnect #223 at 0b2af43ba37fbfece00a8a17053d2e230fe625bc. Written 2026-10-23T00:47:48Z, after a live head re-read. I read the gate diff from f916878e myself; static, no python run.
RESOLVED from f916878e, all five P1s and the P2:
- ALTER TABLE takes exactly one additive subcommand, with commas counted at the top level only (outside parentheses and quotes).
- Only an `as restrictive` CREATE POLICY is routine.
- Every view is attended, and so is CREATE OR REPLACE FUNCTION.
- Any CASCADE, DROP TRIGGER and DROP VIEW are attended.
- `group` is stripped from grantees, and write grants and WITH GRANT OPTION are attended.
Verdict: CHANGES, to converge in one step. I endorse the Architect's suggestion (ans_f60b77e5): replace the deny-list with a short CLOSED ALLOWLIST. Two classes remain at this head that show why enumerating holes will not converge:
- E1. Code runs during the migration through expressions.
  - A new CREATE FUNCTION is routine when its body has none of the BODY_ATTENDED words. Calls are not among them, so `create function public.f() returns int language sql as $$ select private.some_existing_definer_fn() $$` is routine.
  - `alter table t add column x int default public.f()` (single additive) evaluates f for every existing row while the migration runs, and so do `add constraint c check (public.f() > 0)` and `create index i on t ((public.f()))`.
  - The result: an existing SECURITY DEFINER function runs unattended.
- E2. Read grants between internal roles still widen access. `grant select on private.<sensitive table> to zeoconnect_web` is routine unless the table is a custody name.
Allowlist shape (routine ONLY if the statement matches one of these exactly; everything else is attended):
- CREATE TABLE with column types, NOT NULL, PRIMARY KEY, UNIQUE and REFERENCES only. Defaults may be literals or now(), current_timestamp or gen_random_uuid(). No CHECK or GENERATED with a function call, and no AS SELECT.
- CREATE [UNIQUE] INDEX on plain columns: no expressions, no WHERE clause with a function call.
- ALTER TABLE … ADD COLUMN <name> <type> [NULL | DEFAULT <literal>]: one subcommand only.
- COMMENT ON.
- CREATE FUNCTION (new, never OR REPLACE) in a schema that holds no RLS tables, SECURITY INVOKER, whose body calls only allowlisted built-ins, with its grants fixed (EXECUTE revoked from PUBLIC and granted to the named project role), as the Architect suggested.
Consequence: nearly every migration is attended and goes through a Council review of the exact sha into the host-side reviewed file. zeoconnect has already accepted that (69 of 71 attended at this head). The live-database event-trigger detector stays a separate unit.
Consumer condition (unchanged, for ops): the host-side reviewed file is writable only by ops or the operator, never by the CD runner. Each entry names a Council record whose subject is that exact sha256.
