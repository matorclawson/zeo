---
sow: runtime-obstacle-geometry
n: 1
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: DESIGN-MEMO
created: '2026-08-26'
updated: '2026-08-26'
genre: sow
done_when: The shared composition implementation emits and consumes one plan-owned, runtime-normalized obstacle inventory for E04 and a semantic-only non-004 fixture, with the proof matrix below green and operator-reviewed renders.
restaufwand: 5
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
requested_by: 'ruling: RULING-381'
depends_on:
  - 'ruling: RULING-381'
  - 'ruling: RULING-382'
---

# SOW-01: Runtime obstacle inventory design for the shared LLMaLS contract

## Status and scope

**HELD — design complete; implementation belongs to the RULING-381 shared-contract stream.**
This is deliberately not an Episode 004 repair and authorizes no new physical
coordinates, prop IDs, bubble exceptions, or blink directives. It narrows the
missing runtime-geometry half of the approved all-episode contract before code
is changed.

## Grounded gap

The current shared-contract candidate has useful primitives but is not closure:

- `compositionObstacles.ts` defines provenance, time windows, rectangular
  bounds, a two-endpoint sweep helper, and final polygon-vs-rect checking
  (`ducktyper@d16a57fa:packages/core/src/compositionObstacles.ts:8-68,112-156`).
- Its renderer-local `canonicalBubbleObstacles` emits nominal full character
  boxes, code/notation rectangles, fixed edge strips, and a guessed percentage
  display rectangle (`ducktyper@d16a57fa:packages/comic-episodes/src/dispatchers/BubbleDispatcher.tsx:494-582`).
  It does not emit real furniture, resolved prop, caption, or data-surface
  geometry.
- The same dispatcher derives character boxes from placement size/anchor and
  labels them `cast-painted-hull` (`.../BubbleDispatcher.tsx:654-691`); these
  are conservative sprite rectangles, not SHA-bound painted alpha hulls.
- Props resolve a registry entry and independently build CSS position/depth/size
  transforms (`origin/main@c85f59e2:packages/comic-episodes/src/dispatchers/PropDispatcher.tsx:53-145`).
  `PropRenderer` receives `dataRegion` but exposes only a debug overlay, not a
  transformed protected display geometry (`.../packages/comic-primitives/src/PropRenderer.tsx:31-107`).
- Furniture owns six component sizes and a separate CSS grid/depth transform
  (`.../FurnitureDispatcher.tsx:39-175,204-245`), with no geometry export.
- `NarrativeStage` resolves world-prop scene elements internally then paints
  them (`.../NarrativeStage.tsx:356-389,475-485`); consumers cannot recover
  their final canvas bounds.
- Captions independently call `resolveBubbleLayout()` and `placeInfoProps()`
  against character/bubble rectangles, then retain placements in a local map
  (`.../CaptionsDispatcher.tsx:50-103`). They never append their final chrome
  bounds to the canonical inventory.

RULING-381 requires all those classes, final baked tails, and safe margins in
one coordinate-space-normalized plan-owned inventory. RULING-382 confirms this
must precede production claims and must prove E04 plus a non-004 consumer.

## Target contract and data ownership

The compiler owns **what exists**; renderer-neutral layout kernels own **where
and when it occupies space**; render components only paint already-resolved
geometry. All geometry uses one normalized composition canvas `[0,1] x [0,1]`,
then one affine conversion per output canvas. No DOM/client measurement, CSS
string parsing, filesystem order, or render-time random value is admissible.

| Producer | Immutable input identity | Emitted obstacle(s) | Owner of bounds |
| --- | --- | --- | --- |
| Cast catalog | asset SHA, pose/cel, alpha-hull metadata | `cast-painted-hull` polygon transformed by the final cast placement; optional named life-effect sweep | assets metadata + shared cast geometry kernel |
| Composition resolver | semantic intent, catalog/config versions, episode/moment identity, stable seed | environment/furniture/prop/display choices, lanes, transforms, active intervals | compiled `CompositionPlan` |
| Furniture catalog | kind/variant/size and primitive local silhouette metadata | `furniture` polygon/rect with final affine transform | furniture geometry registry, not JSX |
| Prop catalog | resolved prop asset SHA, role, local painted hull, optional data region | `prop-swept-envelope`; separately `display-surface` for data regions | prop geometry registry plus shared transform kernel |
| World-prop resolver | selected `SceneSpec` elements, SVG/viewBox metadata, animation plan | `prop-swept-envelope` for any foreground/background element that can obstruct content | `@sa/core` scene-plan adapter |
| Code/notation/layout | panel event and measured pure layout output | `code-panel` / `notation-panel` polygon or rect | existing pure panel layout kernel |
| Caption/InfoProp layout | caption text, typography metrics, placement result | `caption` chrome bounds, including location/CTA chips | shared stage-label allocator |
| Bubble layout | text metrics, placement, baked body/tail contour | `bubble-baked-contour` polygon after acceptance | bubble solver/baker |
| Surface adapter | composition format and platform safe-area policy | `frame-safe-margin` polygons | format contract |

`CompositionPlan.obstacles` is the frozen declarative source for static and
planned geometry. `obstaclesAt(plan, time)` is the sole runtime projection and
returns a typed `ObstacleInventory`. A renderer may add only a deterministic
``realized`` receipt keyed by the plan entity ID and its same transform; it may
not invent an obstacle or alter a plan choice. The plan hash includes geometry
schema, catalog metadata hashes, typography metrics version, safe-area policy,
motion-envelope algorithm version, and resolver configuration.

## Geometry model

1. Replace `ObstacleRect` as the universal shape with a discriminated geometry:
   `rect`, `polygon`, and `compound` (union of polygons), always normalized.
   Rectangles remain valid broad-phase bounds; final collision checks use the
   transformed painted hull/contour. A cast's transparent square asset box is
   never named a painted hull.
2. Store both `broadPhaseBounds` and `shape`. This keeps candidate search cheap
   while preventing a false-green where a tail hits painted art outside a
   nominal head rectangle.
3. Every entry has stable ID, provenance, `hard|soft`, active half-open interval,
   entity/asset identity, and `source: plan|realized`. Hard collisions reject;
   soft collisions rank only. No author-provided override changes hard to soft.
4. Bubbles enter the inventory only after `bakeBubble` returns the closed body +
   tail polygon. Each newly accepted bubble is verified against every active
   hard entry, then becomes a hard entry for the next stable event. Captions and
   bubbles are allocated by a single stable event ordering supplied by the plan;
   neither dispatcher re-solves the other privately.
5. Display surfaces protect their *actual readable interior*, transformed from
   the catalog local `dataRegion`, not a fixed 72%-of-canvas reservation. The
   art frame itself is a prop/furniture obstacle; the readable interior is a
   second hard obstacle when content is present or the semantic plan reserves it.

## Motion and sweep envelopes

The existing endpoint-union helper is valid only for affine linear translation
with fixed scale and rotation. It is insufficient for a hovering zeppelin,
orbital prop, entrance/exit GP path, scale change, or rotation.

The plan therefore stores a versioned `MotionEnvelopeSpec` per moving entity:

- a pure named trajectory and its stable parameters, never a component-local
  frame calculation;
- an interval `[startMs,endMs)` and local painted hull;
- deterministic extrema sampling points required by that trajectory version,
  plus analytic extrema where available; and
- a conservative union of every transformed hull at those points, expanded by
  the declared interpolation/error bound.

The envelope is emitted as `prop-swept-envelope` for the whole active interval.
At a particular frame the narrower realized hull may inform soft ranking, but a
hard bubble acceptance cannot use it to escape the plan envelope. Any new
trajectory without registered envelope semantics fails compilation for required
content and omits only optional decoration with a typed diagnostic.

## Allocation order and backward compatibility

The canonical allocator resolves static safe margins, cast/furniture/prop/world
geometry, and required display surfaces first. It then allocates code/notation
and stage labels/captions in plan-stable event order, followed by bubbles in
their activation order. Each accepted result is appended immediately; exhausted
required content fails visibly with the full conflicting IDs, while optional
decoration receives a typed omission diagnostic.

Legacy episode IR remains readable through a named `LegacyCompositionAdapter`:
it converts existing fields into semantic migration input and records
`migrationMode: legacy` in the plan. It may not send raw slot, coordinate, seed,
or registry-id values directly to any dispatcher after this boundary. New LLMaLS
fixtures use only semantic intent. The adapter is temporary, tested, and
reported as migration debt; it is not a second resolver.

## Implementation seam

1. Move pure transform and shape projection out of `PropDispatcher`,
   `FurnitureDispatcher`, `NarrativeStage`, and caption JSX into a shared
   renderer-neutral geometry package adjacent to `compositionObstacles`.
2. Extend asset/furniture/prop metadata with SHA-bound local hulls and real data
   regions. Missing required metadata fails compilation; explicit conservative
   metadata is allowed only when measured and versioned.
3. Make the semantic resolver emit all selected entities and intervals into the
   plan, including world props. Replace the local
   `canonicalBubbleObstacles()` builder with `obstaclesAt(plan, tMs)`.
4. Route caption placement and bubble baking through the same allocator and
   inventory receipt; render components receive the resolved placements only.
5. Retire the guessed display reservation only after real display-surface
   metadata is emitted and tested. Preserve existing visual behavior through
   the legacy adapter until parity evidence passes.

## Proof matrix

| Proof | Required assertion |
| --- | --- |
| Geometry unit | local hull + affine transform produces expected normalized polygon/bounds for each cast, furniture kind, prop role, and data region |
| Sweep unit | linear endpoints, hover extrema, orbital depth/scale, and entry/exit trajectories all contain every sampled realized hull; an endpoint-only false case fails |
| Inventory behavior | `obstaclesAt` emits active/inactive intervals, stable IDs/order, provenance, hard/soft behavior, and no guessed display rectangle |
| Collision behavior | baked tail/body rejects cast hull, furniture, prop envelope, display surface, caption, safe margin, code/notation, and earlier bubble collisions |
| Allocation behavior | both lateral regions occupied; caption-plus-bubble competition; optional-empty typed omission; required-empty visible failure |
| Determinism | two clean compiles of E04 and the semantic-only non-004 fixture serialize byte-identical plans/hashes and obstacle inventories |
| Compatibility | legacy E04 adapter has no direct renderer slot/coordinate/seed path; semantic fixture has no forbidden authoring fields |
| Render | full-duration E04 and non-004 contact-sheet packets show no cast/tail, prop/display, caption, or safe-margin collision; motion-frame samples include all envelope extrema |
| Gate | exact integration head passes `make verify` and the plan/obstacle behavioral gate enumerates every nonzero failure in its full log |

## Handoff

The shared-contract stream should implement this design before rendering E04.
It must not report the existing rectangular renderer-local inventory as the
RULING-381 closure. After implementation, request fresh Sparring review on the
exact SHA, then route both render packets to operator eyes/ears.
