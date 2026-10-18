---
sow: zeonewsroom
n: 37
rev: a
supersedes: "nothing; continues ZEONEWSROOM-SOW-36 (branch zeonewsroom/records-sow36-20261014 at 6e1bed7d99d48b501e97d105194b3cf6cba56d7d, left unedited)"
schema_rev: 17
genre: sow
project: zeonewsroom
created: 2026-10-14
updated: 2026-10-14
requested_by: "zeocouncil's verdict on the operations design v0 and v1 (msg-zeocouncil-council-sow34-lh-ops-v0): 5 MEDIUM, 3 LOW"
authority: "zeoconnect's charter (#132) and the ruling requester-implements v1; the council's review"
status: DESIGN
lifecycle: DESIGN-MEMO
issue_first: true
done_when: "zeoconnect and the council approve design note v3 and the standing grant; the reads are built as a separate PR first; no provider write was made"
restaufwand: 3   # (1) zeoconnect answers v3, (2) the council approves it with the grant, (3) the reads PR; the writes PR follows the operator's rulings
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeonewsroom
work_repo: rodriveracom/zeonewsroom
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeonewsroom
branch: zeonewsroom/records-sow37-20261014
last_host: matormini
last_head_sow_repo: 6e1bed7d99d48b501e97d105194b3cf6cba56d7d
last_head_work_repo: c45d062d8068636e7942c368d85b247cad5afdb5
open_questions:
  - id: zeonewsroom#37#q72-kit-account
    q: "Is Kit account 2695186 ('Prof Rod') the Prof Rod newsletter only? Kit's unsubscribe is account-wide, so the rule cannot run on an account that carries another publication. For the Architect."
    status: OPEN
ledger:
  - claim: operations-design-v3
    state: PROGRESS
    commit: "org evidence ZEONEWSROOM-SOW-37/zeoconnect-list-health-operations-design-v3.md"
    gate: "none: a design note; read from Kit's and HubSpot's own pages, no credential used"
    check: "Answers the council's 5 MEDIUM and 3 LOW: account-wide unsubscribe, prepare then execute, Broker-computed share and caps, idempotency and partial failure, least-privilege scopes."
---

# ZEONEWSROOM-SOW-37: the writes made safe on the Broker's side

The council reviewed the operations design and asked for five changes and three corrections. The answers are in `zeoconnect-list-health-operations-design-v3.md`. No provider call, no credential read, nothing changed, sent or removed.
