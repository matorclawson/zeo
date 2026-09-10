---
sow: runtime-principal-definition
n: 58
schema_rev: 17
project: zero-employee
genre: sow
status: HANDOVER
lifecycle: HANDOVER
created: '2026-09-10'
updated: '2026-09-10'
restaufwand: "Root's isolated CI runs the new harness. This stream does not and will not invoke it. Live operational hold remains; no execution, no live transition. Root separately observes public lifecycle commit 5f2621e -- the bridge owner's own track, not this stream's."
binds: [operator-runtime-restoration]
resolved_by: "n/a -- a handover record, not itself resolving a ruling"
supersedes: runtime-principal-definition-SOW-57-handover-pin-commit-corrected.md
requested_by: "Master zeoruntime-master-g5, relaying CI-36's failure and CI-37's pass on the same production commit. CI-37 passed four actual-entrypoint cases (original restoration then a fenced second invocation; original still present, no duplicate bootstrap; candidate bootstrap timeout, no rollback; wrong registered pid, no effects) -- the bridge owner's own track, not this stream's, confirming the PRODUCTION entrypoint is sound. CI-36 failed exactly one of this stream's 34 tests: TestUnreachabilityProof.test_second_invocation_refused_at_phase_0_after_restoration_changed_the_pid, at 'assert bootstrap_called false' -- fake_runner_factory.daemon_present returned not bootstrap_called after bootout when old_daemon_actually_gone=True, asserting the daemon PRESENT before bootstrap. Explicit instruction: do not relax the assertion, do not claim the gate passed, and do not just flip the boolean -- a generic bootstrap_called flag cannot distinguish restoring the ORIGINAL from the candidate's own bootstrap, the identity-versus-occurrence confusion that took the daemon down, now living in the fixture rather than the (already-correct) production code. Build a new append-only harness revision -- preserve v12.py's bytes if unchanged, carry the harness forward by increment, not edit -- meeting three requirements: consistent evolving process state across both entrypoint invocations; a failure-or-uncertain bootout whose original process actually disappeared, a case no fixture had yet represented; explicit plist bytes at bootstrap proving original restoration, not a boolean. Return the exact corrected harness commit and the final script packet."
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: 3b7bffd09a1349f6087b0e38c2388a3a5cad8135
last_head_work_repo: 383b18ae4e031e9cda9c100aa91f833bca7ef34f
issue_first: true
ledger:
  - claim: v12-production-script-confirmed-unchanged-before-any-harness-work
    state: FINDING
    commit: "zero-employee@b7ceab00862cc1aefa8fd16942c937840fa49598"
    check: "shasum -a 256 on phased-daemon-transition-v12.py in both the shared work_worktree and the private preparation area, this round, before touching anything: 18d9dfe6498c54e3ee23d9e2ce1ec23d61452beef47830e6a9a602775f4832b3 in both places, identical to the digest handed over in SOW-56/57. No production-script edit was needed or made -- CI-37's own pass on the same commit, and CI-36's own isolated failure of exactly one harness test (not a production-code assertion), both independently corroborate that the entrypoint itself was never the defect this round."
    gate: "shasum -a 256, both locations, run this round -- identical to the prior handover's recorded value"
  - claim: root-cause-named-not-assumed-a-fixture-defect-not-a-production-defect
    state: FINDING
    commit: none
    check: "Read CI-36's own failure precisely: fake_runner_factory's daemon_present() returned `not state['bootstrap_called']` once bootout had run -- true (present) until ANY bootstrap fired, backwards for a daemon meant to read gone between bootout and restoration. Per explicit instruction, a bare flip was rejected as insufficient BEFORE writing anything: bootout success takes the CANDIDATE bootstrap path in the happy case, so a generic 'a bootstrap happened' boolean cannot tell restoration of the ORIGINAL apart from the candidate's own transition -- the identity-versus-occurrence confusion the real incident's own old_daemon_gone substring defect embodied, now a third instance of the same class (after gate-25's endpoint mode and old_daemon_gone's fake launchctl list), each time resolved by correcting a fixture rather than a rule because the production code was right and the world-model was too simple."
    gate: "n/a -- diagnosis, read directly against the fixture's own prior code, not re-argued from memory"
  - claim: fakehoststate-authored-real-evolving-identity-not-booleans
    state: FINDING
    commit: none
    check: "FakeHostState (new class) tracks the ACTUAL simulated process table (pid -> executable) and launchd registration as real, mutating state -- do_bootout(original_actually_disappears) removes the original executable's pid from the table only when told the disappearance is real, independent of what the registration read later reports (the separation requirement 2 needs); do_bootstrap(plist_path) reads the ACTUAL BYTES at plist_path at call time and derives the resulting executable identity from THOSE BYTES (matched against the fixture's own known original/candidate plist byte strings) -- never from which code path is calling, and logs every call (plist_bytes, pid, exe) for later, explicit, byte-level assertion. fake_runner_factory's ps -axo, ps -p, and launchctl print handlers all derive their answers from this one shared object, never a per-test boolean."
    gate: "python3 -m py_compile phased-daemon-transition-v12-harness-test-v2.py -> OK, run repeatedly through authoring"
  - claim: three-requirements-met-with-dedicated-tests
    state: FINDING
    commit: none
    check: "(1) TestStatefulTwoInvocationLifecycle.test_first_call_restores_original_by_plist_bytes_second_call_refused_at_phase_0 constructs ONE FakeHostState and passes the SAME runner/host to TWO real, separate run_transition() calls with no reset and no per-call override -- the second call is refused naturally by Phase 0's own pinned-manifest protected-process check ('refusing to guess') because the fake world genuinely evolved (the manifest's recorded daemon pid no longer exists in host.processes after restoration), not because a test-authored runner2 override forced it, closing the prior test's own acknowledged simplification. (2) The SAME test asserts host.bootstrap_log[0]['plist_bytes'] == host.original_plist_bytes and != host.candidate_plist_bytes, and host.bootstrap_log[0]['exe'] == host.original_exe -- explicit bytes, not a boolean, proving WHICH THING the restoration's own bootstrap actually installed. (3) TestUncertainBootoutWithRealDisappearance.test_registration_stuck_uncertain_despite_real_disappearance_never_guessed sets host.bootout_disappears=True (ground truth: the process really leaves host.processes) while host.registration_read_mode='uncertain' forces launchctl print to a non-0/non-113 exit for the whole run -- asserts the transition aborts with 'did not prove the old daemon gone', that restore_original_service's own precondition ALSO refuses (zero bootstrap_log entries), and separately confirms via host.processes that the daemon really was gone throughout -- the system stays unresolved, never guessing either way, exactly the case no prior fixture represented."
    gate: "python3 -m py_compile phased-daemon-transition-v12-harness-test-v2.py -> OK; not executed by this stream, per standing ceiling -- root runs isolated CI"
  - claim: handed-over-with-a-freshly-independently-verified-fixed-content-pin
    state: SHIPPED
    commit: "zero-employee@383b18ae4e031e9cda9c100aa91f833bca7ef34f"
    check: "Per the prior round's own correction (SOW-57), the commit identity was re-derived by a SINGLE, fresh, unambiguous command immediately after the commit -- `git log -1 --format=%H` -- and independently cross-checked by `wc -c` (40) and `git show --stat` (confirms scripts/phased-daemon-transition-v12-harness-test-v2.py, 941 insertions) before being cited anywhere, never assembled from fragments of a multi-command block. Immediately before copying the finished file back: shared work_worktree confirmed clear of this stream's own untracked drafts (only the already-recorded relay.py hunk and files belonging to other actors present, none touched); after copying, sha256 re-verified identical to the private-area source (04530ae60944f600b44c1d4ff7abebf65712247f529234ace45ce7a51ec9e665); `uv run ruff format --check .` / `uv run ruff check .` both re-confirmed clean across the whole shared tree post-copy; committed by EXPLICIT PATHSPEC (git commit -- scripts/phased-daemon-transition-v12-harness-test-v2.py), confirmed by the commit's own '1 file changed' summary, leaving other actors' unrelated staged/modified files in the tree completely untouched."
    gate: "shasum -a 256 (private area vs shared worktree, post-copy), git log -1 --format=%H (fresh, single command), wc -c on the resulting string, git show --stat -- all run fresh this round"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HANDOVER

# runtime-principal-definition SOW-58 — harness v2 fixes the identity-versus-occurrence defect CI-36 found (supersedes SOW-57)

## 0. What this closes

CI-37 (the bridge owner's own track) already passed four actual-entrypoint
cases against the SAME production commit (`b7ceab0...`) -- the entrypoint
itself was not in question this round. CI-36 failed exactly one of this
stream's 34 harness tests, in the harness's own fixture, not the
production code. This SOW closes that one failure with a new,
append-only harness revision; `phased-daemon-transition-v12.py` is
untouched (digest re-confirmed identical to the prior handover before any
work began).

## 1. The root cause, and why a boolean flip was rejected

`fake_runner_factory`'s `daemon_present()` read `not
state["bootstrap_called"]` once bootout had run -- present until ANY
bootstrap fired, backwards for a daemon meant to read as gone between
bootout and restoration. Per explicit instruction, simply inverting that
boolean was rejected before it was ever tried: bootout success takes the
CANDIDATE's own bootstrap path in the ordinary happy case, so a generic
"a bootstrap happened" flag can never distinguish restoring the ORIGINAL
from the candidate's own transition. That is the identity-versus-
occurrence confusion the real incident's `old_daemon_gone` substring
defect embodied -- now the third instance of the same class of mistake in
this lineage (after gate-25's endpoint mode and `old_daemon_gone`'s own
fake `launchctl list`), each time resolved by correcting a fixture, not a
rule, because the production code was right and the world-model was too
simple.

## 2. `FakeHostState` -- real identity, not labels

A new class tracks the actual simulated process table (`pid ->
executable`) and launchd registration as real, mutating state. `do_bootout`
removes the original executable's pid only when told the disappearance is
real -- independent of what the registration read later claims, the exact
separation requirement 2 needs. `do_bootstrap` reads the ACTUAL BYTES at
the plist path passed to it and derives the resulting executable identity
from those bytes -- never from which code path called it -- and logs every
call for explicit, byte-level assertion later.

## 3. The three requirements, each with its own test

1. **Consistent evolving state across both invocations** --
   `TestStatefulTwoInvocationLifecycle` shares ONE `FakeHostState` across
   TWO real, separate `run_transition()` calls with no reset and no
   per-call override; the second call is refused naturally by Phase 0's
   own pinned-manifest check, because the fake world genuinely evolved.
2. **A failure/uncertain bootout whose original process actually
   disappeared** -- `TestUncertainBootoutWithRealDisappearance` sets
   ground-truth disappearance (`host.processes` loses the original pid)
   while forcing the registration read to stay uncertain for the whole
   run; asserts the system stays unresolved -- never guesses gone, never
   guesses still-present, and restoration's own precondition also
   correctly refuses to bootstrap blind.
3. **Explicit plist bytes at bootstrap** -- the same first test asserts
   `host.bootstrap_log[0]["plist_bytes"] == host.original_plist_bytes`
   (and `!=` the candidate's) -- bytes, not a boolean, proving which thing
   the restoration actually installed.

## 4. The corrected pin, re-derived by a single fresh command this time

```
phased-daemon-transition-v12.py                       sha256: 18d9dfe6498c54e3ee23d9e2ce1ec23d61452beef47830e6a9a602775f4832b3  (unchanged, 1207 lines)
phased-daemon-transition-v12-harness-test-v2.py        sha256: 04530ae60944f600b44c1d4ff7abebf65712247f529234ace45ce7a51ec9e665  (941 lines)
work_repo commit: zero-employee@383b18ae4e031e9cda9c100aa91f833bca7ef34f
```
`git log -1 --format="%H"` run alone, immediately after the commit, cross-
checked by `wc -c` (40) and `git show --stat` -- never assembled from a
multi-command block's mixed output, per SOW-57's own lesson. Committed by
explicit pathspec, locally only, not pushed. Neither file executed by
this stream. Live operational hold unchanged; no execution, no live
transition.
