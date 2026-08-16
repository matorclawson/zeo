- date: 2026-08-16
  stream: master
  sow-ref: ducktyper/master-SOW-47-archaeology-recon.md
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    A doctrine rule that GATES work on a measurable condition (a buffer count, a
    trigger) needs the gate re-checked somewhere in the record, or the gated work
    silently becomes permanently dropped rather than paused. Naming the condition
    is not the same as anyone ever re-measuring it.
  ground: >
    DuckTyper-Engine-Doctrine-v0.3.md:22 gates engine work behind a >=12-ready-
    comics buffer; the T15 agent + T11-T13 diagram primitives (SOW-Rev-31-Master-
    State-Kanban.md:60,92, named "the prize") vanish from every schema-era Master
    SOW after 2026-07-16 and the buffer is never re-measured anywhere in the chain.

- date: 2026-08-16
  stream: master
  sow-ref: ducktyper/master-SOW-47-archaeology-recon.md
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    "Closed by a citing successor" and "the substance the ruling asked for was
    delivered" are two different facts, and the board's citation mechanism only
    ever checks the first. A ruling can read CLOSED while its own downstream
    demand quietly became a permanent estimate.
  ground: >
    RULING-033 s1.8 (MASTER-SOW-03-seat-boot-receipts-and-first-rulings.md:73)
    demanded a real minutes measurement; MASTER-SOW-05 delivered an admitted
    ESTIMATE with a correction mechanism that was never exercised
    (MASTER-SOW-06-seat-pause-handover.md:76 records the silence as permanent).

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

- date: 2026-08-16
  stream: master
  sow-ref: 4e04e39
  kind: gotcha
  genre: learnings
  lesson: >
    The diary is APPEND-only and per-day files are SHARED across seats of a
    stream - a whole-file Write to today's diary destroys a sibling seat's
    entries. Read the file first, always; append, never replace.
  ground: >
    This seat's Write clobbered fcb3e18's two doctrine-candidate entries (20
    lines) in this very file; recovered from blob c074497 in the correcting
    commit. The destroyed entries were themselves DAG-relevant evidence.

- date: 2026-08-16
  stream: master
  sow-ref: cross-session round with governance Master, post-c4003799
  kind: gotcha
  genre: learnings
  lesson: >
    Absence from a log WINDOW is not absence from HISTORY. Before claiming a
    rewrite of shared history, run cat-file -e and merge-base --is-ancestor on
    the missing hash - two cheap commands separate "alarming rewrite" from
    "my window was four lines".
  ground: >
    This seat read git log -4, saw neither ca208dff nor cd3bb24f, and told a
    peer Master and a running stream that main's history had been rewritten.
    Both hashes were plain ancestors six commits down; the peer caught it and
    this seat verified before the false claim reached a filed SOW. Same
    short-window class as the count-is-not-a-set entry filed hours earlier
    in this file - the lesson's author was its next payer.
