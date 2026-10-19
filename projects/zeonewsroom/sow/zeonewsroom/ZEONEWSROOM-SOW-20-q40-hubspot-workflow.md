---
sow: zeonewsroom
n: 20
rev: a
supersedes: "nothing; continues ZEONEWSROOM-SOW-19 (branch zeonewsroom/records-sow19-20261013 at c2eeeab480a1d672856e13757e7a43636db22f2b, approved by zeocouncil, left unedited)"
schema_rev: 17
genre: sow
project: zeonewsroom
created: 2026-10-13
updated: 2026-10-13
requested_by: "zeocouncil's LOW on SOW-19 (ans_bea0d11946ffceae): SOW-18 LOW 2 had no question id"
authority: "zeocouncil approved SOW-19 at c2eeeab4 (ans_bea0d11946ffceae)"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
done_when: "The operator rules on q38, q39 and q40 through the Architect, and zeonewsroom#40 merges"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeonewsroom
work_repo: rodriveracom/zeonewsroom
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeonewsroom
branch: zeonewsroom/records-sow20-20261013
last_host: matormini
last_head_sow_repo: c2eeeab480a1d672856e13757e7a43636db22f2b
last_head_work_repo: 2b3532309f48cc545b5ff26391cfffcae08d3589
open_questions:
  - id: zeonewsroom#20#q40-hubspot-nonmarketing-workflow
    q: "Setting a HubSpot contact non-marketing by an automatic workflow (the plan's sunset rule for HubSpot lists) is its own decision, separate from q38. Options: (a) an automatic workflow sets non-marketing when the sunset rule fires; (b) the workflow only lists the candidates and a person at Rasa sets them, each quarter; (c) no workflow, Newsroom never touches the flag. Recommended: (b) for the first two quarters, then (a). Sent to the Architect for the operator."
    status: OPEN
ledger:
  - claim: q40-has-an-id
    state: SHIPPED
    commit: "this SOW"
    gate: "the question is in open_questions with options and a recommendation"
    check: "Closes zeocouncil's LOW on SOW-19. Read it back on gold after the merge."
---

# ZEONEWSROOM-SOW-20: the HubSpot non-marketing decision gets its own id

SOW-19 called the automatic HubSpot non-marketing workflow "its own operator decision" without an id. It is q40 above, OPEN, beside q38 (automatic sunset) and q39 (do-not-re-add storage), which stay open from SOW-18. Until the operator rules, no workflow runs and no contact is changed.

## State

| Outcome | Count |
|---|---|
| removals from any list | **0** |
| HubSpot contacts changed | **0** |
| open operator decisions | **3** (q38, q39, q40) |
