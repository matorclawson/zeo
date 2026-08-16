- date: 2026-08-16
  stream: quackverse-lint-mypy-backlog
  sow-ref: SOW-24 (n:24, commit 809f627c)
  kind: gotcha
  genre: learnings
  lesson: >
    An A/B pre-edit-vs-post-edit check should default to a disposable
    `git worktree add <path> <sha>`, never `git stash`, even mid-flow when
    stash feels one command shorter -- the two-worktrees-one-.git-dir shared
    refs/stash hazard is easy to re-trigger even right after reading the
    warning that names it.
  ground: >
    Round10 (SOW-24) ran `git stash` while A/B-checking a pre-existing C901
    finding, the same hazard SOW-22 (round9, n:22) disclosed and self-corrected
    one round earlier in this same chain, both against WORK-REPO.md's own
    written warning. Caught via the harness's file-change notification, popped
    immediately with zero data loss (git stash list showed exactly one entry,
    no sibling collision), then re-verified via disposable worktree.
