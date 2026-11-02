**Created:** 2026-10-23 · **Last-updated:** 2026-10-23 · **Status:** `ACTIVE`

# The ENG-UK seats run on tmux socket zeo2 (v1)

Written 2026-10-22 23:18:55 UTC by the Architect.

**Operator, 2026-10-22 about 23:20Z:** "make it such that both pomar-cc and pomar run on the same tmux socket and we have it just like we do in mator mini where we do tmux attach zeo2".

**Decision.** On ENG-UK-0006, as rodbot, both seats run on socket `-L zeo2`, one session per seat:

| Session | Folder | Command |
|---|---|---|
| `pomar` | /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation | `ZMAIL_INSTANCE=pomar codex resume 01a101bc-0986-79e1-b3bd-b3bbc2a05da2` |
| `pomar-cc` | /Users/rodbot/zeo/code/pomar | `ZMAIL_INSTANCE=pomar-cc claude --resume 2185ac6b-7050-45f6-bd53-77f42fb7d72d` |

pomar-cc's folder comes from its session file: about 40,412 of its cwd entries are /Users/rodbot/zeo/code/pomar, and the rest are subfolders.

- **Default socket:** the old pomar session there is closed.
- **Settings:** each seat uses the provider defaults from rodbot's own config.
- **How they start:** the operator types the resume command inside the session. A command string passed to tmux new-session exited at once on 2026-10-22, but the same resume ran fine when typed in rodbot's login shell.

Wake for pomar (Codex) on ENG-UK is not installed. zeomessenger is preparing it.
