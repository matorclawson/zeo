---
sow: zeonewsroom
n: 52
rev: a
supersedes: "nothing; designs the content queue the operator asked for on 2026-10-16 (msg-architect-20261016T171140Z-98af3e and its addendum 135908)"
schema_rev: 17
genre: sow
project: zeonewsroom
created: 2026-10-16
updated: 2026-10-16
requested_by: "the Architect, zmsg 2026-10-16 17:11Z and 17:13Z, for the operator"
authority: "requester-implements: the council reviews the design, the Architect sequences, nothing is built before that"
status: PROGRESS
lifecycle: DESIGN-MEMO
issue_first: true
done_when: "The council has reviewed this design, the Architect has ruled on q93 to q96, and a build SOW exists for the first slice"
restaufwand: 3   # (1) council review, (2) the Architect's rulings, (3) the build SOW for slice 1
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeonewsroom
work_repo: rodriveracom/zeonewsroom
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeonewsroom
branch: zeonewsroom/records-sow52-20261016
last_host: matormini
last_head_sow_repo: 4b60118e928c20410bc67a85ee164f4dd3c8dce0
last_head_work_repo: 4288e01db259180e3efb725b7fd9de2b96e9096c
open_questions:
  - id: zeonewsroom#52#q93-store
    q: "Which store backs the queue? My recommendation: the existing NewsroomRepository, so SQLite in development and tests and Supabase Postgres in production, because the settings validator refuses production on anything else. For the Architect."
    status: OPEN
  - id: zeonewsroom#52#q94-manual-flow
    q: "What exactly is profrod-ops' manual flow today, step by step? I have not seen it and name only what I can see from this repo. For profrod-ops, via the Architect."
    status: OPEN
  - id: zeonewsroom#52#q95-slots
    q: "Slot rules: is it one daily note per calendar day (UTC) and one weekly article, and is the weekly day fixed? Does a missed slot stay backfill forever or expire? For the operator, via the Architect."
    status: OPEN
  - id: zeonewsroom#52#q96-batch
    q: "May one operator decision approve a batch across different publications, or only within one publication? For the operator, via the Architect."
    status: OPEN
ledger:
  - claim: content-queue-design-v0
    state: PROGRESS
    commit: "this file"
    gate: "design only; no code, no dependency installed, no migration; read of jobs.py, editorial_store.py, config.py and migrations at work head 4288e01d"
    check: "The council reviews; the Architect rules q93 to q96; then slice 1 gets its own SOW"
---

# ZEONEWSROOM-SOW-52: the content queue (design)

A design for the council. Nothing is built, installed or migrated. Where I could not see something I say so. Facts below come from the code at work head `4288e01d` and from PyPI's public JSON, read 2026-10-16.

## 1. What I found in the repo first (prior art)
- **`DurableJobQueue` already exists** (`jobs.py`, `NewsroomJobRecord` in `storage.py`): idempotent enqueue (unique organization and key), a lease claim with `FOR UPDATE SKIP LOCKED`, renew, complete, fail, an attempt fence and a transactional outbox. It serves **machine capability jobs**. Its claim path is Postgres-shaped.
- **`EditorialStore`** (`editorial_store.py`) already shows the SQLite-safe lock trick: a no-op `UPDATE` on the scope row before reading, with a per-scope sequence for CAS and cursors.
- **Settings** (`config.py`): `persistence_profile` is `SQLITE` by default; `environment == production` **refuses anything but Supabase**. So "SQLite" is the development and test store, not the production one.
- **Migrations**: Alembic, seven versions (0001 to 0007). A queue would be 0008.
- I found no prior design for a content calendar or stage workflow in `projects/zeonewsroom` (searched for Temporal, Huey, DBOS).

## 2. Recommendation: build it in dt-newsroom, no new dependency (agrees with the Architect's)
The work is **human and seat stages over hours and days**, 1 to 2 items a day. A durable workflow engine adds a cluster or a database to run, and its value (replaying a long function) does not apply to a stage that waits for a person. The state machine here is a handful of rows. I do not recommend Temporal. I recommend no library for slice 1.

## 3. The content item and its stages
One row per content item (scope: organization, publication) plus an append-only event log. Stages, in order, each with an **owner seat, a deadline, a state and an audit trail**:

| # | Stage | Owner (proposed) | Entry gate | Exit evidence |
|---|---|---|---|---|
| 1 | source | the beat seat or the operator | a source link or an assignment | retained source evidence ref |
| 2 | draft | the authoring seat | the source stage done | the draft digest |
| 3 | writing gate | zeonewsroom | a draft | `gate check` verdict (deterministic, tier 1) |
| 4 | fact pass | a second seat, never the author | gate pass | a claim-trace table and a verdict |
| 5 | operator approval | the operator | fact pass done | a decision reference (a verified decision, as in `EditorialStore`) |
| 6 | publish flip | the site seat | approval | the PR or deploy reference |
| 7 | release | the publishing seat | flip done | the release or deploy receipt |
| 8 | comic seed | ducktyper-ops, via the screenwriter intake | release done, and the item is eligible | a producer brief digest |
| 9 | newsletter | zeonewsroom, Kit or HubSpot path | release done | the draft id from `create_draft`; nothing is sent by the queue |

States per stage: `waiting`, `claimed` (lease and owner), `done`, `blocked` (a named reason), `skipped` (a named reason). Rules: a stage cannot move forward while an earlier one is not `done`; a gate failure returns the item to `draft` as a new revision (merged evidence is never edited); the **queue never sends, publishes or writes to a provider**: it records that a seat did, with the receipt. Those effects stay with ZEOconnect and Runtime.

## 4. The calendar
- A **slot** is `(publication, kind, date)`: kind `daily-note` (one per day) or `weekly-article` (one per week). A slot holds at most one item; an item fills at most one slot.
- A slot with no item whose date is past is **BACKFILL**: it appears in the read model as work owed. The 10 to 16 October gap shows up as seven backfill daily-note slots for Prof Rod (if that is the intended publication: q95).
- A slot is created by the calendar rule, not by hand, and the rule is data (a row), so changing it is an audited event, not a code change.

## 5. Batch approval
- A **batch** is a set of items at stage 5, each shown as a **preview** (the draft text, its gate verdict, its claim-trace verdict and its digest).
- One decision approves the batch by binding to the **ordered list of item digests**. If any item's draft digest changes after the preview, that item drops out of the decision and returns to `waiting`: approval is of digests, never of titles.
- Surfaces: the operator page today; zeoapp's editorial CMS later through the existing editorial exchange. The decision is recorded as a durable event with the operator's reference, so it cannot be claimed in chat.

## 6. Workers
Workers are **seats and the operator**, not Python functions. A seat asks for "the next item at my stage" and **claims it atomically with a lease and a fence**, the pattern `DurableJobQueue` already has. The zeo-rt idle-seat dispatcher (SOW-658, as the Architect described it; I have not read that SOW) hands queued items to idle seats. No state lives in a chat. A lease that expires returns the item to `waiting` with an event; a fenced late write is refused.

## 7. The store (answers the Architect's item 3)
- **Backing:** the existing `NewsroomRepository`: SQLite in development and tests (`sqlite+pysqlite`), **Supabase Postgres in production**, per the settings validator. The same Alembic migration serves both.
- **Atomic claim:** one code path with two modes. Postgres: `SELECT ... FOR UPDATE SKIP LOCKED`, as `jobs.py` does. SQLite: the no-op `UPDATE` lock that `EditorialStore._lock` already uses. A `BEGIN IMMEDIATE` is the alternative, but pysqlite needs a connection-event hook to emit it; I prefer the existing lock trick and will test both modes.
- **Tables (migration 0008):** `content_items` (item id, scope, slot ref, kind, current stage, revision, digest, created, updated), `content_stage_states` (item, stage, owner, deadline, state, lease owner, lease expiry, attempt, fence), `content_events` (append-only: item, stage, event, actor, evidence ref, time; no update, no delete), `content_slots`, `content_calendar_rules`.
- **Not the same as `newsroom_jobs`:** jobs are machine capability runs with a payload and a result. A content item is a long-lived thing with human stages. I reuse the pattern, not the table. The newsletter stage may **enqueue** a job in `newsroom_jobs` when it is pure code.
- **Read-only exposure:** `dt news queue` in the zeo-cli/v1 grammar (one JSON line, exit codes per `cli_protocol.py`): `list`, `show <item>`, `calendar --from --to`, `backfill`, `stages`. Read-only: no command writes. Writes are API operations authorised by role, like the editorial API. I have not read the zeo-cli/v1 grammar document in this session; the CLI shape follows the existing `gate` and `desk` commands and must be checked against it.

## 8. Libraries (only for pure-code stages; none recommended now)
The Architect asked for an evaluation, with the dependency checkpoint first. **Nothing is installed.** The checkpoint facts are from PyPI's JSON, 2026-10-16; downloads and licence text I did not fetch and they must be presented before any install.

| Candidate | Version | First upload | Latest upload | Licence on PyPI | Notes |
|---|---|---|---|---|---|
| Huey | 3.4.0 | 2012-01-04 | 2026-09-04 | field empty (verify from the repository) | SQLite backend; Postgres extra needs psycopg 3.2 or newer |
| DBOS Transact | 3.3.0 | 2024-08-15 | **2026-10-15 (one day old)** | MIT | requires psycopg, `sqlalchemy>=2.0.43` (we pin 2.0.43), croniter; SQLite is an optional `aiosqlite` extra, **production use unverified** |

- Celery, RQ and Dramatiq are out (they need a broker).
- DBOS's newest release is a day old and is a durable-workflow runtime; I would not adopt it for slice 1 and would re-check its SQLite support and its age first.
- Huey fits only stages that are pure code (render, source polling). The scheduling itself still belongs to zeo-rt's scheduler.
- **My recommendation:** adopt neither now. Reconsider at slice 3 with the checkpoint presented.

## 9. What moves from profrod-ops' manual flow
**I cannot say yet** (q94). From the repo I can only name candidates: the daily-note cadence and its slot, the gate and fact steps (today a seat's chat), the operator's approval (today a message), the comic seed handoff to DuckTyper, and the newsletter draft. profrod-ops must list the steps they do by hand.

## 10. Feeding what exists, replacing nothing
- **Newsletter:** stage 9 calls the existing path (`build.py` and pipeline to a digest, then `create_draft` under the Architect's recorded go). The queue stores the digest and the receipt.
- **DuckTyper:** stage 8 hands over a producer brief the way pilot 5 does today; the queue records the brief digest and DuckTyper's receipt.
- **The editorial exchange / CMS contract** is the surface for stage 5 later, unchanged.

## 11. Slices (for the Architect to sequence; each needs its own SOW and `make verify`)
1. Schema, store and claim, calendar rule, event log; tests on SQLite and (if available) Postgres; no CLI.
2. `dt news queue` read-only commands and the backfill view.
3. Batch approval record and preview; the operator page integration (the operator page is not in this repo as far as I can see: q for the Architect).
4. Stage hooks for newsletter and comic seed; the dispatcher handoff with zeo-rt.

## 12. Risks
- Two queues in one repo (`newsroom_jobs` and this) can confuse owners; the boundary in section 7 must be in the docs.
- The deadlines are only useful if something reads them; slice 2's backfill view is that reader.
- A batch approval that hides a bad item is the main editorial risk; hence digest-bound approval and a mandatory fact pass by a seat other than the author.
- Approving a batch across publications (q96) widens the blast radius.
