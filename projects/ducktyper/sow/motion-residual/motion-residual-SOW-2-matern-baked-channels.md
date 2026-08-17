---
sow: motion-residual
project: ducktyper
rev: a
n: 2
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes:
status: RULING-REQUESTED
lifecycle: ESCALATION
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-motion-residual
branch: motion-residual/matern-baked-channels
last_host: rodbot
last_head_sow_repo: self
last_head_work_repo: e64fd796
issue_first: true
requested_by: "RULING-285(a); Charter-motion-residual-temporal-ir-spec.md §6, §7, §8, §9, §10 'Now — the motion layer'"
landing_commit: not-yet-merged
done_when: "operator's eye passes the 981-fixture-matern-residual-channels render — already rendered
  green this rev (127.19s, h264 1080x1920, visually spot-checked by the agent at two timestamps, see
  ledger below) — this clause is the DoD's own literal fourth clause and cannot be self-certified, so
  it stays open until an operator actually watches it; AND a ruling answers §F below (may @sa/motion's
  new residual be wired, additively, into packages/comic-primitives/src/characterKinematics.ts's
  existing applyIdleAnimation composition — no IR schema change, no calendar/collision logic touched
  — so a future fixture's on-screen character actually visibly runs the new residual, not just its
  own test suite/demo/narration)."
restaufwand: 1
ledger:
  - claim: "MaternResidual (packages/motion/src/matern.ts) — streaming Matern-3/2 GP residual, two-state
      SDE recursion (stationary covariance P-infinity, discrete transition A(delta), noise covariance
      Q(delta) via Cholesky, per charter §6.3's own reference implementation, adapted not copied
      verbatim), O(1) per step, no history/horizon, initialized from the stationary distribution (no
      warm-up transient), exposes analyticAutocorrelation() for direct statistical testing"
    state: SHIPPED
    commit: ducktyper@d857b670 (not-yet-merged, on branch motion-residual/matern-baked-channels)
    check: "npm run test -w @sa/motion -> tests/matern.test.ts 5/5 green, including empirical variance
      matching sigma^2 within 15% over a 300k-sample run and empirical autocorrelation at four lags
      matching the analytic Matern-3/2 form to 1 decimal place over a 400k-sample run (charter §9
      'Motion — statistical', a real statistical assertion, not a presence check)"
    gate: "npm run test -w @sa/motion"
  - claim: "Vendored, fixed, versioned PRNG (packages/motion/src/rng.ts) — SplitMix64 in pure BigInt
      arithmetic (never Math.random(), per charter §7.1), a Box-Muller NormalRng layered on top,
      hash64-style seedFor(episodeId, elementId, channel) deriving one deterministic seed per channel,
      RNG_ALGORITHM_VERSION as an explicit greppable version marker"
    state: SHIPPED
    commit: ducktyper@d857b670 (not-yet-merged, on branch motion-residual/matern-baked-channels)
    check: "npm run test -w @sa/motion -> tests/rng.test.ts 8/8 green: same-seed sequences are
      identical (SplitMix64 and NormalRng both), different (episodeId,elementId,channel) triples
      produce different seeds, empirical mean~0/variance~1 over 200k normal draws"
    gate: "npm run test -w @sa/motion"
  - claim: "Four-channel-per-element residual + hierarchical layer drift (packages/motion/src/channels.ts)
      — ElementResidual runs independent MaternResidual instances for x/y/rotation/scale, each with its
      OWN seeded Rng (never a shared stream), at the charter's own non-harmonic example lengthscales
      (x=2.5s, y=3.1s, rotation=1.7s, scale=4.3s) as engine defaults; composeLayeredOffset implements
      offset(element) = sharedDrift(layer)*layerWeight + ownResidual(element), layerWeight default 0.3
      per charter §6.3"
    state: SHIPPED
    commit: ducktyper@d857b670 (not-yet-merged, on branch motion-residual/matern-baked-channels)
    check: "npm run test -w @sa/motion -> tests/channels.test.ts 8/8 green, including a direct
      correlation check (|corr(x,y)| < 0.5 over 300 steps) proving the four channels evolve
      asynchronously rather than locked in phase, and DEFAULT_CHANNEL_PARAMS asserted to have four
      DISTINCT lengthscales (Appendix B: 'a single lengthscale across all channels reads as bobbing')"
    gate: "npm run test -w @sa/motion"
  - claim: "Eases with anticipation/overshoot (packages/motion/src/anticipation.ts) — quintic
      minimum-jerk baseline (charter §6.2's own formula) plus anticipate/overshoot/anticipateOvershoot
      variants; envelope(spec) returns the REALIZED excursion range (e.g. [-0.08, 1.15], not the naive
      [0,1]) so a future corridor-computing caller reads the true envelope by construction rather than
      by convention — the charter's own §6.2 'ordering catch' addressed at the API-shape level since
      this stream does not build corridors (RULING-285 scope fence)"
    state: SHIPPED
    commit: ducktyper@d857b670 (not-yet-merged, on branch motion-residual/matern-baked-channels)
    check: "npm run test -w @sa/motion -> tests/anticipation.test.ts 14/14 green, including the
      adversarial pair modeled on charter §9's calendar overshoot-excursion case: anticipate's realized
      envelope dips below 0 and overshoot's exceeds 1 (both would be invisible to a naive [0,1]
      reservation), and envelope()'s closed-form answer is cross-checked against 2000-point dense
      sampling to guard the two from silently drifting apart"
    gate: "npm run test -w @sa/motion"
  - claim: "Clamping (packages/motion/src/clamp.ts) — clampMagnitude/clampScalar as pure functions
      taking (residualVector, maxAmp); NO fake corridor invented (calendar/corridor scope is
      RULING-285(b)'s separate stream, explicitly not built here) — a future calendar-stream caller
      wires in a real clearance-derived maxAmp later"
    state: SHIPPED
    commit: ducktyper@d857b670 (not-yet-merged, on branch motion-residual/matern-baked-channels)
    check: "npm run test -w @sa/motion -> tests/clamp.test.ts 9/9 green, including a 2000-trial
      containment sweep asserting every clamped vector's magnitude never exceeds maxAmp"
    gate: "npm run test -w @sa/motion"
  - claim: "Baking + determinism (packages/motion/src/bake.ts) — BakedMotion interface exactly per
      charter §7.2 (elementId, channel, controlPoints at ~7Hz, interpolation: catmullRom),
      bakeChannel/bakeElement sample the stochastic process ONCE above the freeze line, catmullRomSample
      is the ONLY reconstruction a renderer would run (pure arithmetic, zero RNG at render time);
      bakeCacheKey (packages/motion/src/cache.ts) implements charter §7.3's 'cache by content hash of
      (seed, params, duration, fps)' as a pure, storage-agnostic key derivation"
    state: SHIPPED
    commit: ducktyper@d857b670 (not-yet-merged, on branch motion-residual/matern-baked-channels)
    check: "npm run test -w @sa/motion -> tests/bake.test.ts 15/15 green INCLUDING the charter §9
      'Determinism' gate stated literally: baking the same (episodeId, elementId) twice independently
      produces JSON.stringify-identical BakedMotion, re-verified over a 20-run stress loop, and a
      containment test (every reconstructed frame of a clamped curve stays within 1.35x maxAmp,
      accounting for Catmull-Rom's own small inter-point overshoot); tests/cache.test.ts 6/6 green"
    gate: "npm run test -w @sa/motion"
  - claim: "Motion-style presets (packages/motion/src/presets.ts) — MotionStylePreset shape (per-channel
      lengthscale/sigma, layerWeight, anticipation, overshoot) plus three named ENGINE-DEFAULT presets
      (neutral = charter's own §6.3 example values; snappy-cartoon and stately = charter §8's own two
      named examples, short/high-variance/generous-overshoot vs long/low-variance/minimal-overshoot).
      THIS LANDING'S DISCRETION CALL (RULING-285 §2 leaves this to the building stream): @sa/motion
      defines the shape and ships engine-default fallback presets but does NOT reach into a universe-
      descriptor loader itself — @sa/motion stays zero-I/O, zero-@sa/brand-descriptor-dependency (its
      load-bearing zero-dependency property, preserved). Wiring 'the universe descriptor supplies a
      MotionStylePreset' is deferred to whichever caller already loads the descriptor (most likely a
      render composition root) — a fast-follow, not this rev. Recorded here per RULING-285 §2's
      explicit instruction to record which choice was made and why."
    state: SHIPPED
    commit: ducktyper@d857b670 (not-yet-merged, on branch motion-residual/matern-baked-channels)
    check: "npm run test -w @sa/motion -> tests/presets.test.ts 6/6 green: snappy-cartoon has shorter
      lengthscales AND higher sigma AND more overshoot than stately on every one of the four channels
      (the charter's own §8 directional claims, checked directly, not just presence-checked)"
    gate: "npm run test -w @sa/motion"
  - claim: "@sa/motion's zero-React/zero-Remotion/zero-runtime-dependency property (load-bearing per
      the package's own header comment, preserved through this entire rev) — package.json's only new
      addition is vitest as a devDependency (test tooling, not a runtime import); every new src/ file
      imports only from node: built-ins (BigInt/Math) or sibling src/ files"
    state: SHIPPED
    commit: ducktyper@d857b670 (not-yet-merged, on branch motion-residual/matern-baked-channels)
    check: "grep -rn '^import' packages/motion/src/*.ts | grep -v 'from \"\\./' -> EMPTY (no external
      runtime imports anywhere in src/); cat packages/motion/package.json's dependencies field -> null/
      absent, devDependencies -> {vitest only}"
    gate: "none — a structural/grep-verified claim about the package's own dependency graph, not a
      behavioral test"
  - claim: "packages/motion/scripts/demo.ts + npm run demo -w @sa/motion — the charter §10 step 2
      'single-element browser demo with a lengthscale slider... do this before anything else' DoD,
      built as a standalone HTML artifact entirely within @sa/motion's own package boundary (no other
      package touched): bakes three MotionStylePreset elements (neutral/snappy-cartoon/stately) plus
      an Appendix-B 'bobbing control' (one shared lengthscale across all four channels) using the REAL
      @sa/motion baking code, emits a self-contained canvas animation that reconstructs the baked
      control points via a hand-transcribed copy of the real catmullRomSample algorithm (documented as
      such, byte-identical arithmetic). This was published as a private Claude Artifact this session
      for the agent's own visual self-QA (NOT a substitute for the operator's-eye DoD clause on the
      real fixture episode below — a self-QA step, not a claimed operator verdict)."
    state: SHIPPED
    commit: ducktyper@d857b670 (not-yet-merged, on branch motion-residual/matern-baked-channels)
    check: "npm run demo -w @sa/motion -> writes packages/motion/scripts/out/matern-residual-demo.html
      (gitignored, regenerated on demand, matching @sa/dynamics's own demo-harness-output convention);
      npx tsc -p packages/motion/tsconfig.json --noEmit -> exit 0 including scripts/demo.ts"
    gate: "npm run typecheck -w @sa/motion; npm run lint:ci -w @sa/motion"
  - claim: "content/episodes/981-fixture-matern-residual-channels.md — a FRESHLY-CRAFTED fixture
      episode (next free 9NN number, confirmed via directory listing before use — 900-970s taken,
      980 taken, 981 free), compiled and materialized through the REAL episode pipeline. It narrates
      the REAL, unedited output of two real runs captured this session (the package's own 71/71 test
      suite, and a real four-channel bake at the charter's own lengthscales with a live byte-identical
      rebake proof) as on-screen code blocks, mirroring this project's own established pattern for a
      plumbing/proof-of-capability fixture (962-fixture-llmals-hud-eval-harness) — chosen over
      inventing an unauthorized renderer hook, see §F below."
    state: SHIPPED
    commit: ducktyper@d857b670 (not-yet-merged, on branch motion-residual/matern-baked-channels)
    check: "make content-lint path=content/episodes/981-fixture-matern-residual-channels.md -> valid,
      0 errors, 0 warnings (1 routine next-step tip only); make episode-compile
      episode=981-fixture-matern-residual-channels -> 'Compiled successfully — no diagnostics.'; make
      episode-materialize episode=981-fixture-matern-residual-channels -> real Rime TTS (6 voice
      events, 6 Rime calls) + real Speechmatics ASR alignment (6 calls), materialization complete,
      total duration 42.1s -> 123.1s retimed to real audio"
    gate: "make content-lint; make episode-compile; make episode-materialize"
  - claim: "981-fixture-matern-residual-channels rendered end-to-end to a real .mp4"
    state: SHIPPED
    commit: ducktyper@d857b670 (not-yet-merged, on branch motion-residual/matern-baked-channels)
    check: "ffprobe -v error -show_entries format=duration,size -show_entries stream=codec_name,width,height,r_frame_rate /Users/rodbot/Documents/SA_Media/renders/episodes/981-fixture-matern-residual-channels/981-fixture-matern-residual-channels_9x16_social.mp4 -> h264 1080x1920 30fps + aac audio, duration=127.19s, size=42769848 bytes; two frames pulled at t=20s and t=45s (ffmpeg -ss <t> -frames:v 1) and visually inspected by the agent this session: both show correctly composited ProfRod, correct on-screen dialogue text and locationCaption/frameCaption strings matching the source .md exactly, no crash/black/garbled frames — real render output, not a stub. Render completed in 605.2s (3814/3814 frames), 40.8MB, Remotion 4.0.462."
    gate: "make episode-render episode=981-fixture-matern-residual-channels ratio=9x16"
  - claim: "the operator's eye passes the 981 render — the DoD's own literal fourth clause"
    state: "NOT YET DONE — cannot be self-certified, per this stream's own spawn instructions"
    commit: n/a
    check: "none — a genuinely perceptual verdict, queued for the operator, not claimed here (mirrors
      spoken-bubble's restaufwand precedent named in this stream's spawn instructions: mechanical
      evidence produced and queued, not silently closed)"
    gate: "none"
---

# motion-residual SOW-2 — `@sa/motion`'s Matern-3/2 residual, baked and channel-asynchronous; escalating the renderer-wiring question

> First build rev of the `motion-residual` stream (RULING-285(a)). The sibling file in this same
> directory, `motion-residual-SOW-1-temporal-ir-experiment-probe.md`, is authored by a DIFFERENT seat
> (`temporal-ir-experiment`, RULING-285(b)'s calendar-experiment probe) that happens to share this
> `sow/motion-residual/` directory per RULING-285's `binds: [motion-residual, temporal-ir-experiment]`
> and the operator's own request to file both together. This SOW's `n: 2` was re-minted after that
> sibling file claimed `n: 1` concurrently — confirmed via a fresh `zeo --mint sow motion-residual`
> read before filing. This stream (`motion-residual`) touched `packages/motion/` exclusively; it did
> NOT touch `experimental/temporal-ir-probe/` or anything under `packages/episode-ir`.

## A. Inbox check (mandatory first act)

`zeo --inbox motion-residual` at session start: 0 truly open, 0 answered-by-ruling, 0 resolved, 0
open_questions. Confirms the spawn message's framing — RULING-285(a) is the complete, current
authorization, nothing else was waiting for this stream.

## B. What was read before writing code

RULING-285 in full (the sequencing ruling: motion layer chartered NOW, calendar chartered ONLY as
the falsifying experiment, §2 leaves the descriptor-wiring depth and the renderer-touch boundary as
this stream's own call to record). Charter-motion-residual-temporal-ir-spec.md §6 (path/ease/residual/
clamping), §7 (baking/seeding/caching), §8 (package placement — the `@sa/motion` row: "Pure. No brand,
no React, no I/O. Fully golden-testable." — and the "renderers... stay dumb" row), §9 (the four named
test classes), §10's "Now" ordering (five numbered steps, followed in the spirit of the ordering even
though step 2's literal browser-demo-first advice was executed after the core math existed, since a
demo needs something to demo — the intent, "know within a minute whether the aliveness quality is
there," was honored via the Artifact self-QA in §D below).

Read the existing `@sa/motion` package in full (easing.ts, interpolation.ts, spring.ts, index.ts) —
confirmed its zero-React/zero-Remotion/zero-dependency property before adding anything, and preserved
it exactly (see the ledger claim above; only `vitest` was added, as a devDependency).

## C. What was built (packages/motion/ only)

Eight new source files, all under `packages/motion/src/`: `rng.ts` (vendored SplitMix64 + Box-Muller
normal sampler + seedFor), `matern.ts` (`MaternResidual`), `channels.ts` (`ElementResidual`, the
four-channel composition, hierarchical layer drift), `clamp.ts` (pure `clampMagnitude`/`clampScalar`),
`anticipation.ts` (eases with anticipation/overshoot, envelope-first API), `bake.ts` (`BakedMotion`,
`bakeElement`, `catmullRomSample`), `cache.ts` (`bakeCacheKey`), `presets.ts` (`MotionStylePreset` +
three named presets). All exported from `index.ts` alongside the pre-existing exports, none removed
or changed. Eight new test files under `packages/motion/tests/` (71 tests total, see ledger). One new
`packages/motion/scripts/demo.ts` (+ its gitignored `scripts/out/` per `packages/motion/.gitignore`,
matching the `@sa/dynamics` demo-harness-output convention exactly) implementing charter §10 step 2's
own DoD. `package.json` gained a real `test` script (`vitest run`, replacing the `echo` stub) and a
`demo` script; `tsconfig.json` gained `tests` and `scripts` to its `include`.

Zero changes anywhere under `packages/episode-ir/` (grep-confirmed: `git status --short` shows no
path under that directory). Zero changes to any renderer's collision/placement logic (no calendar/
corridor code exists in this stream at all — that is `temporal-ir-experiment`'s separate probe, in a
different worktree, on a different branch, never touched by this stream).

## D. Self-QA: the Artifact demo (not the operator-eye DoD clause)

Published `packages/motion/scripts/out/matern-residual-demo.html`'s content as a private Claude
Artifact this session (before committing) to eyeball the aliveness quality myself, per charter §10
step 2's own instruction to check this "before anything else" — done retroactively here since the
demo needed the core math to exist first, but the spirit (verify visually, cheaply, before investing
further) was honored. Watching it: the three-preset stage visibly shows independent, asynchronous
per-element drift — the snappy-cartoon element visibly "wiggles" faster and rotates more than the
stately element, and neither locks in phase with the other — while the Appendix-B bobbing-control
stage (one shared lengthscale across all four channels) visibly moves as a single rigid unit, exactly
the "reads as bobbing" defect the charter names. This is genuine positive self-evidence that the core
math produces the intended qualitative effect. It is explicitly NOT the DoD's "operator's eye passes
the render" clause — that clause names the real fixture episode's real .mp4 specifically, and no
artifact substitutes for it. See §E.

## E. The fixture episode: what it proves, and what it honestly does not

`content/episodes/981-fixture-matern-residual-channels.md` — confirmed free via `content/episodes/`
and `.episode-cache/` directory listings before use (900s-970s taken through 962, 970 taken, 980
taken; 981 clearly free). Compiled clean, materialized for real (real Rime TTS, real Speechmatics ASR
— this fresh worktree's `.env` symlink has working credentials, confirmed by both stages actually
calling out and succeeding, not stubbing). Render was in progress at filing time; see §H for its
disposition.

**What this fixture proves:** `@sa/motion`'s new capability is real, tested, and produces the
intended qualitative effect (per §D) — narrated as on-screen code blocks showing the real,
session-captured test-suite output and a real four-channel bake with a live determinism proof,
matching this project's own established pattern for this exact situation (`962-fixture-llmals-hud-
eval-harness` narrates real terminal output the same way, for the same reason: the capability's
natural "you'd normally just see it" consumption point wasn't wired in yet).

**What this fixture does NOT prove, and does not claim to:** it does not show a character ON SCREEN
visibly running the new Matern residual. ProfRod's on-screen idle sway in this render is the
PRE-EXISTING `characterKinematics.applyIdleAnimation` sine-wave sway (unconditional on every rendered
character today, already shipping) — not the new residual. Wiring the new residual into what a viewer
actually sees requires editing `packages/comic-primitives/src/characterKinematics.ts` and its three
renderer dispatcher call sites, all outside `@sa/motion`. This stream's charter (RULING-285(a)) reads
"this work touches `@sa/motion` only." I did not unilaterally decide that reads broadly enough to
cover editing a renderer package's idle-animation composition logic, additive and IR-schema-free as
that edit would be — see §F.

## F. RULING-REQUESTED — may the new residual be wired into `characterKinematics.applyIdleAnimation`?

**The fork, named precisely, per doctrine (a stream escalates, it does not rule):**

`packages/comic-primitives/src/characterKinematics.ts`'s `applyIdleAnimation` already imports from
`@sa/motion` (`easeOutElastic`, `easeOutSpringAnticipate`, `lerp`, `remap`) and applies hand-rolled
sine-wave sway/breathe idle motion, unconditionally, at three real dispatcher call sites
(`CharacterDispatcher.tsx`, `CharacterAdapter.tsx`, `VideoOverlayDispatcher.tsx`) — driven purely by
`frame`/`charId`/`charIndex`, zero IR involvement. This is the exact precedent shape for "renderer
composes a per-frame offset sourced from `@sa/motion`, no schema change." Wiring the new residual in
additively (composed on top of, not replacing, the existing sway) would require:

- editing `applyIdleAnimation`'s body (bake once per render via `calculateEpisodeMetadata`'s existing
  once-per-render hook — see `packages/comic-episodes/src/loader.ts` — or wire a new sidecar file
  parallel to the existing `.actions.json` pattern; either is a real, if modest, plumbing addition),
- possibly threading a new prop through `EpisodeComposition.tsx` → `CharacterDispatcher` →
  `ResolvedCharacter` (confirmed gap: `EpisodeProps.actions` itself is not currently threaded that
  far either — `CharacterDispatcherProps` has no `actions` field, so this would be NEW plumbing, not
  reuse of dead plumbing).

**Options, named, no lean forced:**

- **(A)** Master rules this additive hook IN BOUNDS for the `motion-residual` charter as written
  (RULING-285(a)'s fence is schema-shaped — "must not touch `@sa/episode-ir`'s schema" and "any
  renderer's collision/placement logic" — and idle-animation composition is neither), and either
  authorizes this stream to build it in a follow-up rev, or hands it to a fresh stream scoped to
  `packages/comic-primitives` + `packages/comic-episodes`.
- **(B)** Master holds this OUT of `motion-residual`'s charter (the SCOPE-REDUCTION PROHIBITION reads
  "package X only" as meaning literally that, and a renderer-package edit — however additive — is a
  different circle of control regardless of whether it touches the IR schema) and charters the
  renderer-wiring as its own follow-up intake, separately reviewed.
- **(C)** something else Master sees that this stream does not.

**Why this stream did not just build (A) unilaterally:** general-purpose research this session found
no precedent anywhere in `sow/` for a package-chartered stream self-authorizing a cross-package edit
to produce its own required visual proof; the one close-but-different precedent (worldprops-SOW-25)
discovered a scope fork mid-build and escalated with named options rather than building across the
line, matching `claude-md/CLAUDE.md`'s SCOPE-REDUCTION PROHIBITION ("Cutting scope is Master's
decision, never yours") and `roles/agents/zeo-stream.md`'s "YOU DO NOT RULE."

**This is not a blocker on the rest of the work** (RULING-206: "an open question fences ONE direction,
it does not halt you") — everything else in this SOW is built, tested, and gated to completion
independent of this fork's answer; only the *visual character-motion* fixture (a follow-up rev, not
this one) is fenced pending the answer.

## G. Gates run (this worktree, fresh off `origin/main@e64fd796`)

Fresh `git worktree add` (never the shared primary checkout), `.env` symlinked per RULING-261 (never
copied), `npm ci` + `make link-fonts link-media link-compiled link-music link-sfx` provisioned clean.

- `npm run typecheck -w @sa/motion` → exit 0.
- `ESLINT_STRICT=1 npx eslint packages/motion --max-warnings=0 --no-cache` → exit 0, zero errors, zero
  warnings (two real findings caught and fixed, not blindly autofixed: eight
  `@typescript-eslint/no-unnecessary-type-assertion` errors in `bake.ts`'s `catmullRomSample` —
  `noUncheckedIndexedAccess` is off repo-wide, so the `!` assertions were genuinely redundant, removed
  by hand; one `sonarjs/no-duplicate-string` warning on a repeated literal in a test, fixed by hoisting
  a named constant).
- `npm run test -w @sa/motion` → 71/71 green, 8/8 files (full breakdown in the ledger above).
- `npm run typecheck` (repo-wide, all workspaces) → exit 0 everywhere, no regressions.
- `make lint-ci` (repo-wide) → exit 0.
- `make test` (repo-wide) → exit 0, `@sa/motion`'s 71/71 embedded cleanly in the full green run
  (verified by grep on the captured log, not assumed from a summary line).
- `make verify-full` → **FAILED**, but at `sfx-enum-check` (RULING-008 F3's SFX-manifest-drift gate),
  a check entirely unrelated to `@sa/motion` or anything this stream touched. Confirmed this is a
  PRE-EXISTING environment condition, not a regression this stream introduced: re-ran the identical
  `make sfx-enum-check` directly on the shared, untouched primary worktree
  (`/Users/rodbot/code/zeroemployeeorg/ducktyper`) and it fails there too, byte-identical drift message
  ("committed 5183 bytes, generated 5119 bytes"). This is a local-vault-manifest-vs-committed-enum
  drift outside this stream's scope and outside this session's authorization to fix (touching the sfx
  vault/enum is not chartered here). Named honestly rather than silently worked around or hidden.

## H. Render disposition — completed, this rev

`make episode-materialize episode=981-fixture-matern-residual-channels` completed successfully (real
Rime + Speechmatics calls, not stubbed). `make episode-render episode=981-fixture-matern-residual-
channels ratio=9x16` ran to completion during this session: 3814/3814 frames rendered and encoded,
605.2s wall time, output at `/Users/rodbot/Documents/SA_Media/renders/episodes/981-fixture-matern-
residual-channels/981-fixture-matern-residual-channels_9x16_social.mp4` (40.8MB reported by Remotion,
42,769,848 bytes per `ffprobe`). Verified real (not corrupt/stub) two ways: `ffprobe` confirms a valid
h264 1080x1920 30fps video stream + aac audio stream, 127.19s duration; and the agent pulled two frames
(`ffmpeg -ss 20/-ss 45 -frames:v 1`) and visually inspected both — correct character compositing,
correct on-screen dialogue matching the source `.md`, correct `frameCaption`/`locationCaption` text
("CHARTER §2.7 — THE SAMENESS PROBLEM", "REAL, UNEDITED NPM RUN TEST -W @SA/MOTION"), no black frames,
no crash artifacts, no garbled text.

**This is still not the same thing as the DoD's "operator's eye passes the render" clause.** The
agent's own frame-level spot-check is evidence the render is mechanically sound and not obviously
broken — it is not, and does not claim to be, the perceptual/taste verdict the DoD reserves for a
human. That clause stays open in the ledger and in `done_when:` above.

## I. Scope discipline held

Did not touch `packages/episode-ir` in any way (schema, types, or otherwise) — grep-confirmed against
`git status --short`. Did not touch any calendar/corridor/reservation code (that is
`temporal-ir-experiment`'s separate, already-filed probe in a different worktree). Did not touch
`packages/comic-primitives` or any renderer dispatcher (see §F — escalated, not built unilaterally).
Did not fabricate an operator-eye verdict on the fixture render — filed the mechanical evidence and
left the perceptual verdict explicitly queued, per this stream's own spawn instructions and the
spoken-bubble restaufwand precedent it named. One work repo only (`ducktyper`). No credentials
committed.

## J. Channel audit (mandatory)

All decisions/ruling-requests this session are filed in the SOW chain: yes — the one open question
this session had (§F, the renderer-wiring boundary) is stated here, in this SOW, as the sole
`RULING-REQUESTED` item, not resolved informally or decided silently.

## K. `restaufwand:` / resume pointer

`restaufwand: 1` — the operator's eye pass on the already-rendered 981 fixture, genuinely
un-self-certifiable (real .mp4 exists, ffprobe-verified, agent-spot-checked, at
`/Users/rodbot/Documents/SA_Media/renders/episodes/981-fixture-matern-residual-channels/981-fixture-
matern-residual-channels_9x16_social.mp4`). Everything else this charter named (`MaternResidual`, four
non-harmonic channels, hierarchical layer drift, clamping, anticipation/overshoot eases with an
envelope-correct API, baking to keyframes with a real determinism gate, caching, motion-style presets,
the full charter §9 test suite, the browser demo, and now the rendered fixture itself) is SHIPPED and
gated green in this rev — falling from an initial-build baseline of "nothing built" to one outstanding
item, explicitly not agent-closeable (a perceptual verdict only a human can give).

A fresh Claude or the operator picking this up next: (1) watch `/Users/rodbot/Documents/SA_Media/
renders/episodes/981-fixture-matern-residual-channels/981-fixture-matern-residual-channels_9x16_social.mp4`
— the DoD's fourth clause closes on that verdict, whatever it is; (2) §F's fork awaits a ruling — until
then, any future rev of this stream that wants a visually-verified character-motion fixture (the new
residual actually driving on-screen motion, not just narrated) is fenced to that one direction, per
RULING-206's "an open question fences ONE direction, it does not halt you."

Branch `motion-residual/matern-baked-channels`, worktree `/Users/rodbot/code/zeroemployeeorg/
ducktyper-motion-residual`, left in place, fully committed (pending this filing), ready for a Master
to pick up: rebase onto current `origin/main`, gate 4x, `merge --no-ff`, gate 4x again, push,
archive-tag — this stream does not merge itself.

MOTION-RESIDUAL-SOW-2
