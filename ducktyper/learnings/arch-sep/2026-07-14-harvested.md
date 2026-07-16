# arch-sep - harvested 2026-07-14 by DOCS-SORT-5 (SOW-56, RULING-004 DIARY-SEED)
# harvested_from: postmortem/POSTMORTEM-ARCH-SEP-5-delivery-and-verification-lessons.md and SEAM-2-Conversion2-Postmortem-Rev1.md (both frozen)

- date: 2026-07-14
  stream: arch-sep
  sow-ref: ARCH-SEP-5 postmortem L1
  kind: gotcha
  genre: learnings
  lesson: Ground a value before you encode it - a type-valid guess is still a guess.
  ground: Assumed foregroundDim was a derivation (dimOf at 55 percent alpha); tsc passed it. The real value was a bare palette key, a completely different color. tsc proves shape, never value.

- date: 2026-07-14
  stream: arch-sep
  sow-ref: ARCH-SEP-5 postmortem L2
  kind: gotcha
  genre: learnings
  lesson: git checkout -- <file> is a FULL discard, not a partial undo. To undo part of a file, forward-edit.
  ground: Ran it to undo one bad edit; it reverted the file to HEAD and destroyed every uncommitted change. Recovered ONLY because the edits lived in a re-runnable patch script (section 5 protecting against its own error class).

- date: 2026-07-14
  stream: arch-sep
  sow-ref: SEAM-2-Conversion2 postmortem L7
  kind: craft
  genre: learnings
  lesson: Never fabricate - but know the difference between fabrication and DELEGATED authoring.
  ground: Refused to invent AIPE brand colors all session. Then the operator supplied the real palette AND explicitly delegated the mapping - Master drew the line: applying a supplied palette under an explicit delegation is authorized; inventing a value never provided is banned.

