# World-prop registry and data-region tranche

**Created:** 2026-08-24 · **Last-updated:** 2026-08-24 · **Status:** ACTIVE

## Scope and immutable boundaries

This tranche owns only generic prop assets, their registry metadata, the display-region renderer
contract and proof stills. It does not edit Episode 004, produce a new relay-satellite image, or
replace legacy React-SVG world props.

Every promoted art file is a genuine SVG: no `<image>`, `data:image`, or `foreignObject`. The
registry remains the sole source of art URL, role, frozen region and hash. Dynamic words are React
content rendered over the art and clipped by the renderer; no copy is baked into the SVG.

## Surface contracts

| Prop | Role | Safe dynamic region | Constraint |
| --- | --- | --- | --- |
| Robot arm small screen | data-surface | centered screen interior, below the four orange bolt circles | `top` begins below the lowest bolt; a 6% horizontal/vertical internal gutter keeps copy clear of bezel and bolts |
| Archivist | data-surface | prior frozen rounded CRT interior | Bitcount font family, warm cream text on CRT teal/dark field, `overflow:hidden`, no square overlay beyond bezel |
| Departures Board | data-surface | seven individually frozen flap rectangles, plus their aggregate envelope | the unexpected seventh row is usable; rows are a bounded list, never inferred by random spacing |
| Sputnik orbit | backdrop | none | decorative only, no text plane; a selected existing genuine SVG variant moves on one deterministic bounded ellipse |

The renderer needs an optional list of subregions for a display surface. A content adapter may map
one React child per subregion. The generic envelope remains available for a single CRT surface.

## Deterministic orbit contract

`OrbitalProp` takes a stable `frame`, fps, period, centre and radii. It derives `theta` directly
from frame time, then uses `x = cx + rx cos(theta)` and `y = cy + ry sin(theta)` with a small
sinusoidal tilt. There is no RNG call, no per-frame mutable state, no glitch/noise source, and no
unbounded trajectory. The movement remains inside `[cx-rx, cx+rx] × [cy-ry, cy+ry]` for every
frame.

## Asset/provenance decision

The supplied operator Sputnik SVG wrappers contain embedded PNG (`inventory.json` has two image
elements/data URIs each), so they are not genuine SVG registry candidates despite their extension.
This tranche performs a source search before any use. If no existing genuine variant can be found,
the registry remains blocked rather than importing a raster-wrapper or generating Relay Satellite.

Robot arm and Departures candidates use existing operator/direct-generation source art, vectorized
once each under the capped successor SOW. The vector gate, alpha proof and visual result must all
pass before import.
