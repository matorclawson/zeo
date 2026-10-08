---
sow: pomar
n: 16
rev: 1
created: 2026-10-05
updated: 2026-10-05
schema_rev: 17
genre: sow
project: pomar
status: HELD
lifecycle: HANDOVER
title: "Experimental development implementation submitted as source draft PR-45"
requested_by: "operator directive 2026-10-05 asking why recent implementation has no source PR"
supersedes: POMAR-SOW-15-authenticated-peer-loss-and-retained-operation-hold.md
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/agent-environment-20261004/org-pomar
work_repo: zeroemployeeorg/pomar
work_worktree: /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/agent-environment-20261004/pomar
branch: dev/agent-environment-20261004
last_host: ENG-UK-0006
last_head_sow_repo: 59d14c054e9ca4abf349b1a2ade845cded0eda22
last_head_work_repo: eab535d3341d380caa7d3467389d351a3394ad95
issue_first: true
execution_model: OPERATOR
standdown_cause: GATE-CLOSED
standdown_ground: "Source draft PR-45 is open for substantive review; no merge or service clearance is inferred. The original guest operation remains unresolved as recorded in SOW-15; this publication turn started no coding guest or inference task."
next_three_acts:
  - "Read substantive source PR-45 feedback and current council/RT disposition of original intent before changing the held guest recovery boundary"
  - "Apply bounded review corrections in this owned source checkout and run required checks; preserve original unknown operation and filesystem evidence"
  - "Complete the actual guest edit/test and recovery demonstration through an explicit resolved continuation boundary before claiming milestone acceptance"
abweichung: DISCOVERED-WORK
restaufwand: 4
ledger:
  - claim: "Experimental development environment implementation available for source review"
    state: PASSED
    commit: eab535d3341d380caa7d3467389d351a3394ad95
    check: "GitHub draft PR-45 readback verifies exact source head, base main at 34da88de2068de9f8178df78617fa1c94f0487b7, six DCO commits and 22 changed files; every native published Git commit/tree matches local source"
  - claim: "Required full source publication gate at exact reviewed head"
    state: PASSED
    commit: eab535d3341d380caa7d3467389d351a3394ad95
    check: "make verify GREEN with required private hygiene, gofmt, vet, all Go tests, clean resolved Swift build, 28 Swift tests, static Linux ARM64 shim and Virtualization signing at exact eab535d head"
  - claim: "Real guest edit/test and retained-turn recovery acceptance"
    state: BLOCKED
    commit: none
    check: "No new execution was attempted. SOW-15's retained unknown original completion, RPC -32600 and missing rollout history remain unresolved; publication is not acceptance."
---

**Created:** 2026-10-05 · **Last-updated:** 2026-10-05 · **Status:** HELD · **Lifecycle:** HANDOVER

# POMAR-SOW-16: source draft review publication

The operator asked why the recent implementation had no source PR. Records
PR-773 was already merged at 2026-10-04T15:25:04Z, but the development code was
still local. I had treated pending substantive council review as a reason to
withhold a draft source PR. That was too restrictive: a draft makes the code
reviewable and does not claim permission to merge, deploy or admit an actor.
The operator's existing PR instruction and correction govern this publication.

[Source draft PR-45](https://github.com/zeroemployeeorg/pomar/pull/45) now submits
the persistent Codex development environment, owner-only controller API,
execution fencing/reconciliation, observation fields, peer-loss fix and held
inspection recovery. It contains the six preserved DCO commits from e473757
through eab535d, based on public main 34da88de. Source parent/main was read
without fetching into original trees. Native GitHub object and branch readbacks
match the local hashes. The only new change in this turn corrects the documented
guest assignment to retain port zero for ephemeral listeners; the selected
implementation/test task itself has not been replayed or represented as done.

The full required make verify gate ran and passed at exact head eab535d before
source publication. It used the required private hygiene list, all Go checks,
a clean resolved Swift build, 28 Swift tests, static Linux ARM64 shim and
Virtualization signing. A full private source checkpoint at
reconcile-checkpoint-20261005T021715Z beneath the recovery workspace preserves
objects, refs, reflogs, index/config and committed files. Independent no-local
restore, fsck, head equality and clean status passed. Prior backups remain intact.

The draft description explicitly states that the actual guest edit/test and
controller recovery demonstration is incomplete. Historical sign-in and retained
inspection checks are evidence; missing actor history and original unknown
completion remain the SOW-15 recovery question. The experimental interface is
not qualified for production or abrupt-loss durability by this submission.
RT continues to own task-intent/seat recovery and Ledger recipient semantics.

This turn changed no daemon, account or CI activation. The only new guest job
was the established development-manager Go SOW lint, not a coding task. Existing
manager and supervisor identities were checked read-only. Permanent _pomar
manager PID 96104, original rodbot manager PID 85286 and the stopped development
environment under transient supervisor PID 41885 remain separate. No merge,
deploy, actor admission, credential inspection or RT/matormini takeover occurred.
Full source review bytes and previous recovery evidence remain in council ticket
769; a compact folded comment now links the publicly reviewable draft source PR.

Channel audit: all decisions and ruling requests this session are filed in the
SOW chain: yes. No new council reauthorization request was introduced.
