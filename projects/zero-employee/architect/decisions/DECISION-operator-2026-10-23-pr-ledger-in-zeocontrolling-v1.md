**Created:** 2026-10-23 · **Last-updated:** 2026-10-23 · **Status:** ACTIVE · **Owner:** zeocontrolling (the ledger and its reports) · **Recorded by:** the Architect

# Operator decision, 2026-10-23 about 22:35 UTC: every PR goes into one ledger, kept by zeocontrolling, which measures velocity and cost

## The operator's words
> "the priority is why we have dozens of open prs and they are neglected, we need here a mechanism where, whenever a seat opens a pr, it must add this to a ledger, and we keep track of this ledger in zeocontrolling, this way, we know if it was forgotten by the council to be reviewed or whatever was the reason, part of zeocontrolling is assessing what is our velocity and the cost that we are incurring, and this is so important"

## What we found
At 22:18 UTC there were 113 open PRs in 27 repositories:
- 67 were idle for 3 to 6 days.
- 58 had no council verdict.
- 7 were approved but not merged, because they change workflow files.
- 9 were community submissions that had waited 25 to 38 days.

No one owned the list. Seats open PRs with their own tools, so there is no single place where a PR is noticed.

## Decided

### 1. One PR ledger
An append-only event log. Each entry records:
- repository, PR number, head commit, author seat and session;
- an event and the time it happened.

The events are:
- opened
- review requested (with the head and the gate receipt)
- council intake
- verdict (approve or changes)
- signed
- merged, or merger hold (with the reason code)
- closed (with the reason)
- head moved
- escalated

The ledger is the single place that answers "where is this PR, and who holds it".

### 2. Writing to the ledger is mechanical, not a promise
- **Preventive control.** Opening a PR goes through one supported verb, `zeo pr open`. It opens the PR and appends the "opened" entry together, so a PR without an entry cannot be created that way. Each owner also appends their own event:
  - the council appends intake and verdict;
  - the Architect's signer appends signed;
  - the merger appends merged or hold, with its fixed reason code;
  - the author appends review requested and closed.
- **Detective control.** zeocontrolling reconciles the ledger against GitHub at least every 2 hours. A PR found on GitHub with no "opened" entry is flagged UNREGISTERED, backfilled, and charged to the seat that opened it. Until the verb exists, reconciliation is the only control.

### 3. zeocontrolling owns the ledger and reports from it
- **Where each PR is held.** The current holder of every open PR (author, council, signer, merger, operator) and how long it has held it. That is the stage age, the answer to "forgotten by the council, or something else".
- **Velocity:**
  - throughput: PRs merged per day, per seat and overall;
  - WIP, open PRs per seat and overall;
  - cycle time per stage: open to review request, request to verdict, verdict to signature, signature to merge;
  - Little's law, wait = WIP / throughput, shown as a trend.
- **Cost per merged PR.** The cost centre is the seat; the cost object is the PR and its mandate. Measured where available:
  - session tokens;
  - gate CPU minutes and host;
  - review time;
  - operator minutes;
  - rework, meaning heads moved after a verdict, charged to whoever caused it.
- **Escalations:**
  - a stage held more than 24 hours goes to its holder;
  - more than 72 hours goes to the Architect;
  - an approved, CLEAN PR not merged within one merger interval goes to the Architect at once.
- **One page for the operator,** filed in the org and refreshed by a Runtime schedule entry. It is a read-only view; zeocontrolling never edits, approves, merges or closes another seat's PR.

## Owners and times

| Part | Owner | When |
|---|---|---|
| Ledger schema, store (durable, off the seat host), reconciliation, reports | zeocontrolling | schema and the first ledger, backfilled from tonight's inventory and the seats' disposition tables: 23:45 UTC tonight; the supported command with tests as a PR: by 06:00 UTC 24 Oct |
| `zeo pr open` verb, which opens the PR and appends "opened" | zeo-rt (Runtime, the seat front door) | design reply by 23:30 UTC; PR by 12:00 UTC 24 Oct |
| Intake and verdict events | zeocouncil | appended by hand from tonight; built into the lane by 12:00 UTC 24 Oct |
| Signed events | the Architect (signer) | from tonight |
| Merged and hold events, with reason codes | zeo-ledger (merger observation file, PR 17) | with the merger release tonight |
| The 2-hourly schedule entry | zeo-rt-sched | by 23:30 UTC |
| Escalation rights | zeocontrolling, under its charter amendment of 22:2x UTC | in force |

## Must never
- No PR content, secret or private data in the ledger: identifiers, times, digests and reason codes only.
- No seat writes another seat's events.
- The ledger never replaces GitHub or the council register as the authority on approval. It records them.
