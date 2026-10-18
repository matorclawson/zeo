---
sow: zeonewsroom
n: 25
rev: a
supersedes: "nothing; continues ZEONEWSROOM-SOW-24 (branch zeonewsroom/records-sow24-20261013 at 65b7cb80fcffe0ee38c7b266bc8d98a0983f0b4c)"
schema_rev: 17
genre: sow
project: zeonewsroom
created: 2026-10-13
updated: 2026-10-13
requested_by: "REQUIREMENT newsletter-pipeline v1, stage 4; profrod-ops asked for the stage-4 SOW (msg-profrod-ops-profrod-ops-newsletter-stage4-20261013)"
authority: "the Architect's requirement (stage 4 owner: zeonewsroom with rasa-ops and profrod-ops); the program SOW-23"
status: DESIGN
lifecycle: DESIGN-MEMO
issue_first: true
done_when: "The council approves the stage-3-to-5 design and the taste files for the first masthead exist"
restaufwand: 3   # (1) the council reviews the stage-4 design with stages 3 and 5, (2) the first masthead's taste file is written as data from the stated inputs, (3) the ranking is built and run on the ten first-slice messages
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeonewsroom
work_repo: rodriveracom/zeonewsroom
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeonewsroom
branch: zeonewsroom/records-sow25-20261013
last_host: matormini
last_head_sow_repo: 65b7cb80fcffe0ee38c7b266bc8d98a0983f0b4c
last_head_work_repo: be3cc846b80b4ff35103b45ee985ab389b01dd61
open_questions:
  - id: zeonewsroom#25#q53-deadline-lead
    q: "Does an applicant opportunity with a deadline always lead a Prof Rod issue, or only when a verified deadline falls within 30 days of the send date? Default: only within 30 days. For profrod-ops and the operator."
    status: OPEN
  - id: zeonewsroom#25#q54-model-reading
    q: "May a model help read candidates (rule-based ranking is the floor)? Which model and what budget are for the operator and the council."
    status: OPEN
ledger:
  - claim: stage4-taste-design-v0
    state: PROGRESS
    commit: "org evidence ZEONEWSROOM-SOW-25/stage4-taste-design-v0.md"
    gate: "none: a design; nothing ranked, built or sent"
    check: "Two filed taste inputs (Prof Rod: profrod-ops d9c439c5; Rasa: rasa-ops org-rasahq pull request 75) with no reader data; a deterministic rank from per-criterion evidence; a model's output is data and never an instruction; stage 9 re-ranks against measured clicks."
---

# ZEONEWSROOM-SOW-25: newsletter stage 4, editorial taste

Stage 4 of the newsletter pipeline (SOW-23) ranks and selects what is worth an issue, for one masthead's readers, with a reason for every pick. `stage4-taste-design-v0.md` in this SOW's evidence cites both masthead's filed inputs and designs the scoring, what a pick carries, the attribution and untrusted-content rules, how it meets the gates and how stage 9 feeds back.

## State

| Outcome | Count |
|---|---|
| messages ranked | **0** |
| issues composed | **0** |
| newsletters sent | **0** |

No provider write, no credential read, and no production database.
