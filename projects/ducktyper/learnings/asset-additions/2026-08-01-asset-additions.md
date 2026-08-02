# learnings — asset-additions — 2026-08-01

- date: 2026-08-01
  stream: asset-additions
  sow-ref: ASSET-ADDITIONS-SOW-5
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    A gate whose output you truncate is not a gate. If a command's job is to answer
    pass/fail, reduce it to a COUNT (`grep -c "error TS"`) — a count is one line and
    zero is unambiguous; a window can hide the verdict behind noise.
  ground: >
    Pre-push gate on a rename-heavy trunk merge was `npm run typecheck | grep -E ... |
    tail -20`. comic-primitives DID emit `error TS2307: Cannot find module
    '.../RodRegistry'`, but ~20 workspaces sort alphabetically after it and each echoed a
    `> @sa/... typecheck` line, so tail -20 discarded the error. Broken trunk pushed to a
    repo twelve worktrees branch from (ducktyper@822712bb); red-to-green 15 min at f87d57f5.

- date: 2026-08-01
  stream: asset-additions
  sow-ref: ASSET-ADDITIONS-SOW-5
  kind: gotcha
  genre: learnings
  lesson: >
    A grep that fires and is not read is the same defect as a grep that never ran. This
    one is not fixable by a mechanism — it is the cost of acting late in a long session,
    and the honest mitigation is to stop, not to look harder.
  ground: >
    The same pre-push block's step [2] PRINTED the stale reference (`import { ROD_ASSETS }
    from ".../RodRegistry"`) in plain view, immediately above the push. It was read past.
    Two independent signals of the same defect in one command's output, both missed, on the
    ninth act of the session at 02:20.

- date: 2026-08-01
  stream: asset-additions
  sow-ref: ASSET-ADDITIONS-SOW-3
  kind: craft
  genre: learnings
  lesson: >
    `git status --short` is TWO columns (index, worktree). A spec matching "A ", "M ", "??"
    with a trailing space catches only index-dirty-worktree-clean and MISSES `AM`/`MM`/` M`
    — whose worktree bytes are exactly the unseen-by-git class a backup exists to save.
  ground: >
    Caught by Sparring reviewing RULING-092 §4's chartered `make insurance` spec before the
    tool was built. The spec as filed would have produced a backup that enumerated the safe
    entries and skipped the destructible ones — a green that proves the tool ran, not that
    anything was saved. Corrected at RULING-092 A1.1: either column A/M, or `??`.
