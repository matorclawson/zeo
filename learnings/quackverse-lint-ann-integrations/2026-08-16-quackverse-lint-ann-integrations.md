- date: 2026-08-16
  stream: quackverse-lint-ann-integrations
  sow-ref: SOW-01 (n:1, commit 8374b370)
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    A written warning (WORK-REPO.md's own text against `git stash` in shared
    worktrees) did not stop 3 of 5 concurrently-dispatched sub-agents from
    reaching for it anyway in one session — independent confirmation that a
    prose warning re-read at spawn time is not sufficient once a hazard
    recurs across multiple actors.
  ground: >
    SOW-01:179-194: 3 of 5 parallel sub-agents used `git stash`/`git stash
    pop` in the same shared worktree despite the repo's explicit warning;
    verified after-the-fact with no corruption, but "worked by luck of
    non-overlapping timing, not by design." Same-day, RULING-244 (commit
    897e6f5, 14:56) independently mechanized a PreToolUse `git stash` deny
    hook (commit 84ac7fb7) citing a sibling stream's 5x recurrence — this
    stream's own 3x same-session near-miss is a second, independent
    confirmation of the same recurrence bar.
