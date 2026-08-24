# Recraft character identity lock — staged experiment design

**Created:** 2026-08-24 · **Last-updated:** 2026-08-24 · **Status:** HELD

Companion: `recraft-character-identity-SOW-01-identity-lock-experiment-design-held.md`.

## Decision

Treat image-to-image as a controlled pose experiment, not an asset generator.
The asset authority is one approved genuine SVG. The transport may be direct
SVG or a deterministic render derived from that SVG; it is never an older PNG
source. One experiment changes only one controlled factor at a time.

## Required identity card

Before a call, write an immutable receipt like this (values are examples for
the proposed Quackster test):

```yaml
character: quackster
canonical_seed:
  path: packages/assets/src/assets/quackster/quackster-default.svg
  sha256: 4dc27415b7b0a3da3cb549f5b29825f492e176170dc7bab448c2b93bcb14e95d
  genuine_svg: true
  alpha_render: transparent
  framing: full-body, centered, 1:1, uncropped
invariants:
  silhouette: compact duck, same head-body ratio
  face: black oval eyes; long gold bill
  costume: slate-blue drooping hood/cloak, gold tip, clasp, toggles
  anatomy: white wings; orange webbed feet; no additional limbs
  prop: one straight gold staff with circular orange-center emblem
  drawing_hand: charcoal outline; flat fills; existing cel treatment;
    existing paper/sticker treatment; no new effects or decoration
mutation:
  id: wave-free-wing-v1
  description: raise the free wing for one restrained still wave
  must_not_change: feet, staff hand, staff geometry, body scale, crop, palette,
    costume, face, sticker outline, background
request:
  carrier: svg-direct | png-derived
  model: recraftv3
  style_id: null
  strength: 0.08 | 0.14
  random_seed: required
  output: square transparent candidate; raw provider output retained
```

## Prompt recipe

The seed image does most of the identity work. The prompt must identify one
small delta and avoid re-describing the whole character in ways that conflict
with the seed.

Positive prompt:

> Same illustrated character, same drawing hand and exact canonical design.
> Change only this one still pose: raise the free wing in a restrained wave.
> Keep the full body, both feet planted, staff hand and staff unchanged. No
> other change.

Negative prompt:

> redesigned face, changed proportions, changed cloak, changed staff, extra
> limb, extra wing, extra prop, portal, magic effect, scenery, background,
> text, crop, mirror, 3D, photorealism, anime, painterly rendering.

This deliberately omits “preserve exact orientation” when asking for a pose
change, and omits style prose that merely duplicates the seed. It keeps hard
failure exclusions short and visual.

## Stages

| Stage | Purpose | Spend | Required exit |
|---|---|---:|---|
| 0. Local preflight | Confirm true SVG, raster A/A stability, alpha, crop, identity-card completeness, request hashes | $0 | No network and a review-ready expected-source sheet |
| 1. Carrier/strength falsification | Same default SVG + same one-action prompt across the 2×2 matrix | ≤$0.16 | Raw review + explicit SAME HAND verdict per cell |
| 2. Cleanup proof | Only the accepted Stage-1 cell: background removal if needed, then vectorization | separately approved | Alpha and no-raster evidence plus second eyes |
| 3. Pose library | One approved action atom per bounded tranche | separately approved | Each cel gets a separate receipt/review; no batch extrapolation |

## Carrier test

Recraft's current API documents `imageToImage` multipart input as accepting
PNG, JPG, WEBP **or SVG**, and defines lower strength as closer to the original.
The old pilot never tested direct SVG because its adapter only accepts PNG.

The Stage-1 direct-SVG cells are therefore not a claim that SVG is better. They
test whether retaining the source in its genuine vector form improves identity
preservation relative to a transparent raster produced from exactly the same
SVG. Fixed source hash, prompt, model, output size, and seeds make carrier and
strength the only variables.

## Review sheet specification

For every cell, create one row containing:

1. canonical SVG rasterized on checkerboard;
2. direct request carrier preview and its hash;
3. raw provider result on checker, black, and white;
4. transparent cleanup only after raw approval;
5. candidate/seed overlay and silhouette difference (diagnostic only);
6. checklist: face, silhouette, costume, staff, hand/line treatment, action,
   alpha, crop, extra artifacts, and **SAME HAND yes/no**.

Metrics can reject an obvious mismatch but can never turn a perceptual no into
a yes. A good-looking generic duck is a failure.

## Economics and control

- Recraft V3 raster image-to-image is listed at $0.04 / 40 units per image.
- Stage 1 cap is exactly four generation images: $0.16 / 160 units.
- `n=1`, fixed seed, no retry, no hidden prompt enhancement, no cleanup call.
- Provider receipt is written before download; source/transport/prompt hashes
  are immutable ledger fields.
- If raw output is opaque, that is recorded, not “fixed” before SAME-HAND eyes.
- No registry mapping can use an experiment output until Stage 2 succeeds.

## Decision tree

```text
direct SVG at 0.08 SAME HAND=yes
  -> stop; do not spend remaining cells; approve exactly one cleanup proof
direct SVG at 0.08 SAME HAND=no
  -> inspect failure mode
     identity/style drift -> stop; Recraft method falsified at current recipe
     correct hand but pose too static -> evaluate direct SVG at 0.14 only
     ambiguous carrier effect -> use remaining paired PNG cells, then stop
no approved Stage-1 candidate
  -> no further generation; request a new ruling on custom-style or hand-authored cels
```

## Why custom style is not Stage 1

Recraft supports custom `style_id` references, but that is another reference
channel and an additional paid design decision. It would violate the operator's
current one-genuine-SVG-seed discipline if introduced silently, and it would
confound the carrier test. It is a later option only if the direct-SVG test
fails, with its own economy and review plan.

