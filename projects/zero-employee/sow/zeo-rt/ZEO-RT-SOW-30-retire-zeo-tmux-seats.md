---
sow: zeo-rt
rev: ad
n: 30
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-24
updated: 2026-09-24
supersedes: ac
requested_by: "operator 2026-09-24: after re-pin 2, file a finding and plan to retire ~/.local/bin/zeo-tmux-seats.py. It's Python, from the old four-panes-per-seat setup, and it switched off git in ZEO-LEDGER's new pane (fail-closed, ZEO_TMUX_SEAT=inactive). Seat identity should come from zclaude alone, in Go"
status: FINDING
lifecycle: DESIGN-MEMO
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-zeo-rt
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee-r34b-storage-20260924
branch: records/zeo-rt
last_host: matormini
last_head_sow_repo: 358705d3
last_head_work_repo: 29c3426d
issue_first: true
next_three_acts:
  - "ZEO-RT: a zero-employee PR that makes zclaude a Go command in the zeo binary (step 1 below), through the gate and qualification"
  - "operator: relaunch each stream through it, then remove the ~/.zshrc block (ZEO-RT gives the exact lines); ZEO-RT archives the script and its config (moved, never deleted)"
  - "interim, operator's call: `tmux set-option -p -t %1 @zeo_seat master` gives ZEO-LEDGER's pane an identity until then, as ZBS's pane already has"
ledger:
  - claim: tmux-seats-mechanism-and-effect
    state: FINDING
    commit: 358705d3
    check: "evidence/zeo-rt/ZEO-RT-SOW-30/inventory.txt: ~/.zshrc:81-84 sources activate.zsh and git-author-env-v1.zsh in every zsh. In a tmux pane, activate.zsh first fails closed (GH_TOKEN=zeo-seat-disabled, GIT_SSH_COMMAND=/usr/bin/false, GIT_ALLOW_PROTOCOL=file, ZEO_TMUX_SEAT=inactive), then runs pyenv Python 3.14 zeo-tmux-seats.py shell-env. That reads the pane option @zeo_seat and verifies the seat's account live (gh api user, ssh -T) on every shell start. Panes now: zbs %2 @zeo_seat=master (works); zeo-ledger %1 none (git transport off, as ZEO-LEDGER reported); codemove %0 none"
---

# ZEO-RT-SOW-30: retire `zeo-tmux-seats.py`. Seat identity from `zclaude`, in Go

## The finding

`~/.local/bin/zeo-tmux-seats.py` is 460 lines of Python (`#!/usr/bin/env python3`). It is wired
into every shell by `~/.zshrc` lines 81–84:

```
# BEGIN ZEO EXPLICIT PANE SEATS
source "$HOME/.config/zeo-tmux-seats/activate.zsh"
source "$HOME/.config/zeo-tmux-seats/git-author-env-v1.zsh"
# END ZEO EXPLICIT PANE SEATS
```

**In any tmux pane, each new zsh:**
1. **Fails closed first.** It sets `GH_TOKEN=zeo-seat-disabled`, a dead `GH_CONFIG_DIR`,
   `GIT_SSH_COMMAND=/usr/bin/false`, `GIT_ALLOW_PROTOCOL=file` and `ZEO_TMUX_SEAT=inactive`.
2. **Runs the script** with pyenv's Python 3.14 (`shell-env`). The script reads the pane's tmux
   option `@zeo_seat`. For `master`, `sparring` or `principal`, it verifies that seat's account
   *live*, with `gh api user` and `ssh -T git@github.com`, and only then exports that identity:
   the gh config, the SSH command and the git credential helper.
3. **Sets git author and committer** from `ZEO_TMUX_SEAT:ZEO_TMUX_ACCOUNT`
   (`git-author-env-v1.zsh`).

`@zeo_seat` is set only by the script's `new` command, which builds the old layout of four panes
per project (64 entries in `topology.json`: ducktyper, profrod, …).

**The effect today:**

| Pane | `@zeo_seat` | Result |
|---|---|---|
| `zbs` (`%2`) | `master` (set by hand) | identity works |
| **`zeo-ledger` (`%1`)** | none | **inactive: no git over SSH, no gh.** This is ZEO-LEDGER's "git transport inactive" |
| `codemove` (`%0`) | none | inactive |

**Why it has to go:**
- **Identity is bound to a tmux pane,** set by a layout tool the org no longer uses. A stream
  launched any other way silently loses its transport.
- **It is Python in the shell's startup path,** on a Go-only org.
- **It makes live network calls** (`gh`, `ssh`) on every shell start.

## The plan

1. **`zclaude` becomes a Go command in the `zeo` binary** (a zero-employee PR, through the gate
   and qualification). It builds on the existing `zeo seat launch`
   (`cmd/zeo/seat_launch.go`, `sessiontools.SeatLauncher`). The form is POMAR's:
   `zclaude <stream> <checkout> <account> [--continue]`.
   - **It verifies once, at launch,** that the account is the one the stream's charter names, with
     one `gh api user` and one `ssh -T` for that account. It refuses on any mismatch.
   - **Identity lives only in the launched process's environment:** the account's gh config
     directory, its SSH config, the git credential helper, and git author and committer. Inherited
     tokens are stripped. It never writes repository or global git config, which is the property
     the old script already had.
   - **It then execs `claude`** in the checkout. Panes, tmux options and shell startup are no
     longer involved.
   - The account store stays as non-secret references: gh config directories and per-account SSH
     configs, moved to `~/.config/zeo/accounts/<account>/`.
2. **The operator relaunches each stream through it** (ZEO-RT, ZEO-LEDGER, ZBS, DuckTyper).
   ZEO-RT confirms each stream's git and gh identity from its own session.
3. **Then the shell hook goes:**
   - The operator removes the four `~/.zshrc` lines. It is his file; ZEO-RT gives the exact lines.
   - The tmux clipboard settings move out of `~/.config/zeo-tmux-seats/clipboard.conf`,
     keeping `~/.tmux.conf:24` working.
   - ZEO-RT archives `~/.local/bin/zeo-tmux-seats.py` and `~/.config/zeo-tmux-seats/`, moved and
     never deleted.
4. **POMAR's `~/zeo/bin/zclaude`** on its own host is replaced by the Go command once it ships.
   POMAR confirms its current behaviour first; its source is not on matormini.

**Interim, the operator's call:** `tmux set-option -p -t %1 @zeo_seat master` gives ZEO-LEDGER's
pane an identity for new shells, the way ZBS's pane already has one. Which account ZEO-LEDGER
should act as is the operator's decision.

## Evidence

`projects/zero-employee/evidence/zeo-rt/ZEO-RT-SOW-30/inventory.txt`:
- the script's digest and size;
- the `.zshrc` and `.tmux.conf` lines;
- the config directory listing (names only);
- `activate.zsh`;
- the profile keys;
- each live pane's `@zeo_seat`.

No token or key material was read.
