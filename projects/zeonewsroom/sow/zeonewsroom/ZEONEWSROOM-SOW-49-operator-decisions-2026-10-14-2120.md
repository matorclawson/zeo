---
sow: zeonewsroom
n: 49
rev: a
supersedes: "nothing; records decisions that touch ZEONEWSROOM-SOW-42 (policy v4.3) and ZEONEWSROOM-SOW-48"
schema_rev: 17
genre: sow
project: zeonewsroom
created: 2026-10-14
updated: 2026-10-14
requested_by: "the operator, 2026-10-14 about 21:20 UTC, through the Architect: DECISIONS-operator-2026-10-14-2120 (sha prefix edea55f2)"
authority: "the operator approved policy v4.3 (3ccb818b), the cap of 200 as pruning send lists only, the tier, and dropped the Rasa sending-domain check"
status: DESIGN
lifecycle: DESIGN-MEMO
issue_first: true
done_when: "The operator answers the Prof Rod send-day choice and the Architect answers the cap question; the record is filed"
restaufwand: 2   # (1) the operator chooses the Prof Rod send day, (2) the Architect answers the cap-per-run question
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeonewsroom
work_repo: rodriveracom/zeonewsroom
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeonewsroom
branch: zeonewsroom/records-sow49-20261014
last_host: matormini
last_head_sow_repo: 3d02fba204b47270ced9cac4364c099a866863b5
last_head_work_repo: c45d062d8068636e7942c368d85b247cad5afdb5
open_questions:
  - id: zeonewsroom#49#q87-cap-per-run
    q: "Does the operator's 'cap 200' mean 200 per approved run (stricter than v4.3's 2,000 per run and per day, 200 per slice)? For the Architect and the operator."
    status: OPEN
  - id: zeonewsroom#49#q88-profrod-send-day
    q: "Prof Rod's send day: Tuesday morning in the audience's time zone, judged by clicks, with a Thursday test later (recommended)? For the operator, through the Architect."
    status: OPEN
  - id: zeonewsroom#49#q72-kit-account
    q: "Does the Kit account hold only the Prof Rod publication, so an account-wide unsubscribe is safe? For the operator."
    status: RESOLVED
    answer: "The operator, 2026-10-15 via the Architect (msg-architect-20261015T015724Z-0ebbd6): the Kit account Prof Rod (2695186) is only for Prof Rod; each property has its own account."
ledger:
  - claim: operator-decisions-2026-10-14-2120-record
    state: SHIPPED
    commit: "org evidence ZEONEWSROOM-SOW-49/operator-decisions-2026-10-14-2120-record.md"
    gate: "the v4.3 hash recomputed from the file and matched; nothing sent, called or changed"
    check: "Records the approval of policy v4.3, the cap as pruning send lists only, the tier and the closing of q61."
  - claim: handover-2026-10-15
    state: SHIPPED
    commit: "org evidence ZEONEWSROOM-SOW-49/HANDOVER-zeonewsroom-2026-10-15.md"
    gate: "written from command output (branch heads from git ls-remote and gh pr list); no credential read"
    check: "A fresh session can resume from it: active SOW, branches and heads, PR states, waiting-on, next step."
---

# ZEONEWSROOM-SOW-49: the operator's decisions of 2026-10-14 about 21:20 UTC
