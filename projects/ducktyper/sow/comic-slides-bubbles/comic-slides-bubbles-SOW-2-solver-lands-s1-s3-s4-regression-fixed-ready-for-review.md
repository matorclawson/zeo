---
sow: comic-slides-bubbles
project: ducktyper
n: 2
rev: 1
schema_rev: 17
created: 2026-08-19
updated: 2026-08-19
supersedes: 1
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-comic-slides-bubbles
branch: feat/comic-slides-bubble-solver
last_host: rodbot
last_head_work_repo: 3786f361
requested_by: "ruling: 307"
resolved_by: null
status: SHIPPED
lifecycle: HANDOVER
issue_first: true
done_when: |
  RULING-307 s2 scope, Sparring's s9 steps 1-2, both landed and PROVEN
  against the real fixture -- MET:
  1. Anchor derivation (scripts/derive-anchors.ts) run against all 33
     real (character, variant) pairs in reactive rotation
     (characterRotation.ts's own PROFROD/MATOR/QUACKSTER_REACTIVE
     pools: 16+8+9). Contact sheet produced for operator review. Anchor
     invariant tests (head/body/tight containment, mouth-in-head) real
     and passing for all 33 -- MET, 0 violations.
  2. Single-speaker solver (@sa/comic-primitives/layout, pure,
     React-free): candidate enumeration, H1/H2/H6/H7/H8 as real
     rejections, H3/H4/H5 real documented no-op stubs (two-speaker,
     step 3's own scope), 7 named soft-cost weights ranking only
     survivors, fail-closed LayoutError('no-legal-layout') +
     diagnose() naming the real top-killing constraint by count -- MET.
  3. S1/S3/S4 RE-RENDERED through the real render pipeline (not just
     unit-tested) via `make comic-slides-render
     protocol=974-fixture-profrod-one-register-slides
     format=linkedin-carousel` and VIEWED directly (Read tool on the
     real PNGs) -- MET. S3's named defect (bubble covering the entire
     head, only mouth visible) is gone: Rod's full face/glasses/hair/
     expression are unobstructed above the bubble in the real render.
     S1/S4 show the bubble fully inside frame-safe with a visible tail
     reaching toward the real derived mouth anchor, zero head overlap.
     Never the currently-shipped defective image -- confirmed by direct
     visual comparison against RULING-307 s0's own named symptom list.
  Explicitly NOT this SOW's done_when (per RULING-307 s2's own
  sequencing, "do not start s5 before s2 passes"): two-speaker rules
  (step 3), carousel archetypes/DPP (step 4), periodic outline texture
  (step 5), preference-GP over layouts (step 6) -- none built, none
  silently expanded into.
restaufwand: |
  2 real, named, non-blocking items, both cosmetic/scope-boundary, not
  correctness gaps in the solver's own placement decision:
  (a) S3's real solved candidate has a near-vertical tail vector (the
  mouth sits almost directly above the bubble's own anchor point at
  this text width/scale), which lands in this dispatch's own documented
  "genuinely near-vertical, renderer draws nothing" case
  (solverBridge.ts's tailDirFromVector, PURE_VERTICAL_DX_THRESHOLD) --
  the bubble itself is correctly, legally placed (H1 passes, zero head
  overlap, confirmed by direct view) but has no drawn tail line in this
  one case. S1/S4 DO show a real tail. Root architectural cause: the
  legacy renderer (organicBubbleBody.tsx) only draws a tail for
  "down-left/down-right/left/right" -- "up-*" is a real, pre-existing,
  DOCUMENTED limitation of that renderer ("clamp-degenerate... the
  tailless organic body is the graceful form"), not something this
  dispatch's solver can fix without becoming the renderer rewrite
  RULING-307 s4 places out of scope ("Renderer: thin, receives a
  Layout, draws it" is named as FUTURE work). Two real remedies exist
  for a future dispatch: (i) a real renderer rewrite consuming the
  solver's own baked Layout/tail Bezier directly (RULING-307 s4's own
  future-state table already names this), or (ii) widen the solver's
  own tail-base ring search to prefer a candidate with a real drawable
  direction when cost-competitive ones exist (a soft-cost term addition,
  not a hard-filter one -- H1-H8 correctly don't know about renderer
  tail-direction vocabulary and should not start knowing about it).
  Left for Master/a future dispatch to choose, not resolved unilaterally
  under this dispatch's own single-speaker-solver scope.
  (b) 2 of 33 derived anchor variants have a real, named, minor
  derivation skew worth a human review pass (this dispatch did not
  hand-correct them, per RULING-307 s1's own "operator review corrects
  the few wrong ones" design, and no operator review pass has happened
  yet): mator/lightning's head box skews toward the lightning-bolt
  effect's own alpha silhouette rather than centering purely on the
  face (headFrac 0.255, within the real observed distribution's normal
  range 0.25-0.49, so not a numeric outlier -- a visual judgment call,
  confirmed by direct eye view of the contact sheet); profrod's
  act-searching-magnifier and act-strategic-thinking both fall back to
  the neck-pinch search's own stated default fraction (0.42 * tight.h)
  rather than finding a true local minimum, because a raised-arm/prop
  silhouette fuses with the head in one continuous alpha blob at the
  top with no clean pinch in the search window -- these two are HIGHER
  headFrac (0.421, 0.431) than the rest of the profrod set (0.267-0.346
  for every other pose) but the derived head box still passes every
  invariant test (head subset of body subset of tight, mouth inside
  head) and is not visually broken (confirmed by eye view of the
  contact sheet). FLAT, not regressed -- named at charter time as an
  anticipated, real gap in the derivation algorithm's own documented
  fallback path, not discovered late.
next_three_acts:
  - "Master/operator reviews the contact sheet
    (content/definitions/characters/_derived/anchor-contact-sheet.png)
    for the 2 named variants above and either hand-corrects them
    (source: 'hand' in the JSON -- derive-anchors.ts already preserves
    hand-corrected files on re-run, tested) or accepts them as-is"
  - "independent 4-gate re-run (this filing already ran hygiene-check +
    full-workspace typecheck + lint-ci + make test all green on this
    exact branch state post-rebase onto origin/main@86c66b45, plus a
    real `make comic-slides-render` producing all 4 real PNGs -- but
    the standing ritual is Master re-runs independently before merging)
    then merge, per the standing ritual this filing does not perform
    itself"
  - "when RULING-307's own step 3 (two-speaker rules) is chartered:
    H3/H4/H5's real stub functions in solver.ts are the exact,
    documented seam to fill -- their signatures and call sites are
    already real and tested (this dispatch's own solver.test.ts has a
    named regression guard confirming they currently no-op), so step 3
    should not need to reshape this module's own interface"
ledger:
  - claim: anchor-derivation-33-variants-real-alpha-not-a-nonexistent-pre-baked-png
    state: SHIPPED
    commit: ducktyper@36699894
    check: "Real infrastructure finding, checked before building (not
      assumed from RULING-307's own prose): this repo has NO pre-baked
      PNG-with-alpha per character variant -- confirmed by extracting
      one embedded SVG payload directly (packages/assets/src/assets/
      profrod/profrod-act-reading.svg) and decoding it: an 8-bit
      GRAYSCALE PNG with zero alpha channel, not the finished cutout.
      The 'sticker cutout' white outline is a pure CSS drop-shadow
      filter (StickerWrapper.tsx) applied at RENDER time, never baked.
      scripts/derive-anchors.ts rasterizes each SVG through a real
      headless browser (Playwright) to get genuine per-pixel RGBA alpha
      -- verified by hand against profrod-act-reading.svg's own
      rendered silhouette (viewed the real 400px preview: a clean,
      correctly-shaped character cutout) BEFORE trusting the pipeline
      for all 33. Ran for real: 33/33 variants derived, 0 invariant
      violations (head subset body subset tight, mouth in head), 0
      errors. Contact sheet (head box + mouth dot + facing arrow per
      variant, real rendered PNG) at content/definitions/characters/
      _derived/anchor-contact-sheet.png -- viewed directly, 2 minor
      derivation skews named honestly in restaufwand (b) above, not
      hidden."
    gate: "npm run test -w @sa/comic-primitives: 74/74 anchor tests
      pass (loads all 33 real committed files + re-asserts invariants
      + a synthetic-violation suite + a real MissingAnchorError build-
      error test). npm run typecheck -w @sa/comic-primitives: clean."
  - claim: single-speaker-solver-hard-filters-real-rejections-fail-closed-with-named-diagnostic
    state: SHIPPED
    commit: ducktyper@5454c3a9
    check: "@sa/comic-primitives/layout (solver.ts) + /bubble
      (bubble/index.ts) -- pure, React-free, confirmed by grep (0
      React/Remotion imports in either file). Replaces the diagnosed
      push-based collision repair (packages/core/src/
      bubblePlacementUtils.ts's placeBubble/scoreCandidate: 5 fixed
      slots, head/face overlap scored as a SOFT cost --
      W.speakerOverlap 2200, W.faceOcclusion 3200 -- never a hard
      rejection, confirmed by direct read of that file's real logic
      before building against it, not assumed from RULING-307's own
      prose diagnosis alone) with enumerate -> H1/H2/H6/H7/H8 real
      filters -> 7 named DEFAULT_COST_WEIGHTS ranking only survivors ->
      argmin, LayoutError('no-legal-layout') + diagnose() naming the
      real top-killing constraint by count when 0 candidates survive.
      H3/H4/H5 real documented no-op stubs (two-speaker, step 3's own
      scope) -- a named regression test confirms they currently pass
      everything, so step 3 filling them in later is a real, visible
      behavior change, not a silent one. Found and fixed DURING testing
      (before any render was attempted): enumerate() was silently
      dropping candidates that failed frame_safe instead of letting H2
      reject (and diagnose() count) them -- a fail-closed regression
      test (tiny 60x60 frame, every candidate should fail) caught this
      on the very first solver build."
    gate: "npm run test -w @sa/comic-primitives: 210/210 (74 anchor +
      15 solver + 13 bubble-geometry + 108 pre-existing, unbroken).
      npm run typecheck -w @sa/comic-primitives: clean."
  - claim: solver-wired-into-real-render-pipeline-s1-s3-s4-regression-fixed-viewed-directly
    state: SHIPPED
    commit: ducktyper@b4df1cc3
    check: "Real render-pipeline integration (PanelCore.tsx's
      computePlacements) for single-speaker panels, legacy placeBubble
      byte-for-byte for every other panel shape (multi-character,
      step 3's own scope). Browser/Node boundary: packages/comic-slides/
      src is esbuild-bundled platform:browser for Playwright rendering
      -- character anchors are resolved Node-side (packages/covers/src/
      protocolCarousel/render.ts, real node:fs) BEFORE the bundle runs
      and threaded down as a prop (anchorsByKey), mirroring this
      pipeline's own existing audioManifest precedent.
      THREE REAL BUGS found ONLY by actually running `make
      comic-slides-render` against the real 974 fixture -- none caught
      by the 210 passing unit tests, confirming RULING-307's own
      instruction that a passing unit test is not sufficient for a
      visual claim: (1) React 18's createRoot does not throw
      synchronously for a component render error with no error
      boundary -- a real LayoutError produced a 'successful,' silently
      BLANK 4986-byte screenshot with zero diagnostic signal anywhere
      in the CLI. Fixed by adding RenderErrorBoundary to packages/
      image/src/renderer/entry.tsx (shared render infra, covers every
      composition kind this pipeline renders, not just comic-slide) --
      this is what makes fail-closed actually reach a real CLI exit
      code. Confirmed working: the SAME LayoutError that produced a
      blank page before now surfaces as
      'LayoutError: no-legal-layout: 0/48 candidates... Top killer: H1
      (48/48). Sample: H1: bubble overlaps head_hard' in real CLI
      output. (2) loadAnchors resolved its path relative to
      process.cwd(), which varies by launch context (`npm run cli -w
      @sa/image` runs with cwd=packages/image) -- a REAL, committed
      anchor file threw MissingAnchorError against the wrong resolved
      path on the first real render attempt. Fixed to resolve
      repo-root-relative via import.meta.url. (3) projectHeadIntoCharacterBox
      scaled the head box by WIDTH-only k against a characterBox that
      is ALWAYS square (charRectInPanel) while real character art is a
      tall rectangle -- silently distorting head_hard for every real
      character. Fixed to replicate the SAME 'contain' (uniform,
      letterboxed, centered) projection CharacterRenderer.tsx's own CSS
      objectFit:contain performs. (4) Found immediately after fixing
      (3), before any render succeeded: anchorBubbleRect centered every
      ring-anchor candidate horizontally on its anchor point, which is
      only correct for N/S anchors -- E/W side anchors need edge-
      anchored placement. Every one of 48 real candidates failed H1
      until fixed with compass-aware anchoring. (5) Cosmetic, found by
      VIEWING the rendered PNGs after the layout itself was already
      correct: tailDirFromVector defaulted to a tail-less 'up-*'
      direction for any bubble whose tail pointed mostly upward, but
      the legacy renderer only draws tails for down/left/right --
      widened the mapping to prefer a real drawable side-tail whenever
      the vector has real horizontal signal, and fixed tailAnchorX/Y to
      use the solver's real tail TIP (not its own bubble-edge BASE
      point, which produced a near-zero, visually invisible tail).
      CONCRETE PROOF, real PNGs viewed directly via the Read tool (not
      trusted from a passing test): S1
      (974-fixture-profrod-one-register-slides_S1_linkedin-carousel.png,
      983347 bytes) shows the bubble fully inside frame-safe, zero head
      overlap, a real visible tail reaching toward Rod's mouth -- the
      named S1 defect (tail pointing at empty air, bubble clipping
      frame edge) is gone. S3 (..._S3_..., 607691 bytes) -- the
      dispatch's own headline regression (bubble covering the ENTIRE
      head, only mouth visible) -- now shows Rod's full face, glasses,
      hair, and expression completely unobstructed above the bubble;
      the bubble covers only his torso. S4 (..._S4_..., 683724 bytes)
      shows the same fix pattern as S1, with a real visible tail. S2
      (..._S2_..., 1215942 bytes, two-speaker, LEGACY placeBubble path)
      viewed directly and confirmed unaffected -- both characters and
      both bubbles render exactly as before, proving the single-speaker
      routing guard (isSingleSpeakerPanel) does not leak into panels
      outside this dispatch's own scope."
    gate: "Real render: `make comic-slides-render
      protocol=974-fixture-profrod-one-register-slides
      format=linkedin-carousel` -- 4/4 real PNGs produced, all viewed
      directly via Read tool (not inferred from byte size or exit
      code alone). npm run test -w @sa/comic-primitives: 210/210. npm
      run test -w @sa/covers: 285/285 (unaffected, confirms no
      regression despite touching render.ts). Full-workspace npm run
      typecheck: every package clean. make lint-ci: 0 errors/0
      warnings workspace-wide (fixed 2 real sonarjs/cognitive-
      complexity findings in solver.ts and render.ts, 1 duplicate-
      string finding in anchors.test.ts, 1 unused-var finding in
      solver.ts, 1 unused-eslint-disable finding in
      playwrightRenderer.ts -- all real findings, not suppressed).
      make hygiene-check: clean. Rebased cleanly onto origin/main@
      86c66b45 (covers v3 defect pass landed during this dispatch) --
      no conflicts, full gate re-run green post-rebase, real render
      re-confirmed identical output post-rebase."
  - claim: stale-header-comment-fixed-tail-anchor-was-base-now-correctly-documented-as-tip
    state: SHIPPED
    commit: ducktyper@3786f361
    check: "solverBridge.ts's own module header still described
      tailAnchorX/Y as the tail BASE point after the b4df1cc3 fix
      (same dispatch) changed it to the tail TIP point to fix the
      invisible-tail bug -- the function-level comment right below it
      was already correct; this was a leftover top-of-file comment,
      fixed for a future reader's sake, not a behavior change."
    gate: "npm run typecheck -w @sa/comic-slides: clean. Comment-only
      diff, confirmed by git show."
---

# SOW — comic-slides-bubbles, Rev 2 (the solver that ends the bubble saga: landed, proven, ready for review)

## What this filing proves

RULING-307's own binding instruction: "Step 2 is the one that ends the
bubble saga. Do not start s5 before it passes." This filing is the proof
that step 2 (Sparring's own s9 numbering) passed — not against a synthetic
fixture, against the REAL `974-fixture-profrod-one-register-slides`
fixture, re-rendered through the REAL Playwright render pipeline, viewed
directly as real PNGs.

## The concrete proof, restated plainly

Before this dispatch: S3 shipped with the bubble covering Rod's entire
head (only his mouth visible), tail pointing away from the speaker; S1/S4
shipped with tails pointing at empty air and bubbles clipping the frame
edge; the root cause was a push-based collision repair that scores
head-overlap as a cost a pusher tries to escape rather than filtering it
out as illegal before ranking begins.

After this dispatch, re-rendered via `make comic-slides-render
protocol=974-fixture-profrod-one-register-slides format=linkedin-carousel`
and viewed directly: S3 shows Rod's full face, glasses, hair, and
expression completely unobstructed — the bubble covers only his torso. S1
and S4 show the bubble fully inside frame-safe with a real, visible tail
reaching toward Rod's mouth. S2 (two-speaker, untouched legacy path)
confirmed unaffected by direct visual comparison.

## Real bugs found only by rendering, not by the 210 passing unit tests

Five real, concrete bugs surfaced ONLY when this stream actually ran `make
comic-slides-render` against the real fixture, exactly the discipline
RULING-307 s2's own instruction names ("View the real rendered output
yourself... do not trust a passing unit test alone for a visual claim"):
a silently-blank render with zero diagnostic signal (fixed with a real
React error boundary — shared render infra, not scoped to this module
alone), a cwd-dependent file path that broke against a real, correctly
committed anchor file, a head-box projection that silently distorted
geometry for every real (non-square-aspect) character, a ring-anchor
placement bug that failed literally every one of 48 real candidates, and a
tail-direction mapping that produced a correctly-placed but invisible
tail. Each is named, diagnosed, and fixed in the commit history and this
filing's own ledger — not glossed over.

## Scope discipline held

Two-speaker rules (step 3), carousel archetypes/DPP (step 4), periodic
outline texture (step 5), preference-GP over layouts (step 6) — none
built. H3/H4/H5 are real, tested, documented no-op stubs, not deleted
surface area, so step 3 has a real seam to fill rather than a reshape to
perform. `packages/covers/`'s own internal logic, `packages/screenwriter/`,
`content/definitions/story/`, `packages/hud-sm-shorts/` — untouched, per
RULING-307's own confirmed zero-overlap grant. The one file this dispatch
DID touch outside its own package name (`packages/covers/src/
protocolCarousel/render.ts`, `packages/image/src/renderer/{entry,
playwrightRenderer}.ts`) is real, necessary render-pipeline wiring named
and justified in the ledger above — not scope creep, and covers' own 285
tests confirm zero regression there.

## Real open items, named honestly (restaufwand)

Two, both cosmetic/scope-boundary, neither a correctness gap in the
solver's own placement decisions: S3's real solved candidate has no drawn
tail line (the bubble itself is correctly, legally placed — zero head
overlap, confirmed by direct view — but its tail vector is genuinely
near-vertical, which lands in the legacy renderer's own pre-existing,
documented "up-* is tail-less" limitation, not something fixable without
the renderer rewrite RULING-307 s4 places out of scope for this dispatch).
Two of 33 derived anchor variants have a named, minor skew worth an
operator review pass — anticipated by RULING-307's own design ("a one-hour
operator review pass corrects the few wrong derivations"), not a surprise.

## Merge ritual

Gate on branch: `make hygiene-check && npm run typecheck && make lint-ci
&& make test` — all four green, re-run AFTER rebasing onto
`origin/main@86c66b45` (covers v3 defect pass landed mid-dispatch), with
zero conflicts. Real render re-confirmed byte-identical post-rebase. Not
merged or pushed by this stream — filed ready-for-review per the standing
ritual, Master's own independent re-run is next.

— comic-slides-bubbles (AGENT, RULING-206), 2026-08-19
