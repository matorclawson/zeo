---
sow: runtime-principal-definition
n: 7
schema_rev: 17
project: zero-employee
genre: sow
status: SHIPPED
lifecycle: SELF-CORRECTION
created: '2026-09-10'
updated: '2026-09-10'
restaufwand: 1
binds: [operator-runtime-restoration]
supersedes: runtime-principal-definition-SOW-6-relay-implementation-landed-wrong-tree-incident-closed.md
requested_by: "Master zeoruntime-master-g5, relaying Principal's full review of the first version (msg_8fb52125): five defects found, all ending in a second deciding authority, required fixes named explicitly"
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: 7260a87965981a31c5c9eebcb1234c531c603871
last_head_work_repo: e30d4a5648c7c2459441ad8ce51c05d00cd6e415
issue_first: true
ledger:
  - claim: five-duplicate-authority-defects-closed
    state: SHIPPED
    commit: zero-employee@e30d4a5648c7c2459441ad8ce51c05d00cd6e415
    check: "python3 -m py_compile src/zero_employee/relay.py tests/test_relay.py -> exits 0 (syntax-only, no test executed on this host); grep -c '^def test_' tests/test_relay.py -> 38 (31 prior + 7 new regression cases, one per defect plus a same-id-overwrite/after-retirement pair for DEFECT 3); grep -n 'unix.Flock\\|O_NOFOLLOW' against the cited Go source confirms the reused shape's exact flags match _principal_authority_lock's os.open call (O_CREAT|O_RDWR|O_NOFOLLOW, 0o600)"
    gate: "make verify / the isolated worker, run by Principal per RULING-437 -- not run on this host by this stream"
  - claim: concurrent-promoters-regression-is-a-real-two-thread-race-not-an-assertion
    state: FINDING
    commit: zero-employee@e30d4a5648c7c2459441ad8ce51c05d00cd6e415
    check: "test_principal_concurrent_promoters_only_one_wins uses threading.Barrier(2) and two real threads calling promote_principal_authority against the same on-disk corpus through the same fcntl.flock; it asserts exactly one thread's result is a saved deciding instance and the other's is a caught RelayError containing 'active deciding principal' -- read the test body, this is not this stream's own summary of what it does"
    gate: "same isolated-worker gate; this claim is honest specifically because the isolated worker, not this stream, will be the one to see it actually pass or fail"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** SHIPPED

# runtime-principal-definition SOW-7 — five duplicate-authority defects closed

## 0 — Stream identity handshake

**Stream:** `runtime-principal-definition` · **SOW:** this file, `n: 7`,
`supersedes: SOW-6` · **DoD:** each of Principal's five named defects has a
traceable fix in the committed diff, a regression test naming the defect it
closes, and this stream's own claim about the concurrency fix is scoped to
what the isolated worker will actually observe, not asserted as already
proven by prose.

## 1 — The five defects, each traced to its exact fix

**DEFECT 1 — promotion bypassed entirely.** The first version's guard was
`if seat_type == "principal" and authority != "none" and existing is None`.
`register(principal, id)` (creates standby) followed by
`register(same id, write_authority="workspace-write")` has `existing is not
None` on the second call, so the guard never fired and authority was set
directly. **Fixed**: the guard is now unconditional on `existing` — any
CALLER-SUPPLIED `write_authority != "none"` for a principal seat is refused
by `register()`, fresh id or not; only `bootstrap_principal_authority()` and
`promote_principal_authority()` may ever set it. Preserving an existing
instance's OWN authority across a plain refresh call (no `write_authority`
argument at all) is unaffected — that path never touches the guard.
Regression: `test_principal_register_cannot_bypass_promotion_via_second_call`.

**DEFECT 2 — identity was mutable.** Re-registering an existing instance id
under a different `seat_type` silently reassigned it, so anything checking
`seat_type` for that id downstream would be checking a name that had been
reassigned under it. **Fixed**: `register()` now raises if
`existing.seat_type != seat_type`. Applied seat-agnostically (not only to
principal) since it is a pure data-integrity invariant no legitimate caller
should ever need to violate. Regression:
`test_principal_register_refuses_wrong_seat_id_reuse`.

**DEFECT 3 — bootstrap was not one-time.** Two separate holes: same-id
overwrite (bootstrap never checked for an existing row at all), and bootstrap
being re-openable after the project's only prior decider retired (the
existing-deciding check filtered on `status == "active"`, so a retired
decider — whose `write_authority` `retire()` never clears — stopped counting
as "this project already had one"). **Fixed**: bootstrap now refuses
outright if `instance_path(...)` already exists for that id (any status), and
separately checks ALL instances regardless of status for
`write_authority != "none"` — once any principal instance has EVER held
deciding authority in a project, bootstrap is permanently closed for that
project; every subsequent transition goes through `promote_principal_authority()`,
which correctly allows a fresh promotion once the prior decider is genuinely
retired (a retired instance does not count as an active colliding peer).
Regressions: `test_principal_bootstrap_refuses_same_id_overwrite` and
`test_principal_bootstrap_refuses_after_prior_decider_retired` (the second
also proves the documented way through — promote with no
`supersedes_instance_id` — still works once the prior has retired).

**DEFECT 4 — no serialization; two promoters could both win.** No lock
covered the read-peers/decide/write sequence in `register()`, `bootstrap_principal_authority()`,
or `promote_principal_authority()`; individual `_atomic_write` calls give
atomicity per file, never across the multi-file read-decide-write sequence a
transition actually is. **Fixed by reusing the proven pattern named by
Principal, not inventing one**: `internal/terminalactivation/project_generation.go`'s
`advanceGeneration` was read directly (`os.OpenFile(..., O_CREATE|O_RDWR|O_NOFOLLOW,
0600)`, `unix.Flock(LOCK_EX)`, deferred unlock-then-close, held across the
whole critical section) and reproduced in Python as
`_principal_authority_lock()` — same flags (`os.O_CREAT | os.O_RDWR |
os.O_NOFOLLOW`, `0o600`), same `fcntl.flock(LOCK_EX)`/`LOCK_UN` shape, same
"hold across the entire sequence" discipline. Taken only when
`seat_type == "principal"` inside `register()` (master/sparring/stream keep
their exact prior, unlocked behavior — no concurrency fix was assigned or
measured for them, and adding one unasked would be scope creep on an already
dangerous change) and unconditionally inside both new functions. **The
claim-discipline rule Principal stated is honored literally**: this SOW does
not claim the lock prevents even transient duplicates on the strength of the
code alone. `test_principal_concurrent_promoters_only_one_wins` runs two real
threads through `threading.Barrier`, contending on the actual `fcntl.flock`
against the actual on-disk corpus, and asserts the OUTCOME (one saved
decider, one caught `RelayError`) — that is what converts "the lock makes it
impossible" from an assertion into a claim, and this stream has not run that
test to see it pass; the isolated worker has that job.

**DEFECT 5 — destructive before validating.** `promote_principal_authority()`
accepted a retired target with no status check, and demoted the named prior
BEFORE confirming the requested `write_authority` was even a valid value —
so a request doomed to fail validation could still strip the project's only
decider first, a DIFFERENT catastrophe from two deciders, not a smaller one.
**Fixed**: `write_authority` is checked against the real `WriteAuthority`
values before anything else runs; the target's `status` is checked
(`!= "active"` refuses); all peer-collision and `supersedes_instance_id`
resolution happens next; ONLY once every check has passed does the function
write anything, and the prior's demotion and the target's promotion are the
literal last two statements, both inside the same lock acquisition.
Regressions: `test_principal_promote_refuses_retired_target` and
`test_principal_promote_invalid_authority_preserves_prior` (asserts the named
prior's `write_authority` is byte-for-byte unchanged after the refused call).

## 2 — A defect this stream found while re-tracing its own tests against the fix

Fixing DEFECT 1-3 exposed a sixth, self-found issue while manually tracing
test 5 (`test_principal_standby_never_collides_with_the_deciding_instance`)
against the corrected code: `resolve()`'s own exclusivity check counted ANY
active principal instance toward its ">1 raises" fail-closed rule, with no
awareness of the standby/deciding distinction `register()`'s peer-check
already had. The moment a legitimate standby successor coexists with the
sole decider — exactly the state item 4's "ready-to-resume session" needs to
be NORMAL — `resolve(seat="principal")` itself would raise "multiple active
principal instances (fail closed)" on a state that is not actually a
duplicate-authority hazard. **Fixed in the same commit**: `resolve()`'s
exclusivity count for `"principal"` now filters to `write_authority != "none"`
peers only, matching `register()`'s logic exactly; the function's RETURN
value is unchanged (still every active instance, standby and deciding
alike) — only the fail-closed COUNT is authority-aware. Caught by manually
tracing the test against the code before ever proposing to run it, not by
execution — this stream ran no test to find it.

## 3 — What was deliberately not done

- No fix or behavior change to `master`/`sparring`/`stream`'s existing
  reconcile/exclusivity logic — every defect and every fix in this rev is
  scoped to `"principal"` only, per the explicit allocation.
- No test executed on this host — `py_compile` (syntax only) is the only
  check this stream ran; `pytest`/`make verify` are Principal's isolated-
  worker act, and the concurrency test's actual pass/fail is unknown to this
  stream by design, not by oversight.
- No push of the work repo (RULING-437 stands).

## 4 — Done_when / restaufwand

`restaufwand: 1` — Principal's isolated-worker gate against
`zero-employee@e30d4a5`, including the 38-test suite and specifically the
concurrent-promoters race, is the one thing this stream cannot do itself and
has not claimed to have done. `done_when` for this rev: all five named
defects have a traced fix and a regression test, the self-found `resolve()`
issue is fixed and named rather than silently folded in, and this SOW is
committed and pushed by explicit pathspec (`sow_repo` filing unaffected by
the `work_repo` push halt) — all true as of this commit.
