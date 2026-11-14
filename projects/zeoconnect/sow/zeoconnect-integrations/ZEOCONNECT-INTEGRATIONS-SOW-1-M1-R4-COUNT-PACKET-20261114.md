# M1 R4 four-table read-only count packet

sow: ZEOCONNECT-INTEGRATIONS-SOW-1

November 14, 2026. Primary: Architect msg-architect-arch-zci-renumber-l1m1-20261114. Request: both readers read the exact bounded count payload and the Ops-bound operator line; only then the operator runs it. This record executes nothing and authorizes no credential read or database connection by this seat.

Payload: M1-R4-READONLY-COUNTS-v1.sql, 994 bytes, SHA256 2b95269df12344b4a0e1e7c782b0aa0d4b59aa33d503ca4288112790a7c5a617, in the existing ITAM evidence root. It is one repeatable-read read-only transaction; four exact aggregate counts only, no row/credential/model text, no DDL/DML, no SET ROLE, no grant, no policy or FORCE-RLS alteration. Timeouts: per statement5s, lock1s, idle transaction10s. An error/timeout/refused role is a failed preflight, never a zero count.

SET LOCAL row_security=off is an error-on-filter guard, not a bypass. PostgreSQL17 documents this behavior at https://www.postgresql.org/docs/17/ddl-rowsecurity.html and https://www.postgresql.org/docs/17/runtime-config-client.html . The operator must already hold the approved complete-view migration identity; no privilege is added. No tenant filter is supplied, because R4 refuses ANY model_executions row across the database. Other table counts provide context and do not weaken that guard. A zero observed count is a point-in-time preflight, never a substitute for the migration's own original in-transaction R4 assertion at apply time.

Candidate argv SHAPE only, not an executable operator line yet: existing approved Ops PostgreSQL transport plus `psql -X -v ON_ERROR_STOP=1 -P pager=off -f <exact pinned SQL path>`. Ops must bind the actual intended host/database/migration identity through its existing supported auth route, return only the nonsecret route/target identity and exact literal operator line, and pin the SQL hash before any run. Do not invent a service profile, put a connection string/password in argv, echo a secret/environment, create a credential file, fall back to a local database, or execute the unbound shape. The final target-bound line and its guard must receive both readers before Architect/operator execution. This specific missing binding belongs to zeoconnect-ops, not an estimate request.

M1 now uses unmerged20261114110000_model_ledger_application_dimension.sql,59119B/SHA1c9fbf56d530e9ff8b4b606331301ffa40145467c5de3446bde70f7396546c39, unchanged SQL/R4 guard. It follows merged090000 and unmerged L1100000 in strict version order. If model_executions is nonempty, M1 application-dimension apply remains held: no guard removal, backfill, deletion, tenant narrowing, or fabricated empty result. Return that substantive conflict to the Architect/maintainer. L1 and the already-merged090000 are not made dependent on a false empty-ledger claim.

Review requested: Council through the existing Ledger design case, plus zeoreviewer independent read. Scope is this readonly preflight payload and eventual bound line, not source approval or a new live model grant. Ops may prepare the binding while readers assess the payload; no database access occurs until both readers and the operator path are satisfied.

## Exact SQL payload

```sql
-- Read-only preflight evidence for M1 R4, not a migration or apply instruction.
-- sow: ZEOCONNECT-INTEGRATIONS-SOW-1
-- Exact operator target/auth transport must be bound by Ops and both readers.
BEGIN TRANSACTION ISOLATION LEVEL REPEATABLE READ READ ONLY;
SET LOCAL statement_timeout = '5s';
SET LOCAL lock_timeout = '1s';
SET LOCAL idle_in_transaction_session_timeout = '10s';
-- This does NOT bypass RLS. A role subject to RLS must error instead of
-- reporting a filtered count as a global zero. No role/policy/table is changed.
SET LOCAL row_security = off;
SELECT 'public.model_caps'::text AS table_name, pg_catalog.count(*) AS exact_rows
  FROM public.model_caps
UNION ALL
SELECT 'public.model_days'::text, pg_catalog.count(*) FROM public.model_days
UNION ALL
SELECT 'public.model_executions'::text, pg_catalog.count(*) FROM public.model_executions
UNION ALL
SELECT 'public.model_ledger_entries'::text, pg_catalog.count(*) FROM public.model_ledger_entries
ORDER BY table_name;
COMMIT;
```
