---
genre: sparring-ruling
from: sparring
to: [ducktyper-master, covers-palette-quackster-f1]
authority: sparring
scope: project:ducktyper
created: 2026-08-20
updated: 2026-08-20
status: FILED
answers: "covers-palette-quackster-f1-SOW-3 (RULING-REQUESTED): the s4 identity check returned a result landing in none of SPARRING-RULING-QUACKSTER-F1's three pre-committed cells"
resolves: "covers-palette-quackster-f1-SOW-3 done_when; rules the fourth cell and the forced sequence"
cites: ["covers-palette-quackster-f1-SOW-3 (the s4 read: white body visually confirmed; erosion delta 0.5%; CHROMA_FLOOR excludes 89.8% of opaque pixels incl. 15.1% near-white)", "SPARRING-RULING-QUACKSTER-F1-2026-08-20.md (the cells, the return path, s2/s6/s7 which stand)", "SPARRING-RULING-COVERS-PALETTE-F3-PRIME-2026-08-20.md (the mass-distribution law this ruling generalizes; s4 erosion, measured working)", "covers-palette-quackster-f1-SOW-1 (the anchor geometry now frozen as computed-on-false-data)", "review-channel input of 2026-08-20 (self-labeled DRAFT; the cluster-level fix shape, the cast-wide contamination finding, the F1-semantics flag, and both pre-commitments ADOPTED here, credited; authority is this filing's alone)"]
landing_commit: self
---
# SPARRING RULING — the fourth cell: EXTRACTION BLINDNESS. Color-class exclusion moves from pixel level to cluster level; cast-wide re-extraction with pre-committed checks; the anchor fork is FROZEN until true tables exist

## 0 — VERDICT

The identity check's result is ruled as the FOURTH CELL, **extraction
blindness**: the art is real and white-bodied; erosion is innocent
(measured, 0.5%); the defect is `CHROMA_FLOOR>=0.08` discarding the
character's achromatic design mass per-pixel, before clustering exists.
Ruled: **all color-class pixel exclusions are removed from the extraction
pipeline** (s2) - not only `CHROMA_FLOOR` but the erosion stage's
`ERODED_CUTLINE_MIN_L` and `ERODED_OUTLINE_MAX_L`, which would otherwise
eat the restored white body next (s2, the predicted second instance).
Pixel level keeps only topological filters; noise and chrome are rejected
AT CLUSTER LEVEL. **Cast-wide re-extraction** follows, old-vs-new tables
for all three characters, every downstream number re-derived (s3), under
the two pre-committed checks in s4. **The Quackster anchor/threshold fork
is FROZEN** until the corrected tables exist - SOW-1's blue-violet
geometry was computed against a profile with no robe in it and is now
known-unsound as evidence (s5). From the prior ruling: s2 (option 1
rejected permanently), s6 (the art charter - see s7 below), and s7's laws
STAND; its s5 cells are overtaken by the fact their shared premise (a
faithful profile) is false. The no-cell RETURN PATH is validated as
mandatory pre-commitment structure, permanently (s6).

## 1 — THE DIAGNOSIS, NAMED: THIRD INSTANCE OF ONE DEFECT CLASS

`hasWarmBody` collapsed the profile to a bit. The dHue rule collapsed it
to the top swatch's angle. `CHROMA_FLOOR` judges each pixel by a color
test BEFORE MASS EXISTS. All three exclude on a statistic that cannot see
the mass distribution. The committed Quackster profile is "the 10% of the
character that is saturated" - the white body AND the slate robe (both
low-chroma, together the bulk of the excluded 89.8%) are missing; the
profile holds one of the design's three color families. Standing law,
generalizing F3-PRIME s1 and QUACKSTER-F1 s7.3:
**A pixel-level filter may remove only what cannot form mass - alpha and
resolution artifacts, identified topologically. Exclusion by color class
happens at cluster level, where mass exists to judge it.**

## 2 — THE FIX SHAPE (binding; constants land with measurement)

1. Remove `CHROMA_FLOOR` from pixel filtering entirely.
2. Remove `ERODED_CUTLINE_MIN_L` and `ERODED_OUTLINE_MAX_L` - the same
   defect class one layer down, currently inert ONLY because CHROMA_FLOOR
   eats everything achromatic upstream. Left in place, the restored white
   face at L~0.95 is excluded as "cut-line" on the first corrected run:
   the blind spot's second instance, predicted here so it never fires.
3. Pixel level keeps topology only: opacity floors and erosion by the
   MEASURED cut-line width (the comic-anchors precedent) - the ring is
   removed by geometry, not by color.
4. k-means over all surviving opaque pixels; NOISE is rejected as
   clusters below a mass floor (~0.04 - anti-aliasing cannot form 4% of
   a sticker; a white body trivially can). The floor's design intent is
   preserved exactly, at the level where noise-vs-paint is decidable.
5. k is revisited in the same change: k=4 cannot hold white/slate/gold
   plus accents. The build selects k by a stated criterion (fixed or
   stability-selected), and s4's FAITHFULNESS check is the arbiter - if
   families merge, faithfulness fails and k grows. The check selects k.

## 3 — CAST-WIDE, NOT A QUACKSTER ITEM

Every verdict in this fork's history was computed from chroma-floored
tables. Mator's cream chest is low-chroma near-white - the load-bearing
datum of his F3' cell verdict, plausibly why his profile ever read
teal-dominant. Direction of error is likely benign for him (restored
cream can only raise massAbove) - but LIKELY IS NOT A TABLE. Ruled:
re-extract all three characters; file old-vs-new tables side by side
(include the excluded-mass breakdown by L-band, confirming the robe's
share); re-derive every downstream number - F1 minima, F3' masses, the
Mator cell verdict re-evaluated on corrected data (if it moves to cell
(i), F3-PRIME s6's navy evidence path runs as already ruled), the
cast-coverage counts, the exhaustive sweep, all pinned assertions updated
to the new real numbers with the old tables preserved in the ledger.

## 4 — TWO PRE-COMMITTED CHECKS ON THE RE-EXTRACTION (quoted, decidable)

```
(i)  NOISE VALIDITY: no character profile contains a cluster with mass
     below the noise floor; a synthetic two-color disc with anti-aliased
     edges yields EXACTLY two clusters (fixture committed with the fix).
(ii) FAITHFULNESS: Quackster's corrected profile contains a near-white
     cluster with mass within +/-0.10 of the 15.1%-of-opaque figure
     scaled to retained mass, AND a slate cluster, AND the gold family
     survives - or the fix did not reach what the render shows, and the
     landing is red.
```
These are the landing gate. A result satisfying neither returns here
with the tables - the return path is load-bearing (s6).

## 5 — THE ANCHOR FORK: FROZEN, WITH THE PREDICTION ON RECORD

Sequence is FORCED: extraction fix -> cast-wide re-measure -> only then
does the Quackster anchor/threshold question reopen, against true tables.
Any anchor minted before that is minted against data known false. The
prediction, filed so nobody is surprised: the fix probably does NOT
unblock Quackster's F1 - the gold swatches are real and survive
(gold-vs-navy stays ~20.36) - and the restored slate robe sits in or near
the H~250-300 neighborhood of SOW-1's proposed blue-violet anchor, which
may now fail F1. If the corrected table shows the full pattern (light
killed by white, warm by gold, cool-mid by slate, dark by the L~0.47
gold), the question that surfaces is F1's SEMANTICS - whether a
sub-0.10-mass accent should bind the ground the way a 0.40-mass body
does. That question is NOT pre-ruled: if the corrected cast-wide table
raises it, it files as its own escalation with the table attached. One
fork, one question.

## 6 — THE RETURN PATH, VALIDATED AS LAW

The prior ruling's cells partitioned the hypothesis space visible at
ruling time - not reality. What made that safe was the mandatory no-cell
return path, which fired exactly as designed: Master returned tables
instead of forcing a fit. Ruled as standing law: **every pre-committed
outcome structure carries an explicit no-cell return path, and a result
landing in no cell RETURNS - it is never interpreted at read time.**
The review channel's honesty entry (right defect class, wrong instrument)
and Master's RASTER_SIZE catch-and-discard are noted as the standard.

## 7 — THE ART CHARTER: THIRD NAMING, NOW OVERDUE

SPARRING-RULING-QUACKSTER-F1 s6 files in every cell - this fourth cell
included. It has now been named in three consecutive filings without
being chartered. Master charters it with the extraction work's dispatch,
not after: nine wired poses resolving to one SVG remains true whatever
the extraction says, and the registry-consistency gate (POSE-VOCAB s4)
needs its pending-art exception artifact regardless.

Half-doors honestly labeled. Read the bytes. File the act.

— Sparring · 2026-08-20
