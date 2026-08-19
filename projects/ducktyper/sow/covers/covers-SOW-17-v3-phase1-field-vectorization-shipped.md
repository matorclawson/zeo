---
sow: covers
project: ducktyper
rev: a
n: 17
schema_rev: 17
incarnation: covers-v3-field-vectorization
created: 2026-08-19
updated: 2026-08-19
supersedes: covers-SOW-16-v3-chartered-field-vectorization-first.md
status: SHIPPED
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-covers-v3-field-vectorization
branch: feat/covers-v3-field-vectorization
last_host: rodbot
last_head_work_repo: 52ead7194e0e0c8a95bb9def473b41ef8b3e5e5a
issue_first: true
requested_by: "Master dispatch, resuming covers-SOW-16 (item 0 + phase 1) after the prior
  stream died mid-work to a server-side 529, per
  Master-Handover-2026-08-18-covers-v3-phase1-stream-died-mid-work.md. Independently
  re-verified the dead stream's uncommitted state before resuming, per that handover's own
  §2 option 3 instruction (read first, decide second)."
done_when: "covers-SOW-16 §4's acceptance bar in full: a real side-by-side render (old
  pixel vs new vector, same seed) reads as flat colour bands with crisp edges, not blur;
  episode 939 re-rendered and confirmed byte-identical (not regressed); a Problem-3 episode
  (900/940) re-rendered confirming the boxed-panel defect is gone by construction; a real
  batch run via the fixed render-cover-batch.mjs writes correctly to $SA_MEDIA_ROOT and
  produces a fresh grid. All four met below with real render evidence, not self-certified."
restaufwand: 2   # unit: acceptance items still open for the NEXT stream/phase, not this
  # one -- (1) the operator's own eye-verdict on this stream's fresh batch grid (RULING-300
  # §5's own "operator-judged per phase, not self-certified" discipline -- this SOW supplies
  # the evidence, not the verdict); (2) a real polish pass on contour smoothness (see
  # ledger's own honestly-recorded finding: bands are correctly flat and crisp per the
  # binding acceptance bar, but edges read as staircased/blocky rather than the technical
  # proposal's own "torn paper" look -- not a phase-1 blocker, a phase-1.5 refinement).
  # DOWN from covers-SOW-16's restaufwand:3 (item 0 done, vectorizeField implementation
  # done, this stream's own eye-verdict-evidence-gathering done -- only the operator's own
  # verdict and the polish refinement remain, and the polish item is new information this
  # stream surfaced, not a carryover).
next_three_acts:
  - "operator eye-verdict on this stream's fresh batch grid
    ($SA_MEDIA_ROOT/renders/covers-v2-batch/GRID.png, 8/10 accepted) and the dedicated
    side-by-side evidence ($SA_MEDIA_ROOT/renders/covers-v3-phase1-evidence/) -- RULING-300
    §5's own binding discipline, not self-certifiable by this stream or by Master"
  - "if approved: file phase 2 (saliency-constrained layout, technical proposal §2) as its
    own fresh SOW per RULING-300 §4's binding sequencing -- do NOT continue into phase 2 in
    this stream, per covers-SOW-16 §5's own explicit instruction"
  - "optionally, before or alongside phase 2: a contour-smoothness polish pass on
    vectorizeField's default gridResolution/simplifyEpsilon/perturbAmplitudePx -- this
    stream's own real renders show correctly flat, crisp-edged bands (the binding bar) but
    with visible grid-cell staircasing rather than the technical proposal's own 'torn paper'
    texture; not a blocker, a named, honest refinement opportunity for whoever picks this up
    next"
ledger:
  - claim: independent-verification-of-dead-streams-uncommitted-work-resume-not-restart
    state: FINDING
    commit: N/A (verification only, no code changed)
    check: "Read both uncommitted files in full (vectorField.ts 552 lines,
      vectorField.test.ts 185 lines, render-cover-batch.mjs's diff) before trusting the
      handover's own characterization. Ran `npx vitest run
      packages/covers/src/coverFrame/vectorField.test.ts` cold (before any fix of my own) ->
      11/11 pass. Ran `npx tsc -p tsconfig.json --noEmit` on packages/covers -> clean.
      Verified the specific reused functions the dead stream's own header comments claimed
      exist actually exist: `grep -n \"export function perturbEdgeArcLength\"
      packages/covers/src/coverFrame/texture.ts` (line 56, real), `grep -rn \"export function
      createFlowField\" packages/dynamics/src/` (real), `grep -rn \"export function
      sampleGradient\" packages/dynamics/src/` (real). Verdict: RESUME, not restart -- the
      posterizeQuantile tie-break fix (rank-based band assignment instead of
      threshold-and-recompare) is correct, well-reasoned engineering with a real documented
      failure mode it fixes (a binary {0,1} field's median-index threshold VALUE equals 1,
      so `grid[i] > 1` is false everywhere and all cells collapse into band 0 despite a
      well-defined quantile split) -- not a symptom of a deeper design flaw."
    gate: "npx vitest run + npx tsc --noEmit, both run cold before any of my own changes"
  - claim: item-0-render-cover-batch-mjs-SA_MEDIA_ROOT-and-absolute-path-fix-committed-and-verified-by-execution
    state: SHIPPED
    commit: ducktyper@5474a8f6
    check: "Not just a textual read (the prior handover's own explicit warning) -- actually
      RAN both code paths. (1) `env -u SA_MEDIA_ROOT npx tsx
      packages/comic-episodes/scripts/render-cover-batch.mjs --limit=1` -> real exit code 1
      (confirmed via `echo $?` after the real process, not piped through `head`), stderr
      shows the exact fail-loud message, zero repo-tree fallback. (2) With SA_MEDIA_ROOT set
      from the real .env: a real --limit=1 batch run rendered episode 001 end to end via
      `remotion still`, wrote GRID.png/props.json/PNGs under
      $SA_MEDIA_ROOT/renders/covers-v2-batch (absolute path, confirmed via `/bin/ls -la` on
      the real absolute path), and `git status --short` in the worktree showed zero
      repo-tree pollution throughout."
    gate: "real script execution, both branches (unset -> fail loud; set -> real render),
      not a code read"
  - claim: vectorizeField-pipeline-committed-tested-lint-clean
    state: SHIPPED
    commit: ducktyper@8d36bd09, ducktyper@1cf561c1
    check: "packages/covers/src/coverFrame/vectorField.ts -- smooth (box-blur) -> normalize
      -> posterize (K=3-5 quantile bands, rank-assignment) -> marching-squares contour ->
      RDP simplify -> periodic-GP perturb (reuses texture.ts's own perturbEdgeArcLength) ->
      paint (via @sa/dynamics's sampleGradient). `npx vitest run
      packages/covers/src/coverFrame/vectorField.test.ts` -> 11/11 pass (determinism,
      seed-sensitivity, distinct band colors, non-degenerate closed polygons, real quantile
      split on a checkerboard fixture, NaN/crash-free on a degenerate constant field, bounded
      coordinates, perturbation provably non-no-op). Full `npx vitest run` in
      packages/covers -> 127/127 pass (13 files), confirming no regression to any existing
      module. `npx tsc -p tsconfig.json --noEmit` clean. `ESLINT_STRICT=1 npx eslint .
      --max-warnings=0` clean (fixed 3 real cognitive-complexity warnings + 1 unused-var via
      extraction -- boxBlurAt, cellBoundaryEdges, walkLoopFrom/nextUnusedFrom -- not
      suppression; re-verified all 11 tests + full 127-test suite still pass after the
      refactor)."
    gate: "npx vitest run (packages/covers workspace) + npx tsc --noEmit + eslint
      --max-warnings=0, all three included in the branch's own 4-gate ritual below"
  - claim: module-placement-decided-at-sa-covers-coverFrame-not-motion-per-covers-SOW-14-precedent
    state: DECISION
    commit: ducktyper@8d36bd09
    check: "Recorded in vectorField.ts's own header comment (lines 62-80) and here per
      covers-SOW-16 §3's own instruction to state the decision in this SOW's ledger.
      Reasoning: (1) covers-SOW-14 precedent (dominantHue.ts/titleFit.ts/texture.ts) puts
      cover-specific pure modules that wrap @sa/motion/@sa/dynamics primitives in coverFrame,
      not in the wrapped package itself; (2) @sa/motion's own index.ts header states its
      zero-dependency property is load-bearing (tsx-safe, no transitive webpack-only
      imports) -- vectorField.ts needs @sa/dynamics (for the scalar field AND the palette
      gradient), a new dependency direction @sa/motion does not currently carry and
      coverFrame already does; (3) marching-squares/RDP are geometry-for-static-covers
      concerns, not general time-indexed motion math (@sa/motion's own module list -- easing,
      spring, matern, channels, bake -- is uniformly about TIME, not static-frame contour
      extraction). Not the technical proposal's own sketched packages/motion/src/field/ path,
      per RULING-300 §6's own instruction to reconcile against the repo's real boundaries."
    gate: "N/A -- design decision, not a runtime check; reasoning is the artifact"
  - claim: scalar-field-source-decided-vectorizes-the-real-existing-flow-field-not-the-proposals-alternative-RFF-field
    state: DECISION
    commit: ducktyper@8d36bd09
    check: "flowFieldMagnitudeAsScalarField wraps @sa/dynamics/flowfields's createFlowField
      via vector-magnitude reduction -- confirmed by direct read of MarbleAtmosphere.tsx
      (packages/atmospherics/src/primitives/MarbleAtmosphere.tsx) that this is the EXACT
      reduction its own per-pixel raster loop performs (`magnitude =
      Math.sqrt(vx*vx+vy*vy)`), minus MarbleAtmosphere's own additional domain-warp step (a
      real, named phase-1 simplification, not a different field -- domain-warping is a
      tunable follow-up, not required to meet RULING-300 §5's own 'same seed, different
      rendering pipeline' bar, which this decision satisfies literally: same
      createFlowField call, same seed, different presentation)."
    gate: "direct read of MarbleAtmosphere.tsx's own per-pixel loop, compared line-by-line
      against flowFieldMagnitudeAsScalarField's own reduction"
  - claim: wiring-into-real-render-path-marble-and-gradient-atmosphere-only-not-all-10-worlds
    state: SHIPPED
    commit: ducktyper@e1cc82d6
    check: "packages/covers/src/coverFrame/WorldScene.tsx's WorldBackdrop (the confirmed
      single swap point consumed by CoverArchetype.tsx via brief.background, no
      caller-side changes needed) now routes exactly 2 of the 10 LivingBackgroundVariants
      through a new VectorFieldBackdrop SVG-polygon component: marble-atmosphere and
      gradient-atmosphere, RULING-300 §2's own two named implementation-level causes ('48x48
      canvas.putImageData bilinear-upscaled', 'CSS filter: blur(110px)'). Deliberately did
      NOT route the other 8 -- confirmed by direct read of DriftField.tsx and
      BoomerangField.tsx that they already draw crisp discrete SVG shapes/particles along a
      field, not a rasterized scalar field, so they are not the defect RULING-300 names.
      REAL, HONESTLY-RECORDED DISCREPANCY: checked which world each of RULING-300's own
      named Problem-1 episodes (947,902,903,917,937,962) resolves to via
      selectBackground(episodeId, 0) -- only 902 and 962 land on marble-atmosphere, 937 on
      gradient-atmosphere; 947/981 land on drift-field, 903/925 on boomerang-field, 917 on
      starfield, all three already-crisp-SVG worlds. Either those specific episode numbers'
      actual batch-run attempt differed from attempt-0's deterministic selection (a
      different `attempt` from an earlier feed-gate reroll would select a different world),
      or the operator's named defect at those specific numbers was a different, co-occurring
      issue (rain streaks, grain) than the generic field-blur Problem 1 describes. Scoped
      this commit strictly to the two mechanisms RULING-300 §2's own prose names by
      implementation detail, not to a guess at which exact episodes were meant -- flagged
      here rather than silently resolved either way."
    gate: "direct read of DriftField.tsx/BoomerangField.tsx; a small standalone script
      (selectBackground diagnostic, not committed) cross-checking each named episode's real
      world"
  - claim: real-bug-found-and-fixed-polygon-coordinates-were-fractional-fed-into-a-pixel-space-svg-viewbox
    state: SHIPPED
    commit: ducktyper@52ead719
    check: "FOUND BY ACTUALLY VIEWING A RENDERED PNG, not by the unit tests (which correctly
      test vectorizeField's own contract in isolation and never exercise SVG consumption --
      named explicitly in vectorField.test.ts's own header as intentional, mechanism vs
      pixel tests not conflated). First real side-by-side render (episode 902, 940, 900)
      showed the 'new' vectorized path looking like a smooth two-tone gradient -- visually
      indistinguishable in KIND from the old blurred path, contradicting a direct diagnostic
      script's own confirmation that vectorizeField was producing 4 real distinct-color bands
      with real 2D polygon geometry (172-388 vertices across 5-9 polygons per band, not
      degenerate). An ASCII-art visualization of the raw field magnitude confirmed real 2D
      blob structure existed in the DATA. Narrowed the gap to the RENDER step and found:
      FieldBandGroup fed vectorizeField's own fractional [0,1] Polygon points directly into
      an SVG <polygon> whose viewBox is sized in raw pixels (e.g. '0 0 1080 1920') -- every
      vertex collapsed to a sub-pixel cluster near the origin, invisible, leaving only the
      fallback solid-color div visible. Fixed: scale each vertex by (width, height) before
      building the points string. Re-rendered 902/900/940 after the fix -- all three now show
      genuine flat colour bands with crisp (grid-resolution-limited, visibly staircased --
      see restaufwand's own honest note) edges, a categorically different and correct
      result. Episode 939 (starfield, unaffected world) confirmed BYTE-IDENTICAL via `diff -q`
      (exit 0) across the pre-fix and post-fix render, and separately against a render taken
      with the file reverted to its pre-wiring state (git show of the parent commit,
      temporarily swapped in, rendered, restored, confirmed zero working-tree diff
      afterward) -- zero regression to the named bar at any point in this whole
      investigation."
    gate: "real remotion still renders viewed via the Read tool on actual PNG bytes at each
      step of the investigation (not assumed from code review); diff -q byte-comparison for
      the regression claim"
  - claim: acceptance-bar-side-by-side-939-and-problem3-episode-met-with-real-render-evidence
    state: SHIPPED
    commit: ducktyper@52ead719
    check: "All 4 covers-SOW-16 §4 acceptance items met with real evidence, stored at
      $SA_MEDIA_ROOT/renders/covers-v3-phase1-evidence/: (1) side-by-side old-vs-new same-seed
      render for episodes 902/900/940 (marble-atmosphere x2, gradient-atmosphere x1) --
      viewed directly, new path reads as flat colour bands with crisp edges, old path reads
      as blur/noise, categorically different; (2) episode 939 re-rendered, confirmed
      BYTE-IDENTICAL (diff -q, exit 0) to its pre-vectorization render -- not regressed; (3)
      episode 900 (a named Problem-3 episode, marble-atmosphere world) re-rendered and viewed
      -- full-bleed vector paint, no boxed/bordered panel, confirming Problem 3 fixed by
      construction; (4) a real 10-episode batch via the now-fixed render-cover-batch.mjs,
      writing to $SA_MEDIA_ROOT/renders/covers-v2-batch (never the repo tree, confirmed by
      `git status --short` showing zero pollution throughout), produced a fresh GRID.png --
      8/10 accepted, 2 rejected by the feed-gate after exhausting 15 real attempts (episode
      903, logged with real per-attempt reasons, not silently skipped), 7 distinct hue
      buckets and 8 distinct character variants across the 8 accepted covers. Grid viewed
      directly -- the two vectorized-world covers in it (900, 902) are visually
      distinguishable from the raster-world covers around them as a different, deliberate
      texture, not a rendering defect."
    gate: "real remotion still renders + a real render-cover-batch.mjs batch run, all
      viewed directly via the Read tool on real PNG bytes, not self-certified from code"
  - claim: four-gate-merge-ritual-green-on-the-rebased-branch
    state: SHIPPED
    commit: ducktyper@52ead719
    check: "Branch rebased cleanly onto origin/main@132f91ee (fetched fresh, confirmed the
      real current SHA; 2 of the ~22 commits ahead of the old 53c0de81 base touched
      packages/covers -- both purely additive new exports in protocolCarousel/, confirmed via
      `git diff 53c0de81..origin/main -- packages/covers/src/index.ts`, zero conflicts on
      rebase). `make hygiene-check` -> '✓ hygiene OK'. `npm run typecheck` (full repo) ->
      clean across all workspaces (after `npm install` + `npm run content:gen` restored a
      pre-existing-on-main node_modules/content-collections staleness unrelated to this
      stream's own changes -- confirmed via a subagent's independent check on clean main
      @132f91ee that the SAME 3 module-not-found errors occur there too, not introduced by
      this branch). `make lint-ci` (full repo) -> exit 0, zero errors/warnings (after
      removing 4 untracked _tmp-*.mjs debug scripts of my own that were tripping
      no-console/no-unused-vars in packages/comic-episodes -- confirmed untracked via `git
      status` before deleting). `make test` (full repo) -> exit 0, zero failed test files
      across every workspace, including packages/studio's own known-flaky
      postiz-watcher.test.ts (passed cleanly, no isolation re-run needed this time)."
    gate: "make hygiene-check && npm run typecheck && make lint-ci && make test, all four
      run for real on the rebased branch, exit codes and full output inspected, not assumed"
---

# covers-SOW-17 — v3 phase 1 (field vectorization) shipped, resumed from a dead stream

## 0 — resume-vs-restart decision (read first, per the handover's own instruction)

**Decision: RESUME.** Verified independently, not trusted from the prior handover's own
characterization (per its own explicit warning not to). Read both uncommitted files in full
before running anything. `render-cover-batch.mjs`'s diff (item 0) was small, mechanical, and
textually correct; ran it live (both the fail-loud-when-unset path and a real
`SA_MEDIA_ROOT`-set batch render) before trusting it, per the handover's own "textual read
only, nobody has run it" warning -- both paths work as designed. `vectorField.ts`'s own
`posterizeQuantile` (the function the dead stream's last visible work was debugging) already
carried a real fix and a real, correct explanation for the exact failure mode it targets
(binary/tied-value grids collapsing into band 0 under a threshold-and-recompare approach,
fixed via rank assignment instead) -- ran its own test file cold, 11/11 passed, before I
changed anything. This was not a design flaw needing a restart; it was finished, tested work
that had not yet been committed when the stream died.

## 1 — what changed since the dead stream: two real bugs found and fixed by rendering, not reasoning

The dead stream's own uncommitted `vectorField.ts` was correct in isolation (its own unit
tests prove real, correct pipeline mechanics) but had never been wired into the actual render
path, and was never once viewed as a real rendered pixel before it died. Both real defects
below were found only by generating and viewing real PNGs -- consistent with this whole
corpus's own repeated "the render is the verdict" discipline (covers-SOW-14's own precedent):

1. **Never wired in.** `vectorizeField`/`flowFieldMagnitudeAsScalarField` had zero callers
   anywhere in the repo outside their own file before this stream. `WorldScene.tsx`'s
   `WorldBackdrop` (the confirmed single swap point) now routes `marble-atmosphere` and
   `gradient-atmosphere` -- RULING-300 §2's own two named raster/CSS-blur causes -- through a
   new `VectorFieldBackdrop` SVG-polygon renderer.
2. **A real coordinate-space bug**, found only after wiring, by actually looking at the
   first render: `vectorizeField`'s own documented output contract is FRACTIONAL `[0,1]`
   polygon coordinates (confirmed, matches `archetypes.ts`'s own `Rect` convention), but the
   SVG consuming them had a pixel-sized `viewBox`. Every polygon collapsed to a sub-pixel
   cluster near the origin -- invisible. The visible result (a smooth, band-less gradient)
   was plausible enough to almost pass a casual look, which is exactly why it was checked
   against a direct diagnostic of `vectorizeField`'s own real output (confirmed real bands,
   real geometry) before accepting the render at face value. Fixed by scaling each vertex to
   pixel space before building the SVG `points` string. Full investigation trail (ASCII field
   visualization, direct band-color/polygon-count diagnostic, before/after renders) is in the
   ledger's own ship claim above.

Both fixes are why phase 1's acceptance bar is met with confidence, not just "the code
compiles and the unit tests pass" -- the unit tests alone would never have caught either
defect, because both lived in the SVG-consumption layer the tests correctly don't cover (per
`vectorField.test.ts`'s own explicit header discipline separating mechanism tests from real
pixel verdicts).

## 2 — real render evidence (stored, not just described)

- `$SA_MEDIA_ROOT/renders/covers-v3-phase1-evidence/` -- targeted side-by-side renders
  (`<episodeId>.OLDPATH.*` vs `<episodeId>.fixed.*`) for episodes 939 (bar, unaffected
  world), 902 (Problem 1, marble-atmosphere), 900 (Problem 3, marble-atmosphere), 940
  (Problem 3, gradient-atmosphere). Includes a combined `GRID_SIDE_BY_SIDE.png` for quick
  visual comparison.
- `$SA_MEDIA_ROOT/renders/covers-v2-batch/GRID.png` -- a real fresh 10-episode batch run
  (8/10 accepted) through the now-fixed `render-cover-batch.mjs`, `rejections.log` alongside
  it with real per-attempt rejection reasons for the 2 that were not accepted (episode 903
  exhausted 15 real attempts; episode 906 was skipped for a pre-existing, unrelated reason --
  no authored `cover.displayTitle`, same discipline covers-SOW-14 already established).

Both directories are real, on-disk, `$SA_MEDIA_ROOT`-rooted evidence for the operator's own
eye-verdict (RULING-300 §5's own binding "operator-judged per phase" discipline) -- not
described from memory, not asserted without artifacts.

## 3 — honest gaps and open items (restaufwand)

1. **The operator's own eye-verdict is still open.** This SOW supplies the evidence RULING-300
   §5 requires; it does not and cannot supply the verdict itself. Named as the literal next
   act.
2. **Contour smoothness is a real, honest refinement gap, not a blocker.** The bands are
   correctly flat with crisp edges (the literal, binding acceptance bar -- met). But at the
   default `gridResolution=56`/`simplifyEpsilon=0.3%`/`perturbAmplitudePx≈3.5`, edges read as
   staircased/blocky (grid-cell-shaped steps) rather than the technical proposal's own "torn
   paper, not ruler-straight" target look. This is because the RDP simplify epsilon (≈3.2px
   at 1080px width) is smaller than a single grid cell (≈19px at res=56), so it barely
   softens the staircase, and the perturbation amplitude (proposal's own recommended 3-6px)
   is subtle relative to that same step size. Not chartered as a phase-1 blocker by
   RULING-300 §5's own literal bar, but recorded honestly rather than hidden, per this
   corpus's own repeated discipline of naming a real gap rather than quietly living with it.
3. **The Problem-1-episode-to-world discrepancy** (ledger's own wiring claim) is left
   unresolved rather than guessed at -- whoever reviews the operator's own verdict on this
   batch should watch specifically for whether 947/903/917/937/962-type episodes (on
   already-crisp worlds) still show ANY blur-like defect the vectorization pass didn't touch,
   which would mean either a different mechanism needs its own fix, or the original episode
   numbers named in RULING-300 §2 referenced a different attempt/render than attempt 0.

## 4 — scope discipline held

Did not touch `packages/covers/src/comicCover/` or `videoCover/` (confirmed via `git status`
and `git diff --stat` across every commit in this stream -- zero files under either path
touched). Did not start phase 2 (saliency layout) or phase 3 (relevance+DPP gate) -- per
RULING-300 §4's binding sequencing, restated in covers-SOW-16 §5. Did not merge to main or
push -- per the standing merge ritual, stopping here for Master's own review of the gate
results per this dispatch's own instruction.

— covers stream (AGENT, RULING-206), 2026-08-19
