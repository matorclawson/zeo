# Seat launch scripts: everything the advisers wrote, for the refactor

**Created:** 2026-09-27 · **Status:** handover, for reference. The owner of the refactor is inside ZEO (ZEO-RT's launcher repair, R-42d.4). The advisers don't maintain these. (Copied unchanged into the r51 bundle on 2026-10-08. Some files it names are not in that bundle; see r51 §6 for what is.)

## 1. The launchers (these start one Claude session)

| File | Host | What it does | Status |
|---|---|---|---|
| `zclaude-matormini-v2.sh` | matormini, `rodbot` | `zclaude <name> <dir> [gh-seat] [claude args]`:<ul><li>checks ZeoWork is mounted;</li><li>refuses a second Claude in the same folder (`pgrep -x claude` plus cwd);</li><li>sets `TMPDIR` to `/Volumes/ZeoWork/tmp/claude-<name>`;</li><li>sets `GH_CONFIG_DIR=~/.config/gh-<seat>` when a seat is given;</li><li>then runs `exec claude`.</li></ul> | This is the adviser's copy. **The live file is `/Volumes/ZeoWork/bin/zclaude`; take that one** (see §4). |
| `zclaude-mbp-v2.sh` | MacBook | `zclaude <stream> <checkout> <seat> [args]`:<ul><li>refuses a non-git folder;</li><li>takes a pidfile lock per stream;</li><li>temp dir `~/zeo/tmp/<stream>`;</li><li>`GH_CONFIG_DIR=~/.config/zeo-seats/<seat>`;</li><li>`claude --permission-mode auto`.</li></ul> | In use by POMAR |
| `zclaude-mbp-v1.sh` | MacBook | The same as v2, without the pass-through arguments or auto mode | Superseded by v2 |

## 2. Per-stream "up" scripts (they provision a stream, then start it)

| File | What it does | Status |
|---|---|---|
| `profrod-up-v2.sh` | Ten steps:<ol><li>checks the host;</li><li>reads the repos from their remotes;</li><li>checks push access;</li><li>fetches;</li><li>creates worktrees;</li><li>writes the charter and boot prompt into `/Volumes/ZeoWork/tmp/<stream>/inbox` (hash-checked);</li><li>writes `CLAUDE.local.md`;</li><li>starts the session.</li></ol> | The best worked example of a full stream start |
| `profrod-up-v1.sh` | The first try. It has the `TMUX_SEAT=master` vs `SEAT=matorclawson` split | Superseded |
| `zeoapp-up-v1.sh` | The same pattern for ZEOAPP (pane seat `master`, account `matorclawson`) | Used once |
| `profrod-up-template.sh`, `profrod-up-v2-template.sh`, `zeoapp-up-template.sh` | The templates those were generated from | Reference |
| `matormini-launch-probe-v1.sh` | A read-only probe of how streams launch on matormini: pane seat, zclaude usage, seat folders, the old Python seat checker | Useful as a pre-flight |

## 3. Scripts that start or steer the six seats in tmux

| File | What it does | Status |
|---|---|---|
| `zeo-seats-up-v3.sh` | Its commands:<ul><li>`up`: one tmux session per seat, sets `@zeo_seat`, respawns the pane, types the zclaude line with `--continue`;</li><li>`say`: types a message into panes running Claude, including native builds;</li><li>`list`.</li></ul> | **It has the known bug:** it set `@zeo_seat` to the gh-seat name (`matorclawson`) instead of the pane seat (`master`) |
| `zeo-seats-up-v1.sh`, `zeo-seats-up-v2.sh` | Earlier versions | Superseded |
| `zeo-seats-v1.sh` | `pause`, `resume`, `attach` for seats in `zeodev` on the MacBook | Never used |
| `zeo-seats-v4.sh`, `zeo-seats-v5.sh`, `zeo-collect-v1.sh` | Reseat, tell and collect automation | **Retired by their author (r33). Reference only: they show what goes wrong.** |

## 4. Not in this bundle: held on matormini, never by the advisers

Copy these from matormini before refactoring. They are the real sources of seat identity:

- **`/Volumes/ZeoWork/bin/zclaude`:** the live launcher. Compare its sha256 with `zclaude-matormini-v2.sh` here.
- **The zsh pane hook in `~/.zshrc`,** which reads `@zeo_seat` and prints "Seat verified: master -> matorclawson".
- **`zeo seat use` / `zeo seat pane-env`,** in the `zeo` binary (zero-employee repo).
- **`~/.local/bin/zeo-tmux-seats.py`,** the old Python seat checker that R-35 retires.
- **`~/.config/zeo-tmux-seats/ssh-<seat>.conf`** and **`~/.config/gh-<seat>/`:** folder names only. Never copy their contents.

## 5. Lessons the Codex version should keep

These were each paid for today.

1. **One source of identity.** The pane seat, and later the runtime's binding, decides both git's SSH and the GitHub CLI. The launcher must not be able to override it. `zclaude`'s gh-seat argument did, which is how `master` and `matorclawson` came to look different.
2. **Identify the agent's process by its resolved executable and working folder, never by its name.**
   - Claude's native build shows as `2.1.283` in tmux.
   - `pgrep -x` on macOS matches the name it was started with.
   - A session started any other way is invisible to a name check.
3. **Resume by explicit session id,** and verify that it's the intended conversation before sending it anything. `--continue` picks the newest conversation in the folder.
4. **An old success must never certify a new process.** Record the attempt, process and session, and check again on every restart.
5. **The environment is inherited at start.** Git restrictions set in a pane apply to everything started there until that program restarts.
6. **Temp files stay off the internal disk** (ZeoWork). **No script prints or copies a credential.**
7. **Codex specifics to verify before building,** from the Codex CLI's own documentation, not from this note:
   - where it stores sessions, and how resuming by id works;
   - what its process is called when running;
   - how it picks up GitHub credentials;
   - its equivalent of `--permission-mode`.
