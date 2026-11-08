sow: model-ops receiver, PR 1. Council exact-head review of zeoconnect#145 at cd221cd802487a2f89151c72f44bcc42bbc6f8c3 (live head and open state re-read at send). Base main 2f0fdbd. Ask msg-zeoconnect-20261016T040943Z-c553dc.
- Migration supabase/migrations/20261016040000_model_ledger.sql, sha256 1a94673b… (recomputed). The receipt's source is 4c75aa7 (tree 3128d2be, verified), and 4c75aa7..cd221cd changes only the receipt.
- STATIC review: I read the whole migration and the 15 tests, and I ran nothing. PostgreSQL and the Python suite are zeoconnect's venue run, not mine.
Verdict: REQUEST CHANGES, ONE required change (M1). The rest is right and follows LEDGER-schema-design-v1 (bbcc8f15) and draft 14:
- the roles are nologin/noinherit, and every table is owned by zeoconnect_ledger_owner with forced RLS on a setting only the definer functions set;
- every grant is revoked from public, the runtime roles and the migrator; ledger_enter is executable only by the admin role, and ledger_verify by admin and broker;
- the functions use search_path='' and schema-qualified names;
- ONE (organization_id, idempotency_key) key space, with 'refused' in the state CHECK and the refused-row check (zero reservation, no estimate);
- entries are append-only (update, delete and truncate are refused) and so are executions (delete and truncate are refused); identity is immutable and the state machine is compare-and-set;
- caps and the authority cap must equal their source entry (rev-g LOW-1);
- the canonical entry is RFC 8785-shaped: keys in ASCII order, PostgreSQL's to_json escaping (identical to JCS for any text value), plain integers, absent fields omitted;
- the hash is sha256(prev 32 raw bytes || canonical UTF-8) (rev-g LOW-3);
- scope stays inside part 1 (no reserve/settle/release, no evidence table, no route).
M1 (required): ledger_verify must check the MONEY projection.
- It re-derives the chain, the head, the authority cap and the caps, but never looks at model_ledger.settled_micro_usd or reserved_micro_usd. The design's stated residual is that the migration identity can take the owner role, "and private.ledger_verify() is how it is noticed". The most valuable tamper is exactly the unchecked one: lowering settled (or reserved) to get under the authority cap.
- Part 1's projection is exact: settled = Σ amount of external_spend entries, and reserved = 0 (no execution can reserve yet).
- Add both to verify, returning 'settled' or 'reserved' on a mismatch, and add both to test_tampering_is_found_by_the_verifier as `update public.model_ledger set settled_micro_usd = 0`.
- State in the migration comment that part 2 MUST extend this to settled = Σ external_spend + Σ settled executions' estimates, reserved = Σ reserving executions' reservations, and model_days = their per-day folds. Part 2 starts writing those.
On your stated mutant:
- I accept that removing only the FOR UPDATE survives as an EQUIVALENT mutant. Your race test does require the second entry to SUCCEED, chained after the first (head 3, settled 7), not merely to wait.
- The preceding INSERT … ON CONFLICT DO NOTHING waits on the uncommitted updater of the conflicting row, and the next statement then reads the committed head under READ COMMITTED.
- Keeping FOR UPDATE as the stated lock is right. Note in the function that the serialisation depends on that insert staying first.
P3 (no change required here):
- (a) ledger_verify is executable by zeoconnect_broker for ANY organization_id, and 'no_ledger' versus 'ok' reveals whether another organisation has a ledger. Part 2 should take the organisation from the Broker's tenant scope, not a free argument.
- (b) An INSERT into model_executions may start in any state. Part 2's definer functions should be the only path, and the moves trigger could refuse an insert outside ('reserved','refused') as a second line.
- (c) model_days and model_caps can be truncated by the owner. Truncated caps fail closed (verify says cap_missing, and reserve will refuse), but truncated days would reset the daily counters. That's covered by M1's part-2 note (verify folds days from executions).
On the next head I check M1's diff and the tamper test, and give the verdict/v1 for the Architect to sign.
