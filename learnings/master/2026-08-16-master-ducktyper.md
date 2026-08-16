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

- date: 2026-08-16
  stream: master
  sow-ref: projects/ducktyper/ruling/RULING-270-landing-authority-moved-to-the-trunk-guard.md
  kind: gotcha
  genre: learnings
  lesson: >
    In a checkout three Masters share, `git add` and `git commit` must be ONE
    call. The staging index is shared state, not private scratch - a sibling
    seat running `commit -a` between your add and your commit carries your
    files into ITS commit, under ITS message. Explicit pathspec protects you
    from staging someone else's files; it does not protect your staged files
    from someone else.
  ground: >
    This seat staged RULING-270 and RULING-269's A2 amendment with an explicit
    two-path `git add`, then committed in a separate call. The commit returned
    "no changes added to commit" - a sibling Master had committed in between,
    and both files landed inside f9e924c, whose message reads "RULING-271: mint
    collisions reconcile forward, never by renumbering" and does not mention
    either file. Content verified intact at HEAD (121 lines, A2 present) and
    pushed, so nothing was lost - but a reader of git log will find RULING-270
    filed under an unrelated subject, and no force-push exists to fix it. The
    landing_commit field was amended to the real hash instead; append, never
    revert.

- date: 2026-08-16
  stream: master
  sow-ref: projects/ducktyper/ruling/RULING-270-landing-authority-moved-to-the-trunk-guard.md
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    When an operator turns a knob a ruling named, re-derive what the knob DID -
    never assume it produced the outcome the ruling predicted. A permission
    lifted and a permission MOVED look identical in the deny array's diff and
    are opposite in effect.
  ground: >
    RULING-269 §2 named exactly two exits from the merge-deny knob, both of
    which assumed the glob was the last obstacle. The operator lifted the glob
    at bd60591b and, in the same commit, moved trunk protection into a
    semantic PreToolUse hook. Reading settings.json alone would have concluded
    "knob open, run the ritual". Three probes said otherwise: merge on trunk
    DENIED, merge on an own branch reached git's own usage error, push to main
    DENIED. The middle probe is the only one that proves anything positive - a
    denial proves a denial, but only the tool's OWN error message proves the
    command got past the guard.
