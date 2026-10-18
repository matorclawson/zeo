---
sow: zeonewsroom
n: 26
rev: a
supersedes: "nothing; continues ZEONEWSROOM-SOW-25 (branch zeonewsroom/records-sow25-20261013 at d84ee9829cd7ed0671e4ce87ce77649568272c12)"
schema_rev: 17
genre: sow
project: zeonewsroom
created: 2026-10-13
updated: 2026-10-13
requested_by: "REQUIREMENT newsletter-pipeline v1, stages 3 and 5; program SOW-23"
authority: "the Architect's requirement (stage 3 and stage 5 owner: zeonewsroom); the program SOW-23"
status: DESIGN
lifecycle: DESIGN-MEMO
issue_first: true
done_when: "The council approves the stage 3 and stage 5 design and the store, the de-duplication and the fixtures are built and tested without mail"
restaufwand: 4   # (1) the council reviews the design, (2) the code PR after #40 merges, (3) the council reviews the code, (4) the first slice runs on the ten real messages
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeonewsroom
work_repo: rodriveracom/zeonewsroom
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeonewsroom
branch: zeonewsroom/records-sow26-20261013
last_host: matormini
last_head_sow_repo: d84ee9829cd7ed0671e4ce87ce77649568272c12
last_head_work_repo: be3cc846b80b4ff35103b45ee985ab389b01dd61
open_questions:
  - id: zeonewsroom#26#q55-author
    q: "Which author writes the issue's sentences: a model (which, and what budget) or a deterministic floor (a pick rendered from its reason and quoted excerpt, with attribution, no generated prose)? Every sentence stays tied to a found quote either way. For the operator and the council."
    status: OPEN
  - id: zeonewsroom#26#q56-excerpt-and-retention
    q: "What limit on a quoted excerpt in a published issue (proposed: at most two or three sentences per pick, with attribution and link), and what retention window for candidates not used in a sent issue? For the operator."
    status: OPEN
ledger:
  - claim: stage3-stage5-design-v0
    state: PROGRESS
    commit: "org evidence ZEONEWSROOM-SOW-26/stage3-stage5-design-v0.md"
    gate: "none: a design; nothing fetched, ranked, built or sent"
    check: "An append-only per-masthead candidate store with scope kept, runs that resume and expose partial coverage, deterministic de-duplication, fetched text as data; a typed revision that is never HTML, every sentence tied to a found quote, tested first on synthetic fixtures with no network."
---

# ZEONEWSROOM-SOW-26: newsletter stages 3 and 5, candidates and compose

`stage3-stage5-design-v0.md` in this SOW's evidence designs the candidate store and its de-duplication (stage 3) and the composition of an issue as a typed revision with every sentence tied to a found quote (stage 5), for both mastheads, tested first on synthetic fixtures with no network and no provider.

## State

| Outcome | Count |
|---|---|
| messages fetched | **0** |
| candidates stored | **0** |
| issues composed | **0** |
| newsletters sent | **0** |

No provider write, no credential read, and no production database.

## Design v1 (2026-10-13, after the council's verdict on v0)

The council approved v0 in principle with 2 MEDIUM and 5 LOW conditions before code (`ans_dab3c15b4da6bdd3`). `stage3-stage5-design-v1-amendments.md` answers them and reads with v0, which stays unchanged: an unverified sender is excluded from picks in slice 1; the deadline check is the operator's manual one in slice 1, with a later fetcher's rules and its owner named; the author for slice 1 is the deterministic floor; and the five LOWs are in. q56 stays the operator's, with the council's suggested default (at most 2 sentences and 50 words) stated.

## Design v2 (2026-10-13, after zeoconnect's correction)

zeoconnect corrected an earlier answer (`msg-zeoconnect-20261013T190701Z-fbb05b`): a Broker artifact is fetchable for 15 minutes only. `stage3-stage5-design-v2-amendments.md` records that Newsroom's own store is therefore the evidence copy of each raw message, fetched and stored within 15 minutes per page (a missed page is a gap the run resumes), private, and kept under the operator's retention window. The council's approval of v0 plus v1 (`ans_601c957549e178ce`) stands; v2 is a correction it has not yet seen.
