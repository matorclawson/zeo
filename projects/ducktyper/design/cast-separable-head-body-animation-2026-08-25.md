# DuckTyper cast separable head/body animation — bounded design

**Created:** 2026-08-25 · **Last-updated:** 2026-08-25 · **Status:** DRAFT — Sparring ruling requested

## Decision sought

Determine whether a later, isolated pilot may introduce a semantic head/body
asset contract for selected characters. This document does not authorize a rig
or alter today's whole-SVG blink resolver.

## Grounded present state

DuckTyper currently renders selected whole SVG cels. RULING-376 ratifies
whole-SVG face families as atomic per pose, locks actions to their base image,
withholds action blink, and holds atlas work. The approved blink behavior is
therefore a complete default SVG replacement only; it is not evidence that
paths can be separated without visual seams.

## Candidate later pilot — design only

For one canonical default character, create two canonical SVG fragments:

```ts
type SeparablePose = {
  pose: "default";
  bodySvg: ProvenancedSvg;
  headSvg: ProvenancedSvg;
  faceFamily: { idle: Svg; blink: Svg; mouth: { closed: Svg; mid: Svg; wide: Svg } };
  compositeSpec: { anchor: "head-neck-v1"; zOrder: ["body", "head", "face"] };
};
```

All fragments must derive from the same canonical genuine SVG and share the
same viewBox, alpha behavior, sticker outline treatment, palette, and source
hash receipt. The composed default must pass a pixel-difference budget against
the original full cel before any animation is considered. A later mouth/blink
family remains atomic to that one head pose: no facial overlay over an action,
no cross-pose reuse, no live path morphing, and no atlas.

## Falsifiers and stop rules

Stop the later pilot on the first of: composited seam, white/background alpha
leak, outline discontinuity, palette drift, unsupported z-order, regression in
silent/speech/action precedence, embedded raster, or operator SAME-HAND
rejection. A visual-only win cannot bypass these structural gates; a green
pixel check cannot approve style.

## Explicit non-scope

No code, asset splitting, provider call, registry key, runtime renderer,
episode/HUD render, or production asset changes are part of this design. Whole
SVG cels remain authoritative until a separately approved pilot proves the
contract.
