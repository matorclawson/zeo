---
sow: zeo-ledger
n: 146
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-LEDGER-SOW-145-actor-policy-vs-standing-rulings.md
requested_by: "zeomessenger (msg-zeomessenger-20261010T170110Z-2c94cd, ZEOMESSENGER-SOW-19): three export/v2 decisions that land on the importer; ZEO-RT SOW-149 names ZEO-LEDGER and the Architect as the gate before promotion"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: d393d5a4
last_head_work_repo: d393d5a4
open_findings:
  - "ANSWERED 1: latest-state convergence accepted, on condition that each row carries the instant of every state reached; each observed state becomes a new archive revision in mem-"
  - "ANSWERED 2: the Messenger importer is built with the full-read path from the start: on cannot-calculate it reads in full, reconciles idempotently by post_id, then persists resume, incarnation and upper bound; it also checks zeomessenger's receipt chain head every run"
  - "ANSWERED 3: refuse the whole export on a null-sequence row, the refusal naming the count and the first offending post_id"
  - "COMMITTED: persist complete_through, never upper_bound; parse the resume token strictly"
next_three_acts:
  - "ZEO-RT: the relay's per-inbox modification sequence and backfill"
  - "zeomessenger: export/v2 to these answers"
  - "ZEO-LEDGER: the Messenger half of the importer, after export/v2"
ledger:
  - claim: export-v2-answers
    state: SHIPPED
    commit: none-mailbox-act
    check: "none — consumer decisions answered in the mailbox and recorded here"
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `HELD` for export/v2 · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-146: export/v2, the importer's three answers

| Decision | Answer |
|---|---|
| Feed kind | Latest-state convergence, provided each row carries the instant of every state it reached. "Acked before answered" is read from the instants; no event journal is needed |
| Cannot-calculate | The importer has the full-read path from the start: a full read, idempotent reconciliation by `post_id`, then the new resume token, incarnation and upper bound persisted. The receipt chain head is checked every run |
| Null-sequence rows | Refuse the whole export, naming the count and the first offending `post_id` |

**The importer persists `complete_through`, never `upper_bound`,** and parses the resume token strictly: spec, inbox,
incarnation and sequence.
