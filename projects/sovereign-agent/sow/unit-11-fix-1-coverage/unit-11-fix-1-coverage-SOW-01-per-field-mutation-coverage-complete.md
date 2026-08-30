---
sow: unit-11-fix-1-coverage
project: sovereign-agent
rev: a
n: 1
schema_rev: 17
incarnation: a923179e
created: 2026-08-30
updated: 2026-08-30
supersedes:
requested_by: "spawn message from Master citing both Master's and Sparring's own independent mutation-checks on F-U11-1's identity-conflict comparison (unit-11-fix-1, commit b1c8a2c): mutating the comparison to check only store_org_id (dropping the pilot_profile_id/evidence_namespace clauses) left all existing tests green, because both mismatch tests in tests/test_pilot.py vary all three fields at once -- Sparring blocked PR #44 on exactly this gap, citing the Principal's original F-U11-1 requirement that the comparison be mutation-checked so removing or weakening it reddens the new test"
status: HANDOVER
lifecycle: HANDOVER
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zeroemployeeorg/sovereign-agent
work_worktree: /Users/rodbot/code/zeroemployeeorg/sovereign-agent
branch: unit-11/store-expansion-pilot-start
last_host: matormini-01.local
last_head_sow_repo: a923179e
last_head_work_repo: 4c4a981
issue_first: false
standdown_cause: DOD-MET
standdown_ground: "full gate green at sovereign-agent@4c4a981 (uv run pytest tests/test_pilot.py -> 14 passed; make verify -> ruff format/check clean, mypy clean, 358 passed/9 deselected, runtime-deps -> pydantic only, source budget unchanged 27/40|6208/6250|7/30 (pilot.py and test_pilot.py both live outside the budget-tracked module set), CLI --help/doctor/demo all pass; verify_curriculum.py run twice consecutively -> 'curriculum sound: 13 chapters, 13 exercises executed, all links resolve' both times; git diff --check -> exit 0). All three per-field mutation-checks complete and independently re-verified this session: for each of store_org_id, pilot_profile_id, evidence_namespace in turn -- dropped that field's own `!=` clause from pilot.py's `or` chain, confirmed the mutation landed via diff, ran tests/test_pilot.py and confirmed exactly the new per-field test for that field went red (13 passed/1 failed each time, no other test affected), restored pilot.py byte-identical via cp+diff (exit 0), reconfirmed 14 passed. pilot.py's production code is untouched -- git diff --stat against b1c8a2c shows only tests/test_pilot.py (129 insertions). Master's own independent reproduction of these three mutations from scratch, per standing project discipline, is the next act -- not performed as a substitute by this stream."
next_three_acts: ["Master independently reads this diff (git diff b1c8a2ca0e3b815f21c2c5772de0f972d174a5ef..4c4a981 -- confined to tests/test_pilot.py only) and independently reproduces all three per-field mutation-checks from scratch, per standing project discipline that does not accept a stream's own claimed mutation as sufficient", "Master independently re-runs tests/test_pilot.py plus the full gate (make verify; verify_curriculum.py x2; git diff --check) against sovereign-agent@4c4a981", "Master decides whether to push this commit to origin/unit-11/store-expansion-pilot-start and update PR #44 with it, or request further changes -- this stream did not push and did not touch the PR"]
ledger:
  - claim: store-org-id-field-independently-mutation-proven
    state: SHIPPED
    commit: sovereign-agent@4c4a981
    check: "test_a_colliding_pilot_id_with_only_store_org_id_different_is_refused holds pilot_profile_id and evidence_namespace identical to the first call, varies only store_org_id on the second call, asserts Refusal(category='pilot_identity_conflict') and unchanged durable state. Mutation-checked: dropped 'existing.store_org_id != store_org_id' from pilot.py's or-chain (kept the other two clauses), confirmed via diff (non-empty, exit 1), ran tests/test_pilot.py -> exactly this test went red (1 failed, 13 passed), restored pilot.py via cp, diff against original -> exit 0 (byte-identical), reconfirmed 14 passed"
    gate: "uv run --python 3.14 pytest tests/test_pilot.py -q"
  - claim: pilot-profile-id-field-independently-mutation-proven
    state: SHIPPED
    commit: sovereign-agent@4c4a981
    check: "test_a_colliding_pilot_id_with_only_pilot_profile_id_different_is_refused holds store_org_id and evidence_namespace identical, varies only pilot_profile_id, asserts Refusal(category='pilot_identity_conflict') and unchanged durable state. Mutation-checked: dropped 'existing.pilot_profile_id != pilot_profile_id' from pilot.py's or-chain (kept the other two clauses), confirmed via diff (non-empty, exit 1), ran tests/test_pilot.py -> exactly this test went red (1 failed, 13 passed), restored pilot.py via cp, diff against original -> exit 0 (byte-identical), reconfirmed 14 passed"
    gate: "uv run --python 3.14 pytest tests/test_pilot.py -q"
  - claim: evidence-namespace-field-independently-mutation-proven
    state: SHIPPED
    commit: sovereign-agent@4c4a981
    check: "test_a_colliding_pilot_id_with_only_evidence_namespace_different_is_refused holds store_org_id and pilot_profile_id identical, varies only evidence_namespace, asserts Refusal(category='pilot_identity_conflict') and unchanged durable state. Mutation-checked: dropped 'existing.evidence_namespace != evidence_namespace' from pilot.py's or-chain (kept the other two clauses), confirmed via diff (non-empty, exit 1), ran tests/test_pilot.py -> exactly this test went red (1 failed, 13 passed), restored pilot.py via cp, diff against original -> exit 0 (byte-identical), reconfirmed 14 passed"
    gate: "uv run --python 3.14 pytest tests/test_pilot.py -q"
  - claim: pilot-py-production-code-untouched
    state: SHIPPED
    commit: sovereign-agent@4c4a981
    check: "git diff --stat b1c8a2ca0e3b815f21c2c5772de0f972d174a5ef HEAD -> exactly one file: tests/test_pilot.py (+129/-0). src/reference_organizations/store/pilot.py identical to b1c8a2c -- the comparison logic Master and Sparring already confirmed correct is not touched, only the test suite that failed to prove it"
    gate: "git diff --stat b1c8a2ca0e3b815f21c2c5772de0f972d174a5ef HEAD"
  - claim: full-gate-green-budget-unchanged
    state: SHIPPED
    commit: sovereign-agent@4c4a981
    check: "uv run pytest tests/test_pilot.py -q -> 14 passed (up from 11 -- exactly the 3 new per-field tests); make verify -> ruff format/check clean, mypy clean (27 files), 358 passed/9 deselected (up from 355 -- exactly the 3 new tests), runtime-deps -> pydantic, source budget -> 27/40|6208/6250|7/30 (byte-identical to prior head -- pilot.py and tests/ both live outside sovereign_agent's own module-count budget), CLI --help/doctor/demo all pass; verify_curriculum.py run twice consecutively -> 'curriculum sound: 13 chapters, 13 exercises executed, all links resolve' both times; git diff --check -> exit 0"
    gate: "make verify"
---

# SOW — unit-11-fix-1-coverage: per-field mutation coverage for start_pilot's identity comparison — Rev A (complete, handed to Master)

## Mission and scope, as chartered

Spawned by Master with stream id `unit-11-fix-1-coverage`, on the existing
branch `unit-11/store-expansion-pilot-start` (already on origin as PR #44's
head, under Sparring review) at exact prior head
`b1c8a2ca0e3b815f21c2c5772de0f972d174a5ef`. Test-only hardening, scoped
narrowly: `pilot.py`'s identity-conflict comparison (added by the prior fix
`unit-11-fix-1`) is production-correct and already confirmed correct by both
Master's and Sparring's own direct probes — the gap is that the two tests
guarding it vary all three identity fields (`store_org_id`,
`pilot_profile_id`, `evidence_namespace`) together, so a comparison weakened
to check only one field still passes every existing test. No new branch
created; `main` untouched.

## First-act correction: corpus root needed for `sow-lint`

`sow-lint --locate unit-11-fix-1-coverage` and `--inbox` both failed with
"couldn't find a corpus" when run from the sovereign-agent work repo — ran
`find` for the `claude-md/CLAUDE.md` marker, located the corpus at
`/Users/rodbot/code/zeroemployeeorg/org`, and re-ran from there. `--locate`
confirmed: "NO CHAIN DIR named 'unit-11-fix-1-coverage' under any
`<project>/sow/`. A new stream files its first SOW to create one" — a
genuinely new stream. `--inbox` returned 0 truly-open items and a long list
of `NOT-YET-CITED` binding rulings spanning the whole corpus's history, none
bearing directly on this narrow test-coverage task; none required a change
of approach. `RULING-292` (bypass-citation verification discipline) is the
one most relevant to gate work generally and is cited here.

Checked out `unit-11/store-expansion-pilot-start` in the work repo: already
at the correct branch and exact expected head
(`b1c8a2ca0e3b815f21c2c5772de0f972d174a5ef`) — no checkout action needed.
Two untracked directories (`.unit10/`, `.unit11/`, containing prior
`SCOPE-DESCENT.md` artifacts) were present and left untouched — out of
scope, not created by this stream.

## The gap and the fix

`unit-11-fix-1`'s two mismatch tests
(`test_a_colliding_pilot_id_with_different_identity_is_refused_not_replayed`,
`test_two_real_processes_racing_the_same_pilot_id_with_conflicting_identity_produce_one_winner`)
both change `store_org_id`, `pilot_profile_id`, and `evidence_namespace`
simultaneously in their mismatch case. A comparison weakened to check only
`store_org_id` (or any other single field) still satisfies both tests,
because the surviving check alone catches an all-three-different scenario.
Neither test proves the other two fields are independently load-bearing in
the `or` chain — confirmed live by both Master and Sparring's own mutation
probes.

Added three standalone tests to `tests/test_pilot.py`, matching the file's
established style (freestanding functions under a `# === Section ===`
comment, no `pytest.mark.parametrize` used anywhere else in the file so none
introduced here), placed in the `# === Fail-closed refusal ===` region
directly after the existing identity-conflict test:

- `test_a_colliding_pilot_id_with_only_store_org_id_different_is_refused` —
  same `pilot_id`, same `pilot_profile_id`, same `evidence_namespace`,
  different `store_org_id` only.
- `test_a_colliding_pilot_id_with_only_pilot_profile_id_different_is_refused`
  — same `pilot_id`, same `store_org_id`, same `evidence_namespace`,
  different `pilot_profile_id` only.
- `test_a_colliding_pilot_id_with_only_evidence_namespace_different_is_refused`
  — same `pilot_id`, same `store_org_id`, same `pilot_profile_id`, different
  `evidence_namespace` only.

Each asserts the second call raises `Refusal` with
`category == "pilot_identity_conflict"`, then (matching the existing
mismatch test's own assertions) confirms exactly one `pilots` row and one
`pilot.started` event exist afterward, with the ORIGINAL first-call values —
the refusal does not touch durable state.

`pilot.py`'s production code is completely untouched — the comparison was
already correct.

## Three independent mutation-checks, one per field, performed before reporting

For each of the three identity fields, in turn:

1. Backed up the pristine `pilot.py` to the scratchpad.
2. Removed that field's own `!=` clause from the `or` chain in `pilot.py`
   (kept the other two clauses), leaving the comparison weakened exactly the
   way Master's and Sparring's own probes weakened it.
3. Confirmed the mutation landed via `diff` against the pristine backup
   (non-empty diff each time).
4. Ran `tests/test_pilot.py`.
5. Restored `pilot.py` from the pristine backup via `cp`; confirmed
   byte-identical via `diff` (exit 0 each time).
6. Re-ran `tests/test_pilot.py`, confirmed 14 passed each time.

Results:

- **`store_org_id`** — mutation: `existing.store_org_id != store_org_id`
  clause removed. Landed (diff non-empty). Result: 1 failed, 13 passed —
  the failure was exactly
  `test_a_colliding_pilot_id_with_only_store_org_id_different_is_refused`
  (`DID NOT RAISE Refusal`), nothing else affected. Restored clean (diff
  exit 0). Reconfirmed 14 passed.
- **`pilot_profile_id`** — mutation:
  `existing.pilot_profile_id != pilot_profile_id` clause removed. Landed
  (diff non-empty). Result: 1 failed, 13 passed — the failure was exactly
  `test_a_colliding_pilot_id_with_only_pilot_profile_id_different_is_refused`
  (`DID NOT RAISE Refusal`), nothing else affected. Restored clean (diff
  exit 0). Reconfirmed 14 passed.
- **`evidence_namespace`** — mutation:
  `existing.evidence_namespace != evidence_namespace` clause removed.
  Landed (diff non-empty). Result: 1 failed, 13 passed — the failure was
  exactly
  `test_a_colliding_pilot_id_with_only_evidence_namespace_different_is_refused`
  (`DID NOT RAISE Refusal`), nothing else affected. Restored clean (diff
  exit 0). Reconfirmed 14 passed.

Each of the three fields is now independently proven load-bearing: dropping
any one clause reddens exactly the test built to catch that specific
weakening, and nothing else. `git diff --stat` against the committed HEAD
confirms `pilot.py` is byte-identical to `b1c8a2c` — no production edit
survived past the temporary mutation window. Master will independently redo
all three from scratch per standing project discipline; this stream's own
pass is not a substitute.

## What NOT touched, honored

`git diff --stat b1c8a2ca0e3b815f21c2c5772de0f972d174a5ef HEAD` shows
exactly one file: `tests/test_pilot.py` (+129/-0). `pilot.py`'s production
code, the multi-SKU catalog work, the isolation matrix, Chapters 8-12, the
curriculum verification extensions, the CHANGELOG, and
`docs/v1-unit11-store-expansion-pilot-start.md` are all untouched. No
governance receipt filed, no real pilot-start act executed, no PR opened or
merged by this stream, this SOW's own `status:` is not the PR's status, org
corpus's own `main` untouched.

## Gate, run at the exact committed HEAD

All required commands re-run directly this session against
`sovereign-agent@4c4a981` (not assumed from an earlier pass):

```
uv run --python 3.14 pytest tests/test_pilot.py -q   -> 14 passed
make verify                                           -> ruff format/check clean,
                                                          mypy clean (27 files),
                                                          358 passed / 9 deselected,
                                                          runtime-deps: pydantic only,
                                                          budget: 27/40 | 6208/6250 | 7/30,
                                                          CLI --help/doctor/demo all pass
python scripts/verify_curriculum.py                   -> "curriculum sound: 13 chapters,
                                                          13 exercises executed, all links
                                                          resolve" (run twice, identical)
git diff --check                                       -> exit 0
```

Source budget confirmed unchanged from the base head (`27/40, 6208/6250,
7/30`) — only a test file changed, and `pilot.py` plus `tests/` both live
outside `sovereign_agent`'s own module-count budget.

## Nothing stopped on

No ambiguity in the spawn message needed a mid-fix ruling request. No
budget wall was hit. The file's existing style (standalone functions,
`# === Section ===` grouping, matching assertion shape) was direct,
adequate precedent for all three new tests — no `pytest.mark.parametrize`
introduced, since the file establishes no such precedent anywhere else.

## Resume pointer for Master

Exact commit: `4c4a981` on `unit-11/store-expansion-pilot-start` (local;
**not pushed** to origin by this stream — Master's call whether/when to push
and update PR #44). Prior head was
`b1c8a2ca0e3b815f21c2c5772de0f972d174a5ef`; `git diff --stat` between the
two shows only `tests/test_pilot.py` changed (+129/-0). Per standing
project discipline, Master's own independent reproduction of all three
per-field mutations from scratch is the next act — this stream's own
mutation-check pass is not a substitute for that.
