---
sow_id: ZEOCONNECT-INTEGRATIONS-SOW-1
seat: zeoconnect-integrations
record_kind: assignment-contract-correction
updated: 2026-11-14
---

# M1 R4 complete-view guard correction

sow: ZEOCONNECT-INTEGRATIONS-SOW-1 / Ledger05

Actual Architect primary msg-architect-arch-zci-m1-r4-rls-20261114, November 14, 2026, at 8:44:30 AM UTC, adds a necessary proof to the existing M1 empty-ledger guard. Its recipient supplied the full verbatim body in PRIMARY-M1-R4-RLS-RULING-0844.md, 807 bytes, SHA256 6fb3bc5fff609c16246926b085ed8dfe457672cad21c8b9878937b91fbeb0a6b; issuer read and independently verified those bytes. The primary attributes a Council row-count review; issuer has not independently read or adopted that review as source approval.

The ruling requires R4 to prove it counts all model_executions rows as an already-superuser or BYPASSRLS applying identity. A non-bypassing applying role must not turn hidden rows into a false zero and pass. The migration and venue tests must show refusal with rows invisible to the applying role. This is a finite acceptance correction inside the already assigned application-dimension migration and PostgreSQL contract suite, not a new feature, SOW ordinal, or operating allowance.

## Exact source change and evidence limits

The partial M1 source checkpoint is 7013ceee77c3973261e375728d06828b3b4ef7d9/tree46d049b33739c8373a69c29dabc70f10045dee53. Its supabase/migrations/20261114110000_model_ledger_application_dimension.sql is 59213 bytes, SHA256 a27182acce419f0d4c7e880ee3a84cf3a8e8d6b66129874a1bc278774059a597. Issuer independently read those pinned Git bytes. The text checks an already-superuser/BYPASSRLS current applying identity, then locks and globally counts model_executions before later owner-role changes or DDL. This textual receiving is not semantic security acceptance, PostgreSQL execution, or a full source gate.

This substantive guard source supersedes the M1 renumber-only checkpoint of 59119 bytes/SHA256 1c9fbf56d530e9ff8b4b606331301ffa40145467c5de3446bde70f7396546c39. That earlier value remains historical evidence; the renumber ruling did not approve these later changed bytes. No old source, migration, native venue, or review PASS transfers. Owner reports 22 registered venue cases, including hidden-row and non-bypassing visible-zero refusal, but no SQL or tests run at this receiving cutoff. The existing tests/test_model_ledger_app_dimension_postgres.py and exact venue registration may carry these meaningful controls under the existing allocation; do not weaken enumeration, admission, or the original R4 refusal.

## Unchanged order and operator boundary

Strict version order remains `20261114090000` (merged), `20261114100000_rasa_license.sql` (L1), then `20261114110000_model_ledger_application_dimension.sql` (M1). L1's 12815-byte/SHA256 c7d203fb13301d2720726142e1fc0959c8c9335fdb5bb6e0258ca0b247595438 SQL is unchanged by this M1 correction. Neither unmerged slice delays `20261114090000`. The ops default refuses when a later version is already applied.

No privilege is granted to make the check pass. Do not remove FORCE, grant BYPASSRLS/superuser, alter the guard, or backfill rows under this record. Any refused applying identity or nonzero global execution count holds M1. Ops' existing Do714 v2 count packet remains the only operator line after both-reader assessment; Integrations' query is input only, not another line. A zero preflight count is a point-in-time observation and never replaces the in-transaction apply-time R4 guard.

Normal exact-current-head owner qualification, PostgreSQL venue, independent readers, signature, and source integration remain outstanding unless separately evidenced. Actual operator database read/apply, credentials, host settings, deployment, and consumer acceptance are independent stages; this documentary correction performs none. Retain original native-job outcomes and do not dispatch a duplicate to replace an admitted earlier run. Existing records and heads remain unchanged; normal additive filing of this precise later correction carries no approval across changed bytes.
