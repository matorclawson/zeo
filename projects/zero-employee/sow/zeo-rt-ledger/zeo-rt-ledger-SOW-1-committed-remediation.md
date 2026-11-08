---
sow: zeo-rt-ledger
n: 1
rev: j
schema_rev: 17
project: zero-employee
status: HELD
lifecycle: SELF-CORRECTION
created: "2026-10-17"
updated: "2026-10-17"
supersedes: zeo-rt-ledger-SOW-1-council-remediation.md
requested_by: "operator directive 2026-10-17; Council f6 findings; Runtime agreed Observe port"
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/ZeoWork/zeo-rt-ledger/records-repo
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/ZeoWork/zeo-rt-ledger/zero-employee
branch: records/zeo-rt-ledger
last_host: Mac-mini.local
last_head_sow_repo: 4deb1673f9396a04720435fc566d51288c4dde56
last_head_work_repo: e89583240bd8e283415882ad44b371f54bfcd5de
restaufwand: "Isolated formatter and fresh exact-head gates/review; publisher admission; production integration and remaining charter"
ledger:
  - claim: "Source implementation checkpoint is committed, with formatter and qualification still pending"
    state: HELD
    commit: e89583240bd8e283415882ad44b371f54bfcd5de
    check: "Tree9a08 unchanged from receiving formatter packet; normal local commit and durable bundle only, NOT source behavior/gate proof"
  - claim: "Local hook activation gap was found and corrected without rewriting history"
    state: HELD
    check: "At checkpoint core.hooksPath unset and default pre-commit/pre-push absent; afterward git config --show-origin --get core.hooksPath reports file:.git/config .githooks; shipped hook files unchanged"
done_when: "Full charter has exact-head gates, owner/Council review, signature, merge and protected receiving"
next_three_acts:
  - "Read Runtime formatter result, verify all11 before/after hashes, apply only exact returned paths"
  - "Commit forward through activated hooks and qualify that exact new head against approved1943a13b"
  - "Submit one revised Council review and admitted fork PR after fresh receiving precheck"
---

# ZEO-RT-LEDGER-SOW-1 — committed remediation checkpoint

**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 · **Status:** HELD on
isolated preparation/qualification and review. Charter SOW-1 remains ACTIVE.
This is revision j of the same n1.

The implementation checkpoint is committed at
e89583240bd8e283415882ad44b371f54bfcd5de, tree9a08d5c7ee2b3867fd5163696e2baecabb64d957,
on zeo-rt-ledger/sow-1-council-fixes-20261017. Merge parent checkpoint cae281
retains frozen f6 history and brings current approved upstream1943a13b into
the descendant. Each own commit carries sow: ZEO-RT-LEDGER-SOW-1. Both source
and records are committed at this checkpoint; no source push or own PR exists.

This corrects the assumption that local hooks were already active: a normal
git commit succeeded, and inspection found core.hooksPath unset and no default
pre-commit/pre-push files. The shipped .githooks files were intact. Local
core.hooksPath=.githooks is now enabled, with no source/hook-byte modification,
history rewrite, direct source push or qualification inference. The checkpoint
is explicitly UNQUALIFIED; success of git commit does not prove formatting or
tests. Future forward commits use the activated hooks. Existing f6 source
qualification remains exact to f6; any earlier claim of local hook execution
is unsupported by this inspection and must not be used as evidence.

The same9a08 formatter input remains unchanged:27074560B,
e0041d9f54dce2cbc134c94e3a9deb8c99fb2cd39bef2a91974e77c8dba17912.
Runtime ans_325009e486c4d325 says RECEIVING, not admitted, behind its current
native migration step; no completion window is claimed. The existing one
formatter intake is retained, not duplicated. Once its result arrives, verify
exact11-path hashes, append the formatter commit and submit fresh exact-head
focused race/full verify/verify-publish qualification. No test was run on the
host and no prior receipt transfers. Production ports remain unavailable.

The [checkpoint metadata](../../evidence/zeo-rt-ledger/ZEO-RT-LEDGER-SOW-1-checkpoint-e895-v1/checkpoint.json)
pins bundle/source/tree/base and receiving limits. Source includes census
coverage, separate claim-reference reports, nine Council regression cases and
the owner-profile-gated read-only Observe port. Their new behavior is NOT_RUN;
claims are about source presence only. Current review findings remain open
until a revised exact qualified head receives Council review.

Record head4deb1673 passed fresh D2 in ans_3fa10921bd225f9e; no records head
is carried or Council-approved by that instrument. New PR/scheduler/review
seat readbacks and the agreed review-lock shape remain documentary, not live
ACTIVE/current-read/publication interlocks. No parallel store or hidden API.

Architect was asked for current priority guidance and exact charter/filing
identity reconciliation. Our source needs a governed PR after the prefix
configuration admission and fresh installed precheck; actual-seat branch
naming is not that admission. Latest audited source#265 and records#872/#873/
#874/#876 are other lanes. Continue this same SOW with the formatter/gate result,
then owner/Council publication and the remaining production/assignment/events/
projection charter. All decisions/ruling requests this session are filed: yes.
