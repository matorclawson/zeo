---
sow: unit-8-supervisor-fencing-recovery
project: sovereign-agent
rev: b
n: 2
schema_rev: 17
incarnation: 933cc2bc
created: 2026-08-28
updated: 2026-08-28
supersedes: 1
requested_by: "Principal ruling on PR #31 at head sovereign-agent@344b77b, relayed by the coordinator mid-session"
status: HANDOVER
lifecycle: HANDOVER
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zeroemployeeorg/sovereign-agent
work_worktree: /Users/rodbot/code/zeroemployeeorg/sovereign-agent
branch: unit-8/supervisor-fencing-recovery
last_host: rodbot-desktop
last_head_sow_repo: bdd669a399e831d660d7c3c73d30e1016b34f8fc
last_head_work_repo: 684ca84363caabdb8d887c6b0bdc8794ffc773d6
issue_first: false
standdown_cause: DOD-MET
standdown_ground: "full gate green at 684ca84, run TWICE consecutively to prove the repeatability regression this round found is genuinely closed (make verify, pytest 278/278, budget 26/40|5454/6000|7/30, curriculum, runtime-deps, git diff --check, migration-14 upgrade/idempotency/rollback tests, clean wheel build + installed-CLI smoke outside source tree, TWO consecutive demo invocations from the installed wheel both succeeding)"
next_three_acts: ["Master/Sparring re-verify at the new head 684ca84 and route PR #31 accordingly", "if further findings land, continue on this same branch and this same SOW chain rather than starting a new one", "once accepted, flip docs/v1-unit8-supervisor-fencing-recovery.md's status from PROPOSED to ACCEPTED per the Master/Sparring/Principal ritual -- still not performed by this stream"]
ledger:
  - claim: actor-lease-wired-as-hard-precondition
    state: SHIPPED
    commit: sovereign-agent@8ddc77b
    check: "python -m pytest -q tests/test_fencing.py -k 'second_assignment_for_the_same_actor or bypass_the_actor_lease or reverifies_the_lease' -> real two-process test, invoke_actor spied and shown to fire zero times for the refused process; mutation-checked"
    gate: "make verify"
  - claim: migration-13-amendment-reverted-migration-14-added
    state: SHIPPED
    commit: sovereign-agent@684ca84
    check: "python -m pytest -q tests/test_persistence.py -k migration_14 -> 3 passed, including a direct reproduction of the real sqlite3.OperationalError this round hit against a live local database before the fix"
    gate: "make verify"
  - claim: actor-lease-released-on-completion
    state: SHIPPED
    commit: sovereign-agent@684ca84
    check: "python -m pytest -q tests/test_fencing.py -k releases_the_actor_lease -> 1 passed; mutation-checked; make verify run twice consecutively, both green, from both the source tree and an installed wheel"
    gate: "make verify"
  - claim: documentation-and-ruling-addendum
    state: SHIPPED
    commit: sovereign-agent@684ca84
    check: "docs/v1-unit8-supervisor-fencing-recovery.md Property 1/2 rewritten, closed gap removed, new proof-matrix commands verified live; docs/rulings/2026-08-26-one-process-per-actor.md gets an additive addendum; docs/rulings/2026-08-26-deferral-unit4-fencing.md re-read and correctly left untouched (its closure is about the mailbox, unaffected by this round)"
    gate: "make verify"
  - claim: changelog-entry-added
    state: SHIPPED
    commit: sovereign-agent@684ca84
    check: "CHANGELOG.md Unit 8 entry under Unreleased, following the Unit 6.5/Providers entries' own style; Unit 7 correctly left without an entry per instruction"
    gate: "none -- documentation, no automated gate"
  - claim: full-gate-green-at-corrected-head
    state: SHIPPED
    commit: sovereign-agent@684ca84
    check: "uv lock --check; make verify run twice consecutively (both green); verify_curriculum.py -> 4 chapters/4 exercises/links resolve; git diff --check -> exit 0; clean python -m build --wheel, installed into a fresh isolated uv venv, sovereign-agent supervisor --root PATH --once AND two consecutive sovereign-agent demo store invocations against the same root, all exit 0, run from cwd=/tmp outside the source tree"
    gate: "make verify"
---

# SOW — Unit 8 Rev B: Principal-ruled correction, actor lease wired as a hard precondition

## What arrived mid-session

While filing SOW-01 (implementation complete, head `344b77b`), the
coordinator relayed a Principal ruling on PR #31: `CHANGES_REQUESTED`.
Sparring's independent review, verified by the Principal before ruling,
found that `fencing.acquire_execution_attempt` is keyed purely by
`assignment_id` — two *different* assignments for the *same* actor could
each acquire their own execution attempt and run under two separate
processes, unaffected by anything the first implementation built. The
Principal rejected the reading that this was a documented scope boundary
rather than a defect: "Assignment fencing prevents stale canonical
commits, but it does not enforce actor-hosting exclusivity before
invocation. They are different guarantees." Required correction: wire the
actor lease as a hard precondition to invocation in `run_assignment`
(before anything else is touched, the same slot Unit 7 established), bind
the execution-attempt token to it, add a real two-process test, prove the
ordinary CLI `run` path cannot bypass it, and add a CHANGELOG entry.

Continued on the same branch (`unit-8/supervisor-fencing-recovery`), the
same SOW chain, per the coordinator's own instruction — not a fresh start.

## What shipped, in commit order

1. **`sovereign-agent@8ddc77b`** — `organization.run_assignment` now calls
   `fencing.acquire_or_renew_actor_lease` as the first thing it does,
   before the `workspace_policy` check, before any symlink check, before
   the SOW or assignment state is touched. `acquire_execution_attempt`
   requires the actor lease's own fencing token and re-verifies it inside
   its own transaction (closing a real TOCTOU gap, not merely trusting the
   caller). Migration 13 was (incorrectly, see below) amended in place to
   add `execution_attempts.actor_lease_fencing_token`. Two decisive tests
   added: a REAL two-process proof (`invoke_actor` spied and shown to fire
   zero times for the refused process) and a proof the ordinary CLI `run`
   path cannot bypass the fence. Both mutation-checked.
2. **`sovereign-agent@684ca84`** — a self-correction, found by re-running
   the full gate exactly as required before reporting back rather than
   reporting the first green run as final:
   - **Migration 13 must not be amended.** `make verify` hit a real
     `sqlite3.OperationalError` against a local database from earlier this
     session that already had version 13 stamped in its shipped shape.
     Reverted migration 13 to its exact prior bytes; added migration 14
     (`ALTER TABLE execution_attempts ADD COLUMN actor_lease_fencing_token
     INTEGER`, nullable — the table is transient, so no pre-existing row
     is worth refusing the migration over). `fencing._attempt_from_row`
     tolerates a legacy NULL via a sentinel that can never equal a real
     token.
   - **Actor leases must release on completion, not merely expire.** Even
     with migration 14 fixed, two *consecutive* `make verify` runs still
     collided with no crash between them: a completed `run_assignment`
     call was never releasing its actor lease, only its execution attempt,
     so a short CLI-shaped process kept the actor locked out for the rest
     of the 5-minute TTL after it had already exited. New
     `fencing.release_actor_lease` (compare-and-set `DELETE`) called at
     the end of a successful `run_assignment`, right after
     `reclaim_workspace`, reachable only when this call's own fenced
     terminal write won. Verified live: `make verify` run twice
     consecutively, both green, from both the source tree and an installed
     wheel.
   - The two decisive two-process tests from commit 1 needed redesigning:
     they previously left process A's *completed* run holding its lease at
     full TTL, which the release fix made impossible to observe (process A
     now releases immediately on completion). Redesigned to hold process A
     mid-invocation via a real `threading.Event` stall, with a genuinely
     separate `Organization` instance opened *inside* the worker thread
     (SQLite connections are not thread-safe across threads — a second
     real bug this surfaced and fixed).
   - Documentation updated: `docs/v1-unit8-supervisor-fencing-recovery.md`
     Property 1 rewritten as a hard precondition, not an available
     primitive; the closed gap removed from "what this unit did not do"
     and replaced with the one honest remainder found while writing the
     update (a resident supervisor does not yet proactively renew idle
     leases between ticks — safe, not a background loop). New proof-matrix
     command blocks verified live. Mutation-check log extended with three
     more falsify/restore rounds. `docs/rulings/2026-08-26-one-process-
     per-actor.md` gets an additive addendum stating plainly that its
     prior closure was true of the standalone primitive but did not claim
     it was wired in — the exact gap this round closed.
     `docs/rulings/2026-08-26-deferral-unit4-fencing.md` was re-read and
     correctly left untouched: its own closure is about the mailbox
     (`relay.py`), which this round never touched.
   - `CHANGELOG.md` gains a Unit 8 entry under `## Unreleased`, following
     the Unit 6.5/Providers entries' own established style. Unit 7 still
     has no entry — left alone, a known separate gap named explicitly by
     the Principal as not this stream's to fix.

## Mutation-check additions this round

Three further falsify/restore rounds, on top of the four already recorded
in SOW-01, all following the same discipline (fix reverted, specific test
confirmed red, restored and confirmed byte-identical via `diff`, re-
confirmed green):

5. Bypassed the top-of-method actor-lease acquisition entirely — both
   decisive two-process tests went red, via a different but still-correct
   `Refusal` from `acquire_execution_attempt`'s own re-verification (real
   defense in depth, not a masked failure).
6. Forced `acquire_execution_attempt`'s own lease re-verification to
   `True` unconditionally, in isolation — the two top-of-method-covered
   tests correctly stayed green (the earlier acquisition already refused
   first), which motivated adding a third, more isolated test
   (`test_acquire_execution_attempt_reverifies_the_lease_even_if_the_
   caller_lost_it_since`) that went red under this mutation, confirming
   the re-verification is independently load-bearing.
7. Removed the actor-lease release call — the new
   `test_a_completed_run_releases_the_actor_lease_for_a_fresh_process`
   went red.

## Gate, run at the final commit — twice, deliberately

```
uv lock --check                              -> Resolved 20 packages
make verify (run 1)                          -> all green, 278 passed/9 deselected
make verify (run 2, immediately after)       -> all green again -- the repeatability
                                                 regression this round found and fixed
                                                 is confirmed genuinely closed, not
                                                 merely unobserved once
python scripts/verify_curriculum.py          -> 4 chapters, 4 exercises, links resolve
git diff --check                             -> exit 0
python -m build --wheel                      -> clean, includes fencing.py/supervisor.py
uv venv (fresh isolated) + install the wheel -> exactly pydantic + its own deps
sovereign-agent supervisor --root PATH --once (installed, cwd=/tmp)      -> exit 0
sovereign-agent demo store --root PATH (installed, cwd=/tmp) x2 in a row -> both ACCEPTED
```

## What was explicitly NOT run

Credentialed Claude/Codex/Cursor provider tests remain deselected and
unrun — 9 deselected in every run above, unchanged from SOW-01, exactly
the pre-existing Unit 6/7 `live`-marked smokes.

## Resume pointer for whoever reads this next

Head SHA on `unit-8/supervisor-fencing-recovery`: **`684ca843
63caabdb8d887c6b0bdc8794ffc773d6`**, pushed to origin and confirmed
byte-identical (`git diff origin/... local` empty). PR #31 will pick up
these commits automatically — no second PR opened, per the coordinator's
own instruction. Sparring's prior technical co-sign on `344b77b` is stale
by the coordinator's own statement; re-review is owed at this new head,
not assumed carried forward.

## Channel audit

All decisions this session are filed in this SOW chain: yes. The one
judgment call made without an explicit ruling — reverting an in-place
migration-13 amendment in favor of a fresh migration 14, rather than
asking whether amending was acceptable — was resolved directly against
this codebase's own documented forward-only migration discipline
(`database.py`'s own docstrings, migration 12's frozen-content precedent,
and `test_a_migration_that_cannot_preserve_the_ledger_refuses_to_run`'s
established pattern), re-verified live against a real local database
before deciding, not merely asserted from doctrine. No open question is
left for Master beyond the ordinary re-review/merge ritual.
