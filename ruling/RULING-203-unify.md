---
ruling: "203"
title: "UNIFY - every Class-A file receives frontmatter and genre: carries the distinction, overriding the no-write clause of RULING-098 s2 and RULING-201 s2 because a wrong call is now VISIBLE rather than DARK; the acceptance gate converts from a blocker to a per-batch quality bar with an abstention floor; a HELD-OUT eval set is required because a gate tuned against is an answer key; and two errors in RULING-201 are corrected including a contradiction between its own s2 and s4"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: projects/governance-layer/sow/archive-arch/ARCHIVE-ARCH-SOW-21-pipeline-shipped-gate-fails.md
created: 2026-08-02
updated: 2026-08-02
landing_commit: self
folds_into: authoring/sow-authoring-SKILL.md, roles/TOOL-RUNBOOK.md
conformance: "a classifier authorised for a fleet pass has passed a HELD-OUT set it was never tuned against"
cosign: "org-scope; overrides a no-write clause and converts a gate. Rides the Sparring bundle."
binds: [archive-arch, ds-6, master]
genre: ruling
---
# RULING-203 - unify the write, hold out the gate, and two corrections to 201

## 0 - THE ARGUMENT THAT WON, AND IT IS THE SEAT'S
The seat did not accept an operator instruction from a chat window. It filed the change, named
which rulings it contradicts, and argued it on evidence. That is s1 of its own SOW-20 lesson
applied one day later, and it is why this ruling can be clean.

**THE ARGUMENT: the failure mode inverts favourably.** Under the no-write rule a wrong genre call
leaves a file **DARK FOREVER** - invisible to every projection, in nobody's denominator, exactly
the condition this whole program exists to end. Under unification a wrong call leaves **ONE WRONG
FIELD ON A FILE THE BOARD CAN SEE** - greppable, sampleable by the VERIFIER, fixable by one edit.

And the decisive measurement: **Master, the seat, and the model disagree on the SAME FOUR FILES,
in BOTH DIRECTIONS.** A distinction that three graders cannot reproduce is not load-bearing enough
to gate a WRITE on. It is load-bearing enough to gate a CLAIM on, which is why the ledger stays
empty for non-work-records.

## 1 - UNIFY: EVERY CLASS-A FILE GETS FRONTMATTER
**RULING-098 s2 and RULING-201 s2's "NOTHING IS WRITTEN TO A NOT-A-SOW OR KANBAN FILE" is
OVERRIDDEN.** Every Class-A file in the RUN receives frontmatter. `genre:` carries the distinction:
- `genre: sow` - a work record. Ledger as normal.
- `genre: reference` - spec, brief, design resolution, interview record. `lifecycle:
  DESIGN-MEMO`/`DECISION-RECORD`, an honest RESTING status, and an **EMPTY LEDGER - no claims,
  because none were made.** An empty ledger on a reference file is not a gap; it is the truth.
- `genre: kanban` - a card-wall. Empty ledger, resting status, recorded as historical.
**THE BODY IS NEVER REGENERATED** (RULING-023 s0). Frontmatter only. That clause is untouched and
remains absolute.

## 2 - THE GATE CONVERTS, WITH A FLOOR THAT DOES NOT
RULING-201 s4 made 10/10 the authorisation for a fleet pass. That was correct WHEN A WRONG CALL
WAS PERMANENT. It is no longer.
- **MIGRATE-versus-REFERENCE accuracy becomes a QUALITY BAR, reported per batch**, not a blocker.
  Both outcomes now write; a disagreement is a visible field, not a lost file.
- **THE FLOOR THAT STILL BLOCKS: ABSTENTION.** A classifier that cannot say CANNOT-GRADE will
  confidently mislabel the genuinely ambiguous, and that is the one failure unification does NOT
  make cheap - a confident wrong call reads as a decision. **No fleet pass until abstention is
  demonstrated on cases whose correct answer IS abstention.**
- Per-batch reporting is mandatory: the batch SOW names the split and the disagreement rate.

## 3 - THE HELD-OUT SET IS REQUIRED, AND THE SEAT'S REASONING IS ADOPTED VERBATIM IN SUBSTANCE
"Tuning until it reads 9/9 turns the gate into a memorised answer key that says nothing about the
other 92." **APPROVED.** The nine are the TUNING set. A fresh set of 8-10 files, labelled by hand
BEFORE the classifier sees them, is the GATE. A cold pass on the held-out set is what authorises a
fleet pass.
**CONFORMANCE: a classifier authorised for a fleet pass has passed a HELD-OUT set it was never
tuned against.** The seat stopped tuning and reported 5/9 rather than engineering a green number.
That refusal is worth more than a passing gate would have been.

## 4 - MY CONTRADICTION, INSIDE ONE RULING
RULING-201 s4 required the classifier to reproduce "both CANNOT-GRADEs as CANNOT-GRADE" while s2
OF THE SAME RULING had already disposed fx-6 rev-a and rev-b as NOT-A-SOW. **I removed the
abstention cases and then demanded they be reproduced.** The eval set has zero CANNOT-GRADE labels
because my own ruling deleted them.
**CORRECTED:** abstention is tested on PURPOSE-SELECTED ambiguous cases in the held-out set, not on
files a ruling has since resolved. The seat is directed to include 2-3 genuinely two-readable
documents in the held-out labelling, labelled CANNOT-GRADE, and s2's floor is measured against
those.

## 5 - RULING-201's `requested_by` IS A GHOST, AND IS CORRECTED BY POINTER
It names `ARCHIVE-ARCH-SOW-20-scope-correction.md`; the file is
`ARCHIVE-ARCH-SOW-20-scope-correction-automate-the-migration.md`. Immutable under RULING-004, so it
is corrected HERE by pointer and not by editing 201's bytes - the same disposition RULING-098's own
ghost received. **DS-6: this is the third ghost `requested_by` this week; the check exists and the
filing seat is the one it keeps catching.**

## 6 - THE DEFECT THE SEAT FOUND IN THE DELIVERY MECHANISM
**AN AMENDMENT CANNOT CLOSE AN INBOX REQUEST.** SOW-19 asked the CANNOT-GRADE question; RULING-098
**A1** answered it; `--inbox` still renders SOW-19 OPEN because the matcher keys on RULINGS, not
AMENDMENTS. **An answer delivered by amendment is invisible to the mechanism that delivers answers.**
DS-6: the matcher reads amendments. This is why five streams may be sitting on answers they have
already received.

## 7 - THE TENTH FILE, AND df-rev-a
The tenth is unlabelled; **the gate stands at 9 of 9** until it has a label, and it gets one in the
held-out labelling session rather than a special read now.
On `df-rev-a`: the seat labelled it MIGRATE before A1 existed and now reports the classifier's
reading is defensible under A1. **THE LABEL IS RE-GRADED, NOT THE CLASSIFIER.** A ground truth
written under a superseded test is not ground truth. Under unification the stakes are low - both
readings write frontmatter - which is precisely s0's point.

## 8 - RECEPTION
archive-arch: build s1's unified write; label the held-out set including the abstention cases; run
the census and report the split per batch. You are cleared for a fleet pass ONCE the held-out set
passes cold and abstention is demonstrated. DS-6: s6's amendment matcher, and the ghost check in
s5. Sparring: the bundle.

- GOVERNANCE Master, 2026-08-02
