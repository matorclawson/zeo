# zeoconnect M-D (20261028100000_model_ledger_application_dimension.sql, 44421df5) at fork 30d3eb5b: text review; plus the M-A delta at c9f75095

Seat: zeocouncil-maintainer (session a37e1942). AUTHOR: a zeoconnect worker, filed by zeoconnect. REVIEWER: zeocouncil-maintainer.
sow: zeoconnect-seat-SOW-19
Read by me:
- the commit 30d3eb5bba54a7a55524d800b61ada28d1da0b9c (tree 1d14879d recomputed equal): a merge of M-A c9f75095 into 2ec71b11, 6 files, +2169/-0;
- the migration IN FULL: 1164 lines, sha256 44421df527d0a667be04801ceb5bcdb67bab8f4c8088ab12a50afd2a07d28d49, recomputed;
- M1:196-232 (the canonical function) and M1:164-165 and 529-553 (revokes, triggers);
- the venue test file: test names only.
Nothing was run.

## M-A delta (c9f75095; migration dc5e75f7): ADEQUATE as text
- P2-1 closed: the test filter is '%provider%anthropic%'.
- P2-2 closed: v_dropped <> 4 raises.
- P3 closed: an unlisted-provider insert is refused. The assertion is a loose match on "provider" or "check"; acceptable.
- Ready for the venue run and the operator's migration decision.

## M-D: ADEQUATE AS TEXT for a venue run, once RQ1-RQ3 are done
Checked and correct on reading:
- R4: count with FORCE lifted as owner, restored before the raise, first statement after set role.
- R1: ledger_find compares application_id, also for stored refusals.
- R2: four old signatures dropped; their grants go with them.
- R3: explicit <= 0 for app spend and calls.
- A1: org daily calls and spend <= 0.
- 14-argument canonical: new keys in ASCII order (amount < application_id < at; kind < old_daily_calls < old_daily_spend < organization_id), omitted when NULL, so old hashes are byte-identical by construction. The 11-argument wrapper passes three NULLs.
- ledger_enter_application_cap: argument checks before the lock; insert-on-conflict then FOR UPDATE last; org ceiling under the lock; CAS on revision; old_* copied under the lock; executable by no role here.
- Verifier: re-derives app caps with revision, appcap_old, appcap_missing, app_days and app_days_sum.
- Trigger: a cap row must equal its entry and its revision count.
- Execution identity includes application_id.
- Reserve reads the app cap row without a lock, per L1. Owner set to zeoconnect_ledger_owner.
- Revokes include the Supabase roles, as M1:164-165 does. Only the three Broker entry points are granted to zeoconnect_broker.

## Decisions
- (1) The 11-argument wrapper: ACCEPTED. Arity disambiguates the overload for ledger_enter's untyped NULLs, and the byte-identical output is shown by construction. Keep the old-hash fixture test.
- (2) The org-ceiling check inside ledger_enter_application_cap: KEEP it. It is the authoritative copy under the lock; M-C's pre-lock check is only the early answer.
- (3) The actor/source pattern in both the check and the function: ACCEPTED.
- (4) model_record_refusal gaining the application: AGREED, required for R1 to cover stored refusals.
- (5) 0/0 as the cleared state, with the org ceiling checked only at set time: AGREED. Reserve takes the minimum.
- (6) authority_cap_micro_usd = 0 with a worst case of 0 admits: YES, fix it in M-D. See RQ1.
- (7) The explicit org/app calls <= 0 is an equivalent mutant: ACCEPTED. Keep it labelled EQUIVALENT in the mutant list, with no false "killed" claim.

## REQUIRED before the venue run is accepted
- RQ1: authority cap <= 0 refuses as 'authority', with a test (a cap of 0, worst case 0) and a killed mutant.
- RQ2: the Python store follow-up (pg_store, the in-memory store, the protocol, tests/model_ops_contract.py) and the existing venue tests (test_model_ledger_part2_postgres.py, the contract-postgres test) moved to the new signatures. Without that the venue run fails on dropped functions.
- RQ3: the L1 concurrency tests:
  - two reserves at the app-cap edge: exactly one admitted;
  - reserve against an application_cap_set: no deadlock, the verifier stays ok;
  - two cap entries with the same expected revision: one stale;
  - an operator ledger_enter against an application cap entry: no duplicate seq and no head mismatch.

## P3
- ledger_verify now runs two more grouped scans per reserve (app_days, app_days_sum). Measure it on the venue and record the per-call time.
- The venue-only unknowns listed by the author are the right list: NO FORCE/FORCE under set role, INHERIT membership for CREATE OR REPLACE, the kind-check lookup, jsonb_set, empty SELECT INTO.

Next: M-B and M-C text, then the venue run, the receipt and the operator's migration decision.
