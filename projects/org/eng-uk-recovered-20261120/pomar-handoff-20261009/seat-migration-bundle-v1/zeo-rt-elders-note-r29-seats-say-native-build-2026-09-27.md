---
genre: ruling
title: "Elders' note r29: v2's say skipped all six seats because Claude Code's native build shows its version as the pane's program; v3 recognises it"
stream: zeo-rt
answers: "The operator's run of zeo-seats-up-v2.sh say, 2026-09-27 17:18 London: all six panes reported 2.1.283, messages sent 0"
anchors:
  - ZEO-zeo-rt-elders-note-r28-say-and-bridge-2026-09-27.md
created: 2026-09-27
updated: 2026-09-27
status: ACTIVE
---

**Created:** 2026-09-27 · **Last-updated:** 2026-09-27 · **Status:** `ACTIVE` · **To:** the operator

# Elders' note r29

- **What happened:** tmux names a pane's program by its executable. Claude Code's native build lives at `~/.local/share/claude/versions/<version>`, so each pane showed `2.1.283`, not `claude`. v2 sent nothing, which is the safe failure.
- **What v3 changes** (`zeo-seats-up-v3.sh`, sha256 `9fceb644f9236ef87e899887b653c6cfdf1ae2816c43f349a36af44cecc6bf66`): its only change from v2 is that `say` also accepts a program name that looks like a version **and** exists in rodbot's `~/.local/share/claude/versions/`.
  - A pane at a shell prompt still gets nothing.
  - The message is the same as v2's.
- **Tested** against a stand-in tmux: a version-named pane with that build installed gets the message; without the build it doesn't; a shell pane is always skipped.
