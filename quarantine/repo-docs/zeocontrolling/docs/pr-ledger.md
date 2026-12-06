# zeoctl pr-ledger: the observed open-PR ledger

sow: zeocontrolling-SOW-01 (charter amendment of 2026-10-23: "The PR ledger is assembled by zeocontrolling from observed GitHub events in its own snapshot directory plus each owner's own append-only event file in that owner's directory, read-only to zeocontrolling; no seat writes another's events; the ledger records approval and is never the authority on it.")

## What it does

`zeoctl pr-ledger observe --repos FILE --dir DIR [--now RFC3339] [--concurrency 1-12] [--owner-cache-ttl 30m]`

FILE lists `OWNER/REPO` entries and `@OWNER` entries. `@OWNER` expands, on every run, to the owner's non-archived repositories (`gh repo list`), so a new repository is covered without editing the list; the observation records each repository's last push time. An explicit `OWNER/REPO` entry that GitHub reports as archived (read-only) is not read: its open PRs cannot be closed and need nothing, so it is in no count and the report names it once (`repos_archived`); a failed archived lookup reads the repository as usual (Architect, 26 Oct). `!OWNER/REPO` excludes a repository (for example one ruled out of scope). An owner that cannot be listed (or whose list reaches the 1000 limit) is a named coverage gap, exit 20.

Reads the open PRs of each `OWNER/REPO` in FILE through `gh pr list` (read-only), compares them with the newest observation in DIR, appends the changes to `DIR/ledger.jsonl`, and writes `DIR/observed-<stamp>.json` and `DIR/report-<stamp>.md`. DIR is the only place written. Observations are immutable (a second run at the same stamp is refused).

## Speed (30 Oct 2026, Architect ruling after the measurement of 07:35Z)

A run read each repository with one `gh pr list` call, one after another (174 repositories, about 85 s, 90 % of the run), and listed every `@OWNER` again each time (about 8 s). Now:

- Up to `--concurrency` repositories are read at the same time (default 8, at most 12). The observation is assembled in the order of the repository list, so it is the same at any value: only the time changes.
- Each `@OWNER`'s repository list is kept in `DIR/owner-lists.json` for `--owner-cache-ttl` (default 30 minutes; 0 = list on every run). Only a good listing is kept: a listing that failed or reached the 1000 limit is never cached and stays a named gap. A list served from the cache is named in the observation (`owners_cached`) and in the report, and `repo_pushed` for those repositories can be as old as the cache. Every repository's open PRs are still read from GitHub in every run. An absent, unreadable or corrupt cache file is an empty cache, never an error; a cache that cannot be written costs only the next run's listing. The cache is the one mutable file of the ledger directory: a refreshed listing, a newly added owner and a rebuilt corrupt file replace it atomically, under the directory lock; the observation, the report and the ledger files stay write-once (an existing one is refused).

## Events (observed, not authoritative)

`first_seen_open`, `no_longer_open` (outcome is always `unknown`: this source cannot tell merged from closed), `head_moved`, `state_changed` (`merge_state`, `council_check`, `draft`). Rows hold repo, PR number, time, source and the changed values. No title, body or other PR content is stored.

Intake, verdict, signed, merged and hold events come from the owners' own append-only files, read-only, in a later change; nothing here writes another seat's events.

## Commit order and recovery
Per run, under `DIR/.lock` (created exclusively; a leftover lock is reported and never removed automatically): (1) append the events whose `id` is not already in the ledger, (2) write `observed-<stamp>.json` atomically (this is the commit point that advances the baseline), (3) write the report. An event's `id` hashes the baseline observation and the event content, not the new observation's time, so a run that failed after step 1 is simply rerun and appends each event exactly once. A ledger whose last line is incomplete (a crash mid-append) is completed with a newline; the incomplete line is ignored when reading ids.

Note on recovery: after a crash the rerun's observation can differ from the first attempt's, so for one baseline the ledger can hold events from both attempts (for example a head moved X to Y from the first attempt and X to Z from the second). Nothing is lost or duplicated; the later observation is the baseline. Any other writer of `ledger.jsonl` (for example the Council's intake and verdict appends) must take the same `DIR/.lock`.

## Rules the tests pin

- A repository whose list hits the page limit (1000) is named as capped, exit 20, and an absent PR there is never reported as no longer open.
- A repository that cannot be read is a coverage gap in the report and exit code 20. Its PRs are never reported as `no_longer_open`, and a PR in a repository that was not read in the previous observation is never reported gone.
- The `council/approve` column is that status check only. `none` is not "not reviewed".
- Empty merge state is `UNKNOWN`, never a pass.
- Idle is whole days (floor); the report lists idle >= 3 days. Throughput, cycle time, Little's-law wait and cost per merged PR are printed as UNKNOWN until owners' events and a session id per PR exist.

## Exit codes

0 all repositories read; 1 error (nothing complete was written); 2 usage; 20 some repositories not read (report and ledger written, gap named).

## Not done here

No send, no escalation, no schedule: escalation messages are sent by the seat, and recurring execution is a Runtime schedule entry (not yet bound). It needs only `gh` with a read-only login.

## Seat overview (stacked on this PR)

`zeoctl seats overview --dir DIR --ledger-dir LEDGER [--json] [--now T]`: one row per seat in `zmsg seats` with ONE state (UNKNOWN, BLOCKED, DRIFTING, PROGRESSING, DORMANT, IDLE-BY-DESIGN), exceptions first, computed from GitHub work and this ledger's newest observation, never from the seat's own report. See `docs/seat-overview.md`.

## PRs that left the open list: `pr-ledger closed`

`zeoctl pr-ledger closed --dir DIR --since RFC3339 [--now RFC3339]` takes the PRs whose last ledger event at or after `--since` is `no_longer_open`, asks GitHub once for each one's state (`gh pr view`, read-only) and writes `DIR/closed-<stamp>.json`: repo, number, the time the ledger saw it leave, `MERGED` / `CLOSED` (closed unmerged) / `OPEN` (reopened) or `unknown: <why>`, the closing time, the branch name and the URL (no title or body). A PR closed before `--since` is dropped. A PR opened and closed between two observations never entered the ledger and is not listed. An existing file is never overwritten.

`council index --closed-prs FILE [--dispositions FILE]` renders the table of PRs closed unmerged with exactly one disposition each: **superseded** (the owner's link to a successor; whether the successor merged is not verified here), **cancelled** (who decided) or **owed** (owner and next execution step). The dispositions file is a TSV: repo, PR number, kind, detail, declared by, message id, date (RFC3339); the last line for a PR wins; a superseded line needs a link, the others need their detail. A PR with no line is **owed, owner unconfirmed**. A retained branch is preservation, not continuation. The outcome table's last row is "No abandoned changes and bounded active work" (the measured open-PR figures plus the closed-unmerged counts); without `--closed-prs` the closed-unmerged part says it was not read (unknown, not none).

Under the closed-unmerged table the index adds **Owed PRs by owner**: the PRs whose disposition is *owed*, grouped by the seat that declared it (sorted), each with that owner's next step in the owner's own wording, then the PRs with no declaration (*owner unconfirmed*). It is produced by the generator from the same table (Architect, 26 Oct 15:27Z), is a list to chase and not a verdict, and is absent when nothing is owed.
