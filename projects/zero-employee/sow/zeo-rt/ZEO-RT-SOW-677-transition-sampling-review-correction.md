---
sow: zeo-rt
project: zero-employee
n: 677
rev: 1
supersedes: 676
schema_rev: 17
created: 2026-10-16
updated: 2026-10-16
requested_by: "Council zc-ax-nqc-c86a-v1 R1; continuation of native qualification source review"
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
branch: records/zeo-rt-clean-corrected-20261012
last_host: matormini
last_head_sow_repo: b8ca362f6f2b1c76065a4d56d68a695eefd08f6c
last_head_work_repo: b8ca362f6f2b1c76065a4d56d68a695eefd08f6c
status: HELD
lifecycle: SELF-CORRECTION
done_when: "Correct the C86 assessment and obtain a non-vacuous transition-sampling successor before native qualification"
restaufwand: 2
restaufwand_unit: corrected_assigned_source_and_native_qualification
next_three_acts:
  - "Receive the new frozen rasa-bench R1 successor, preserving C86 and its pure result"
  - "Review and qualify meaningful post-request transition counters and aggregate failure with independent Council source review"
  - "Only after the source gates integrate reviewed owner ABI and remaining finite native qualification controls"
---

# Transition sampling blocker corrects the previous source assessment

Created: 2026-10-16 · Last-updated: 2026-10-16 · Status: HELD on corrected assigned source and independent native review.

sow: zeo-rt#677 continuing #676/#673. At17:10Z inbox was empty and both own
worktrees were clean at pushed b8ca362f. The historical12:50 profrod-ops final
ans_0c96f7bd03efa15a is already marked answered; it grants no new policy and
requires no duplicate courtesy reply. Continuation found the completed Council
review of the assigned native harness in the shared review directory.

Council exact zc-ax-nqc-c86a-v1, preserved byte-for-byte in this evidence,
finds c86afdff5ac9cde2606ec07a6fc0852873a4a5f1 NOT YET ACCEPTED on R1/P2.
Runtime agrees. This supersedes SOW676's statement that no blocking assigned
type/control-flow issue was found, and its corresponding peer message. Neither
old record nor old successful pure execution is rewritten. Passing supplied
tests did not prove the missing transition criterion.

Concrete failure: Live>0 counts the first live sample taken before exit was
requested, so it holds by construction. The poller waits on resume while the
main goroutine stamps ExitRequested and calls Release; only afterward is resume
closed. It is therefore paused across the release. Two subsequent same-birth
zombie samples do not establish the required post-request transition coverage.
Council's mutants removing Live>0, the initial-sample check and the transition
failure survived. Its own additional tests are attributed reviewer results,
not Runtime target-kernel evidence.

Required successor: start/resume sampling BEFORE Release; count live samples
whose At is after ExitRequested and followed by same-birth zombie, per child
and aggregated per exit shape; fail transition_not_sampled when the aggregate
is zero or below a stated minimum. Publish per-state/error and mid-transition
counts. Add a meaningful regression that fails when the post-request count or
minimum is removed. Do not count the guaranteed pre-exit handshake as transition
coverage. Keep positive poller join before Wait, leave the wait interval
unobserved, fail every prewait native error/birth change, and preserve two
ordered post-Wait absence reads. Review kinfo-birth/iteration/join guard tests
as identified by Council. C1-C8 and corrected C5 remain binding.

The requester-implements/assigned split is preserved: rasa-bench owns this
harness correction in a new isolated frozen contribution, not Runtime's ABI.
Message rt677-c86-r1-transition-source-correction requests that exact successor.
Council and Architect received the correction separately. Runtime retains native
ABI/custody/kernel settings, foreign-UID and buffer controls and target execution.
The b8ca native owner proposal inherits C86's harness, so it cannot qualify the
target either until R1 is corrected. Its native bindings/settings remain nil;
it is still gofmt-only, NOT_COMPILED/NOT_RUN. No native fixture or original
diagnostic was launched under the mistaken static assessment.

Historical results remain scoped: actual C86 CGO0 named-file suite passed in
group64486; Rasa17 was unadmitted NOT_RUN; Rasa18 browser step failed; distinct
Rasa19 returned0 with47 matching artifact hashes and declared geometry. No
native absence allowlist, visual/editorial acceptance, full website verify,
licensed training, paid episode or operational deployment follows.

DELIVERY: exact review and this source-decision correction, bound by
evidence/zeo-rt/sow677-20261016/SHA256SUMS. No current owned job/waiter or
uncommitted product code; next action depends on the assigned source successor
and separate owner ABI review. No IDLE or broadcast studio action is claimed.
