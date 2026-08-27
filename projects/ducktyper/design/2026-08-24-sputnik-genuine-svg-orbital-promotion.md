# Sputnik genuine-SVG orbital promotion

**Created:** 2026-08-24 · **Last-updated:** 2026-08-24 · **Status:** ACTIVE

## Narrow scope

The two supplied `sputnik-variant-*-1x1.svg` files are accepted source-provenance wrappers, not
registry art: each embeds raster transport. This tranche extracts their rendered RGBA transport to
`SA_Media/tmp`, retains the wrapper hashes and extraction measurement, performs one Recraft
vectorization per source, and promotes only a visually identity-retaining genuine SVG.

No Relay Satellite generation, Episode 004 edit, generic-prop rewrite, or random-motion path is in
scope.

## Acceptance contract

For each variant: original wrapper hash, extracted source PNG hash/dimensions/alpha, Recraft result
and cost receipt, genuine SVG bytes, rendered vector, amplified difference, and no-raster scan. A
result is promotable only when it contains `<svg>` plus vector paths and no `<image>`, `data:image`,
or `foreignObject`, retains a recognizably Sputnik-like body/antenna silhouette to operator eyes,
and has useful alpha.

The registry entries are `sputnik-orbital-1` and `sputnik-orbital-2`, role `backdrop`. They have no
data region. `OrbitalProp` receives the selected registry art and existing pure `boundedOrbitAtFrame`
parameters; it has no per-frame RNG, noise, mutable integration, or glitch branch.
