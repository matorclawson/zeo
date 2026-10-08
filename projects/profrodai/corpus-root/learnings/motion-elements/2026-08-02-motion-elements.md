- date: 2026-08-02
  stream: motion-elements
  sow-ref: MOTION-ELEMENTS-SOW-19 section 1, block ME-VERIFY-137
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    A CORRECT COUNT FROM A STRUCTURALLY WRONG PLACE. Emitting a count proves
    the check RAN; it never proves the check LOOKED WHERE THE ANSWER IS. Before
    trusting any negative, grade the LOCATION against doctrine and against the
    ref - not only the command against the shell.
  ground: >
    THREE members, three layers, all this seat's, all with accurate counts.
    (1) WRONG DIRECTORY: SOW-18 section 1 probed public/fonts/ for a face that
    RULING-012 section 2 rules is never served - Vite copies publicDir verbatim
    into dist/, so it is the one location the doctrine forbids. (2) WRONG HOME:
    SOW-15 section 2, single-directory enumeration against a flat counter,
    hiding one of two ruling homes. (3) WRONG REF: this rev - `ls` on a branch
    checkout while rulings land on main. Demonstrated A/A in ONE block at ONE
    moment from this stream's own worktree: `ls -1 ruling/ | grep -c
    RULING-020` -> 0 and `git ls-tree -r --name-only origin/main -- ruling/
    projects/ | grep -c RULING-020` -> 1, with the tree 83 commits behind.
    RULING-019 section 3 records that this defect hid BOTH homes permanently
    and that the SOW-15 single-directory diagnosis stopped one layer short.

- date: 2026-08-02
  stream: motion-elements
  sow-ref: MOTION-ELEMENTS-SOW-19 section 2
  kind: craft
  genre: learnings
  lesson: >
    `git fetch` updates remote refs and NEVER touches the checkout. Enumerate
    the REF - `git ls-tree -r --name-only origin/main -- <paths>` - not the
    working tree, and read with `git show origin/main:<path>`. Never merge
    trunk into a feature branch to see a document: a mutation performed for a
    read.
  ground: >
    RULING-019 section 2, replacing the duty this seat adopted at SOW-15. The
    old form was mutually incompatible with RULING-006's worktree standard -
    every stream works on its own branch, so every stream was blind - and the
    failure is SILENT because an empty ls looks exactly like a corpus with no
    new rulings. A fetch-ok confirmation, which RULING-016 section 2 demands,
    cannot help: it confirms the refs moved, and the checkout did not.

- date: 2026-08-02
  stream: motion-elements
  sow-ref: MOTION-ELEMENTS-SOW-20 section 4, block ME-FONT-139
  kind: craft
  genre: learnings
  lesson: >
    VALIDATE AN INSTRUMENT AGAINST GROUND TRUTH BEFORE YOU TRUST ITS VERDICT,
    and prefer a MEASUREMENT to an eyeball when the question is falsifiable -
    a verdict a ledger cannot re-run is worth less than one it can.
  ground: >
    RULING-012 section 5 fenced the ChalkWriteOn rebuild for four revisions on
    one question: centerline geometry or outline contours. SOW-12 section 2
    proposed an EYEBALL test - set characters large, solid means contours.
    That would have answered it and produced nothing re-runnable. Built a
    pure-stdlib TTF glyf parser measuring enclosed glyph area instead, then
    cross-checked it against fontTools 4.62.1 AreaPen on TWO independent
    known-contour fonts: exact agreement on all eight glyphs (ArsenalSC I
    49400 vs 49400, H 112462 vs 112462; BigShoulders I 411200 vs 411200, H
    881647 vs 881647), and self-tested to return CONTOURS on a known contour
    font BEFORE being pointed at Routed Gothic. Verdict: CONTOURS, unanimous
    across three widths, min normalised area 0.0657 against a 0.005 threshold.
    Pure stdlib was deliberate - fontTools on the operator's machine would have
    been a CLAUDE.md section 8 dependency checkpoint, and the point was to stop
    waiting on checkpoints.

- date: 2026-08-02
  stream: motion-elements
  sow-ref: MOTION-ELEMENTS-SOW-20 section 2
  kind: craft
  genre: learnings
  lesson: >
    A measurement taken for one question often answers a second one nobody
    asked. Read the whole output, not only the field the verdict needs.
  ground: >
    The centerline probe printed per-glyph areas as supporting detail. Glyph
    `I` measured 69088 in routed-gothic.ttf, -narrow.ttf AND -wide.ttf -
    identical to the unit, with `l` agreeing within 0.02%. The stem width is
    CONSTANT across the width axis: widening changes spacing and proportion and
    never touches stroke weight, which is a Leroy scriber's behaviour - one
    pen, one stroke width, the template changes. That corroborates RULING-020
    section 5's provenance from GEOMETRY where this seat had verified none of
    the documentation, and it strengthens RULING-012 section 6: the face cannot
    vary weight by construction, so the one-weight miss is not a gap in the
    font but the tradition faithfully digitised.
