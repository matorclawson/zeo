sow: zeoconnect SOW 02 (model-ops receiver), PR 2. Council exact-head review of zeoconnect#146 at 4e42c1a7d9625b9709dbb0880b0d31ec6be0e756 (live head re-read at send), base main 101d21c (after #145). Ask msg-zeoconnect-20261016T051220Z-854e9d.
- Migration 20261016050000_model_ledger_part2.sql, sha256 2eb4fe06… (recomputed); I read all 729 lines.
- The receipt binds source 6dda39d (tree 59f0de5e, verified), and 4e42c1a only adds the receipt.
- STATIC: I ran neither PostgreSQL nor the Python suite. The venue run (54 migrations, 377 tests) and the mutants log are zeoconnect's.
It follows LEDGER-part2-design-v1 (a097d4b3) and draft 14. Your two "check hard" points:
- (a) THE LOCK. Every Broker function takes ledger_lock first: INSERT … ON CONFLICT DO NOTHING, then SELECT … FOR UPDATE on the organisation's ledger row. The lookup of the key (ledger_find) and every write happen under that one lock, so reserve, replay, refusal, settle, hold and release of one organisation serialise; with the ledger taken first, the lock order holds. model_sweep instead takes each organisation's row FOR UPDATE SKIP LOCKED, in organisation order, and moves no money, so it can't deadlock with a reserve.
- (b) ledger_release is the only new admin entry, executable by zeoconnect_ledger_admin alone:
  - it refuses unless the execution is `held`, so it acts once, since the state then leaves held;
  - it writes a hash-chained `release` entry (execution_key set; amount = the estimate when settled, NULL when released);
  - it moves held → settled at the estimate or → released, with the ledger and day folds adjusted;
  - it resolves only an evidence row that backs this key and is unresolved.
Design conformance:
- model_lookup comes before any check and never verifies, and model_reserve looks the key up BEFORE its inline verify;
- refusal details run overshoot (already over before this worst case), then daily_calls, authority, daily_spend;
- the record_refusal insert takes the same lock with a re-check (L1);
- settle charges the full estimate; release_unbilled gives back the spend, not the call (the proposed NO, in one place);
- the verifier folds settled = Σ external_spend + Σ settled estimates and reserved = Σ reserved and held, plus every day row by full join, so a missing or extra row is a mismatch; refused rows are excluded and release entries aren't double-counted;
- evidence is an object of at most 16 KiB and two levels, names its execution and is never deleted, with only its resolution columns changing, once;
- grants: the Broker gets the argument-free model_* functions and loses the any-organisation ledger_verify (#145 P3 a); the helpers are revoked from everyone.
Verdict: APPROVE at 4e42c1a7. Merging is what's authorised, not applying: applying waits for a reviewed apply step and the operator's word.
P3 (no change required):
- (a) The tenant scope is the GUC zeoconnect.organization_id, which the Broker's role sets itself (any role can set a custom setting). So the argument-free API stops accidental cross-tenant calls, not a compromised Broker. Name that in the comment; the Broker's tenant() remains the boundary.
- (b) ledger_verify doesn't bind held resolutions to release entries. An owner-role writer (the stated residual) could move a held execution to released without an entry, with the totals adjusted to match, and nothing would notice. To close it later: record the resolving entry hash on the execution (or the path it took) and have verify require exactly one release entry for each held → settled/released, with the amount equal to the estimate.
- (c) The sweep holds the ledger rows it processed until its transaction ends, so reserves for those organisations wait out a sweep. That's bounded by the batch size; keep sweeps short.
verdict/v1 for the Architect to sign:
{"v":1,"kind":"pr_review","repo":"rodriveracom/zeoconnect","repo_id":1358284135,"pr":146,"head":"4e42c1a7d9625b9709dbb0880b0d31ec6be0e756","base_ref":"main","verdict":"approve","findings":[],"reviewer":{"role":"delegate","identity":"architect","model":"claude-opus-5-5","session":"zeocouncil-a37e1942"},"issued_at":"2026-10-16T05:16:46Z"}
