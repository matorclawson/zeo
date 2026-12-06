# `zeo survey`

The read-only overview of open pull requests, with a stored history. Contract:
zeoarchitect SOW-05 sections 12 and 13 (zeo-cli/v1), REQUIREMENT-zeo-pr-survey-v2
and the event vocabulary of ZEOARCHITECT SOW-06 (`zeo.pr-event/v1`). Owner:
zeo-rt (SOW-655).

```
zeo survey [--repo OWNER/REPO] [--actor WHO] [--stale DURATION] [--since DURATION]
           [--council-config PATH] [--merger-config PATH] [--config PATH] [--store PATH] [--json]
```

- It reads GitHub through `gh api` GET calls only, and writes only its own store.
- `--actor` takes `author`, `council`, `architect`, `operator`, `merger` or a seat prefix of a served repository; any other value is exit 2 and the error lists the current values.
- `--stale` and `--since` take a Go duration (`48h`; `2d` is exit 2).
- Exit 0: every repository was read. 6: one could not be (the document is still printed, with `readable: false` and `error`). 2: usage. 3: a store written by a newer zeo (`store_newer`).
- Text mode ends with `RESULT zeo survey ok repos=N open=N ready=N blocked=N stale=N operator=N` on stdout. With `--json` the line is the last line of stderr (`failed ... unreadable=N` at exit 6).

## The served set (the coverage view)

Nothing is hard-coded. The served repositories, the seat prefixes and the lane come from the two installed configs, both read-only:

| Source | Default path | Fields read |
|---|---|---|
| the council | `/usr/local/etc/zeocouncil/config-v1.json` | `seats` (repository to prefixes), `approver_user_id` |
| the merger | `/Library/Application Support/zeomerger/config.json` | `repos` (with ids), `interim.seats`, `interim.fork_owner`, `approver_user_id`, `approval_context`, `merger_user_id` |

Only those fields are decoded and kept. The **union** is the set; each repository carries `served_by`: `merger`, `council` or `both`. A repository the merger serves has the `automatic` lane, any other the `manual` one. A repository that only one of them lists is exactly the coverage gap the operator needs to see.

The optional survey config (`--config`, else `$ZEO_SURVEY_CONFIG`, else `~/.config/zeo/survey.json`; unknown fields refused; a missing file is fine) holds only what neither installed config does: `stale_after` (default `48h`), `fork_owner` (only if the merger has no `interim`) and `required_checks` (repository to check names; an absent one reads `missing`).

## The council's verdict

The route is the public projection of the council's register: the `council/approve` commit status its lane posts with each register event (`GET /repos/{repo}/commits/{head}/statuses`). Only a status whose creator is the approver App's user counts; a `success` status's description is the receipt `apr1-<repo_id>-<pr>-<head>`, which must name this PR and this head; a `failure` starting `withdrawn:` is terminal for the head. A verdict at an older head is void (`approved_at_older_head`). The status is current, or at most one Reconcile (5 min) behind the register. In the interim phase a ready row already carries both voices. A status that cannot be read reads `unknown`, never `none`.

## Store

`$ZEO_STATE_DIR/zeo/survey.db` (default `~/.local/state/zeo/survey.db`; directory 0700, file 0600; WAL; foreign keys on; 5 s busy timeout). `run`, `run_repo`, `observation` and `event` refuse UPDATE and DELETE by trigger; those triggers guard against a stray statement, not against a writer who drops them. Migrations are numbered, embedded, checked by sha256 on every open, run in one transaction, and preceded by a `VACUUM INTO` backup (the last three are kept). A store newer than the binary is refused. The file opens read-only in DuckDB's SQLite reader or `sqlite3`.

A repository that cannot be read is a `run_repo` row and one `observer_gap` event when the gap begins. It never means "no PRs", and no PR is called closed because of it.

## Not in v1

The merger snapshot (`blocked` and the merger's decision code), `changes_requested` (no REQUEST_CHANGES is registered anywhere yet), the controlling views, and the council's `GET /v1/register` (offered for later).

## Rules the review fixed (zeocouncil, PR 255)

- **A failed council read is not a change.** The PR keeps the council state of the last pass (an approval for an older head if the head moved) and the run is `partial`: exit 6, `RESULT ... failed ... register_errors=N`. It writes no `approved` or `ready` event twice.
- **`sow:`** is taken from the PR body (at a line start, or after a sentence's end; "not a sow: x" is prose), else a SOW number in the branch name (`zeoarchitect/sow-03-x` is `ZEOARCHITECT SOW-03`), else `unattributed`, which is `rejected_at_intake` (`no_sow`).
- **A draft is never READY.** It waits on its author with blocking rule `draft`, stays out of the ready count, and is never stale.
- **The receipt is exact:** `apr1-<repo_id>-<pr>-<40 hex head>`; a failure status is a withdrawal only if its description begins `withdrawn: `. Statuses are read across pages (at most 1000 per head, else an error).
- **The council's own context is not a check.** A status named `council/approve` never becomes `check_failed`, whoever created it.
- **History is keyed by the repository's id,** so a rename keeps a PR's baseline and events. A PR whose end cannot be read stays in the baseline until it can be.
- **The installed configs are checked:** the council config must be version 1 with seats, the merger config must name repos, and the two approver ids must agree; the merger's fork owner wins over the overlay's.
- The second stale reminder goes to the Architect, the first to the next actor (`details.notify`).
- **Retention:** v1 writes every open PR on every pass and prunes nothing (about 45 rows a pass on 24 repositories). A retention rule is a later migration, because the tables are append-only by design.

## `--publish DIR` (repeatable): the binary writes its own results

```
zeo survey --publish /Users/me/.local/state/zeoarchitect-survey --publish /Volumes/ZeoWork/zeoarchitect/survey
```

Each DIR gets `latest.txt`, `latest.json`, `latest.status` and `history/survey-<UTC>.{txt,json,status}`, written by the binary (no shell) through a temporary file and an atomic rename. The text and the JSON come from the same pass. History older than 48 hours is pruned; only regular files named `survey-<UTC>.txt|json|status` are removed.

`latest.status` is one line: `text_exit=N json_exit=N at=<UTC> source=zeo-survey-publish`, with `publish_failed=<dir (reason)>` when another target could not be written. A DIR must be absolute; a missing parent (an unmounted volume) is not created; a symbolic link at DIR or `history/` is refused. A target that cannot be written never stops the others, and the command fails (exit 1) only when none could be; otherwise its exit is the survey's. Use the home directory first and a protected volume second, so the home copy stays authoritative when the volume is absent.

Notes on `--publish` (zeocouncil and zeo-rt review of PR 259):
- **Every written target names every failure.** The data files of every target are written first, then the statuses, repeated until no further target drops out, so `publish_failed=` in each written target's status lists all failures (a missing volume, a data write that failed, a status write that failed), whatever order the targets were given in. A prune that fails is listed too, and does not drop the target.
- **Symbolic links:** only `DIR` and `DIR/history` are checked and refused. A link in an *intermediate* component above `DIR` (for example `/tmp`, which is a link on macOS) is followed; choose a path you control.
- **Permissions:** directories it creates are 0755 and files 0644, readable by any local user. A survey holds PR titles, numbers, heads and states of repositories the org serves, which the org treats as non-secret.
