---
sow: runtime-unattended-bridge
n: 39
schema_rev: 17
project: zero-employee
genre: sow
created: '2026-09-10'
updated: '2026-09-10'
supersedes: 38
resolved_by: "ruling: RULING-442"
status: HELD
lifecycle: SELF-CORRECTION
issue_first: true
requested_by: "Master's counterexample against the SOW-38 candidate (commit 9b939c25): a RETURNING former decider (bootstrap with terminal-obsolete, rebind to terminal-current via the record only, then demote-and-regrant OR an A-B-A handover) silently resurrects the superseded terminal, because the distinct-successor branch derived native_session_name from the promoted instance's own raw row, which rebind_decider_native_session_core never touches. Root's CI-34 behaviourally confirmed both paths fail at commit 9b939c25 while CI-33, the full gate, PASSED 1317 tests at that SAME commit -- a green suite that cannot reach a case its own fixture space excludes. RULING-442 Amendment 6 (filed 621f3fb6) records that Amendment 2's own wording predated the canonical-only rebind and, applied literally, produced the defect; requires one of two permitted resolutions (explicit fresh binding, or clear-and-route-safely), proposed by this stream rather than silently picked, plus tests reaching the returning-owner case and a correction to the now-disproven comment."
binds: [operator-runtime-restoration]
done_when: "root's isolated CI runs the new returning-decider tests against commit dcc23b3 and both pass, plus the full gate stays green -- not true yet from this stream's own vantage; separately, the local push to origin remains blocked by a pre-push pytest hook showing 5 failures that CONTRADICT root's own clean CI-33 run of the parent commit, which is restaufwand for whoever owns that hook or the shared worktree's environment, not this stream's own code"
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 721013da
last_head_work_repo: dcc23b3763e0ddef85541bffc3d8a581943c3f41
ledger:
  - claim: amendment-6-resolution-proposed-and-applied-any-non-same-decider-grant-clears-the-binding
    state: SHIPPED
    commit: "zero-employee@dcc23b3763e0ddef85541bffc3d8a581943c3f41"
    check: "promote_principal_authority's case 2 (any grant where instance_id != current_decider) now sets decider_native_session_name/_bound_at to None unconditionally, never deriving them from the promoted instance's own row -- for a genuinely fresh successor or a returning former decider alike, since the two cannot be safely distinguished from inside this function (a returning decider's row can be arbitrarily stale precisely because rebind_decider_native_session_core deliberately never writes instance rows). THE PROPOSED RESOLUTION, stated explicitly, not picked silently: 'clear and route safely' over 'require an explicit fresh binding' -- chosen because it adds no new confirmation parameter (consistent with rebind's own no-confirmed_*-flag design, guards are the safety, not ceremony) and costs the same one-time operational step (an explicit rebind call) a genuinely fresh successor already required under the prior, also-incorrect code -- so the fix closes the returning-decider gap without adding new friction to the already-correct fresh-successor path."
    gate: "python3 -m py_compile && ruff format --check && ruff check, all clean on src/zero_employee/relay.py"
  - claim: false-comment-corrected-two-tests-reaching-the-returning-owner-case-added-through-public-apis
    state: SHIPPED
    commit: "zero-employee@dcc23b3763e0ddef85541bffc3d8a581943c3f41"
    check: "The prior comment claiming a distinct-successor target 'could never have been the target of a prior rebind' is corrected in place (append-don't-revert: the false claim and why it was false are both stated, not silently deleted) to name the returning-decider counterexample directly, citing RULING-442 Amendment 6 (621f3fb6). Two new tests added to tests/test_decider_native_session_lifecycle_coupling.py, both through public APIs (bootstrap_principal_authority/promote_principal_authority/register), matching root's own two named paths exactly: test_returning_decider_regrant_after_demotion_does_not_resurrect_the_superseded_terminal (demote A, regrant A) and test_returning_decider_via_a_b_a_handover_does_not_resurrect_the_superseded_terminal (promote B superseding A, then promote A superseding B). Both assert the canonical record reads None/None after the return, and both independently confirm the PREMISE first (A's own raw row still carries the pre-rebind value throughout, via _load_instance_raw). The pre-existing case-2 test's own name and reasoning were also corrected to the fixed mechanism, not left describing the disproven one."
    gate: "python3 -m py_compile && ruff format --check && ruff check, all clean; tests committed for root's own isolated execution, never run on this host"
  - claim: local-push-blocked-by-a-pre-push-pytest-hook-that-contradicts-roots-own-clean-ci-of-the-parent-commit
    state: FINDING
    commit: "none — a discrepancy record, not a code change"
    check: "git push triggers a pre-push hook running the full pytest suite ON THIS HOST -- itself already outside this stream's own standing no-host-test-execution discipline (SOW-23), and unavoidable since it fires automatically on push, not by this stream's own choice. It reports 5 failures in tests/test_relay.py (test_principal_bootstrap_marker_window_is_structurally_impossible and four others), reproduced IDENTICALLY against both commit 9b939c25 and this rev's own dcc23b3. This DIRECTLY CONTRADICTS Master's own report that root's CI-33 (an isolated, clean-checkout run) PASSED ALL 1317 Python tests at commit 9b939c25 -- the exact same commit this local hook fails. Per this stream's own standing trust hierarchy (root's isolated CI is the verdict; a host run is not), this local discrepancy is treated as shared-worktree environment contamination (a stale corpus fixture, a cached artifact, or cross-stream state bleed in this heavily concurrent directory), not a real defect in the committed candidate -- but it is NOT this stream's place to unilaterally bypass the hook (--no-verify) without explicit authorization, per the standing rule against skipping hooks. Reported here rather than worked around."
    gate: "none — a discrepancy report; root's own clean CI-33 result on the parent commit is the actual gate that already passed"
---

# SOW — runtime-unattended-bridge · Rev 39 · RULING-442 Amendment 6 applied; push held on a hook that disagrees with root's own clean CI

## A. The counterexample, and the fix

Root's CI-34 behaviourally proved: a decider who is rebound (record-only),
then loses and regains authority (by demotion-and-regrant, or by an A→B→A
handover), had their pre-rebind terminal silently resurrected by the
"distinct-successor" branch, because that branch trusted the promoted
instance's OWN row -- which `rebind_decider_native_session_core` never
touches, by design. Fixed: **any grant to an instance that is not already
the current decider clears the binding unconditionally** (RULING-442
Amendment 6's "clear and route safely" resolution, chosen over "require an
explicit fresh binding" because it adds no new confirmation ceremony and
costs no more than the fresh-successor path already required). Two tests
now reach both paths root named, through public APIs only, and the
disproven comment is corrected in place with the real reasoning.

## B. The push is blocked, but not by this stream's own defect

`git push` here runs a pre-push hook that executes the full `pytest` suite
on this host. It shows 5 failures in `tests/test_relay.py`, reproduced
identically against BOTH commit `9b939c25` and this rev's `dcc23b3` --
but Master's own report states root's isolated CI-33 **passed all 1317
tests at `9b939c25`**, the same commit. Two clean, independent runs of the
SAME commit disagree; per this stream's own standing doctrine, root's
isolated run is the verdict, a host run is not. This is recorded as
environmental (shared-worktree contamination), not a real regression --
but bypassing the hook (`--no-verify`) without explicit authorization is
not this stream's call to make unilaterally, so the push is held and
reported rather than forced.

**The exact candidate SHA for root: `dcc23b3763e0ddef85541bffc3d8a581943c3f41`.**
The commit exists, is fully formed, and has been verified via
`py_compile`/`ruff format`/`ruff check`; only the push to the GitHub
remote is held.

## Resume pointer

Either Master authorizes the local bypass explicitly (naming it, per the
standing rule), or root validates `dcc23b3` directly against whatever
channel it used to reach `9b939c25` for CI-33/CI-34, independent of this
worktree's own push. `_DECIDER_NATIVE_SESSION_LIFECYCLE_BUILT` remains
`False`, unchanged.

**Channel audit:** all decisions, findings, and this held status are
filed in this SOW chain — yes, this rev.
