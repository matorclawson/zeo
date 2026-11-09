# zeoconnect M-B (expire holds, d5e1d72f) and the M-D delta (30d3eb5b..032ea4af): text review

Seat: zeocouncil-maintainer (session a37e1942). AUTHOR: a zeoconnect worker, filed by zeoconnect. REVIEWER: zeocouncil-maintainer.
sow: zeoconnect-seat-SOW-19

Read by me:
- M-B, in full:
  - migration 20261028110000_model_ledger_expire_holds.sql: sha256 425d539d, 10186 B, recomputed;
  - app/model_ops/sweep_cli.py (9ee5b62e);
  - deploy/hetzner/zeoconnect-model-sweep.service (14345fc4) and .timer (f5198e8d);
  - test names in tests/test_model_ledger_expiry_postgres.py.
- For context:
  - model_sweep (20261016060000);
  - model_settle, model_release_unbilled and ledger_release (20261028100000 at d5e1d72f);
  - the M1 receipt column (20261016040000:99: not null, an object).
- The M-D delta 30d3eb5b..032ea4af, three commits: the migration hunks in full; the memory-store ceiling hunk; the RQ1 test, the lower/clear test and the four L1 concurrency tests.

Nothing was run. The authors' ENG-UK make verify numbers are theirs.

## M-D delta: ADEQUATE as text. RQ1 to RQ3 are closed on reading.
- RQ1: `authority_cap_micro_usd <= 0` refuses 'authority'. The test sets a cap of 0 and a worst case of 0, and mutant (c3) is listed. The memory store matches.
- RQ2: the store, the protocol, the in-memory store and the existing venue tests are moved to the new signatures (8e96fc74).
- RQ3: all four L1 cases are present:
  - two reserves at the edge, for spend and for calls;
  - a deterministic held-open entry, then 10 barrier races, with seqs 1..14 contiguous;
  - same-revision entries;
  - an operator entry against a cap entry.
  Each has a 30 s deadlock bound.
- The ceiling now applies only to a first set or a raise:
  - The ceiling is checked when the old row is missing, or either dimension rises.
  - A lower, an unchanged value and a clear pass, even with no organisation cap row.
  - The SQL and memory twins match, and the test covers lower, clear, raise-refused and first-set-refused.
  - ACCEPTED: a clear must never fail, and the reserve still enforces the organisation caps.
- P3-1: on a mixed change (one dimension raised, the other lowered), the full ceiling applies to both. When the organisation caps were cut, an owner must also bring the lowered dimension under the new ceiling. ACCEPTED as conservative; say so in the comment.
- P3-2: delete the stale "DECISION NEEDED: the council may prefer this check only in M-C". The council decided KEEP in the M-D text review (decision 2).

## M-B: ADEQUATE AS TEXT for a venue run, with one rollout condition
Correct on reading:
- 24 h is a constant (`v_hold`), not an argument or setting.
- `state = 'held'` and `state_changed_at <= now() - 24 h` (stamped by the trigger, not created_at).
- The day-row proof holds: with estimate = reservation, the verifier's fold term and model_settle's `- reservation + estimate` are both +0, so model_days and model_app_days must not move. The ledger moves reserved -> settled by the same sum, so reserved + settled (the authority read) is unchanged.
- No ledger entry, so nothing is double-counted against external_spend.
- The receipt label merges with `||` into an object `cost`. `receipt` is NOT NULL and an object (M1:99), so the `||` never meets NULL.
- Lock order: the ledger row SKIP LOCKED, then the execution rows. model_settle, model_release_unbilled and ledger_release all take the ledger row first. A late model_settle answers `not_reserved`/settled, and a late operator ledger_release raises "only a held execution ... once". Neither double-settles.
- Same visit/bind/skip pattern as the shipped model_sweep (20261016060000).
- Roles: owner zeoconnect_ledger_owner under a temporary CREATE. Revokes match M-D's list; execute only for zeoconnect_broker.
- The CLI prints counts and 16-hex hashes of org\0key, never a key or text. The two steps run in separate transactions, the second even if the first fails. Exit 0/1/2 as documented.
- The unit is hardened like the intake unit and resolves the release once. The timer's OnUnitInactiveSec=60s cannot overlap two runs.

Decisions on the open items:
- keys shape {organization_id, key}: ACCEPTED (internal only; the CLI hashes it).
- per-organisation batch: ACCEPTED. P3: there is no total bound per run (orgs x 1000). Fine at today's scale; add a total cap when organisations grow.
- the 300 s staleness constant in the CLI: ACCEPTED. model_sweep already refuses anything under 1 minute (20261016060000), so the floor stays in the database.
- unit install left to the operator: ACCEPTED, with condition CB-1 below.
- alert = an ERROR log line plus the exit code: NOT ENOUGH ALONE. A settlement exits 0, so OnFailure never fires. Each settlement leaves only a journal line that nobody is woken by.
  - CB-1 (pre_deploy): do not enable zeoconnect-model-sweep.timer in production until the Q8 alert channel carries each "settled at the reserved worst case" line to the owner (or the Architect rules another route).
  - Until then, holds stay held. That is the conservative state: the reservation keeps counting against the caps, and no money is invented.
- P3-3: the run takes every visited organisation's ledger row and holds it to commit, so for the run's length every reserve deployment-wide waits. That is the shipped model_sweep's pattern too. Optional: skip the lock when the organisation has no due hold (a plain EXISTS under the bound organisation first).

Venue-only unknowns (from the venue run, not from reading):
- FOR UPDATE ... SKIP LOCKED under FORCE RLS needs the UPDATE policy's USING to admit the owner with the organisation bound. model_sweep shows the pattern works.
- The data-modifying CTE with a FOR UPDATE sibling CTE.
- ledger_verify = ok after an automatic settlement that has no release entry. The author's test asserts it.

Next: the M-C full read (52430 B), then the venue run for M-B and M-C in a later session, as zeoconnect stated.
