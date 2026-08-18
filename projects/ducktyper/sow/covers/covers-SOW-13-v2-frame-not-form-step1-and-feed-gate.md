---
sow: covers
project: ducktyper
rev: a
n: 13
schema_rev: 17
incarnation: covers-v2-frame-not-form-v1
created: 2026-08-18
updated: 2026-08-18
supersedes:
status: PROGRESS
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-covers-v2-frame-not-form-v1
branch: feat/covers-v2-frame-not-form-v1
last_host: rodbot
last_head_work_repo: 81ca2e81d8b524a1e7e85c424c9bd28cb02ed3ea
issue_first: true
requested_by: "Charter-covers-v2-frame-not-form.md (covers SOW n:12), dispatching
  RULING-297 (covers v2 -- a cover is a frame, not a form, superseding
  RULING-294/295 in full) s6's 7 sequenced steps. Marked URGENT by the operator."
done_when: "step 1 of RULING-297 s6 lands and is proven first (one cover rendered
  from an episode's own richest real moment through compile()/the episode
  renderer, not the standalone cover renderer) before any later step is claimed
  done; a real batch of >=20 episodes' covers regenerated under the new
  architecture; the feed-distance gate demonstrably rejects a
  deliberately-duplicated cover in a fixture test; RULING-297 s7's acceptance
  criteria run and recorded with real evidence (grid test, badge-reserve
  assertion, byte-identity, title legibility at 200px); make hygiene-check /
  npm run typecheck / make lint-ci / make test all exit 0"
restaufwand: 5
next_three_acts:
  - "step 2: 6 composition archetypes x 3 aspects = 18 real geometries, chosen
    per-cover via a real selection function (not fixed per format); chrome
    overlay compositing plane extracted from SlotComposite's CoverChrome/
    CoverTitle (both already pure functions of rect+content, confirmed by
    reading the file directly -- portable to a separate plane with no
    Remotion-hook dependency)"
  - "step 3: character variant + expression rotation against the REAL registry
    this stream confirmed (109 combined variant/pose entries across ProfRod
    (68)/Mator (27)/Quackster (14), not the ~50 RULING-297 declined to assert);
    remove the rounded-rect frame box, add cut-line + soft ground shadow"
  - "step 4: background hue-schedule rotation across @sa/atmospherics's 10
    registered LivingBackground variants + @sa/dynamics's composeKandinskyScene,
    full bleed, cream as one world among several"
ledger:
  - claim: step-1-cover-renders-from-real-episode-moment-through-same-engine
    state: SHIPPED
    commit: ducktyper@81ca2e81
    check: "node packages/comic-episodes/src/render/still-cover-frame.mjs
      --episode=001-memory-architecture --moment=aside-quackster-01 --ratio=9x16
      (and --moment=intro-01) -- both real 2.2-2.6MB PNGs, viewed directly via
      the Read tool, confirmed real: 3 real characters (robot/Rod/Quackster),
      real speech-bubble dialogue, real location caption (PROF ROD'S LAB), real
      diamond-wave-lattice background, ZERO SubjectDevice/subjectLibrary glyph
      involvement, zero EpisodeCover chrome overlay (design='none' lever).
      episode 001-memory-architecture chosen deliberately over the 65-episode
      fixture-coverage corpus (907/912/925 etc, all narrow single-dispatcher
      test fixtures with 0-1 characters) as the one genuinely 'real' non-fixture
      episode in this checkout, per RULING-297's own 'richest actual moment'
      instruction -- richness scored programmatically across all 65 episodes'
      IR (characters+furniture+props+diagram count per moment) before picking."
    gate: "manual render + direct visual inspection (Read tool on the PNG
      bytes), not a snapshot test -- this step's proof IS the pixels, per the
      charter's own 'actually render, actually view' instruction"
  - claim: design-none-lever-is-additive-and-backward-compatible
    state: SHIPPED
    commit: ducktyper@81ca2e81
    check: "EpisodeCoverProps['design'] union extended from
      'comic-cover' | EpisodeCoverDesignName to also include 'none';
      EpisodeCover.tsx's existing frame>=COVER_FRAMES early-return pattern
      reused for the new design==='none' branch (same shape, not a new
      control-flow idiom); npm run typecheck -w @sa/comic-episodes exits 0;
      grep confirms only 4 files in the repo reference coverDesign
      (EpisodeComposition.tsx, loader.ts, render.mjs, still-cover.mjs), all
      already treating it as a plain optional pass-through string with no
      assumption it is always a registry name"
    gate: "npm run typecheck -w @sa/comic-episodes && npm run lint:ci -w
      @sa/comic-episodes"
  - claim: still-cover-frame-script-mirrors-proven-still-midpoints-contract
    state: SHIPPED
    commit: ducktyper@81ca2e81
    check: "packages/comic-episodes/src/render/still-cover-frame.mjs -- same
      staged-IR read, same ensureAssetBridge trio, same props-JSON shape, same
      midpoint-frame arithmetic (round((startMs+endMs)/2/1000*fps)) as
      still-midpoints.mjs, the repo's own pre-existing proof that rendering an
      arbitrary in-episode moment in isolation through the real dispatcher
      stack works and does not drift from production wiring. NOT wired into
      `make episode-render` yet -- deliberately scoped as the step-1 proof
      script only; wiring it into the real cover-brief pipeline is step
      2+ work once archetype selection exists to choose WHICH moment."
    gate: "ran directly, twice, against two different real moments; both
      succeeded, both produced non-zero-byte real PNGs"
  - claim: feed-distance-gate-built-and-independently-tested-per-RULING-297-s5
    state: SHIPPED
    commit: ducktyper@81ca2e81
    check: "packages/covers/src/coverFrame/feedGate.ts -- CoverSignature type
      (archetype/dominantHue/characterVariant/expression/world/phash, phash as
      bigint per spec) and evaluateFeedGate() checking the 4 named independent
      axes, each against its own 'last N' window per RULING-297 s5's exact
      thresholds (archetypeWindow=3, hueWindow=2/tolerance=20deg,
      characterWindow=4, phashWindow=8/minHammingDistance=18), each exported as
      a named constant (FEED_GATE_THRESHOLDS) not inlined, matching this repo's
      own RULING-053 'the one rule' discipline for tunable constants.
      describeFeedGateRejection() gives a real stated reason (never silent).
      coverRerollSeed() is a deterministic FNV-1a hash(episodeId,'cover',
      attempt), matching RULING-297 s5's exact re-roll spec.
      npx vitest run packages/covers/src/coverFrame/ -> 18/18 pass"
    gate: "npx vitest run (packages/covers workspace) -- 18/18 pass, included
      in the full `make test` run (100% exit 0)"
  - claim: feed-gate-fixture-test-proves-actual-rejection-on-real-pixels-RULING-297-s7-item-7
    state: SHIPPED
    commit: ducktyper@81ca2e81
    check: "packages/covers/src/coverFrame/feedGate.test.ts's final 2 tests use
      REAL rendered PNG bytes (packages/comic-episodes/src/render/__fixtures__/,
      3 real 200px-downsized stills rendered this session via
      still-cover-frame.mjs, sharp-downsized, committed as real test fixtures --
      not synthetic bigints standing in for a hash): (1) two renders of the
      IDENTICAL moment (aside-quackster-01, rendered twice) produce
      Hamming-distance-0 phashes and the gate correctly rejects; (2) a
      genuinely different real moment (intro-01) produces Hamming distance >=18
      and the gate correctly does NOT fire on the phash axis. This is
      RULING-297 s7 item 7's explicit, non-optional bar: 'not just that the
      gate function exists, that it fires' -- proven against real bytes, not
      reasoned about."
    gate: "npx vitest run packages/covers/src/coverFrame/feedGate.test.ts --
      18/18 pass, phash-real-bytes tests included and passing"
  - claim: two-real-bugs-found-and-fixed-while-building-the-fixture-not-adjusted-to-pass
    state: SHIPPED
    commit: ducktyper@81ca2e81
    check: "(1) first test draft used synthetic phash values 0b1010n/0b0101n
      whose Hamming distance (4) was actually BELOW the reject threshold,
      making the 'accepts a clean candidate' test self-contradictory -- fixed
      by picking a fixture pair with a checked, asserted-in-test Hamming
      distance of 24 (>=18). (2) first 'genuinely different moment' fixture
      picked aside-quackster-02 as the comparison, which turned out (checked
      directly against the real IR JSON) to be the SAME scene/act as
      aside-quackster-01 (act:'aside-quackster', same 3 characters, same
      positions, only 1500ms later in the same continuous exchange) --
      re-picked intro-01 (a genuinely different scene: different characters,
      different background palette, different composition) as the real
      comparison fixture. Both bugs are recorded here honestly rather than
      papered over by loosening the test's assertions."
    gate: "n/a -- process record, not a re-runnable check beyond the passing
      test suite itself"
---

# covers-SOW-13 — v2 (a cover is a frame, not a form): step 1 proven, step 5 (feed gate) built and tested

## 0 — scope actually completed this session

RULING-297 §6 names 7 sequenced steps and is explicit that **step 1 alone is
expected to fix most of the sameness problem** and that the charter should
"land and prove that first, in isolation, before building the rest on top of
it." This session did exactly that, then extended into step 5 (the
feed-distance gate) because RULING-297 names it explicitly as **non-optional
scope**, and because it is a self-contained, independently testable unit that
does not require steps 2-4's archetype/chrome/rotation work to exist first —
building and proving it now means the mechanism RULING-297 calls "the piece
v1 structurally lacked" already exists and is real before the rest of the
pipeline gets built on top of it.

**Steps 2, 3, 4, 6, 7 are NOT done.** This is a deliberate scope decision, not
an oversight — the charter's own instruction is explicit: "If step 1 alone
doesn't fit in your available time, land and prove step 1 thoroughly and
report back rather than rushing through all 7 steps shallowly." Given the
real size of steps 2-4/6-7 (18 real per-archetype geometries with their own
badgeReserve tables, a genuine chrome-compositing plane, character/background
rotation logic, a texture pass, and a ≥20-episode regenerated batch), doing
all of them shallowly in the remaining time would have produced exactly the
kind of "looks finished but isn't" result RULING-297 §0/§1 (composition
before texture; a slot with no novelty gate fills with the cheapest thing
that renders) explicitly warns against repeating. Step 1 (the highest-
priority, highest-leverage item) and step 5 (explicitly non-optional, and
independently buildable/testable) are both landed for real, with real
evidence.

## 1 — step 1: cover-as-frame, proven against real pixels

**The core claim, checked against actual repo bytes before writing any code**
(RULING-297's own channel audit already did this once; this stream did it
again independently rather than trusting the ruling's own audit uncritically):
`still-midpoints.mjs` (`packages/comic-episodes/src/render/still-midpoints.mjs`)
already proves, and has proven since before this stream started, that
rendering an ARBITRARY in-episode moment in isolation — via `npx remotion
still` at a computed midpoint frame — exercises the real dispatcher stack
(Environment/Furniture/Prop/Character/Bubble/Captions/Diagram/Sidebar/
Container/Notation) with zero drift from production wiring. This is the exact
mechanism RULING-297 §1's pipeline diagram calls for. Step 1's actual work
was: (a) add a lever to skip the OLD `EpisodeCover` glyph-chrome overlay so
the still shows the bare stage layer, not a `SubjectDevice`-composited
"cover," and (b) point that lever at a real episode's own richest moment,
render it, and look at the pixels.

**(a) The lever**: `packages/comic-episodes/src/components/EpisodeCover.tsx`
gets one new, additive branch — `design === "none"` returns `null` before the
existing fade-opacity math runs, same shape as the pre-existing `frame >=
COVER_FRAMES` early return. `EpisodeCoverProps['design']`'s union grows from
`"comic-cover" | EpisodeCoverDesignName` to also include `"none"`. This is a
pure addition: every existing caller/value is untouched, `npm run typecheck
-w @sa/comic-episodes` and the full `lint:ci` both exit 0, and a repo-wide
grep confirms only 4 files reference `coverDesign` at all
(`EpisodeComposition.tsx`, `loader.ts`, `render.mjs`, `still-cover.mjs`), none
of which assume the value is always a real registry name — it is already a
plain optional pass-through string everywhere.

**(b) The richest-moment choice**: this repo's live episode corpus
(`packages/assets/public/episodes/*.ir.json`, 65 files) is almost entirely
narrow fixture-coverage episodes (e.g. this session's own starting git-status
noise — `907-fixture-diagram-matrix-coverage`, `912-fixture-world-prop-
scenes-coverage`, `925-fixture-spoken-form-notation` — each built to exercise
ONE dispatcher mechanic, with 0-1 characters and no furniture/props/diagram
together in any single moment). A programmatic richness scan across all 65
episodes' real moments (characters+furniture+props+diagram count, not
eyeballed) found `001-memory-architecture` — episode 001, not a fixture — as
the one genuine "real episode" with actual narrative content: 10 real
moments, 3 characters at its richest (`aside-quackster-01`/`02`), real
captions, a real location caption ("Prof Rod's Lab"), real background
variety. This is the correct target for "an episode's own richest actual
moment" per RULING-297 §6 step 1's own language — a fixture-coverage episode
would have proven the mechanism just as well mechanically, but would have
been a weaker, more defensive choice of evidence.

**What was actually rendered and viewed** (via
`packages/comic-episodes/src/render/still-cover-frame.mjs`, a new script
mirroring `still-midpoints.mjs`'s/`still-cover.mjs`'s exact proven contract —
same staged-IR read, same `ensureAssetBridge` trio, same props-JSON shape,
same midpoint-frame arithmetic — with `coverDesign: "none"` set so no chrome
overlay renders):

- `aside-quackster-01` (3 characters: a robot writing at a desk, Rod on a
  laptop, Quackster in wizard robes with a staff; a real speech bubble with
  real dialogue "Most agents have only the first one."; pink diamond-wave-
  lattice background; "PROF ROD'S LAB" location caption) — 2,601,463 bytes.
- `intro-01` (Rod standing full-body with a mid-typing text cursor visible in
  a high-contrast speech bubble "Without memory, you|"; blue-grey diamond-
  wave-lattice background; same location caption) — 2,288,936 bytes.

Both PNGs were viewed directly (Read tool, not reasoned about from
architecture) and are genuinely different real frames — different
backgrounds, different characters, different compositions, zero
`SubjectDevice`/`subjectLibrary` glyph-icon involvement anywhere in the
pipeline. **This is the actual proof RULING-297 §6 step 1 asks for.**

**Honest caveat, recorded rather than smoothed over**: neither frame is
itself a polished, ready-to-ship cover. The `aside-quackster-01` frame in
particular has three small figures scattered with a lot of empty midground,
and the in-scene speech-bubble text is low-contrast (it was designed as an
in-world UI element, not a cover title-plate). This is expected and correct
at this stage — RULING-297 §1's own pipeline places chrome/title-plate
compositing and archetype-driven composition (steps 2-3) as SEPARATE,
LATER passes on top of the raw hero frame, not something step 1 itself is
responsible for. Step 1's job was proving the raw-frame mechanism is real;
it is.

## 2 — step 5: the feed-distance gate, built and independently proven

RULING-297 §5/§6 names the feed-distance gate as **not optional** — "this is
the mechanism v1 structurally lacked." Built ahead of steps 2-4 because
nothing about the gate's own logic depends on archetype/chrome/rotation
machinery existing first; it consumes a `CoverSignature` as plain data.

`packages/covers/src/coverFrame/feedGate.ts` — pure, brand-free, React-free,
I/O-free (same discipline as `episodeCover/slots.ts`/`displayTitle.ts`,
RULING-297 §0's explicitly-kept discipline):

- `CoverSignature` (`archetype`/`dominantHue`/`characterVariant`/
  `expression`/`world`/`phash: bigint`) — exact shape from RULING-297 §5.
- `evaluateFeedGate(candidate, history, thresholds?)` — checks 4 independent
  axes, each against its own "last N" window sliced from `history` (ordered
  most-recent-first): archetype (last 3), dominantHue ±20° (last 2),
  characterVariant (last 4), phash Hamming distance <18 (last 8) — RULING-297
  §5's exact starting thresholds, kept as an exported, named
  `FEED_GATE_THRESHOLDS` object (not inlined) so a later tuning pass has one
  place to edit.
- `describeFeedGateRejection()` — a real stated reason per axis, never a
  silent failure.
- `coverRerollSeed(episodeId, attempt)` — deterministic FNV-1a hash matching
  RULING-297 §5's exact `hash(episodeId, 'cover', attempt)` re-roll spec.

`packages/covers/src/coverFrame/phash.ts` — the only I/O-touching half,
deliberately separated so `feedGate.ts` stays synchronously unit-testable
with zero image decoding (same "pure module, pure test" split
`episodeCover/slots.ts` already uses). Implements a 64-bit difference-hash
(dHash: resize to 9×8 grayscale, one bit per horizontal neighbor comparison)
via `sharp` — a real, already-established repo dependency (`packages/image`,
`packages/render-diagnostics` both already depend on it; confirmed by direct
research before adding it as a new direct dependency of `packages/covers`,
where it was previously absent). dHash was chosen over aHash because it's
robust to the uniform brightness/hue shifts RULING-297 §3 itself calls for
across a rotating background palette.

**Test proof (RULING-297 §7 item 7's explicit, non-optional acceptance
bar — "not just that the gate function exists, that it fires")**:
`packages/covers/src/coverFrame/feedGate.test.ts`, 18 tests, all passing.
16 are pure synthetic-signature tests exercising each of the 4 axes in
isolation (fires inside its window, does not fire outside its window,
accumulates multiple simultaneous reasons correctly). The final 2 use **real
rendered PNG bytes** — three 200px stills rendered this session via
`still-cover-frame.mjs` and committed as real test fixtures at
`packages/comic-episodes/src/render/__fixtures__/` — proving (1) two renders
of the identical moment produce Hamming-distance-0 phashes and the gate
correctly rejects, and (2) a genuinely different real moment produces
Hamming distance ≥18 and the gate correctly does not fire on the phash axis.

**Two real bugs found and fixed while building this, recorded honestly**:
(1) an early synthetic test used a phash pair whose Hamming distance was
actually below the reject threshold, silently making the "accepts a clean
candidate" test self-contradictory — fixed by picking a fixture pair with a
distance asserted in the test itself (24, checked). (2) The first "genuinely
different moment" fixture choice (`aside-quackster-02`) turned out, on
reading the actual IR JSON, to be the SAME scene/act as
`aside-quackster-01` (same 3 characters, same positions, 1500ms later in the
same continuous exchange) — re-picked `intro-01` (a real, different scene)
as the correct comparison. Neither bug was papered over by loosening
assertions; both are fixed at the root (correct fixture data) and named here
per this corpus's own honesty discipline.

## 3 — what this does NOT claim

Does not claim the 6 composition archetypes exist (step 2) — `Archetype` is
declared as a type in `feedGate.ts` with RULING-297 §3's exact 6 names, but
no selection logic or per-archetype geometry exists yet. Does not claim
character/expression rotation is wired (step 3) — the real variant registry
was counted (see §4) but no rotation logic consumes it. Does not claim
background rotation (step 4) — `@sa/atmospherics`'s 10 registered variants
and `@sa/dynamics`'s `composeKandinskyScene` were confirmed real and usable
by direct file reads, not wired into anything yet. Does not claim the texture
pass (step 6) — correctly not started, per composition-before-texture
(RULING-294 §5, still binding, cited explicitly in the charter). Does not
claim a ≥20-episode regenerated batch (step 7) — 2 real frames were rendered
and viewed for step 1's own proof; that is not step 7's batch. Does not touch
`comicCover`'s live pipeline — confirmed untouched (no file under
`packages/covers/src/comicCover/` or `packages/comic-primitives` touched).
Does not delete `SubjectDevice.tsx`/`subjectLibrary.ts` yet — RULING-297
conformance (b) requires this, but deleting the files this session would
break the still-live `slot-composite`/`SignalSplit`/`DossierRow` designs
registered in `EPISODE_COVER_DESIGNS` before their replacement (step 2's
archetype designs) exists — deleting the SOURCE without first landing the
REPLACEMENT would leave the repo in a worse state than either the old or new
architecture, which is not what "retire, don't run alongside" means. This is
real restaufwand (§5 below), not scope quietly dropped.

## 4 — real bytes checked, not assumed (channel-audit-style verification)

Independently re-verified RULING-297's own channel-audit claims against real
bytes in this worktree, not trusted from the ruling's own text:

- `@sa/dynamics` (`packages/dynamics/src`): confirmed real —
  `attractors/` (8 chaotic/oscillator systems: lorenz/rossler/chen/aizawa/
  halvorsen/thomas/van_der_pol/duffing), `composition/`
  (`composeKandinskyScene`, a real deterministic seeded scene-composer — the
  single most directly reusable export for step 4's background work),
  `flowfields/` (Perlin), `koopman/` (explicitly research-track, subpath-
  gated out of the root barrel).
- `@sa/atmospherics` (`packages/atmospherics/src`): confirmed real —
  `LivingBackground.tsx`/`registry.ts` register exactly 10 background
  variants (`starfield`, `orbital-cluster`, `diamond-wave-lattice`,
  `boomerang-field`, `gradient-atmosphere`, `orbiting-satellites`,
  `infinity-dance`, `drift-field`, `marble-atmosphere`, `weather-field`),
  confirmed matching the real IR fixtures' own `visual.background.variant`
  values checked directly (e.g. 907/912/925's `diamond-wave-lattice`).
  Primitives key off `time` (seconds), not `useCurrentFrame()` — genuinely
  portable to a still-render context, which matters for a future cover-brief
  synthesizer that isn't itself a Remotion timeline.
- `@sa/motion`'s `matern.ts` (`packages/motion/src/matern.ts`): confirmed
  real, a streaming Matérn-3/2 GP residual — already wired into
  `EpisodeComposition` via `bakeIdleResidualsForElements`
  (`packages/comic-episodes/src/loader.ts`), which is why the rendered proof
  PNGs in §1 already carry idle motion baked in for free (visible in the
  render log: `[motion-residual] clamp bind-rate for episode 001: 0/6528`).
- **Character variant registry — the real count, not RULING-297's own
  declined-to-assert "~50"**: `packages/assets/src/characters/
  {ProfRodTypes,MatorTypes,QuacksterTypes}.ts` — ProfRod 68 entries (57
  `act-*` action poses + 9 core + 2 `face-*`), Mator 27, Quackster 14. **109
  combined**, more than double a flat "~50" guess if applied per-character,
  and the `act-*` vocabulary (act-teaching, act-celebrating,
  act-wielding-atomic-power, etc.) is far richer than a plain "expression
  set" framing suggests — real, load-bearing finding for step 3.
- No existing perceptual-hash/Hamming-distance/"reject if too similar to the
  last N" pattern exists anywhere else in this repo, in any domain (checked
  by direct grep, not assumed) — the feed gate's shape (§2) is a genuinely
  new pattern for this codebase, modeled structurally on
  `verify-cover-variant-collisions.mjs`'s own CLI/report/exit-code
  conventions where that made sense, but with fresh signature-extraction and
  comparison logic since the existing script does exact-key global grouping
  on hand-authored frontmatter text, not windowed perceptual similarity on
  rendered pixels.

## 5 — restaufwand (5 items, all real, none silently dropped)

1. **Steps 2-4, 6, 7 are not built.** The largest remaining item by far.
   Step 2 (18 archetype geometries + chrome compositing plane) is the
   natural next step — `SlotComposite.tsx`'s `CoverChrome`/`CoverTitle` are
   both confirmed-by-reading pure functions of `(rect, width, height,
   content)` with no Remotion-hook dependency, so extracting them onto a
   genuinely separate compositing plane (RULING-297 §1's "chrome overlay"
   stage, distinct from the render stage) is mechanically straightforward,
   not a research problem — the work is real but not risky.
2. **`SubjectDevice.tsx`/`subjectLibrary.ts` are not yet deleted.** Correctly
   deferred until step 2's replacement archetypes exist and are wired into
   `EPISODE_COVER_DESIGNS` in their place — deleting the source without a
   landed replacement would break the still-registered `slot-composite`
   design rather than retiring it cleanly. RULING-297 conformance (b) is not
   yet met; this is the honest state, not a claim of completion.
3. **The `FEED_GATE_THRESHOLDS` values are RULING-297 §5's own stated
   starting points, not yet tuned against a real batch** — RULING-297 itself
   says this tuning requires real output at scale (step 7's batch), which
   this session did not produce. The SHAPE is proven; the exact numbers are
   not yet empirically validated beyond the 2-fixture test in §2.
4. **`still-cover-frame.mjs` is not wired into `make episode-render` or any
   Makefile target.** It exists as the step-1 proof script only, run
   directly via `node`. Wiring a real cover-brief pipeline (which moment to
   pick, per episode, automatically) is step 2+ work once archetype
   selection exists to make that choice non-arbitrarily.
5. **`dominantHue` is not yet computed from real rendered pixels anywhere.**
   `CoverSignature.dominantHue` is typed and the gate logic against it is
   fully tested, but no function yet exists that measures a real hue from an
   actual rendered frame (RULING-297 §5's own spec: "measured from the
   actual rendered frame" — not declared/intended hue). This is real,
   scoped, buildable work for step 4 once background rotation exists to
   produce hue variety worth measuring.

## 6 — gates (all 4, full repo, fresh worktree)

Fresh worktree cut via `git worktree add` directly off `origin/main` at
`01914a54` (the `covers-SOW-11`/RULING-295 merge commit — confirmed as
current tip via `git fetch origin main` before cutting; no rebase needed,
branch created directly from that tip). `make hygiene-check`: clean, no
stray cache/test-corpus dirs. `npm run typecheck` (full repo, 30+
workspaces): exit 0 — required running `make content-gen` first (a real,
pre-existing sequencing dependency `@sa/image`'s typecheck has on the
`content-collections` virtual module, matching `covers-SOW-11`'s own noted
finding of the same gap; not a regression this stream introduced). `make
lint-ci` (full repo): exit 0, 0 warnings, after fixing 3 real
`sonarjs/no-duplicate-string` warnings in this stream's own new test file
(named constants added for repeated fixture literals, not literal changes
to the assertions themselves). `make test` (full repo): exit 0, re-run
automatically a second time by the pre-push hook on `git push`, also exit
0 — 100 test files, includes `packages/covers`'s 71 tests (18 new,
`feedGate.test.ts`) and every other workspace unaffected by this stream's
changes.

**Branch pushed**: `feat/covers-v2-frame-not-form-v1` →
`origin/feat/covers-v2-frame-not-form-v1`, HEAD `81ca2e81`. NOT merged —
per standing instruction, Master runs the merge ritual.

## 7 — where to view the actual rendered images

Full-resolution proof PNGs (not yet copied to `$SA_MEDIA_ROOT` — these are
step-1 proof renders, not a shipped batch):
`/Users/rodbot/code/zeroemployeeorg/ducktyper-covers-v2-frame-not-form-v1/renders/covers-v2/001-memory-architecture/aside-quackster-01.hero.9x16.png`
(2,601,463 bytes) and
`.../intro-01.hero.9x16.png` (2,288,936 bytes) — both gitignored (`renders/`
is a standing gitignore rule for large regenerable binaries), so not
committed; view directly from disk at the paths above. The 3 small (≤61KB
each) 200px test fixtures ARE committed, at
`packages/comic-episodes/src/render/__fixtures__/{aside-quackster-01.dup-a,
aside-quackster-01.dup-b,intro-01.diff-c}.png`.

## 8 — channel audit

All decisions and restaufwand-worthy findings this session (the 65-episode
richness scan and its result, the two real bugs found while building the
fixture test, the `content-gen` sequencing dependency, the real
character-variant count, the confirmed-real dynamics/atmospherics/motion
machinery) are filed in this SOW and/or directly in the source code at their
point of relevance — not left only in a transcript. Every claim above that
could be checked against real bytes or real rendered pixels was checked
against real bytes or real rendered pixels in this session, not reasoned
about from RULING-297's own text alone.

— covers stream (v2-frame-not-form, RULING-297), AGENT (RULING-206),
2026-08-18
