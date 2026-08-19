---
sow: covers
project: ducktyper
n: 33
rev: 1
schema_rev: 17
seat: STREAM
created: 2026-08-19
updated: 2026-08-19
supersedes: 32
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-covers-assert-gate
branch: covers/assert-gate-ruling-316
last_host: rodbot
last_head_work_repo: c78d89d4059e52cc86b3f65322015dd469ea8d29
requested_by: "ruling: 316"
resolved_by: null
done_when: |
  RULING-316 §2's own conformance clause, §7 dispatch-order items
  2.1/2.2/2.4/2.8 first: a real assertCover() gate over the cover's own
  pre-render composition data, proven with real fixtures (a bad case
  that fails, a clean case that passes -- not merely typechecking).
  1. Step 0 (architecture): confirmed by direct read (coverBrief.ts,
     CoverArchetype.tsx, archetypes.ts, WorldScene.tsx, worldMotif.ts,
     CharacterSticker.tsx, vectorField.ts) that this codebase has NO
     baked CoverIR -- render goes CoverBrief -> React tree directly,
     computing geometry/field/motif data inline. RULING-316's own
     pseudo-code type (`.layers`, `.world`, `.character.anchors`, etc)
     has no literal equivalent. Built `CoverAssertionInput`, a
     lightweight pre-render descriptor assembled from the SAME pure
     functions the real compositor calls (ARCHETYPE_GEOMETRY,
     scatterMotifsAcrossCanvas's own placement output, vectorField's
     FieldBand[]) -- a documented bridge, not a literal transcription.
  2. 2.1 panel-container: a density-step check over a 6x10 grid
     (>3x step between adjacent cells with >=4 minimum count) catches
     an UNBORDERED but visually-rectangular motif cluster --
     complementary to, not a duplicate of, the existing
     verify-no-panel-containers.mjs (which only fires on a drawn
     border/wash's hard luminance edge; confirmed by direct read it
     cannot see a cluster of individually-organic shapes stopping at an
     invisible boundary). Plus a forward-looking full-canvas-clip
     regression guard (isFullCanvasClip) for a motif layer clip rect,
     since this codebase's real KandinskyScatter has no `clip` prop to
     check today.
  3. 2.2 scene-hero-void: FORMALIZES the existing enforcement
     (archetypes.ts's ENABLED_ARCHETYPES already excludes scene-hero;
     assertSceneHeroGatedOnProps already throws if it's re-enabled
     without a worldHasEnoughProps predicate) at instance/render-input
     time, rather than reimplementing it. Named explicitly in the code
     that RULING-316 §1's own "every scene-hero failed" reading is of
     an OLDER batch -- this repo's real v3-report.json shows 907/910
     shipped as archetype "object-hero", never literal "scene-hero".
  4. 2.4 crop-through-anchor: character's real effective on-screen
     bounding box (reconstructed from CharacterSticker.tsx's own
     overscale/anchoring math, since this codebase has no per-anchor
     hand/head/feet hit-box data) must be fully inside or fully outside
     the crop frame at a real margin, never straddling it.
  5. 2.8 orphan-path: every motif placement must stay within canvas
     bounds and outside every declared reservation rect -- the
     strongest available proxy given no scene-graph/layer-tagging
     exists on rendered SVG paths in this codebase.
  6. 2.7 chrome-missing: NOT duplicated. verify-chrome-presence.mjs
     already renders every ENABLED_ARCHETYPES x aspect combination for
     real and re-confirmed 15/15 passing on this branch (fresh run,
     not a stale citation). Exposed only a WEAK, opt-in structural
     companion (checkChromeDeclared) for assertCover's own pure
     pre-render context.
  7. 26 real fixture-based tests (assertCover.test.ts): a REAL bad case
     and a REAL clean case for every implemented item, grounded in this
     repo's own committed ARCHETYPE_GEOMETRY (object-hero's real
     subject rect for the box-cluster fixture) and the real 907/910/930
     v3-report.json data (archetype, faceAreaAt200px). Proves the gate
     discriminates -- caught and fixed two real self-inflicted bugs
     during development (an over-clumpy synthetic "clean" fixture, and
     a chrome check that false-failed every non-chrome fixture) rather
     than shipping either silently.
  8. Full repo gate: hygiene-check, typecheck (all workspaces),
     lint:ci (all workspaces, 0 warnings after 3 real fixes: an unused
     function, cognitive complexity 25->15, duplicate string literals),
     npm test (all workspaces, 0 failures) all pass clean on this
     branch. Pushed; pre-push hook (same full gate) passed. `dt verify`
     itself blocks earlier, at sfx-enum-check (RULING-008 F3 drift) --
     confirmed via direct check this drift is PRE-EXISTING on main
     itself, unrelated to @sa/covers or this filing, not something this
     stream's scope should fix under its own branch.
restaufwand: |
  0 for this filing's own chartered scope (§2 items 2.1/2.2/2.4/2.8,
  the §7 priority order). NOT chartered here, not silently absorbed:
  - RULING-316 §2 items 2.3 (title/character intersection), 2.5
    (unmotivated-weather), 2.6 (field-bands-indistinct -- the real fix
    for the underlying staircase landed in the parallel
    covers-field-motif stream, SOW-31/32; an assertCover-level
    band-contrast check itself was not built here, lower priority per
    §7), 2.9 (phash-too-close-to-recent -- real machinery already
    exists via gate/candidates.ts's phashDistanceToRecent + phash.ts,
    not wired into assertCover's own composed function).
  - This gate is NOT yet wired into any real call site (a batch script,
    a future selectCover). It is a real, tested, exported module
    (packages/covers/src/coverFrame/gate/assertCover.ts, re-exported
    from gate/index.ts) ready to be called, not yet actually called
    from the render pipeline -- RULING-316 §5's own selectCover is
    itself unbuilt (separately chartered, dispatch order item 5/6),
    so there is no real call site to wire into yet without inventing
    one out of scope.
  - The CharacterAnchor design (one coarse "character" bounding-box
    anchor, not RULING-316's 4-anchor hand/head/feet/prop wishlist) is
    a named, documented gap: this codebase has no per-anchor hit-box
    data anywhere, and building one is a real feature, not something
    this gate's own scope covers.
next_three_acts:
  - "Master/operator merge review: one commit on
     covers/assert-gate-ruling-316 (c78d89d4), pushed to origin,
     pre-push dt verify (hygiene-check + lint:ci + typecheck + test,
     the git-hook's own gate) passed clean across the whole monorepo --
     ready for Master's own merge act (RULING-007: a stream pushes,
     does not merge). dt verify's own Makefile chain blocks earlier at
     sfx-enum-check, confirmed pre-existing on main and unrelated to
     this filing -- Master should verify that independently before
     merge, not treat it as this filing's own regression."
  - "RULING-316 §2 items 2.3/2.5/2.6/2.9 remain open per the priority
     order in §7 (\"items 1-3 first\"; this filing is item 1's own
     2.1/2.2/2.4/2.8 subset) -- separately chartered follow-on, not
     silently deferred."
  - "assertCover is not yet wired into a real call site. Once RULING-316
     §5's own selectCover (dispatch order item 5) or a batch script
     needs a pre-render gate, it should call buildCoverAssertionInput +
     assertCover/assertCoverOrThrow from
     packages/covers/src/coverFrame/gate/assertCover.ts (re-exported
     from gate/index.ts) rather than reinventing the check."
ledger:
  - claim: assertcover-2-1-panel-container-density-step-discriminates
    state: SHIPPED
    commit: ducktyper@c78d89d4
    gate: "npx vitest run packages/covers/src/coverFrame/gate/assertCover.test.ts"
    check: "BEHAVIORAL: hasRectangularDensityStep run against two real
      fixtures -- a box-cluster fixture confined to object-hero's own
      real, committed ARCHETYPE_GEOMETRY subject rect
      ({x:0.12,y:0.28,w:0.76,h:0.44}, the exact box the pre-fix
      KandinskyObject rendered into per this repo's own git history)
      correctly trips the >3x step (measured step values printed in
      test output, all well above 3.0x); a full-canvas jittered-grid
      scatter fixture correctly does NOT trip it. Composed through
      assertCover() end to end, not just the raw detector function.
      Also confirmed against real, currently-passing
      verify-no-panel-containers.mjs (15/15, fresh run on this branch)
      that the two checks are complementary, not duplicative -- that
      script's own edge-step detector cannot see this defect class by
      design (documented in assertCover.ts's own header)."
    gate2: "npx tsx packages/covers/scripts/verify-no-panel-containers.mjs
      -- 15/15 archetype x aspect, re-run fresh on this branch, still
      passing (not a stale citation)."
  - claim: assertcover-2-2-scene-hero-void-formalizes-existing-enforcement
    state: SHIPPED
    commit: ducktyper@c78d89d4
    gate: "npx vitest run packages/covers/src/coverFrame/gate/assertCover.test.ts"
    check: "BEHAVIORAL: confirmed by direct read of archetypes.ts before
      writing any new logic that ENABLED_ARCHETYPES already excludes
      scene-hero and assertSceneHeroGatedOnProps already throws on an
      unguarded re-enable. assertCover's own checkSceneHeroVoid is a
      formalization at instance-time (SCENE_HERO_MIN_PROPS imported
      from archetypes.ts, not re-declared), not a parallel
      reimplementation. Tests prove 0/1/2 props fail, 3 props passes,
      and a non-scene-hero archetype never trips this check regardless
      of world data."
  - claim: assertcover-2-4-crop-through-anchor-discriminates
    state: SHIPPED
    commit: ducktyper@c78d89d4
    gate: "npx vitest run packages/covers/src/coverFrame/gate/assertCover.test.ts"
    check: "BEHAVIORAL: a real bad-case anchor rect straddling the crop
      edge (925's own named defect class, crop-through-hand) fails; a
      fully-inside anchor passes; face-hero's own real, deliberate
      frame-edge overflow (archetypes.ts's own faceHero() builder,
      character rect x:-0.15..1.15 at 9x16) passes because it is fully
      OUTSIDE the crop at real margin, not straddling it; a
      sub-pixel-margin case does not false-positive."
  - claim: assertcover-2-8-orphan-path-discriminates
    state: SHIPPED
    commit: ducktyper@c78d89d4
    gate: "npx vitest run packages/covers/src/coverFrame/gate/assertCover.test.ts"
    check: "BEHAVIORAL: a motif placed inside a declared reserve rect
      (a masking regression) fails; a motif placed outside canvas
      bounds (reproducing this repo's own real, previously-fixed
      fractional-vs-pixel coordinate bug, WorldScene.tsx's own header
      note) fails; motifs entirely in-bounds and outside every reserve
      rect pass."
  - claim: assertcover-2-7-chrome-not-duplicated-verified-still-passing
    state: SHIPPED
    commit: ducktyper@c78d89d4
    gate: "npx tsx packages/covers/scripts/verify-chrome-presence.mjs"
    check: "BEHAVIORAL: real script re-run fresh on this branch, 15/15
      archetype x aspect combinations, chrome painted on every one
      (covers-SOW-29's own count re-confirmed, not a stale citation).
      assertCover's own checkChromeDeclared is a weak, OPT-IN structural
      companion only -- named explicitly in code as not a replacement.
      A first version of checkChromeDeclared incorrectly inferred
      chrome-missing from an empty `reserve` array and false-failed
      every unrelated fixture in this module's own test suite -- caught
      by that suite during development, fixed to an explicit opt-in
      `chrome?` field before shipping, not shipped broken."
  - claim: full-repo-gate-clean-on-this-branch
    state: SHIPPED
    commit: ducktyper@c78d89d4
    gate: "dt hygiene-check && npm run typecheck && dt lint-ci && npm test"
    check: "BEHAVIORAL: all four run directly, full monorepo, zero
      failures. lint:ci required three real fixes before it passed at
      --max-warnings=0: an unused isFullCanvasClip function (wired into
      a real, if currently-always-passing, motifLayerClip check rather
      than deleted), hasRectangularDensityStep's cognitive complexity
      (25, then 17, then split into buildDensityGrid +
      checkCellAgainstNeighbors to reach <=15), and 8 separate
      duplicate-string-literal warnings (named constants added in both
      assertCover.ts and assertCover.test.ts). git push's own pre-push
      hook re-ran the same full gate independently and passed before
      the branch landed on origin."
  - claim: dt-verify-blocked-at-unrelated-pre-existing-sfx-drift
    state: OPEN
    commit: null
    gate: "dt verify (Makefile chain)"
    check: "HONEST, not silently worked around: dt verify's own Makefile
      chain fails at step 1b (sfx-enum-check, RULING-008 F3 drift gate)
      on THIS branch. Directly confirmed the identical failure exists
      on the primary main checkout (unrelated worktree, no covers
      changes) before concluding this is pre-existing repo state, not
      a regression this filing introduced -- not fixed here (outside
      this stream's own covers-gate scope, and fixing a repo-wide sfx
      manifest drift under a covers-only branch would be its own
      undisclosed scope creep). Named here rather than silently
      omitted from the ledger. The git pre-push hook's own gate
      (hygiene-check + lint:ci + typecheck + test, NOT the Makefile's
      sfx-enum-check/viz-discovery-audit/verify-variant-coverage
      chain) is what actually ran and passed before this branch
      reached origin."
---

# covers-SOW-33 — assertCover() gate, RULING-316 §2 (items 2.1/2.2/2.4/2.8)

## Scope

RULING-316 §2 ONLY: a new pre-render assertCover() gate. Did not touch
packages/covers/src/coverFrame/vectorField.ts, worldMotif.ts,
WorldScene.tsx, or CoverArchetype.tsx's own logic (the parallel
covers-field-motif stream's scope, RULING-316 §3/§4, landed separately
as covers-SOW-31/32, merged to main before this filing).

## Architecture found (Step 0)

This codebase has NO baked "CoverIR" between candidate selection and
rendered pixels. The real pipeline: `buildCoverBrief` (coverBrief.ts)
produces a `CoverBrief` — a plain decision record (archetype + character
selection + background selection + title strings). `CoverArchetype.tsx`
(a React/Remotion component) then reads `ARCHETYPE_GEOMETRY[archetype][aspect]`
and renders world backdrop → staged subject → character sticker → chrome
plane directly, computing field bands (vectorField.ts) and motif
placements (worldMotif.ts) INLINE during render. RULING-316's own
pseudo-code type (`.layers`, `.world`, `.layout.titlePlate`,
`.character.anchors`/`.headRect`/`.bodyRect`, `.atmos`, `.field`,
`.chrome`, `.crop`) has no literal equivalent anywhere in this repo.

Built `CoverAssertionInput` (packages/covers/src/coverFrame/gate/assertCover.ts)
as the bridge: a lightweight pre-render descriptor assembled from the
SAME pure functions the real compositor already calls
(`ARCHETYPE_GEOMETRY`, `scatterMotifsAcrossCanvas`'s own placement
output, `vectorizeField`'s own `FieldBand[]`), never an invented parallel
scene-graph. Every field is documented against the real function/type it
bridges to, or named honestly as a design-choice gap (the character
"anchor" system in particular — this codebase has no per-anchor
hand/head/feet hit-box data at all, only one component filling one rect).

## What was built

`packages/covers/src/coverFrame/gate/assertCover.ts` (new) — pure,
React-free, vitest-testable (no Remotion/Playwright workaround needed,
unlike the existing verify-*.mjs standalone scripts):

- `assertCover(input): CoverAssertionResult` — runs every check the
  input has data for, collects ALL failures (not fail-fast, matching
  this repo's own real gate idiom: `findVariantRepeatWithinWindow`,
  `assertArchetypeBadgeReserveClean` — a report, not a throw-first).
- `assertCoverOrThrow(input)` — throwing wrapper for callers that want
  RULING-316's own "a failing assertion is a build error" framing.
- `hasRectangularDensityStep` (2.1), `checkSceneHeroVoid`-equivalent
  (2.2, formalizes existing enforcement), `checkCropThroughAnchor` (2.4),
  `checkOrphanPaths` (2.8), `checkChromeDeclared` (2.7, weak/opt-in).
- `buildCoverAssertionInput` convenience builder.

`packages/covers/src/coverFrame/gate/assertCover.test.ts` (new) — 26
tests, real bad-case/clean-case pairs per item, grounded in this repo's
own committed `ARCHETYPE_GEOMETRY` and the real 907/910/930
`v3-report.json` data (confirmed by direct read of
`$SA_MEDIA_ROOT/renders/covers-v3-phase23-batch/v3-report.json` before
writing fixtures).

`packages/covers/src/coverFrame/gate/index.ts` — re-exports the new
module's public surface, matching the existing convention.

## Items NOT built here (named, not silently dropped)

- 2.3 title/character intersection, 2.5 unmotivated-weather, 2.6
  field-bands-indistinct (the real underlying fix landed in the
  parallel stream), 2.9 phash-too-close-to-recent (real machinery
  already exists in gate/candidates.ts, not wired into assertCover's
  composed function here) — lower priority per RULING-316 §7, separately
  chartered.
- No real call site wires assertCover in yet — RULING-316 §5's own
  `selectCover` (the natural caller) is itself unbuilt.

## Gate results

hygiene-check / typecheck / lint:ci / npm test — all clean, full
monorepo, on branch `covers/assert-gate-ruling-316` @ c78d89d4. Pushed;
git's own pre-push hook independently re-ran the same gate and passed.
`dt verify`'s Makefile chain blocks earlier at `sfx-enum-check`
(RULING-008 F3 drift) — confirmed this is pre-existing on `main` itself,
unrelated to this filing, not fixed here (out of this stream's own
covers-gate scope).

Per RULING-007: pushed own branch, did NOT merge to main. Ready for
Master's review and merge.
