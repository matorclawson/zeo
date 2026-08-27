# Booster-jet TV — authored flame sequence design

**Created:** 2026-08-27 · **Status:** HELD FOR VECTOR REVIEW

## Contract

The booster-jet TV is an information-display prop, not a character. It has four
operator-authored raster cels in fixed order:

1. `flying-tv-0.png` — idle, no visible flame.
2. `flying-tv-1.png` — cool-white ignition.
3. `flying-tv-2.jpg` — long orange thrust.
4. `flying-tv-3.png` — short orange thrust.

`BoosterJetTvProp` selects only that four-item sequence by `floor(frame /
holdFrames) mod 4`. There is no random seed, blink, lip-sync, synthetic flame,
or fallback state. Its final asset URLs remain caller supplied until the real
SVGs are reviewed and registered.

## Promotion gate

For every cel: original hash and measured PNG are retained under
`SA_Media/tmp/booster-jet-tv`; Recraft background removal must remove the
magenta field while preserving internal cutouts; Recraft vectorization must
contain real paths and no SVG image or embedded raster; and the operator must
review a source/clean/vector/difference contact sheet before registry mapping.

The screen is a future data surface, but its normalized data region is not
frozen in this phase. It may not receive live content until it is measured
against the exact approved SVG hash.
