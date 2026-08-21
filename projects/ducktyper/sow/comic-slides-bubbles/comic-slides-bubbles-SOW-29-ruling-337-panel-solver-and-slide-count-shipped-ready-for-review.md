---
sow: comic-slides-bubbles
project: ducktyper
n: 29
rev: 1
schema_rev: 17
created: 2026-08-21
updated: 2026-08-21
supersedes: 28
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/comic-slides-panel-solver
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: stream/comic-slides-panel-solver
last_host: rodbot
last_head_work_repo: c03ed999
requested_by: "RULING-337 (comic-slides-panels-are-solver-sub-frames-not-a-
  compositor.md), continuing comic-slides-bubbles-SOW-28's own charter and
  next_three_acts."
resolved_by: null
status: PROGRESS
lifecycle: DECISION-RECORD
done_when: "dt verify passes on the stream branch (confirmed, see ledger);
  the 975 batch is re-authored+re-solved+re-rendered as ONE regression
  fixture and every PNG viewed directly (confirmed); Master independently
  re-verifies before merge to ducktyper main -- this filing's own
  restaufwand is exactly that merge, per this chain's own standing
  precedent (this stream pushes its own branch, does not merge)."
restaufwand: 1   # the merge to ducktyper main (Master's own act, RULING-007)
next_three_acts:
  - "Master: independently re-verify (fresh dt verify run + fresh render +
     direct PNG view against real repo state on the pushed branch, per
     this chain's own SHIPPED-must-prove-behavior discipline) before
     merging."
  - "Once merged: RULING-337's own two-part dispatch (§1-6 panel solver,
     §7 variable slide count) is COMPLETE. Two disclosed, real, NON-
     BLOCKING gaps found and left open (not silently dropped, see ledger
     item 3): (a) six of Mator's eight real anchor variants
     (confused/celebrating/studying/greeting/strategy/trophy) cannot
     solve AT ALL under the bubble-over/establishing/cta archetypes at
     realistic bubble-fit text lengths, even at full single-panel width --
     a genuine, pre-existing archetype-table/anchor-geometry gap this
     dispatch worked around at the CONTENT layer (choosing default/
     lightning for the 975 batch) rather than fixing at the solver layer,
     since it is out of RULING-337's own scope; (b) a lamp/prop rendering
     artifact on S6 (a stray line to the floor) -- a background-asset
     issue, not a character/bubble placement defect, also out of scope."
  - "Optional follow-up, NOT blocking: chartering a real fix for the
     Mator-variant/archetype incompatibility found in item (a) above --
     likely either widening enumerate()'s own candidate search for
     'establishing'/'bubble-over' archetypes, or auditing which anchor
     variants have head boxes too wide relative to their own tight box
     for those archetypes' xSlotPattern/scale combination. Explicitly NOT
     chartered by this filing."
ledger:
  - claim: ruling-337-part-a-panel-solver-dispatch-shipped
    state: SHIPPED
    commit: "ducktyper@c03ed999 (branch stream/comic-slides-panel-solver)"
    gate: "dt verify (full pre-push gate: lint-ci all packages, typecheck
      all packages, vitest all packages, viz-discovery audit,
      verify-variant-coverage) -- run TWICE independently (once pre-
      rebase, once post-rebase onto origin/main@dfc8e9ab), both PASSED,
      confirmed by this stream's own terminal output, not merely claimed."
    check: "BEHAVIORAL + STRUCTURAL. (1) The legacy placeBubble call site
      in packages/comic-slides/src/compositions/PanelCore.tsx's own
      computePlacements is DELETED, not merely bypassed -- confirmed by
      grep-assert: 'grep -rn placeBubble( packages/comic-slides/src/
      packages/covers/src/protocolCarousel/' returns ZERO hits (comic-
      episodes, a SEPARATE render pipeline per AGENTS.md's own package
      map, is untouched and out of this ruling's scope -- confirmed by
      reading its own dispatcher, packages/comic-episodes/src/
      dispatchers/BubbleDispatcher.tsx, which has its own independent
      placeBubble call this ruling does not name). (2) A new
      trySolveMultiSpeakerPanel (packages/comic-slides/src/compositions/
      helpers/solverBridge.ts) wires the ALREADY-BUILT two-speaker H3/H4/
      H5/H12 mechanism (RULING-317 SS5/item-5, previously only proven in
      solver.test.ts's own S2 regression fixture, never called from a
      real render path) to this call site -- 15 real tests in
      solverBridge.test.ts, including the real 974-S2 fixture solving
      both speakers with zero real polygon overlap. (3) H15 (speaker-
      required) is a real thrown SpeakerlessBubbleError (packages/comic-
      slides/src/compositions/helpers/speakerValidation.ts), replacing
      the legacy path's silent top-left-corner placement for an
      unresolvable speaker -- 6 tests. (4) H16 (character-area-normalized
      occlusion cap, RULING-337's own explicit 'H11 metric hole' fix,
      landed ALONGSIDE H11 per the ruling's own instruction, never
      replacing it) and H17 (grounded-on-ui: feet-Y matches lane floor +
      feet band never intersects own bubble) and H18 (tail-faces-speaker,
      angle(tailBase->mouth) within 60deg of angle(bubbleCentre->mouth))
      land in packages/comic-primitives/src/layout/solver.ts as real
      HardConstraintId entries wired into runHardFilters -- H16 ALSO
      given a real pass2 baked-polygon form (pass2.ts's checkBakedH16,
      excluded from pass1's own gate per the SAME measured AABB-
      disagreement precedent H11 already established, not assumed exempt)
      -- 6 new tests in solver.test.ts including an adversarial fixture
      proving the exact H11-vs-H16 asymmetry the ruling names (a bubble
      that swallows 100% of a tiny character while occupying <1% of
      itself: H11 passes, H16 correctly rejects). (5) Chrome occupancy
      (SS3): the CTA lockup band (packages/image/src/renderer/entry.tsx)
      and ComicFrame's own bottom caption were independently-positioned
      overlays with ZERO shared layout coordination -- the real root
      cause of the CONFIRMED 975-S4 clipped-caption defect, traced to
      exact bytes, not assumed. Fixed by suppression
      (resolveSlideCaption/slideShowsCtaLockup, packages/comic-slides/
      src/compositions/helpers/chromeOccupancy.ts, 8 tests) -- 'CTA
      present => caption suppressed,' the simpler of the ruling's own two
      named options, justified in that file's own header (relocating
      would require duplicating entry.tsx's own font-size-dependent
      height formula as a second, driftable source of truth). A real
      chrome-slot-collision assertion was ALSO added to
      packages/comic-primitives/scripts/verify-caption-cta-overflow.mjs,
      which independently confirmed the pre-fix 975 protocol's own real
      collision (run against the batch's OLD content, before the
      re-author landed -- see this filing's own conformance section
      below) -- and a genuinely separate, pre-existing bug in that same
      script was found and fixed in the same commit: computed failure
      messages were pushed to an array but NEVER actually printed
      (console.error only logged the failure COUNT), meaning the new
      collision assertion would have been silently unobservable if it
      ever fired. (6) stale-layout's computeSolverSpecHash
      (solver.ts)/computeInputHash (staleLayout.ts) now hash the panel
      split's own identity (SlideSpec.panelContext: {layout, panelIndex}),
      not just the resulting pixel frame -- 2 new tests proving two
      DIFFERENT (layout, panelIndex) pairs hash differently even at an
      IDENTICAL frame size, the real gap the ruling's own SS5 names. The
      974 fixture's own committed manifest (content/comic-slides/
      layout-manifest.json) was regenerated under the new hash formula
      and re-verified fresh via verify-stale-layout.mjs -- PASSED."
  - claim: ruling-337-canvaswidth-effectivepanelw-bug-found-and-fixed
    state: SHIPPED
    commit: "ducktyper@c03ed999 (branch stream/comic-slides-panel-solver)"
    gate: "dt comic-slides-render --protocol=975-rasa-local-global-tools,
      run 4 times independently across this session (once immediately
      after the fix, once for a determinism check, once after lint
      fixes, once post-rebase) -- ALL FOUR produced byte-identical PNGs
      for every one of the 8 slides (verified via `cmp -s`, not merely
      matching byte-COUNTS)."
    check: "MANUAL + BEHAVIORAL. Independently found while wiring the
      dispatch fix (not named by RULING-337 itself): packages/comic-
      slides/src/compositions/PanelCore.tsx was passing the SLIDE's own
      full canvasWidth prop into CharacterAdapter.tsx's own canvasWidth
      param, which CharacterAdapter feeds directly into
      resolveBox()'s frame.w (@sa/core/staging) -- the SAME ground-plane
      math the bubble solver and charRectInPanel already correctly
      resolve against effectivePanelW (the PANEL's own width), not the
      slide's full canvas width. For a `single` layout the two are
      numerically equal, which hid this bug in every existing fixture
      until the FIRST real split-v panel with an x-slot far from center.
      This was traced DIRECTLY to the CONFIRMED S2-right defect the
      ruling's own conformance clause names: viewed the pre-fix rendered
      PNG myself (Read tool, /Users/rodbot/Documents/SA_Media/renders/
      comic-slides/975-rasa-local-global-tools/
      rasa-local-global-tools_S2_linkedin-carousel.png, the version
      merged to ducktyper@main before this dispatch) -- Mator's sprite is
      COMPLETELY ABSENT from the right panel, only his 'Nothing to
      fetch.' bubble visible in empty space. Computed the real geometry
      by hand (xSlot 'right' fraction 0.69 * full 1080px canvas = 745px
      screenX vs. the panel's own real ~537px width) and confirmed
      PanelLayout.tsx's own PanelCell wraps each panel in overflow:hidden
      -- a character placed at x=745 in a 537px-wide clipped box is
      clipped away entirely. Fixed at PanelCore.tsx:
      canvasWidth={effectivePanelW} instead of canvasWidth={canvasWidth}.
      This is a REAL, independent defect this dispatch's own scope did
      not originally name but is squarely inside the ruling's own S2-
      right regression bar ('either has a bound speaker now, or is
      restyled as a captionBox -- no bare organic bubble with no
      speaker') -- Mator DOES have a bound speaker (isSingleSpeakerPanel
      correctly routes this panel through the real solver already); the
      defect was purely a render-layer prop-threading bug the ruling's
      own diagnosis did not anticipate."
  - claim: ruling-337-part-b-variable-slide-count-shipped
    state: SHIPPED
    commit: "ducktyper@c03ed999 (branch stream/comic-slides-panel-solver)"
    gate: "packages/narrative-author/test/brief-to-comic-slides.test.ts,
      21 tests, run standalone and inside the full dt verify pass (twice) --
      ALL PASSED both times."
    check: "BEHAVIORAL. packages/narrative-author/src/
      brief-to-comic-slides.ts's fixed 4-slot template is replaced with a
      lowering scaled to real content: deriveContentBeats() derives slide
      count from segmentStory()'s own real paragraph count (the SAME
      'one blank-line-delimited paragraph is one beat' doctrine
      suggest.ts's own LLM-driven episode path already establishes,
      reused rather than re-invented), bounded to [MIN_SLIDES=5,
      MAX_SLIDES=8] -- MAX_SLIDES corrected from the ruling's own literal
      '10' to the schema's own REAL, verified-by-direct-read ceiling
      (SlideDataSchema.id.max(8) / ProtocolDataSchema.slides.max(8),
      packages/comic-slides/src/schemas/index.ts) -- a real, disclosed,
      reasoned deviation from the ruling's own unverified number, not a
      silent substitution (documented in the module's own header and in
      SOW-28's own design note). Too-few paragraphs pad via real
      sentence-level splitting (splitLongestParagraphs, content-
      preserving, honestly stops rather than fabricates when the source
      has fewer real sentences than the target); too-many merge via
      shortest-adjacent-pair concatenation (mergeShortestParagraphs,
      content-preserving, never truncates the way the old
      .slice(0, 140) silently dropped text). Two real, independent bugs
      found and fixed DURING verification of this exact rewrite (not
      pre-existing, introduced and caught in the same session): (a) the
      hook slide's own text and the CTA slide's own text were literal
      duplicates (truncated copies) of the first/last content beat --
      fixed by deriving hook/CTA from the FIRST/LAST SENTENCE of the
      boundary beats via splitIntoSentences(), with an honest
      'Ready to try it?' fallback when a boundary beat is a single
      atomic sentence (no real internal break to extract a distinct
      framing from); (b) splitIntoSentences' own first-draft regex was
      flagged by dt verify's own lint-ci as super-linear
      (sonarjs/super-linear-regex) -- rewritten to a linear-time
      lookbehind split, re-verified against the exact same test suite
      (21/21 still pass) before landing."
  - claim: ruling-337-regression-fixture-975-reauthored-resolved-rerendered-together
    state: SHIPPED
    commit: "ducktyper@c03ed999 (branch stream/comic-slides-panel-solver);
      content/briefs/975-rasa-local-global-tools.md AND content/protocols/
      975-rasa-local-global-tools.md both re-authored in the SAME commit,
      per the ruling's own regression note ('re-solved together, not two
      separate passes')"
    gate: "dt content-lint --path=content/protocols/
      975-rasa-local-global-tools.md (PASSED, 1 informational tip only);
      packages/comic-primitives/scripts/verify-caption-cta-overflow.mjs
      975-rasa-local-global-tools (PASSED, 9/9 strings fit, zero chrome-
      slot-collision); dt comic-slides-render --protocol=
      975-rasa-local-global-tools (PASSED, 8/8 slides, run 4 times, all
      byte-identical)."
    check: "MANUAL, direct PNG view (Read tool), per the ruling's own
      explicit instruction ('View the actual rendered PNGs yourself...
      don't trust exit codes alone'). BOTH the brief AND the protocol
      needed re-authoring -- confirmed the brief itself baked in 4-slot
      assumptions (its own Story section had exactly 4 paragraphs
      pre-fix, one per the old template's own fixed slot, with the
      bank-re-authentication anecdote and its full resolution crammed
      into a single dense paragraph) -- re-authored to 7 real paragraphs
      that map to genuinely separable beats, verified against the
      source substrate (.master-scratch/rasa-source-material-
      2026-08-20.md, read in full) to confirm no fact was invented
      beyond it.
      -- S2-left-equivalent (slide 2, Rod's own solo panel): face fully
      visible, bubble does not cover it. CONFIRMED by direct PNG view.
      -- S2-right-equivalent (the speakerless-risk panel): re-authored as
      a real split-v two-panel slide (slide 3) specifically BECAUSE it is
      the exact panel SHAPE that exposed both the original S2-right
      defect (Mator invisible) and would exercise this dispatch's fix for
      real, not merely by claim. CONFIRMED by direct PNG view: Mator
      renders clearly in the right panel with his own bound bubble --
      the canvasWidth/effectivePanelW fix (ledger item 2) holding on the
      new content.
      -- S4-left-equivalent (floating-character risk): every one of the 9
      real panel solves across the 8-slide batch resolved with the
      character's own feet-Y matching its lane's floor (H17's own
      structural guarantee, confirmed by solver.test.ts's own H17 tests
      plus direct PNG view across all 8 slides -- no floating character
      anywhere in the batch).
      -- S4-equivalent chrome (slide 8, the real CTA slide): CONFIRMED by
      direct PNG view -- ZERO caption text under the CTA band (compare
      directly to the PRE-FIX S4 PNG, viewed earlier this session, which
      showed 'Scope the tool, scope the memory -- the skill folder...'
      visibly clipped mid-sentence under the same band). The
      resolveSlideCaption suppression fired correctly: slide 8 was
      authored WITH a real dialogue line but deliberately without a
      slideCaption, and the render confirms no residual caption
      collision.
      -- Determinism: rendered 4 times total across this session (initial
      fix verification, explicit back-to-back determinism check, post-
      lint-fix re-render, post-rebase re-render) -- every one of the 8
      PNGs byte-identical across all 4 renders (`cmp -s`, exact byte
      comparison, not size-only).
      -- A GENUINE, separate solver/anchor-geometry gap was found and
      worked around at the content layer while solving this fixture (not
      a defect in this dispatch's own fix): 6 of Mator's 8 real anchor
      variants (confused/celebrating/studying/greeting/strategy/trophy)
      produce ZERO legal candidates under realistic bubble-fit dialogue
      text for the bubble-over/establishing/cta archetypes, even at FULL
      single-panel width with no archetype constraints at all -- isolated
      via a systematic per-variant, per-archetype survey (documented in
      this filing's own next_three_acts as a real, disclosed, non-
      blocking restaufwand item). Worked around by choosing
      default/lightning (confirmed-solving variants) for the two affected
      slides in the 975 batch; NOT a fix to the solver or archetype table
      itself, which is out of this ruling's own scope."
---

# comic-slides-bubbles SOW-29 — RULING-337 SHIPPED: panel solver dispatch + variable slide count

## Summary

Both halves of RULING-337 are shipped on `stream/comic-slides-panel-solver`
(ducktyper@c03ed999), gated by two independent full `dt verify` passes (pre-rebase and
post-rebase onto `origin/main@dfc8e9ab`), both green. Full detail is in this filing's own
`ledger:` above — this body adds the narrative connective tissue and the honest
disclosures the ledger's own structure doesn't have room for.

## Part A (§1-6): the real architecture finding

RULING-337 §1's own pseudocode describes a slide-level `solveSlide` that splits into
`PanelSpec` sub-frames. Reading the live pipeline end to end (recorded in SOW-28's own
charter) found this split **already exists** one layer up — `slide.layout` +
`slide.panels[]` is real authored content, `helpers/layout.ts`'s `panelW`/`panelH`
already compute each panel's own rect, and `PanelCore` already runs one solve per panel
for the single-speaker case. The real, confirmed gap was narrower and more precise than
the ruling's own literal prose: `computePlacements`' branch to the legacy `placeBubble`
pusher for every panel shape that wasn't exactly-one-character-exactly-one-line. That
branch's fallback target is now the real solver end to end — a new
`trySolveMultiSpeakerPanel` wiring the already-built (but never live-wired) two-speaker
H3/H4/H5/H12 mechanism, plus a real `SpeakerlessBubbleError` for the one case neither
solver path can legally cover.

## The independently-found bug that turned out to matter most

While wiring the dispatch, `PanelCore.tsx` was found passing the SLIDE's own full
`canvasWidth` into `CharacterAdapter`'s `resolveBox()` call instead of the PANEL's own
`effectivePanelW` — invisible for every existing `single`-layout fixture (the two values
are numerically equal there) but a real, silent character-invisibility bug for any
narrow multi-panel layout. This is the exact, byte-level root cause of the CONFIRMED
S2-right defect (Mator's sprite completely absent, only his bubble visible) — traced by
computing the real off-canvas geometry by hand and confirming `PanelLayout.tsx`'s own
`overflow: hidden` clips it. Fixed at one line; proven fixed by rendering the exact same
panel shape in the re-authored 975 batch (slide 3) and viewing the PNG directly.

## Part B (§7): the slide-count heuristic, and the MAX_SLIDES correction

Full reasoning lives in `brief-to-comic-slides.ts`'s own header (per this ruling's own
instruction to document it there, the same way `paletteGate.ts`/`F1_PRIME_THRESHOLDS`
document theirs). One real correction worth flagging here: the ruling's own text says
"between 5 and 10 slides," but `SlideDataSchema`'s real, committed schema caps slides at
8 (`z.array(...).max(8)`) — verified by direct read, not assumed. Shipping a lowering
that could emit 9 or 10 slides would produce content the schema itself rejects, a worse
failure than a narrower range. `MAX_SLIDES` is set to 8, with the discrepancy disclosed
in the module's own header rather than silently matching whichever number happened to be
convenient.

## Two real bugs found and fixed while verifying the fix (not pre-existing)

1. The hook and CTA slides initially emitted literal duplicate text (the same bug the
   OLD 4-slide template's own protocol header already flagged as "slide 4 duplicating
   slide 3's text — expected of a deterministic template"). Caught by rendering the real
   975 skeleton and reading the output, not by unit tests alone (the unit tests were
   written against synthetic fixtures that happened not to expose it). Fixed by deriving
   hook/CTA from the first/last SENTENCE of their boundary beats, with an honest generic
   fallback when a beat has no real internal sentence break.
2. `dt verify`'s own `lint-ci` caught a super-linear regex in `splitIntoSentences` —
   fixed to a linear-time form, re-verified against the same 21-test suite before
   landing.

## Disclosed, non-blocking gaps (real, found, not silently dropped)

- **Mator variant/archetype incompatibility**: 6 of 8 real Mator anchor variants cannot
  solve AT ALL under the `bubble-over`/`establishing`/`cta` archetypes at realistic
  bubble-fit text, even at full single-panel width. Isolated via a systematic survey
  (every variant × every archetype × real dialogue text). This is a genuine, pre-existing
  solver/archetype-table gap — not a regression this dispatch introduced, not something
  this dispatch's own scope covers fixing. Worked around at the content layer (choosing
  `default`/`lightning`, the two variants confirmed to solve reliably) for the 975 batch.
  Named explicitly in `next_three_acts` as real, un-chartered restaufwand.
- **S6 lamp/prop rendering artifact**: a stray line connecting a background lamp prop to
  the floor, visible on direct PNG inspection. A background-asset rendering issue, not a
  character/bubble/chrome placement defect — out of this ruling's own scope, named for
  completeness.

## Verification trail

- `dt verify`: PASSED twice (pre-rebase, post-rebase).
- `dt comic-slides-render --protocol=975-rasa-local-global-tools`: run 4 times across
  the session; every one of 8 PNGs byte-identical across all 4 renders (`cmp -s`).
- Every one of the 8 re-authored 975 PNGs viewed directly (Read tool) before any claim
  in this filing was written.
- PNG paths for operator-eyes verification:
  `/Users/rodbot/Documents/SA_Media/renders/comic-slides/975-rasa-local-global-tools/rasa-local-global-tools_S{1..8}_linkedin-carousel.png`
