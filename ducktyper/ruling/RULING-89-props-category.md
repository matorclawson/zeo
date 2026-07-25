---
ruling: 89
title: "The props category — one dir, role: backdrop | data-surface, format as a field; backdrops migrate in"
authority: master
scope: program:props
status: ACTIVE
supersedes:
requested_by: ducktyper/sow/props/PROPS-SOW-1-category-and-data-surfaces-charter.md
created: 2026-07-24
updated: 2026-07-24
landing_commit: self
binds: [props, all-streams-authoring-props]
genre: ruling
---

# RULING-89 — The props category

## The fork as posed
PROPS SOW-1 asked two things a stream can't self-authorize: (A) create a `props` category, and
(B) migrate the existing Claude-generated SVG backdrops into it. Plus the sub-question: do SVG
props and raster props share a home?

## The bytes it is ruled against
- assetRegistry.ts (comic-primitives) today: ASSETS (image chars) + VIDEO_ASSETS (video chars),
  keyed lookup + resolveAsset/resolveVideoAsset. Props are a third table of the same shape.
- tars-1x1.svg = 2048px PNG, zeppelin-1x1.svg = 2816px PNG, both in a 750-viewBox square — a
  single <image>, no internal slots. Different resolutions => region must be fractional.
- RULING-86: one-meaning-per-id, closed keysets, characters are their own category.

## The ruling (imperative)
1. **CREATE the `props` category, a PEER to characters — not under them.** Definitions at
   `content/definitions/props/<id>.yaml`; art at `packages/assets/src/assets/props/<id>.svg`;
   a `PROP_ASSETS` table + `resolveProp(id)` in assetRegistry.ts beside ASSETS/VIDEO_ASSETS; a
   `<Prop>` component in comic-primitives. Props are NOT characters — never in the character
   loader, never in content/definitions/characters/ (RULING-86 one-meaning-per-id).
2. **ONE category; format is a FIELD, not a directory split.** SVG props and raster props live in
   the same `props/` dir and the same registry. The `art` field's extension + the render branch
   (inline-svg vs <image>) is a rendering detail, not a taxonomy. No `svg-props/` / `raster-props/`
   split — that is the two-sources-of-truth trap and has no home for a hybrid.
3. **The real distinction is `role`, ruled as an enum: `backdrop | data-surface`.** A backdrop is
   static scenery, no dataRegion. A data-surface carries a `dataRegion` (normalized fractions
   {x,y,w,h} of the prop's box) and renders data into it. resolveProp returns dataRegion only for
   data-surfaces; <Prop> branches on role (draw-only vs draw-then-fill) and on art format.
4. **MIGRATE the existing SVG backdrops into `props/` with role: backdrop**, each with a one-line
   migration note (old path -> new), append-don't-revert. They are props; they get the home they
   lacked. This authorizes the migration the charter fenced.
5. **dataRegion is fractional and FROZEN by render-verdict**, never pixel, never from a screen-
   capture measurement alone. The operator's measured corners are a PROVISIONAL starting rectangle;
   the little Claude renders the prop with a visible debug region, nudges, and freezes — recording
   the art sha it froze against (provenance, like stream-instruments proven-at). A re-exported art
   crop invalidates the region until re-frozen.

## WHY (so this is not re-litigated)
Format is one field of one asset; role is the actual behavioral split (does it show data or not).
Keying the category on role rather than format means a future prop that is svg-framed-with-raster-
texture has an obvious home, and the backdrops and data-surfaces share one resolver. Fractional
regions survive the two props having different raster resolutions and any future rescale.

## What this ruling does NOT rule
- The exact dataRegion values (frozen by render-verdict per §5, not decreed here).
- The <Prop> component's internal layout engine (vertical-stack vs horizontal-row is driven by the
  region aspect; the implementation is the stream's).
- Whether data-surfaces eventually source their content from the IR/beat like spoken-bubble
  (RULING-87) — a later wiring question, not this category ruling.

## Execution order this clears
PROPS SOW-1 §8 build order is cleared in full: spike-freeze the regions, then land
content/definitions/props/ + PROP_ASSETS/resolveProp + <Prop>, migrate the backdrops, wire one real
data example onto TARS + zeppelin, render, operator eye-verdict, gate green x2 ending on frames.
