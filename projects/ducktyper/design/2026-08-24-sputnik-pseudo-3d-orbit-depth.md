# Sputnik pseudo-3D deterministic orbit depth

**Created:** 2026-08-24 · **Last-updated:** 2026-08-24 · **Status:** ACTIVE

## Contract

The existing orbital ellipse remains the exact motion boundary. Depth is not a second physics
system: it is a normalized deterministic phase value derived from the same ellipse angle. At the
lower/front arc, a Sputnik is larger, more opaque and layered ahead; at the upper/back arc it is
smaller, softer and layered behind.

Defaults are deliberately bounded:

| Parameter | Far | Near |
| --- | ---: | ---: |
| Scale | 0.76 | 1.14 |
| Opacity | 0.66 | 1.00 |
| z-index | 0 | 100 |
| Tilt | -4° | +4° |

`depth = (sin(theta) + 1) / 2`; `x/y` still lie on the declared ellipse, so depth never changes
the stated spatial bounds. The result is a pseudo-3D cue, not perspective simulation. No RNG,
noise, mutable velocity, integration, blur or glitch path is introduced.

The generic primitive remains opt-in through `OrbitalProp`; no other prop or Episode 004 scene is
changed.
