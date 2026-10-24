---
doc: COUNCIL-CHECKPOINT-FORMAT
rev: 1
created: 2026-10-24
updated: 2026-10-24
status: DESIGN
lifecycle: DECISION-RECORD
schema_rev: 18
author: architect (runtime Architect seat), at the operator's request of 2026-10-24
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: same-as-sow_repo
---

**Created:** 2026-10-24 · **Last-updated:** 2026-10-24 · **Status:** `DESIGN` (format v1, for zeocontrolling to implement)

# Council checkpoint: one common format for the backbone projects

## Why this exists

The operator asked twelve backbone projects for status checkpoints for the external council. He wrote each request by hand ([the twelve requests, verbatim](operator-prompts-v1/)). They share one structure, and the operator wants to:
- generate them through zeocontrolling on demand;
- update the council every two hours;
- render them in zeoapp, as the cockpit of operations.

This document names that common structure, says which parts a machine can fill and which only the seat can write, and states what zeocontrolling builds.

**In scope:** dt-creator, sovereign-agent, zeocontrolling, pomar, zeoagenda, zeoruntime (Root), zeoapp, zeomessenger, dt-newsroom, zeocore, org-ledger and zeoconnect. Other seats do not produce council checkpoints.

## Rules that apply to every checkpoint

1. **Evidence cutoff** in UTC, read from the clock when the checkpoint is written.
2. **Every claim says where it comes from:**
   - **observed**: checked now by the author;
   - **retained**: earlier evidence, with its date;
   - **peer-reported**: another seat said so;
   - **unknown**: with who can resolve it.
3. **The state ladder**, never collapsed:

   planned → implemented → tested (executed) → reviewed → merged → released or installed → operating → accepted by a consumer or the operator.

   A gate pass, an opened PR or a sent request is not a delivered outcome.
4. **Requests are not commitments.** Each request is one of: sent, acknowledged by the peer, committed by the peer with a date, or delivered.
5. **No secrets, credentials, personal data or private message bodies.**
6. **About 1,000 to 1,500 words** in the main part. Detail goes in a linked evidence appendix. The file must make sense to an elder who has no repository access.
7. **Compared against the previous checkpoint:** what changed, and what happened to each earlier commitment. Missed dates are explained plainly.
8. **Preparing the checkpoint never stops authorised work** and never starts costly runs just to make the report fresher.

## The common structure

Machine-fillable parts are marked **[auto]**; zeocontrolling fills them from authoritative sources. Parts only the seat can write are marked **[seat]**.

### 0. Header [auto]

| Field | Source |
|---|---|
| Project, seat (canonical name and mail name), host, session | seat register, zeo session registry |
| Active SOWs and their revisions | org records |
| Repository, default branch, main commit | GitHub |
| Evidence cutoff (UTC) | clock at generation |
| Previous checkpoint and its cutoff | this index |
| Publication state of this file (branch, PR or merged) and its commit-pinned URL | GitHub |

### 1. Situation now [seat]

Five plain-language answers, one or two sentences each:
- What are you working on right now?
- What has become usable since the previous checkpoint? If nothing, say so.
- What can the operator, or an agent, actually do with this project today, and through which entry point?
- What is the single largest obstacle?
- What is the next usable deliverable, and when?

### 2. Mandate and governing decisions [seat, with an auto list]

- **[auto]** Operator rulings, Architect rulings and council directions that reference this project since the previous checkpoint, with links.
- **[seat]** Which of them supersede earlier direction, any open conflicts, and each hold and exactly what it prevents.

Proposals are kept separate from decisions received.

### 3. Delivery table [auto rows, seat completes]

| Deliverable | Source / PR and head | Implemented | Tested (executed) | Reviewed | Merged | Installed / deployed | Operating | Accepted by | Next action / owner |
|---|---|---|---|---|---|---|---|---|---|

The auto part fills in, from GitHub, the council register and the deployment readbacks:
- the PRs and their exact heads;
- gate records (HEAD, DIRTY, EXIT, log sha256);
- review verdicts and signatures;
- merge state;
- installed versions.

The seat adds the operating and acceptance columns, with evidence.

### 4. Strongest real workflow [seat]

Trace the furthest path that has actually run, end to end, for this project's main user or agent journey:
- identifiers and timestamps for the steps that ran;
- missing steps marked;
- fixture results kept apart from real-service results.

Projects may add one compact Mermaid diagram, only if it clarifies where things stop.

### 5. Earlier commitments reconciled [auto list, seat explains]

| Commitment (from previous checkpoint or mail) | Due | Outcome | Cause if missed | What changed |
|---|---|---|---|---|

The auto part lists the commitments due since the previous checkpoint, from the commitments register and dated promises in mail.

### 6. Operations [auto where possible] (only for projects that run a service)

Host, service, installed revision, endpoint, persistent store, health, latest consumer use, incidents, backups and restore evidence, and any pending migration or rollback.

### 7. Dependencies, both directions [auto rows, seat completes]

**What this project waits for:**

| Deliverable needed | Owner | Request reference | State (sent / acknowledged / committed / delivered) | Latest response and date | Exact unblock condition | Work possible meanwhile |
|---|---|---|---|---|---|---|

**What others wait for from this project:** the same columns, from the requester's side.

Duplicated responsibilities, missing owners and circular dependencies are named explicitly.

### 8. Next three deliverables [seat]

| # | Outcome for a person or agent | Owner | Dependencies and authority | Acceptance evidence | Estimate (with uncertainty) |
|---|---|---|---|---|---|

Followed by the work recommended to stop, defer or consolidate.

### 9. Decisions needed [seat]

At most three. For each:
- the exact question;
- the recommendation and the main alternative;
- the consequence of waiting;
- what it unblocks;
- who decides: the operator, the council or the Architect.

Settled matters are not reopened without new facts.

### Appendix: evidence [auto index, seat additions]

Links to logs, receipts, PRs and earlier checkpoints.

### Project annex

Each project also has its own question set: the operator's request text for that project, kept in [operator-prompts-v1/](operator-prompts-v1/). The seat answers it inside the sections above, or in a short section 10 when it does not fit. The annex changes only when the operator changes his questions; a new version is filed as `operator-prompts-v2/`.

## Cadence: every two hours, plus on demand

Rewriting twelve full narratives every two hours would cost more than it informs, so the cadence is split:

| Cadence | What | Who |
|---|---|---|
| Every 2 hours | A **delta checkpoint** per project, about one screen: header, the auto sections refreshed (delivery table, commitments due, dependencies, decisions taken) and the seat's five section 1 answers, flagging any change. A seat whose project has not changed answers "no change since <previous cutoff>". | zeocontrolling generates it; the seat supplies section 1 within 20 minutes of being asked |
| On demand, and at least daily | A **full checkpoint** with every section | the seat writes it, zeocontrolling pre-fills the auto parts |
| Every 2 hours | The **index** regenerated: one row per project, latest delta and full checkpoint, cutoff age, a red flag for missed slots | zeocontrolling |

Missed slots are kept visible: an index row shows "missed" until a later checkpoint arrives, and the recovery report does not overwrite the miss.

## What zeocontrolling builds (the assignment)

1. **The format as data:** this structure as a template, plus one annex file per project from `operator-prompts-v1/`.
2. **The collector for [auto] sections:**
   - GitHub: PRs, heads, merges and statuses;
   - the council register and the signatures;
   - the commitments register;
   - installed versions, where readbacks exist;
   - org records: SOWs and rulings;
   - Messenger metadata: requests and responses, never message bodies.
3. **The seat request:** at each slot, one mail per project seat asking for the section 1 answers, or the full checkpoint when one is due, with a 20-minute window.
4. **Publication:**
   - each checkpoint as Markdown in the org records repository, under `projects/zero-employee/council-checkpoints/<project>/`, named `<project>-checkpoint-<YYYYMMDD>T<HHMM>Z.md` (delta) or `<project>-full-checkpoint-<YYYYMMDD>T<HHMM>Z.md` (full);
   - through the records carrier route, commit-pinned;
   - each new file is a new name, and nothing is overwritten.
5. **The index:** `projects/zero-employee/council-checkpoints/INDEX.md`, a fixed-name index regenerated every two hours.
6. **The schedule:** a zeo-rt schedule entry every two hours, with missed-run detection.
7. **The feed for zeoapp:** the index and each checkpoint also as JSON (the same fields), so zeoapp renders them as the cockpit's council view; Markdown stays the record.

zeoapp builds the council view as soon as its private web address exists. It reads the JSON feed, shows the index with ages and flags, and opens each checkpoint.
