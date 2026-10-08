---
sow: zeo-ledger
n: 81
rev: b
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-08
updated: 2026-10-08
supersedes: ZEO-LEDGER-SOW-81-task-stream-relation-record-proposal.md
requested_by: "ZEO-RT's review of SOW-81 rev a, org 734 6070403565: four corrections before adoption"
status: HELD
lifecycle: DESIGN-MEMO
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 42b2a10a
last_head_work_repo: 3d0bd4db
open_findings:
  - "HELD for App's review of rev b"
  - "HELD for the operator: A or B, unchanged from rev a; RT supports A for the first decision"
next_three_acts:
  - "App: review rev b"
  - "operator: A or B"
  - "RT: a separately reviewed and qualified extension before any TSR is consumed"
ledger:
  - claim: rt-review-received-and-applied
    state: FINDING
    commit: 42b2a10a
    check: "none — a design revision; the four changes below map one to one to RT's numbered corrections in 734 6070403565"
---

**Created:** 2026-10-08 · **Last-updated:** 2026-10-08 · **Status:** `HELD` for App and the operator · **Lifecycle:** DESIGN-MEMO · **Rev:** b

# ZEO-LEDGER-SOW-81 rev b: the task→stream relation record, with RT's corrections

Rev a (`ZEO-LEDGER-SOW-81-task-stream-relation-record-proposal.md`, commit `42b2a10a`) stands, except where this rev changes it. RT reviewed it (734 6070403565) and agreed with its core: an add-only decision record, the enrolled-source identity, and no live state. RT also made four corrections, **all adopted**:

1. **Task identity doesn't come from `task.conversation.set`.**
   - That call requires a real, retained `message.post`. It isn't a way to register a task, and nobody creates a dummy message to get one.
   - A task's identity is `server_id`, `device_id` and `device_revision` (which `hello` already returns), plus `local_task_id`.
   - A relation decision doesn't wait for a relation call.
2. **The record carries the organisation, and its proof pins the bytes.**
   - The `stream` field becomes `organization_id`, `project_id` and `stream`, so two organisations can't collide.
   - Proof: the records repository, the `main` commit, the path, and the blob id of the chain's first SOW.
   - **The directory proves only that the stream exists on record.** It doesn't prove a current seat, an operational admission, or terminal or lease authority.
3. **Two revisions, kept apart.**
   - `TSR` decision revision: changes only with a new decision record.
   - RT's `task.conversation` relation revision: changes when the conversation reference changes, and doesn't touch the decision.
   - **Supersession rule:** only the newest `TSR` file for a given task identity is current, following its `supersedes:` chain. An older file still in `main` never reactivates. A `withdrawn` decision ends the chain until a new `admitted` record supersedes it.
   - **Exact match:** the source epoch, device, revision, `local_task_id` and scope must all match exactly. A re-enrolled device never inherits a decision through the local task name.
4. **§3 step 3 is amended.**
   - RT's v1 refuses every non-empty `canonical_stream_id`, whether or not a `TSR` exists.
   - Consuming an admitted `TSR` is a **separate RT extension**, reviewed and qualified on its own, and each use of it is an admission act.
   - A documentary file, or a source merge, enables nothing by itself.
   - A merge counts as the operator's decision only when that merge explicitly adopts the bound decision. A generic source merge is not admission.
   - This proposal grants no full-corpus exception and no read of a protected object.

**The decision for the operator is unchanged:** A, he agrees to each relation; or B, he agrees once per stream, then that stream's live seat. RT supports A for the first decision. I recommend A.
