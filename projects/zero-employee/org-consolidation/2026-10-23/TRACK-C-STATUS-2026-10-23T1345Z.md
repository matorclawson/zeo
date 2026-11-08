**Created:** 2026-10-23 · **Last-updated:** 2026-10-23 · **Status:** ACTIVE (execution status) · **Plan:** ORG-CONSOLIDATION-PLAN-v3-2026-10-23.md · **Rules:** DECISION-operator-2026-10-23-track-c-execution-clarifications-v1.md

# Track C execution status, 2026-10-23 at about 13:45Z

States are kept distinct:
- **requested**: asked of an owner;
- **implemented**: done in the system;
- **verified in use**: shown working by a real use, not a self-report alone.

## Completed

| Item | State | Evidence |
|---|---|---|
| Inventory of all 49 sessions (now 47 after closures, plus 2 portals) | verified | `session-inventory-2026-10-23.md` (read-only scan, 12:19 to 12:25Z) |
| The empty shell `93` on zeo2 closed | implemented and verified | its pane held only zsh and gitstatusd; `tmux -L zeo2 ls` no longer lists it |
| `keychain-unlock` closed; `keychain-unlock2` renamed `util-keychain` | implemented and verified | both were idle shells with no child process; `util-keychain` is listed |
| Dead tmux sockets `attach` and `zmsgprobe` removed | implemented and verified | neither had a server; only `default` and `zeo2` remain under /private/tmp/tmux-501 |
| ENG-UK portals `pomar-maintainer@eng-uk` and `pomar-contributor@eng-uk` on matormini zeo2 | **implemented, not yet verified in use** | each runs a loop: press Enter, then ssh to rodbot@100.125.183.112 and attach to the EXISTING session; it starts no agent. To leave: Ctrl-b Ctrl-b d (nested tmux) |
| The nine seats with an unverified ZeoWork start folder | **verified** (each ran its own check through its normal wake path, 13:25 to 13:28Z) | dt-animated-comics, dt-comic-slides, dt-hud, dt-library, dt-proofreader, pomar-guest, zeo-rt-pr, zeoconnect-integrations, zeoconnect-ui: all reported OK for repo access, worktree, relative path and an authorized write |
| Uncommitted work preserved | **verified** by each owner; one confirmation pending | zeo-rt-pr (`stash -u`, labelled); dt-animated-comics (six worktrees); profrod-site-design (stash of 14 staged files; asked to confirm that untracked and ignored files were captured) |
| dt-creator-SOW-01 and dt-fetch-SOW-01 issued | implemented | zeo-rt-ledger (13:33Z), documentary review ADEQUATE |
| Operator decisions D1 to D9 and the clarifications recorded | implemented | the DECISION files in this folder |

## Sessions still unhealthy or duplicated

| Session | Problem | Owner | Next action |
|---|---|---|---|
| zbs (zeo2 copy, pid 71702) and zbs (default copy, pid 48341) | Two writers on one forked conversation; the zeo2 copy also runs a second wake loop and is signed in to another organization | Architect (recovery), dt-broadcastingstudio-maintainer | Contained snapshot, branch reconciliation and recovery artifact in progress (`zbs-recovery-20261023/`); then a handover to 48341, its acknowledgment, and retirement of 71702 |
| util-zbs-recwatch, util-zbs-studio (still named zbs-recwatch and zbs-studio) | Their log files on ZeoWork give Input/output errors since the remount | dt-broadcastingstudio-maintainer (PARKED) | Restart by the owner when zbs resumes; not touched |
| pomar-cc | the oldest Claude client (2.1.280) | pomar-cc | Update at its next committed pause |
| Most Claude seats | show "Restart to update" | each seat | Not unhealthy; update at a committed pause, one at a time |

## Names and access paths that actually changed

- **Changed (implemented):** `keychain-unlock2` is now `util-keychain`; `93` and `keychain-unlock` were removed; the portals `pomar-maintainer@eng-uk` and `pomar-contributor@eng-uk` were added; the dead sockets were removed.
- **Not changed yet:** every seat session name, mailbox id and waker-map entry is as before. Seats use their new display names in status lines only (for example dt-fetch-maintainer, with "mail: zeofetch").

## Blocked, or waiting, with owners

| Item | Owner | Kind | Next checkpoint |
|---|---|---|---|
| Messenger -02 shadow (PR 82) | zeomessenger, then the council | sequencing: one rebased head with a head-bound log, and the installer mutants ALL KILLED | the rebased head |
| Identity from the registry and aliases (M1, M2) | zeomessenger | **under test**: technical dependency on PR 82, or only the maintainer's priority? A contribution by zeo-rt-seats has been offered | zeomessenger's one-line answer |
| Registry schema, first file, validator and generated preview (no apply) | zeo-rt-seats | requested 13:39Z | its PR and the validator output |
| Tmux renames of seats | Architect | **blocked technically**: the Codex waker addresses seats by tmux session name, and 15 seats take their mail identity from it, so this waits on M1 to M3 plus the validator | after M1 to M3 |
| Default-socket seats into zeo2 (profrod, zeocore, the Architect) | each seat | after the renames; each at a committed pause by a verified resume | after the renames |
| zbs reconciliation and retirement | Architect | in progress | the recovery report, then the handover acknowledgment |
| Agenda, Scheduler, Runtime and Controlling boundary table | zeoagenda-maintainer (coordinating) | requested 13:19Z, due about 14:20Z | the joint reply |
| Mail-outage account (unavailable, delayed or lost) | zeomessenger | requested, after PR 82 | its reply |
| dt-fetch compatibility layer and runbook | zeofetch | requested; SOW issued | its PR |
| dt-creator rename | zeocreator | runbook ready. **Operator step later:** add the PyPI and TestPyPI trusted publisher for zeroemployeeorg/dt-creator (publish.yml, environments pypi and testpypi) | brought to him with the zeocore targets.py:51 PR |
| Reviewer independence fields (author and reviewer actor plus session) | council, zeoreviewer | requested 13:39Z | their next verdict |
