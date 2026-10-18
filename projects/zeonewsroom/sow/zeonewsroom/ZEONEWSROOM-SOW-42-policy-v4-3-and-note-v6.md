---
sow: zeonewsroom
n: 42
rev: a
supersedes: "nothing; continues ZEONEWSROOM-SOW-41 (branch zeonewsroom/records-sow41-20261014 at dd1876d3af41edc789719b94e9b2d5fdaa15e819, left unedited)"
schema_rev: 17
genre: sow
project: zeonewsroom
created: 2026-10-14
updated: 2026-10-14
requested_by: "zeocouncil on policy v4.2 (ans_fb201c67665ce688, ans_b7e5b56c396b4094: two run-for-set wording fixes) and on note v5 (ans_e51dbdbab93db654)"
authority: "the operator's ruling bd0dd82c2150c7e3...; the council's reviews; zeoconnect's WORDS-v2"
status: DESIGN
lifecycle: DECISION-RECORD
issue_first: true
done_when: "The council confirms policy v4.3 at its exact sha256, the operator approves it in writing, and zeoconnect binds the grant to that hash"
restaufwand: 3   # (1) the council confirms v4.3 and note v6, (2) the operator approves the hash, (3) zeoconnect binds the grant
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeonewsroom
work_repo: rodriveracom/zeonewsroom
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeonewsroom
branch: zeonewsroom/records-sow42-20261014
last_host: matormini
last_head_sow_repo: dd1876d3af41edc789719b94e9b2d5fdaa15e819
last_head_work_repo: c45d062d8068636e7942c368d85b247cad5afdb5
open_questions:
  - id: zeonewsroom#42#q75-open-set-age
    q: "Is 30 days the right maximum age for an open removal set? After it, further runs are refused and the set must be completed or closed by an admin entry. For the Architect, with the operator."
    status: OPEN
  - id: zeonewsroom#42#q76-approve-v4-3
    q: "Does the operator approve list-health-policy-v4.3-consolidated.md at its exact sha256 as the standing policy (supersedes the unapproved v4 to v4.2)? Nothing runs without it. For the operator, through the Architect."
    status: OPEN
ledger:
  - claim: list-health-policy-v4-3
    state: PROGRESS
    commit: "org evidence ZEONEWSROOM-SOW-42/list-health-policy-v4.3-consolidated.md"
    gate: "none: a policy; the diff from v4.2 is the title, the status line and one phrase (a removal set that trips the 60% ceiling)"
    check: "v4.3 makes the two run-for-set wording fixes; the operator version reads 'if a removal would remove more than 60%'."
  - claim: operations-design-v6
    state: PROGRESS
    commit: "org evidence ZEONEWSROOM-SOW-42/zeoconnect-list-health-operations-design-v6.md"
    gate: "none: a design note"
    check: "The note follows WORDS-v2 (refused_not_in_set, refused_set_open, refused_count_cap for the cumulative cap) and states the two baselines once."
---

# ZEONEWSROOM-SOW-42: policy v4.3 and note v6

Two wording fixes in the policy the grant binds, and the notes brought into line with zeoconnect's word table. No provider call, no credential read, nothing changed, sent or removed.
