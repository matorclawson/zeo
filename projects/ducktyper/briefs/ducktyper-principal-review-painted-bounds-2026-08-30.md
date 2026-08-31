---
brief: ducktyper-principal-review-painted-bounds
n: 01
slug: renderer-grounded-painted-bounds
project: ducktyper
genre: brief
created: '2026-08-30'
updated: '2026-08-31'
status: ESTATE-PERSUASIVE
prepared_by: 'Principal (DuckTyper) predecessor; exact runtime identity is not recorded in the supplied body'
provenance: 'Operator-added predecessor document. Body preserved verbatim; frontmatter added by the current Principal for gate conformance. This brief binds nobody by itself; RULING-400 is the binding byte-grounded reconciliation.'
---

# Principal review: renderer-grounded painted bounds, deterministic containment and closed-loop verification

**Date:** 2026-08-30  
**Authority:** Advisory Principal research. This is not a DuckTyper ruling, dependency authorization, source-change authorization, or render acceptance.  
**Evidence boundary:** I do not have access to the private DuckTyper repository. Claims about DuckTyper bytes are explicitly identified as inferences from the supplied packet.  
**Packet correction and explicit supersession:** SOW-01 §5's three-format wording is superseded. The current supplied ground, SOW-03 §8, requires five delivery profiles over **four** geometries: 9:16, 16:9, 4:5, and 1:1. LinkedIn 4:5 remains in scope unless the Operator issues a later ruling that removes it.  
**Canonical host:** The Operator has centralized rendering and operations on the macOS desktop **`matormini`**. Canonical baselines bind to the exact renderer-tuple digest produced there; other desktops SSH to `matormini` and do not constitute separate render tuples.  
**Revision status:** Version 4, mint-ready. This version supersedes Principal memorandum v3, incorporates the Steward's final probe-geometry correction, and is cleared for Sparring reconciliation. The architecture is settled; the remaining qualifications below constrain proof and implementation, not direction.

## 1. Executive recommendation

Pause A4 permanently in its current architectural form. Do not generate its manifest and do not continue expanding its regex/XML/path/filter evaluator.

Adopt a hybrid architecture with three explicit layers and an independent verification loop:

1. **Production Chromium/Remotion raster qualification** is the authoritative oracle for the quantized pixels DuckTyper actually emits. Render the real prop component and its real ancestor paint context on a transparent, padded diagnostic surface through the same pinned Remotion browser path, decode lossless RGBA, and derive quantized painted support from alpha. Use paired production-context renders as an A/A validation of the isolation harness.
2. **A compact renderer-derived support shape**—a convex support polygon or hull, with an AABB as a stored diagnostic—is cached by the complete effective-prop and paint-context signature when reuse has been earned. A hull gives tighter transformed bounds than transforming the four corners of a local AABB, while retaining standard affine mathematics.
3. **A small deterministic containment solver** projects that support shape through the declared coordinate transforms, intersects the applicable physical/platform/editorial constraints, and computes the minimum lawful translation without drawing new random numbers. General affine placement is a two-variable convex feasibility problem; axis-aligned placement reduces to projecting zero onto a translation interval.

After correction, run a **production-context raster verification** over the already-materialized scene. That verifier must not consume the runtime manifest as its truth source. It must render the actual corrected paint through Chromium and independently test the resulting support against the applicable hard rectangles. This closes the loop mechanically: the model proposes, the renderer verifies, and neither can bless itself.

The important qualification is that a local support shape may be reused only when the paint is **affine-covariant over a declared transform domain**. Screen-space or differently nested blur, filter regions, masks/clips, viewport-relative CSS, non-scaling strokes, raster images, font substitution, backdrop interaction and other context-sensitive effects can invalidate the “measure once, transform forever” assumption. Those cases must either include the relevant context in the cache key or be measured in the complete effective production context. Unknown classification fails closed.

The Steward’s proposed two-scale relation `extent(s)=a·s+b` is adopted only as a **falsifiable optimization experiment**. Two fitted samples plus one interpolation sample cannot prove that decomposition under anisotropic scale, rotation, filter clipping, masking, raster quantization or renderer-specific piecewise blur behavior. Passing the experiment may promote a case inside the tested domain; it does not establish a universal graphics law.

Use `getBBox()`, `getBoundingClientRect()`, computed transform matrices, canonical DOM hashes, and resvg only as diagnostics and differential witnesses. None is the final oracle for Chromium-painted ink. SVG defines object, stroke, and decorated boxes, but those boxes are geometric constructs and explicitly ignore properties such as opacity; the ordinary bounding-box result is also not a filter/mask-aware painted-pixel bound. [SVG 2 bounding boxes](https://www.w3.org/TR/SVG2/coords.html#BoundingBoxes)

The smallest lawful next step is not a full baseline. It is a falsifiable prototype using existing Remotion/Chromium and Sharp facilities, with no new dependency: historical WallPanel, blurred WallPanel, pivoted curved path with stroke, asymmetric reflected prop, contact shadow, and full-stage bleed, followed by targeted scale, isolation, format and timing experiments. If the isolation harness cannot reproduce production-context bounds within the measured quantization/repeatability envelope, abandon local-envelope reuse for the affected class and use full-context raster preflight.

**Confidence:** High that A4 should not become an SVG engine and that production rasterization is the correct qualification oracle. Medium-high that cached local support shapes plus affine runtime placement will cover most props. Medium on the exact cache partition and cadence until the prototype measures real performance and identifies context-sensitive renderers.

## 2. Restatement and corrections to the problem

DuckTyper has two different problems that must not be collapsed:

- **Measurement:** identify the finite set of output pixels with non-zero quantized contribution in the pinned production renderer, plus a declared numerical safety margin.
- **Policy/placement:** decide which rectangle each class of content must respect, then find a deterministic permitted correction or fail with a no-solution diagnosis.

The present incident is a failure of both instrumentation and modeling. A nominal local rectangle was not the rendered extent after nested SVG/stage transformations. The replacement test then attempted to duplicate renderer semantics, so each discovered omission—relative paths, Bézier extrema, strokes, caps, joins, blur, filter regions, clips, masks, producer provenance—expanded the implementation and the proof obligation together.

Six premises require correction:

1. **“Painted bounds” is not a single standards-defined box.** SVG object/stroke/decorated boxes, CSS layout boxes, filter regions, raster alpha support, and perceptual visibility are different objects.
2. **A Gaussian has infinite mathematical support.** A finite blur bound is therefore necessarily an implementation/output-format fact or a product threshold, not pure geometry. CSS/SVG filter effects operate on an intermediate image buffer, and drop shadow is defined from a blurred and offset alpha mask. [Filter Effects Level 1](https://www.w3.org/TR/filter-effects-1/)
3. **A local painted AABB is not always affine-separable.** Even when it is, transforming the four corners of that AABB is conservative but can be unnecessarily loose after rotation or shear. A convex hull of the raster support is the smallest simple representation whose extrema under any affine map can be computed by linear support queries.
4. **Filter-local does not mean device-constant.** Filter operations are defined in the filtered element’s local coordinate system, but later ancestor transforms still map that result into the viewport. Whether an effect behaves as transform-scaled, device-space padding, or something more complex depends on its exact tree position and renderer behavior. [Filter Effects Level 1](https://www.w3.org/TR/filter-effects-1/) [CSS Transforms Level 1](https://www.w3.org/TR/css-transforms-1/)
5. **Repeat rendering is not A/A validation of an isolation harness.** Repeats establish determinism. Validating isolation requires comparison with the same prop in the real production composition, using one already-materialized scene specification.
6. **A real-size output canvas cannot reveal all off-canvas paint.** It may show violation of an inset editorial/UI rectangle, but it cannot measure pixels clipped outside the physical frame; a fully offscreen prop may contribute no observed alpha at all. The default physical-edge observation is therefore a gap-free set of diagonal translated fixed-size probes covering the complete dilated rectangle, subject to a proved transform-wrapper invariant. An oversized embedded viewport is permitted only after its production matrices and viewport-dependent inputs are shown unchanged.

The desired property should be named precisely:

> For a pinned renderer tuple and a declared alpha policy, the quantized support of every `contain` prop, after all production-effective paint and coordinate transforms, must lie inside the intersection of its declared hard constraint rectangles, with a declared device-pixel safety margin. If no permitted translation exists, generation fails closed before the expensive production render.

This is a computational gate, not perceptual acceptance.

## 3. Relevant established methods

### 3.1 Homogeneous affine transforms

**Established fact.** CSS and SVG transformations compose as matrices; translation is represented in homogeneous coordinates. Applying an affine transform to a point is standard matrix multiplication. [CSS Transforms Level 1](https://www.w3.org/TR/css-transforms-1/)

For a local point `p = (x, y, 1)`, viewport point `q = M p`. For a support polygon `H`, viewport extrema are:

```text
xmin = min_{p in H} (row_x(M) · p)
xmax = max_{p in H} (row_x(M) · p)
ymin = min_{p in H} (row_y(M) · p)
ymax = max_{p in H} (row_y(M) · p)
```

Only hull vertices need be tested because affine-coordinate extrema are linear functionals.

**Application:** Direct. DuckTyper should own this small matrix/projection layer.

### 3.2 Geometric, stroke, decorated, and clipped SVG boxes

**Established fact.** SVG 2 distinguishes object, stroke, and decorated bounding boxes. Curved-shape bounds must use extrema on the curve rather than arbitrary control points. The specification’s box calculation can include fill, stroke, markers, and clipping, but the normal object/stroke/decorated definitions are geometric and do not model all painted effects. Opacity, visibility, fill opacity, stroke dashes, and related properties do not affect the defined box. [SVG 2 §8.10](https://www.w3.org/TR/SVG2/coords.html#BoundingBoxes)

**Failure boundary:** A standards-correct SVG box still is not “all pixels Chromium emits after filters, masks, compositing, and rasterization.” `getBBox()` is therefore useful to localize whether an error begins in geometry or later paint stages, not as the final oracle.

### 3.3 Browser layout rectangles

**Established fact.** `getBoundingClientRect()` reports an element’s CSS border box relative to the viewport. It is fundamentally a layout/client-rectangle API. [MDN: `getBoundingClientRect()`](https://developer.mozilla.org/en-US/docs/Web/API/Element/getBoundingClientRect)

**Failure boundary:** It does not promise the tight support of SVG filters, blur tails, shadows, masks, or antialiased output. It may include layout space that paints no pixels and omit paint overflow. Use it only as a diagnostic alongside computed style and screen CTM.

### 3.4 Filter buffers, blur, shadow, clipping, and masking

**Established fact.** Filter effects conceptually render an element and descendants into a buffer and process that buffer before compositing. SVG filter and primitive units may be tied to `objectBoundingBox`, and filter regions can clip the result. [Filter Effects Level 1](https://www.w3.org/TR/filter-effects-1/) [SVG object-bounding-box units](https://www.w3.org/TR/SVG2/coords.html#ObjectBoundingBoxUnits)

**Established fact.** Clipping defines a visible region outside of which content is not rendered; masking alters the buffer’s alpha or luminance before compositing. [CSS Masking Level 1](https://www.w3.org/TR/css-masking-1/)

**Engineering inference:** A fixed `blur × 3` rule is not a renderer proof. It can be a deliberately chosen perceptual cutoff only if named as product policy and verified against the pinned output. It must not be presented as exact support.

### 3.5 Raster alpha support

**Established fact.** In compositing, alpha zero means no coverage/contribution and alpha one means fully opaque; partial alpha represents partial contribution. [Compositing and Blending Level 1](https://www.w3.org/TR/compositing-1/)

For an 8-bit RGBA PNG, define two measured boxes:

- `supportBox`: every pixel with decoded alpha `>= 1` (at least `1/255`);
- `materialBox(τ)`: every pixel with alpha `>= τ`, where `τ` is a documented perceptual diagnostic threshold.

**Product-policy choice:** Hard physical containment should use `supportBox`, dilated by a small declared device-pixel margin. `materialBox` may improve diagnostics but must not excuse non-zero output outside a hard physical boundary.

**Failure boundary:** Alpha scanning an isolated prop does not capture backdrop-dependent effects or an incorrectly reproduced ancestor context. That is why paired full-context renders are required.

### 3.6 Mature renderer and collision precedents

Skia exposes tight path-curve bounds but warns that those bounds may still differ from the area affected when the path is drawn—exactly the geometry/paint distinction at issue here. [Skia `SkPath::computeTightBounds`](https://api.skia.org/classSkPath.html)

Game/physics systems use AABBs as efficient broad-phase proxies and more exact shapes for narrower tests rather than claiming that an AABB is the rendered object. [Box2D spatial queries](https://box2d.org/documentation/md_simulation.html#autotoc_md87)

resvg/usvg is a mature static-SVG renderer with a large raster regression suite and separate parsing/rendering layers. It is a credible differential oracle, but it does not share Chromium’s CSS/layout/paint implementation and cannot be canonical for a Chromium product without measured parity. [resvg](https://github.com/linebender/resvg)

## 4. Evaluation of the current DuckTyper approach

### Sound and worth preserving

INFERENCE FROM SUPPLIED BYTES:

- The historical WallPanel arithmetic and rejected render are valid RED evidence.
- The 40-kind census, explicit finite variant domains, outer-context dimensions, producer-family concern, and contain/bleed distinction are the correct kinds of coverage obligations.
- Tint-ID canonicalization and hostile-environment/order-reversal metamorphics are useful determinism checks.
- Separating immutable qualification evidence from a later runtime resolver is sound.
- Refusing to generate the manifest while the instrument is invalid is correct.

### Fragile or overfit

INFERENCE FROM SUPPLIED BYTES:

- Regex XML parsing is not a lawful SVG/XML parser.
- Alternating path numbers into x/y lists does not implement path semantics.
- Element/attribute allowlists, handwritten transform parsing, stroke inflation, blur constants, and hardcoded producer maps create a second renderer whose omissions are invisible until a new fixture exposes them.
- A manually maintained producer-to-case map cannot prove completeness against future producer changes.
- DOM hashes detect markup drift but do not establish painted equality.
- Putting metamorphic proof behind a missing-manifest failure allows early abort to conceal unexecuted obligations.

### Disposition

Retire the A4 evaluator as an oracle. Preserve:

- the historical WallPanel RED;
- synthetic adversarial SVG fixtures that demonstrated translation, scale, reflection, pivot rotation, relative paths, stroke, blur, unknown vocabulary, and producer-drift failures;
- canonical DOM hashing as a secondary drift signal; and
- any pure matrix/containment tests that are renderer-independent.

Delete or supersede the regex parser, manual path bounds, attribute vocabulary, blur expansion, filter pretense, and handwritten numeric baseline generator. Do not retain a “narrow subset” unless the subset is represented by typed production primitives whose semantics are exhaustively closed; SVG markup itself is not such a subset.

## 5. Recommended architecture

### 5.1 Coordinate and evidence model

Every measurement receipt should name these coordinate spaces explicitly:

1. `propLocal` — component-local logical coordinates.
2. `propPaintContext` — after internal/nested SVG/CSS transforms and effects.
3. `stage` — DuckTyper stage/viewBox coordinates.
4. `physicalViewport` — encoded frame pixels.
5. `deliverySafe` — platform-specific UI-safe rectangle in normalized viewport coordinates.
6. `editorialSafe` — DuckTyper’s editorial rectangle.

Store matrices with source and destination labels, never as an untyped array.

### 5.2 Effective case key

The cache key must hash canonical serialized values for:

- renderer source/tree identity;
- prop kind and every effective branch property;
- brand descriptor and referenced asset/font digests;
- complete ancestor paint context: depth, scale, rotation, reflection, transform origin, opacity, blur, filter, mask, clip, shadow, tint;
- logical viewport and stage/viewBox/preserveAspectRatio policy where context-sensitive;
- frame/time or declared temporal envelope;
- Chromium/Remotion/Node/OS/render-backend/device-scale tuple;
- raster scale, color-space choice, alpha policy, and harness version.

Unknown or unhashable paint input is a refusal, not a cache miss silently treated as safe.

### 5.3 Three reuse classes

| Class | Definition | Stored/used result |
|---|---|---|
| `affine-local` | All relevant paint occurs before a known affine transform; no viewport/screen-dependent effect | High-resolution local support hull + AABB, transformed at runtime |
| `parametric-qualified` | Geometry/effects depend on a bounded declared parameter domain | Hulls for discrete/boundary cases or a separately proved conservative formula; unknown values refuse |
| `context-raster` | Screen-space filters, viewport units, non-scaling strokes, backdrop dependence, unresolved temporal paint, or failed separability | Raster-measure the full effective context during preflight; cache only by the complete context key |

The default for a new prop or effect is `context-raster` until evidence promotes it.

#### Optional measured promotion: the two-scale experiment

For a candidate `affine-local` or `parametric-qualified` case, the implementation may measure prop-scale values `s=1` and `s=2`, fit a per-edge relation `e(s)=a·s+b`, and test it at `s=1.5`. This is useful evidence, especially for discovering a mixture of transform-scaled geometry and post-transform padding. It is not sufficient on its own for promotion.

Promotion additionally requires:

- the actual effect/transform ordering to be recorded;
- isolated support to agree with paired production-context evidence;
- anisotropic scale and any permitted rotation/reflection to be exercised;
- filter-region, mask, clip, shadow and non-scaling-stroke branches to be included where applicable;
- residuals to stay inside the measured renderer error envelope throughout the declared scale interval; and
- extrapolation outside that interval to refuse or trigger context measurement.

If the relation is piecewise, directional, transform-order-dependent, or unstable, keep the case `context-raster`. Do not force a larger tolerance to preserve the model.

### 5.4 Raster qualification harness

Use the existing Remotion server-side still path because `renderStill()` renders a real composition through Chrome/Chromium and accepts an explicit browser executable. [Remotion `renderStill()`](https://www.remotion.dev/docs/renderer/render-still)

The harness must:

1. Invoke the real production prop component and real ancestor wrappers; no copied SVG markup.
2. Freeze the exact frame/time, input props, fonts, assets, environment, browser executable, Chrome mode, graphics backend, device scale, and color scheme.
3. Use lossless PNG with a transparent root.
4. Keep the production composition at exactly logical `W × H`. For physical-edge observation, use four **diagonal** translated probes that shift the wrapper immediately inside the fixed-size root by `(+p,+p)`, `(-p,+p)`, `(+p,-p)`, and `(-p,-p)`, then map detected support back by the inverse translation. The corresponding observed logical windows are:

   | Probe | Observed logical region |
   |---|---|
   | `(+p,+p)` | `x ∈ [-p,W-p]`, `y ∈ [-p,H-p]` |
   | `(-p,+p)` | `x ∈ [p,W+p]`, `y ∈ [-p,H-p]` |
   | `(+p,-p)` | `x ∈ [-p,W-p]`, `y ∈ [p,H+p]` |
   | `(-p,-p)` | `x ∈ [p,W+p]`, `y ∈ [p,H+p]` |

   Their union is the full dilated rectangle `[-p,W+p] × [-p,H+p]`, including all four corner quadrants, provided `p ≤ min(W,H)/2`. Four axial probes are insufficient because they leave the corner quadrants unobserved. The probe wrapper must be pre-existing or must first pass E3: adding a CSS transform can establish a containing block and stacking context for descendants and therefore is not universally layout-neutral. [CSS Transforms Level 1](https://www.w3.org/TR/css-transforms-1/#transform-rendering)
5. Use adaptive probe distance. Begin at a bounded `p`, inverse-map the four observations, and scan the complete outer ring of their union. Accept a four-probe step only when its current `p ≤ min(W,H)/2` and the union remains gap-free. If the next doubling would exceed that limit, or an alpha-zero outer guard requires a larger reach, add enough intermediate translated windows to tile the full dilated rectangle without gaps, or refuse at the resource/coverage cap; never let doubling silently create an unobserved central band. Edge contact or incomplete coverage is a refusal, not a bound. A coarse `scale(k<1)` fully-offscreen screen may detect gross absence, but it is diagnostic only because it changes raster resolution and transforms. A `3σ` or renderer-internal blur estimate may likewise be logged only as a sanity diagnostic.
6. Decode through the already-used Sharp raw-RGBA path. Sharp supports raw output and explicit alpha-channel handling. [Sharp raw output](https://sharp.pixelplumbing.com/api-output/) [Sharp alpha channels](https://sharp.pixelplumbing.com/api-channel/)
7. Compute `supportBox` at alpha `>=1/255`, a versioned `materialBox` (initial diagnostic candidate alpha `>=128/255`), occupied-pixel count, edge guard, and a convex hull of occupied pixel cells. Construct the hull over the **four corners of every occupied pixel cell**—equivalently, hull the centers and dilate by `0.5px` in `L∞`—not over centers alone. Normalize hull coordinates to logical units while retaining raster scale. Only `supportBox` is eligible for hard containment unless the Operator later adopts a different explicit ink policy.
8. Emit diagnostic DOM bbox/client rect/screen CTM/computed-style data, but never substitute these for raster support.
9. Hash decoded pixels, canonical inputs, and the complete receipt.

For batch speed, an atlas may render isolated cases in padded cells in one browser/composition invocation. Atlas cells **must not** use `contain: paint`, `contain: content`, `contain: strict`, `overflow: clip/hidden`, or another property that clips descendant overflow. CSS Paint Containment expressly clips ink and scrollable overflow to the containment box. At most `contain: layout style` may be used, and only after equivalence testing. Cell independence comes from spacing, an alpha-zero guard band, unique `<defs>`/filter/mask/clip IDs, and single-case-versus-atlas equality—not from paint containment. [CSS Containment Level 2 §3.4](https://www.w3.org/TR/css-contain-2/#containment-paint)

### 5.5 A/A validation against production

The isolation harness is not trusted merely because it uses Chromium. Validate it by two independent observations for each prototype case:

1. **Isolated transparent observation:** diagnostic surface alpha support.
2. **Paired production-context observation:** render the same deterministic scene twice at the same frame and already-materialized scene spec—once with the target prop and once with only that target’s paint disabled. Prefer `visibility: hidden` on the target paint root, not `display: none`, because SVG bounding-box calculation ignores visibility while a non-rendered child ceases to contribute to ancestor bounding boxes. This better preserves `objectBoundingBox`-unit resources, but it is still an empirical harness invariant: record and compare ancestor bboxes, filter/mask/clip regions, CTMs, and computed styles across the pair. If they change, the paired disable is invalid for that case. Scan the decoded RGBA difference. No RNG or generation step may be rerun between the pair. [SVG 2 §8.10](https://svgwg.org/svg2-draft/coords.html#BoundingBoxes)

Compare the projected isolated support with the paired production delta. Also compare computed screen transformation matrices. If either differs by more than the declared quantization envelope, the case is not `affine-local`; it becomes `context-raster` or the harness is rejected.

Backdrop filters, blend modes, and interactions with other layers are specifically expected to challenge isolation. The paired delta is authoritative for those cases.

Three same-process renders, fresh-process repeats, and case-order reversal are **determinism tests**, not substitutes for this A/A comparison. If a second render host is later authorized, its results are differential evidence until that tuple is separately qualified; current desktops instead render through SSH on `matormini`.

### 5.6 Closed-loop scene verification

After runtime correction, verify the already-materialized scene through a renderer path independent of the manifest values used by the projector.

The verifier must not merely scan a single combined world-prop alpha layer on the physical-size canvas:

- the physical canvas clips unknown off-canvas extent;
- a completely offscreen prop could disappear and falsely pass;
- combined alpha cannot identify the offending prop; and
- deliberate bleed would contaminate a contain-only verdict.

Instead, use policy-attributed passes. Acceptable implementations include per-prop paired renders and separate `contain` and `bleed-cover` diagnostic layers with identity/occupancy assertions. For physical-edge cases, the default is the diagonal translated fixed-size probe set from §5.4. The inverse-mapped probe union must cover the entire dilated rectangle `[-p,W+p] × [-p,H+p]`, corners included; no clean guard verdict is valid over a region with gaps. Embedding the logical viewport in a larger composition is allowed only where E3/E4 prove that `useVideoConfig()`, `vw`/`vh`, percentage resolution, `preserveAspectRatio`, CTMs, and effective paint are unchanged. The verifier reports the offending stable prop identity and effective context; any probe guard contact, coverage gap, or absent expected identity refuses conservatively.

### 5.7 Support representation

Store both:

- a normalized AABB for simple diagnostics and fast early rejection; and
- a convex hull over all four corners of every occupied raster pixel cell for tight, conservative affine projection.

Why a hull: transforming a local AABB’s four corners encloses the transformed support but can be much larger than it after rotation. The convex hull preserves exactly the extrema needed under any later affine transform, subject to raster quantization. Hull construction is deterministic (`O(n log n)` monotone chain; lexicographic point ordering) and the resulting vertex list is normally small.

Dilate the projected result by an error budget before containment:

```text
epsilon_px = raster_quantization + measured_repeatability + projection_rounding + policy_margin
```

Each term must be recorded. Do not hide them in one unexplained constant. When converting to integer device coordinates, support minima round down and support maxima round up. Safe-rectangle minima round up and safe-rectangle maxima round down. Support therefore rounds outward; permitted space rounds inward.

### 5.8 Deterministic minimum translation

For an axis-aligned projected envelope `E=[ex0,ex1]×[ey0,ey1]` and safe rectangle `S=[sx0,sx1]×[sy0,sy1]`, feasible viewport translations satisfy:

```text
dx ∈ [sx0 - ex0, sx1 - ex1]
dy ∈ [sy0 - ey0, sy1 - ey1]
```

If an interval is empty, the prop is larger than the safe extent on that axis: no translation solution exists. Otherwise the minimum absolute movement is the projection of zero onto the interval:

```text
project0([L,U]) = 0 if L ≤ 0 ≤ U; L if 0 < L; U if U < 0
```

If corrections are expressed in pre-projection world coordinates `t=(tx,ty)` and the stage linear map is `A`, viewport shift is `A t`. Containment becomes four linear inequalities. Intersect them with permitted-axis/movement limits and choose the point in the feasible convex polygon nearest the origin under a declared norm. A deterministic two-dimensional active-set enumeration is sufficient; no general optimization dependency is needed. Tie-break lexicographically (`|movement|`, then y, then x, or another recorded policy).

Never redraw or mutate the seed. Correction is a pure function of the already-produced scene spec.

For `affine-local` cases, translation equivariance is part of the classification proof. A `context-raster` prop may change paint when moved—for example, if depth blur depends on `y`, a contact shadow depends on floor distance, or scale depends on position. Such a case must run a bounded deterministic loop over the same materialized scene:

1. measure the complete-context support;
2. solve and apply the minimum permitted correction;
3. remeasure the corrected context; and
4. stop when verified, or repeat up to a declared `maxCorrectionIterations` recorded in the receipt.

The loop consumes no RNG. Exceeding the cap refuses as `CORRECTION_NON_CONVERGENT`. After any correction, run the existing collision/floor invariants. A newly induced violation refuses as `CORRECTION_INDUCES_COLLISION`; it is never silently handed to an order-dependent global re-solver.

Constricting a random draw’s domain to the feasible interval is mathematically attractive and can preserve draw count, but it changes seeded layouts and potentially collision distributions across all scenes and profiles. It is deferred as a separately authorized generator redesign. The first implementation uses minimum post-generation correction so every already-safe placement remains unchanged; fixed elements and pins require post-generation handling in any case.

### 5.9 Safe-area and bleed policy

Do not encode one Boolean `contain`. Use explicit constraints:

```text
paintPolicy:
  mode: contain | bleed-cover | unrestricted-atmosphere
  hardInside: [physical, platform?, editorial?]
  mustCover: [physical?]
  allowedAxes: [x, y]
  maxCorrection: optional normalized distance
```

- `physical` is always a hard boundary for ordinary foreground `contain` props.
- Platform UI and editorial rectangles are policy constraints, not properties of aspect ratio. They belong to the delivery profile.
- Two deliveries can share 1080×1920 geometry while having different UI-safe rectangles.
- Background bleed should generally have a **coverage** obligation (cover the physical viewport, perhaps with overscan), not be exempt from all geometry checks.
- Unknown policy or a contradictory constraint fails closed.

When all three are hard, the target is `physical ∩ platform ∩ editorial`, not merely `platform ∩ editorial`. A delivery profile may declare platform or editorial guidance advisory for a particular prop class, but that is explicit Operator/product policy rather than an aspect-ratio inference.

### 5.10 No-solution behavior

Return a stable structured refusal, never clamp to an arbitrary edge:

```text
PAINT_CONTAINMENT_NO_SOLUTION
caseKey, propKind, effectiveProps, profile, frame,
measuredHull/AABB, safeRect, violatedEdges,
oversizeBy, allowedAxes, candidateInterval,
rendererReceipt, diagnosticArtifactPaths
```

Distinct subreasons should cover oversize, forbidden correction axis, max-correction exceeded, unresolved context, edge-touch/insufficient diagnostic extent, temporal envelope unknown, oracle disagreement, `CORRECTION_NON_CONVERGENT`, and `CORRECTION_INDUCES_COLLISION`.

### 5.11 Temporal behavior

The packet is underspecified about prop animation. A still-frame oracle cannot certify a moving prop for a video.

Every prop must therefore declare one of:

- `staticPaint` — qualification at its fixed frame-independent state;
- `finiteKeyframes` — union of proved extrema/keyframes;
- `analyticAffineMotion` — local hull plus a conservative swept affine envelope;
- `contextAnimated` — raster qualification across every frame or an independently proved adaptive sampling bound.

Unknown animation semantics fail closed. Sampling only endpoints is not valid for rotation, easing overshoot, spring motion, path motion, or animated filters.

Adaptive temporal qualification is lawful only with a **certified** bound. If an animation parameter satisfies `|dθ/dt| ≤ Vθ` and each support edge is Lipschitz in that parameter with a proved constant `L`, then time samples no farther than `Δt` apart may be conservatively dilated by `L·Vθ·Δt/2` per edge. Equivalently, samples spaced by `Δθ` in parameter space use `L·Δθ/2`. The dilation is recorded in `epsilon_px`. A few raster samples may estimate or falsify `L`; they cannot prove a global bound. The bound must come from declared animation/effect semantics or another certified conservative analysis. Where no such proof exists, render every relevant frame.

### 5.12 Producer completeness

Replace handwritten family-to-case assertions with several independent mechanisms whose limits are explicit:

1. **Typed production contract:** every producer family and post-generation mutation crosses a registered construction boundary that names its finite branches, continuous parameter domains and context effects.
2. **Exhaustive finite coverage:** enums, booleans, counts and branch combinations are covered from the declared contract, with mutation tests that remove one mapping or branch.
3. **Continuous-domain obligations:** boundaries, discontinuities and algebraic invariants are declared and property-tested. Low-discrepancy or random sampling may falsify the contract but cannot prove completeness.
4. **Runtime observed census:** exercise every scene type, strategy, delivery profile and a substantial deterministic seed corpus; every emitted effective tuple must match a declared covered domain.
5. **Symbol-resolved source census:** retain an AST/call-graph signal that the named producer symbols and mutation path still exist and reach the registration boundary.

The governing claim is **contract plus observed coverage**, not “N seeds proved the domain.” An emitted tuple outside the declared contract fails closed and identifies its producer and effective properties.

## 6. Option matrix

| Option | Fidelity to shipped Chromium | Determinism | Performance | Portability | Implementation cost | Principal failure mode | Disposition |
|---|---:|---:|---:|---:|---:|---|---|
| Handwritten analytic SVG parser | Low until it becomes a browser | High only for implemented subset | Fast | High | Unbounded | False green on omitted semantics | Reject as oracle |
| `getBBox()` / client rect | Medium for geometry/layout; low for final paint | High in pinned browser | Very fast | Browser-dependent | Low | Confuses geometric/layout boxes with filtered raster ink | Diagnostics only |
| Production Chromium alpha oracle | Highest for isolated shipped paint | Environment-sensitive but pin-able | Slower | Same as production | Moderate | Isolation-context mismatch; raster threshold/padding errors | Canonical qualification oracle |
| Full-context paired Chromium delta | Highest including interactions | Environment-sensitive but pin-able | Slowest | Same as production | Moderate-high | Difference contamination; expensive matrix | A/A validation and context-raster cases |
| resvg/usvg raster | High for supported static SVG, not browser CSS/layout | Strong in a pinned binary | Fast | Good; native/WASM variants | Low-moderate because already present | Renderer divergence incorrectly treated as product truth | Differential oracle only |
| Hybrid raster qualification + affine solver | High with explicit reuse classes | High under receipt contract | Fast runtime; bounded gates | Same as production oracle | Moderate | Misclassifying context-sensitive paint as affine-local | Adopt |

If benchmarks show Chromium atlas qualification is too slow, first reduce browser launches through batching and content-addressed caching. Do not fall back to A4. The next fallback is resvg as a fast **screening** layer followed by Chromium for changed/disagreeing cases, while Chromium remains authoritative.

## 7. Four-geometry and delivery-profile contract

The current contract is:

| Delivery | Master geometry | Required profile identity |
|---|---:|---|
| YouTube vertical/Shorts | 1080×1920 | `youtube-vertical` |
| Instagram Reels | 1080×1920 | `instagram-reels` |
| YouTube horizontal | 1920×1080 | `youtube-horizontal` |
| LinkedIn feed | 1080×1350 | `linkedin-4x5` |
| Square social | 1080×1080 | `square-social` |

Safe rectangles should be normalized fractions/rational coordinates of the logical viewport, then resolved by shrinking the permitted interval: ceil each minimum and floor each maximum. Measured support resolves in the opposite direction: floor each minimum and ceil each maximum. Physical geometry and delivery policy remain separate objects.

Qualification must include at least two resolutions per aspect ratio. The second should not always be an integer multiple; include odd/fractional projection conditions. A suitable test set is the canonical masters plus deliberately awkward logical sizes preserving aspect ratio exactly where rationally possible.

Two different scale experiments must remain distinct:

- **Prop scale:** change the prop’s production transform while holding logical viewport and output raster scale fixed. This is the experiment relevant to local-support reuse and the optional `a·s+b` model.
- **Output scale:** increase raster/output resolution while preserving the same logical composition. This is the experiment relevant to resolution convergence and antialias quantization.

Required output-scale metamorphic:

1. Preserve one logical scene, all effective props and all logical paint parameters.
2. Render at output scale `k` under the same pinned renderer tuple.
3. Normalize hulls back by `k`.
4. Require Hausdorff/AABB-edge convergence within a bound derived from output-pixel quantization plus the recorded repeatability envelope.

Do **not** expect bit-identical normalized alpha support: antialias quantization makes that false. Do not transfer this relation unmodified to prop-scale changes, because CSS-length effects may respond differently depending on their position in the transform tree. The invariant is bounded geometric convergence for output scaling and separately measured behavior for prop scaling.

## 8. Determinism, cadence, and baseline governance

### Determinism receipt

Record:

- source/tree and lockfile digest;
- Node, Remotion, Chromium revision/executable digest, Playwright if used, Sharp/libvips;
- OS/architecture, headless mode, graphics backend, device scale, color profile;
- font and asset digests;
- environment allowlist and locale/timezone;
- logical viewport, delivery profile, frame/time, raster scale;
- case key, canonical effective props, matrices;
- alpha thresholds, padding iterations, guard status, error budget;
- decoded-pixel hash, support hull/AABB, DOM hash and diagnostics;
- command, exit status, and log digest.

Playwright explicitly warns that browser screenshots can vary with OS, versions, settings, hardware, power source, and headless mode. Canonical baselines must therefore be generated and checked on **`matormini`** under an exact tuple digest covering host identity, macOS/build and architecture, browser executable/revision, Remotion/Node/Sharp/libvips versions, GL/backend, DPR, color profile, and fonts/assets. Other desktops SSH to `matormini`; they do not produce a competing local baseline. The production preflight runs on `matormini` with the render it guards. Moving canonical rendering to another host or changing any tuple component requires requalification and a reviewed baseline migration. [Playwright visual comparisons](https://playwright.dev/docs/test-snapshots)

### Metamorphic obligations

- three identical repeats in one process and three fresh-process repeats;
- case-order reversal and atlas-cell permutation;
- single-case versus atlas equality within the envelope;
- hostile brand/environment variables;
- integer-device-pixel translation equivariance for `affine-local` cases; bounded quantization evidence for fractional shifts; remeasurement for `context-raster` cases;
- reflection twice returns the original normalized support;
- inverse affine round-trip within numerical tolerance;
- two resolutions per aspect ratio plus awkward fractional/odd projection;
- production-pair versus isolated projection;
- diagonal-probe distance doubling produces the same inverse-mapped inner support after normalization while the probe union remains gap-free;
- unknown kind/property/context/policy refuses.

Within one exact tuple, decoded-pixel equality is the target and any instability is a harness defect until explained. Across tuples, do not constitutionalize an assumed one-pixel tolerance: measure the actual bound distribution, keep environment-specific receipts/baselines where necessary, and refuse to merge their evidence silently.

Run independent tests even if the manifest is absent; no early failure may conceal a required metamorphic.

### Cadence tiers

| Tier | Work |
|---|---|
| Every unit test | Pure matrices, hull projection, solver/refusals, profile composition, registry/schema, historical RED arithmetic; no browser |
| Changed-prop test | Single-case Chromium prototype cases and exact affected cache keys |
| Pre-push | Batched Chromium atlas for changed renderer/producer/profile surfaces; policy and producer completeness; paired A/A sentinel cases; performance budget |
| Baseline regeneration | Full case/context/profile matrix, repeats/order/environment/resolution metamorphics, optional resvg differential, human review artifacts; separate change from consumer implementation |
| Production preflight | Materialize the actual scene spec once; resolve/cache all effective prop contexts; apply pure corrections; run policy-attributed renderer verification; fail before full media render |
| Production render | Edge/containment diagnostics at every relevant frame or against a proved temporal envelope; final operator eyes/ears remains required |
| Periodic qualification | Full matrix on `matormini`; dependency/browser/OS upgrade rehearsal; optional remote differential tuples only if a second render host is later authorized |

The exact pre-push set is benchmark-gated. A target such as “one browser launch and one atlas” is an architecture, not a promised duration. Measure before setting the budget.

Baseline regeneration must occur in a dedicated reviewed change. It must show old/new hulls, edge deltas, pixel-diff thumbnails, changed renderer inputs, and the reason for each acceptance. A command that updates expected values must never also mark them accepted.

## 9. Smallest falsifiable prototype

The prototype is one bounded investigation, not authorization to generate the baseline or implement checkpoint B. Every experiment emits a receipt containing command, exact source/tree, `matormini` renderer-tuple digest, decoded-pixel hash, bounds/hull JSON, matrices, probe-distance history, exit status and log digest.

### Core production cases

1. Historical overflowing `WallPanel variant=clock` at the exact supplied values.
2. The same WallPanel with its real ancestor blur placement.
3. A pivot-rotated quadratic/cubic path with nontrivial stroke, cap and join.
4. An asymmetric prop under reflection, uniform scale and anisotropic scale.
5. A contact shadow with its production filter/compositing context.
6. A full-stage intentional bleed element.

### Experiments

#### E1 — controlled-tuple determinism

Render the clock three times in one browser process and three fresh processes on `matormini`. Exact decoded-pixel equality is the target inside the same tuple. Record the complete tuple digest. A second-host run is unnecessary under the current centralized operating model; if another render host is later authorized, treat it as differential evidence until separately qualified.

**Falsifies the harness if:** the exact tuple varies without an identified input, or bound variability exceeds the measured error budget.

#### E2 — historical RED calibration

Measure the Fixture-994 clock context and compare it with the rejected production frame and historical projection calculation.

**Required observation:** renderer-grounded support violates the right physical edge and reports a rightward correction/refusal consistent with the visible defect.

**Important:** `1094.686px` and `14.686px` came from the historical nominal half-width calculation. They are not the expected painted-raster answer. Imposing `1094.686 ± 1` would use the failed nominal model to judge the replacement oracle.

#### E3 — isolation A/A

For every core case, compare the isolated transparent support with a paired production-context visible/`visibility:hidden` delta from one already-materialized scene spec. Compare screen CTMs, ancestor bboxes, object-bbox-dependent resource regions, computed styles, and hull/AABB. Test translated-probe wrappers for containing-block changes before accepting them.

**Falsifies local reuse if:** projected isolated support and production delta disagree beyond the measured envelope. The case becomes `context-raster`, or the isolation harness is rejected if the disagreement is systemic.

#### E4 — adaptive extent

Repeat the four diagonal fixed-size probes while doubling probe distance until an alpha-zero guard exists. At every step, prove that the inverse-mapped union covers `[-p,W+p] × [-p,H+p]` and scan its full outer ring. Keep the four-probe construction only while `p ≤ min(W,H)/2`; beyond that point, add intermediate translated windows that preserve complete coverage or refuse. Record inverse-mapped convergence. Separately compare any proposed oversized embedded-viewport implementation against the fixed-size probes and production CTMs.

**Falsifies the capture if:** support reaches the guard at the resource cap; any corner quadrant or central band is unobserved; the probe transform changes a containing block, stacking context behavior, layout, resource region, or effective paint; or an embedded viewport changes production matrices/viewport inputs.

#### E5 — blur/filter transform ordering

Measure representative blur values and the actual production placement of the filter under uniform scale, anisotropic scale and the relevant ancestor transform order. Log renderer-internal estimates such as `3σ` only as diagnostics.

**Decides:** whether the case can be promoted, requires a bounded parametric model, or remains `context-raster`.

#### E6 — hull/affine metamorphics

Exercise pivot rotation, translation, reflection twice, uniform scale, anisotropic scale and inverse-matrix round trips. Compare the projected captured hull with paired production evidence.

**Falsifies affine-local classification if:** the production support departs from the projected hull beyond the renderer envelope.

#### E7 — optional two-term fit

For one representative of every prop kind proposed for parametric reuse, measure prop scales `1`, `2`, and validation point `1.5`, plus any domain endpoints and anisotropic/rotated cases permitted in production. Fit `e(s)=a·s+b` per edge only inside the declared domain.

**Promotes nothing by itself.** Residual failure, piecewise behavior, transform-order dependence or unexplained directional padding leaves the case `context-raster`.

#### E8 — policy-attributed closed-loop scene gate

Apply a proposed correction to the already-materialized scene and raster-verify it without reading manifest bounds as truth. Separate or identify `contain` and `bleed-cover` paint. Assert that every expected prop identity contributed observable evidence. For a position-sensitive `context-raster` fixture, exercise the bounded remeasure/resolve loop, the iteration cap, and collision/floor revalidation.

**Falsifies the gate if:** offscreen content can disappear and pass, deliberate bleed contaminates contain support, the violation cannot be attributed, a non-convergent correction does not refuse, or an induced collision is silently re-solved.

#### E9 — output-resolution convergence

For each of the four geometries, render the same logical scene at canonical and secondary output scales, including an awkward fractional/odd projection. Normalize bounds and require convergence within a pixel-derived, recorded envelope—not identical normalized masks.

#### E10 — producer-contract challenge

Remove or mutate one finite branch/domain registration and prove the exhaustive/observed census fails. Emit an out-of-contract tuple through each named producer path and pin mutation path.

**Falsifies completeness claims if:** a new tuple remains green merely because it was absent from the sampled seeds.

#### E11 — optional resvg differential

Run pure-static-SVG cases only. Agreement strengthens confidence; disagreement is reported and Chromium remains authoritative.

#### E12 — benchmark

Measure browser startup, single-case capture, atlas capture, paired production delta, per-scene policy-attributed verification, RGBA decode/scan and hull construction. Cadence tiers remain hypotheses until these numbers exist.

The atlas benchmark must also prove that cells contain no paint-clipping containment and that every atlas result equals its single-case reference. Temporal benchmark cases must report either a certified Lipschitz dilation and sample count or frame-complete cost.

### Prototype acceptance

The architecture may proceed to a reviewed baseline design only if:

- E1 establishes a controlled deterministic production tuple;
- E2 catches the historical right-edge defect without assuming the nominal answer;
- E3 proves or appropriately narrows isolation reuse;
- E4 establishes bounded capture extent;
- E5–E7 classify effects without forcing an untrue model;
- E8 cannot pass missing/offscreen contain props and handles bleed separately;
- E9 establishes resolution convergence across all four geometries;
- E10 demonstrates fail-closed producer coverage;
- E12 fits an Operator-approved cadence budget or produces a cheaper architecture that retains Chromium authority; and
- no new dependency, manifest generation, production release, or perceptual acceptance is smuggled into the prototype.

## 10. Dependency, licensing, and supply-chain assessment

### Preferred boundary

The prototype should add **no dependency**. The supplied census already reports production Remotion/Chromium, Sharp raw RGBA, screenshot/still infrastructure, decoded-pixel hashing, and alpha scanning.

- **Remotion 4.0.462:** Use the already-shipping renderer so qualification matches production. Remotion’s license is not a standard permissive OSS license for every organization/use; company-license eligibility must be checked against DuckTyper’s current commercial status and the exact locked version. [Remotion licensing](https://www.remotion.dev/docs/license)
- **Playwright 1.62.1:** Apache-2.0. Useful for diagnostics or browser control, but avoid a second Chromium lineage if Remotion already owns the production browser. Playwright versions are coupled to specific browser binaries and support hermetic installs. [Playwright browsers](https://playwright.dev/docs/browsers) [Playwright license](https://github.com/microsoft/playwright/blob/main/LICENSE)
- **Sharp/libvips:** Sharp and packaging code are Apache-2.0; bundled native libraries carry their own compatible licenses. Retain the existing license inventory/SBOM and platform binaries. [sharp-libvips licensing](https://github.com/lovell/sharp-libvips#licences)
- **resvg/usvg:** Current resvg is dual Apache-2.0/MIT and portable, but repository lockfile version and platform package license must be verified because resvg changed from MPL-2.0 to Apache-2.0/MIT at 0.45.0. It remains optional/differential. [resvg 0.45 license change](https://github.com/linebender/resvg/blob/main/CHANGELOG.md#0450---2025-02-26)

### Operational risks

- Chromium binaries are large and renderer output is environment-sensitive.
- Native Sharp/resvg packages require architecture-specific lock/install integrity.
- Fonts are a hidden native/input dependency; use pinned files rather than ambient system substitution.
- Headless mode and graphics backend are part of the oracle identity.
- Browser upgrades necessarily invalidate or requalify raster baselines.
- Untrusted SVG/assets can consume excessive memory/time or reference external resources; prohibit network fetches, bound dimensions/padding/time, and use the existing asset allowlist.

## 11. Must-not invariants and proposed ruling clauses

Sparring may reconcile the following into binding syntax:

1. DuckTyper **MUST NOT** generate or accept the A4 manifest from the current handwritten evaluator.
2. DuckTyper **MUST NOT** implement general SVG/XML/path/filter painted bounds inside a test or runtime resolver.
3. The production-pinned Chromium/Remotion raster result **MUST** be the authoritative qualification oracle for Chromium-painted support.
4. DOM hashes, `getBBox()`, client rectangles, resvg, and analytic bounds **MAY** provide diagnostics or differential checks but **MUST NOT** override a valid production-raster failure.
5. Raster support **MUST** be defined by a versioned alpha/quantization/error policy; `blur × 3` **MUST NOT** be represented as exact renderer support.
6. Every measurement **MUST** prove an alpha-zero outer guard or refuse for insufficient diagnostic extent.
7. Local support reuse **MUST** declare and prove an `affine-local` boundary. Unknown or context-sensitive paint **MUST** use a complete-context raster key or fail closed.
8. The cached representation **SHOULD** include a convex support hull as well as an AABB; transforming only a local AABB is lawful only as an explicitly conservative approximation.
9. Placement correction **MUST** be a pure deterministic function of the already-materialized scene spec and **MUST** consume zero random draws.
10. The solver **MUST** distinguish feasible minimum translation from oversize/no-solution and **MUST NOT** hide failure by per-fixture, per-seed, per-clock, or per-format exceptions.
11. Physical viewport, delivery UI-safe area, editorial safe area, and bleed/coverage policy **MUST** be separate typed inputs.
12. SOW-01 §5's three-format wording **IS SUPERSEDED** by SOW-03 §8. The supported set **MUST** include five delivery profiles over 9:16, 16:9, 4:5, and 1:1 unless the Operator explicitly removes a current delivery.
13. YouTube vertical and Instagram Reels **MUST** remain distinct delivery profiles even when geometry is identical.
14. Each aspect ratio **MUST** be qualified at two resolutions, including fractional/odd projection evidence, with bounded geometric rather than bit-identical scale metamorphics.
15. Producer and post-generation mutation completeness **MUST** be derived from typed production registration/runtime coverage or a symbol-resolved census; an unverified handwritten producer map **MUST NOT** constitute completeness evidence.
16. Baseline regeneration and baseline consumption **MUST** be separately reviewed changes. Regeneration **MUST NOT** self-accept.
17. Animated paint **MUST** have a proved temporal envelope or frame-complete/context-qualified measurement. Unknown temporal behavior **MUST** fail closed.
18. The six core cases and E1–E12 prototype contract **MUST** pass before a full baseline, runtime resolver checkpoint B, or new dependency is authorized.
19. Computational acceptance **MUST NOT** be described as operator visual/audio acceptance or as Fixture 994/Episode 004 acceptance.
20. The relation `extent(s)=a·s+b` **MAY** be tested as a bounded optimization but **MUST NOT** become the default model or be extrapolated outside its proved transform domain.
21. Same-input repeat renders **MUST** be described as determinism evidence, not as validation that an isolated harness matches production context.
22. A physical-size scene raster **MUST NOT** certify physical containment unless missing/offscreen prop identity is detected and off-frame support is observable or conservatively refused.
23. `contain` and `bleed-cover` paint **MUST** be attributable or rendered in separate diagnostic passes.
24. A fixed `3σ`, `3σ+8`, or equivalent effect allowance **MUST NOT** define capture completeness; the diagnostic guard **MUST** be established adaptively.
25. The historical `1094.686px` nominal edge **MUST NOT** be used as the expected painted-raster result. It remains arithmetic evidence for the old nominal model and failure direction.
26. Seed, Sobol or other sampled producer runs **MUST NOT** be described as exhaustive domain proof. A typed/domain contract and fail-closed emitted-tuple check are required.
27. Canonical evidence **MUST** bind to the exact tuple digest on `matormini`. Other desktops **MUST** render through SSH on `matormini`; moving render execution to another host requires requalification and reviewed baseline migration.
28. Prop-scale behavior and output-resolution behavior **MUST** be tested and reported separately.
29. Feasible-domain random sampling **MUST NOT** replace minimum post-generation correction without separate authorization for the resulting seeded-layout and collision-distribution change.
30. The actual locked resvg version and license **MUST** be read before any dependency or licensing claim is filed.
31. Atlas cells **MUST NOT** use `contain: paint`, `contain: content`, `contain: strict`, or any other clipping mechanism; independence **MUST** be demonstrated by guard bands, unique resource IDs, and single-case-versus-atlas equality.
32. Fixed-size translated probes **SHOULD** be the default physical-edge observation, but they **MUST** cover the full dilated rectangle `[-p,W+p] × [-p,H+p]`, corners included. Four diagonal probes satisfy this when `p ≤ min(W,H)/2`; four axial probes do not. Larger reach **MUST** add gap-free intermediate probes or refuse. A probe transform **MUST NOT** be assumed layout-neutral; its containing-block, stacking-context, CTM, viewport-input, and paint invariants **MUST** be proved for the actual wrapper.
33. A `context-raster` correction whose paint is not proved translation-equivariant **MUST** remeasure in a bounded deterministic loop. Non-convergence and correction-induced collision/floor failures **MUST** refuse explicitly.
34. Raster support hulls **MUST** enclose the four corners of every occupied pixel cell, not merely pixel centers.
35. Support bounds **MUST** round outward and safe rectangles **MUST** round inward at device-pixel boundaries.
36. Adaptive temporal sampling **MUST NOT** rely on a Lipschitz constant inferred solely from finite raster samples. Without a certified derivative/support bound and recorded dilation, qualification **MUST** be frame-complete.
37. Paired target-disable renders **SHOULD** use `visibility: hidden`, not `display: none`, and **MUST** prove that ancestor geometry, object-bbox resources, CTMs, and computed paint context remain equal across the pair.
38. A coarse root-scale offscreen screen **MAY** triage missing paint but **MUST NOT** certify bounds because it changes transform and raster conditions.
39. Production preflight **MUST** execute on `matormini` as part of the same tuple that performs the guarded render.

## 12. Direct answers to SOW-03’s numbered questions

1. **Applicable methods:** homogeneous affine matrices; SVG geometric/stroke/decorated boxes and curve extrema; convex hull/support functions; AABB broad phase; filter-buffer/region semantics; alpha compositing; raster support scans; convex feasibility/minimum translation. Mature implementations separate geometry bounds from actual draw effects.
2. **Definition of painted bounds:** two versioned raster boxes from lossless pinned output: non-zero quantized alpha support for hard containment and a higher-threshold material box for diagnostics. Clipping/masking are already reflected in final alpha; filters/shadows are included by production rasterization. Add an explicit device-pixel dilation/error budget.
3. **Authority:** hybrid, with production Chromium raster authoritative for qualification, affine math authoritative for proved reusable placement, DOM/resvg diagnostic only.
4. **A/A validation:** isolated transparent render plus paired full production-context visible/`visibility:hidden` render over one pre-materialized scene spec; compare projected hulls, delta hulls, screen matrices, ancestor bboxes, and object-bbox-dependent resources. Repeats establish determinism, not this validation.
5. **Capture once versus every context:** capture once only for paint proved affine-local throughout a declared transform domain. Cache bounded parametric cases by effective values. Treat the two-term scale relation as an optional promotion experiment. Measure every complete context for unresolved screen/viewport/filter/backdrop/temporal-sensitive paint.
6. **Affine projection/minimum translation:** project conservative pixel-cell-corner hulls through typed matrices; solve translation intervals for axis-aligned viewport motion or a two-variable convex feasibility problem for general pre-projection motion; project zero into the feasible set with a deterministic tie-break; consume no RNG. Remeasure position-sensitive `context-raster` corrections to a declared cap.
7. **Policy composition:** hard-inside target is the intersection of explicitly selected physical/platform/editorial rectangles. Bleed uses coverage/overscan constraints rather than a blanket exemption.
8. **No solution:** structured fail-closed refusal for oversize, forbidden axes, correction cap, unknown context, oracle/probe failure, correction non-convergence, or correction-induced collision. Never arbitrary clamp, redraw, or silent global re-solve.
9. **Resolution independence:** distinguish prop scale from output scale. Use two output resolutions per aspect ratio, awkward fractional/odd projection and normalized hull/AABB convergence under a pixel-derived measured error bound. Test prop transforms separately. Round support outward and safe rectangles inward. Do not demand normalized pixel identity.
10. **Dependencies/risks:** reuse Remotion/Chromium and Sharp; no new prototype dependency. Pin browser mode/backend/fonts/OS. Review Remotion commercial eligibility and native-package/SBOM state. resvg is differential only and version-sensitive for licensing.
11. **Smallest prototype:** the six core cases and E1–E12 in §9 on `matormini`, beginning with single-case correctness, gap-free diagonal fixed-size probes, and paired production validation, across four canonical geometries with selected second-resolution probes.
12. **A4 disposition:** discard it as an evaluator and do not publish the uncommitted parser merely to preserve evidence. Preserve rejected commits, historical/adversarial fixtures, DOM drift hashes and pure affine/solver tests. Do not narrow a regex SVG parser and call it proved.
13. **Cadence:** pure math every unit test; changed-case browser checks during development; non-clipping batched qualification pre-push; full reviewed matrix only on regeneration/deep qualification; policy-attributed actual-scene preflight on `matormini` before media render; temporal/edge verification according to the proved animation class.

## 13. Mapping to SOW-01’s additional exact questions

1. **How mature systems compute bounds:** analytic geometry for closed primitives/paths; broad-phase AABB or hull proxies; renderer-specific effect bounds; raster/image regression for final output. No mature precedent supports a small regex evaluator as a general SVG paint oracle.
2. **Analytic vs renderer vs raster:** analytic transforms/constraint solving belong to DuckTyper; SVG/CSS paint semantics belong to the production renderer; raster analysis validates emitted output.
3. **API contents/omissions:** `getBBox()` is SVG geometry/stroke/decorated-box oriented; client rect is CSS layout relative to viewport; Canvas `Path2D` offers point-in-fill/stroke, not complete DOM/SVG/filter bounds; screenshots/Remotion frames expose raster output; resvg exposes another renderer’s result; only production alpha/delta scans measure production quantized paint.
4. **Strokes/markers/transforms/effects:** delegate final qualification to Chromium. Store/reuse only after separability proof; otherwise include them in context keys.
5. **Chromium harness contract:** specified in §§5.4–5.6, including gap-free diagonal fixed-size probes covering the complete dilated rectangle, adaptive extent, alpha `>=1`, material threshold, conservative pixel-cell hulls, device scale, `matormini` browser/backend tuple, paired production validation and edge-touch/coverage refusal.
6. **If too slow/unstable:** batch/caching first; resvg screening followed by Chromium on changed/disagreeing cases second; full-context preflight for affected classes. Never return to A4.
7. **Capture once vs render context:** governed by the three reuse classes and bounded optional promotion experiment in §5.3.
8. **Format independence:** SOW-01 §5 is expressly superseded; qualify five delivery profiles over four geometries, two output resolutions each, separate prop-scale tests and bounded convergence metamorphics.
9. **Bleed distinction:** typed prop-kind policy with hard-inside and must-cover constraints, not episode exceptions.
10. **Regeneration governance:** dedicated reviewed evidence change, historical fence, visual deltas and no self-acceptance.
11. **Repository capability allocation:** Remotion owns production raster; Sharp owns lossless decode/scan; Playwright may instrument DOM/browser diagnostics; resvg is differential; existing render diagnostics provide hashing/artifact conventions.
12. **Prototype:** exactly §9, including the correction that nominal `1094.686px` is not the raster oracle’s expected answer.

## 14. Open questions requiring DuckTyper evidence

### NEEDS DUCKTYPER EVIDENCE 1 — `matormini` tuple digest

**Settled host:** Canonical rendering and production preflight run on the macOS desktop `matormini`; all other desktops operate it through SSH.  
**Question:** Which exact Remotion executable, browser revision, graphics backend, DPR, color profile, OS build, Node/Sharp/libvips versions, and font/asset digests comprise its production tuple?  
**Why it matters:** Browser mode/backend is part of raster identity.  
**Minimum evidence:** Existing render receipt/config plus a stable tuple digest emitted on `matormini`.  
**Effect:** Bind the canonical baseline and every production preflight to that digest; any change triggers requalification.

### NEEDS DUCKTYPER EVIDENCE 2 — physical-edge probe invariance

**Question:** Can the production root's immediate wrapper be translated for the four diagonal fixed-size probes without changing containing blocks, stacking behavior, layout, viewport-derived values, resource regions, or paint other than the intended origin shift? Can an oversized embedded viewport ever meet the same test?  
**Why it matters:** Translated probes are the default edge observation, but CSS transforms can establish containing blocks; enlarged compositions can change root-size inputs.  
**Minimum evidence:** Before/after DOM/style/CTM/resource receipts and paired raster bounds for all six prototype cases.  
**Effect:** Qualify the translated wrapper per composition. Permit embedding only where it independently matches; otherwise use complete-context paired evidence or refuse.

### NEEDS DUCKTYPER EVIDENCE 3 — paint interactions

**Question:** Do any world props use backdrop filters, blend modes, CSS containment, masks referring to siblings, shared filter IDs, external assets, or ancestor clipping?  
**Why it matters:** These can invalidate isolation/atlas independence.  
**Minimum evidence:** Symbol-resolved census and six-case/atlas comparison.  
**Effect:** Expand `context-raster` classification and prohibit batching for interacting cases.

### NEEDS DUCKTYPER EVIDENCE 4 — temporal scope

**Question:** Which world props or ancestors animate geometry, filter parameters, opacity, or transforms across frames?  
**Why it matters:** A still baseline cannot prove video containment.  
**Minimum evidence:** Renderer/animation census and frame-domain contracts.  
**Effect:** Choose static, swept-affine, finite-keyframe, or frame-complete qualification.

Where adaptive sampling is proposed, the evidence must include a certified `Vθ`, certified edge Lipschitz constant `L`, sample spacing, and `L·Vθ·Δt/2` dilation. Raster samples alone are not a proof of `L`.

### NEEDS DUCKTYPER EVIDENCE 5 — producer completeness mechanism

**Question:** Can real producer sites emit through one typed registration/instrumentation boundary without broad source migration?  
**Why it matters:** AST/manual maps are not durable completeness.  
**Minimum evidence:** Producer call graph and construction types.  
**Effect:** Prefer runtime coverage/registry; otherwise use a temporary TypeScript-symbol census with explicit blind spots.

### NEEDS DUCKTYPER EVIDENCE 6 — performance budget

**Question:** What is the maximum lawful pre-push and per-episode preflight duration?  
**Why it matters:** It determines atlas size, cache policy, and qualification tier.  
**Minimum evidence:** Six-case single/atlas timings and current daily render pipeline timings.  
**Effect:** Tune batching/caching or introduce resvg screening while retaining Chromium authority.

### NEEDS DUCKTYPER EVIDENCE 7 — effect placement and transform order

**Question:** On which exact HTML/SVG elements are depth blur, contact shadows, filters and clips applied, and which transforms occur before and after each effect?  
**Why it matters:** “Local-coordinate filter” does not settle whether the final extent scales, remains device-relative, clips, or becomes directional.  
**Minimum evidence:** JSX/CSS source locations plus computed production CTMs/styles for representative cases.  
**Effect:** Establish `affine-local`, bounded parametric, or `context-raster` classification and design E5/E7 correctly.

### NEEDS DUCKTYPER EVIDENCE 8 — placement and collision interface

**Question:** How are existing random placements mapped from RNG values, and how do containment corrections interact with collision/floor verification?  
**Why it matters:** Post-generation correction may reveal a collision; feasible-domain sampling would change seeded layouts and distribution.  
**Minimum evidence:** Placement draw sites, RNG stream contract and collision/floor API.  
**Effect:** Implement minimum correction first; determine whether later joint solving or separately authorized domain-constrained sampling is valuable.

The evidence must also identify which paint contexts are position-dependent. Those cases require bounded remeasure-and-resolve and explicit refusal on non-convergence or induced collision.

### NEEDS OPERATOR POLICY — alpha and safe areas

**Question:** Is any non-zero encoded alpha outside a hard constraint disallowed, or may a documented sub-visible tail be clipped? What are current platform/editorial rectangles per delivery?  
**Why it matters:** Gaussian/filter tails make this a product decision, not a geometric theorem.  
**Minimum evidence:** Operator policy plus visual examples around proposed thresholds.  
**Effect:** Set hard `supportBox`, optional `materialBox`, and policy margin without pretending one is the other.

## 15. Sources

Primary and authoritative sources used:

- [SVG 2 — Coordinate systems and bounding boxes](https://www.w3.org/TR/SVG2/coords.html#BoundingBoxes)
- [CSS Transforms Level 1](https://www.w3.org/TR/css-transforms-1/)
- [CSS Containment Module Level 2](https://www.w3.org/TR/css-contain-2/)
- [Filter Effects Module Level 1](https://www.w3.org/TR/filter-effects-1/)
- [CSS Masking Module Level 1](https://www.w3.org/TR/css-masking-1/)
- [Compositing and Blending Level 1](https://www.w3.org/TR/compositing-1/)
- [Remotion `renderStill()`](https://www.remotion.dev/docs/renderer/render-still)
- [Remotion licensing](https://www.remotion.dev/docs/license)
- [Playwright visual comparisons](https://playwright.dev/docs/test-snapshots)
- [Playwright browser pinning and hermetic installation](https://playwright.dev/docs/browsers)
- [Sharp raw decoded pixels](https://sharp.pixelplumbing.com/api-output/)
- [Sharp alpha channel operations](https://sharp.pixelplumbing.com/api-channel/)
- [resvg reference implementation](https://github.com/linebender/resvg)
- [resvg 0.45.0 license change](https://github.com/linebender/resvg/blob/main/CHANGELOG.md#0450---2025-02-26)
- [Skia tight path bounds](https://api.skia.org/classSkPath.html)
- [Skia blur implementation example](https://chromium.googlesource.com/skia/+/refs/heads/main/src/effects/imagefilters/SkBlurImageFilter.cpp)
- [Box2D spatial/AABB queries](https://box2d.org/documentation/md_simulation.html#autotoc_md87)
- [Andrew, “Another efficient algorithm for convex hulls in two dimensions”](https://doi.org/10.1016/0020-0190(79)90072-3)
- [Gottschalk, Lin and Manocha, “OBBTree”](https://doi.org/10.1145/237170.237244)
- [Chen et al., foundational metamorphic-testing report](https://arxiv.org/abs/2002.12543)

## 16. Confidence and limits

I am highly confident that completing the handwritten A4 SVG evaluator is the wrong investment and that raster qualification through the production renderer is the strongest available oracle for this product. The independent Steward review materially strengthens that conclusion.

I am medium-high confidence in the three-class reuse architecture and low-to-medium confidence in any particular two-term scale model before E3, E5 and E7 run. The most important remaining blind spot is whether a translated fixed-size probe wrapper preserves DuckTyper’s containing blocks, stacking behavior, layout and paint context; CSS cannot guarantee this for an arbitrary newly transformed wrapper. The diagonal geometry itself is now complete over the declared gap-free domain. Oversized embedding is a separately qualified fallback, not the default. The second blind spot is temporal: the packet does not establish whether every animated support edge has a certifiable derivative/Lipschitz bound. The third is cadence: browser startup, diagonal probing and matrix size require a real benchmark. The canonical-host ambiguity is resolved: `matormini` owns the tuple.

These unknowns do not justify continuing A4. They define the bounded prototype that must run before the architecture is ratified. The durable governing posture is:

> Chromium measures. The runtime model predicts and corrects. A production-context raster pass independently verifies. Reuse is earned per paint class; uncertainty falls back to complete-context measurement, never to handwritten SVG semantics.
