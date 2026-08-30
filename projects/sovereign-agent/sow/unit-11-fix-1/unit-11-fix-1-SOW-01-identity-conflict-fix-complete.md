---
sow: unit-11-fix-1
project: sovereign-agent
rev: a
n: 1
schema_rev: 17
incarnation: f35490eb
created: 2026-08-30
updated: 2026-08-30
supersedes:
requested_by: "spawn message from Master citing Principal's CHANGES_REQUESTED finding F-U11-1 on PR #44 (Unit 11: Store expansion, Chapters 8-12, pilot-start mechanism), independently reproduced by Master before routing to this stream"
status: HANDOVER
lifecycle: HANDOVER
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zeroemployeeorg/sovereign-agent
work_worktree: /Users/rodbot/code/zeroemployeeorg/sovereign-agent
branch: unit-11/store-expansion-pilot-start
last_host: rodbot-desktop
last_head_sow_repo: 3ca045a3
last_head_work_repo: b1c8a2c
issue_first: false
standdown_cause: DOD-MET
standdown_ground: "full gate green at sovereign-agent@b1c8a2c (uv run pytest tests/test_pilot.py -> 11 passed; make verify -> ruff format/check clean, mypy clean, 355 passed/9 deselected, runtime-deps -> pydantic only, source budget unchanged 27/40|6208/6250|7/30, CLI --help/doctor/demo all pass; verify_curriculum.py run twice consecutively -> 'curriculum sound: 13 chapters, 13 exercises executed, all links resolve' both times; git diff --check -> exit 0) -- all commands re-run and read directly this session at the exact committed HEAD, not assumed from a prior turn. Own mutation-check pass complete: mutation applied, landed via diff, both new tests caught it (9 pre-existing tests stayed green), restored byte-identical (diff exit 0), gate reconfirmed green. Master's own independent reproduction of this fix and its mutation/concurrency proofs, per standing project discipline, is the next act -- not performed by this stream."
next_three_acts: ["Master independently reads this diff (git diff bf21a6666bc4dfe7270266e909459e97ad577442..b1c8a2ca0e3b815f21c2c5772de0f972d174a5ef -- confined to src/reference_organizations/store/pilot.py and tests/test_pilot.py only) and independently reproduces the mutation-check from scratch, per standing project discipline that does not accept a stream's own claimed mutation as sufficient", "Master independently re-runs the two new tests plus the full tests/test_pilot.py suite and the full gate (uv run pytest tests/test_pilot.py -q; make verify; verify_curriculum.py x2; verify_source_budget.py; git diff --check) against sovereign-agent@b1c8a2c", "Master decides whether to push this commit to origin/unit-11/store-expansion-pilot-start and update PR #44 with it, or request further changes -- this stream did not push and did not touch the PR"]
ledger:
  - claim: pilot-identity-conflict-collision-now-compared-not-bare-replayed
    state: SHIPPED
    commit: sovereign-agent@b1c8a2c
    check: "src/reference_organizations/store/pilot.py's start_pilot, on a pilots.pilot_id collision, now reads the canonical row via _read_pilot FIRST, then compares store_org_id/pilot_profile_id/evidence_namespace against the incoming request; returns the idempotent replay only when all three match exactly; raises Refusal(category='pilot_identity_conflict') otherwise, matching the existing pilot_already_active Refusal construction shape (message, reason, inspection command, remedy, category=) a few lines below in the same function"
    gate: "uv run --python 3.14 pytest tests/test_pilot.py -q"
  - claim: refusal-leaves-original-row-slot-and-event-completely-unchanged
    state: SHIPPED
    commit: sovereign-agent@b1c8a2c
    check: "new test_a_colliding_pilot_id_with_different_identity_is_refused_not_replayed asserts, after the Refusal, exactly one pilots row exists with the FIRST caller's own store_org_id/pilot_profile_id/evidence_namespace unchanged, exactly one pilot.started event exists, and active_pilot_id(db) still returns the original pilot_id -- the Refusal fires inside the pilots-INSERT's own except block, before the active_pilot INSERT is ever attempted, so this is naturally atomic (same db.immediate() rollback contract already proven for pilot_already_active), verified explicitly rather than merely asserted"
    gate: "uv run --python 3.14 pytest tests/test_pilot.py -q"
  - claim: sequential-mismatch-test-added
    state: SHIPPED
    commit: sovereign-agent@b1c8a2c
    check: "test_a_colliding_pilot_id_with_different_identity_is_refused_not_replayed in tests/test_pilot.py: same pilot_id, different store_org_id/pilot_profile_id/evidence_namespace on the second call -> pytest.raises(Refusal) with category == 'pilot_identity_conflict', durable state unchanged"
    gate: "uv run --python 3.14 pytest tests/test_pilot.py -q"
  - claim: concurrency-dual-added-real-two-connections
    state: SHIPPED
    commit: sovereign-agent@b1c8a2c
    check: "test_two_real_processes_racing_the_same_pilot_id_with_conflicting_identity_produce_one_winner in tests/test_pilot.py: two genuinely separate Database connections opened against the same file, racing via threading.Barrier on the SAME pilot_id with conflicting store_org_id/pilot_profile_id/evidence_namespace -- structural precedent test_two_real_processes_starting_different_pilots_produce_exactly_one_winner reused exactly, not a new pattern; asserts sorted(outcomes) == ['refused','won'], the refused side's error.category == 'pilot_identity_conflict', and exactly one canonical pilots row and one pilot.started event exist afterward"
    gate: "uv run --python 3.14 pytest tests/test_pilot.py -q"
  - claim: own-mutation-check-complete-broke-caught-restored
    state: SHIPPED
    commit: sovereign-agent@b1c8a2c
    check: "pristine fixed pilot.py backed up; mutated to strip the identity comparison back to a bare `return _read_pilot(db, pilot_id)` on any pilots collision (matching the Principal's exact named defect shape); diff against the pristine backup confirmed the mutation landed; uv run pytest tests/test_pilot.py -q -> 2 failed (both new tests: test_a_colliding_pilot_id_with_different_identity_is_refused_not_replayed and test_two_real_processes_racing_the_same_pilot_id_with_conflicting_identity_produce_one_winner), 9 passed (all pre-existing tests stayed green under the mutation); pristine file restored via cp, diff against backup -> exit 0 (byte-identical); uv run pytest tests/test_pilot.py -q -> 11 passed again"
    gate: "uv run --python 3.14 pytest tests/test_pilot.py -q"
  - claim: scope-confined-to-pilot-py-and-test-pilot-py-only
    state: SHIPPED
    commit: sovereign-agent@b1c8a2c
    check: "git diff --stat bf21a6666bc4dfe7270266e909459e97ad577442 HEAD -> exactly two files: src/reference_organizations/store/pilot.py (+24/-3) and tests/test_pilot.py (+97); no other file touched -- not the multi-SKU catalog work, the isolation matrix, Chapters 8-12, the curriculum verification extensions, the CHANGELOG, docs/v1-unit11-store-expansion-pilot-start.md (status untouched, still PROPOSED), or any other part of pilot.py beyond the one collision-handling branch"
    gate: "git diff --stat bf21a6666bc4dfe7270266e909459e97ad577442 HEAD"
  - claim: full-gate-green-budget-unchanged
    state: SHIPPED
    commit: sovereign-agent@b1c8a2c
    check: "uv run pytest tests/test_pilot.py -q -> 11 passed; make verify -> ruff format/check clean, mypy clean, 355 passed/9 deselected (up from 353 -- exactly the 2 new tests), verify_runtime_dependencies -> pydantic, verify_source_budget -> 27/40|6208/6250|7/30 (byte-identical to the base head -- pilot.py lives outside sovereign_agent's own module-count budget per its own docstring, and the fix's net lines there don't move nonblank_lines since only that module and a test file changed), CLI --help/doctor/demo all pass; verify_curriculum.py run twice consecutively -> 'curriculum sound: 13 chapters, 13 exercises executed, all links resolve' both times; git diff --check -> exit 0"
    gate: "make verify"
---

# SOW — Unit 11 fix F-U11-1: pilot-identity-conflict on pilot_id collision — Rev A (fix complete, handed to Master)

## Mission and scope, as chartered

Spawned by Master with stream id `unit-11-fix-1`, on the existing branch
`unit-11/store-expansion-pilot-start` (already on origin as PR #44's head,
under Principal review) at exact prior head `bf21a6666bc4dfe7270266e909459e97ad577442`.
Scoped bugfix only, not new implementation: fix exactly one defect,
`F-U11-1`, named in the Principal's `CHANGES_REQUESTED` verdict on PR #44
and independently reproduced by Master before routing here. No new branch
created; `main` untouched.

## First-act correction: corpus root needed for `sow-lint`

`sow-lint --locate unit-11-fix-1` and `--inbox` both failed with "couldn't
find a corpus" when run from the sovereign-agent work repo — `sow-lint`
needs to run against the ZEO governance corpus
(`/Users/rodbot/code/zeroemployeeorg/org`), not the work repo. Located it
by finding the `claude-md` marker directory tree, then re-ran with
`--board /Users/rodbot/code/zeroemployeeorg/org`. `--locate` confirmed: "NO
CHAIN DIR named 'unit-11-fix-1' under any `<project>/sow/`. A new stream
files its first SOW to create one" — this is a genuinely new stream, not a
resume. The `unit-11-store-expansion-pilot-start` chain's own SOW-01
(status `HANDOVER`) confirmed the branch, prior head, and naming
convention (`unit-N-<topic>`) all matched the spawn message exactly before
any code was touched. The org corpus's own working tree was clean on
`main` at session start — no isolation worktree was needed for this filing
(unlike the predecessor stream, which found the org corpus mid-checkout on
an unrelated branch).

## The defect and the fix

`start_pilot`'s `except sqlite3.IntegrityError` branch on a
`pilots.pilot_id` collision called `_read_pilot(db, pilot_id)`
unconditionally and returned it as an idempotent replay — with no check
that the replaying request's own `store_org_id`, `pilot_profile_id`, and
`evidence_namespace` matched the durable row. A second, different request
reusing the same `pilot_id` silently got back the FIRST caller's data
instead of failing closed, exactly as the Principal's reproduction showed.

Fix, in `src/reference_organizations/store/pilot.py`: on collision, read
the canonical row first via the existing `_read_pilot`, then compare all
three identity-defining fields against the incoming request. Return the
replay only when all three match exactly. Otherwise raise
`Refusal(category="pilot_identity_conflict")`, matching the existing
`pilot_already_active` `Refusal` construction shape a few lines below in
the same function (message, reason, inspection command, remedy,
`category=`). This raise fires inside the `pilots`-INSERT's own `except`
block — before the `active_pilot` INSERT is even attempted — so the
existing `db.immediate()` rollback contract already proven for
`pilot_already_active` covers it naturally; no partial write is possible.
Verified explicitly, not just assumed, by the new sequential test's
post-refusal state assertions.

Two tests added to `tests/test_pilot.py`:
`test_a_colliding_pilot_id_with_different_identity_is_refused_not_replayed`
(sequential mismatch) and
`test_two_real_processes_racing_the_same_pilot_id_with_conflicting_identity_produce_one_winner`
(the concurrency dual, using two real, separate `Database` connections
racing via `threading.Barrier`, reusing
`test_two_real_processes_starting_different_pilots_produce_exactly_one_winner`'s
exact structural precedent rather than inventing a new pattern, per
instruction).

## Own mutation-check, performed before reporting

Backed up the fixed `pilot.py`. Mutated `start_pilot` to strip the identity
comparison back to a bare `return _read_pilot(db, pilot_id)` on any
`pilots` collision — the Principal's exact named defect shape. Confirmed
the mutation landed via `diff` against the pristine backup (non-empty
diff, exit 1). Ran `tests/test_pilot.py`: 2 failed (both new tests, exactly
as expected), 9 passed (every pre-existing test stayed green under the
mutation — the mutation is narrowly targeted, not accidentally breaking
unrelated coverage). Restored the pristine file via `cp`; `diff` against
the backup returned exit 0 (byte-identical). Re-ran `tests/test_pilot.py`:
11 passed. Master will independently redo this from scratch per standing
project discipline — this SOW's own pass is not a substitute for that, per
instruction.

## What NOT touched, honored

`git diff --stat bf21a6666bc4dfe7270266e909459e97ad577442 HEAD` shows
exactly two files: `src/reference_organizations/store/pilot.py` (+24/-3,
confined to the one collision-handling branch) and `tests/test_pilot.py`
(+97, two new tests appended in place, no existing test altered). The
multi-SKU catalog work, the isolation matrix, Chapters 8-12, the curriculum
verification extensions, the CHANGELOG, and
`docs/v1-unit11-store-expansion-pilot-start.md` (status untouched, still
`PROPOSED`) are all untouched. The two judgment calls the Principal already
explicitly resolved non-blocking (the atomic transaction's row count,
migration 16's placement) were not re-derived or re-opened. No governance
receipt filed, no real pilot-start act executed, no PR opened or merged by
this stream, org corpus's own `main` untouched.

## Gate, run at the exact committed HEAD

All six required commands re-run directly this session against
`sovereign-agent@b1c8a2c` (not assumed from an earlier pass):

```
uv run --python 3.14 pytest tests/test_pilot.py -q   -> 11 passed
make verify                                           -> ruff format/check clean,
                                                          mypy clean (27 files),
                                                          355 passed / 9 deselected,
                                                          runtime-deps: pydantic only,
                                                          budget: 27/40 | 6208/6250 | 7/30,
                                                          CLI --help/doctor/demo all pass
python scripts/verify_curriculum.py                   -> "curriculum sound: 13 chapters,
                                                          13 exercises executed, all links
                                                          resolve" (run twice, identical)
python scripts/verify_source_budget.py                -> 27/40 | 6208/6250 | 7/30
                                                          (byte-identical to the base head)
git diff --check                                       -> exit 0
```

Source budget confirmed unchanged from the base head (`27/40, 6208/6250,
7/30`) — `pilot.py` lives outside `sovereign_agent`'s own module-count
budget per its own module docstring, and this fix touches only that module
plus a test file, neither of which move `nonblank_lines` from the
budget-tracked base.

## Nothing stopped on

No ambiguity in the Principal's finding or Master's required-correction
list needed a mid-fix ruling request. No budget wall was hit. No design
choice beyond the exact required correction was needed — the existing
`pilot_already_active` `Refusal` shape and the existing
two-connection-concurrency test structure were both direct, adequate
precedents, used as instructed rather than inventing new patterns.

## Resume pointer for Master

Exact commit: `b1c8a2ca0e3b815f21c2c5772de0f972d174a5ef` on
`unit-11/store-expansion-pilot-start` (local; **not pushed** to origin by
this stream — Master's call whether/when to push and update PR #44). Prior
head was `bf21a6666bc4dfe7270266e909459e97ad577442`; `git diff --stat` between
the two shows only `pilot.py` and `test_pilot.py` changed. Per standing
project discipline, Master's own independent reproduction of the fix and
its mutation/concurrency proofs from scratch is the next act — this
stream's own mutation-check pass is not a substitute for that.
