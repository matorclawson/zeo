---
sow: zeonewsroom
n: 40
rev: a
supersedes: "nothing; continues ZEONEWSROOM-SOW-39 (branch zeonewsroom/records-sow39-20261014 at ccdfec718a7a7926dd196d14ae982c7e81db2745, left unedited)"
schema_rev: 17
genre: sow
project: zeonewsroom
created: 2026-10-14
updated: 2026-10-14
requested_by: "zeocouncil's AMEND on policy v4.1 (ans_a9d3687c2553dd75): 2 MEDIUM, 3 LOW"
authority: "the operator's ruling bd0dd82c2150c7e3...; the council's review"
status: DESIGN
lifecycle: DECISION-RECORD
issue_first: true
done_when: "The council reviews v4.2, the operator approves its exact sha256 in writing, and zeoconnect binds the standing grant to that hash"
restaufwand: 3   # (1) the council reviews v4.2, (2) the operator approves its hash, (3) zeoconnect binds the grant
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeonewsroom
work_repo: rodriveracom/zeonewsroom
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeonewsroom
branch: zeonewsroom/records-sow40-20261014
last_host: matormini
last_head_sow_repo: ccdfec718a7a7926dd196d14ae982c7e81db2745
last_head_work_repo: c45d062d8068636e7942c368d85b247cad5afdb5
open_questions:
  - id: zeonewsroom#40#q74-approve-v4-2
    q: "Does the operator approve list-health-policy-v4.2-consolidated.md at its exact sha256 as the standing policy (supersedes the unapproved v4 and v4.1)? Nothing runs without it. For the operator, through the Architect."
    status: OPEN
ledger:
  - claim: list-health-policy-v4-2
    state: PROGRESS
    commit: "org evidence ZEONEWSROOM-SOW-40/list-health-policy-v4.2-consolidated.md"
    gate: "none: a policy; the digest reference (list_health_digest.py) passes its 11 cases"
    check: "v4.2 measures the 60% once per removal set, restores the digest bytes and the manual path's guards, counts filtered events until the Broker passes the flag, and records the sending-domain question."
---

# ZEONEWSROOM-SOW-40: list-health policy v4.2

The council reviewed v4.1 and found two MEDIUM and three LOW. v4.2 closes them; its hash is the one the standing grant binds. No provider call, no credential read, nothing changed, sent or removed.
