# Cut B — side-tail aiming + side seam-cover depth (A4 render-side completion)

**Status: scoped, code-ready, RENDER-BLOCKED. Do NOT commit before `-6`'s first real side-cell emission.**

## One-line disposition
Cut B is the render-side completion of A4. It is small (the placement already computes the
head anchor) but its only honest render gate is `-6`'s first real side-cell emission, because
nothing else emits a side tail today. Land it WITH `-6`, verify once against the real thing.

## Why it can't land now (the gate, not the code)
- RB5 + TB2/TB4: no code constructs a `BubbleCell` with `tail: "left"/"right"`. `bubble-tail-viable`
  is not adopted yet. Side-cell emission is pending in `-6`.
- TB1/TB3: `909-fixture-sidebar-coverage` does NOT force a side bubble (single-character fixture,
  the Sidebar primitive self-positions; no render on disk). It exercises the *sidebar dispatcher*,
  not the *side-tail bubble path*. Using it would be a FALSE gate — green for sidebar, proving
  nothing about a side tail.
- Every glyph/aim defect this session was an integration fact invisible to arithmetic. A side
  tail that can't be rendered can't be verified. Ship-blocked until a real side emission exists.

## Why option (b) [land with -6], not (a) [invent a forcing fixture]
A hand-rolled forcing trigger is a synthetic artifact whose only consumer is the test. If it
emits a side cell by a different path than `-6` does, Cut B is verified against a fiction.
`-6` is already going to emit side cells (the bubble-tail-viable A4 amendment) — that is the
natural, non-synthetic gate. Verify once, against reality.

## The A4 loop this closes
When bubble-tail-viability went into `-6`, the open consequence was: the moment `-6` adopts
side cells, the unaimed `top: 50%` side tail becomes a NEW visible defect the engine itself
created. That is exactly where things stand — emission pending, aim fix ready. Cut B + `-6`'s
emission must land together so the tail-viability requirement and the tail-aim fix don't desync.

## Scope — TWO changes (confirmed against bytes, NOT one)

### (1) tailAnchorY vertical aim — SMALL (placement already knows the number)
The side placement already sets the bubble's vertical center to the speaker head:
`cy = speakerRect.y + speakerRect.h * 0.28` (bubblePlacementUtils.ts ~line 419). The bubble is
already at head height; only the tail WITHIN the bubble is pinned at `top: 50%` (resolveTail
side branch). So:
- `BubblePlacement`: add `tailAnchorY?: number` (additive, mirrors `tailAnchorX?` at line 52).
- `placeInCell` side branch (~line 415-428): return `tailAnchorY = cy` (the 0.28 head-y already computed).
- `BubbleRenderer`: thread `tailAnchorY`, converted bubble-relative (mirror the coordfix:
  `placement.tailAnchorY - placement.rect.y`).
- `resolveTail` side branch: replace `top: "50%", transform: "translateY(-50%)"` with a clamped
  vertical offset to `tailAnchorY` (corner-inset guard against the bubble's rounded corners,
  mirroring the down tail's CORNER_INSET clamp).

### (2) side seam-cover DEPTH fix — the x-axis mirror of Cut A (does NOT auto-transfer)
The side seam-cover EXISTS and is rendered (UB1/UB3), but it's a 2px hairline that doesn't
overpaint the 2.5px border — the same defect Cut A fixed for the down tail, on the swapped axis.
Side viewBox is `TAIL_H x TAIL_W` (line 197, swapped vs down's `TAIL_W x TAIL_H`), so the join
is on the X axis:
- `sideInnerPoints` LEFT (base at x=TAIL_H=46, cover currently x=[44,46]):
  → extend outer edge to x=49 (`TAIL_H+SEAM`), under `overflow="visible"`.
  NEW: `44,1  49,1  49,19  44,19`
- `sideInnerPoints` RIGHT (base at x=0, cover currently x=[0,2]):
  → extend outer edge to x=-3 (`-SEAM`).
  NEW: `-3,1  2,1  2,19  -3,19`

Cut A pushed the inner TOP edge to `y=-SEAM` (down tail, y-axis). The side tail joins on x, so
the fix is on x — different coordinates. Do NOT copy Cut A's down geometry.

## Render gate (when -6 emits)
On `-6`'s first side emission, render a beat that lands a side bubble and confirm:
- tail aims at Rod's head-y (not the bubble's vertical middle),
- side seam-cover reads as one continuous contour with the bubble (no detached border on the
  side edge) — verify with the magenta probe + `scripts/sa-tail-seam-scan.mjs` if needed (the
  scan's x-axis analog; the tool measures the down tail today, would need an x-axis mode for side).
- THEN commit, with `-6`'s emission, as the A4 completion.

## Build-ahead note
The Cut B code is safe to pre-build (it's additive + glyph geometry, exact bytes known). But it
must NOT be committed without a real side-tail render. Pre-built installer can sit in outputs,
applied + render-verified only when `-6` emits.
