---
sow: zeonewsroom
n: 38
rev: a
supersedes: "nothing; continues ZEONEWSROOM-SOW-37 (branch zeonewsroom/records-sow37-20261014 at e09b1cfcee96086c4fed62c280811c48606dc2c0, left unedited)"
schema_rev: 17
genre: sow
project: zeonewsroom
created: 2026-10-14
updated: 2026-10-14
requested_by: "zeocouncil on the standing grant (msg-zeocouncil-council-sow35-lh-v1-grant, fix 5): the grant's policy hash must name a policy the operator approved; v3.4 was still proposed and the set was spread over amendments"
authority: "the operator's ruling bd0dd82c2150c7e3...; the Architect's rulings on q63 to q68; the council's reviews of v3, v3.1 and v3.2"
status: DESIGN
lifecycle: DECISION-RECORD
issue_first: true
done_when: "The council reviews the consolidated v4, the operator approves its exact sha256 in writing, and zeoconnect binds the standing grant to that hash"
restaufwand: 3   # (1) the council reviews v4, (2) the operator approves its hash, (3) zeoconnect binds the grant
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeonewsroom
work_repo: rodriveracom/zeonewsroom
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeonewsroom
branch: zeonewsroom/records-sow38-20261014
last_host: matormini
last_head_sow_repo: e09b1cfcee96086c4fed62c280811c48606dc2c0
last_head_work_repo: c45d062d8068636e7942c368d85b247cad5afdb5
open_questions:
  - id: zeonewsroom#38#q73-approve-v4
    q: "Does the operator approve list-health-policy-v4.1-consolidated.md (v4.1 supersedes the unapproved v4) at its exact sha256 as the standing policy, with the two click exceptions? Nothing runs without it. For the operator, through the Architect."
    status: OPEN
ledger:
  - claim: list-health-policy-v4-consolidated
    state: PROGRESS
    commit: "org evidence ZEONEWSROOM-SOW-38/list-health-policy-v4.1-consolidated.md (v4 superseded, never approved)"
    gate: "none: a policy; nothing was changed, sent, removed or paid"
    check: "One file carries the whole policy; v3.4's Kit unsubscribe, the retired key, the HubSpot static list, the standing approval bound to this hash, the Broker-enforced guards and the operator's answers are all in it."
---

# ZEONEWSROOM-SOW-38: the list-health policy in one file

The standing grant binds a hash. A hash of five amendments is not a policy a person can approve, so v4 consolidates them: one file, one sha256, for the operator's written approval. No provider call, no credential read, nothing changed, sent or removed.
