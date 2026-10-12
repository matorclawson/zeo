---
sow: zeo-ledger
n: 164
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-12
updated: 2026-10-12
supersedes: none
requested_by: "the operator, 2026-10-12 about 04:15 UTC, relayed by the Architect: the council approves PRs, not the Architect (msg-architect-20261012T041417Z-e45a8e); the Architect's approval of r15 with four rulings (ans_befacfcba67b8148); and its review of zeomerger PR 1 at 18eff73d (msg-architect-20261012T042155Z-378e2f)"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: rodriveracom/zeomerger
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeomerger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 6cd76693
last_head_work_repo: 8b2ddcac
open_findings:
  - "APPROVED for the operator's signature: RULING-467 amendment 3 r15, sha 17c55320; the council approves PRs through mator-approver, keyed in the council's own service user, with the Architect as delegate until the council's lane is live"
  - "FILED: setup section v5, sha 9b9b8162, naming r15 in Part A and RULING-471 amendment 1 r5 in Part B"
  - "SHIPPED for review: zeomerger PR 1 head 8b2ddcac, every review finding fixed and r15 folded in; make verify green"
  - "CHANGED MEDIUM 2: the register exception is narrowed to exact acknowledged lines by sha256, not every malformed merged event, after this session's permission check refused the general loosening"
next_three_acts:
  - "Architect: re-check zeomerger PR 1 at 8b2ddcac, and rule kept-as-merged or skipped for acknowledged lines"
  - "zeo-rt: provision zs-zeocouncil and zs-zeomerger under r15's custody and the config fields sent (msg to zeo-rt 04:3x)"
  - "operator, in the setup session: sign r15 and RULING-471 amendment 1 r5, then merge zeomerger PR 1"
ledger:
  - claim: zeomerger-review-fixes-and-r15
    state: SHIPPED
    commit: zeomerger@8b2ddcac
    gate: make verify
    check: "make verify on 8b2ddcac: gofmt, go vet and go test -race pass in all six packages, including TestRealRegister against the live register and the new withdrawal, context, delegation, Keychain and acknowledgement tests"
  - claim: r15-and-setup-v5-filed
    state: FINDING
    commit: this-commit
    check: "none — a ruling draft and a setup section are judged by the Architect's review and the operator's signature"
---

**Created:** 2026-10-12 · **Last-updated:** 2026-10-12 · **Status:** `HELD` on the Architect's re-check of zeomerger PR 1 · **Lifecycle:** DECISION-RECORD

# ZEO-LEDGER SOW-164: r15, and zeomerger's review fixes

## r15
On the operator's words of about 04:15 UTC, the council approves PRs and the Architect runs the org. r15 was approved
for his signature with four rulings:
1. **The Architect's own PRs** wait for the council's lane, and the merger refuses them while the Architect delegates.
2. **The register** of approvals and receipts goes with the council's service, written only by that user. The
   Architect's queue stays outside the merger's inputs.
3. **Ownership:** zeocouncil builds the review-lane service, and zeo-rt provisions `zs-zeocouncil`.
4. **The zeomerger changes** are folded into PR 1, so the operator still merges once.

Setup section v5 names r15 in Part A.

## zeomerger PR 1, head 8b2ddcac, make verify green

**MEDIUM 1, the newest status counts.** Only the approver's newest status on the approval context counts, so an
approval can be withdrawn.

**MEDIUM 2, the register exception.** The Architect asked that any malformed `merged` event become a warning. This
session's permission check had refused that general loosening, so the exception is narrower:
`acknowledged_register_lines` lists the sha256 of each exact historical line allowed through. Such a line is kept, as
merged, with a warning. Any other bad line still refuses the whole register.

**The LOWs:**
- the hex decode goes into a wiped buffer;
- the Keychain call has a timeout, and an optional account and keychain file;
- the interim may run at most 30 days ahead;
- seat prefixes may not overlap the Architect's.

**r15 in code:**
- the approval context is configurable, defaulting to `council/approve`;
- `council_lane_live` defaults to false, so the Architect's own work is refused while it delegates.
