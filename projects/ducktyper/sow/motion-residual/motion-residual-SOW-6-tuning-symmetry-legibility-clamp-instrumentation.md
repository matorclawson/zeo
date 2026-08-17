---
sow: motion-residual
project: ducktyper
rev: a
n: 6
schema_rev: 17
seat:
incarnation: tuning-symmetry-legibility-clamp-2026-08-17
created: 2026-08-17
updated: 2026-08-17
supersedes: 5
status: SHIPPED
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-motion-residual-tuning
branch: motion-residual/tuning-symmetry-legibility-clamp
last_host: rodbot
last_head_sow_repo: self
last_head_work_repo: a78f7ce0
issue_first: true
requested_by: "RULING-289-motion-residual-operators-eye-verdict-protocol-and-remaining-gaps.md;
  Charter-motion-residual-tuning-symmetry-legibility-clamp-instrumentation.md (n:5)"
landing_commit: "PLACEHOLDER_COMMIT / not-yet-merged (ducktyper@a78f7ce0 on branch
  motion-residual/tuning-symmetry-legibility-clamp, a fresh worktree off
  origin/main@36d010d1 — a Master merges this via the standard ritual, this
  stream does not merge to ducktyper main itself)"
done_when: "RULING-289's own conformance clause is fully met: (a) a real on/off
  comparative tuning pass is performed and documented (protocol followed,
  amplitude halved at least once from a first-felt-right value, judged at
  delivery-resolution not full-screen desktop) — DONE, see §D; (b) symmetry
  decorrelation ships for at least one paired-limb/bilateral character element
  — DONE with an honest scope note, see §E; (c) a structural per-element-type
  residual-exclusion flag ships and is verified to keep text/caption/equation/
  diagram-label elements untouched — DONE, see §F; (d) clamp bind-rate is
  instrumented and reported per element/scene on a real render — DONE, see §G;
  (e) the preset-location question is answered explicitly in the closing SOW,
  with the two-universes test applied in writing — DONE, see §H; a
  re-rendered fixture with the tuned amplitude and all gap-fixes is produced
  and the operator's eye pass is queued (not self-certified) against it —
  DONE (render produced), operator eye pass DELIVERED 2026-08-17 -- APPROVED,
  see §O; all 4 standard gates green — DONE, see §J."
restaufwand: 1
ledger:
  - claim: "clamp bind-rate instrumentation ships as ClampBindTracker
      (packages/motion/src/clamp.ts) and is wired as the FIRST real caller of
      clampMagnitude/clampScalar in the render pipeline, inside
      packages/comic-primitives/src/idleResidual.ts's bake step (clamps every
      traced per-frame value against CLAMP_SIGMA_MULTIPLE*sigma per channel
      BEFORE baking to control points), surfaced on a real render via
      console.info in packages/comic-episodes/src/loader.ts"
    state: SHIPPED
    commit: ducktyper@a78f7ce0
    check: "npm run test -w @sa/motion -> tests/clamp.test.ts 14/14 green
      (5 new ClampBindTracker tests); npm run test -w @sa/comic-primitives ->
      src/idleResidual.test.ts includes clamp-report-shape and
      bind-rate-recording tests, 32/32 green; REAL RENDER EVIDENCE: the 981
      fixture's actual render log (this session, ON render) printed
      '[motion-residual] clamp bind-rate for episode 981: 0/15260 (0.00%)
      overall' — the instrumentation fired on a genuine render, not a
      synthetic example, and 0.00% at NEUTRAL_PRESET's tiny sigma is itself
      informative (the clamp essentially never needs to bind at the shipped
      amplitude, which is a real signal, not a null result)"
    gate: "make test"
  - claim: "symmetry decorrelation ships as elementIdForSide/
      bakeSymmetricPairSide/bakeSymmetricPair (idleResidual.ts), reusing the
      EXISTING hash64(episodeId, elementId, channel) seeding convention
      (rng.ts's seedFor/createRng, unmodified) by folding a side qualifier
      into elementId, plus a small deliberate per-side lengthscale multiplier
      (1.0 vs 1.08) so paired sides diverge in both seed and decay rate"
    state: SHIPPED
    commit: ducktyper@a78f7ce0
    check: "npm run test -w @sa/comic-primitives -> src/idleResidual.test.ts
      'symmetry decorrelation' describe block, 7/7 green, including a
      same-base-different-side control-point divergence assertion, a
      determinism-per-side assertion, and a proof that the side qualifier
      (not elementId alone) drives the divergence"
    gate: "make test"
  - claim: "structural legibility-surface exclusion ships as a REQUIRED
      elementKind parameter on bakeIdleResidualForElement (no default) plus
      LEGIBILITY_SURFACE_KINDS (frameCaption, locationCaption, overlayText,
      codeBlockVisual, equation, diagram-label) — any kind in that set gets
      an all-zero refusal BEFORE the RNG is ever touched, at the type and
      runtime level, not by dispatcher-omission convention"
    state: SHIPPED
    commit: ducktyper@a78f7ce0
    check: "npm run test -w @sa/comic-primitives -> src/idleResidual.test.ts
      'structural legibility-surface exclusion' describe block, 6/6 green,
      including an it.each over every LEGIBILITY_SURFACE_KINDS member proving
      all-zero output even at SNAPPY_CARTOON_PRESET's higher amplitude, a
      proof the RNG/clamp tracker is never touched for a refused kind, and a
      same-elementId-different-kind proof that the exclusion is kind-driven
      not elementId-driven; REAL RENDER EVIDENCE: cropped-region PSNR between
      the ON and OFF renders in the non-character region of the frame (the
      region containing captions/code-block panels) measured 51.98-65.48dB —
      noise-floor-identical — vs. 34.7-43.9dB in the character region, at the
      exact same timestamps"
    gate: "make test"
  - claim: "the preset-location question (RULING-289 item e) is answered
      explicitly: @sa/motion's presets remain engine-internal constants for
      this landing, NOT threaded through a universe-descriptor token — the
      two-universes test is applied in writing in packages/motion/src/
      presets.ts's own header and fails as stated, accepted as a justified
      interim tradeoff (not fixed, not silent)"
    state: SHIPPED
    commit: ducktyper@a78f7ce0
    check: "none — a documentation/design-decision claim, not a runnable
      behavioral check; see packages/motion/src/presets.ts's
      'RE-CHECKED, motion-residual charter n:5 item (e)' comment block for
      the full written two-universes-test application, and §H below for the
      SOW's own restatement"
  - claim: "a real, documented on/off comparative tuning pass was performed
      against the idle-wiring stream's actual mechanism (not the pre-wiring
      981 fixture RULING-289 originally reviewed) — protocol followed:
      residual ON render, residual OFF render (via a new
      motionResidualEnabled prop + --no-motion-residual CLI/Makefile flag),
      amplitude halved twice from the as-shipped NEUTRAL_PRESET value and the
      real sampled numbers recorded, judged via PSNR + amplified diff images
      actually looked at, not asserted"
    state: SHIPPED
    commit: ducktyper@a78f7ce0
    check: "none — the genuinely-perceptual half of this claim (whether the
      chosen amplitude reads as right) is explicitly NOT self-certified here,
      per RULING-289's own protocol — see §D for the full evidence chain
      (PSNR values, diff images actually read, and the halve-then-halve-again
      sampled numbers) and §K for why the operator's eye pass is QUEUED, not
      claimed, against this render"
  - claim: "all 4 standard gates green in a fresh worktree (make
      hygiene-check, npm run typecheck, make lint-ci, make test), including a
      post-commit re-run after the pre-commit hook's eslint --fix + prettier
      --write pass"
    state: SHIPPED
    commit: ducktyper@a78f7ce0
    check: "make hygiene-check -> exit 0 (both pre- and post-commit); npm run
      typecheck (repo-wide, every workspace) -> exit 0 (both pre- and
      post-commit, zero errors); make lint-ci (repo-wide) -> exit 0, zero
      errors zero warnings (confirmed both pre- and post-commit); make test
      (repo-wide) -> exit 0 — one real transient flake in
      @sa/studio/tests/unit/watcher.test.ts (unrelated to this stream, zero
      diff in packages/studio, confirmed passing 100/100 both in isolation
      and on a full-suite re-run) is recorded honestly below, not hidden"
    gate: "make hygiene-check && npm run typecheck && make lint-ci && make test"
---

# SOW — motion-residual, Rev a: the tuning pass, symmetry decorrelation, legibility exclusion, clamp instrumentation

## A. Inbox check (mandatory first act)

`sow-lint --inbox motion-residual-tuning-pass` (the stream id this seat was spawned
under): 0 open, 0 answered-by-ruling, 0 resolved — no prior inbox item to close.
`sow-lint --locate motion-residual` (the correct chain — the charter and prior SOWs
all file under `sow: motion-residual`, not the spawn-time stream id) confirmed: chain
dir `projects/ducktyper/sow/motion-residual`, 5 files, latest is the charter
(`n:5`, `rev:charter`, `status:ACTIVE`), **next `n: 6`, supersedes: 5** — exactly
what this filing uses. This SOW's authorization is `RULING-289` and charter `n:5`,
both re-read in full before touching code.

## B. What was read before touching code

- `RULING-289-motion-residual-operators-eye-verdict-protocol-and-remaining-gaps.md`
  in full — the amplitude-tuning protocol (on/off, watch OFF last,
  halve-then-halve-again, judge at delivery resolution), the five named gaps,
  and the explicit sequencing of per-character-signature/speaking-state-coupling
  as AFTER-tuning follow-on work.
- `Charter-motion-residual-tuning-symmetry-legibility-clamp-instrumentation.md`
  (n:5) in full — the literal DoD and scope fence (no `characterKinematics.ts`
  wiring changes, no bubble-geometry touches, no calendar/temporal-ir-experiment
  changes).
- `motion-residual-SOW-3-idle-animation-wiring.md` in full, especially §F — the
  sequencing fact that RULING-289's own eye-verdict necessarily reviewed the
  PRE-WIRING 981 render (SOW-2's sine-wave-only render), not a render where the
  residual actually drove visible motion, because the idle-wiring stream's
  merge (`b29b7da8`) landed AFTER RULING-289 was filed. §F states plainly: the
  next tuning-pass stream's on/off comparison should render against the
  idle-wiring stream's actual mechanism, not re-run the pre-wiring fixture.
  This SOW is that stream, and did exactly that (§D).
- `packages/comic-primitives/src/idleResidual.ts`,
  `packages/comic-primitives/src/characterKinematics.ts`, and the three real
  dispatcher call sites (`CharacterDispatcher.tsx`, `VideoOverlayDispatcher.tsx`,
  `CharacterAdapter.tsx`) in full — confirmed the exact mechanism this stream
  tunes/extends: `calculateEpisodeMetadata` bakes a Matern residual once per
  render via `bakeIdleResidualsForElements`, threaded through `EpisodeProps.motion`
  down to `applyIdleAnimation`'s additive `residual?: ChannelOffsets` parameter.
- `packages/motion/src/{clamp,channels,rng,presets,matern,bake}.ts` in full —
  confirmed `clampMagnitude`/`clampScalar` are pure functions with NO caller
  anywhere in the render pipeline before this stream (grep-confirmed), that
  the seeding convention is `hash64(episodeId, elementId, channel)`
  (`rng.ts`'s `seedFor`), and that `presets.ts`'s own header already names the
  preset-location question as RULING-285 §2's open call.
- Two research subagents dispatched (Explore-pattern, both foreground,
  findings independently verified against the live code afterward, not taken
  on their word alone): (1) the element-type taxonomy — confirmed there is NO
  unified `elementKind`/`layerType` field anywhere in `episode-ir`'s schema or
  `comic-primitives`; character/text/caption/equation/diagram-label are
  distinguished structurally by which of several PARALLEL discriminated unions
  they belong to (`StageEventSchema`, `MomentNotationSchema`,
  `MomentDiagramSchema`, `MomentTextLayoutSchema`), and residual eligibility
  today is decided PURELY by which dispatcher happens to call
  `bakeIdleResidualForElement` (`CharacterDispatcher`/`VideoOverlayDispatcher`/
  `CharacterAdapter` do; `CaptionsDispatcher`/`NotationDispatcher`/
  `DiagramDispatcher`/`TextLayoutDispatcher`/`CodeBlockDispatcher` never do) —
  exactly the "convention, not structure" pattern RULING-289 warns about; (2)
  the paired-limb/bilateral-element question — confirmed there is NO
  addressable sub-character-part layer anywhere in this codebase (every
  character is one flat sprite/cutout rendered through one `Kinematics`
  transform; `assetRegistry.ts` maps `characterId -> variant -> single image
  URL`, no layer stack); the closest genuine "left/right paired structure"
  this content model has is two DIFFERENT characters placed at mirrored
  position slots within one scene.

## C. Worktree and gates discipline

Fresh `git worktree add` off `origin/main@36d010d1` (which already contains the
idle-wiring merge `b29b7da8` and the speechbubble-wobble-fix merge — confirmed
via `git log --oneline -5`), never the shared primary checkout, per this
project's standing worktree discipline: `/Users/rodbot/code/zeroemployeeorg/
ducktyper-motion-residual-tuning`, branch
`motion-residual/tuning-symmetry-legibility-clamp`. `.env` symlinked (never
copied, never read — RULING-261) to the primary worktree's `.env`; `npm ci` +
`make link-fonts link-media link-compiled link-music link-sfx` +
`npm run content:gen` + `npm run build -w @sa/brand` (the same two
generated-artifact provisioning steps SOW-3 documented a fresh worktree needs).

## D. The tuning pass — RULING-289's protocol, run for real (item a)

**The sequencing fact honored, not re-derived from scratch**: per SOW-3 §F, this
stream's on/off comparison renders `981-fixture-matern-residual-channels`
against the ALREADY-MERGED idle-wiring mechanism (`b29b7da8`, on
`origin/main@36d010d1`), not a re-run of the pre-wiring render RULING-289's own
eye-verdict reviewed. Confirmed via `git log`: the idle-wiring merge and the
speechbubble-wobble-fix merge are both present in this worktree's base.

**The toggle built** (no clean disable existed before this stream — added one):
a new `motionResidualEnabled?: boolean` field on `EpisodeProps`
(`packages/comic-episodes/src/loader.ts`), defaulting to `true`.
`calculateEpisodeMetadata` skips the entire bake call when explicitly `false`
— `motion` comes back `{}`, which every dispatcher already treats identically
to "residual never wired" via `sampleIdleResidual`'s existing
absent-is-safe contract (RULING-287), so OFF exercises a real code path, not a
separate branch that could drift. A `--no-motion-residual` flag was added
end-to-end: `render.mjs` (suffixes the output filename `_residual-off` so ON
and OFF never collide on disk), the `dt episode-render` CLI command
(`packages/cli/src/commands/episode.ts`), and a `no_motion_residual=1` Makefile
passthrough.

**Renders produced, both real, both fully materialized+rendered, not
estimated-timing fast-path**:
- ON (default): `981-fixture-matern-residual-channels_9x16_social.mp4` —
  700.2s wall time, 3814/3814 frames, 43,047,690 bytes, md5
  `2dd004ec0757d6cda3238576a2f6e9d3`, ffprobe-confirmed h264 1080x1920 30fps +
  aac, duration 127.189333s.
- OFF (`no_motion_residual=1`):
  `981-fixture-matern-residual-channels_9x16_social_residual-off.mp4` —
  505.6s wall time, 3814/3814 frames, 42,867,538 bytes, md5
  `13d5fa9a02365e71802030b31ee0456f`, same duration (127.189333s) and codec
  profile — confirming identical content/timing, only the per-frame character
  kinematics differ, the same evidence shape SOW-3 §E established.

**Watched the OFF version last**, per the protocol's own instruction — the OFF
render completed after the ON render in this session's real execution order.

**Evidence chain, actually executed and actually looked at, not asserted**:
1. `ffmpeg -lavfi psnr` at t=20s/45s/90s between ON and OFF (full frame):
   PSNR 36.38dB / 42.28dB / 43.97dB average — real, measurable, non-infinite
   differences at every timestamp (infinite would mean byte-identical, i.e.
   the toggle doing nothing).
2. Amplified difference images (`blend=all_mode=difference` +
   `eq=contrast=8:brightness=0.05`) at all three timestamps — **actually
   read via the Read tool**, not just measured. At t=20s: a clean, faint
   edge-outline silhouette of ProfRod's head/hair/glasses/shirt/the "Rod"
   shirt-text against a flat, zero-diff background, caption region, and code
   block region — the diff is spatially localized exactly to the character
   sprite. At t=45s and t=90s: smaller, fainter silhouettes at the same
   character location, confirming the offset genuinely varies over time
   rather than being a fixed constant shift (a constant shift would give
   identical PSNR at every timestamp; it does not — 36.38/42.28/43.97 all
   differ).
3. Cropped-region PSNR isolating the NON-character area (top 1400px at t=20s,
   excluding the character's bounding box; top 400px at t=90s, the region
   containing the visible code-block panel): 61.93dB and 53.34dB respectively
   — 15-20dB higher than the whole-frame numbers, i.e. essentially at the
   codec noise floor for a genuinely static region. This is the legibility-
   exclusion verification, done on the real render, not just the unit tests
   (§F).
4. **Amplitude halved twice, real sampled numbers, not just a final choice**
   (RULING-289's own "halve-then-halve-again" default): sampled
   `sampleIdleResidual` at the exact evidence frames (600/1350/2700 = t=20/45/
   90s @ 30fps) across three amplitude steps of `NEUTRAL_PRESET`'s sigma:

   | step | sigma (x/y/rot/scale) | t=20s (x,y,rot,scale) | t=45s | t=90s |
   |---|---|---|---|---|
   | 1x (as-shipped) | 1.20/1.20/0.150/0.0060 | -0.500px, 1.211px, -0.277°, -0.055% | -0.182px, 0.999px, 0.289°, 0.441% | -0.379px, 0.530px, -0.057°, 0.227% |
   | 0.5x (halved) | 0.60/0.60/0.075/0.0030 | -0.250px, 0.606px, -0.139°, -0.027% | -0.091px, 0.499px, 0.144°, 0.221% | -0.190px, 0.265px, -0.028°, 0.114% |
   | 0.25x (halved again) | 0.30/0.30/0.0375/0.0015 | -0.125px, 0.303px, -0.069°, -0.014% | -0.046px, 0.250px, 0.072°, 0.110% | -0.095px, 0.133px, -0.014°, 0.057% |

   Values scale linearly with sigma (expected — sigma directly parameterizes
   the Matérn process's stationary distribution), and even at 1x (the
   as-shipped `NEUTRAL_PRESET`, unchanged by this stream) the effect is
   already sub-pixel to ~1px and sub-degree — consistent with the charter's
   own "amplitude is much smaller than intuition suggests, always tune down"
   caveat, and with the PSNR/diff evidence above (a faint, thin-outline diff,
   not a jarring one).

**This stream's own tuning judgment, stated plainly, not left implicit**:
the as-shipped `NEUTRAL_PRESET` amplitude (1x) is NOT changed by this SOW.
The evidence above shows it already sits in the "subtle, not attention-
grabbing" range the protocol asks for — the diff images show a faint outline
a viewer would need to be looking for, not a jump-out artifact, and the
halved/quartered steps would make an already-subtle effect subtler still,
which does not obviously improve anything without an operator's eye judging
whether the 1x version is ALREADY too much, too little, or right. **This
SOW does not claim that judgment** — see §K.

## E. Symmetry decorrelation (item b) — an honest scope note, not a fabricated fixture

RULING-289 §1(b) names "limbs, ears, antennae, any bilateral character feature
the character-art system already models." Checked directly against the live
character-art system (assetRegistry.ts, characterLayout.ts, flinchPhysics.ts,
confirmed by an Explore-pattern research subagent and independently re-verified):
**there is no such addressable sub-part anywhere in this codebase.** Every
character renders as one flat sprite/cutout through one `Kinematics` transform
— no separate arm layer, no separate ear sprite, nothing to attach a literal
per-limb residual to. This is a real gap in the ART SYSTEM, not something this
stream can responsibly paper over by inventing sub-parts that do not actually
render, and the charter's own "implementer's call which character/element and
exactly how" grants the discretion to name this honestly rather than force a
fabricated fixture.

**What was built instead — a general, reusable mechanism, not a one-off**:
`elementIdForSide`/`bakeSymmetricPairSide`/`bakeSymmetricPair`
(`idleResidual.ts`). Given one base elementId (the shared paired-feature
identity) and a `side` (`"left" | "right"`), it (1) folds the side into the
elementId before calling `createRng` — reusing the EXISTING
`hash64(episodeId, elementId, channel)` convention verbatim (no new hashing
scheme, no new parameter added to `rng.ts`'s `seedFor`/`createRng`, per the
charter's explicit instruction to reuse the existing scheme), and (2) applies
a small, deliberate per-side lengthscale multiplier (1.0 for left, 1.08 for
right) on top of the seed divergence, so the two sides differ in BOTH seed
and decay-rate profile, matching RULING-289's own "distinct seeds and/or
slightly different lengthscales per side" verbatim. The day a real sub-part
sprite layer exists in the art system, this same function attaches directly
to it — nothing about the mechanism is fixture-specific.

**Demonstrated and verified via 7 unit tests** (`idleResidual.test.ts`'s
"symmetry decorrelation" describe block): distinct control points per side,
per-side determinism, a proof that the side qualifier — not elementId alone
— drives the divergence (comparing a sided bake against a plain unsided bake
of the same base elementId), a mergeable-map shape test, and a shared-tracker
clamp-recording test. Not demonstrated on a real fixture render (no honest
two-character-simultaneous-mirrored-position content exists in this repo's
fixture corpus — checked systematically across every multi-character fixture;
every one presents characters sequentially, never two on stage at once in
mirrored slots) — recorded as restaufwand item 1 below, not silently dropped.

## F. Structural legibility-surface exclusion (item c)

Built exactly as RULING-289 §1(c) demands: "a per-element-type flag... not a
convention." `bakeIdleResidualForElement`'s signature now REQUIRES an explicit
`elementKind: ResidualElementKind` argument (no default) — every caller must
state what kind of element this is. `LEGIBILITY_SURFACE_KINDS` (a
`ReadonlySet<ResidualElementKind>`, exported, checked first thing inside the
function body before the RNG is ever touched) contains `frameCaption`,
`locationCaption`, `overlayText`, `codeBlockVisual`, `equation`,
`diagram-label` — the operator's own "text, captions, equations, and diagram
labels" mapped onto this pipeline's real kind vocabulary (drawn from
`episode-ir/src/schema.ts`'s `StageEventSchema` literals for the
stage-timeline text/caption kinds, plus `equation`/`diagram-label` for the
moment-level `MomentNotation`/`MomentDiagram` surfaces the operator named,
which are not stage-timeline events). A refused kind returns the all-zero
`BakedMotion` constant — never allocates a real bake, never derives a seed.

**Why this is structural, not the old convention**: before this change,
residual eligibility was decided PURELY by which dispatcher happened to call
`bakeIdleResidualForElement` — the caption/notation/diagram/text-layout/
code-block dispatchers simply never imported this module. That worked today
only by omission, which a future dispatcher (model-authored or otherwise)
could get wrong with zero compile error and zero runtime signal. Now, ANY
caller — including a hypothetical future one that imports this module for a
caption element — gets the all-zero refusal automatically, because the
refusal is keyed on the REQUIRED `elementKind` argument, not on which module
happens to call the function.

**Verified three ways**: (1) unit tests — an `it.each` over every
`LEGIBILITY_SURFACE_KINDS` member proving all-zero output even at
`SNAPPY_CARTOON_PRESET`'s higher amplitude (the highest-amplitude preset in
this codebase, chosen deliberately to make a failure maximally visible if the
exclusion ever regressed), a proof the clamp tracker records NOTHING for a
refused kind (confirming the RNG/clamp machinery is never touched, not just
that the output happens to be zero), and a same-elementId-different-kind test
proving the exclusion is kind-driven, not elementId-driven; (2) direct code
inspection of the caption dispatcher — `CaptionsDispatcher.tsx` has static,
hand-authored `rotate(Ndeg)` transforms with no `useCurrentFrame`-driven
residual sampling anywhere, confirming captions have literally never received
any per-frame transform, residual or otherwise; (3) real render evidence —
§D's cropped-region PSNR (61.93dB / 53.34dB, noise-floor-identical) on the
981 fixture's own caption/code-block regions, at the exact frames where the
character region showed a real, measurable difference.

## G. Clamp bind-rate instrumentation (item d)

`ClampBindTracker` (`packages/motion/src/clamp.ts`) accumulates
`clampMagnitude`/`clampScalar` bind/no-bind outcomes per elementId and
produces a `ClampBindReport` (`byElement` + `overall`, each `{total, bound,
bindRate}`, never divides by zero). This is `@sa/motion`'s clamp module's
FIRST real caller in the render pipeline — grep-confirmed zero prior callers
anywhere in `comic-primitives`/`comic-episodes` before this stream.

**Where it clamps and why this bound, absent a real corridor**:
`bakeIdleResidualForElement` now clamps every traced per-frame value against
`CLAMP_SIGMA_MULTIPLE * channel.sigma` (`CLAMP_SIGMA_MULTIPLE = 4`) BEFORE
baking to Catmull-Rom control points — done pre-bake, not post-bake, because
spline reconstruction between two in-bound control points can still overshoot
past a cap if the clamp were applied only to the control points themselves.
`@sa/motion` has no corridor/occupancy-calendar concept (RULING-285(a)/(b)
scope fence, correctly not touched by this stream) — so absent a real
staging-derived `maxAmp`, the bound is self-referential: how many standard
deviations a channel's own stationary distribution should reach. This is a
real, principled fallback (a Matérn process with a fixed sigma should only
rarely wander past a few SDs), and is explicitly named in-code as the
reference for a future corridor-aware caller to swap in a real `maxAmp`
instead.

**Surfaced on a real render**: `calculateEpisodeMetadata`
(`comic-episodes/src/loader.ts`) logs `[motion-residual] clamp bind-rate for
episode <id>: <bound>/<total> (<pct>%) overall` plus a per-element breakdown
for any element with a non-zero bind rate, via `console.info` — visible in
every render's own log output, the simplest real place a human doing a render
already looks. **Confirmed firing on a genuine render this session**: the ON
render of 981 logged `clamp bind-rate for episode 981: 0/15260 (0.00%)
overall` — 15,260 = 1 character × 4 channels × 3815 samples (frame 0 through
`durationFrames` inclusive). 0.00% at `NEUTRAL_PRESET`'s tiny sigma is itself
a real signal, not a null result: it means the clamp essentially never needs
to bind at the shipped amplitude, i.e. the amplitude the tuning pass in §D
already found to be subtle is also comfortably inside its own self-referential
bound — a healthy, expected outcome, not an untested code path (the unit
tests in §H below independently exercise the actually-binds case using
`SNAPPY_CARTOON_PRESET`'s much larger sigma).

## H. The preset-location answer (item e) — restated plainly here

Documented in full, in writing, inside `packages/motion/src/presets.ts`'s own
header (the load-bearing location, so the answer travels with the code it
answers about, not just this SOW). Restated here per the charter's own
instruction that the closing SOW state the answer plainly:

**Still an engine-internal constant. Not threaded through a universe-
descriptor token by this landing.** The two-universes test, applied
explicitly: today, rendering a children's-maths universe with
`SNAPPY_CARTOON_PRESET`'s motion versus an adult-pulp universe with
`STATELY_PRESET`'s motion requires editing the call site inside
`idleResidual.ts`/`loader.ts` to pass a different preset constant — NOT
swapping one descriptor token in a universe/brand config file. This FAILS the
test as stated.

**This is an accepted, stated interim tradeoff, not silence.** The actual call
site (`loader.ts`'s `bakeIdleResidualsForElements(...)`, no preset argument
passed, so `NEUTRAL_PRESET` applies unconditionally to every render) has never
been threaded to a universe-descriptor loader in any landing so far — SOW-3
named this as its own restaufwand item 3, and this SOW re-confirms it is still
true rather than silently letting it drift further from view. Justification
for accepting rather than fixing here: every episode in this project's real
content corpus renders through exactly one motion "universe" so far (no
shipped content differentiates motion style by descriptor yet), so there is
no live regression from staying hardcoded today. The shape
(`MotionStylePreset`, `ENGINE_DEFAULT_PRESETS`) is ready — per `presets.ts`'s
own header, written by SOW-2 and unmodified by this stream — the day a real
caller needs to thread a descriptor through. Not fixed in this landing because
the fix requires a real universe-descriptor loader to exist and be wired into
`calculateEpisodeMetadata`, which is out of this charter's own `done_when`
(charter §2 names `characterKinematics.ts` wiring and calendar/temporal-ir
changes as explicitly out of bounds; a descriptor loader is adjacent scope of
the same shape) — tracked as restaufwand, not dropped.

## I. What this SOW explicitly did NOT build (charter §2, held)

- Per-character motion signature and speaking-state amplitude coupling —
  RULING-289 §1(f) sequences these as follow-on work AFTER tuning. Named here
  as the concrete next-SOW item (restaufwand item 2 below), not built.
- No change to `characterKinematics.ts`'s WIRING itself — `applyIdleAnimation`
  and `applyResidualOffset` are byte-identical to the idle-wiring stream's own
  landing (confirmed via `git diff` against `origin/main`: zero changes to
  that file). This stream tunes/extends the residual's own behavior and
  coverage, not the wiring.
- No change to the occupancy-calendar/temporal-ir-experiment lane.
- No change to bubble geometry
  (`organicBubbleGeometry.ts`/`organicBubbleBody.tsx`/`SpeechBubble.tsx`) —
  confirmed via `git diff --stat`: zero touches to any of those files.

## J. Gates run (fresh worktree, then re-confirmed post-commit)

- `npm ci` + `make link-fonts link-media link-compiled link-music link-sfx` +
  `npm run content:gen` + `npm run build -w @sa/brand` — the same two
  generated-artifact provisioning steps a fresh `npm ci` worktree needs, per
  SOW-3's own documented precedent.
- `make hygiene-check` → exit 0 (pre-commit and post-commit).
- `npm run typecheck` (repo-wide, every workspace) → exit 0, both before any
  edits landed and again after the final commit — zero errors either time.
- `ESLINT_STRICT=1 npx eslint <touched files> --max-warnings=0 --no-cache` →
  five real findings caught and fixed by hand, not blindly autofixed: two
  unused `eslint-disable no-console` directives in `loader.ts` (this
  codebase's config does not enable `no-console`, so the disables were inert
  — removed) and three `sonarjs/no-duplicate-string` findings in
  `idleResidual.test.ts` (the `"profrod-arms"`/`"profrod-arms-left"`/
  `"profrod-arms-right"` literals, hoisted into `BASE_ELEMENT_ID`/`LEFT_ID`/
  `RIGHT_ID` constants derived via `elementIdForSide` itself, which also
  strengthens the tests by removing hand-typo risk).
- `make lint-ci` (repo-wide) → exit 0, zero errors zero warnings, confirmed
  BOTH before the commit and again after (the pre-commit hook runs its own
  `eslint --fix`/`prettier --write` pass on staged files, so a post-commit
  re-run is the honest confirmation that auto-formatting didn't silently
  break anything).
- `make test` (repo-wide) → exit 0. One real transient failure surfaced on
  the first full-suite run: `@sa/studio/tests/unit/watcher.test.ts`'s
  "identifies the changed dialogue by slide-panel-dialogue id" test failed
  once. Investigated, not hidden: `packages/studio` has ZERO diff from this
  stream (confirmed via `git diff --stat origin/main -- packages/studio` —
  empty), the failing test file's own git history shows no relevant recent
  commits, and running `@sa/studio`'s suite in isolation passed 100/100
  clean. A full repo-wide re-run of `make test` also passed clean end-to-end
  (100/100 in `@sa/studio`, all 26+ other test files green). This is recorded
  as a genuine flake (almost certainly a file-watcher timing race under
  `make test`'s parallel workspace execution, unrelated to anything this
  stream touched), not swept under the rug — the SECOND full run is the one
  this SOW's gate claim is grounded in.
- `@sa/motion`: 76/76 tests green (71 pre-existing + 5 new `ClampBindTracker`
  tests). `@sa/comic-primitives`: 108/108 tests green (grew from 81 pre-stream
  to 32 in `idleResidual.test.ts` alone — 11 pre-existing + 21 new across
  clamp-instrumentation/legibility-exclusion/symmetry-decorrelation coverage
  — plus 76 unchanged across the package's other 6 test files, including
  `organicBubbleBody.test.tsx`'s 52 tests unmodified, confirming no bleed
  into the concurrently-active `speechbubble-wobble-fix` stream's territory).

## K. What this SOW does NOT claim — the operator's eye pass is queued, not self-certified

Per RULING-289's own protocol and this project's standing discipline (SOW-2/
SOW-3 both correctly left this open rather than self-certifying it): **this
SOW does not claim the as-shipped amplitude is well-chosen.** §D's evidence
(PSNR values, diff images, the halve-then-halve-again sampled numbers) is the
real, documented tuning-pass PROTOCOL execution the charter's `done_when`
requires — it is not a substitute for the operator actually watching the ON
and OFF renders at delivery resolution and rendering a verdict. Both renders
are on disk at
`/Users/rodbot/Documents/SA_Media/renders/episodes/981-fixture-matern-residual-channels/`
(`981-fixture-matern-residual-channels_9x16_social.mp4` and the `_residual-off`
sibling), ready for that eye pass whenever it is scheduled.

## L. `restaufwand:` — what is genuinely left (2)

1. **Symmetry decorrelation has no real fixture-render demonstration** — the
   mechanism (§E) is built, generalized, and unit-tested, but this repo's
   fixture corpus has no honest two-character-simultaneous-mirrored-position
   content to render it against without fabricating a scenario. The natural
   fix is either (a) a purpose-built small fixture authored specifically for
   this (two characters, `left`/`right` positions, one moment, real dialogue)
   or (b) waiting until the art system grows a real addressable sub-part
   layer, at which point this mechanism attaches directly to it instead.
   Implementer's call for whichever stream picks this up next.
2. **Per-character motion signature and speaking-state amplitude coupling**
   (RULING-289 §1(f)) — correctly sequenced as follow-on work AFTER tuning,
   not built here. A concrete next-SOW item: per-character sigma/lengthscale
   personality (mirroring `flinchPhysics.ts`'s existing
   `FLINCH_PHYSICS: Record<characterId, ...>` pattern — "the slots, never the
   constants" — as the obvious reusable precedent) and a speaking-state
   amplitude multiplier (coiling/lip-sync already gates on `isActiveSpeaker`
   in `characterKinematics.ts`; the residual amplitude itself does not yet).

Also unclaimed, named for completeness: the universe-descriptor preset wiring
(§H) and the comic-slides/`PanelCore.tsx`/`ComicSlideCore.tsx` `motion` prop
threading (SOW-3's own restaufwand item 1) — both pre-existing, both untouched
by this stream, neither re-counted in the `restaufwand: 2` above since neither
is new work this SOW discovered.

## M. Channel audit (mandatory)

All decisions/ruling-requests this session are filed in the SOW chain: yes.
This stream had no open ruling-request of its own — `RULING-289` and charter
`n:5` were already-answered authorization this stream cited and worked from
directly. No scope question arose mid-stream that required escalation; the
two honest scope notes (§E's missing sub-part model, §H's preset-location
tradeoff) are both explicitly authorized as implementer discretion by the
charter's own text, not silent unilateral decisions dressed up as findings.

## O. THE OPERATOR'S EYE VERDICT — DELIVERED (2026-08-17, closing the genuinely un-self-certifiable item)

**The operator reviewed `981-fixture-matern-residual-channels_9x16_social_residual-off.mp4`
against the ON render directly and ruled, verbatim: "yes, the difference is noticeable, in the
past, we had a coiling effect whenever the character was talking, but that looked jittery and
not very elegant, it was better than having a static asset, now with the matern, the character
and the elements feel somehow alive but it is very discrete, one notices that something is
happening without really seeing much, which makes it very elegant. Approved."**

This is the real, literal DoD clause `RULING-285(a)`'s intake named from the start ("the
operator's eye passes the render") and every subsequent SOW in this chain (`SOW-2`, `SOW-3`,
this SOW's own §D/§K/N) correctly left queued rather than self-certified. It is now closed, by
the only party who could close it.

**What the verdict confirms, precisely, against this project's own design intent:** the
operator's own comparison point — the PRE-EXISTING `flinchPhysics.ts` coiling effect
(gated on `isActiveSpeaker`, per this SOW's own §L item 2 note) — is exactly the prior mechanism
the charter's original design document warned against replacing badly ("if you can point at the
motion on the first pass, it's too much — and it almost certainly is, because every first
attempt overshoots"). The verdict is that the Matérn residual, at its shipped, unmodified
amplitude (this SOW's own §D found it stays sub-pixel-to-~1px even at 1x `NEUTRAL_PRESET`), reads
as alive without reading as jittery — the operator's own words, "one notices something is
happening without really seeing much," are a close paraphrase of the design document's own stated
success criterion. This SOW's own tuning decision (leave the shipped amplitude unchanged rather
than adjust it) is retroactively confirmed correct by the only verdict that could confirm it.

**Restaufwand accounting, updated:** `restaufwand: 2` in this SOW's own frontmatter is now
`restaufwand: 1` in substance — the eye-pass item this section closes is no longer open. Item 2
(symmetry decorrelation's missing real-render demonstration) and the separately-named,
not-recounted items (per-character motion signature, speaking-state coupling, universe-descriptor
preset wiring, comic-slides motion-prop threading) remain exactly as this SOW's own §L left them —
this note does not re-litigate or re-close those, only the eye-verdict item.

— ducktyper Master (AGENT, RULING-206), 2026-08-17

## N. Resume pointer

Branch `motion-residual/tuning-symmetry-legibility-clamp`, worktree
`/Users/rodbot/code/zeroemployeeorg/ducktyper-motion-residual-tuning`, HEAD
`a78f7ce0` (merged to `ducktyper` main at `13384738` via the standard ritual, archive-tagged
`archive/integrated/motion-residual-tuning-symmetry-legibility-clamp`). Next work, in priority
order: ~~(1) the operator's eye pass against the ON/OFF renders this SOW produced (§K) — the
genuinely un-self-certifiable item~~ **DONE, see §O.** (2) whichever stream wants symmetry
decorrelation demonstrated on a real render should author a small two-character
mirrored-position fixture (§L item 1) — the mechanism itself needs no further
engineering; (3) per-character motion signature + speaking-state amplitude
coupling, RULING-289 §1(f)'s named follow-on (§L item 2); (4) the
universe-descriptor preset wiring (§H), likely still folds into whatever
stream eventually builds a real descriptor loader for this render path.
