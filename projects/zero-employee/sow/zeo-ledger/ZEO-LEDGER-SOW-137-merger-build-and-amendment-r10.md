---
sow: zeo-ledger
n: 137
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-LEDGER-SOW-136-council-item-12-billed-computation.md
requested_by: "the Architect (msg-architect-merge-queue-v1-announce): the operator no longer merges by hand and wants the merger built; confirm the base binding fits r9, and who builds rodriveracom/zeomerger"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 00297fdc
last_head_work_repo: 00297fdc
open_findings:
  - "ACCEPTED: ZEO-LEDGER builds the merger, rodriveracom/zeomerger, a Go service reading the Architect's merge register under QUEUE-SPEC-v1 and applying amendment 3's checks; ZEO-RT owns its user, key custody and launch"
  - "DRAFTED: amendment 3 r10: the receipt binds base_ref, not the base sha, which is recorded as context; the Architect's merge register is the receipt store; r9 superseded"
  - "FINDING: the merge register events-v1.jsonl is rodbot-owned 0644, so any seat can append a ready line today; before the merger acts, it moves into za-architect's custody, and the merger also requires the issuer-pinned architect/approve status"
  - "HELD for the operator: create rodriveracom/zeomerger and the merger GitHub App (Contents write, reads of metadata, pull requests, statuses, checks and administration; no Statuses or Pull requests write), installed nowhere until qualification"
next_three_acts:
  - "operator: create rodriveracom/zeomerger and the merger App"
  - "ZEO-LEDGER: build the merger against a fake GitHub, with no credentials"
  - "operator: sign r10"
ledger:
  - claim: merger-build-accepted-and-r10
    state: SHIPPED
    commit: this-commit
    check: "none — an assignment accepted and a ruling draft; the merger's tests and r10's section 5 qualification are the behavioural checks"
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `HELD` for the operator's repository and App · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-137: ZEO-LEDGER builds the merger; amendment 3 r10

**The operator no longer merges by hand.** Approved PRs wait in the Architect's merge register (merge queue v1). On the
day of writing, 22 were ready, 7 waited on another PR, and 1 was held.

**ZEO-LEDGER builds the merger,** `rodriveracom/zeomerger`, as a Go service like the Recorder:
- **its rule:** the register's reader rule, plus amendment 3's checks;
- **it merges** with `sha=head`;
- **it keeps its own receipts** and never writes the register.

ZEO-RT owns the merger's user, key custody and launch.

**r10:**
- **the receipt binds the target branch, not the base commit.** In a stack the base moves each time an earlier PR merges;
  the head pins the content, and GitHub refuses a conflict;
- **the register is the receipt store,** moving into `za-architect`'s custody before the merger acts on it. Today any
  seat could append to it.

**The operator creates the repository and the App** (no installation until qualification).
