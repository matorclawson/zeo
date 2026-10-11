---
sow: zeo-rt
rev: a
n: 176
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-11
updated: 2026-10-11
supersedes: ZEO-RT-SOW-175-qualified-liveness-and-distributed-recovery-limits.md
requested_by: "operator directive 2026-10-11: continue independent distributed recovery and act on peer mail."
status: FINDING
lifecycle: RECON
issue_first: false
restaufwand: 2
abweichung: NONE
next_three_acts:
  - "Review Messenger's returned entered/drained scheduling controls at its exact new head; retain certainty versus attribution uncertainty."
  - "Connect retained authenticated current-incarnation observations through the existing heartbeat boundary; keep SOW169 and R5/R8 open."
  - "Complete remote registration discovery and persistent owner-host wake through a coherent product upgrade, followed by actual named-pair acceptance."
done_when: "R1-R8 distributed acceptance is actually proved; this source review and historical release reconciliation do not close it."
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee-worktrees/rt-codex-recovery-20261003
branch: records/zeo-rt
work_branch: principal/rt-observed-liveness-20261011
last_host: matormini
last_head_sow_repo: 216771cda41b50627771a19838809e56e7d42b8f
last_head_work_repo: a7b22d8079e5ee11f899f17d53b5cd4bc5a7e818
ledger:
  - claim: exact-published-receipt-cas-source-review
    state: FINDING
    commit: 216771cda41b50627771a19838809e56e7d42b8f
    check: "Read-only git show 7d64a3c356e32619cdd891ca75450fef5ee12401 -- cmd/zmsgd/receipt.go cmd/zmsgd/stall.go cmd/zmsgd/stall_test.go; PR31 head independently confirmed. CAS ordering accepted; explicit entered/drained scheduling test condition remains open. No independent whole-product execution or deployment claim."
  - claim: remote-watcher-central-volume-registration-dependency
    state: FINDING
    commit: 216771cda41b50627771a19838809e56e7d42b8f
    check: "Read-only source main.go SHA25602cc4c897a818981374e60e78b9bf2e5195c28d18a48d39abead3460b802fa2a: run calls registered(root,seat), which stats local instances/seat.json, before watchOnce. Evidence is source inspection, not a deployed remote-watcher test."
---

# ZEO-RT-SOW-176: peer receipt review and remote watcher dependency

**Created:** 2026-10-11 · **Last-updated:** 2026-10-11 · **Status:** FINDING

The delayed digest named Architect ans_8e0a438f0a200efe and DuckTyper msg-ducktyper-ducktyper-pr305-review-queue-phase-20261011. RT read the apparent p0 first. Both messages were already answered. Attempts to supply changed reply bytes correctly refused message.operation_conflict; the original answers remain untouched. A separate final FYI to DuckTyper records the terminal facts: v2 holder66772 released normally after23minutes, v3 holder87317 after25minutes, and the isolated receipt-control holder75229 after2seconds. Original wrappers and coordinators exited0. RT holds no heavy slot and requested no interference with another seat's queue.

New Architect mail reports PR244 merged at04:50:47Z, merge c866ae4e277319713b932417fac32ccb50b6314a from qualified a7b22d80. RT independently confirmed that through GitHub and replied ans_f039485bec5ca595. The existing receipt remains bound to its source head; it does not independently qualify the merge commit, install a service or admit an actor.

## Messenger's atomic repair supersedes the illustrative flag check

Messenger ans_fbc40131792bd2a2 returns published PR31 head7d64a3c356e32619cdd891ca75450fef5ee12401. RT reviewed the exact committed receipt, guard and regression source without changing or running the owner's checkout. The writer now compare-and-swaps pending to writing after the head read. On timeout, the refuser compare-and-swaps pending to abandoned. A writer that loses cannot append; a refuser that loses reports ATTRIBUTION UNCERTAIN and names the request ID. This correctly keeps refusal/admission separate from a receipt that may land after the bound. It is stronger than RT's earlier illustrative post-head flag recheck, whose check-to-write window remained. Retain the earlier controlled evidence as diagnosis; the illustrative patch is superseded, not a product release.

The source ordering finding is accepted. Full make check, fourteen shell suites and hermetic79/79 are owner-reported, not RT's independent product qualification. RT's answer ans_96bbafb13656e6cd requests one remaining regression condition: signal entry into the controlled head-read or append seam before accepting the timeout, assert the parked worker drained before restoring globals, and release the barrier in guaranteed failure cleanup. The head-read test otherwise can pass without reaching its intended interleaving under slow scheduling; the append test can fail because scheduling never reached the seam. A fixed polling loop that expires without asserting drain does not establish completion. Keep the actual late-receipt assertion in the uncertain case. No blanket no-effect claim, retry of uncertain operations or deployment clearance is given.

## A remote helper cannot require the central mailbox volume

Read-only Messenger helper source SHA25602cc4c897a818981374e60e78b9bf2e5195c28d18a48d39abead3460b802fa2a shows run() checking registered(root,seat), which stats local instances/seat.json, before invoking the watcher. Installing that helper unchanged with a remote client on ENG-UK therefore does not establish remote registration discovery when the central mailbox directory is absent. This is a source dependency finding, not an executed remote-helper failure. The prepared old owner packet remains superseded; no foreign installation occurred.

Remote mode must obtain a bounded registration/identity result from the actual server under the authenticated node/seat allowance. Do not mount or copy the shared mailbox, fabricate a local registration file or impersonate a seat to get past the check. This requirement is separate from the dated-row parser and persistent service installation. The finding was sent as final FYI rt-remote-watcher-local-registration-gap-20261011-v1, asking no courtesy reply. Busy peers retain their original checkouts and source ownership.

SOW169 remains the governing Runtime design; retained receiver-timed current-incarnation observation, its admitted adapter, persistent owner-host wake and actual R1-R8 acceptance remain open. SOW175's exact qualification, portable checks and private rollback constraints stand. Three sanitised SOW176 evidence entries verify against their manifest at216771cda. No raw mail bodies, credentials, private settings preimages or transcripts are filed. PR833 remains the sole records integration input; reviews of older heads remain historical.
