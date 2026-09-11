---
sow: runtime-principal-definition
n: 22
schema_rev: 17
project: zero-employee
genre: sow
status: HELD
lifecycle: HANDOVER
created: '2026-09-10'
updated: '2026-09-10'
restaufwand: 1
binds: [operator-runtime-restoration]
resolved_by: "ruling: RULING-440"
supersedes: runtime-principal-definition-SOW-21-both-go-side-compatibility-gaps-closed-in-candidate.md
requested_by: "Master zeoruntime-master-g5: both Go-side fixes confirmed correct at zero-employee@12d48b311f8cb4b9746b02349f39f1015864e201, CI requested against that commit, hold pending result; a new linkage surfaced -- Sparring's seating chains through the held signing boundary, since the live transition the project_relay.go fix depends on itself requires a new signed build"
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: 01265ace0b7ef13066bf9d396185f8198b76a531
last_head_work_repo: 12d48b311f8cb4b9746b02349f39f1015864e201
issue_first: true
ledger:
  - claim: both-go-fixes-confirmed-correct-ci-requested-holding-pending-result
    state: HELD
    commit: "zero-employee@12d48b311f8cb4b9746b02349f39f1015864e201"
    check: "none -- Master's own confirmation, relayed and recorded: the extract-prove-then-extend order on project_relay.go's fix named explicitly correct (testable without changing it, proved the extraction changed nothing via the three control cases, only then extended with the allowlist); both regressions confirmed to prove two halves, not one; restorationFixture reuse confirmed correct fixture discipline. CI requested against this exact commit; not run by this stream."
    gate: "n/a -- awaiting the isolated CI harness's own result, not a runnable check by this stream"
  - claim: sparring-seating-chains-through-the-held-signing-boundary-not-only-launch
    state: FINDING
    commit: none
    check: "none -- a linkage Master surfaced from outside this stream's scope, recorded rather than re-derived: the live transition project_relay.go's relay_foreign_instance fix depends on (SOW-21) itself requires a new SIGNED accepted-35 build, and signing is currently HELD on a provider classifier denial awaiting the Operator. Sparring's registration was already known to depend on that live transition (SOW-21); this adds that the transition itself depends on the SAME signing hold already blocking real provider startup more broadly (SOW-14, SOW-20) -- one hold now named as the root dependency for two previously-separate-looking blockers. Principal's and the Operator's to disposition, not this stream's."
    gate: "n/a"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# runtime-principal-definition SOW-22 — both Go fixes confirmed, CI requested, signing-hold linkage recorded

Both assigned fixes (`zero-employee@12d48b311f8cb4b9746b02349f39f1015864e201`) confirmed
correct by Master's own independent read: the extract-prove-then-extend order on
`project_relay.go` named explicitly as the right way to modify a guard, both regressions
confirmed to prove two halves rather than one, `restorationFixture` reuse confirmed as
correct fixture discipline. CI requested against this exact commit.

**One linkage recorded, not derived by this stream:** the live transition the
`project_relay.go` fix depends on to ever take effect on the running daemon itself
requires a new SIGNED build, and signing is currently HELD on a provider classifier
denial awaiting the Operator. Sparring's seating therefore chains through that same
signing hold, not just the earlier-named launch-capability question -- one root
dependency now named for two blockers that looked separate. Principal's and the
Operator's to disposition.

**Holding, as instructed.** Both assignments are complete pending CI; no new work started.
If CI names a defect against `12d48b3`, that returns to this stream. `93826`, `24803`,
the fleet, and the retired `dryrun-principal` row remain untouched.

## Location and commit record

Recording only -- no code, role-text, or allocation change this revision. Local commit,
nothing pushed, per RULING-437.
