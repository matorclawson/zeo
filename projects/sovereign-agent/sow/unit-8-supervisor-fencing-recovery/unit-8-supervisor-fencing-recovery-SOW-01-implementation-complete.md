---
sow: unit-8-supervisor-fencing-recovery
project: sovereign-agent
rev: a
n: 1
schema_rev: 17
incarnation: 933cc2bc
created: 2026-08-28
updated: 2026-08-28
supersedes:
requested_by: "operator directive 2026-08-28 (Master spawn, unit-8/supervisor-fencing-recovery)"
status: HANDOVER
lifecycle: HANDOVER
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zeroemployeeorg/sovereign-agent
work_worktree: /Users/rodbot/code/zeroemployeeorg/sovereign-agent
branch: unit-8/supervisor-fencing-recovery
last_host: rodbot-desktop
last_head_sow_repo: bdd669a399e831d660d7c3c73d30e1016b34f8fc
last_head_work_repo: 344b77b48bd1f96e05a2927edece5dde4e3c9726
issue_first: false
standdown_cause: DOD-MET
standdown_ground: "full gate green at 344b77b (make verify, pytest 270/270, budget 26/40|5263/6000|7/30, curriculum, runtime-deps, git diff --check, migration-13 upgrade/idempotency/rollback tests, clean wheel build + installed-CLI smoke outside source tree) -- all commands re-run and read directly, not assumed from a prior turn"
next_three_acts: ["Master reviews the branch/SHA and routes PR + review per its own ritual", "Master or a review stream re-verifies the mutation-check log's four falsify/restore cycles independently before treating the decisive properties as settled", "if accepted, Master flips docs/v1-unit8-supervisor-fencing-recovery.md's status from PROPOSED to ACCEPTED per its own acceptance ritual -- not performed by this stream"]
ledger:
  - claim: process-identity-and-actor-leases
    state: SHIPPED
    commit: sovereign-agent@41cae23
    check: "python -m pytest -q tests/test_fencing.py -k 'process_identity or actor_lease or renewal or takeover or corrupt_lease' -> 9 passed"
    gate: "make verify"
  - claim: execution-attempt-fencing-bound-to-running-transition
    state: SHIPPED
    commit: sovereign-agent@41cae23
    check: "python -m pytest -q tests/test_fencing.py -k 'execution_attempt or stolen_fence or completed_assignment_run_via_the_real_path' -> 6 passed; decisive test mutation-checked (see prose)"
    gate: "make verify"
  - claim: fu4-1-closed-mailbox-claims-fenced
    state: SHIPPED
    commit: sovereign-agent@ba469b2
    check: "python -m pytest -q tests/test_fencing.py -k 'fu4_1 or complete_with or dead_letter_with or unaddressed_actor' -> 6 passed; python -m pytest -q tests/test_concurrency.py -k 'contested_lease or two_processes' -> 2 passed; mutation-checked"
    gate: "make verify"
  - claim: supervisor-reconciliation-and-cli
    state: SHIPPED
    commit: sovereign-agent@259f0e2
    check: "python -m pytest -q tests/test_supervisor.py -k 'expired_actor_leases or sweeps_expired or never_creates or once_runs or sigint' -> 5 passed; sovereign-agent supervisor --root PATH --once verified live"
    gate: "make verify"
  - claim: hard-kill-recovery-real-subprocess
    state: SHIPPED
    commit: sovereign-agent@97d4f14
    check: "python -m pytest -q tests/test_supervisor.py -k 'sigkill or recovers_a_real or idempotent or never_guesses_success or workspace_reclaim' -> 5 passed, real child process + real SIGKILL, not a Refusal injection; mutation-checked, found and closed a real assertion gap"
    gate: "make verify"
  - claim: migration-13-schema
    state: SHIPPED
    commit: sovereign-agent@41cae23
    check: "python -m pytest -q tests/test_persistence.py -k migration_13 -> 3 passed (populated-Unit-7-database upgrade preserves every record, idempotent re-recognition with a real post-reopen lease acquisition, fail-closed rollback with no partial table/column left behind)"
    gate: "make verify"
  - claim: documentation-and-ruling-closures
    state: SHIPPED
    commit: sovereign-agent@2478e87
    check: "every command in docs/v1-unit8-supervisor-fencing-recovery.md's 'How to check this document against the repository' section re-run live and confirmed non-trivial; both closed rulings carry additive Closure sections, originals byte-unchanged"
    gate: "make verify"
  - claim: full-gate-green
    state: SHIPPED
    commit: sovereign-agent@344b77b
    check: "uv lock --check; make verify (ruff format/check, mypy --strict, pytest 270 passed/9 deselected, verify_runtime_dependencies -> pydantic, verify_source_budget -> 26/40|5263/6000|7/30, CLI --help/doctor/demo); verify_curriculum.py -> 4 chapters/4 exercises/links resolve; git diff --check -> exit 0; clean `python -m build --wheel`, installed into an isolated uv venv, `sovereign-agent supervisor --root PATH --once` run from cwd=/tmp with that venv's own console script, exit 0 -- all read directly from this session's own command output"
    gate: "make verify"
---

# SOW — Unit 8: supervisor, fencing, and hard-kill recovery — Rev A (implementation complete, handed to Master)

## Mission and scope, as chartered

Spawned by Master with stream id `unit-8/supervisor-fencing-recovery`,
branch forked from `main` at `5dbcabca640426a4510a9a82c78beff0889696f6`
(Units 0-7 ACCEPTED, clean tree, re-verified myself before writing any code).
Full text of the governing docs
(`docs/sows/sovereign-agent-v1-educational-control-plane.md`,
`docs/rulings/2026-08-25-educational-reset.md`,
`docs/rulings/2026-08-26-deferral-unit4-fencing.md`,
`docs/rulings/2026-08-26-one-process-per-actor.md`,
`docs/rulings/2026-08-27-unit7-is-workspaces-not-pulse.md`,
`docs/v1-unit7-workspace-lifecycle.md`, `docs/units-0-6-contract.md`) read
in full before implementation, not skimmed from the spawn prompt's summary.

The central guarantee: **a worker that no longer holds the current lease
may not commit completion, mutate canonical execution state, acknowledge
mailbox work, or reclaim the active workspace.** Five scope areas: process
identity + actor leases, fenced mailbox claims (closing `F-U4-1`), fenced
assignment execution, hard-kill recovery, and a foreground supervisor CLI
distinct from `service` (unimplemented) and `pulse` (Unit 9,
unimplemented).

## What shipped, in commit order

1. **`sovereign-agent@41cae23`** — migration 13 (`lease_tokens`,
   `actor_leases`, `execution_attempts`, `assignments.
   current_execution_attempt`, `messages.fencing_token`), new module
   `fencing.py` (process identity — never a PID, actor-lease CAS,
   execution-attempt CAS, all clock-injectable), `organization.run_
   assignment` wired to acquire an execution attempt before `RUNNING` and
   check its fencing token atomically inside the terminal transaction. A
   real latent defect found and fixed in the same commit: `Database.put
   ("assignments", ...)` used a bare `INSERT OR REPLACE` that silently
   reset `current_execution_attempt` to `NULL` on every ordinary save
   (including the `RUNNING` commit that had just set it) — changed to
   `INSERT ... ON CONFLICT DO UPDATE` naming only the columns each call
   owns.
2. **`sovereign-agent@ba469b2`** — `F-U4-1` closed. `relay.claim()`'s
   same-owner short-circuit now fires only when same-owner *and*
   unexpired; a same-owner *expired* reclaim falls through into the CAS and
   wins it, minting a fresh token. `complete()`/`dead_letter()` verify that
   token atomically; `complete()` gained a required (no-default) keyword
   argument so a caller cannot silently skip presenting it.
3. **`sovereign-agent@259f0e2`** — new module `supervisor.py` (tick:
   report expired leases, sweep expired mailbox claims, recover abandoned
   RUNNING assignments), CLI `sovereign-agent supervisor --root PATH
   [--once]`, clean SIGINT handling in the loop, no hidden daemonization.
   `Organization` gained a public `reproject_outcome` seam so `supervisor.py`
   never reaches into a private method.
4. **`sovereign-agent@97d4f14`** — `tests/test_supervisor.py`, including a
   real child-process, real-`SIGKILL` hard-kill proof
   (`tests/fixtures/hard_kill_worker.py`), never a preclassified `Refusal`
   injection.
5. **`sovereign-agent@0b175e1`** — mutation-checking pass: four decisive
   properties falsified (fix reverted, specific test confirmed red,
   restored to a byte-identical file via `diff` against a pre-mutation
   copy, re-confirmed green). One genuine gap found and closed by this
   process, not merely exercised: the "never guesses success" recovery
   receipt test checked only `assignment.state` (already hardcoded
   `FAILED` regardless of receipt status) and did not catch a mutation
   that flipped the receipt's own `status` field to `"completed"` —
   strengthened to assert the receipt directly, re-mutated to confirm the
   fix, restored.
6. **`sovereign-agent@2478e87`** — `docs/v1-unit8-supervisor-fencing-
   recovery.md` (status `PROPOSED`, not flipped to `ACCEPTED` — that is a
   later Master/Sparring/Principal act), both closed rulings updated
   additively with a dated Closure section, `docs/v1-unit7-workspace-
   lifecycle.md` given a small additive forward-pointer note in its own
   non-scope section.
7. **`sovereign-agent@344b77b`** — three migration-13-specific persistence
   tests: upgrade from a populated Unit-7-shaped database (real operational
   rows: outcome, SOW, completed assignment, a genuinely `CLAIMED` message,
   a receipt) preserves every row and adds the new columns as `NULL` on
   existing rows; idempotent re-recognition after success, proven usable
   (not merely present) by acquiring a real lease post-reopen; fail-closed
   rollback via a deliberately broken migration-13 script, confirmed no
   stamped version, no half-created table, no partially-applied `ALTER
   TABLE` column, and the pre-existing record untouched, with a clean
   recovery on the next open.

## The mutation-check log, in detail (Unit 7's own falsification discipline)

Every falsify/restore cycle below re-ran the full suite or the specific
test named, confirmed the exact failure symptom (not just "a test failed"),
then restored via `cp` from a pre-mutation backup and confirmed the restore
was **byte-identical** with `diff` before re-confirming green — not merely
"tests pass again," which would not distinguish a correct restore from an
accidental different fix.

1. `organization.py`'s terminal-transaction fence check (`WHERE ... AND
   current_execution_attempt = ?`) — removed the clause. A new test,
   `test_a_stolen_fence_mid_invocation_refuses_the_terminal_write`
   (simulates a supervisor recovery stealing the fence from inside
   `invoke_actor`, mid-call, before the terminal write runs — the real
   mechanism fencing-is-not-a-sandbox depends on), went red as expected.
   Restored, confirmed byte-identical, confirmed green. This is the single
   most load-bearing property in the whole unit.
2. `relay.py`'s `F-U4-1` fix — reverted to the original unconditional
   short-circuit. Three tests went red
   (`test_same_owner_expired_claim_mints_a_fresh_token_fu4_1`,
   `test_complete_with_a_stale_token_is_refused`,
   `test_dead_letter_with_a_stale_message_object_is_refused`). Restored,
   confirmed byte-identical, confirmed green.
3. `fencing.release_execution_attempt`'s fence-clearing `UPDATE` — removed
   it. First attempt at this mutated a *different*, redundant
   defense-in-depth `UPDATE` in `organization.py`/`supervisor.py` and
   found tests still passed — correctly, since `release_execution_
   attempt`'s own statement was still doing the real work; re-targeted to
   the actual load-bearing statement, which
   `test_release_execution_attempt_clears_the_fence` caught directly.
   Restored, confirmed byte-identical, confirmed green.
4. `supervisor.py`'s "never guesses success" recovery receipt —
   `status="failed"` flipped to `"completed"`. Caught
   `test_supervisor_recovers_a_real_sigkilled_assignment` but **not**
   `test_never_guesses_success_recovery_receipt_is_always_failed`, which
   only asserted `assignment.state != COMPLETED` (a fact already true
   regardless, since assignment state is hardcoded `FAILED` on this path
   independent of the receipt) — a genuine assertion gap the mutation
   found, not invented for the report. Fixed by asserting the receipt's
   own `status` field directly (the artifact `accept()`/
   `_require_deliverables` actually trust); re-mutated to confirm the
   strengthened test now catches it; restored, confirmed byte-identical,
   confirmed green.

## Stop conditions — none triggered

Re-checked each one explicitly before reporting back:

- No source assigns Pulse to Unit 8 — confirmed by re-reading the
  governing ruling and the SOW's own sequencing amendment 5 before writing
  any Pulse-adjacent code; none written.
- No source requires OS service installation in Unit 8 — confirmed; no
  `service` subcommand exists, stub or otherwise.
- Recovery never infers provider success — the mutation-check above (item
  4) is the direct proof, not merely a design intention.
- No new assignment or SOW state was needed — recovery reuses the
  existing `AssignmentState.FAILED`/`SowState.FAILED`.
- Migration 13 preserves every existing operational record — proven
  directly against a populated Unit-7-shaped database, not merely against
  an empty fresh one.
- Fencing does not weaken Unit 7's workspace boundary — `reclaim_
  workspace` is unchanged; the fence check gates whether it is ever
  *called* (only after a won terminal write), never how it behaves once
  called.
- Every cited commit, path, and review claim in this filing and in
  `docs/v1-unit8-supervisor-fencing-recovery.md` was read or run directly
  by this session, not taken on the spawn prompt's word — including
  independently re-verifying the Master's own line-number citations
  against the actual file contents before editing any of them.

## What was explicitly NOT run

Credentialed Claude/Codex/Cursor provider tests remain deselected and
unrun — the 9 `deselected` in every `pytest -q` run above are exactly the
pre-existing Unit 6/7 `live`-marked smokes; this unit added none of its
own and ran none of the existing ones. No live-provider evidence exists
anywhere in this unit's commits.

## What this unit did not do (full list lives in the doc itself)

Named in `docs/v1-unit8-supervisor-fencing-recovery.md`'s own closing
section, repeated here because it is a real, load-bearing scope boundary
found while writing the doc rather than a template placeholder: the
actor-lease CAS primitive (Property 1) is built and fully tested but is
**not** wired as a hard precondition to `run_assignment` or the CLI's
`run` command, unlike the execution-attempt fence (Property 2), which is.
Confirmed by `grep -n "acquire_actor_lease" src/sovereign_agent/
organization.py src/sovereign_agent/cli.py` returning nothing before
writing that sentence, not asserted from memory.

## Gate, run in full at the final commit

```
uv lock --check                              -> Resolved 20 packages
make verify                                  -> ruff format/check clean, mypy --strict clean,
                                                 270 passed / 9 deselected, runtime-deps -> pydantic,
                                                 budget 26/40 | 5263/6000 | 7/30, CLI --help/doctor/demo all exit 0
python scripts/verify_curriculum.py          -> 4 chapters, 4 exercises executed, all links resolve
git diff --check                             -> exit 0
python -m build --wheel                      -> clean build including fencing.py and supervisor.py
uv venv (isolated) + uv pip install the wheel -> installs exactly pydantic + its own deps
sovereign-agent supervisor --root PATH --once (installed console script, cwd=/tmp, outside source tree) -> exit 0
```

## Resume pointer for whoever reads this next

Head SHA on `unit-8/supervisor-fencing-recovery`:
**`344b77b48bd1f96e05a2927edece5dde4e3c9726`**. Branch not merged, no PR
opened by this stream per the spawn instruction — Master handles PR
creation, review routing, and the merge ritual. `docs/v1-unit8-supervisor-
fencing-recovery.md`'s status is `PROPOSED`; do not flip it to `ACCEPTED`
without the same Master/Sparring/Principal process Units 0-7 went through
(re-read `docs/v1-unit7-workspace-lifecycle.md`'s own acceptance-audit
section for the shape that process takes before repeating it here).

## Channel audit

All decisions and any would-be ruling-requests this session are filed in
this SOW: yes — no genuine policy fork was hit; every ambiguity resolved by
re-reading the governing docs directly rather than escalating. No open
question is being left for Master beyond the ordinary review/merge ritual
named above.
