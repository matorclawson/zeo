---
sow: comic-slides-bubbles
project: ducktyper
n: 9
rev: 1
schema_rev: 17
seat: STREAM
created: 2026-08-19
updated: 2026-08-19
supersedes: 8
status: PROGRESS
lifecycle: RECON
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
  Recon complete, plan filed, ready to implement. Same done_when as
  SOW-8's charter carries forward unchanged for the NEXT rev (the real
  implementation rev): six archetypes as real descriptor data; solver's
  archetypePreferredLaneIndex/archetypePreferredScale populated per slide
  (w6/w7 doing real work, archetypePreferredScale actually consumed --
  see finding 2 below, it is currently a dead field); carousel DPP item
  -- see finding 5, a real discrepancy flagged for Master, NOT silently
  built past or silently dropped; re-render 974-fixture and view every
  PNG.
restaufwand: 1   # implementation itself -- this rev is recon+plan only
next_three_acts:
  - "build six-archetype descriptor table in @sa/comic-primitives/layout
     (new archetypes.ts) with real lane/x-slot/bubble-zone/height values
     per RULING-310 §2.3's own concrete S1/S4/S3 mapping"
  - "thread slide.type (+ speaker count, + slideIndex===0) through
     ComicSlideCore -> PanelCore -> computePlacements ->
     trySolveSingleSpeakerPanel -> SlideSpec, wire archetypePreferredScale
     into enumerate()'s scale selection (currently dead, see finding 2)"
  - "re-render 974 fixture (dt comic-slides-render, backgrounded), view
     every PNG directly, describe what's seen -- the real proof bar"
ledger:
  - act: "recon: read RULING-310 + RULING-307 in full, read real current
      solver.ts (1063 lines), staging.ts (325 lines), solverBridge.ts,
      ComicSlideCore.tsx, PanelCore.tsx, comic-slides schemas/index.ts,
      974 fixture, solver.test.ts -- all directly, not trusted from the
      charter's own summary (charter itself warns line numbers will have
      moved)"
    check: "BEHAVIORAL: not applicable to a recon-only rev -- no code
      changed. Verification was direct file reads, reported with real
      file paths and line numbers below, not inference from the charter
      or ruling text alone."
    files: []
---

# SOW — comic-slides-bubbles, Rev 9 (recon + plan, RULING-310 step 3)

## Recon findings, each independently verified by direct read

**1. `SlideSpec.archetypePreferredLaneIndex`/`archetypePreferredScale` confirmed
real and present** (`packages/comic-primitives/src/layout/solver.ts:135,143`).
`archetypePreferredLaneIndex` feeds a real, wired w6 cost term
(`solver.ts:882,915-924`) that is a no-op only because every real caller
leaves it `undefined` today — confirmed by reading the ONE real production
call site, `packages/comic-slides/src/compositions/helpers/
solverBridge.ts:248-257`, which builds `SlideSpec` without setting either
field.

**2. `archetypePreferredScale` is currently a DEAD field** — declared
(`solver.ts:143`) but never read anywhere in `costOf` or `enumerate`.
`enumerate()` (`solver.ts:528`) hardcodes `scale: ScaleKey =
DEFAULT_ARCHETYPE_SCALE` (`"md"`) regardless of what `archetypePreferredScale`
holds. This is a real gap the charter's own framing ("populate those
existing fields") doesn't fully anticipate — populating the field alone
does nothing; `enumerate()`'s scale selection must also be wired to consult
it (or the field's role must be redefined as a `ScaleKey` selector rather
than a raw 0..1 fraction, since `SIZE_MULTIPLIER`/`ScaleKey` in
`@sa/core/staging.ts:190-194` is the real sm/md/lg vocabulary already in
use, not a continuous 0..1 value as the current doc comment describes).

**3. `@sa/core/staging` (`packages/core/src/staging.ts`, read in full,
325 lines) has NO archetype concept and should get none.** `GroundPlane`/
`resolve()`/`resolveBox()` are deliberately archetype-agnostic
lane/xSlot/sizeKey geometry (confirmed: `GroundPlane` interface,
lines 53-58, has zero archetype-shaped fields). The archetype table
belongs one layer up, in `@sa/comic-primitives/layout`, producing the
`(laneIndex, scale)` preference that gets fed INTO `SlideSpec` — this
matches the charter's own instruction not to touch `resolve()`'s cost
math or the ground-plane layer.

**4. Real plumbing gap: `slide.type` does not reach the solver today.**
`ComicSlideCore.tsx:95` has `slide.type` in scope and passes it to
`<ComicFrame slideType={slide.type}>` for chrome styling only. It is
NOT passed to `<PanelCore>` (prop list at `ComicSlideCore.tsx:103-128`
has no `slideType`). `PanelCoreProps` (`PanelCore.tsx:161-184`) and
`computePlacements()` (`PanelCore.tsx:85-138`) have no visibility into
slide-level `type`, `slideIndex===0` (thumbnail/cover rule), or how many
speakers are in the slide as a whole. This must be threaded through as
new props/params: `ComicSlideCore -> PanelCore -> computePlacements ->
trySolveSingleSpeakerPanel -> SlideSpec`.

**5. `packages/comic-slides/src/schemas/index.ts` (read in full, 531
lines) confirmed to have NO archetype-shaped field.** `SlideTypeSchema`
(line 232) is `z.enum(["hook","intro","explainer","cta"])` — the 4-slide
narrative arc, genuinely distinct from RULING-310's six archetypes.
`PanelLayoutSchema` (lines 113-121, `single/split-h/split-v/trio/quad/
feature`) is the panel-GRID concept, also distinct. No field named
`archetype`/`staging`/`composition` exists anywhere. Six archetypes will
be a computed (not authored) decision, consistent with the "no `position`
field, never authored directly" discipline `staging.ts`'s own header
already establishes for lane/xSlot (`staging.ts:6-11`).

**6. Real, load-bearing discrepancy in RULING-310 §2.3 itself, flagged
here rather than silently resolved either way.** §2.3 frames the carousel
DPP feature-vector widening ("(archetype, variant, lane, x-slot)") as "an
extension of one already ruled (RULING-307)... not a new mechanism."
Direct repo-wide grep (`dpp|variety.?gate|feature.?vector|preferenceGP`
across `packages/comic-slides/src` and `packages/comic-primitives/src`,
zero hits) confirms **no DPP/variety-gate/PreferenceGP machinery exists
anywhere in comic-slides.** RULING-307 §1's own carousel-composition
design (five archetypes, DPP, tag-driven expression/variant, all named in
RULING-307 §1's "Carousel composition" section) was apparently never
built — only its single-speaker solver (RULING-310 steps 1-2) shipped.
There is nothing on disk to "widen." Building a DPP gate from scratch
(mirroring `packages/covers/src/coverFrame/gate/{features,dpp,candidates}
.ts`, the only real DPP implementation in the repo, confirmed by direct
read of `features.ts:150-162` for its 60-dim feature vector shape) would
be REAL NEW MECHANISM — the opposite of what §2.3 explicitly says this
step should be. **This is an open question fenced to Master/Sparring; it
does not block items 1/2/4 of this step's own done_when, which are fully
specified and unambiguous, and I am proceeding on those unfenced per
RULING-206's own "an open question fences one direction, it does not
halt you."**

**7. Fixture confirmed** (`content/protocols/
974-fixture-profrod-one-register-slides.md`, read in full): S1=hook
(1 speaker), S2=intro (2 speakers, already two-shot, untouched —
`isSingleSpeakerPanel` in `solverBridge.ts:114-121` requires exactly 1
character), S3=explainer (1 speaker, has `sfxText: "CHALK!"`), S4=cta
(1 speaker). Matches RULING-310 §2.3's own S1/S4→bubble-over/mid,
S3→establishing-or-bubble-over/far-mid mapping exactly.

**8. Render command confirmed**: `dt comic-slides-render
--protocol=974-fixture-profrod-one-register-slides` (or `make
comic-slides-render protocol=974-fixture-profrod-one-register-slides`),
output to `$SA_MEDIA_ROOT/renders/comic-slides/
974-fixture-profrod-one-register-slides/` — cross-confirmed in
`Makefile:1061-1063`, `packages/cli/src/commands/render.ts:368-390`,
`AGENTS.md:41`.

## Plan for the implementation rev (next)

1. New `packages/comic-primitives/src/layout/archetypes.ts`: six-archetype
   descriptor table (`establishing`/`bubble-over`/`bubble-beside`/
   `two-shot`/`reaction`/`cta`), each a plain data record fixing
   `laneIndex`, an x-slot pattern, bubble-zone preference, and a
   character-height/scale target, with real values taken from RULING-310
   §2.3's own concrete mapping. A pure `chooseArchetype(input)` selector
   function, computed not authored (finding 5).
2. Thread `slide.type`/relevant context through the render tree (finding
   4) and populate `SlideSpec.archetypePreferredLaneIndex` for real.
3. Fix `archetypePreferredScale`'s dead-field problem (finding 2) — wire
   it into `enumerate()`'s scale selection, or redefine its contract to
   match the real `ScaleKey` (`sm`/`md`/`lg`) vocabulary if a continuous
   fraction was never the right shape.
4. New tests in `solver.test.ts` mirroring/extending the existing `lane
   search` describe block, asserting a populated
   `archetypePreferredLaneIndex` actually steers the winning candidate
   (today's tests only assert the search is ABLE to prefer far/mid, never
   that a real preference does so — confirmed by reading `solver.test.ts`
   in full, 392 lines).
5. Re-render 974, view every PNG, describe what's seen — the real proof.
6. File the DPP discrepancy (finding 6) explicitly in that rev's own SOW
   too, not just here, so it survives to Master's review regardless of
   which rev they read first.

## What stands unchanged (confirmed by direct read, not assumed)

`@sa/core/staging.ts`'s `GroundPlane`/`resolve()`/`resolveBox()` — zero
changes needed or planned (finding 3). RULING-307 §1/§3 (anchor
derivation, bubble geometry) — not touched, not read into question by
this recon. `packages/covers/`, `packages/screenwriter/`,
`content/definitions/story/` — zero file overlap confirmed; worktree
`git status` shows only `package-lock.json` modified (pre-existing,
unrelated to this stream's own edits, not yet touched by me).

— comic-slides-bubbles STREAM (AGENT, RULING-206), 2026-08-19
