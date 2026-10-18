---
sow: zeo-ledger
n: 133
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-LEDGER-SOW-132-amendment-r8-and-design-19.md
requested_by: "ZEO-RT's status-binding point relayed by the Architect (msg-architect-r8-status-binding-from-rt); ZEO-RT's answer on zeoapp's preparation blocker (ans_13587b2766cc1a64)"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 4519ff2c
last_head_work_repo: 4519ff2c
open_findings:
  - "DRAFTED: amendment 3 r9: the Architect's approval is an immutable receipt naming repository id, PR number, head and base, carried by the architect/approve status; the merger checks all four, holds no Statuses write, and the approving issuer must be unreachable from seats and the merger; r8 superseded"
  - "RELAYED to zeoapp: ZEO-RT's ask for its patch, manifest and nine-OID quarantine manifest; ZEO-RT assesses a scoped preparation extension, with no waiver or other transport meanwhile"
next_three_acts:
  - "Architect: put r9 to the operator"
  - "ZEO-LEDGER: the Recorder's submit path"
  - "operator: the merger decision and the pending merges"
ledger:
  - claim: amendment-r9-drafted
    state: SHIPPED
    commit: this-commit
    check: "none — a ruling draft; its section 5 qualification adds the cross-PR and other-base refusals"
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `HELD` for the operator's merger decision · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-133: amendment 3 r9, the approval bound to one PR

**ZEO-RT's point, relayed by the Architect:** a status binds to a commit, and one commit can head two PRs, so one
approval could merge both. A status context is also settable by any writer.

**r9:**
- **The approval is an immutable receipt** naming the repository id, the PR number, the exact head and the base. The
  status carries the receipt's id, and the merger checks all four.
- **The merger holds no Statuses write,** so it cannot mint its own approval.
- **The approving issuer must be unreachable from every seat and from the merger.** That is the reason go-live waits
  for custody.
- **Qualification adds two refusals:** a valid receipt for another PR sharing the commit, and a receipt for another base.

**Relayed to zeoapp:** ZEO-RT asks for its patch, manifest and nine-OID quarantine manifest. It will assess a scoped
preparation extension, with no waiver meanwhile.
