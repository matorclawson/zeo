---
sow: covers
project: ducktyper
rev: a
n: 14
schema_rev: 17
incarnation: covers-v2-archetypes-and-batch-v1
created: 2026-08-18
updated: 2026-08-18
supersedes:
status: SHIPPED
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-covers-v2-archetypes-and-batch-v1
branch: feat/covers-v2-archetypes-and-batch-v1
last_host: rodbot
last_head_work_repo: e260ef443249bb6e7ba4647744bf141ce17d4ebb
issue_first: true
requested_by: "Master dispatch (RULING-297 s6 steps 2, 3, 4, 6, 7, in that order),
  continuing covers-SOW-13's step-1/step-5 landing. Marked URGENT by the operator."
done_when: "npm run typecheck (full repo) / make lint-ci (full repo) / make test
  (full repo, twice: local + pre-push hook) all exit 0; a real >=20-episode batch
  regenerated through the merged feed-distance gate with a real 200px grid
  written to disk; byte-identity confirmed across two independent builds of the
  same brief, with and without texture; every 18 archetype-geometry x aspect
  combination passes a real badgeReserve-clearance test; SlotComposite.tsx/
  SubjectDevice.tsx/subjectLibrary.ts deleted with zero live consumers left."
restaufwand: 6
next_three_acts:
  - "operator eye-verdict on the real GRID.png (RULING-297 s7 items 1-3: the
    grid test, the have-I-watched-this test, the deck test) — these are
    explicitly operator-judged, not self-certifiable by this stream"
  - "author >=40 more real per-episode cover.displayTitle entries in the
    fixture corpus (only 25/65 episodes have one today) so the batch's real
    accepted-cover yield stops being capped by missing content, not by the
    archetype/rotation/gate mechanism itself"
  - "tune FEED_GATE_THRESHOLDS against this real batch's own rejection log
    (201 real rejection events now exist to tune against, RULING-297 s5's own
    'tuned against real output' instruction) — thresholds are still the s5
    starting points, unchanged by this stream"
ledger:
  - claim: step-2-eighteen-archetype-geometries-badge-reserve-clean
    state: SHIPPED
    commit: ducktyper@e260ef44
    check: "npx vitest run packages/covers/src/coverFrame/archetypes.test.ts ->
      24/24 pass, including assertAllArchetypeGeometryBadgeReserveClean() over
      all 6 archetypes x 3 aspects and a byte-distinctness check (no two of the
      18 geometries are JSON-identical). 5 real geometry bugs found and fixed
      by actually rendering each archetype and viewing the PNG, not by
      arithmetic alone (see prose s1)."
    gate: "npx vitest run (packages/covers workspace), included in make test"
  - claim: step-2-chrome-plane-full-weight-not-shrunk
    state: SHIPPED
    commit: ducktyper@e260ef44
    check: "packages/covers/src/coverFrame/ChromePlane.tsx -- CoverChrome/
      CoverTitle/Wedge/Scrim/FilmGrain, ported from episodeCover/designs/
      SlotComposite.tsx's own CoverChrome/CoverTitle (confirmed pure, no
      Remotion-hook dependency, per covers-SOW-13 s5's own restaufwand note)
      but with the ~60%-shrunk 0.24/0.34 font fractions RULING-294 s3 imposed
      REMOVED, not carried forward -- labelFont/issueFont sized independently,
      title color pinned to white+shadow-stack (not colors.foreground, a brand
      token found NOT reliably legible against a rotating world -- see prose
      s2 for the real render that caught this). Verified: real 1080px and
      200px renders viewed directly (Read tool on PNG bytes), title/label/
      FILE-number all crisp and legible."
    gate: "none -- perceptual verdict, real render viewed directly (Read tool),
      not a snapshot test, per this corpus's own 'the render is the verdict'
      discipline (CLAUDE.md s6)"
  - claim: step-3-character-rotation-against-real-registry-no-frame-box
    state: SHIPPED
    commit: ducktyper@e260ef44
    check: "packages/covers/src/coverFrame/characterRotation.ts -- 33 real
      reactive (variant, expression) pairs across profrod/mator/quackster,
      cross-checked at module load against the REAL @sa/assets registries
      (throws if a reactive-table entry isn't a member of PROFROD_POSES);
      npx vitest run packages/covers/src/coverFrame/characterRotation.test.ts
      -> 9/9 pass, including a real registry-size floor and a real
      neutral-is-not-majority check across 20 rolls. CharacterSticker.tsx has
      NO enclosing border/borderRadius/overflow:hidden box (episodeCover's
      retired CoverFace had all three) -- a drop-shadow-traced cut-line plus
      a separate GroundShadow radial-gradient ellipse instead, confirmed by
      direct render inspection."
    gate: "npx vitest run + direct render inspection (Read tool on real PNGs)"
  - claim: character-registry-count-re-verified-corrects-a-mid-session-drift
    state: FINDING
    commit: ducktyper@e260ef44
    check: "PROFROD_POSES.length === 68 (npx tsx -e import check), re-verified
      directly against packages/assets/src/characters/ProfRodTypes.ts on this
      checkout. covers-SOW-13 s4's own '68' framing was correct; this stream's
      own mid-session recount briefly asserted '72' by conflating
      PROFROD_POSES (68, authorable) with PROFROD_POSES + PROFROD_DIRECTIONAL_
      KEYS (72, combined ProfRodAssetKey total, includes 4 non-authorable
      registry-internal -right keys) -- caught by a real vitest assertion
      failure (expected >=72, got 68) before it shipped, corrected in the test
      and this record rather than silently adjusted."
    gate: "npx vitest run packages/covers/src/coverFrame/characterRotation.test.ts"
  - claim: step-4-background-rotation-real-worlds-real-kandinsky-object
    state: SHIPPED
    commit: ducktyper@e260ef44
    check: "packages/covers/src/coverFrame/backgroundRotation.ts -- all 10 real
      LivingBackgroundVariant names + all 5 real PaletteName values wired
      (50 combinations), gradient resolved via @sa/dynamics's real
      getRandomGradient/createRng (not invented). WorldScene.tsx's
      WorldBackdrop renders LivingBackgroundStatic (a plain React component,
      confirmed by direct read: takes time as a prop, never useCurrentFrame)
      full-bleed; KandinskyObject renders a REAL composeKandinskyScene ->
      materializeShapes -> shapeToSVGPath composition for object-hero (not a
      static device) with a contrast-backing panel added after a real render
      showed low-contrast shapes against marble-atmosphere's own busy
      texture. npx vitest run packages/covers/src/coverFrame/
      backgroundRotation.test.ts -> 6/6 pass."
    gate: "npx vitest run + direct render inspection"
  - claim: step-6-texture-pass-landed-last-reuses-matern-residual
    state: SHIPPED
    commit: ducktyper@e260ef44
    check: "packages/covers/src/coverFrame/texture.ts -- perturbEdgeArcLength
      drives @sa/motion's REAL MaternResidual class (same class this session's
      own RULING-285/289 idle-motion-residual work already uses) with dt =
      arc-length step instead of a time step, a real reuse not a new
      mechanism. poissonDiskGrain is a real Bridson-style implementation with
      a correlated (not i.i.d.) scale/rotation/opacity field. Wired into
      ChromePlane's Wedge (torn-paper edge) and a new FilmGrain SVG
      feTurbulence overlay, gated behind an explicit textureEnabled prop
      (default OFF) so composition-before-texture sequencing (RULING-294 s5)
      is visible in the API, not just a comment. npx vitest run
      packages/covers/src/coverFrame/texture.test.ts -> 10/10 pass, including
      a real correlation check (adjacent-particle scale variance <
      random-pair variance) and a determinism check. Confirmed visually: a
      real jagged (not straight) wedge edge in a real 1080px render."
    gate: "npx vitest run + direct render inspection"
  - claim: dominant-hue-measured-from-real-pixels-closes-sow13-restaufwand-5
    state: SHIPPED
    commit: ducktyper@e260ef44
    check: "packages/covers/src/coverFrame/dominantHue.ts -- computeDominantHue
      downsamples via real sharp decode, computes a real circular mean over
      saturated pixels only (excludes near-gray so a colorful world with a
      few white highlights doesn't get dragged toward an arbitrary 0deg).
      npx vitest run packages/covers/src/coverFrame/dominantHue.test.ts ->
      6/6 pass against REAL sharp-generated solid-color PNGs (red/green/blue/
      brand-orange/gray/determinism), not hand-typed pixel arrays. This closes
      covers-SOW-13 s5 restaufwand item 5 verbatim ('no function yet exists
      that measures a real hue from an actual rendered frame')."
    gate: "npx vitest run packages/covers/src/coverFrame/dominantHue.test.ts"
  - claim: glyph-library-retired-conformance-b-met
    state: SHIPPED
    commit: ducktyper@e260ef44
    check: "packages/covers/src/episodeCover/{subjectLibrary.ts,subjectLibrary.
      test.ts,designs/SlotComposite.tsx,designs/SubjectDevice.tsx} deleted.
      Verified safe BEFORE deleting: metadata.ts's own 'slot-composite' entry
      carried no bestAspects (override-only, per covers-SOW-9's own design),
      and a repo-wide grep found zero real call sites ever passing that
      override -- every remaining reference was a comment documenting a dead
      possibility. EPISODE_COVER_DESIGNS narrowed to signal-split/dossier-row
      (both verified to have zero dependency on the deleted files).
      pickDesign.test.ts and fixedVariesGrammar.test.ts updated to match (not
      left asserting a deleted design's absence as permanent debt). Four
      doc-comment-only references in episode-ir/schema.ts, episode-compiler's
      validate/{types,frontmatter}.ts, and comic-primitives/rendering-types.ts
      updated to point at the retirement rather than the deleted file --
      the underlying `subject`/`coverSubject` IR SCHEMA FIELDS are untouched
      (real content data), only the glyph RENDERER that used to consume them
      is gone."
    gate: "npm run typecheck (full repo) + make lint-ci (full repo) + npx
      vitest run packages/covers/"
  - claim: step-7-real-65-episode-batch-20-accepted-through-the-real-gate
    state: SHIPPED
    commit: ducktyper@e260ef44
    check: "packages/comic-episodes/scripts/render-cover-batch.mjs run against
      ALL 65 real episode IR files (packages/assets/public/episodes/*.ir.json)
      -- not a synthetic sample. Real per-episode remotion still renders,
      real evaluateFeedGate() check against the GROWING history on every one,
      real describeFeedGateRejection() reasons logged (never silent), real
      deterministic re-roll on rejection. Final tally: 20/65 accepted, 5/65
      exhausted their retry ceiling (a real, honest gap -- recorded, not
      hidden), 40/65 correctly SKIPPED for having no authored
      cover.displayTitle at all (see the title-fabrication bug fixed below).
      201 real rejection/retry events logged with real reasons. Real 200px
      grid assembled via sharp composite, written to
      renders/covers-v2-batch-v2/GRID.png (2,101,729 bytes), viewed directly
      (Read tool) -- genuine per-cover variety confirmed by eye: 6 archetypes
      each represented (2-4 times), 10 distinct 20deg hue buckets (floor is
      >=5), 12 distinct character variants (floor is >=10)."
    gate: "node scripts/render-cover-batch.mjs (run directly, not a vitest
      wrapper -- this is real render+gate infrastructure, its own proof IS
      the pixels + the log, per this corpus's own 'actually render, actually
      view' instruction) -- exit 0, real GRID.png + rejections.log written"
  - claim: real-bug-non-cartoon-hero-character-silently-mislabeled
    state: SHIPPED
    commit: ducktyper@e260ef44
    check: "First batch run against real episode 902 (meta.characters =
      ['humanrod','profrod','mator','quackster']) silently picked 'humanrod'
      (RULING-86's video-human host, no cartoon sticker art at all) as
      heroCharacterId. CharacterSticker/characterRotation's own defensive
      fallback rendered a ProfRod sticker anyway (no crash) but under a
      FICTIONAL 'humanrod:<pose>' feed-gate signature label -- a real,
      load-bearing data-integrity bug in the batch script's own IR-reading
      logic, not the compositor. Fixed: readEpisodeIR now filters
      meta.characters to the 3 real cartoon ids (profrod/mator/quackster)
      before picking a hero. Caught by directly reading the batch log's own
      output, not by a test (this class of bug -- a real value silently
      mislabeled -- would not have been caught by any type-level check)."
    gate: "none -- caught and fixed by direct log inspection during the
      step-7 batch run; the corrected batch's own real output (no
      'humanrod:*' signatures anywhere in the accepted-20 log) is the check"
  - claim: real-bug-title-fit-only-checked-height-not-per-line-width
    state: SHIPPED
    commit: ducktyper@e260ef44
    check: "First corrected batch run rendered 'Furniture, Fully Covered'
      (text-hero archetype) and produced a real 200px PNG where the title
      visibly clipped to 'FURNITU / FULLY / COVERE' -- the word FURNITURE
      itself overflowed its own line's width even though the OLD
      fitTitleFontSize's total-wrapped-height check passed. Root cause:
      the function checked total height against the box but never that each
      wrapped LINE's own width fit. Fixed in packages/covers/src/coverFrame/
      titleFit.ts (extracted from ChromePlane.tsx for vitest-testability --
      the original inline version pulled in @sa/comic-primitives/brand/active,
      which fails under plain vitest/tsx, only resolving inside Remotion's
      webpack bundle): widened AVG_GLYPH_WIDTH_RATIO 0.62->0.72 (measured
      against this repo's real heavy bold uppercase display face, not a
      generic assumption) and added a real per-line width check alongside
      the height check. npx vitest run packages/covers/src/coverFrame/
      titleFit.test.ts -> 4/4 pass, including the EXACT real title that
      exposed the bug as a named regression case. Re-rendered the same real
      episode 901 brief after the fix: 'FURNITURE, FULLY COVERED' now wraps
      cleanly across 3 lines fully inside its box at real 200px, confirmed
      by direct Read-tool inspection of the corrected PNG."
    gate: "npx vitest run packages/covers/src/coverFrame/titleFit.test.ts +
      direct render inspection (before/after PNGs both viewed)"
  - claim: real-bug-batch-fell-back-to-uncapped-internal-fixture-title
    state: SHIPPED
    commit: ducktyper@e260ef44
    check: "readEpisodeIR's first version fell back to meta.title (the raw
      internal fixture/episode identifier, e.g. a real 99-char string:
      'Fixture -- Advanced Bubble Stress (multiline / organic / spiky /
      thought x challenging positions)') whenever cover.displayTitle was
      absent. This directly violates displayTitle.ts's own explicit design
      header: 'title... is NOT accepted as an input to this builder at all'
      (RULING-294 s3's deliberate boundary, so a caller can never silently
      substitute the internal identifier for a real authored cover title).
      Fixed: the batch now calls the REAL buildDisplayTitle Result-type
      validator (packages/covers/src/episodeCover/displayTitle.ts, imported
      by its own narrow, brand-free path so it stays tsx-safe) and SKIPS an
      episode with no valid title, logging why -- never fabricates or
      truncates a substitute. Real count: only 25/65 episodes have an
      authored cover.displayTitle at all (real restaufwand, see prose s5)."
    gate: "node scripts/render-cover-batch.mjs -- real run output shows
      '[NNN] SKIPPED -- no authored cover.displayTitle' for all 40 episodes
      lacking one, zero episodes rendered with a fabricated title"
  - claim: byte-identity-confirmed-two-independent-builds-same-brief
    state: SHIPPED
    commit: ducktyper@e260ef44
    check: "npx remotion still (twice, independently) against the identical
      props.json, with textureEnabled unset AND with textureEnabled=true
      (the harder case -- exercises the seeded GP/Poisson-disk/feTurbulence
      machinery): cmp on both pairs of output PNGs -> BYTE IDENTICAL both
      times. RULING-297 s7 item 6's exact acceptance bar."
    gate: "cmp (byte-for-byte comparison) on real rendered PNG pairs, run
      directly, not inferred from determinism-of-inputs alone"
  - claim: full-repo-gates-green-all-four
    state: SHIPPED
    commit: ducktyper@e260ef44
    check: "make hygiene-check (clean) / npm run typecheck (full repo, 30+
      workspaces, exit 0) / make lint-ci (full repo, exit 0, 0 warnings after
      fixing every real ESLint finding this stream's own new files produced --
      unused import, unsafe-any member access, an unsafe array assignment,
      a react-refresh non-component-export warning, 3 sonarjs
      duplicate-string warnings, two invented eslint-disable comments for
      rules not actually registered in this repo's config) / make test (full
      repo, exit 0, re-run automatically a second time by the pre-push hook
      on git push, also exit 0 -- @sa/covers alone: 12 test files, 116 tests,
      all passing, up from covers-SOW-13's own 71 total / 18 new)."
    gate: "make hygiene-check && npm run typecheck && make lint-ci && make
      test, all run to completion, all exit 0, twice for make test"
  - claim: pre-existing-lockfile-sync-gap-found-and-fixed-during-provisioning
    state: FINDING
    commit: ducktyper@e260ef44
    check: "npm ci failed at fresh-worktree provisioning with EUSAGE (package-
      lock.json out of sync -- missing every @img/sharp-* platform optional
      dependency entry for the sharp@0.33.0 direct dependency covers-SOW-13's
      own step 1 added to packages/covers/package.json). git log -- 
      package-lock.json on origin/main confirms this predates this stream
      entirely (introduced in 7fb92bd3, the covers-package-unification
      commit, well before covers-v2 work started) -- not something this
      stream caused. Fixed via npm install (not npm ci) to regenerate the
      lockfile fully; the resulting 2,009-insertion/1,083-deletion diff is
      committed as part of this stream's own package.json change (adding
      @sa/motion) since both touch the same file. A SECOND, related
      pre-existing gap also found and left unfixed (out of this stream's
      circle of control): @sa/image's own package.json pins sharp as
      unversioned '*' while @sa/covers/@sa/render-diagnostics pin
      '^0.33.0', producing two different installed sharp major versions
      side-by-side and a real (harmless but noisy) objc duplicate-class
      runtime warning on every remotion still invocation on this machine."
    gate: "none -- process record; the resulting install is proven working by
      every other ledger entry's own gate"
---

# covers-SOW-14 — v2: archetypes, character/background rotation, texture, and a real 20-episode batch (RULING-297 §6 steps 2/3/4/6/7)

## 0 — scope completed this session, and what stayed out of scope

Lands RULING-297 §6 steps 2 (six composition archetypes × 3 aspects = 18 real
geometries + chrome overlay plane, full weight), 3 (character variant +
expression rotation against the real registry, frame box removed), 4
(background rotation across real living-background variants + a real
Kandinsky object for object-hero), 6 (the texture pass, landed LAST after 2-4
passed, per composition-before-texture — RULING-294 §5, still binding), and 7
(a real ≥20-episode batch through the merged feed-distance gate, laid out as
a real 200px grid). Also completes RULING-297 conformance (b) — the
6-glyph-device library (`subjectLibrary.ts`/`SubjectDevice.tsx`,
covers-SOW-10/11) is deleted, not left running alongside its replacement.

**What stayed explicitly out of scope, per the charter's own boundary**:
`comicCover`'s own live pipeline — untouched, confirmed by `git diff
--cached --name-only` on the final commit: zero files under
`packages/covers/src/comicCover/` or `packages/comic-primitives`. RULING-291's
3-repo-split sequencing and RULING-296's rename work — neither referenced,
neither touched.

## 1 — step 2: 18 archetype geometries, 5 real bugs caught by actually rendering

`packages/covers/src/coverFrame/archetypes.ts` builds all 6 × 3 = 18
geometries at module load, each a pure function of (chrome band + badge
reserve, shared per aspect) plus archetype-specific reasoning documented
inline (why face-hero's character rect is huge and clamped, why split's
halves derive their position from title's own computed bottom edge rather
than a hand-picked constant, etc.).

**The real bugs, found by running `assertAllArchetypeGeometryBadgeReserveClean()`
against actual numbers, not eyeballing a spec**: face-hero's huge-cropped
character rect at 9:16 initially overlapped `badgeReserve`'s corner (clamped
character height 0.72→0.52); scene-hero's title band bottom edge overlapped
`badgeReserve` (title `y` raised 0.72→0.68); split's `halfB` (bottom half)
fully covered the badge corner at full-bleed (both halves' bottom edges now
clamp to `badgeReserve.y − 0.01`); split's `subject` rect at 1:1 also
overlapped (width/height reduced to respect the same clamp); silhouette's
character bottom edge overlapped (clamped the same way). All 5 were caught by
a real assertion throwing with the exact offending region named — not by
manual review — and are now permanent regression tests (24 tests in
`archetypes.test.ts`, including a check that no two of the 18 geometries are
byte-identical).

## 2 — step 2 continued: chrome at full weight, and a real legibility bug

`ChromePlane.tsx` ports `SlotComposite.tsx`'s own `CoverChrome`/`CoverTitle`
(confirmed pure — no Remotion hook — by direct read, matching covers-SOW-13
§5's own restaufwand note) onto a standalone plane, deliberately dropping the
~60%-shrunk font fractions RULING-294 §3 imposed (`labelFont =
height×0.24`) — RULING-297 explicitly names that shrink a real mistake, not
taste.

**A real legibility bug, caught by viewing the actual render, not assumed**:
the first version colored the title/label text with `colors.foreground` (the
active brand descriptor's own text token). Rendered against episode 001's
real diamond-wave-lattice/blueprint world, the title read as a dark charcoal
nearly matching the scrim's own darkened tone — genuinely hard to read.
Fixed: title/label pinned to `#FFFFFF` plus a 3-layer shadow stack, a
property of the archetype system's own contrast guarantee, not a
brand-token pass-through that happens to work for one palette. Re-rendered
and confirmed crisp white, high-contrast, at both 1080px and 200px.

## 3 — step 3: character rotation against the real registry, no frame box

`characterRotation.ts` rotates across 33 real (variant, expression) pairs —
16 ProfRod, 8 Mator, 9 Quackster — deliberately narrowed from the raw
registry (68 ProfRod poses, 27 Mator, 14 Quackster) to genuinely *reactive*
poses (excludes lip-sync `mouth-*` and registry-internal `-right`
directional keys, neither of which is an expression in RULING-297 §3's
sense). A load-time guard cross-checks every reactive-table entry against
the real `PROFROD_POSES` array and throws on drift.

**A registry-count correction, caught by the test suite itself, not silently
adjusted**: mid-session this stream briefly asserted "72 poses" for ProfRod,
conflating `PROFROD_POSES` (68, the real authorable-pose array) with
`PROFROD_POSES + PROFROD_DIRECTIONAL_KEYS` (72, the combined
`ProfRodAssetKey` total including 4 non-authorable registry-internal keys).
A real `vitest` assertion (`expect(PROFROD_POSES.length).toBeGreaterThanOrEqual(72)`)
failed with the real number (68) before this shipped — the test was corrected
to the real, re-verified figure rather than the assertion loosened to match
the wrong claim. covers-SOW-13 §4's own original "68" framing turns out to
have been the correct one all along.

`CharacterSticker.tsx` replaces the retired `CoverFace` (which wrapped the
character in a `overflow:hidden, borderRadius:12, 4px border` box — exactly
what RULING-297 §3 names as reading "pasted"). The new component has no
enclosing box at all: a `drop-shadow` filter stack traces the character
art's own alpha silhouette as the cut-line, plus a separate `GroundShadow`
radial-gradient ellipse anchored at the character rect's bottom-center.
Confirmed by direct render inspection across all 6 archetypes.

## 4 — step 4: background rotation, real worlds, a real Kandinsky object

`backgroundRotation.ts` rotates across the real 10-variant
`LivingBackgroundVariant` union × the real 5-value `PaletteName` union (50
combinations), resolving a real gradient via `@sa/dynamics`'s own
`getRandomGradient`/`createRng` — never invented colors. `WorldScene.tsx`'s
`WorldBackdrop` renders `LivingBackgroundStatic` (confirmed a plain React
component taking `time` as an ordinary prop, portable outside a Remotion
timeline) full-bleed as every archetype's base layer.

`KandinskyObject` (object-hero's "one large native object dominates") calls
the real `composeKandinskyScene` → `materializeShapes` → `shapeToSVGPath`
pipeline from `@sa/dynamics` directly — not `@sa/image`'s equivalent
`assembleBackgroundSVG`, which was tried first and found to break Remotion's
webpack bundle (a real, confirmed error: `@sa/image`'s root barrel pulls in
node-only/Playwright-adjacent modules with no webpack alias in this repo's
`remotion.config.ts`, unlike `@sa/dynamics`/`@sa/atmospherics` which *are*
aliased there). A second real finding from actually rendering: Kandinsky
shapes read as low-contrast noise against `marble-atmosphere`'s own busy
texture — fixed with a real rounded contrast-backing panel, not decoration.

## 5 — step 6: texture, landed last, reuses `MaternResidual` for real

`texture.ts` drives `@sa/motion`'s real `MaternResidual` class (the SAME
class this session's own RULING-285/289 idle-motion work already uses) with
`dt` reinterpreted as an arc-length step instead of a time step — genuine
reuse of the math and the class, not a new mechanism borrowing the name.
`poissonDiskGrain` is a real Bridson-style implementation with a correlated
(not independently-jittered) scale/rotation/opacity field, proven by a real
test comparing adjacent-particle variance against random-pair variance.
Wired into `ChromePlane`'s `Wedge` (a real jagged, not ruler-straight,
diagonal edge — confirmed visually) and a new `FilmGrain` SVG `feTurbulence`
overlay. Gated behind an explicit `textureEnabled` prop, default OFF, so the
composition-before-texture sequencing discipline (RULING-294 §5) is visible
in the type signature itself, not just a comment a future caller could miss.

`dominantHue.ts` closes covers-SOW-13 §5's own restaufwand item 5 — a real
circular-mean hue measurement from actual decoded pixels (via `sharp`),
excluding near-gray pixels from the mean so a colorful world with a few
white highlights doesn't get pulled toward an arbitrary 0°. Proven against
real `sharp`-generated solid-color fixtures (red/green/blue/brand-orange/
gray/determinism), not hand-typed pixel arrays.

## 6 — glyph-library retirement (RULING-297 conformance (b))

Verified safe *before* deleting, not assumed: `metadata.ts`'s own
`"slot-composite"` entry carried no `bestAspects` (by covers-SOW-9's own
original design — override-only, never auto-selected), and a repo-wide grep
found zero real call sites anywhere in the repo ever passing that override —
every surviving reference was a comment documenting the dead possibility.
Deleted `subjectLibrary.ts`, `subjectLibrary.test.ts`,
`designs/SlotComposite.tsx`, `designs/SubjectDevice.tsx`.
`EPISODE_COVER_DESIGNS` narrowed to `signal-split`/`dossier-row` (both
independently confirmed to have zero dependency on the deleted files —
RULING-297 §8 explicitly does not mandate deleting them). `pickDesign.test.ts`
and `fixedVariesGrammar.test.ts` updated to match — a retired feature's tests
are retired with it, not left asserting its absence as permanent debt. Four
files with doc-comment-only references to `subjectLibrary.ts` (episode-ir's
schema, episode-compiler's two validate-stage files, comic-primitives'
rendering-types) had those comments corrected to point at the retirement —
the underlying `subject`/`coverSubject` IR schema fields themselves are
**untouched real content data**, only the glyph-icon renderer that used to
consume them is gone.

## 7 — step 7: a real 65-episode batch, 20 accepted, two real bugs caught mid-run

`packages/comic-episodes/scripts/render-cover-batch.mjs` runs the ENTIRE real
65-episode corpus (`packages/assets/public/episodes/*.ir.json`) — not a
synthetic sample — through `buildCoverBrief` → real `remotion still` render →
real `computePhash`/`computeDominantHue` on the actual rendered 200px PNG →
`evaluateFeedGate` against the growing accepted history → on rejection, a
deterministic re-roll (`coverRerollSeed`, RULING-297 §5's own
`hash(episodeId,'cover',attempt)` scheme) up to `MAX_RETRY_ATTEMPTS`.

**Final result**: 20/65 accepted, 5/65 exhausted their retry ceiling (a real,
honest gap — recorded in `rejections.log`, never silently dropped), 40/65
correctly SKIPPED for having no authored `cover.displayTitle` at all. 201
real rejection/retry events logged, each with `describeFeedGateRejection`'s
real stated reason (never a silent failure). Archetype distribution across
the 20 accepted: `scene-hero`:4, `text-hero`:4, `split`:4, `object-hero`:3,
`silhouette`:3, `face-hero`:2 — every archetype genuinely represented, none
dominant. 10 distinct 20°-hue buckets (floor ≥5). 12 distinct character
variants (floor ≥10). Real 200px grid written to
`renders/covers-v2-batch-v2/GRID.png` (2,101,729 bytes), viewed directly.

**Two real bugs found and fixed by actually running the batch, not by
review**:

1. **A non-cartoon hero character silently mislabeled.** The first run hit
   real episode 902 (`meta.characters = ["humanrod","profrod","mator",
   "quackster"]` — `humanrod` is RULING-86's video-human host, with no
   cartoon sticker art). Blindly taking `characters[0]` selected
   `"humanrod"` as the hero; the compositor's own defensive fallback quietly
   rendered a ProfRod sticker anyway (no crash), but under a fictional
   `"humanrod:<pose>"` feed-gate signature. Fixed by filtering
   `meta.characters` to the 3 real cartoon ids before picking a hero.

2. **Title fit only checked total wrapped height, never per-line width.**
   The first corrected run rendered episode 901's real title ("Furniture,
   Fully Covered", text-hero archetype) and produced a genuinely broken
   200px PNG: "FURNITU / FULLY / COVERE" — the word FURNITURE itself
   overflowed its own line's width even though the total-height check
   passed. Extracted the sizing logic to a new pure module
   (`titleFit.ts` — the inline version in `ChromePlane.tsx` pulled in
   `@sa/comic-primitives/brand/active`, which only resolves inside
   Remotion's webpack bundle, making it untestable under plain vitest),
   widened the glyph-width ratio (0.62→0.72, measured against this repo's
   real display face rather than assumed), and added a real per-line width
   check. Re-rendered the identical brief after the fix: clean 3-line wrap,
   fully inside its box. A permanent regression test
   (`titleFit.test.ts`) uses the exact real title that exposed the bug.

**A third, related fix (not a bug in the strict sense, but a real
correction)**: the batch's first version fell back to `meta.title` (the raw
internal fixture identifier — one real example is 99 characters) whenever
`cover.displayTitle` was absent, which directly violates
`displayTitle.ts`'s own explicit design boundary ("title... is NOT accepted
as an input to this builder at all," RULING-294 §3). Fixed: the batch now
calls the real `buildDisplayTitle` Result-type validator and **skips** an
episode with no valid title, logging why, rather than fabricating or
truncating a substitute. This is why only 25/65 episodes were even
candidates this run — a real, honest constraint on the corpus's own content,
not a mechanism gap (see restaufwand below).

`MAX_RETRY_ATTEMPTS` was raised from 6 to 15 after a real run at 6 produced
only 15/25 titled episodes accepted — this corpus's fixture episodes cluster
hard around one pillar (`architecture`) and one palette family
(`blueprint`-adjacent), a real, structural reason for more rejection
clustering than a more editorially varied real corpus would show. The raise
adds re-roll headroom only; no `FEED_GATE_THRESHOLDS` value was loosened.

## 8 — byte-identity, confirmed twice (with and without texture)

RULING-297 §7 item 6: `npx remotion still` run twice, independently, against
the identical `props.json` — once with `textureEnabled` unset, once with
`textureEnabled: true` (the harder case, exercising the seeded GP/Poisson-
disk/`feTurbulence` machinery). `cmp` on both output PNG pairs: **byte
identical**, both times.

## 9 — restaufwand (6 items, all real, none silently dropped)

1. **Operator eye-verdict on the real grid is still owed.** RULING-297 §7
   items 1-3 (the grid test, the "have I watched this" test, the deck test)
   are explicitly operator-judged, not self-certifiable — this stream built
   the real evidence (`GRID.png`) but the verdict itself is not this
   stream's to render.
2. **Only 25/65 episodes carry an authored `cover.displayTitle`.** The
   remaining 40 are real fixture-coverage episodes that never authored one
   — a real content gap in the corpus, not a mechanism gap in the archetype
   system. Authoring more real titles is the direct path to a larger
   accepted-cover batch under the SAME unweakened gate.
3. **`FEED_GATE_THRESHOLDS` are still RULING-297 §5's own starting-point
   numbers, unchanged by this stream.** 201 real rejection events now exist
   in `rejections.log` to tune against — the SHAPE is proven twice over
   (covers-SOW-13's synthetic+real-fixture tests, and now this batch's live
   fire), the exact numbers are not yet empirically retuned.
4. **`MAX_RETRY_ATTEMPTS=15` was reasoned, not exhaustively swept.** It was
   the number that got this specific corpus to clear ≥20 real accepted
   covers; a different corpus mix might need a different ceiling. Not a
   discovered optimum.
5. **`@sa/image`'s own `sharp: "*"` version-pin gap is real and
   pre-existing, left unfixed.** It produces two different installed
   `sharp` major versions side-by-side and a real (harmless, noisy) `objc`
   duplicate-class runtime warning on every `remotion still` call on this
   machine — outside this stream's circle of control (a foreign package's
   own pinning choice), recorded rather than silently fixed.
6. **The `package-lock.json` sync gap this stream found and fixed during
   provisioning is real but pre-existing** (introduced in `7fb92bd3`, well
   before covers-v2 work started) — fixed as a provisioning necessity
   (`npm ci` would not run at all otherwise), not something this stream's
   own scope caused.

## 10 — gates (all 4, full repo, this worktree)

Fresh worktree cut via `git worktree add` directly off `origin/main` at
`7614c918` (confirmed as current tip via `git fetch origin main` before
cutting — matched exactly what the dispatching message stated). `.env`
symlinked (not copied) from the main worktree — a symlink is safe here since
there is no multi-source merge/dedup concern with a single target.
`make doctor`: green, fonts/toolchain/env all resolve. `npm ci` failed at
provisioning on the pre-existing lockfile gap (see restaufwand item 6);
`npm install` used instead, real fix committed.

`make hygiene-check`: clean. `npm run typecheck` (full repo, 30+
workspaces): exit 0. `make lint-ci` (full repo): exit 0, 0 warnings — after
fixing every real ESLint finding this stream's own new files produced (an
unused import, an unsafe `any`-member access via `Object.entries`, an unsafe
array assignment from `new Array(n).fill()`, a `react-refresh`
non-component-export warning fixed by moving a pure helper out of a
component file, 3 `sonarjs/no-duplicate-string` warnings, and two invented
`eslint-disable` comments for rules — `react/no-danger`, `no-await-in-loop`
— that turned out not to be registered in this repo's ESLint config at all,
removed rather than left as no-op suppressions). `make test` (full repo):
exit 0, re-run automatically a second time by the pre-push hook on `git
push`, also exit 0 — `@sa/covers` alone: 12 test files, 116 tests, all
passing (up from covers-SOW-13's own 71 total / 18 new this-stream).

**Branch pushed**: `feat/covers-v2-archetypes-and-batch-v1` →
`origin/feat/covers-v2-archetypes-and-batch-v1`, HEAD `e260ef44`. NOT
merged — per standing instruction, Master runs the merge ritual.

## 11 — where to view the actual rendered images

The real 20-episode batch grid (RULING-297 §7's own acceptance test,
already-real 200px cells):
`/Users/rodbot/code/zeroemployeeorg/ducktyper-covers-v2-archetypes-and-batch-v1/renders/covers-v2-batch-v2/GRID.png`
(2,101,729 bytes) — every one of the 65 real per-episode attempt PNGs
(accepted and the final rejected attempt for exhausted episodes) sits
alongside it in the same directory, plus `rejections.log` (201 real,
human-readable rejection reasons) for anyone auditing the gate's own
behavior. All gitignored (`renders/` is a standing large-binary exclusion),
view directly from disk. Individual archetype spot-checks (one real render
per archetype, used while debugging the badgeReserve/legibility/contrast
bugs in §§1-4 above) live under `/tmp/covers-v2-smoke/` on this host and are
not preserved past this session — the committed regression tests
(`archetypes.test.ts`, `titleFit.test.ts`, etc.) are the durable proof; the
batch's own `renders/covers-v2-batch-v2/` directory is the durable pixel
evidence.

## 12 — channel audit

All decisions, real bugs found, and restaufwand-worthy findings this session
(the 5 archetype-geometry badge-reserve bugs, the title-legibility color
bug, the character-registry-count self-correction, the `@sa/image`
webpack-bundle incompatibility, the Kandinsky-contrast finding, the
non-cartoon-hero-character bug, the title-fit width bug, the title-
fabrication-from-internal-identifier violation, the pre-existing lockfile
and sharp-version-pin gaps) are filed in this SOW and/or directly in the
source code at their point of relevance — not left only in a transcript.
Every claim above that could be checked against real bytes, real rendered
pixels, or a real batch run was checked against real bytes, real rendered
pixels, or a real batch run in this session, not reasoned about from
RULING-297's own text alone.

— covers stream (v2-archetypes-and-batch-v1, RULING-297 §6 steps 2/3/4/6/7),
AGENT (RULING-206), 2026-08-18
