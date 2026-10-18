---
sow: zeonewsroom
n: 53
rev: a
supersedes: "nothing; adds to ZEONEWSROOM-SOW-52 (content queue design) the buffer, the open-slots read and the top-up target, and records the Architect's rulings on q93 to q96"
schema_rev: 17
genre: sow
project: zeonewsroom
created: 2026-10-16
updated: 2026-10-16
requested_by: "the Architect, zmsg 2026-10-16 17:26Z and 17:27Z, for the operator"
authority: "requester-implements: the council reviews, the Architect sequences; slice 1 builds only after the verdict and not before batch 1 is out"
status: PROGRESS
lifecycle: DESIGN-MEMO
issue_first: true
done_when: "The council has reviewed SOW-52 and SOW-53, the Architect has ruled on q97 to q99, and the build SOW for slice 1 exists"
restaufwand: 2   # (1) council review, (2) the build SOW for slice 1
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeonewsroom
work_repo: rodriveracom/zeonewsroom
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeonewsroom
branch: zeonewsroom/records-sow53-20261016
last_host: matormini
last_head_sow_repo: 6fe44350e5087d707e7a95151797b95d98d8864e
last_head_work_repo: 4288e01db259180e3efb725b7fd9de2b96e9096c
open_questions:
  - id: zeonewsroom#53#q97-count
    q: "What counts toward the buffer: only notes the operator has approved (stage 5 done), or also notes still in progress? My recommendation: approved only, with in-progress shown beside it. For the Architect."
    status: OPEN
  - id: zeonewsroom#53#q98-hold
    q: "The site publishes by the note's date with no daily activation, so an approved and merged note goes live unattended. Is a per-note HOLD or PULL before its date required, and who may set it? My recommendation: yes, any seat or the operator, recorded as an event. For the Architect and the operator."
    status: OPEN
  - id: zeonewsroom#53#q99-target
    q: "Is 30 the target for every publication, and what is the cap per run? For the operator, via the Architect."
    status: OPEN
ledger:
  - claim: queue-buffer-open-slots-top-up-design-v0
    state: PROGRESS
    commit: "this file"
    gate: "design only; nothing built; I have NOT read REQUIREMENT scheduled-summons v1 or the zeo-rt scheduler, so section 5 states what the queue needs from them"
    check: "The council reviews; the Architect rules q97 to q99"
---

# ZEONEWSROOM-SOW-53: the queue's buffer, open slots and top-up target (design)

Adds to SOW-52 (`6fe44350`). Design only: nothing is built or installed.

## 1. Rulings recorded (the Architect, 2026-10-16 17:26Z; the operator's, as relayed)
- **q93** the store: production through the existing `NewsroomRepository` on Supabase; SQLite for development and tests only; one Alembic migration (0008); the no-op UPDATE lock for the SQLite claim.
- **q94** profrod-ops describes its manual flow to me directly. I have not received it; SOW-52 section 9 stays a candidate list until I do.
- **q95** one daily-note slot per day per publication plus one weekly-article slot. A missed slot is BACKFILL work that does not expire inside a 14-day window; older gaps go to the operator as one "skip these" decision, never silently dropped.
- **q96** one publication per batch (profrod.ai and rasa.community are approved separately), any number of slots.
- Sequencing: slice 1 builds after the council's verdict and the Architect's sequence, and not before batch 1 is out.

## 2. The operator's model (addendum, 17:27Z)
The queue keeps a **buffer of about 30 future-dated notes per publication**. The site publishes each note on the date in its Markdown, with no daily activation step. zeo-rt's scheduler summons an **ephemeral Pomar seat** on a schedule (for example weekly) to top the buffer up. The run's output lands in this queue.

## 3. The top-up target (data, audited)
A `content_buffer_policy` row per publication, changed only by an audited event:
- `top_up_target`: the number of future notes to hold (30 by default; q99).
- `horizon_days`: how far ahead slots exist (target divided by notes per day, so 30 for a daily note).
- `max_per_run`: the most notes one top-up run may submit (q99).
- `weekly_article_target`: how many future weekly-article slots to hold (a small number; the operator's to set).

## 4. The open-slots read (what the brief needs)
`dt news queue open-slots --publication <id> [--from <date>] [--limit N]`, read-only, one JSON line in the zeo-cli/v1 style:
- `publication`, `today` (UTC), `policy` (the target, horizon, max per run),
- `buffered` (future slots whose note is approved), `in_progress` (future slots with an item before approval), `open` (future slots with no item),
- `need = min(max_per_run, top_up_target - buffered - in_progress)`, never negative. Counting rule: q97,
- `slots`: the open slots, earliest first, each with its date and kind, plus `backfill` slots separately (they are owed work and are not part of the buffer),
- `covered`: titles, slugs and source links of notes already buffered or published, so the run does not repeat a topic,
- `policy_ref` and a `brief_digest` over the whole read, so the run's output can say which read it answered.
This read is the **top-up brief**. The summoned seat receives it and nothing else about the queue.

## 5. How a top-up run lands in the queue
1. zeo-rt's scheduler summons an ephemeral seat on its schedule (its mechanism is REQUIREMENT scheduled-summons v1, which **I have not read**). The queue neither schedules nor starts anything.
2. The seat reads the brief, then submits drafts through an authenticated queue operation `submit_draft(slot, draft digest, sources, brief_digest, run id)`. The queue accepts a submission only for an **open slot named in that brief**, never above `need`, and idempotently per slot (a repeat with the same digest is a no-op).
3. A submission enters at stage 2 (**draft**). It still passes the writing gate (stage 3), a fact pass by **a seat other than the one that wrote it** (stage 4) and the operator's approval (stage 5). An ephemeral seat never approves or fact-checks its own work.
4. Every submission and every refusal is an event with the run id. A run that submits fewer than `need` is recorded as such (partial coverage is shown, as the repo's collection rule requires), and the next open-slots read shows the remainder.
5. A seat that dies mid-run leaves leases that expire; no state lives in the seat.

## 6. The risk the model creates, stated plainly
Because the site publishes by date with no daily activation, **an approved and merged note goes live without anyone acting that day**. The gate that matters is the operator's batch approval and the merge, not the publish day. So:
- the queue must support a **HOLD or PULL** on any note up to its date (q98), as a recorded event that the site build can read;
- the batch preview (SOW-52 section 5) must show the note's **date**, since the approval is also a decision about when it goes live;
- the buffer's depth is an exposure: 30 approved notes is 30 days of unattended output, so a policy change (a source found wrong, a retraction) needs a **pull-all-for-source** read, which the queue can answer from the sources it stores.
Whether the site honours a hold event is the site's (profrod-site's) to confirm. I cannot see it from this repo.

## 7. What I need from others
- zeo-rt: the summons contract (REQUIREMENT scheduled-summons v1) and whether a summoned seat can call a queue operation under its own identity.
- profrod-ops: the manual flow (q94), and whether the Markdown note date is the only gate on the site side.
- The Architect: q97 to q99.

## 8. Slice order (amends SOW-52 section 11)
Slice 1 stays schema, store, claim, calendar and policy rows. The open-slots read moves into slice 2 with the CLI, since it is read-only and needs the policy rows. `submit_draft` is slice 3 with the batch approval.
