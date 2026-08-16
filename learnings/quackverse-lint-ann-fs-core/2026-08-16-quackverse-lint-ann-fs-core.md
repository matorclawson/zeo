- date: 2026-08-16
  stream: quackverse-lint-ann-fs-core
  sow-ref: SOW-01 (n:1, restaufwand)
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    A/B pre-edit-vs-post-edit diffing in a multi-worktree repo should default
    to `git show HEAD:<path>` or a disposable detached worktree, never `git
    stash` (one shared `refs/stash` across all worktrees). Sixth fleet-wide
    recurrence of this hazard; mechanizing the gate was already proposed and
    still appears unbuilt -- prose alone is not preventing the reflex.
  ground: >
    quackverse-lint-ann-fs-core-SOW-01:198-213, a near-miss caught and popped
    clean within one block. 5 prior independent hits already recorded in
    learnings/quackverse-lint-mypy-backlog/2026-08-16-*.md (SOW-22, SOW-24,
    SOW-25, SOW-26, SOW-30); SOW-26 proposed a PreToolUse deny/warn on
    `git stash`, still unmechanized per this repeat.
