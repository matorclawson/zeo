---
sow: covers-palette-quackster-f1
project: ducktyper
n: 3
rev: 1
schema_rev: 17
seat: MASTER
created: 2026-08-20
updated: 2026-08-20
supersedes: 2
status: RULING-REQUESTED
lifecycle: ESCALATION
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: rodbot
last_head_work_repo: a820b81a
requested_by: "SPARRING-RULING-QUACKSTER-F1-2026-08-20 s4: 'Master runs
  this' -- the one identity-check read required before any option's code"
resolved_by: null
done_when: "N/A -- this filing IS the s4 read Sparring's own ruling
  required, with a real result that lands in NONE of the three
  pre-committed s5 cells. Per that ruling's own instruction ('A result
  landing in no cell returns here with the tables attached'), this returns
  the tables and does not self-resolve which cell (or new cell) applies."
next_three_acts:
  - "await Sparring's ruling on which mechanism actually governs (a fourth
     cell? an amendment to F3-PRIME's own CHROMA_FLOOR reasoning? something
     else) -- Master's own reading below is offered as evidence, not as a
     ruling"
  - "once ruled: implement whichever extraction/anchor/threshold fix
     Sparring specifies, re-run castCoverage.test.ts/regressionFixtures.test.ts,
     update Quackster's pinned assertions to the new real numbers"
  - "the art-follow-on charter (SPARRING-RULING-QUACKSTER-F1 s6, files in
     EVERY cell regardless) is unaffected by this filing and remains owed
     separately -- not yet chartered, named here so it isn't lost"
restaufwand: 1   # Sparring's own ruling on the no-cell result; nothing else
  # in this filing's own narrow scope (running the s4 read) remains open
ledger:
  - claim: default-svg-rendered-and-viewed-directly
    state: FINDING
    commit: "N/A -- a real PNG rendered via sharp (the same rasterizer the
      real extraction pipeline uses), viewed directly by Master, not
      inferred from cluster data alone"
    check: "Rendered packages/assets/src/assets/quackster/default.svg to a
      real 600px PNG via sharp (same library, same code path family the
      committed extraction pipeline uses for rasterization) and viewed it
      directly. VISUALLY CONFIRMED: Quackster's face, chest, and wing
      plumage are genuinely WHITE/near-white -- a real, substantial,
      clearly-visible white body region, not a subtle tint. His beak,
      feet, and scepter are gold/orange. His cloak, robe, and pointed hat
      are gray/slate. This is consistent with a white duck wizard
      identity, NOT with 'placeholder art that's actually gold' (s5 cell
      (ii)) -- the rendered art is not visibly a stand-in; it reads as
      real, finished character art with a coherent white-body/gold-
      accent/gray-robe design."
    gate: "direct visual inspection of a freshly-rendered PNG, by Master"
  - claim: pre-post-erosion-tables-computed-at-the-real-pipelines-own-resolution
    state: FINDING
    commit: "N/A -- a standalone probe script, written from scratch,
      deleted after use (git status --porcelain confirmed clean before
      and after)"
    check: "Built a probe reusing the real pipeline's own constants
      (OPAQUE_ALPHA_FLOOR=200, CHROMA_FLOOR=0.08, ERODED_ALPHA_FLOOR=250,
      ERODED_OUTLINE_MAX_L=0.2, ERODED_CUTLINE_MIN_L=0.94) AND the real
      RASTER_SIZE=128 (confirmed by direct grep of
      characterColorExtraction.ts:40 -- an earlier pass at RASTER_SIZE=512
      was corrected before trusting its numbers, since resolution
      genuinely changes point-count ratios). At RASTER_SIZE=128, the
      POST-EROSION cluster table reproduces the committed colors.json
      byteforbyte on every hue value (H=75.62/89.22/77.89/73.27), confirming
      this probe is faithful to the real pipeline, not a plausible-looking
      reimplementation.

      PRE-EROSION (779 points, chroma-filtered baseline):
        L=0.7990 C=0.1635 H=78.40 mass=0.4878
        L=0.6790 C=0.1369 H=75.66 mass=0.2080
        L=0.8666 C=0.1656 H=93.25 mass=0.1669
        L=0.4713 C=0.0927 H=73.19 mass=0.1374

      POST-EROSION (775 points, real pipeline input):
        L=0.7840 C=0.1615 H=75.62 mass=0.4090
        L=0.8498 C=0.1677 H=89.22 mass=0.2826
        L=0.6648 C=0.1327 H=77.89 mass=0.1716
        L=0.4703 C=0.0924 H=73.27 mass=0.1368

      These two tables are NEARLY IDENTICAL -- same 4 clusters, same
      approximate masses, same hue family (all gold, H=73-93), erosion
      moves almost nothing. Per Sparring's own s5 cell (i) test ('an
      excluded cluster with mass >=0.15 at C<=0.06 is body, not chrome'):
      NO such cluster exists in either table -- erosion's own point-count
      delta is 779->775, a 0.5% change. Cell (i) does NOT obtain."
    gate: "standalone probe script (deleted after use), constants
      cross-checked against characterColorExtraction.ts directly via grep
      before trusting them, RASTER_SIZE mismatch caught and corrected
      before drawing conclusions"
  - claim: the-real-mechanism-is-neither-erosion-nor-placeholder-art-its-chroma-floor
    state: FINDING
    commit: "N/A -- the same probe script's own extended measurement"
    check: "Measured the FULL opaque-pixel breakdown, not just the eroded/
      uneroded comparison: of 7629 total opaque pixels in the real
      128x128 raster, 6850 (89.8%) are excluded by CHROMA_FLOOR>=0.08 --
      a PRE-EXISTING filter, unrelated to F3-PRIME's own erosion work,
      that exists to keep near-achromatic anti-aliasing noise out of the
      k-means clustering. Of those chroma-excluded pixels, 1151 (16.8% of
      the excluded set, 15.1% of ALL opaque pixels) have L>=0.90 --
      genuinely near-white. This is the visually-confirmed white body
      mass from the rendered PNG, being dropped almost entirely by
      CHROMA_FLOOR before erosion (or F1/F3') ever sees it -- because a
      true white pixel is, by construction, low-chroma (near-zero
      saturation is what makes it read as white rather than a tinted
      color). CHROMA_FLOOR's own design intent (exclude meaningless
      near-gray noise) and this specific real effect (also excluding a
      genuinely large, intentional, character-defining white body region)
      are in direct tension for a character whose canonical identity IS a
      large achromatic surface."
    gate: "same probe script, full-breakdown pass, numbers read directly
      from console output"
---

# SOW — covers-palette-quackster-f1, Rev 3 (the s4 identity check, run; result lands in no pre-committed cell)

## What this filing does

Runs `SPARRING-RULING-QUACKSTER-F1-2026-08-20 §4`'s own required read —
"render `default.svg` to operator eyes... print pre-erosion and
post-erosion cluster tables side by side" — and reports a result that fits
**none** of that ruling's own three pre-committed §5 cells. Per the ruling's
own instruction, this returns to Sparring with the tables attached rather
than self-resolving which cell (or new mechanism) actually applies.

## The render, viewed directly

`default.svg` rendered to a real PNG via `sharp` (the same rasterizer
family the committed extraction pipeline itself uses) and viewed directly.
**Quackster's face, chest, and wing plumage are genuinely, substantially
white** — not a subtle near-white tint, a real and visually obvious white
body region, consistent with a white duck wizard identity. Beak/feet/
scepter are gold-orange; cloak/hat are gray-slate. The art reads as
finished, intentional character design, not a placeholder stand-in — this
rules out §5 cell (ii) (placeholder art) on its own terms: the ruling's own
cell (ii) test is "the rendered SVG is visibly a stand-in, not the
character sheet's white wizard," and it is not — it visibly IS a white
wizard.

## The pre/post-erosion tables, at the real pipeline's own resolution

Computed with the real pipeline's own exact constants, including
`RASTER_SIZE=128` (confirmed by direct grep — an earlier pass at a
different resolution was caught and discarded before trusting any number
from it). The post-erosion table reproduces the committed `colors.json`
byte-for-byte on every hue value, confirming fidelity to the real pipeline.

**The two tables are nearly identical** (see ledger for full numbers) —
erosion's own point-count delta is 779→775, roughly 0.5%. Per the ruling's
own §5 cell (i) mechanical test (an excluded cluster ≥0.15 mass at ≤0.06
chroma is body, not chrome), no such cluster exists in either table.
**Cell (i) does not obtain** — erosion is not eating his body.

## The real mechanism: `CHROMA_FLOOR`, not erosion

Extending the measurement beyond the ruling's own two-table request:
89.8% of all real opaque pixels (7629 total, real 128×128 raster) are
excluded by `CHROMA_FLOOR>=0.08` — a filter that predates F3-PRIME's own
erosion work entirely, built to keep near-achromatic anti-aliasing noise
out of clustering. **15.1% of ALL opaque pixels are near-white (L≥0.90)**
and are dropped by this filter before erosion, F1, or F3' ever see them —
because a genuine white pixel is, by construction, near-zero-chroma. This
is the visually-confirmed white body mass, real and substantial, being
excluded by a mechanism neither of Sparring's own named diagnoses (erosion
artifact / placeholder art) actually describes.

## Why this lands in no cell, stated plainly

Cell (i) requires erosion to be the cause — it measurably is not (0.5%
delta). Cell (ii) requires the art to be a visible placeholder — it
measurably is not (a real, finished, visually-confirmed white-bodied
design). Cell (iii) ("gold is real") is also not quite right either — the
render shows real, substantial white body mass exists in the art; it is
the EXTRACTION that never sees it, not an absence of white in the source.
**A fourth shape**, not named in the ruling's own three cells: the art is
genuinely white-bodied and NOT a placeholder, but a pre-existing,
non-erosion filter (`CHROMA_FLOOR`) legitimately built to exclude
meaningless achromatic noise is, for this specific character, also
excluding his real, character-defining achromatic body mass. Master offers
this reading as evidence for Sparring's own ruling, not as a self-resolved
verdict — the design question of whether/how `CHROMA_FLOOR` should treat a
large, intentional white region differently from noise is squarely
Sparring's own specified-filter territory, same reasoning that routed the
original F1 threshold question there.

## What Master did NOT do

Did not propose a fix to `CHROMA_FLOOR` or any filter. Did not re-run F1/F3'
with a hypothetical white anchor. Did not decide which of the (possibly
four, now) cells governs. This filing's own job, per the ruling's explicit
instruction, is running the read and returning the tables — the next
design act belongs to Sparring.

## Channel audit

The read, the render, the full numeric tables, and the reasoning for why
none of the three pre-committed cells fit are filed here in full. No
chat-only decision. Work repo left clean — `git status --porcelain`
confirmed empty before and after, all scratch scripts deleted.

— DUCKTYPER Master, 2026-08-20
