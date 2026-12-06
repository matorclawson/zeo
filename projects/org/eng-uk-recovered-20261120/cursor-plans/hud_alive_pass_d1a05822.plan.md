---
name: HUD Alive Pass
overview: Work the reviewer's five dispatch items on the HUD shorts surface in their stated order, starting from an isolated worktree and from a measurable single-character residual test clip, so each fix is proven in pixels rather than in code that merely exists.
todos:
  - id: worktree
    content: Provision the hud/alive-pass worktree and add the worktree-first rule
    status: completed
  - id: probe
    content: Build the single-character residual probe composition and centroid-trace script
    status: completed
  - id: registration
    content: Ease the glance nudge and add the cross-frame anchor assertion to the asset gate
    status: completed
  - id: stochastic
    content: Wire visible Matern residual, gamma blink, camera drift, and grain
    status: completed
  - id: slot
    content: Reserve the character slot and wrap the text column, with an intersection gate
    status: completed
  - id: timeline
    content: Hook at frame 0, beat-grid reveals, compressed end card, enforced loop seam
    status: completed
  - id: voice
    content: Route Mator's canon voice, envelope-driven mouth frames, and update the no-lip-sync spec
    status: completed
isProject: false
---

# HUD alive pass — reviewer dispatch

## Step 0: isolate before touching anything

Per [.claude/WORK-REPO.md](.claude/WORK-REPO.md), all work happens on its own branch in its own worktree, never in the primary checkout (which currently carries an unrelated `package-lock.json` change):

```bash
dt worktree-provision --path=../ducktyper-hud-alive --branch=hud/alive-pass
```

That provisions the `.env` symlink (this shell has no `SA_MEDIA_ROOT`, so renders will fail without it), `npm install`, and `dt link-media` / `dt link-fonts`. Then persist the habit as an always-applied rule at `.cursor/rules/worktree-first.mdc` (create worktree, provision, verify with `dt verify` before handoff).

## What the code actually says vs. the review

The review is right about the pixels, but two of its causes are worth correcting before we build on them:

- **The residual is wired, just invisible.** [BylinePortrait.tsx](packages/hud-sm-shorts/src/brand/BylinePortrait.tsx) already bakes a four-channel Matérn residual through `@sa/motion` — but at `sigma: 0.8` px for x/y on a bust that is 12% of frame height. That is a sub-pixel process, which is exactly what a trace "flat to 0.1 px" looks like. Section 3 is *scaffolded and dialled to zero*, not absent.
- **The −5.8 px teleport is the glance nudge, not sprite registration.** Same file: on each body beat the portrait steps a hard `±6px` with no easing and holds it for `Math.round(0.35 * fps)` ≈ 10.5 frames, then steps back. That matches "jumps −5.8 px, holds ~12 frames, jumps +5.9 px back" almost exactly, and the 0.2 px shortfall is the tiny residual riding on top. We fix that *and* add the anchor gate the reviewer asked for.
- **Blink is a sinusoidal heuristic** (`shouldBlink` in [compositionMath.ts](packages/core/src/compositionMath.ts)) that only dips opacity to 0.92 — no blink sprite exists for Mator, and no gamma process exists anywhere in the repo.
- **The charter the specs cite is not in this repo.** `Charter-motion-residual-temporal-ir-spec.md` is referenced by `@sa/motion` but absent, so the concrete §2/§3 numbers we land get codified in [docs/HUD_SHORTS_V2.md](docs/HUD_SHORTS_V2.md).

## 1. Residual test clip first (the reviewer's precondition)

Add a `hud-residual-probe` composition: Mator alone on the paper ground, five seconds, no chrome, no text, residual on. Ship it with a centroid-trace script (`packages/hud-sm-shorts/src/render/trace-centroid.mjs`) that renders PNG frames and prints per-frame centroid x/y, so "is a stochastic process running" becomes a number we read, not a claim. Every item below is re-measured with it.

## 2. Sprite registration + kill the teleport

- Ease the glance: fold it into the residual path as an anticipation/overshoot ease from `@sa/motion` ([anticipation.ts](packages/motion/src/anticipation.ts)) instead of a step function, and assert in `packages/hud-sm-shorts/tests/` that no frame-to-frame centroid delta exceeds ~1 px.
- Anchor gate: Mator has 8 anchor JSONs for 27 variants ([content/definitions/characters/mator/variants/](content/definitions/characters/mator/variants/)) and none for the three `mouth-*` frames. Derive the missing ones via [scripts/derive-anchors.ts](scripts/derive-anchors.ts), then extend [anchors.test.ts](packages/comic-primitives/src/layout/anchors.test.ts) — which already walks every committed anchor file and is inside `dt verify` — with a cross-frame consistency assertion: all variants of one character share a common registration origin within tolerance.

## 3. Wire the stochastic layer (the item the spec hinges on)

- Raise byline residual amplitudes to visible-but-alive (target ~2–4 px x/y at 1080p), tuned against the probe clip rather than by intuition.
- Add `packages/motion/src/blink.ts`: blink as a gamma renewal process (gamma-distributed inter-blink intervals, seeded through the existing SplitMix64 `createRng`), baked like the residual so render stays RNG-free. Drive a real closure, not an opacity dip.
- Add a 1–2% camera drift on the shell in [VideoShell.tsx](packages/hud-sm-shorts/src/brand/VideoShell.tsx) as its own `ElementResidual` with long lengthscales, respecting the existing "no camera residual above ~2% zoom" must-not.
- Replace the fixed-texture `StaticNoiseOverlay` with the Matérn/Poisson grain already proven in [covers/src/coverFrame/texture.ts](packages/covers/src/coverFrame/texture.ts).

## 4. Reserve the character slot

Introduce a single geometry source (`characterSlot(aspectRatio)` alongside [aspectRatio.ts](packages/hud-sm-shorts/src/brand/aspectRatio.ts)) consumed by both `BylinePortrait` and [SceneBand.tsx](packages/hud-sm-shorts/src/brand/SceneBand.tsx). Today the 9:16 band bottom padding is 420 px while the byline top sits ~711 px from the bottom, so bullets legitimately walk into it. The band wraps to a narrower column below the slot; character stays lower-left. Add a hard exclusion assertion to [shellGates.test.ts](packages/hud-sm-shorts/tests/shellGates.test.ts): no text box intersects the slot rect, per aspect ratio.

## 5. Restructure the timeline

`TIMELINE_TARGETS` in [shellTimeline.ts](packages/hud-sm-shorts/src/brand/shellTimeline.ts) already encodes hook-at-0 / three beats / payoff / sting, but only `QuickTip` consumes `timeline`; the other eight templates take just `hookEnd`/`ctaStart`, and with no beat grid the targets degrade to regular wall-clock intervals — which is what the review saw. Work: make the title legible at frame 0, route reveals through `bodyBeats` snapped to a real grid, compress the end card (`closeStartFrame` / `CtaScene`), and promote the scaffolded loop-seam pixel-diff check in `shellGates.test.ts` into an enforced gate.

## 6. Voice and mouth frames

This reverses a locked decision, so the doc moves with the code: [docs/HUD_SHORTS_V2.md](docs/HUD_SHORTS_V2.md) says "mouth does not move with speech" and [bylinePortrait.test.ts](packages/hud-sm-shorts/tests/bylinePortrait.test.ts) asserts no `mouth-*` pose is ever selected. Both get rewritten.

- Character voice: HUD currently resolves TTS through the format map in [rime-voices.ts](packages/voice/src/registries/rime-voices.ts) (a `quick-tip` post would speak as `marina`). Route HUD through the same `routeVoice()` / `voice.yaml` path episodes use, so Mator speaks as `pilaster`/`arcana` from [mator/voice.yaml](content/definitions/characters/mator/voice.yaml).
- Mouth: drive `mouth-closed` / `mouth-mid` / `mouth-wide` from the VO's RMS envelope with a two-frame minimum hold and a cap on open duration, reusing the word-timing plumbing that already feeds [WordCaptions.tsx](packages/hud-sm-shorts/src/brand/WordCaptions.tsx).
- Ducking is already −7 dB in [ducking.ts](packages/hud-sm-shorts/src/audio/ducking.ts); verify it against a real staged VO rather than re-implementing.

## Gate

`dt verify` from inside the worktree after each item, plus a re-render of `2026-08-18-backpressure-agent-queues` (quick-tip, the format under review) and the probe clip for visual confirmation.