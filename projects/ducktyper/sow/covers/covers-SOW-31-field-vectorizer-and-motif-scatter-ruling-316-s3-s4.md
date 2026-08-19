---
sow: covers
project: ducktyper
n: 31
rev: 1
schema_rev: 17
seat: STREAM
created: 2026-08-19
updated: 2026-08-19
supersedes: 30
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-covers-field-motif
branch: covers/field-motif-ruling-316
last_host: rodbot
last_head_work_repo: 8af55a00351ac0d84650a0b6abfd6d5674d92e3c
requested_by: "ruling: 316"
resolved_by: null
done_when: |
  RULING-316's own conformance clause, items 2-3 of its dispatch order
  (§7): the marching-squares linear-interpolation field fix (§3) and the
  Poisson-disk motif scatter (§4), each proven against a fresh re-render
  of real covers named in RULING-316 §1 (902 for the field; 907/910 for
  the motif scatter), viewed directly. NOT this SOW's own scope: §2
  (assertCover gate), §5 (selection algorithm), §6 (composeWorld/scene-
  hero) -- confirmed disjoint from the concurrent covers stream working
  gate/relevance.ts and scene-hero gating in a separate worktree
  (ducktyper-covers-defect-pass-3); packages/covers/src/coverFrame/gate/
  was not touched by this filing.
  1. Field: marchingSquaresBand (vectorField.ts) now interpolates every
     boundary vertex along the real, reconstructed per-corner scalar
     neighborhood toward the real local band-boundary threshold
     (recovered from posterizeQuantile's own rank cuts, read-only),
     rather than snapping to the raw grid corner. Axis-aligned edge
     fraction measured on real seeds (902/907/910/917/42/1/2/3):
     ~0.05-0.08, well under RULING-316's own 0.35 bar (pre-fix baseline
     on 902: 0.79). Regression-guarded in vectorField.test.ts.
  2. Motif: KandinskyObject (a Kandinsky composition confined to a
     single bounded `rect`) is DELETED per RULING-316 §7's own
     instruction ("delete the region-with-contents component entirely").
     Replaced by KandinskyScatter + worldMotif.ts's own
     scatterMotifsAcrossCanvas: a Poisson-disk (hard-core spacing) point
     process across the FULL canvas, GP-adjacent density-thinned, masked
     by the archetype's own real title/character/chrome/badgeReserve
     rects. Regression-guarded in the new worldMotif.test.ts (hard-core
     spacing, reservation masking, no rectangular density step >3x) and
     WorldScene.test.tsx (no bounded-panel shape, updated for the new
     component).
  Both proven against fresh re-renders (episodes 907/910, both named in
  RULING-316 §1 for these exact defects) via the real cover-batch
  pipeline, viewed directly as PNGs -- not code-read alone. Also
  reconfirmed via packages/covers/scripts/verify-no-panel-containers.mjs
  (RULING-309 §3 item 3's own real Remotion-render sweep): 15/15
  archetype x aspect combinations, zero panel-shaped containers.
restaufwand: 0   # both chartered items (§3, §4) landed, tested, and
  # re-verified against real renders this session. §2/§5/§6 remain
  # separately chartered, not silently deferred -- named explicitly in
  # RULING-316's own conformance clause as follow-on work, not part of
  # this filing's scope.
next_three_acts:
  - "Master/operator merge review: two commits on
     covers/field-motif-ruling-316 (0d03865e field fix, 8af55a00 motif
     scatter), pushed to origin, pre-push dt verify passed clean across
     the whole monorepo -- ready for Master's own merge act (RULING-007:
     a stream pushes, does not merge)."
  - "RULING-316 §5 (relevance-in-filter -- candidate enumeration should
     FILTER by tag match, not just weight it) and §6 (composeWorld,
     scene-hero re-enable precondition) remain open, separately
     chartered per RULING-316's own conformance clause -- not this
     SOW's scope, not silently absorbed here."
  - "A real 20-cover acceptance batch against RULING-316 §8's own bar
     (5x4 at 200px, zero panels, zero staircased fields, >=5 at 930's
     own level) has not been run this session -- the 7-episode batch
     (901/902/907/910/917/925/930) was re-rendered and viewed directly
     as this SOW's own evidence, but the full 20-cover bar is a
     separate, larger acceptance act RULING-316 §8 names for 'the next
     batch,' not a requirement of this narrower §3/§4 dispatch."
ledger:
  - claim: field-vectorizer-linear-interpolation-lands-and-clears-035-bar
    state: SHIPPED
    commit: ducktyper@0d03865e
    gate: "npx vitest run packages/covers/src/coverFrame/vectorField.test.ts"
    check: "BEHAVIORAL: axis-aligned edge fraction measured directly on
      8 real seeds (902/907/910/917/42/1/2/3) via a standalone script
      calling vectorizeField with real flowFieldMagnitudeAsScalarField
      inputs -- all in the 0.05-0.08 range, vs RULING-316's own 0.35 bar
      and 0.79 pre-fix baseline on 902. Real re-render of episode 907
      (packages/comic-episodes/scripts/render-cover-batch.mjs
      --only=901,902,907,910,917,925,930 --pipeline=v3, real
      SA_MEDIA_ROOT output) viewed directly (Read tool on the PNG): the
      two-shade field-band boundary reads as a smooth, curved, organic
      contour with no visible pixel-art staircase, at both full
      resolution and the 200px thumbnail RULING-297's own acceptance
      scale. vectorField.test.ts's own new describe block
      ('RULING-316 §3: field edges read as smooth contours, not a
      staircase') asserts <0.35 across all 8 seeds as a real regression
      guard, not just eyeballed -- 13/13 tests in that file pass."
  - claim: motif-scatter-full-canvas-poisson-disk-replaces-bounded-box
    state: SHIPPED
    commit: ducktyper@8af55a00
    gate: "npx vitest run packages/covers/src/coverFrame/worldMotif.test.ts packages/covers/src/coverFrame/WorldScene.test.tsx && npx tsx packages/covers/scripts/verify-no-panel-containers.mjs"
    check: "BEHAVIORAL: KandinskyObject deleted from WorldScene.tsx,
      CoverArchetype.tsx's two call sites (object-hero, split) both
      switched to KandinskyScatter with the real archetype reservation
      rects (geo.title/character/chrome/badgeReserve). Real re-render of
      episodes 907 and 910 (both named in RULING-316 §1 for 'motif
      cluster clipped to a rectangle') viewed directly: shapes scatter
      across the FULL frame top-to-bottom, correctly avoid the title
      scrim and character sticker, no visible rectangular cluster
      boundary anywhere -- the opposite of the panel-clip defect.
      packages/covers/scripts/verify-no-panel-containers.mjs (a real
      Remotion-render sweep, RULING-309 §3 item 3's own binding
      assertion) re-run fresh: 15/15 archetype x aspect combinations,
      zero panel-shaped containers, including all 3 object-hero and all
      3 split combinations this fix touches. worldMotif.test.ts (new, 9
      tests) asserts determinism, hard-core spacing, reservation
      masking, and no rectangular density step >3x on the scatter
      function's own real output -- including a self-proof that the
      density-step check itself DOES fire on a synthetic bounded
      cluster, not a helper that never triggers. A real, measured
      DEFAULT_MAX_MOTIFS regression was found and fixed during this
      session's own verification (140 silently truncated the natural
      ~165-motif saturation point on a 1080x1920 canvas, producing an
      artificial density thinning toward one edge) -- raised to 220."
  - claim: full-repo-gate-clean
    state: SHIPPED
    commit: ducktyper@8af55a00
    gate: "dt hygiene-check && npm run typecheck && dt lint-ci && npm test (pre-push hook additionally ran full dt verify)"
    check: "BEHAVIORAL: dt hygiene-check (clean), npm run typecheck
      (clean across every workspace after dt content-gen -- @sa/image's
      content-collections typecheck gap was a pre-existing environment
      state, not caused by this filing, confirmed by reproducing then
      clearing it), dt lint-ci (ESLINT_STRICT=1 --max-warnings=0, clean
      across every workspace), npm test (245+84+42+20+100+7+... tests,
      every workspace, zero failures -- @sa/covers itself: 360/360).
      Additionally: git push triggered this repo's own pre-push hook,
      which ran the FULL dt verify gate (typecheck + lint-ci + test
      across the entire monorepo) automatically before accepting the
      push -- passed clean, branch landed on origin."
---

# SOW — covers, Rev 31 (RULING-316 §3/§4: field vectorizer + motif scatter)

## Why this exists

RULING-316 is Sparring's review of the 901/902/907/910/917/925/930 cover
batch: one at the 930 reference bar, two near it, four failing. The
structural read: every scene-hero failed, every face-hero succeeded
(RULING-311 item 2's own gap, someone else's dispatch, §2/§6 of this
ruling). This filing's own scope is narrower and disjoint: §3 (the field
vectorizer's staircase) and §4 (the motif scatter's panel-clip defect),
per the operator's own spawn instruction, with §2/§5/§6 explicitly named
out of scope (either the concurrent covers stream's own territory --
`gate/relevance.ts`, scene-hero gating, a separate worktree,
`ducktyper-covers-defect-pass-3` -- or future chartered work).

## §3: the field vectorizer staircase

`marchingSquaresBand` (vectorField.ts) traced the boundary of an
ALREADY-DISCRETE band-index grid (posterizeQuantile's own output), so
every contour vertex snapped to the raw grid corner (`gx/res`, exactly)
regardless of how close the underlying continuous field actually sat to
the band threshold at that point. Measured on cover 902 pre-fix: 79% of
field edge pixels axis-aligned -- an "8-bit pixel-art" read, not a design
decision.

**The fix, and the two reverted intermediate designs.** RULING-316's own
pseudo-code names the fix as "vertex = lerp along the edge by
(thr-a)/(b-a), not the cell corner" -- one line, in its own telling. In
practice this codebase's real architecture (cell-CENTER samples only, a
discrete not continuous grid driving band membership) needed three real
attempts to land correctly, each caught by a real, different failure
mode rather than assumed working:

1. **Slide the whole shared edge as a rigid unit.** Reverted: two
   perpendicular sides both nudged uniformly still meet at a square
   corner -- never actually breaks the right angle.
2. **Per-grid-line-segment interpolation, keyed by cell values.**
   Reverted: computed two DIFFERENT points for what should be one shared
   corner (the near end of a horizontal edge and the far end used
   different cell pairs), breaking `stitchEdgesIntoLoops`'s own
   exact-coordinate-match closure -- caught by a real regression in
   `vectorField.test.ts`'s own existing "closed with >=3 vertices" and
   "perturbation moves vertices" tests (2 of 11 failing), not assumed.
3. **One shared position per corner** (the version that shipped):
   reconstructs real per-grid-CORNER scalar values (bilinear average of
   the up-to-4 surrounding cells, since `sampleGrid` only samples cell
   centers), recovers the real per-band-boundary threshold from
   `posterizeQuantile`'s own rank cuts (read-only, never fed back into a
   `>` band-membership re-comparison -- `posterizeQuantile`'s own
   docstring already rules that specific move unsafe on tied/binary
   grids), and interpolates each corner ONCE, memoized, so every
   cell-side edge touching that corner reads the identical point. An
   early version of even this design used `thr = (a+b)/2` (the two
   corners' own self-midpoint) -- mathematically vacuous, since
   `(thr-a)/(b-a)` collapses to exactly 0.5 for any a,b, silently
   zeroing every nudge. Caught by a direct diagonal-segment count on
   cover 902's own real field (0 of 1155 raw segments diagonal), not the
   existing test suite, which is why the axis-aligned-fraction
   regression test is a real, added guard now, not an afterthought.

**Chaikin corner-cutting** (RULING-316 §3's own "optional polish," not
present in this codebase before this filing) is deliberately NOT added.
The linear-interpolation fix plus the existing RDP simplify +
`perturbEdgeArcLength` wedge-noise (both unchanged, per the ruling's own
"already exist and should stay as-is" framing) already produce a
genuinely organic contour -- confirmed by direct SVG render at 400px and
200px, not just the numeric fraction. Chaikin would round off exactly
the torn-paper irregularity `perturbEdgeArcLength` deliberately
introduces (RULING-297 §6).

**Measured result** (axis-aligned edge fraction, real seeds, default
options): 902=0.055, 907=0.075, 910=0.072, 917=0.072, 42=0.053 (plus
1/2/3 all under 0.09) -- all comfortably under RULING-316's own 0.35
bar. Regression-guarded in `vectorField.test.ts`'s new describe block.

## §4: the motif scatter

The motif rectangle recurred a fifth time on episode 907 alone because
`KandinskyObject` was architected as a region-with-contents: a real
Kandinsky composition (`composeKandinskyScene` -> `materializeShapes` ->
SVG), but confined to a single bounded `rect` (object-hero's/split's own
`subject` box). RULING-303/RULING-297's own prior fixes already deleted
the drawn border and added per-shape stroke + drop-shadow as the
legibility mechanism -- confirmed still not sufficient, since the
cluster's own rectangular SHAPE reads as an implicit, unbordered panel
regardless of density (RULING-316 §2.1: "the shape is the offence, not
the border").

**The fix.** `KandinskyObject` is deleted entirely (RULING-316 §7's own
instruction), replaced by `KandinskyScatter` (`WorldScene.tsx`) calling
`scatterMotifsAcrossCanvas` (`worldMotif.ts`, new): a Poisson-disk
(hard-core minimum spacing) point process across the FULL canvas,
thinned by a smooth density field, masked by the archetype's own real
reservation rects (`geo.title`, `geo.character`, `geo.chrome`,
`geo.badgeReserve` -- `archetypes.ts`'s own `ArchetypeGeometry` named
regions, not invented). Reuses `texture.ts`'s own proven
`poissonDiskGrain` Bridson accept/reject structure, extended with the
two-part accept predicate (reservation rects + density thinning)
RULING-316 §4's own pseudo-code names.

**Design decisions, stated and justified:**

- **Not calling `composeKandinskyScene` per point.** Checked first: its
  own internal `placeShape` computes each shape's `center` ITSELF
  (golden-focal-point-biased, collision-avoided against a canvas-scoped
  `existingCenters` list) -- there is no parameter to dictate an exact
  center, so it cannot be driven by an external point set without
  bypassing its own placement logic entirely, which would leave nothing
  of the composer actually reused for the one thing this fix needs
  control over (position).
- **A small local kind/style/color picker (5 kinds: circle, blob,
  diamond, starburst, boomerang), not a `@sa/dynamics` API extension.**
  The composer's own weighted-kind table (`DEFAULT_SHAPE_KIND_WEIGHTS`,
  11 kinds, brand-tuned) and its `resolveKind`/`pickStyleForKind`
  helpers are real, tuned logic but module-private -- not exported from
  `@sa/dynamics`'s public surface (confirmed by direct read of
  `composition/index.ts`'s own export list). Widening that package's
  public API is a decision belonging to whoever owns its own contract,
  not a side effect of a `@sa/covers`-only defect fix -- this module's
  own picker is deliberately small (real variety, not a duplicate of
  tuned brand logic this fix has no mandate to reproduce).
- **`materializeShapes`/`shapeToSVGPath` reused as-is** for the final
  geometry step (already proven, already what the deleted
  `KandinskyObject` used) -- only the PLACEMENT (center/size/kind/
  style/color per point) is built locally.
- `kandinskyCompositionForBox` (the earlier RULING-303 box-density fix)
  is left in place, still tested -- a real, pure, self-contained utility,
  not the actual defect (the defect is the cluster's SHAPE, not its
  density) -- but is no longer wired into the new scatter path.

**A real regression found and fixed during this filing's own
verification, not shipped silently.** `DEFAULT_MAX_MOTIFS` started at
140; a direct measurement showed a 1080x1920 canvas at the default 90px
spacing naturally saturates (Bridson's own walk runs out of room) at
~165 motifs -- 140 was low enough to silently truncate the walk before
it reached the far edge of a 9x16 canvas, producing an artificial
density thinning toward the bottom (caught by `worldMotif.test.ts`'s own
density-step regression test, not eyeballed). Raised to 220.

## Real render evidence (not code-read alone)

Re-rendered the real named batch (`901,902,907,910,917,925,930`,
`--pipeline=v3`) via
`packages/comic-episodes/scripts/render-cover-batch.mjs`, real
`$SA_MEDIA_ROOT` output (`/Users/rodbot/Documents/SA_Media/renders/
covers-v3-phase23-batch/`). Viewed `GRID.png`, `907.png`, `910.png`,
`902.200px.png`, `917.200px.png` directly (Read tool on the real PNGs,
not a description of expected output):

- **907** (`object-hero`, RULING-316's own "fifth review round"
  example): field bands read as smooth curved organic shapes, no
  visible pixel-art steps; motif shapes (circles, diamonds, starbursts,
  squiggles) scatter from the very top of the frame down through the
  title scrim area and past the character sticker to the bottom edge --
  no visible rectangular cluster boundary anywhere, correctly avoiding
  both the title text region and the character.
- **910** (`object-hero`, RULING-316 §1's own "motif cluster clipped to
  a rectangle; ... staircased field" citation): same result -- organic
  field contours, full-frame scatter, character/title untouched.
- **902/917 at 200px** (the real acceptance-viewing scale RULING-297
  established): both fixes hold up at thumbnail scale -- no staircase,
  no panel.

Independently re-confirmed via
`packages/covers/scripts/verify-no-panel-containers.mjs` (RULING-309 §3
item 3's own real Remotion-render sweep, edge-luminance-step sampling
against the real `subject`/`halfA`/`halfB` rects, NOT a static-markup
stub): 15/15 archetype x aspect combinations (`face-hero`, `object-hero`,
`split`, `silhouette`, `text-hero` x `9x16`/`1x1`/`4x5`) show zero
panel-shaped containers, including all 6 `object-hero`/`split`
combinations this fix directly touches.

## Files changed

- `packages/covers/src/coverFrame/vectorField.ts` -- `marchingSquaresBand`
  rewritten for per-corner linear interpolation; `vectorizeField`'s own
  header comment records the Chaikin decision.
- `packages/covers/src/coverFrame/vectorField.test.ts` -- new
  `describe("RULING-316 §3...")` block, axis-aligned-fraction regression
  guard across 8 real seeds.
- `packages/covers/src/coverFrame/worldMotif.ts` -- new
  `scatterMotifsAcrossCanvas` + helpers (`poissonDiskScatterPoints`,
  `nextBridsonCandidate`, `buildScatteredPlacements`, `densityFieldAt`,
  `inflateRect`, `rectContainsPoint`).
- `packages/covers/src/coverFrame/worldMotif.test.ts` -- new file, 9
  tests (determinism, hard-core spacing, reservation masking, maxMotifs
  ceiling, density-step regression + self-proof).
- `packages/covers/src/coverFrame/WorldScene.tsx` -- `KandinskyObject`
  deleted, `KandinskyScatter` added (full-canvas, reservation-masked).
- `packages/covers/src/coverFrame/WorldScene.test.tsx` -- updated for
  `KandinskyScatter`'s new signature; new reservation-masking test.
- `packages/covers/src/coverFrame/CoverArchetype.tsx` -- both call sites
  (`object-hero`, `split`) switched to `KandinskyScatter` with real
  reservation rects.
- `packages/covers/src/coverFrame/index.ts` -- export renamed.

## Gate

`dt hygiene-check` clean. `npm run typecheck` clean across every
workspace (after `dt content-gen`, which resolved a pre-existing
`@sa/image` content-collections gap unrelated to this filing). `dt
lint-ci` clean (`ESLINT_STRICT=1 --max-warnings=0`, every workspace).
`npm test` clean (every workspace; `@sa/covers` itself 360/360). Branch
pushed to `origin/covers/field-motif-ruling-316` -- the repo's own
pre-push hook additionally ran the FULL `dt verify` gate automatically
before accepting the push, and it passed clean.

`packages/covers/src/coverFrame/gate/` was never touched -- confirmed
disjoint from the concurrent covers stream's own active file scope
(`ducktyper-covers-defect-pass-3`, `gate/relevance.ts` and scene-hero
gating) per this dispatch's own instruction.

## Merge ritual

Per `.claude/WORK-REPO.md`: a stream pushes its own branch (RULING-007
clearance) but does not merge to `main` -- that is Master's own act.
Filed here as `READY-FOR-REVIEW`, stopping.

— ducktyper covers stream (AGENT, RULING-206), 2026-08-19
