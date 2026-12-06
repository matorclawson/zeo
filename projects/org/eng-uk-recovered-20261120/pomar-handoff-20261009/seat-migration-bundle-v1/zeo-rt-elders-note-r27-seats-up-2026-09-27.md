---
genre: ruling
title: "Elders' note r27: the six seats come back on matormini with zeo-seats-up-v1.sh, launched as the operator's history shows"
stream: zeo-rt
answers: "The operator's read-only probe of rodbot on matormini, 2026-09-27 16:59 London: launchers, gh seats, saved conversations, and zclaude launches in shell history"
anchors:
  - ZEO-zeo-rt-elders-note-r26-drivefix-done-2026-09-27.md
  - ZEO-zeoapp-up-v1-2026-09-25.sh (seat master = matorclawson; launcher /Volumes/ZeoWork/bin/zclaude)
created: 2026-09-27
updated: 2026-09-27
status: ACTIVE
---

**Created:** 2026-09-27 · **Last-updated:** 2026-09-27 · **Status:** `ACTIVE` · **To:** the operator, and every seat

# Elders' note r27: the seats come back

## 1. From the probe, not from memory

| Session | Folder | gh seat | Source |
|---|---|---|---|
| zeort | `…/zeroemployeeorg/zero-employee` | matorclawson | shell history |
| ducktyper | `…/zeroemployeeorg/ducktyper` | none | shell history, which shows none |
| zbs | `…/zeroemployeeorg/zeobroacastingstudio-zbs` | matorclawson | shell history |
| zeo-ledger | `…/zeroemployeeorg/org-ledger` | matorclawson | shell history |
| profrod | `…/profrodai/profrod-site-profrod` | matorclawson | shell history |
| zeoapp | `…/zeroemployeeorg/zeoapp-zeoapp` | master | zeoapp-up-v1.sh |

- Every folder has a saved Claude conversation (`~/.claude/projects`).
- **The launcher is `/Volumes/ZeoWork/bin/zclaude`,** per the launch probe of 2026-09-24. zclaude v2 passes `--continue` on to Claude.

## 2. zeo-seats-up-v1.sh (sha256 `23b70fba1de2af2fce373cd9337e4d56f0c3dd7dc53e51cbea97f527b1259162`)

- **`up`:** starts each seat that isn't already running, in its own tmux session.
  - It sets the pane's `@zeo_seat`, as zeoapp-up does, and restarts the pane's login shell.
  - Then it types the seat's history launch line plus `--continue`.
  - **A running session is left alone,** so it's safe to run again.
- **`say`:** types one resume message into each seat's pane, **only when that pane is running `claude`.**
  - The message states what changed (r22–r26) and asks for a SOW rev, with a resting status, as each seat's first act.
  - Return is pressed a second later as its own key.
- **`list`:** shows every pane.
- **Safety:** it stops, kills and deletes nothing.
- **Tested** against a stand-in tmux: five seats started, one already-running seat left alone, and `say` only reached the pane running Claude. It passes `bash -n` and shellcheck.

## 3. What to watch for

- **A seat that asks to log in:** its tmux was started from an SSH session that can't reach rodbot's keychain. Run `up` again from Terminal on matormini's screen, through Screen Sharing.
- **ducktyper runs with no gh seat,** as it always did. That's DuckTyper's own arrangement (R-9).
- **Nothing merges in zero-employee or DuckTyper** until the operator rules on the bridge (r24 §3).
