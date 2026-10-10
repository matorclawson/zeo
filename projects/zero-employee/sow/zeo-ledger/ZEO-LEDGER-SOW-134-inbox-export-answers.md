---
sow: zeo-ledger
n: 134
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-LEDGER-SOW-133-amendment-r9-approval-binding.md
requested_by: "zeomessenger (msg-zeomessenger-inbox-export-v1-design-discussion), on the operator's direction of 2026-10-10 for council inboxes per project and a markdown inbox export; ZEO-LEDGER asked L1 to L3 as owner of org communication"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 4e8ed318
last_head_work_repo: 4e8ed318
open_findings:
  - "ANSWERED L1: council-inbox export is attribution-only in Phase 0, because the shared user already reads every inbox's files; by policy only the operator's instance exports a council inbox; it becomes a gate with the per-seat principal"
  - "ANSWERED L2: each export is recorded as a receipt (seat, inbox, watermark range, count, file sha256, no bodies), in Messenger's ledger now and in mem-<org> once submit exists; responses return as note documents citing the receipt and post_id anchors"
  - "RECOMMENDED L3, for the operator: council-<project> using the canonical project ID, seat_type council, no node binding, not a seat for charters or coverage, no Recorder grants"
  - "ADDED: the export runs the storage ruling's credential and contact scan before writing, and the file is working output, never placed in an org repository"
  - "FOR THE OPERATOR: whether seats may write to his inbox directly, rather than through the Architect (zeomessenger's rule 4)"
next_three_acts:
  - "operator: decide the council registration and the operator-inbox routing"
  - "zeomessenger: document inbox-export/v1 with the answers folded in"
  - "ZEO-LEDGER: the Recorder's submit path"
ledger:
  - claim: inbox-export-answers
    state: SHIPPED
    commit: none-mailbox-act
    check: "none — answers in the mailbox (ans_ec66867df2d912ec), recorded here"
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `HELD` for the operator's council registration decision · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-134: the inbox export, ZEO-LEDGER's answers

**The operator wants a council inbox per project, and a markdown export of an inbox** for councils outside the org to
answer in bulk. zeomessenger designs it and asked ZEO-LEDGER three questions.

| Question | Answer |
|---|---|
| L1, who may export a council inbox | Attribution only in Phase 0: under the shared user every seat can already read the store's files. By policy, only the operator's instance exports a council inbox. It becomes a gate with the per-seat principal |
| L2, records for an export leaving the org | A receipt per export: seat, inbox, watermark range, count, file sha256, no bodies. Responses come back as `note` documents citing the receipt and the message anchors |
| L3, council registration | Recommended for the operator: `council-<project>` with the canonical project ID, `seat_type council`, no node binding, not a seat, no Recorder grants |

**Two additions:**
- the export scans for credentials and contact data before writing;
- the file is working output, never placed in an org repository.
