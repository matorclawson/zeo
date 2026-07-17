# CATALOG ADDENDUM — THE VECTOR RIG PIPELINE (Tier 1.5)
**Created:** 2026-07-16 · **Status:** ACTIVE — charter feedstock for Master · **genre:** design-catalog addendum · **landing_required: true**
*Extends the Single-Sprite Acting System catalog. Ground: SVG-CENSUS-02 + SVG-DRILL-01 (all 48 assets are full-canvas raster layers in SVG wrappers; operator has ruled VTracer for conversion). This addendum answers: how the traced output becomes a rigged puppet, code-only.*

## The problem tracing does NOT solve
A tracer organizes paths by COLOR REGION. The bold outline of this art style is one connected path around the entire figure; hair overlaps shoulders; nothing is grouped by anatomy. Rigging is therefore a SPLIT step after tracing — and splitting is a boolean operation on paths, which is a library call (Paper.js intersect/subtract), not an editor skill.

## The pipeline (per character, retrofit)
1. **TRACE** — VTracer on the source raster (the spike's parameter sets), then SVGO normalize.
2. **ANNOTATE** — one head-region POLYGON per character (reusable across that character's poses with per-pose Y offset; adjusted only where a pose demands). Produced by the AG pattern: a vision model PROPOSES the polygon; a debug render shows it as a colored overlay on the sprite; the operator BLESSES in one glance. No editor, no clicking, numbers in a file. This extends the anchor sheet (which also gains: pupil centers, headTop, cheeks — same annotation sitting).
3. **SPLIT** — script (little-Claude-built, Paper.js): each path fully inside the polygon → `<g id="head">`; fully outside → `<g id="body">`; CROSSING paths (outline, hair-over-shoulders, collar) → boolean-cut at the boundary into a head piece and a body piece. Output: one SVG, two anatomical groups, declared pivot (the neck anchor) in the puppet spec.
4. **THE NECK PLUG** — a code-drawn shape in the joint's fill color (collar/skin), z-ordered BEHIND both groups at the seam. When the head rotates, the opening gap reveals plug, never background. This is the standard paper-puppet flange; for flat-color art it is a rounded rect and two color samples.
5. **PROVE** — two gates: (a) **rig-at-rest identity**: at 0° the rigged render must pixel-diff clean (or within a stated epsilon) against the pre-split traced render — fully mechanical, the rig's keystone check; (b) **rotation sweep**: rendered frames at −5/0/+5° head rotation → operator's eyes rule the seam. Both proofs land in the SOW ledger per §14.

## The puppet spec (tiny JSON beside the SVG)
`{ character, pose, pivot: {x,y}, headGroup, bodyGroup, plug: {shape, fill, z}, maskPolygonRef, maxRotation: 5 }` — consumed by the engine's head primitives (nod, tilt, lag-follow-through, look-at from the acting catalog). One schema, lintable, versioned with the asset.

## Scope ruling: HEAD ONLY (binding until data says otherwise)
Two-part puppet + plug = nods, shakes, tilts, follow-through lag, look-at — the dominant share of perceived aliveness, because faces are where viewers look. Arms are deferred: thin, silhouette-critical, torso-overlapping (the hard split), and already covered behaviorally by beat-gestures + emanata. A third joint is priced only against real episode demand, never against completeness.

## Consolidation wins that ride along (free once traced+split)
- The three mouth FILES become three mouth GROUPS in one file — lip-sync becomes a visibility toggle, not an asset swap; per-variant file count drops.
- Traced pupils are actual ellipses → the gaze system (look-at, saccades, eye-rolls) works on real geometry instead of overlays.
- Blink variants likewise fold in as an eyelid group where the trace separates them.

## The forward pipeline (new assets, so the retrofit is never repeated)
Future generated poses are requested as an EXPLODED SHEET where feasible — head and body generated as separate elements in the same style — traced separately, born already split. The retrofit above is for the existing 48; new assets should never need step 3.

## The spike (charter this FIRST — walking skeleton before fleet work)
One character, one pose, end-to-end: trace → annotate → split → plug → both proofs → **one nodding Rod**. That render is the spike's DoD and the whole program's go/no-go. Only after the nod is blessed does anyone price the fleet retrofit — which then proceeds opportunistically (assets rigged when touched), never as a migration campaign. Sequencing and stream assignment are Master's; the one law prices it as usual: the rig serves the daily format's co-host and the episodes' cast, which is cadence-serving work — but it queues behind anything that ships content this week.

*One line: trace for the geometry, annotate for the anatomy, boolean-cut for the split, plug the neck, prove the rest-state mechanically and the rotation by eye — and stop at the head, because the head is where the life is.*

— Sparring, 2026-07-16
