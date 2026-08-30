---
sow: ducktyper-painted-bounds-principal-research
n: 1
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: ESCALATION
created: '2026-08-30'
updated: '2026-08-30'
genre: sow
requested_by: "operator directive 2026-08-30"
done_when: "Principal returns the evidence-backed architecture answer specified in section 12; Sparring then mints the governing ruling."
restaufwand: 1
issue_first: true
sow_repo: external-consultation-packet
work_repo: zeroemployeeorg/ducktyper
---

# SOW-01 — Principal research: format-independent painted bounds and viewport containment

> **Distribution:** External DuckTyper Principal. The Principal has no direct
> access to the private codebase. This packet therefore contains the relevant
> system context, exact failure, attempted designs, rejected implementations,
> current ground, constraints, available dependencies, and the required answer
> contract. It is an external consultation packet, not yet a governing ruling.
>
> **Governance boundary:** Sparring authored this packet at the operator's
> request but does not commit Master-owned `projects/*/sow` files. The operator
> will return the Principal's answer inline. Sparring will then reconcile it
> against live bytes and mint the binding ruling.

## 1. Executive request

DuckTyper generates animated video scenes containing SVG-based world props,
characters, speech bubbles, furniture, backgrounds, filters, blur, shadows,
and other visual elements. A production diagnostic render exposed a clock prop
partially outside the 9:16 video frame even though the existing automated suite
was green.

We need a reliable answer to two related questions:

1. **Measurement:** What pixels can a rendered prop actually paint after all
   SVG geometry, nested transforms, reflection, rotation, stroke, cap/join,
   filter, blur, shadow, depth and viewport projection effects?
2. **Containment:** Given those bounds, how should DuckTyper deterministically
   prove or correct containment across **9:16, 16:9 and 1:1** video formats
   without hard-coded exceptions or format-specific magic numbers?

We initially attempted to answer the first question by writing a small SVG
evaluator inside a Vitest file. Repeated adversarial review showed that this is
turning into an incomplete, test-specific reimplementation of a graphics
engine. The operator has therefore paused baseline generation and asked a
Principal to investigate established mathematical, browser, graphics-library,
and industry approaches before we make another architectural commitment.

## 2. Product and operational context

DuckTyper is not a static SVG utility. It is a daily content-production system.
Its governing product metric is sustainable production cadence: the operator
must be able to publish for 365 days without manually inspecting and correcting
every prop placement.

The rendered output—not a unit test or DOM hash—is the perceptual ground truth.
Automated instruments must fail before an expensive full render when geometry
is provably invalid, but their own false greens must not be mistaken for visual
acceptance.

The production stack is TypeScript/React/Remotion with a pinned Chromium-based
render path. World props are React components that emit SVG. Scene generation
is deterministic from semantic scene type, seed, aspect ratio and budgets.
The current work uses Node `v24.19.0`.

## 3. Triggering production failure

The rejected diagnostic was Fixture 994 at DuckTyper
`2f2de9e47d5f52004af45ad78b80ba14641c72aa`.

The semantic scene was `lab`, seed `4040168956`, format `9x16`, with layer
budgets `{anchored:2, suspended:1, orbital:0}`. It emitted:

```text
HorizonStrip
RetroScreen
ComputeStack
WallPanel variant=clock
```

There were two independent defects:

1. the indoor laboratory recipe contained the exterior `HorizonStrip` skyline;
2. the clock `WallPanel` escaped the right viewport edge.

The skyline defect has a narrow generic repair: remove exterior skyline
vocabulary from the canonical laboratory recipe. The painted-bounds problem is
the architectural subject of this consultation.

### Exact historical clock arithmetic

- SVG viewBox: `1080 × 500`.
- Output canvas: `1080 × 1920`.
- Stage height: `55%` of canvas.
- SVG projection: `preserveAspectRatio="xMidYMax slice"`.
- Resulting scale: `2.112`.
- Horizontal origin/offset: `-600.48`.
- Visible viewBox x interval: approximately `[284.318, 795.682]`.
- Clock placement: `x=746.867461464554`.
- Clock scale: `0.9615145881474019`.
- Historical geometric half-width: `58` local units.

Projected historical envelope:

```text
left             = 859.122px
right            = 1094.686px
canvas right     = 1080px
overflow         = 14.686px
```

This is deterministic arithmetic and matches the visible clipping. The current
anti-collision system covers cast, bubbles, IR furniture and IR props, but not
scene-engine world-prop painted geometry projected through the final SVG slice
transform.

## 4. Governing requirements already established

The repair must be generic. It may not:

- special-case Fixture 994, Episode 004, the clock, the seed, or 9:16;
- remove the clock or select a favorable seed;
- use a center-point test in place of painted geometry;
- silently classify unknown geometry as safe;
- move deliberate full-stage/background elements merely because they bleed;
- change RNG draw order or redraw until a favorable placement appears;
- regenerate a baseline and its verifier in one circular change;
- claim success without a final production render and operator eyes/ears.

Every prop kind needs an explicit policy:

- `contain`: required painted pixels must fit the declared safe viewport;
- `bleed`: deliberate atmospheric/full-stage extent may cross the viewport;
- unknown or missing policy: fail closed.

The containment algorithm must be format-independent. Canvas width, height,
aspect ratio and any safe-area policy must be injected inputs, not literals
embedded in correction logic.

## 5. Scope mismatch discovered during this consultation

The existing D5 design documents repeatedly name a browser-measurement matrix
of `1x1`, `4x5`, and `9x16`. The operator's actual required content formats are:

```text
9:16
16:9
1:1
```

The current checkpoint case data also contains 1080-specific values such as
default x/y placements, `RollingHill.width=1080`, and `depth.svgH=1080`.

The Principal must treat the three required formats as authoritative and must
explain whether validation should operate on aspect ratio alone, exact pixel
dimensions, or both. The later ruling must explicitly reconcile and supersede
the earlier `4x5` assumption; it cannot silently carry it forward.

## 6. Architecture that was designed before implementation

The D5 design sequence expanded over eight read-only revisions, SOW-20 through
SOW-27. Its intended separation was:

### Checkpoint A — immutable measurement baseline

- Directly rooted at exact DuckTyper `661cc819...`.
- Test/config/fixture changes only.
- Render every effective prop case to static SVG/DOM.
- Canonicalize nondeterministic tint IDs.
- Parse the emitted markup independently.
- Record canonical DOM hashes plus numeric painted envelopes.
- Census four producer families:
  - `KIND_PROPS`;
  - procedural `addOutdoorFixed`;
  - declarative `VARIANT_MAP.fixed` consumed by `addFixedElements`;
  - post-generation `applyWorldPropPins`.
- Publish and receive independent Sparring review before any resolver exists.

### Checkpoint B — runtime correction and verification

- Consume checkpoint A's fixtures read-only.
- Add one shared stage/viewBox projection.
- Add exhaustive contain/bleed policy.
- Resolve painted envelope from effective prop data and render context.
- Apply one deterministic minimal correction on permitted axes.
- Verify containment and preserve existing collision/floor invariants.
- Consume zero additional random draws.

Checkpoint B, full verification, rendering, Episode 004 and PR work remain
held. We have never reached checkpoint B.

## 7. What has been done successfully

Several pieces of evidence are valid and should be preserved:

1. The historical 14.686px overflow is reproducible from exact bytes.
2. The generic laboratory recipe no longer emits an exterior skyline under a
   deterministic 256-seed/both-strategy test.
3. The prop type census has 40 `PropKind` members.
4. The renderer-effective case design names enum, boolean, count and numeric
   domains, including:
   - WallPanel's four variants;
   - DataPipe width/active branches and arrow-count boundaries;
   - RollingHill near/far and producer-specific height ranges;
   - dynamic HorizonStrip y placement;
   - pin x/y/scale metamorphics;
   - grounded/background/foreground/depth/blur/tint outer contexts.
5. The baseline is pinned to the Zero Employee brand descriptor, independent
   of ambient ProfRod environment variables.
6. Old-evaluator RED tests now prove that tests can detect ignored translation,
   scale, reflection, origin/pivot rotation, ancestor blur, unknown attributes,
   unsupported transforms, and absent producer mappings.
7. Pivot rotation and production-style explicit sibling closing-tag handling
   have since been corrected in the uncommitted experiment.
8. Baseline generation remains prohibited; no new manifest has been created.

These successes do not establish that the present evaluator is adequate.

## 8. Implementation attempts and failures

### Attempt 1 — local DOM hash/vocabulary baseline (`399c24e6...`)

This local candidate had 47 cases covering 40 kinds and generated static DOM
hashes. It was never published because package lint exposed a test-project
configuration problem. Adversarial review found deeper defects:

- branch matrix incomplete;
- no actual producer-site census;
- “envelope” stored only tag/path-command vocabulary, not numeric bounds;
- no generic fail-closed parser;
- tint validation and descriptor checks weaker than designed;
- no durable generation receipt.

It was rejected rather than repaired in place.

### Attempt 2 — published numeric evaluator (`1db9b927...`)

This candidate was a direct child of `661cc819...`, used exactly four allowed
paths, passed Node 24 tests/lint/typechecks, and was published. It contained 117
cases and numeric envelope objects. It nevertheless false-greened:

- `pin-transform` changed `(x,y,scale)` but stored the same envelope as the
  unpinned prop;
- blurred and unblurred WallPanels stored the same envelope;
- nested SVG transforms were ignored;
- path numbers were alternated as x/y without command semantics;
- producer fingerprints were anonymous `kind`-object hashes rather than named
  family-to-case mappings;
- its “generation receipt” was prose, not captured command evidence;
- local/tracking/live-remote equality was inaccurately reported.

The exact published commit is preserved as rejected evidence.

### Attempt 3 — current uncommitted A4 evaluator

Current ground:

```text
branch: master/ducktyper-production-reseat-20260829-a4
HEAD: 661cc81937c8692b2d607e2bd1483d2268fcfddb
commits ahead: 0
index: empty
manifest: absent
untracked files:
  packages/render-remotion/vitest.config.ts
  packages/render-remotion/tests/tsconfig.json
  packages/render-remotion/tests/worldPropBaseline.test.ts
```

Current test SHA-256 at packet preparation:

```text
worldPropBaseline.test.ts
e37be0840593b8fb750e71c076111b910608e8409fb2b0850d35cd0008bbc5cd
```

The file is now roughly 458 lines. It hand-implements:

- regex tag/attribute extraction;
- a fixed element vocabulary;
- handwritten affine matrices for translate/scale/rotate;
- a container stack;
- primitive bounds;
- a `blur × 3` expansion;
- hardcoded producer-family case arrays;
- canonical SVG hashing.

Current adversarial findings:

1. Unknown-attribute rejection was implemented as a check for one literal test
   name rather than a real per-element allowlist.
2. Pivoted rotation was initially ignored, then repaired.
3. Primitive closing tags initially popped ancestor container state, then were
   repaired and tested with production-style explicit closings.
4. Relative `m/l/c/q` path commands are permitted but their coordinates are
   treated as absolute alternating x/y values.
5. Stroke expansion is not correctly propagated through arbitrary affine
   scale; line caps/joins and filter regions are incomplete.
6. Producer maps are hardcoded rather than discovered and fingerprinted from
   named AST symbols. One map incorrectly attributed `flip-true` to pinning,
   although pins change only x/y/scale.
7. Reversed-order tint proof was behind a missing-manifest read and therefore
   did not execute independently.
8. Passing synthetic micro-tests did not establish correctness on actual
   production SVG markup.

The current A4 pre-generation checkpoint is rejected. Manifest generation and
all later work remain prohibited.

## 9. Approaches considered and present disposition

### A. Handwritten static SVG parser and analytic bounds

**Present disposition: reject as the default direction.**

The mathematics is established, but implementing enough SVG semantics safely
has repeatedly expanded: XML/tag structure, element-specific attributes,
relative and absolute paths, command arity, quadratic/cubic extrema, transforms
and pivots, strokes/caps/joins, CSS blur, SVG filters, masks, shadows, clipping,
and render-context projection. Small tests have repeatedly certified only the
cases they were written around.

The Principal may recommend retaining a narrow analytic component only if its
scope and proof boundary are explicit and it is backed by an independent
renderer oracle.

### B. Shared primitive descriptors used by both renderer and resolver

**Present disposition: considered, then deferred/rejected for checkpoint A.**

One design proposed moving every renderer primitive into shared core data and
making both rendering and bounds consume it. This reduces drift but is a broad
renderer migration, risks a new shared circular truth, and violates the desired
pre-change baseline chronology. It may be valuable later, but it should not be
used to bless its own initial correctness.

### C. `getBBox()` / `getBoundingClientRect()` or browser DOM geometry

**Present disposition: considered conceptually, not yet evaluated.**

These APIs could supply geometry after browser layout/transforms, but we have
not established their treatment of CSS/SVG filters, blur, clipping, masks,
painted overflow, or exact Remotion production context. They may be useful as
secondary diagnostics. The Principal should determine their precise standards
semantics and practical limitations.

### D. Production Chromium raster oracle plus alpha-bound scan

**Present disposition: leading proposed direction, not implemented.**

Render each case through the same pinned Chromium/Remotion path on an oversized
transparent canvas, decode RGBA pixels, and compute the bounding rectangle of
painted alpha. This should naturally include the actual implementation's paths,
transforms, strokes, blur, filters and shadows. It would be the independent
oracle; runtime correction could still use standard affine math over captured
local envelopes.

Open questions include alpha threshold, antialiasing tolerance, oversized-canvas
padding, edge-touch detection, device scale factor, browser-version drift,
performance, and whether filter/mask effects remain deterministic.

### E. Mature SVG renderer/geometry engine such as resvg

**Present disposition: available in the repository, not yet evaluated for this
contract.**

`@resvg/resvg-js` is already used by the image package, and a platform resvg
binary package exists at the repository root. It could provide deterministic
SVG rasterization or geometry, but production renders through Chromium. We
have not established parity for React-emitted SVG, CSS filters, blur, fonts,
brand styling, or browser-specific behavior.

### F. Format-specific clamp or per-prop exception

**Present disposition: prohibited.**

Moving the Fixture clock left by a magic number, remapping the scene, choosing
a different seed, removing the prop, or maintaining separate 9:16 rules would
hide the architecture defect and fail the daily-production goal.

### G. Center-point or nominal rectangle containment

**Present disposition: rejected.**

The visible bug is precisely the gap between prop anchor/nominal geometry and
actual painted extent after transforms and projection.

## 10. Relevant capabilities already present in the repository

The Principal should not assume a blank dependency slate. Live package bytes
show these capabilities are already locked or used somewhere in the monorepo:

- Playwright `^1.62.1` at root and Studio Web.
- Remotion `4.0.462` packages, including `@remotion/renderer` and pinned
  compositor/browser machinery.
- Sharp in several packages.
- `@resvg/resvg-js` in the image package and a root platform resvg package.
- Render-diagnostics code that decodes PNGs with Sharp into normalized RGBA
  buffers and hashes decoded pixels rather than container bytes.
- Existing alpha-channel scanning and pixel-mask logic in the cast-art
  pipeline.
- Existing screenshot, still-render, pixel-diff and frame-hash infrastructure.
- ffmpeg/ffprobe production evidence tooling.

This does not automatically authorize using any package in a new workspace.
Dependency declaration and workspace ownership still require a ruling. It does
mean that an architecture using pinned Chromium/Remotion plus Sharp may reuse
proven local capabilities rather than introduce an unfamiliar package.

## 11. Non-negotiable design constraints

The Principal's recommendation must address all of these:

1. **Production fidelity:** measurement corresponds to what Chromium/Remotion
   actually paints, or explicitly identifies and bounds any difference.
2. **Format independence:** authoritative support for 9:16, 16:9 and 1:1;
   no 1080-specific containment constants.
3. **Resolution policy:** state whether exact resolutions, aspect ratios, or a
   scale-invariance proof govern acceptance.
4. **Fail-closed behavior:** unsupported geometry cannot silently pass.
5. **Determinism:** repeated runs, case order reversal, hostile brand env and
   pinned browser/tool versions produce stable results or bounded tolerances.
6. **Non-circularity:** the system under test cannot generate and bless its own
   expected result without an independent oracle or historical fence.
7. **Painted effects:** transforms, reflection, pivot rotation, paths, strokes,
   joins/caps, opacity, blur, filters, masks/clips where present, depth blur and
   contact shadow.
8. **Producer completeness:** every real producer family and post-generation
   mutation must map to cases; future producer changes must fail visibly.
9. **Policy completeness:** each prop is explicitly contain or bleed.
10. **Performance:** suitable for daily content production; state what runs on
    every unit test, every gate, baseline regeneration, and production render.
11. **Debuggability:** failures identify case, source/effective props, format,
    transforms, measured bounds and violated edge—not only a changed hash.
12. **No perceptual overclaim:** computational success remains necessary but
    not sufficient; operator render acceptance remains final.
13. **Security/dependencies:** identify packages, versions, licenses, maturity,
    native binaries, platform portability and supply-chain implications.
14. **Migration safety:** preserve the historical WallPanel RED and rejected
    candidate artifacts; no rewrite of prior evidence.

## 12. Principal research questions

Please investigate the literature, standards, browser behavior, mature
libraries and comparable production systems, then answer:

1. How do mature browser-testing, game, CAD, SVG, design-tool and video-render
   systems compute conservative painted bounds?
2. Which parts are normally analytic, which are delegated to a renderer, and
   which are validated by raster/pixel analysis?
3. What exactly do SVG `getBBox()`, `getBoundingClientRect()`,
   `SVGGeometryElement`, Canvas `Path2D`, browser screenshots, resvg/usvg,
   Skia-like engines and raster alpha scans include or omit?
4. How should strokes, caps/joins, markers, nested transforms, pivot rotation,
   CSS blur, SVG filter regions, masks, clips and shadows be treated?
5. Is a production-Chromium alpha-bound oracle the right source of truth here?
   If yes, specify the rendering harness, transparent padding, alpha threshold,
   antialias tolerance, device scale, color space, browser pin and edge-touch
   failure rules.
6. If Chromium raster bounds are too slow or unstable, what hybrid architecture
   should replace them?
7. Should local prop envelopes be captured once and transformed analytically at
   runtime, or should each production context be raster-measured? Which dynamic
   properties require case expansion versus formulas?
8. How should we prove format independence across 9:16, 16:9 and 1:1? Should we
   add multiple resolutions per aspect ratio and a scaling metamorphic?
9. How should deliberate `bleed` elements be distinguished from required
   `contain` elements without encoding episode-specific business logic?
10. How should baseline regeneration be governed so renderer changes are
    reviewable rather than automatically blessed?
11. Which existing repository capability—Playwright, Remotion renderer, Sharp,
    resvg, render diagnostics—best fits each layer? Identify any new dependency
    only if existing capabilities are inadequate.
12. What is the smallest falsifiable prototype that can decide among the
    leading options using the historical WallPanel, a blurred prop, a pivoted
    path, an asymmetric flipped prop, a contact shadow and a full-stage bleed
    element?

## 13. Required response shape

Please return a self-contained architecture memorandum with:

1. **Executive recommendation** — one primary architecture and why.
2. **Evidence review** — standards, papers, official documentation and mature
   implementation precedents, with direct citations/links.
3. **Option matrix** — at minimum handwritten analytic parser, browser DOM
   geometry, production Chromium raster/alpha oracle, resvg/other mature engine,
   and a hybrid; compare correctness, determinism, performance, portability,
   implementation cost and failure modes.
4. **Recommended data flow** — capture, canonicalization, local bounds,
   transforms, viewport projection, policy and runtime correction.
5. **Three-format contract** — 9:16, 16:9 and 1:1, including resolution and safe
   area policy.
6. **Determinism contract** — pinned versions, repeat/order/environment tests,
   tolerances and artifact hashes.
7. **Prototype plan** — exact inputs, outputs and observations that would
   falsify the recommendation.
8. **Dependency assessment** — package/license/platform implications.
9. **Migration plan** — what to preserve, delete, supersede or reuse from A4.
10. **Risks and unknowns** — especially where no method can guarantee exact
    visual ink bounds.
11. **Proposed ruling clauses** — concise MUST/MUST NOT language Sparring can
    reconcile and mint after checking the answer against live bytes.

Do not assume that a method is correct because it is common. State what
observation would falsify each major recommendation.

## 14. Evidence index for the Principal

The Principal cannot open these private files, but these identifiers allow the
operator and Sparring to reconcile the returned answer:

- `ruling/RULING-397-fixture-994-lab-scene-viewport.md` — triggering render
  rejection and exact projection arithmetic.
- D5 design chain:
  `llmals-shared-episode-world-bubble-contract-SOW-20` through `SOW-27`.
- First baseline rejection:
  `ruling/SPARRING-VERDICT-DUCKTYPER-D5-CHECKPOINT-A-2026-08-30.md`.
- Published false-green rejection:
  `ruling/SPARRING-VERDICT-DUCKTYPER-D5-CHECKPOINT-A3-2026-08-30.md`.
- Current pre-generation rejection:
  `ruling/SPARRING-VERDICT-DUCKTYPER-D5-CHECKPOINT-A4-PREGEN-2026-08-30.md`.
- Rejected published candidate:
  DuckTyper `1db9b92798a4cb72a8da326a7425d4187e93f195`.
- Current lawful source base:
  DuckTyper `661cc81937c8692b2d607e2bd1483d2268fcfddb`.
- Current experimental test:
  `packages/render-remotion/tests/worldPropBaseline.test.ts`, SHA-256
  `e37be0840593b8fb750e71c076111b910608e8409fb2b0850d35cd0008bbc5cd`
  at packet preparation.

## 15. Hold and resume pointer

Until the operator returns the Principal's answer and Sparring issues the
reconciled ruling:

- do not generate the checkpoint-A manifest;
- do not commit or publish A4;
- do not begin checkpoint B;
- do not run the full RULING-383 production sequence;
- do not render Fixture 994 or Episode 004;
- do not update or review the held PR based on this work.

Resume by comparing the Principal's cited claims with the standards and live
repository capabilities, then mint one ruling that explicitly chooses the
measurement oracle, runtime architecture, three-format contract, dependency
boundary, prototype gate, and fate of the current handwritten A4 evaluator.

All decisions and ruling requests from this consultation are captured in this
packet: yes.
