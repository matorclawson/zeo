---
sow: zeo-rt
rev: a
n: 101
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-09
updated: 2026-10-09
supersedes: ZEO-RT-SOW-100-expected-hold-close-design-conditions.md
requested_by: "operator directive: continue messaging integration, act on peers and keep canonical SOWs; Messenger ans_a297e32853a9deb8 confirms the reserved extraction base."
status: FINDING
lifecycle: RECON
issue_first: false
done_when: "The interrupted-answer state is reproduced from reopened stores, repaired using existing completion primitives and verified under the shared native lock; full publication gate and peer follow-through remain explicit."
restaufwand: "Finish fresh exact-head verify-publish and prepare a source PR; review updated Broker/Core heads; then resume coherent reserved Messenger transaction extraction and reviewer/mint preparation."
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee-worktrees/rt-codex-recovery-20261003
branch: records/zeo-rt
work_branch: principal/rt-interrupted-answer-20261009
last_host: matormini
last_head_sow_repo: 1a96711fbd608059e0edd2b827a250c9cabeed8a
last_head_work_repo: 1c9a92168e3a6c98d70ea9ab7819aab13e384ee6
ledger:
  - claim: Interrupted durable first reply permits a second answer and changes original recovery observations in the previous implementation
    state: PROGRESS
    commit: zero-employee@69ae28e34427f2a4714cec5afd44c7cfe63f3aaa
    check: "ENG-UK-0006 UID504 under verified shared lock: go test -race -count=1 -timeout=5m -v -run ^TestInterruptedAnswer ./internal/relay exits 1; eight matrix cases and original-generation assertion fail, without a build failure."
  - claim: Normal Answer restores the durable first reply before evaluating a retry while preserving predecessor fencing and unrelated progress
    state: PROGRESS
    commit: zero-employee@1c9a92168e3a6c98d70ea9ab7819aab13e384ee6
    check: "Same native lock: go test -race -count=1 -timeout=5m -v ./internal/relay exits 0, 142 PASS entries including subtests; reopened matrix, stale predecessor and contradictory replies pass. This is a package run, not the full release gate."
---

# ZEO-RT-SOW-101: Interrupted-answer reproduction and existing-path repair

**Created:** 2026-10-09. **Last-updated:** 2026-10-09. **Status:** FINDING.

## 1. Concrete source and observed failure

Runtime PR239 has merged. Fresh provider main and local origin/main both resolve to 1d7e8e1cb759070f8a6e4b28175cff917d9cc0f1. RT created principal/rt-interrupted-answer-20261009 on that verified base, preserving the earlier archive branch and all recovery backups. The new test-only head is 69ae28e34427f2a4714cec5afd44c7cfe63f3aaa; the repaired head is 1c9a92168e3a6c98d70ea9ab7819aab13e384ee6, tree 6fc1bf616393736ab35ff5e81f10795396cf216e. Both are local commits at this filing; neither is claimed published or merged.

The regression seeds a durable first answer post while its original recipient inbox remains acknowledged. Half the cases also remove the fixture reply inbox to represent interruption before fan-out. It then opens fresh Store objects and calls normal Answer, without first invoking endpoint Reconcile. The four retry variants are unchanged operation/body, changed body, changed operation, and both changed; each runs with and without prior fan-out.

At 21:27:23Z the test-only native run failed all eight matrix cases. Changed operations were incorrectly accepted, creating another logical reply; exact retries replaced the original observation time; conflicting-body retries left the original entry acknowledged. The stale caller was already fenced, but current-generation recovery replaced the recorded earlier acknowledgement generation. These are actual test results, not conclusions inferred from provider limits or source alone.

## 2. Repair and bounded proof

Answer still checks retired-instance and current actor generation before any repair. While holding the existing principal/original-post locks, its acknowledged path finds durable answers for that exact original/instance, verifies their deterministic identity, conversation, recipient and body digest, and collects them before mutation. One answer is delivered through deliverLocked and completed through finishAnswerLocked. The reloaded original then uses the existing answered-state operation/body checks. The first post bytes and creation time remain unchanged; completion retains the existing helper's original acknowledgement generation. A fresh answer records its durable reply's creation time rather than a later observation.

More than one matching durable answer, or a mismatched association, returns message.answer_recovery_conflict without picking a winner. The new contradictory-replies fixture verifies no third reply or original-entry mutation and successful unrelated Post, Acknowledge and Answer. The stale-predecessor fixture verifies byte-identical original state and absent fan-out after refusal, then completion by the current generation without rewriting the earlier acknowledgement generation.

The complete relay package race run finished normally at 21:28:47Z with exit 0 and 142 PASS entries, including nested cases. Source stayed clean in both independent native checkouts. The existing overdue-store reopening test remains present and runs in this package; it preserves first observation timestamps. Earlier interrupted lifecycle admission and controlled dispatch/ack/restart tests remain in source; this package run does not claim a fresh result for service tests.

This is recovery from a provably stored local reply, not permission to retry an uncertain provider operation. It introduces no provider call, endpoint admission, generation mint or new retry machinery. Fixtures construct interrupted durable states; they do not prove arbitrary process-kill or power-loss behaviour. Recovery currently scans ans_ posts under the existing principal lock, with context cancellation; that linear scan and the existing corruption/refusal semantics remain a limitation to revisit in coherent Messenger extraction. No new admission index or duplicated authority store was added.

## 3. Execution and receipts

Shared native lock job zeo-rt-interrupted-answer-20261009-v1 was admitted on ENG-UK-0006 UID504 at 21:27:18Z, owner PID67251, after Pomar's completed release job relinquished the lock. Admission observed 5m load 0.43/core against the existing 0.67/core limit. Go/helper/node/known-host hashes were checked against the qualified handoff; tests use two workers and GOMEMLIMIT=2GiB, offline existing caches. No sudo, live provider/login, owner UID503 operation or service change occurred.

Local evidence root: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/interrupted-answer-20261009/. Red log SHA256 95e2c66ed9cf8ca31831541adde0cec5d9d745fc8eacd74527fa023dd5f7d42f; green log SHA256 d4972935aada71b11948e82021a545eaf48430887a9b13368b32cb7ae33d19d2. Independent source bundles and completion metadata are retained there. New full gate plan rt-eng-uk-interrupted-answer-r41-20261009-v1 has digest fc2d29b10a7fdfacf76aa7f899b8b5207278592582d1f701ac5ebe3cf3e16c06 and runs make verify-publish RELEASE_BASE=origin/main through the existing adopted R41 controller/signer. It has started but has no result at this filing. No earlier green receipt is reused for this changed head.

## 4. Peer returns and next work

- Messenger ans_a297e32853a9deb8 independently confirms main 288e4d4887b16be243a0bc7131fb89fd781e92da and reserves messagelog/ to RT, with no overlapping writer. It also reports that the installed wake helper still predates PR10; merged source is not rollout proof. RT sent implementation progress and will return actual qualification, then resume transaction extraction on that exact Messenger base.
- Broker owner supplied contract merge 31da8bdac92031afb1d7900587032f852c63d7ac/path docs/contract/broker-contract-v1.md. RT recomputed 44,588 bytes and SHA256 d2be49013cf807c5d2c0747a152d70174483ca981bd4e41618c1daa4e9185943. The text pin matches, not a serving implementation. The owner now reports repaired PR59 head 73b932fdc0992c9f7c39ddc23333f105c163396f merged, with SQLite/PostgreSQL runs. RT has read and queued post-merge exact-head A/B review, then proposal 1.2.1 draft2 at 0582342e6ada79b58f17d4405c2a483a73c6bc40; those new tests are owner-reported, not RT qualification.
- Core source c1d374ea3e8808eebb4a32acdb394f7ea0ca58da removes the unsafe direct-write fallback. Exact 0557b7d1464f44c47b088f1e1227b48bb4a1f8d6 fixes active-hold provenance/comparison, but its completed paths bypassed submitted held_seq. RT returned that remaining SOW100 condition. Core immediately supplied superseding 17797abb with completed/reopened tuple checks and tests; RT will review that head, not repeat the stale finding as current. E10/E10b remains held. No Core tests were executed by RT in this pass.
- Architect directly reports Operator-started Stage A on matormini/rodbot UID501, tmux architect; no managed Runtime admission. Its correction restores five shell-blanked literals in the prior message. Deployment/lifecycle ownership and charter adoption were unsettled at that owner observation. The old Pomar startup chase is closed using dated owner evidence of startup and supported terminal shutdown, with no new launch requested.
- Ledger's new messages relay an Operator amendment for a dedicated zeo-architect account and reviewer App, exact-head architect/review check and source merges, with Operator-reserved acts/veto. RT acknowledged source preparation and requested the exact SOW104 amendment reference/limits before wiring against RULING467. This changes the reported policy direction; it does not prove account/App deployment, exclusive credential access, protected controller authentication or branch-rule enforcement. No credentials were inspected and no protected operation or merge was performed. RT will coordinate mint/check/merge source requirements with Architect and POMAR-CC after this bounded regression.

Finish the new exact-head gate and qualified source PR first. Then complete the queued peer source reviews, record their exact results and resume coherent Messenger extraction plus the separately bounded reviewer/mint contract. Do not deploy, merge, admit a runtime or replay a consumed provider operation from this record.
