---
sow: runtime-ownership-release
rev: j
n: 10
schema_rev: 17
project: zero-employee
genre: sow
seat: AGENT
incarnation: 902037eb
resume_cost: 0
created: '2026-09-11'
updated: '2026-09-11'
supersedes: i
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
issue_first: true
requested_by: "Master ZEO Runtime 2026-09-11 ruling on q14: route one non-root run at acd0a4b, do not accept on compile evidence, because accepting presence in place of behaviour is the defect this correlation is about; Master is requesting the run and nothing further is assigned to this seat"
binds: []
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: a9d4b641
last_head_work_repo: acd0a4b5aecd4bb7187beb2ba9faf96c01be71f0
open_questions:
  - id: q14-ci59-pin-predates-this-stream-final-commit
    status: RESOLVED
    text: "RULED by Master 2026-09-11 and recorded here as the receipt, because SOW-09 left this as an open choice between accepting on compile evidence and routing a run, and that sentence is now stale: a successor reading rev i alone would think the decision was still open. It is not. Master ruled ROUTE ONE NON-ROOT RUN AT acd0a4b and explicitly refused the compile-evidence option, on the grounds that accepting presence in place of behaviour is the defect this whole correlation exists to repair and is not worth committing on the last item. Master is requesting the run; this seat does not run it and claims nothing about its outcome. The nineteen lines under test assert that legitimate inputs are still ACCEPTED, so a red there is a real finding rather than a nuisance: it would mean validateOwnershipKey rejects rasa/outreach, the key the meetings API actually passes, which would break every meeting-released packet."
  - id: q4-occupancy-has-no-transition-mechanism
    status: OPEN
    text: "With its owner, untouched by this stream throughout."
  - id: q6-cutover-receipt-booleans-are-literals-consumed-as-evidence
    status: OPEN
    text: "With its contract owner, untouched."
next_three_acts:
  - "the requested non-root run at acd0a4b returns a verdict, which its requester reads"
  - "q4 and q6 proceed with their owners"
  - "this stream is complete and holds; no further act is planned by this seat"
ledger:
  - claim: q14-ruling-received-and-the-stale-option-corrected
    state: SHIPPED
    commit: a9d4b641
    gate: "chain-currency: a ruling is acknowledged by citation in the next rev, and a superseded option is corrected forward rather than left to mislead"
    check: "grep -n 'Master.s options are to accept' projects/zero-employee/sow/runtime-ownership-release/runtime-ownership-release-SOW-09-negative-only-tests-get-positive-controls.md -> the stale sentence is still present in rev i and is NOT edited, per append-don't-revert; this rev is where a reader learns it was superseded, and rev i's q14 is marked RESOLVED here."
  - claim: positive-controls-still-unverified-at-their-own-pin
    state: PROGRESS
    commit: zero-employee@acd0a4b5aecd4bb7187beb2ba9faf96c01be71f0
    gate: "one non-root go test ./internal/organization/ ./cmd/zeo/ at acd0a4b -- REQUESTED by Master, not yet returned, and explicitly NOT discharged by CI-59 whose pin is d2f871d"
    check: "cd /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2 && git log -1 --format=%H -- internal/organization/ownership_test.go -> acd0a4b5aecd4bb7187beb2ba9faf96c01be71f0, which is NOT d2f871d50ce4197ace0674b1170534f4a5b83c47. Compilation evidence only stands here: build and vet RC=0, gofmt silent. Nothing is claimed about behaviour at this pin."
---

# Receipt: q14 ruled, run requested, and the stale option corrected forward.

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** `CLOSEOUT`

This rev exists for one reason. **SOW-09 left q14 as an open choice — accept on compile evidence, or
route a run — and Master has ruled it.** A successor reading rev i alone would believe the decision
was still open and might take the cheaper branch. Per append-don't-revert, rev i is not edited; this
is where a reader learns the option was superseded.

**The ruling: route one non-root run at `acd0a4b`. The compile-evidence option is refused**, on the
grounds that accepting presence in place of behaviour is the defect this correlation exists to
repair, and it is not worth committing on the last item. Master is requesting the run. This seat does
not run it and claims nothing about its outcome.

## Why a red there would be worth having

Recorded so whoever reads the result does not treat a failure as a nuisance at the end of a long
chain. The nineteen lines assert that **legitimate inputs are still accepted**. A red means
`validateOwnershipKey` rejects `rasa/outreach` — the key the meetings API actually passes — and that
would break every meeting-released packet in the product. **A red is the test doing its job on the
exact class of defect nothing else in the suite defended against.**

## The one thing worth carrying beyond this stream

Master named the four-round blind spot plainly: the true-valid-baseline rule was being applied where
it had been paid for, not where it applied. I did not see it either until I stopped asking whether my
tests passed and asked a different question:

**What would this test do against a WRONG implementation?**

That question is generative in a way "does it pass?" is not. It is what surfaced that three tests
asserting only refusals would hold on a validator that refused everything, and it is the cheapest
audit in this chain — it needs no runner, no fixture and no permission.

## Scope, unchanged

Package acceptance at CI-59's pin `d2f871d`, **not closure, not release, and not carrying the
`internal/meetings` or authorization changes that landed beside this work.** `acd0a4b` is unverified
and now has a requested gate. `q4` and `q6` with their owners. Nothing executed by this seat at any
point in this stream; no work-repo push; `origin/main` untouched at `35b7d99`.

This stream is complete and holds.
