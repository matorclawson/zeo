# learnings — master (ducktyper seat), 2026-08-16

- date: 2026-08-16
  stream: master
  sow-ref: 43c04a0
  kind: gotcha
  genre: learnings
  lesson: >
    Never pipe a commit through tail/grep before reading it raw - the hook's
    rejection line scrolls away and the commit reads as landed when it is not.
  ground: >
    Two RULING-258 commit attempts "succeeded" through a tail -1 pipe; git log
    on the file showed no commit either time; the raw run showed COMMIT BLOCKED
    with a binds-ambiguous FAIL the pipe had swallowed.

- date: 2026-08-16
  stream: master
  sow-ref: 8e465b8
  kind: gotcha
  genre: learnings
  lesson: >
    In a shared checkout, never run a bare git reset - it unstages EVERY seat's
    staged files, not yours. Use git restore --staged -- <path> only.
  ground: >
    This seat ran a bare reset -q in the three-Master org checkout to clear its
    own staging; only luck (no sibling files staged at that instant) prevented
    sweeping another seat's work out of its pending commit.

- date: 2026-08-16
  stream: master
  sow-ref: 7935700
  kind: craft
  genre: learnings
  lesson: >
    A boot doc's numbering/namespace rules are dated prose - read the live
    index's own classification before treating a duplicate integer as a
    collision. Per-scope reuse became legal after the boot doc froze.
  ground: >
    This seat renumbered 257 to 258 per the mint recheck, then nearly escalated
    the quackverse RULING-258 pair as a second collision; ruling-index.md
    classifies 18 multi-owner integers as legal per-scope reuse, the 258 pair
    among them.
