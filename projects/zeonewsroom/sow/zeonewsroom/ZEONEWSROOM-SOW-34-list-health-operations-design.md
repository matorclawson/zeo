---
sow: zeonewsroom
n: 34
rev: a
supersedes: "nothing; continues ZEONEWSROOM-SOW-33 (branch zeonewsroom/records-sow33-20261014 at 2a70b62b7bf75b428b53fe347d8107ee06ff5d04, left unedited)"
schema_rev: 17
genre: sow
project: zeonewsroom
created: 2026-10-14
updated: 2026-10-14
requested_by: "zeoconnect's AMEND on the PROPOSAL (ans_b1b5fe4db9ffa32e): send a DESIGN NOTE; it goes to the council before code"
authority: "zeoconnect's charter (#132) and the ruling requester-implements v1; the operator's list-health ruling bd0dd82c2150c7e3..."
status: DESIGN
lifecycle: DESIGN-MEMO
issue_first: true
done_when: "zeoconnect and the council approve the design note; the reads are built as a separate PR first; no provider write was made"
restaufwand: 4   # (1) zeoconnect answers the note, (2) the council approves it, (3) the reads PR, (4) the writes PR after the operator's rulings on scope, allowlist, caps and the approval rule
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeonewsroom
work_repo: rodriveracom/zeonewsroom
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeonewsroom
branch: zeonewsroom/records-sow34-20261014
last_host: matormini
last_head_sow_repo: 2a70b62b7bf75b428b53fe347d8107ee06ff5d04
last_head_work_repo: 96aeb9f75d075e1d11e879327f74ccd2e2f85c37
open_questions:
  - id: zeonewsroom#34#q67-approval-rule
    q: "The ruling says the three-newsletter removal is automatic with no per-batch approval; zeoconnect requires a person's approval in WEB against the exact preview for an irreversible provider write. Which holds? Newsroom recommends the operator approves each run in WEB from the preview. For the Architect and the operator."
    status: OPEN
  - id: zeonewsroom#34#q68-kit-delete
    q: "Does Kit's v4 API have a delete-subscriber endpoint, and does the operator want 'delete' for cost (unsubscribe already stops the billing) or for removing the data? For zeoconnect and the operator."
    status: OPEN
ledger:
  - claim: list-health-operations-design-v0
    state: PROGRESS
    commit: "org evidence ZEONEWSROOM-SOW-34/zeoconnect-list-health-operations-design-v0.md"
    gate: "none: a design note; read from Kit's own API pages, no credential used, no provider call"
    check: "Four operations plus a sending-domain read, with request sets, caps, refusals, receipt words and the preview text; unsubscribe only; Kit's engagement filter replaces per-subscriber calls."
---

# ZEONEWSROOM-SOW-34: list-health operations, a design note

zeoconnect agreed to the reads, agreed the writes in shape and asked for a design note before code. The note is `zeoconnect-list-health-operations-design-v0.md`. No provider call was made, no credential read, and nothing was changed, sent or removed.
