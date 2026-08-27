---
sow: unit-7-workspaces
n: 1
schema_rev: 17
project: sovereign-agent
incarnation: 93b0c084
status: SHIPPED
lifecycle: DECISION-RECORD
created: '2026-08-27'
updated: '2026-08-27'
genre: sow
done_when: PR 29 (zeroemployeeorg/sovereign-agent) is open against main, all five properties from docs/rulings/2026-08-27-unit7-is-workspaces-not-pulse.md
  have a passing falsifiable test, and make verify plus the full gate (uv lock --check, verify_runtime_dependencies.py,
  verify_source_budget.py, verify_curriculum.py, git diff --check) all pass on the branch HEAD
restaufwand: 0
next_three_acts:
- Master or the operator reviews PR 29 and either merges, requests changes, or asks a clarifying question
  about the two named-but-not-fixed items (workspace_policy as a bare str rather than a StrEnum; cli.py's
  _actor_list not printing workspace_policy)
- If merged, Unit 8 (multi-process fencing, supervisor, hard-kill recovery) or Unit 9 (Pulse) can be chartered
  next against the now-accepted Unit 7 contract at docs/v1-unit7-workspace-lifecycle.md
- If changes are requested, this stream resumes against the same branch (unit-7/workspace-lifecycle) rather
  than opening a second PR
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/sovereign-agent
requested_by: operator directive 2026-08-27 (Unit 7 workspace-lifecycle implementation, stream unit-7-workspaces),
  citing docs/rulings/2026-08-27-unit7-is-workspaces-not-pulse.md in zeroemployeeorg/sovereign-agent as
  the governing ruling
branch: main
last_head_sow_repo: 9cf5528c4492a52b65c45d7f5ba264b8fe7aedb9
last_head_work_repo: 22e2cc9e4e4b615b984d36d8eaabb3796bb8a8f2
issue_first: true
ledger:
- claim: unit-7-baseline-reproduced-green-at-5120ebf3
  state: FINDING
  commit: sovereign-agent@5120ebf3f8da28820ae15f56d00f478ca56e68cc
  check: cd sovereign-agent && make verify -> 191 passed, 9 deselected; modules=23/40 nonblank_lines=3696/6000
    root_exports=7/30; doctor reports scripted/claude/codex/cursor available; demo store ACCEPTED. Matches
    the spawn brief's stated baseline exactly, reproduced independently before any edit was made.
  gate: make verify
- claim: property-1-reclaim-tied-to-terminal-state
  state: SHIPPED
  commit: sovereign-agent@22e2cc9e4e4b615b984d36d8eaabb3796bb8a8f2
  check: 'python -m pytest -q tests/test_workspace_lifecycle.py -k ''reclaimed_after_terminal_state or
    survives_non_terminal_state or interrupted_assignment or hard_kill'' -> 4 passed. Falsified by hand:
    commenting out the reclaim_workspace() call site in organization.py::run_assignment made test_workspace_reclaimed_after_terminal_state
    and test_temporary_directory_policy_reclaims_scratch_files fail with the expected AssertionError before
    the fix was restored.'
  gate: make verify
- claim: property-2-workspace-policy-enforced
  state: SHIPPED
  commit: sovereign-agent@22e2cc9e4e4b615b984d36d8eaabb3796bb8a8f2
  check: python -m pytest -q tests/test_workspace_lifecycle.py -k 'persistent_policy or temporary_directory_policy
    or unknown_workspace_policy or policy_loads_from_toml' -> 4 passed. grep -n workspace_policy src/sovereign_agent/actors.py
    src/sovereign_agent/organization.py src/sovereign_agent/workspace.py shows real branching (reclaim
    vs no-op) and a fail-closed refusal for an unrecognized value, not just the original bare declaration
    in models.py.
  gate: make verify
- claim: property-3-workspace-boundary-detectable
  state: SHIPPED
  commit: sovereign-agent@22e2cc9e4e4b615b984d36d8eaabb3796bb8a8f2
  check: 'python -m pytest -q tests/test_workspace_lifecycle.py -k ''detects_write_outside or do_not_trip_the_boundary
    or new_file_outside or clean_boundary_event or caught_by_run_assignment'' -> 5 passed, mutation-checked
    both directions (a real escape is caught; a legitimate in-workspace write is not). Falsified by hand:
    stubbing the boundary_report to always-clean made test_a_provider_that_writes_outside_its_workspace_is_caught_by_run_assignment
    fail before the fix was restored.'
  gate: make verify
- claim: property-4-deliverable-traversal-check
  state: SHIPPED
  commit: sovereign-agent@22e2cc9e4e4b615b984d36d8eaabb3796bb8a8f2
  check: 'python -m pytest -q tests/test_workspace_lifecycle.py -k ''traversal or absolute_deliverable
    or legitimate_nested or empty_deliverable'' -> 5 passed. Falsified by hand: reverting _require_deliverables
    to the original unchecked `output / deliverable` join made test_require_deliverables_refuses_traversal_end_to_end
    fail (Refusal not raised) before the fix was restored.'
  gate: make verify
- claim: property-5-provider-parity-no-live-credential
  state: SHIPPED
  commit: sovereign-agent@22e2cc9e4e4b615b984d36d8eaabb3796bb8a8f2
  check: python -m pytest -q tests/test_workspace_lifecycle.py -k identically_across_providers -> passed
    for scripted/claude/codex/cursor via the same deterministic fake-executable pattern test_provider_integration.py
    already uses for Unit 6; env | grep -Ei 'ANTHROPIC|CLAUDE_CODE_OAUTH|CODEX_API|CURSOR_API' -> empty
    in the verification environment. No credentialed smoke was run or claimed; Unit 12 remains untouched.
  gate: make verify
- claim: full-gate-green-on-branch-head
  state: SHIPPED
  commit: sovereign-agent@22e2cc9e4e4b615b984d36d8eaabb3796bb8a8f2
  check: 'cd sovereign-agent && make verify -> 214 passed, 9 deselected, modules=24/40 nonblank_lines=3916/6000
    root_exports=7/30, doctor and demo store ACCEPTED; uv lock --check -> Resolved 20 packages; python
    scripts/verify_runtime_dependencies.py -> pydantic; python scripts/verify_source_budget.py -> matches
    make verify''s line; python scripts/verify_curriculum.py -> curriculum sound: 4 chapters, 4 exercises
    executed, all links resolve; git diff --check -> exit 0 (clean, no whitespace errors).'
  gate: make verify
- claim: pr-29-opened-not-merged
  state: SHIPPED
  commit: sovereign-agent@22e2cc9e4e4b615b984d36d8eaabb3796bb8a8f2
  check: gh pr view 29 --repo zeroemployeeorg/sovereign-agent --json number,state,mergeable,baseRefName,headRefName
    -> number 29, state OPEN, mergeable MERGEABLE, base main, head unit-7/workspace-lifecycle. Not merged
    by this stream, per the standing operator rule that a stream never merges its own PR.
  gate: make verify
---

# SOW — Unit 7: workspace lifecycle implementation

## Governing ruling and scope

Spawned directly against
[`docs/rulings/2026-08-27-unit7-is-workspaces-not-pulse.md`](https://github.com/zeroemployeeorg/sovereign-agent/blob/main/docs/rulings/2026-08-27-unit7-is-workspaces-not-pulse.md)
in `zeroemployeeorg/sovereign-agent` — read in full before any edit, per the
spawn brief's own instruction and per RULING-292's citation-verification bar
(a citation authorizing work must be read and quoted, not numbered from
memory). The ruling's holding: **Unit 7 is workspace lifecycle. Unit 9 owns
the proactive pipeline (Pulse) — untouched by this stream.**

The ruling names five properties, each stated in its own section below with
its evidence. A prior read-only investigation exists in the same work repo at
`.unit7/SCOPE-PROPOSAL.md` (org-side sibling chain
`sow/unit-7-workspaces-scope`, a **different** stream id from this one) —
that investigation is what the ruling's "What Unit 7 is" section grounds
itself in. This stream is the implementation the investigation's own open
question 1 asked for, once the ruling resolved which unit workspaces belong
to.

## What shipped

Branch `unit-7/workspace-lifecycle` off `main@5120ebf3`, PR #29
(`https://github.com/zeroemployeeorg/sovereign-agent/pull/29`), one commit
(`22e2cc9`). Six files: one new module
(`src/sovereign_agent/workspace.py`, 193 lines), one new contract doc
(`docs/v1-unit7-workspace-lifecycle.md`, additive — `docs/units-0-6-contract.md`
untouched), one new test file (`tests/test_workspace_lifecycle.py`, 23 tests),
and three small edits (`actors.py`, `organization.py`,
`tests/test_provider_integration.py` — the last needed because Unit 7's own
reclaim behaviour correctly started clearing scratch files an existing Unit 6
fixture test read after `run_assignment` returned; fixed by giving that
fixture actor `workspace_policy: "persistent"` rather than weakening reclaim).

### Property 1 — reclaim tied to assignment terminal state

`run_assignment` now calls `reclaim_workspace(workspace,
worker.workspace_policy)` unconditionally at the end of every run, after the
assignment's terminal state (`COMPLETED`/`BLOCKED`/`FAILED`) is durably
written — including the `except BaseException` interrupted path, which
already had to write an honest `interrupted` receipt before re-raising per an
earlier fix in this codebase. The ruling explicitly asked reclaim to be "as
fail-closed-correct as that was" — read as "must still run on the terminal
interrupted path, not be silently skipped," and that is what the
implementation and its test
(`test_interrupted_assignment_still_reclaims_its_scratch_space`) both do. A
workspace that never reaches that terminal write at all (a genuine hard kill,
`SIGKILL`) is correctly left untouched — Unit 8 recovery territory, a process
cannot record its own death, and this stream did not reach into it.

"Reclaim" removes only the provider's disposable scratch output
(`provider-raw/` and anything else a subprocess writes directly into the
workspace root); `receipt.json`, `receipt.json.sha256`, and the whole
`.sovereign-out/` output tree are never touched, because `_require_deliverables`,
`accept()`, and Chapter 3's own curriculum exercise all read them long after
`run_assignment` returns.

### Property 2 — `Actor.workspace_policy` is enforced

`actors.py::load_actors` previously read `id`/`role`/`provider`/`authority`
from TOML and silently dropped `workspace_policy` even when present in the
file. It now loads it when the key exists, leaving the model's own default
(`"temporary_directory"`) in force otherwise. `run_assignment` reads
`worker.workspace_policy` and passes it to `reclaim_workspace`, which
recognizes exactly two values (`"temporary_directory"` → property 1's
behaviour, `"persistent"` → reclaim skipped entirely) and refuses,
fail-closed, on anything else rather than silently choosing a default
interpretation.

### Property 3 — the workspace boundary is detectable

`workspace.snapshot_boundary` / `diff_boundary` compare every tracked file
under the organization root — excluding the assignment's own workspace and
the live SQLite ledger files — immediately before and after each provider
invocation. The result lands as a new durable event,
`assignment.workspace_boundary_checked`, on every `run_assignment` call for
every provider. Framed and tested as **detection, not prevention**, per the
ruling's own wording: a violation does not block the assignment from
completing, it is recorded on the ledger either way. Mutation-checked both
directions — a real escape outside the workspace is caught
(`test_a_provider_that_writes_outside_its_workspace_is_caught_by_run_assignment`)
and a legitimate write inside the workspace is not flagged
(`test_writes_inside_the_workspace_do_not_trip_the_boundary_check`).

### Property 4 — `_require_deliverables` gets a traversal check

`workspace.safe_join` resolves both the declared root and the joined
candidate and requires the candidate to sit at or under the resolved root —
not a string-prefix check, which a `..` segment or an absolute path (or a
symlink) can defeat. `_require_deliverables` calls it for every declared
deliverable before checking existence.

### Property 5 — all four providers, no live credential

`run_assignment` calls reclaim and the boundary check from one shared call
site; there is no per-provider branch for either mechanism. Verified with the
same deterministic fake-executable pattern `test_provider_integration.py`
already established for Unit 6 — `claude`/`codex`/`cursor` via fake CLI
scripts on `PATH`, `scripted` via the real provider. No live credential
anywhere: checked directly by a dedicated test
(`test_no_live_provider_credential_is_present_in_the_test_environment`) and
by `env | grep` in the reproduction commands. Credentialed Unit 12 smokes
were never run and are not claimed here.

## Discipline ledger — what the gate caught, and what I checked myself

- **Falsification, not just green.** Per the spawn brief's own instruction
  ("ask what would make it false, and check that specifically"), each of
  properties 1, 3, and 4 was hand-falsified during development: the relevant
  implementation line was temporarily disabled or reverted, the corresponding
  test was re-run and confirmed to fail with the expected error, then the fix
  was restored and the full suite re-confirmed green. This is recorded in the
  ledger's `check:` fields above rather than merely asserted here.
- **A real regression, caught and fixed, not routed around.** Reclaim's first
  wiring broke three existing tests in `test_provider_integration.py` — a
  fixture that reads `observed-envelope.json` from the workspace root after
  `run_assignment` returns, which is exactly the disposable scratch space
  reclaim is designed to clear. The fix is not weakening reclaim; it is
  setting `workspace_policy: "persistent"` on that one fixture actor, which
  doubles as a second, independent demonstration that the policy field
  actually drives behaviour.
- **A near-miss on Python syntax, checked before being reported.** `scripted.py`
  contains `except json.JSONDecodeError, KeyError, TypeError:`, which reads
  like invalid Python 2 syntax. Compiled directly with the project's own
  Python 3.14 interpreter before assuming it was a bug: it compiles and runs
  correctly under PEP 758 (unparenthesized multi-exception `except`, new in
  3.14). Not touched, not reported as a defect — checking before asserting
  avoided a false finding here.
- **Counts are reproduced, not carried forward from memory.** Every budget
  number and test count in this SOW and in the PR body was generated by
  running the named command in this session, not copied from an earlier
  claim. `git diff --check` was run explicitly rather than assumed clean from
  `ruff format`'s pass.

## What this stream did NOT do

- **No Pulse, wake-gate, or proactive-work-creation code.** Unit 9's
  boundary, respected in the other direction too — nothing here schedules or
  blocks Pulse work.
- **No multi-process fencing, supervisor, or hard-kill recovery.** Unit 8's
  boundary. Reclaim runs synchronously in the same process already writing
  receipts synchronously; no sweep process, no fencing token.
- **No credentialed Claude/Codex/Cursor smoke, ever, anywhere in this
  branch.** Unit 12's boundary.
- **`docs/units-0-6-contract.md` was not edited.** The new contract lives in
  its own additive file, `docs/v1-unit7-workspace-lifecycle.md`.
- **Two items found but explicitly not fixed**, named in the new contract
  doc's own "What this unit did not do" section rather than fixed inline,
  because neither was required to make any of the five properties true:
  `Actor.workspace_policy` stays a bare `str` rather than a `StrEnum` like
  every other state field in `models.py`; `cli.py`'s `_actor_list` does not
  print `workspace_policy`.
- **The PR was not merged by this stream.** Per the standing operator
  instruction restated in the spawn brief: never merge your own PR, that is
  Master's act after review.

## Budget impact (reproduced, not guessed)

`scripts/verify_source_budget.py` output, read directly, before and after:

| | modules | nonblank lines | root exports |
| --- | --- | --- | --- |
| Before (`5120ebf3`, spawn baseline) | 23/40 | 3696/6000 | 7/30 |
| After (branch HEAD `22e2cc9`) | 24/40 | 3916/6000 | 7/30 |

One new module, zero new root exports. Headroom remaining: 16 modules, 2084
nonblank lines, 23 root exports.

## Resume pointer for a fresh Claude / for Master

PR #29 is open, green, and waiting for review. Nothing in this stream is
blocked; the `restaufwand: 0` above reflects that this stream's own scope is
complete pending Master/operator review of the PR. If review requests
changes, resume against the same branch (`unit-7/workspace-lifecycle`) rather
than opening a second PR. If merged, Units 8 and 9 both become chartered-able
against a real, accepted Unit 7 contract rather than an open question.

**Channel audit:** all decisions and ruling-requests this session are filed
in this SOW chain: yes. No ruling was requested — the governing ruling was
already binding and unambiguous, and no fork encountered during
implementation rose to the level of needing one; the two named-but-not-fixed
items are documented as scope boundaries, not escalations.
