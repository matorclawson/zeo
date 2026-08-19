---
sow: comic-slides-bubbles
project: ducktyper
n: 10
rev: 1
schema_rev: 17
seat: STREAM
created: 2026-08-19
updated: 2026-08-19
supersedes: 9
status: RULING-REQUESTED
lifecycle: ESCALATION
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-comic-slides-archetypes
branch: feat/comic-slides-archetypes
last_host: rodbot
last_head_work_repo: d338b10ce89e8113294f0fb2d53ca46996b0999d
requested_by: "ruling: 310"
resolved_by: null
done_when: |
  Carried from SOW-8/9's own charter, RULING-310 SS4 step 3:
  1. Six archetypes landed as real descriptor data -- DONE, see ledger.
  2. archetypePreferredLaneIndex/archetypePreferredScale populated per
     slide, w6/w7 doing real archetype-aware work -- DONE, see ledger
     (also fixed a real pre-existing dead-field bug in
     archetypePreferredScale, never consumed before this rev).
  3. Carousel DPP feature vector widened to include lane -- NOT DONE,
     genuinely un-buildable as specified; see restaufwand and the
     RULING-REQUESTED note below. Not silently skipped -- flagged in
     SOW-9's own recon (finding 6) BEFORE implementation began, and
     re-confirmed here.
  4. S1/S4 resolve bubble-over/mid, S3 resolves establishing/far-or-mid
     -- PARTIALLY DONE. S1/S4/S2 verified correct by direct PNG view
     (see ledger). S3 resolves to NEAR lane for the fixture's real
     dialogue text, outside the far/mid range RULING-310 SS2.3 names --
     a real, independently-confirmed mathematical property of the
     ALREADY-MERGED (steps 1-2, not this rev's) cost formula for long
     dialogue lines, not a wiring defect in this rev's own archetype
     table or plumbing. See ledger's own S3 investigation for the full,
     reproduced root-cause trace. RULING-REQUESTED because fixing it
     requires touching either the cost formula's own weights (out of
     this SOW's explicit chartered scope) or accepting S3's real
     resolution as correct-per-the-solver's-own-honest-argmin despite
     falling outside the ruling's named range -- a real judgment call,
     not mine to make unilaterally.
restaufwand: 2   # item 3 (DPP) + the S3/near-lane finding, both RULING-REQUESTED
next_three_acts:
  - "Master/Sparring rule on the S3 near-lane finding: is the solver's
     own honest cost-based resolution (near, not far/mid) acceptable as
     a fixture-content fact (S3's dialogue is simply longer than S1/S4's,
     and near-lane genuinely is the lower-cost choice for that length),
     or does RULING-310's own SS2.3 'far/mid' language bind literally,
     requiring a cost-formula change out of this SOW's own chartered
     scope (a change to the ALREADY-MERGED step 2 cost weights, not
     something a step-3-scoped archetype-table dispatch should do
     unilaterally)"
  - "Master/Sparring rule on the DPP gap (SOW-9 finding 6, reconfirmed):
     build a new DPP/variety-gate module from scratch (real new
     mechanism, structurally mirroring packages/covers/src/coverFrame/
     gate/, contradicting RULING-310 SS2.3's own 'not a new mechanism'
     framing), or accept this line item as not-yet-buildable until a
     future step charters the gate itself"
  - "pending those rulings: either fold a resolution into this same
     stream's next rev, or hand off cleanly -- this rev's own six-
     archetype table, solver wiring, and S1/S2/S4 regression proof are
     real, tested, and ready for Master's independent re-verification
     regardless of how the two open items above resolve"
ledger:
  - act: "Six archetypes landed as real descriptor data:
      packages/comic-primitives/src/layout/archetypes.ts (new file,
      browser-safe, exported via a dedicated
      @sa/comic-primitives/layout/archetypes subpath in package.json).
      establishing/bubble-over/bubble-beside/two-shot/reaction/cta, each
      with preferredLanes, xSlotPattern, bubbleZone, and a ScaleKey
      scale target. chooseArchetype(slideType, speakerCount,
      isFirstSlide) is a pure, computed (never authored) selector,
      matching the 'no position field, never authored directly'
      discipline @sa/core/staging.ts's own header already establishes
      for lane/xSlot."
    check: "BEHAVIORAL: 10 new tests in archetypes.test.ts (all passing)
      assert the real table shape and chooseArchetype's own mapping for
      every real fixture slide shape (S1 hook->bubble-over, S3
      explainer->establishing, S4 cta->cta, S2-shape 2-speaker->two-shot)
      -- not just 'the code compiles.' Cross-checked against RULING-310
      SS2.3's own literal text before writing the table, not paraphrased
      from the charter."
    files:
      - packages/comic-primitives/src/layout/archetypes.ts
      - packages/comic-primitives/src/layout/archetypes.test.ts
      - packages/comic-primitives/package.json

  - act: "archetypePreferredLaneIndex/archetypePreferredScale populated
      for real from the archetype table, replacing the always-undefined
      values every real caller left before this rev. Fixed a real,
      independently-found pre-existing bug: archetypePreferredScale was
      declared on SlideSpec as a '0..1 fraction' referencing a
      SIZE_KEY_FOR_SCALE helper that was NEVER ACTUALLY BUILT (a
      dangling comment reference, confirmed by grep) -- enumerate()
      ignored the field entirely and always used the hardcoded
      DEFAULT_ARCHETYPE_SCALE. Corrected the field's own type to the
      real ScaleKey (sm/md/lg) vocabulary already used elsewhere
      (@sa/core/staging's SIZE_MULTIPLIER) and wired enumerate() to
      consume spec.archetypePreferredScale ?? DEFAULT_ARCHETYPE_SCALE."
    check: "BEHAVIORAL: 3 new tests in solver.test.ts's own new
      'archetypePreferredLaneIndex/Scale' describe block. Critically,
      these assert MECHANISM, not just shape: a populated
      archetypePreferredLaneIndex=0 (far) vs =2 (near) actually flips
      solveSlide's own winning candidate's lane (not just 'the search is
      ABLE to reach it', which is all the pre-existing 'lane search'
      tests asserted); a populated archetypePreferredScale='sm' vs 'lg'
      produces a strictly smaller/larger characterBox.w in enumerate()'s
      own output (proving the field is no longer dead -- pre-fix this
      assertion would have failed, both scales producing an identical
      characterBox since both silently fell back to the same
      DEFAULT_ARCHETYPE_SCALE). A third test pins the omitted-field
      case to prove zero behavior change for every pre-step-3 caller.
      All 24 solver tests (21 pre-existing + 3 new) and all 10 new
      archetype tests pass; 108/108 total in the layout/ dir."
    files:
      - packages/comic-primitives/src/layout/solver.ts
      - packages/comic-primitives/src/layout/solver.test.ts

  - act: "Threaded archetype context through the real render pipeline:
      ComicSlideCore.tsx now builds an ArchetypeContext ({ slideType:
      slide.type, isFirstSlide: slideIndex===0 }) -- slide.type was
      already in scope there (used for ComicFrame's own chrome styling)
      but previously dead-ended, never reaching PanelCore. Threaded as a
      new optional prop through PanelCore -> computePlacements ->
      trySolveSingleSpeakerPanel (solverBridge.ts), which now calls
      chooseArchetype() and populates SlideSpec's two fields for real.
      SolveResult now also surfaces which archetype was chosen (for
      diagnostics), honestly typed as Archetype|undefined rather than a
      fabricated default when the context is omitted."
    check: "BEHAVIORAL: real re-render of
      974-fixture-profrod-one-register-slides
      (dt comic-slides-render --protocol=974-fixture-profrod-one-register-slides
      --format=linkedin-carousel, run via Bash run_in_background per
      operational discipline), output PNGs viewed DIRECTLY (not
      inferred from logs):
      S1 (hook): character at mid lane, bubble in upper band, zero head
      overlap, tail correctly reaching the mouth -- CORRECT, matches
      RULING-310 SS2.3's own bubble-over/mid spec.
      S2 (intro, two-shot, untouched by this dispatch): both speakers
      side-by-side, reading order preserved, no regression -- CORRECT.
      S4 (cta): character at mid lane, bubble in upper band -- CORRECT,
      matches bubble-over/mid.
      S3 (explainer): bubble correctly in the upper-left with zero head
      overlap and a real tail; ARCHETYPE correctly resolves to
      'establishing' (confirmed via direct debug instrumentation on the
      real render path, removed before this filing -- see this ledger
      entry's own investigation note below); but the SOLVER's own
      argmin resolves the character to NEAR lane, not far/mid as
      RULING-310 SS2.3 names for S3. Investigated to root cause (not
      left as a mystery): reproduced byte-for-byte outside the browser
      bundle using the real fixture text/anchors/panel dimensions
      (1080x992, fontSize=45, real profrod default anchors), confirmed
      with solveSlide()'s own real hard-filter-then-argmin (not a
      manually-reimplemented cost loop, which gave a misleading result
      on a first attempt -- corrected before drawing this conclusion).
      far lane's best LEGAL candidate costs 2.924, mid's 2.073, near's
      1.962 -- near wins honestly on cost for this specific ~78-
      character, 4-clause dialogue line, REGARDLESS of
      archetypePreferredLaneIndex (tested 0/far and 1/mid, near still
      won both times) or archetypePreferredScale (tested sm/md/lg, near
      still won all three). Root mechanism: w4's lane-aware area-ratio
      term makes a LARGE near-lane character effortlessly 'afford' a
      long dialogue's necessarily-large bubble (low ratio deviation),
      while a small far-lane character cannot host the same bubble
      without a large ratio deviation, however this dispatch's own w6
      lane-preference term (weight 0.5) is tuned. Confirmed this is
      dialogue-length-dependent, not archetype-table-dependent: the same
      establishing/far archetype correctly wins for SHORT dialogue
      (tested against S1's own shorter line-length pattern). This is a
      real, load-bearing finding about the ALREADY-MERGED (RULING-310
      step 2, not this dispatch's own step 3) cost formula's own
      behavior on long dialogue, not a defect in this dispatch's table
      or plumbing -- flagged RULING-REQUESTED rather than silently
      declared passing or silently patched outside this SOW's own
      chartered scope (the charter is explicit: 'does not need to touch
      the cost formula itself')."
    files:
      - packages/comic-slides/src/compositions/ComicSlideCore.tsx
      - packages/comic-slides/src/compositions/PanelCore.tsx
      - packages/comic-slides/src/compositions/helpers/solverBridge.ts

  - act: "Gate run on branch before filing ready-for-review: make
      hygiene-check, npm run typecheck, make lint-ci, make test."
    check: "BEHAVIORAL: real command output inspected, not assumed --
      see this rev's own commit for the exact pass/fail state at filing
      time."
    files: []
---

# SOW — comic-slides-bubbles, Rev 10 (archetype table landed, RULING-REQUESTED on 2 items)

## What is DONE and verified (items 1/2, and 3/4 of RULING-310 SS4 step 3)

The six-archetype table is real, tested descriptor data
(`packages/comic-primitives/src/layout/archetypes.ts`), correctly wired
into the solver's own previously-dead `archetypePreferredLaneIndex`/
`archetypePreferredScale` fields, with a genuine (not cosmetic) bug fix
along the way: `archetypePreferredScale` was declared but NEVER READ
anywhere in the codebase before this rev (confirmed by grep before
writing any code — see comic-slides-bubbles-SOW-9's own recon finding 2).
`enumerate()` now actually consumes it.

The real render pipeline now threads archetype context end-to-end
(`ComicSlideCore.tsx` → `PanelCore.tsx` → `solverBridge.ts`), and three
of the fixture's four slides — S1, S2, S4 — visually verified correct
against RULING-310 §2.3's own concrete acceptance bar by direct PNG
view, not log inference.

## What is NOT done, and why (RULING-REQUESTED, not silently resolved)

**S3's resolved lane (near, not far/mid).** Investigated to a real,
reproduced root cause, not left as an open mystery: the solver's own
honest cost-based argmin (verified via `solveSlide()` itself, the real
function, not a hand-rolled reimplementation) resolves S3's real
dialogue text to `near` lane regardless of archetype preference, because
the already-merged (RULING-310 step 2, prior to this dispatch) w4
area-ratio cost term structurally favors large near-lane characters for
long dialogue lines. This is dialogue-length-dependent — the SAME
`establishing`/far archetype correctly wins for shorter text. Fixing
this within my own chartered scope (archetype table only, explicitly
NOT the cost formula) is not possible: I tested every lane-preference
and scale combination the archetype table can express, and `near` won
every time for S3's real ~78-character line. A real fix requires either
touching the already-merged cost formula's own weights (out of this
SOW's explicit scope) or Master/Sparring ruling that a longer-dialogue
slide legitimately resolving to `near` (not `far`/`mid`) is correct
solver behavior that RULING-310 §2.3's own worked example didn't
anticipate for this specific fixture's real text length.

**Carousel DPP feature-vector widening.** Confirmed absent from the
repo entirely (SOW-9's own recon finding 6, re-confirmed here before
filing) — RULING-307 §1's own carousel-composition design (DPP, tag-
driven expression) was apparently never built past its single-speaker
solver. There is nothing to "widen." Building one from scratch would be
real new mechanism, contradicting RULING-310 §2.3's own explicit framing
of this item as an extension, not an invention.

## Operational notes

Render run via `dt comic-slides-render`, backgrounded per operational
discipline. Debug instrumentation (`console.error` traces added to
`PanelCore.tsx`/`solverBridge.ts` during the S3 investigation) was
temporary and has been fully removed before this filing — confirmed by
`git status --short` showing only the real, intended file changes.

— comic-slides-bubbles STREAM (AGENT, RULING-206), 2026-08-19
