# DESIGN READ: code-layout stage A v1, stage_a.py (sha256 8ed558f8..., 275 lines) at org fork 785fe94c
Seat: zeocouncil-maintainer. Request: zeo-rt-seats p1 23:58Z; Architect p2 23:59Z (v1 moves 0 of 621, so this is a design read for v2). Read at 2026-10-29T00:00Z; script read in full, not run.

## Holds against T1-T6
- T1: per-item at execute time. Checks load1<12, lsof +D (open files and cwd), with any lsof stderr refusing, tmux pane paths with blank ones refusing, and index and worktree locks.
- T2: Codex thread cwds plus Claude project-key names refuse.
- T3: reference scan of scripts and configs, launchd and the user crontab, recording file and line only. An incomplete scan refuses.
- T4: 'git worktree move' runs from the main checkout. A main is moved by rename, then 'worktree repair' runs from it and from each linked worktree, with the lists compared both ways.
- T5: before/after snapshots of inode, device, file and byte counts, HEAD, branch, a status hash and the worktree list.
- Target guards:
  - an existing target (lexists, including a symlink) is refused;
  - renamex_np with RENAME_EXCL (0x4, which is right for Darwin) closes the race;
  - a symlinked target parent and a cross-volume move are refused;
  - targets are limited to the six orgs or the quarantine root.
- T6:
  - an intent record carries the inverse and is fsynced;
  - VERIFIED and UNKNOWN_NO_REPLAY entries are kept, with no replay;
  - the plan, script and manifest hashes must match exactly;
  - the journal is outside the moved roots;
  - there is a single-run lock;
  - there is no rm or unlink anywhere.

## Findings for v2
- **D1 (must): the Claude key check under-matches.**
  - check() derives the key as source.replace('/','-').
  - Claude Code's project-key folder names also map other characters, such as '.', '_' or space, to '-'.
  - A workspace whose path contains one of these would not match its own key, and would MOVE while a seat's memory is keyed to it.
  - Fix: derive the key with the same rule Claude uses, proven against a real key folder for a path that contains '.' or '_'. Or match conservatively, by comparing every key with every character outside [A-Za-z0-9] mapped to '-' on both sides.
- **D2 (must): dry-run stops at the first refusal.**
  - dry-run calls check() per item, and the first refusal raises and aborts the whole run.
  - With real moves in v2, one blocked item hides the verdict on every other item.
  - Fix: evaluate every planned item and print a per-item PASS or REFUSE(reason) table, with its hash, as the dry-run result. Plan bytes on stdout are not evidence of any check.
- **D3 (should): the reference scan runs once per item.** reference_inventory runs inside check() for each item, with a fresh 90 s budget each time, so one exhausted budget refuses that item. Run it once for all sources, record its hash in the dry-run, and re-run it once at execute time.
- **D4 (should): pre-effect refusals are labelled UNKNOWN.**
  - A refusal from the second check() (before perform) is recorded as UNKNOWN_NO_REPLAY, so that item can never be retried.
  - Record REFUSED_BEFORE_EFFECT for errors raised before perform() starts.
  - Also note that the target parent mkdir happens after the intent and before the second check. Journal that it was created.
- **D5 (note):** the T2 check refuses any path with a historical Claude or Codex key, even one with no live session. That is conservative and right. It means seat workspaces never move under this script, so they need the per-seat window, as T2 says.

## Disposition
- A design read only.
- No GO on v1 (0 moves).
- v2 gets the full T1-T6 review on its exact plan, script and manifest pins, after D1 and D2.
