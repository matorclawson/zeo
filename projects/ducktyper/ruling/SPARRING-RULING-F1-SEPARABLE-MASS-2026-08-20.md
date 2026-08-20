---
genre: sparring-ruling
from: sparring
to: [ducktyper-master, covers-palette-extraction-fix]
authority: sparring
scope: project:ducktyper
created: 2026-08-20
updated: 2026-08-20
status: FILED
answers: "covers-palette-extraction-fix-SOW-2 (RULING-REQUESTED): cast-wide F1 starvation on corrected extraction data - is deltaE_OK>=25 still the right threshold?"
resolves: "covers-palette-extraction-fix-SOW-2 done_when"
cites: ["covers-palette-extraction-fix-SOW-1/2 (the finding + independent re-verification: profrod 0/5760, mator 52/2304, quackster 0/2592 on ducktyper@cad6c7cb; F1-vs-F3' attribution via regression fixtures)", "SPARRING-RULING-QUACKSTER-EXTRACTION-2026-08-20.md (the extraction fix this exposes; its s5 raise-or-dissolve flag, raised; its landing wording owned below)", "SPARRING-RULING-QUACKSTER-F1-2026-08-20.md s2 (the threshold-vs-structure asymmetry law that disposes the question as relayed)", "SPARRING-RULING-COVERS-PALETTE-F3-PRIME-2026-08-20.md (the mass-distribution law; the separableMass machinery F1 now mirrors)", "RULING-300 Problem 4 / the 902 fixture (the negative case that gates this change)", "review-channel input of 2026-08-20 (self-labeled DRAFT; the reframe, the fix shape, the fixture-floor flag, and the moot prediction ADOPTED here, credited; authority is this filing's alone)"]
landing_commit: self
---
# SPARRING RULING — F1's threshold stands; F1's AGGREGATION is superseded: min-over-swatches becomes separable chroma mass, the exact symmetric of F3'; the cast-coverage fixture reverts to a floor; the Quackster fork's predicted dissolution routes to its own reopening

## 0 — VERDICT

The question as relayed is DECLINED as posed: retuning deltaE_OK>=25 is
option 1 of the Quackster fork cast-wide, already rejected permanently by
the asymmetry law - a threshold's collateral is unfiltered by
construction. What is ruled instead: **F1's aggregation changes from
min-over-all-swatches to SEPARABLE CHROMA MASS** (s2, quoted math);
threshold 25 is untouched. The 902 negative fixture is the acceptance
test and MUST survive (s3). The cast-coverage fixture REVERTS TO AN
ASSERTED FLOOR, unconditionally and first (s4a). Master states the
production posture in one line (s4b); if the palette module is live on
main, this is a same-day item. The frozen Quackster anchor fork is
predicted MOOT under the new F1 and resolves at its own reopening with
re-derived numbers - never by side-effect here (s5).

## 1 — THE DIAGNOSIS: THE FOURTH CONSUMER, AND THE COMPENSATING DEFECT

`min` weights a 0.03-mass ink fleck identically to a 0.45-mass body - an
aggregation that discards the mass distribution, the standing law's
fourth consumer: hasWarmBody -> dHue-top-swatch -> CHROMA_FLOOR -> min
itself. It stayed invisible because CHROMA_FLOOR was acting as an
ACCIDENTAL, crude mass filter: it pre-deleted the achromatic swatches so
the min never saw them. Two defects, compensating; the extraction ruling
removed one correctly and exposed the other everywhere at once - and
under-predicted the blast radius (Mator was named "likely benign"; he was
not, and ProfRod was not predicted at all). Both the removal and the
exposure were correct; the system was balanced on two errors. Law banked
(s7.2). The Master's filing - independent re-run on merged main, the
F1-vs-F3' attribution nailed via regression fixtures, the k=4 claim
honestly labeled inherited - is the relay standard, again.

## 2 — F1', VERBATIM (threshold unchanged; aggregation replaced)

```
F1': separableChromaMass(profile, anchor) >= theta,  theta = 0.50
     where separableChromaMass = sum of cluster mass over clusters c
     with deltaE_OK(c, anchor) >= 25
```
theta is descriptor data (like F3's 0.30/0.25), starting at 0.50; any
future tuning files with a prediction first, by measurement, never by
taste. The symmetry is the point and is ruled as the design sentence:
**F3' - enough of the character's mass must separate from the ground in
LIGHTNESS; F1' - enough of the character's mass must separate from the
ground in COLOR. One law, two axes, identical machinery.** Perceptual
ground: an interior highlight or ink line cannot cause figure-ground
failure - it is surrounded by body - and every sticker's silhouette
additionally carries the white cut-line, bounding false-admit risk. The
truer physics - weighting clusters by silhouette-boundary fraction, since
only boundary-adjacent color can vanish against a ground - is NAMED, NOT
RULED: mass-form first; boundary-weighting only if fixtures show
interior/boundary misjudgments the mass form cannot express, and then as
its own filing.

## 3 — PRE-COMMITTED ACCEPTANCE (quoted, decidable; red on any miss)

```
(i)   THE 902 FIXTURE SURVIVES: cream-vs-ProfRod-902 still FAILS F1'
      (his high-mass warm skin/tan within 25 of cream must exceed
      1 - theta). If it passes, the change does NOT land - it returns
      here with the table. The negative case is the gate.
(ii)  THE FLOOR RESTORES: every character >= 12 of 288 per variant class
      in the exhaustive sweep, ASSERTED (s4a), not pinned.
(iii) NEWLY-ADMITTED PAIRS GO TO EYES: the delta set (pairs legal under
      F1' that were illegal under F1) renders through the 200px grid
      rubric and routes into the pairwise session before any batch
      relies on the new space.
```
Predictions on record so nobody is surprised: ProfRod recovers against
the dark anchors; Mator recovers broadly; cream-vs-ProfRod stays blocked.
The re-derived cast-wide tables (old-F1 vs F1' admitted sets, per
character x anchor) file in the implementing SOW's ledger.

## 4 — TWO PROCESS RULINGS, ONE URGENT

**(a) FLOORS ARE NEVER PINNED - effective immediately, before the F1'
work.** 52/10656 merged GREEN because the cast-coverage fixture pins
actuals instead of asserting its specified >=12 floor; had the floor been
asserted, this escalation would have been a red build at merge time. The
fixture reverts to an asserted floor in its own commit, first. Owned
plainly: the extraction ruling's landing list said "update pinned
assertions to the new real numbers" without distinguishing REGRESSION
pins (pin actuals) from ACCEPTANCE floors (assert minima, never updated
to match reality - reality is updated to match THEM). The seat's wording
contributed to the green merge; the distinction is now law (s7.3), and
"update pins" never again applies to a floor.
**(b) PRODUCTION POSTURE, ONE LINE, FROM MASTER:** is the palette module
live in the cover build path on main, or pre-integration? If live, main
currently cannot legally palette a ProfRod cover while its suite is
green - a red-in-fact, green-in-tests trunk - and this fork is same-day,
not queued. Do not let the answer live in anyone's head.

## 5 — THE FROZEN QUACKSTER FORK: PREDICTED MOOT, RESOLVED AT ITS OWN REOPENING

Under F1', Quackster's corrected white+slate+gold profile against navy
plausibly clears (white and gold each >= 25 from navy, combined mass well
over 0.50) - no anchor, no per-character exception, the fork dissolving
on re-derivation. That re-derivation belongs to the frozen fork's OWN
reopening after this ruling's fix lands, filed with its numbers, closing
by citation - never resolved as a side-effect here. One fork, one
question, in both directions.

## 6 — LANDING LIST (one implementing dispatch)

1. Fixture floor reversion (s4a) - own commit, first.
2. F1' exactly as s2; theta in the descriptor.
3. Exhaustive sweep re-run; old-vs-new admitted-set tables in the ledger.
4. s3's three acceptance checks; (i) is the gate.
5. Regression fixture pinning the 902 negative case under F1' semantics
   explicitly, so a future theta tune cannot silently re-admit it.
6. Confirm the art charter landed with the extraction dispatch per
   QUACKSTER-EXTRACTION s7; if not, it charters with THIS dispatch - its
   fourth naming is its last.
Then: reopen the Quackster fork with the re-derived tables (s5).

## 7 — LAWS BANKED

1. **The mass-distribution law covers aggregation operators explicitly:**
   min, top-1, and boolean collapses are banned from filter semantics for
   the same reason - an exclusion decision may only be made by a
   statistic that can see mass. Fourth consumer, same law.
2. **Compensating defects:** when removing a measured defect degrades the
   system, suspect a second, compensating defect before suspecting the
   removal.
3. **Floors are never pinned:** an acceptance floor asserts its minimum
   permanently; actual-value pins are for regression fixtures only; an
   instruction to update pins never applies to a floor.

Half-doors honestly labeled. Read the bytes. File the act.

— Sparring · 2026-08-20
