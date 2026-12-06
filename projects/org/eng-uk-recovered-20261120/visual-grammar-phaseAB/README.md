# Visual Grammar Extension — Phase A + B

House-style tokens and the ten animated text/overlay primitives for the
`@sa/animated-comic` package. This is the first executable slice of the Visual
Grammar Extension SOW: **Phase A** (house style) and **Phase B** (the overlay
primitive set). It does not include the compiler/IR wiring or Phases C–F.

## 1. What's included

```
HOUSE-STYLE.md                     Phase A spec
src/houseStyle/                    Phase A — typed token + motion layer
  houseStyle.ts                      colours, fonts, type scale, box styles
  motion.ts                          named easings + timings, overlayPhase()
  houseStyle.tokens.json             resolved-value mirror (non-TS consumers)
  index.ts
src/primitives/overlays/           Phase B — the ten primitives
  types.ts  overlayLayout.ts  schema.ts  OverlayFrame.tsx  renderOverlay.tsx
  BulletReveal · TermHighlight · DefinitionCard · ValueCounter · Comparison
  QuotePull · CodeSnippet · ArrowCallout · PullQuoteCard · LocationCard
  index.ts
src/overlayShowcaseRoot.tsx        runnable Remotion showcase
docs/primitives/*.md               one --discovery doc per primitive
patches/CaptionsDispatcher.tokens.md   Phase A acceptance: token refactor
```

Everything is additive. No existing file is modified — the one existing-code
change the SOW asks for (Phase A acceptance) is delivered as a documented patch
in `patches/`, because it touches an IR-typed file this slice does not compile.

## 2. Install

Extract into the package — the layout already mirrors
`packages/animated-comic/`:

```bash
tar -xzf visual-grammar-phaseAB.tar.gz -C packages/animated-comic/
```

This drops `src/houseStyle/`, `src/primitives/overlays/`,
`src/overlayShowcaseRoot.tsx`, `docs/`, `patches/`, and `HOUSE-STYLE.md` into
place. No new dependencies — the primitives use only `react`, `remotion`
(for the showcase root), `zod` (already at 4.3.6), and `@sa/brand` tokens, all
already in the package.

Preview the primitives:

```bash
cd packages/animated-comic
remotion studio src/overlayShowcaseRoot.tsx
```

This opens the `OverlayShowcase` composition — a 2×5 grid in which every
primitive loops through entry → hold → exit. It co-exists with `root.tsx` and
`episodeRoot.tsx`; it replaces neither.

## 3. Integration

The primitives are pure, prop-driven React components. Wiring them into
episodes is the compiler tail of Phase B and needs two pieces that depend on
`@sa/episode-ir`, which is outside this slice. Both seams are built out so the
wiring is mechanical when the IR work happens.

### 3.1 Grammar — the `overlays:` field

`schema.ts` exports `OverlaysFieldSchema`, the moment-format grammar fragment
(SOW §3.1). Splice it into `MomentSchema` in `content-collections.ts`:

```ts
// content-collections.ts — inside MomentSchema
import { OverlaysFieldSchema } from "@sa/animated-comic/primitives/overlays";

const MomentSchema = z.object({
  // …existing fields…
  overlays: OverlaysFieldSchema,   // ← add this line
}).strict();
```

`OverlaysFieldSchema` is `z.array(OverlaySpecSchema).optional()` — a closed,
discriminated, slot-filling shape. Once spliced, a moment's `overlays:` array
validates at content-collections build time. The field is inert until the
dispatcher below exists — which is the safe half-state: adding it breaks no
existing episode.

### 3.2 Rendering — the `OverlaysDispatcher` seam

`renderOverlay(spec, timing)` is the dispatch seam. The showcase already drives
it from `useCurrentFrame()`; the future `OverlaysDispatcher` drives it from the
IR. It belongs next to the other stable-layer dispatchers in
`EpisodeComposition` (alongside `CaptionsDispatcher`). Skeleton:

```tsx
// src/episode/dispatchers/OverlaysDispatcher.tsx  (Phase B compiler tail)
import React from "react";
import type { StageEvent } from "@sa/episode-ir";
import { msToFrames } from "../helpers/timeMath";
import { renderOverlay, type OverlaySpec } from "../../primitives/overlays";

export const OverlaysDispatcher: React.FC<{
  stageTimeline: readonly StageEvent[];
  tMs: number;
  fps: number;
}> = ({ stageTimeline, tMs, fps }) => {
  // Requires a new IR event kind `OverlayEvent` carrying { spec, startMs,
  // endMs } — the compiler lowers each moment's `overlays:` entry into one.
  const events = stageTimeline.filter((e) => e.kind === "overlay");
  return (
    <div style={{ position: "absolute", inset: 0, pointerEvents: "none" }}>
      {events.map((ev, i) => {
        const startFrame = msToFrames(ev.startMs, fps);
        const durationInFrames = msToFrames(ev.endMs - ev.startMs, fps);
        return (
          <React.Fragment key={i}>
            {renderOverlay(ev.spec as OverlaySpec, {
              frame: msToFrames(tMs, fps),
              fps,
              startFrame,
              durationInFrames,
            })}
          </React.Fragment>
        );
      })}
    </div>
  );
};
```

Two IR additions are required first, both small: an `OverlayEvent` kind on the
stage timeline (`{ kind: "overlay", spec, startMs, endMs, momentId }`), and a
compiler stage that lowers each validated `overlays:` entry into one. Until
then the primitives are fully usable via the showcase and verifiable exactly as
they will render in an episode — `renderOverlay` is the one switch both paths
share.

### 3.3 Phase D seam — speech-synchronised term highlighting

`TermHighlight` accepts an optional `flare` prop (0–1). Phase D's
speech-synchronised highlighting — a bound term flaring to Atomic Orange on the
exact TTS word timestamp — drives that prop from the dispatcher. It is an
external signal, not a schema change; the Phase B primitive renders the static
callout when `flare` is undefined.

## 4. Notes

- All primitives are frame-driven and deterministic — no framer-motion in the
  render path (see `HOUSE-STYLE.md` §4).
- The primitives reach across to `@sa/brand` for tokens only; they do not
  depend on `@sa/core`, `@sa/episode-ir`, or any other package.
- `patches/CaptionsDispatcher.tokens.md` documents the Phase A acceptance
  criterion — one existing primitive refactored to consume house-style tokens.
