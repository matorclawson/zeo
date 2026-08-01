- date: 2026-07-24
  stream: spoken-bubble
  sow-ref: SPKB-BASE-10
  kind: gotcha
  genre: learnings
  lesson: >
    A ^-anchored grep silently misses every ANSI-coloured line in a gate log.
    Match loosely or strip escapes; never trust a zero-match as absence.
  ground: >
    SPKB-BASE-10 grepped '^\[[0-9]/6\]' for stage banners and returned nothing while
    all six stages had run. SPKB-BASE-11 [3] read the bytes: '^[[34m[5/6] viz-discovery'
    - a colour escape precedes the bracket. 24 lines in the baseline log carry escapes.

- date: 2026-07-24
  stream: spoken-bubble
  sow-ref: SPKB-BASE-10
  kind: gotcha
  genre: learnings
  lesson: >
    A diagnostic block written with && loses its sentinel when a probe legitimately
    matches zero. Probes take semicolons; only mutating blocks take &&.
  ground: >
    SPKB-BASE-10's failing grep exited 1 and short-circuited the DONE sentinel. The
    inverse case is sharper: SPKB-RECON-14 [3] expects zero matches BECAUSE that
    confirms the charter's finding - under && the block would have died on its own proof.

- date: 2026-07-24
  stream: spoken-bubble
  sow-ref: SPKB-VERIFY-19
  kind: gotcha
  genre: learnings
  lesson: >
    sow-lint 0.11.0 prints an identical verdict for structurally different SOWs and
    names no file. Its green is CANNOT-GRADE, confirmed operationally, not just ruled.
  ground: >
    SPKB-VERIFY-19 (SOW-02, 6 FINDING entries, RULING-REQUESTED) and SPKB-COMMIT-26
    (SOW-03, 7 entries, HELD/SELF-CORRECTION) produced byte-identical output: the same
    7 governance lines and 1 passed - 0 failed. rc=0 in both. RULING-073 s3 holds.

- date: 2026-07-24
  stream: spoken-bubble
  sow-ref: SPKB-READ-22
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    A charter's RULING CITATIONS are instruments, not ground - the same rule s3 already
    applies to a charter's stated CAUSE. Read the cited ruling before you lean on it.
  ground: >
    SOW-02 leaned on RULING-053 s2 and RULING-062 s3 taken from charter prose. Reading
    both to EOF: 053 s2 governs brand imports only, not prop shape; 062 s3 is the
    three-entity separation and carries no verbalization clause at all. Both grounds
    died. RULING-081 s4d carries the same mis-citation, which is how it propagated.

- date: 2026-07-24
  stream: spoken-bubble
  sow-ref: SPKB-BOARD-34
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    A quoted n renders the whole stream UNKNOWN on the board while sow-lint passes it
    silently. Three actors paid it in one day. This wants a gate, not a re-statement.
  ground: >
    STATE.md line 42 read "spoken-bubble | 1 | DESIGN-MEMO" for a whole session - the
    charter - hiding revs 02/03/04 including an OPEN ruling-request. Unquoting n and
    regenerating moved it to "4 | HELD | HANDOVER" plus line 105's OPEN entry. Master
    paid it on 6 filings (bce3c0d), guide-sweep carries 6 unrepaired incl. its
    request-for-relief. sow-lint 0.11.0 returned rc=0 on all three of this stream's.

- date: 2026-08-01
  stream: spoken-bubble
  sow-ref: SPKB-GATE-63
  kind: gotcha
  genre: learnings
  lesson: >
    A make target that does not exist fails in under a second with rc=2 and no output.
    Scope a gate with the package's own npm scripts, and read duration as a tell.
  ground: >
    `make -C packages/episode-materializer verify` returned rc=2 with start and end
    timestamps in the same second; the log held one line: "No rule to make target
    `verify'". This stream had already CITED that phantom gate as the check on commit
    166902b2. The real gate is `npm run typecheck|lint:ci|test --workspace <pkg>`.

- date: 2026-08-01
  stream: spoken-bubble
  sow-ref: SPKB-VERIFY-89
  kind: gotcha
  genre: learnings
  lesson: >
    An interrupted &&-chain lands its early steps and drops its late ones. Re-running
    looks like failure when it is partial success. Verify against origin, not a local ref.
  ground: >
    A commit-then-push chain took an interrupt between the two acts. The re-run staged
    nothing (already committed) and read as a lost edit. The tell was the prompt's
    ahead-count at 3 against an expected 2. Even `git log @{u}..HEAD` was stale; only
    `git rev-parse origin/<branch>` after the push told the truth.
