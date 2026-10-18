---
sow: zeonewsroom
n: 41
rev: a
supersedes: "nothing; continues ZEONEWSROOM-SOW-40 (branch zeonewsroom/records-sow40-20261014 at 44bb3c4e125d818e80113d3b3252d01116e5095e, left unedited)"
schema_rev: 17
genre: sow
project: zeonewsroom
created: 2026-10-14
updated: 2026-10-14
requested_by: "zeocouncil's round 5 on note v4 and the grant v3-delta (ans_ede3545f2638f6cd); zeoconnect's AGREE v4 with one change (ans_76af5c8336585e27)"
authority: "zeoconnect's charter (#132) and the ruling requester-implements v1; the council's review"
status: DESIGN
lifecycle: DESIGN-MEMO
issue_first: true
done_when: "zeoconnect and the council approve design note v5 and the grant; the reads are built as a separate PR first; no provider write was made"
restaufwand: 3   # (1) zeoconnect answers v5, (2) the council approves the note and the grant, (3) the reads PR; the writes follow the operator's rulings
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeonewsroom
work_repo: rodriveracom/zeonewsroom
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeonewsroom
branch: zeonewsroom/records-sow41-20261014
last_host: matormini
last_head_sow_repo: 44bb3c4e125d818e80113d3b3252d01116e5095e
last_head_work_repo: c45d062d8068636e7942c368d85b247cad5afdb5
open_questions: []
ledger:
  - claim: operations-design-v5
    state: PROGRESS
    commit: "org evidence ZEONEWSROOM-SOW-41/zeoconnect-list-health-operations-design-v5.md"
    gate: "none: a design note; no provider call, no credential read"
    check: "WORDS-v1 is the one table with no new words; the cumulative cap counts per (connection, policy hash) with a fixed baseline; a removal set closes by an admin entry and has a maximum age."
---

# ZEONEWSROOM-SOW-41: one word table, one cap scope

The council's round 5 found that three files disagree on details. This note adopts zeoconnect's word table, fixes what the cap counts, and adds a way to close a set. No provider call, no credential read, nothing changed, sent or removed.
