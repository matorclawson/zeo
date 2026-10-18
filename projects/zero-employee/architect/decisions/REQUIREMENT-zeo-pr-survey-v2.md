**Created:** 2026-10-15 · **Last-updated:** 2026-10-15 · **Status:** ACTIVE · **Supersedes:** REQUIREMENT-zeo-pr-survey-v1.md (it adds history and controlling; everything in v1 still holds unless changed here)

# REQUIREMENT v2: `zeo survey`, with stored history and controlling

## The operator's words (2026-10-15, about 19:30Z, verbatim)
> "ideally, we store that too in sqlite or duckdb or similar. We want zeo to adopt ideas of german controlling and kostenstellenrechnung and this means that we must keep record of historics and understand what is happening, and this means storing things, also this way we can work with differences "hours since last merge" etc"

This builds on his controlling rulings of 2026-10-13: Kostenstelle = the seat, Kostenträger = the SOW or delivery, Soll-Ist, Restaufwand, Abweichung codes, and "everything must be attributable to a kostentraeger".

## What changes from v1: the split
- **zeomerger** stays minimal, with no new dependency. It's the security-critical component that merges.
  - It gains only `zeomerger survey --json`: a read-only snapshot of every open PR and its own decision code. It writes nothing.
- **`zeo`** (zero-employee) owns the history. `zeo survey`:
  - calls the merger's snapshot (plus GitHub reads for the manual-lane repositories);
  - **records it in zeo's controlling store**;
  - prints the current view with the deltas.
- **The store is SQLite,** through `modernc.org/sqlite v1.57.0`. That's already in zeo's go.sum (and in zeomessenger's and zeoarchitect's), so it adds no new dependency: pure Go, no cgo.
  - DuckDB is not a dependency. Anyone can analyse the file later with DuckDB's SQLite reader.
- **One file per host,** under zeo's state directory, append-only for observations, with schema migrations declared, per zeo-cli/v1.

## What is stored (append-only)
**`observation`:** one row per PR per survey run:
- observed_at, repo, number, head, base_behind;
- state, draft;
- each required check's state, including "missing";
- the council verdict (at this head, at an older head, changes requested, none) and the register row;
- the merger decision code and reason;
- mergeable_state, the merge lane;
- next_actor, author_seat;
- **kostentraeger:** the `sow:` reference, from the PR body or the branch. "unattributed" is a finding, not a blank.

**`event`:** derived from the differences between runs:
- opened, head_moved, approved, approval_stale, check_missing, check_failed;
- ready, merged (by whom: merger or hand), closed;
- reopened, actor_changed.

**`run`:** each survey run itself (when, which repositories, unreadable ones, its duration). A gap in the runs is visible, never silently filled.

## The controlling views (computed from the store, not invented)
| Measure | Meaning |
|---|---|
| Hours since last merge | per repository and org-wide (his example) |
| Durchlaufzeit (lead time) | opened to merged, per repository and per seat |
| Liegezeit (waiting time) | hours a PR spent waiting on each next actor (author, council, architect, operator), charged to that actor's Kostenstelle |
| Approved-to-merged lag | the merger's own latency; should be minutes |
| Nacharbeit (rework) | the head moved after approval, or a merge against changes requested; charged to the causer, with a reason code |
| Bestand (stock) | open PRs per repository, per day, ageing in buckets (under 1 day, 1-3, 3-7, over 7) |
| Soll-Ist | if a SOW declares a target date or Restaufwand, compare it with the actual merge |
| Abweichung | every variance with a code (INTERRUPTED, REWORK, BLOCKED_CHECK, BASE_MOVED, UNATTRIBUTED, ...); a variance without a code is itself flagged |

**Verbs:**
- `zeo survey` shows now, plus the deltas since the last run.
- `zeo survey --since 24h` shows the events.
- `zeo survey --controlling [--by seat|repo|sow]` shows the table above.
- All of them take `--json`.

**The existing zeo 0.13 controlling flags** (`--soll-ist`, `--restaufwand`, `--progress`, `--waste`, `--kosten`) read the same store where they overlap, so there is no second source of truth.

**Guardrails, from 2026-10-13:**
- no token or speed targets on a seat;
- a self-correction is never waste;
- an interruption's cost goes to its sender.

## Who and order
1. **zeo-ledger:** the merger's P1 base-check fix, then `zeomerger survey --json`, read-only.
2. **The owner of zeo (zero-employee):** `zeo survey` with the store and the views, built on zeo-cli/v1 (zeoarchitect SOW-05) for the grammar and the migrations. zeoarchitect names the seat; zeo-rt and zeoarchitect already hold the controlling design (DESIGN-controlling-for-seats-v1-2026-10-13.md).
3. **The council** reviews both. They install through the product's own update path.
4. **Then the Architect's ticks** run `zeo survey --json`, and zeoapp shows the view to the operator.

## Done means
v1's list, plus:
- the store survives being run twice;
- the event derivation is tested on recorded fixtures: a head moving after approval, a merge by the merger and one by hand, a missing check, a gap in the runs;
- "hours since last merge" matches a hand computation from GitHub on 3 repositories;
- the file opens read-only in DuckDB's SQLite reader, as a check, not a dependency.
