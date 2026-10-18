---
sow: zeonewsroom
n: 23
rev: a
supersedes: "nothing; continues ZEONEWSROOM-SOW-22 (branch zeonewsroom/records-sow22-20261013 at 537d6562a5ec45e97c1c7908ee1792fd5185b653)"
schema_rev: 17
genre: sow
project: zeonewsroom
created: 2026-10-13
updated: 2026-10-13
requested_by: "the operator, 2026-10-13 about 17:55 UTC, through the Architect: REQUIREMENT newsletter-pipeline v1 (msg-architect-20261013T175632Z-f151a1)"
authority: "the Architect's requirement (sha256 7dc4c17687edbb3d...): zeonewsroom is the program owner and files this program SOW with stages, owners, the first slice and its dates"
status: DESIGN
lifecycle: DESIGN-MEMO
issue_first: true
done_when: "The first slice has run end to end for one masthead: one label, ten messages, one ranked list, one draft, one preview, and a test send to the operator"
restaufwand: 6   # (1) zeoconnect's stage 1 design and the list, send and read operations, (2) zeocore confirms the pandoc component, (3) the designs for stages 3 to 5 are reviewed by the council, (4) zeo-rt's verifier, (5) the build of each stage, (6) the first slice runs and the operator receives the test send
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeonewsroom
work_repo: rodriveracom/zeonewsroom
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeonewsroom
branch: zeonewsroom/records-sow23-20261013
last_host: matormini
last_head_sow_repo: 537d6562a5ec45e97c1c7908ee1792fd5185b653
last_head_work_repo: be3cc846b80b4ff35103b45ee985ab389b01dd61
open_questions:
  - id: zeonewsroom#23#q49-first-masthead
    q: "Which masthead runs the first slice? Proposed: Prof Rod (profrod.ai, Kit), since its reader is defined and the Kit connection already offers a draft and an inspect operation; the alternative is Rasa (HubSpot), whose issue comes from its own casebook pieces. For the Architect."
    status: OPEN
  - id: zeonewsroom#23#q50-list-health-policy
    q: "The operator must approve a written list-health policy before any list is pruned (q38 to q40). zeonewsroom writes the policy by 2026-10-16; nothing runs before his approval. For the operator, through the Architect, when it is written."
    status: OPEN
ledger:
  - claim: program-plan-v0
    state: PROGRESS
    commit: "org evidence ZEONEWSROOM-SOW-23/program-plan-v0.md"
    gate: "none: a plan; nothing built, sent, drafted or removed"
    check: "Nine stages, each with an owner; the Broker today offers a draft (and for Kit an inspect) and nothing else; the first slice is one masthead, one label, ten messages, end to end to a test send to the operator only; dates are firm for zeonewsroom and asked for the others."
---

# ZEONEWSROOM-SOW-23: the newsletter pipeline, from inbox to sent issue (program)

The operator asked on 2026-10-13 for contact-list management and pruning, Gmail-label retrieval through ZEOconnect, pandoc in zeocore, and editorial taste to be built and managed in one place. The Architect made it one program with nine stages and one owner each, and named zeonewsroom its owner.

`program-plan-v0.md` in this SOW's evidence lists the nine stages with their owners and state, the rules (credentials only in ZEOconnect, fetched newsletters as data and never instructions, attribution, no pruning before the operator approves a written policy), the first slice, the dates and the asks.

## State

| Outcome | Count |
|---|---|
| newsletters sent | **0** |
| drafts created | **0** |
| messages fetched | **0** |
| removals from any list | **0** |

No provider write, no credential read, and no production database.
