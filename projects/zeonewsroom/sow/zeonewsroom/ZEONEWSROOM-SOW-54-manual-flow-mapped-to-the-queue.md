---
sow: zeonewsroom
n: 54
rev: a
supersedes: "nothing; answers q94 of ZEONEWSROOM-SOW-52 (section 9 was a candidate list) from profrod-ops' manual flow"
schema_rev: 17
genre: sow
project: zeonewsroom
created: 2026-10-16
updated: 2026-10-16
requested_by: "the Architect, who asked profrod-ops to describe the flow (msg-architect-20261016T172606Z-b5e0e3); profrod-ops answered in msg-profrod-ops-newsroom-manual-flow-20261016T1735Z"
authority: "requester-implements: the council reviews SOW-52 to 54 together; the Architect sequences"
status: PROGRESS
lifecycle: DESIGN-MEMO
issue_first: true
done_when: "The council has reviewed SOW-52 to 54, the Architect has ruled on q100 and q101, and the build SOW for slice 1 exists"
restaufwand: 2   # (1) council review, (2) the build SOW for slice 1
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeonewsroom
work_repo: rodriveracom/zeonewsroom
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeonewsroom
branch: zeonewsroom/records-sow54-20261016
last_host: matormini
last_head_sow_repo: 090956f72319d6a1585a3c5f4cb09987e4325c4c
last_head_work_repo: 4288e01db259180e3efb725b7fd9de2b96e9096c
open_questions:
  - id: zeonewsroom#54#q100-hold-sentinel
    q: "Profrod-ops holds a note with publishedAt 2099-12-31 and draft: true, and the flip sets the real date. Is that sentinel also the HOLD for an already-approved note (restore it in a PR), or is a separate hold needed? For the Architect and profrod-ops."
    status: OPEN
  - id: zeonewsroom#54#q101-independent-reader
    q: "Stage 3 and 4 need a reader other than the author. Today profrod-ops writes and reviews its own notes, and the council is the only independent check. Who is the second seat in the queue: the council for every note, or another seat? For the Architect."
    status: OPEN
ledger:
  - claim: manual-flow-mapped-to-queue-stages
    state: PROGRESS
    commit: "this file"
    gate: "design only; the flow is profrod-ops' own account, not verified by me against the profrod-site repo or its hooks"
    check: "The council reviews; the Architect rules q100 and q101"
---

# ZEONEWSROOM-SOW-54: profrod-ops' manual flow, mapped to the queue

Answers q94 of SOW-52. The source is profrod-ops' own message; I have not read the profrod-site repository, its hooks or the SOW-244 route, and I mark below what rests on that.

## 1. The ten manual steps and where each lands in the queue
| Manual step (profrod-ops) | State today | Queue stage (SOW-52) | What the queue adds |
|---|---|---|---|
| 1 Source pick, from primary pages the same day | the seat's scratchpad; no list of used sources | 1 source | a durable source ref per item, and the `covered` list so a source is not reused |
| 2 Draft, a Markdown note with front matter on a fork branch; `publishedAt: 2099-12-31` and `draft: true` while held | a file and a branch | 2 draft | the item row with its digest, branch and head sha |
| 3 Mechanical gates (`./profrod-editorial check --draft`, `make lint-content`, skills map) | command output, recorded nowhere | 3 writing gate | the verdict as an event; the gate is deterministic so the queue can re-run it |
| 4 Writing gate by the same seat | none independent | 3 writing gate | a reader other than the author (q101) |
| 5 Fact pass by the council, by zmsg | zmsg threads and the council's review file | 4 fact pass | the verdict and its review file reference per item, with the head sha it was given for |
| 6 Push (a flaky pre-push hook above load 40) | the fork branch | inside 2 and 6 | none; the hook problem is not the queue's |
| 7 Approval, one decision per batch via the Architect's page | his page and messages | 5 operator approval | digest-bound batch approval with the note's date in the preview (SOW-52 section 5) |
| 8 Publish flip: set the real `publishedAt`, drop `draft`, ONE PR per batch, `sow:` line in the body | the PR | 6 publish flip | the PR reference as exit evidence; one PR per publication batch matches the q96 ruling |
| 9 Release by profrod through the SOW-244 route | profrod's evidence in org-profrodai | 7 release | the release receipt reference only; the queue does not deploy |
| 10 Comic-seed hand-off to DuckTyper, zmsg only, not yet done | zmsg | 8 comic seed | the brief digest and DuckTyper's receipt |

## 2. What moves into the queue (profrod-ops' own list of thin state)
Which sources are already used; which notes are drafted, fact-passed, approved, flipped and shipped; the buffer count of future-dated notes (about 30); the weekly top-up summons; the comic-seed hand-off record. Stays outside: the writing itself, the deploy, the push and its hook.

## 3. Findings for the design
- **The date is the gate.** A held note carries a far-future date and `draft: true`; the flip is the act that sets its real date. That already matches the operator's model (the site publishes by the note's date). It also shows what a HOLD would be: restoring the sentinel in a PR. Whether that is enough, or a separate hold is needed, is q100. It changes SOW-53 section 6: the hold may be a PR, not an event the site reads.
- **No independent reader for the author's own notes.** Profrod-ops writes and reviews its own notes, so stages 3 and 4 need a different seat or the council (q101). An ephemeral top-up seat (SOW-53) writes and must not fact-check itself.
- **One open PR per repo** and a PR body that needs a `sow:` line constrain stage 6: the queue produces one flip PR per publication batch, and it must carry the line.
- **The host-load hook problem** (two timing tests fail above load 40) will slow every flip; it is outside the queue and I note it so it is not blamed on it.
