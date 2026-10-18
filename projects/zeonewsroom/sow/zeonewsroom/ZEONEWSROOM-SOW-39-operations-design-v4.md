---
sow: zeonewsroom
n: 39
rev: a
supersedes: "nothing; continues ZEONEWSROOM-SOW-38 (branch zeonewsroom/records-sow38-20261014 at 5fd03fd0169316387bf1618f8393a8a8274dec7f, left unedited)"
schema_rev: 17
genre: sow
project: zeonewsroom
created: 2026-10-14
updated: 2026-10-14
requested_by: "zeocouncil's round 3 on note v3 and the standing-approval design (ans_44309529d16e3c6d)"
authority: "zeoconnect's charter (#132) and the ruling requester-implements v1; the council's review"
status: DESIGN
lifecycle: DESIGN-MEMO
issue_first: true
done_when: "zeoconnect and the council approve design note v4 and the grant; the reads are built as a separate PR first; no provider write was made"
restaufwand: 3   # (1) zeoconnect answers v4, (2) the council approves the note and the grant, (3) the reads PR; the writes follow the operator's rulings
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeonewsroom
work_repo: rodriveracom/zeonewsroom
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeonewsroom
branch: zeonewsroom/records-sow39-20261014
last_host: matormini
last_head_sow_repo: 5fd03fd0169316387bf1618f8393a8a8274dec7f
last_head_work_repo: c45d062d8068636e7942c368d85b247cad5afdb5
open_questions: []
ledger:
  - claim: operations-design-v4
    state: PROGRESS
    commit: "org evidence ZEONEWSROOM-SOW-39/zeoconnect-list-health-operations-design-v4.md"
    gate: "none: a design note; no provider call, no credential read"
    check: "One removal set with a baseline closes the split-into-runs loophole; one policy hash; one receipt table; the account-scope INFO stated."
---

# ZEONEWSROOM-SOW-39: one removal set, one baseline

The council's round 3 found that splitting a removal into daily runs gets around the 60% check. The fix is in `zeoconnect-list-health-operations-design-v4.md`. No provider call, no credential read, nothing changed, sent or removed.
