---
ruling: 400
title: "Renderer-grounded painted containment"
authority: sparring
scope: "project:ducktyper"
status: ACTIVE
landing_commit: self
binds: [ducktyper/master, ducktyper/llmals-shared-episode-world-bubble-contract]
genre: ruling
created: 2026-08-30
updated: 2026-08-30
requested_by: "operator directive 2026-08-30 after multi-round Principal and Steward review"
---

# RULING-400 — Renderer-grounded painted containment

## 0 — Verdict and disposition

**VERDICT: MODIFY AND RATIFY.** The multi-round Principal/Steward conclusion is
architecturally correct and is adopted with the byte-grounded qualifications in
this ruling.

DuckTyper shall stop A4 permanently in its present architectural form. The
uncommitted regex/XML/path/filter evaluator shall not generate a manifest,
shall not become a production or test oracle, and shall not be narrowed and
renamed as if that made it renderer-correct.

DuckTyper shall instead build one bounded, falsifiable D5 replacement
prototype with:

1. production-pinned Chromium/Remotion raster qualification as the
   authoritative measurement of quantized painted support;
2. a compact renderer-derived support hull plus diagnostic AABB, reused only
   after an explicit paint-class proof;
3. a small deterministic affine/constraint solver that consumes no new random
   draws; and
4. an independent production-context raster verification of the corrected,
   already-materialized scene.

The prototype adds no dependency, generates no full baseline, authorizes no
checkpoint B/runtime resolver, and is not Fixture 994 or Episode 004 evidence.
RULING-383 remains the first production gate. Fixture 994 remains REJECTED;
D6, full qualification, renders, E04 and held PR work remain stopped.

## 1 — Asking record and review boundary

This ruling closes the external consultation requested by:

- `ducktyper-painted-bounds-principal-research-SOW-01-2026-08-30.md`;
- `ducktyper-painted-bounds-principal-research-SOW-02-platform-profile-amendment-2026-08-30.md`; and
- `ducktyper-painted-bounds-principal-research-SOW-03-live-ground-and-failed-prototype-2026-08-30.md`.

The returned memorandum is Principal advisory research, version 4, after
multiple Principal and Steward correction rounds. It is not itself a ruling,
dependency grant, source-change grant, baseline acceptance or render verdict.
This filing is the binding reconciliation against DuckTyper bytes.

The review read the current experimental A4 worktree at exact DuckTyper head:

```text
661cc81937c8692b2d607e2bd1483d2268fcfddb
```

The tree contains exactly three untracked test/config files:

| Path | Lines | SHA-256 |
| --- | ---: | --- |
| `packages/render-remotion/vitest.config.ts` | 52 | `0cfdb830e5986be694824606f3eac5c83e735f49d5695b279e69b39d74ec4491` |
| `packages/render-remotion/tests/tsconfig.json` | 4 | `8aad562071fb0f5cedada1e4d09960a6357e5130303da7787c0a5408d79c61f3` |
| `packages/render-remotion/tests/worldPropBaseline.test.ts` | 458 | `e37be0840593b8fb750e71c076111b910608e8409fb2b0850d35cd0008bbc5cd` |

The proposed manifest remains absent. No current A4 byte is accepted as a
painted-bounds oracle by this ruling.

## 2 — Hard-byte findings

### 2.1 A4 is a second renderer and false-green risk

At exact `661cc819...`, the A4 test:

- renders React to static markup, then tokenizes markup with regular
  expressions (`worldPropBaseline.test.ts:201-221`, `307-318`);
- uses element/attribute allowlists (`223-234`, `285-301`);
- permits `M/L/C/Q/Z` path letters, extracts all numbers, and alternates them
  into x/y lists without command arity, current point, subpaths, relative
  coordinates or curve extrema (`258-270`);
- implements only translate, scale and rotate in a handwritten matrix parser
  (`279-283`);
- expands paint by `ancestorBlur * 3 + strokeWidth / 2` after transforming
  primitive AABB corners (`323-331`);
- hashes anonymous `kind` object literals and separately maintains a manual
  four-family case map (`336-372`); and
- writes the fixture that the same test later compares (`426-440`).

Those bytes prove the Principal's central diagnosis. The instrument duplicates
an open-ended subset of browser paint semantics while its tests cover only the
subset the instrument knows to name. More evaluator work increases both the
implementation and the circular proof obligation. The historical WallPanel
RED remains valid; a manifest derived from A4 does not.

### 2.2 Production paint is context-sensitive in current code

The real renderer does not paint only a local prop primitive. `renderElement`
wraps each prop in placement, uniform scale/reflection and opacity; applies a
CSS blur on an ancestor group; may insert a lane-tint SVG filter with an
explicit filter region; and, in depth mode, derives scale and blur from y while
painting a contact-shadow ellipse outside the inner prop group. NarrativeStage
then mounts background and foreground props in separate full-stage SVGs using
`preserveAspectRatio="xMidYMax slice"`
(`worldProps.tsx`, `NarrativeStage.tsx:475-527`).

Therefore a local geometric rectangle is not automatically the shipped paint
extent. Effect placement, ancestor transforms, filter regions, depth and stage
projection are part of the measurement key or classification proof.

### 2.3 The required raster building blocks already exist

The locked tree already contains:

```text
remotion             4.0.462
@remotion/renderer   4.0.462
playwright            1.62.1
sharp                 0.34.5
@resvg/resvg-js       2.6.2
```

The Studio invokes the real `remotion still` path over episode IR
(`apps/studio-web/src/server/compositionStill.ts:31-164`). Render diagnostics
already decode PNGs with Sharp to fixed raw RGBA, hash decoded pixels, and
compute changed-pixel bounds
(`packages/render-diagnostics/src/core/frame-hash.ts:145-178`,
`pixel-diff.ts:30-57`).

The replacement prototype therefore requires no new package. Resvg is already
locked at `2.6.2`, whose package-lock license is MPL-2.0; it may be used only as
a differential witness after its actual locked license and binary boundary are
recorded. It is not the Chromium product oracle.

### 2.4 The five-profile/four-geometry contract is not yet implemented

SOW-02 and SOW-03 correctly bind these delivery profiles:

| Delivery profile | Canonical geometry |
| --- | ---: |
| `youtube-vertical` | 1080x1920 |
| `instagram-reels` | 1080x1920 |
| `youtube-horizontal` | 1920x1080 |
| `linkedin-4x5` | 1080x1350 |
| `square-social` | 1080x1080 |

Current episode/world-stage types expose only `1x1`, `9x16` and `4x5`
(`packages/comic-primitives/src/tokens.ts:3-12`,
`NarrativeStage.tsx:47`, `apps/studio-web/src/server/compositionStill.ts:31-35`,
`packages/cli/src/commands/episode.ts:19-21`). `16x9` appears in broader render
and cover CLI surfaces but is not wired through the episode NarrativeStage
contract (`packages/cli/src/commands/render.ts:38`).

Thus the four-geometry matrix is a required destination, not an existing
capability. The prototype may add a diagnostic 16:9 composition seam within
its approved test boundary, but no completion claim may say production episode
16:9 is already shipped.

### 2.5 The target containment contract does not exist today

A source census found no typed `paintPolicy`, `supportHull`, `supportBox`,
`affine-local`, `context-raster`, `bleed-cover`, structured no-solution result,
or bounded correction loop in current packages/apps. Existing collision and
floor machinery is narrower. RULING-397's finding therefore remains: current
green tests do not prove final projected world-prop painted containment.

### 2.6 Canonical host identity needs a machine receipt

The operator binds canonical production rendering to logical host
`matormini`. Live host bytes currently report:

```text
hostname: matormini-01.local
macOS: 26.3 build 25D125
```

The current interactive shell reports Node `v26.7.0`, whereas governed D5
commands require the pinned Node `v24.19.0` executable. The prototype must emit
the complete renderer tuple from the actual render process, not infer it from
the login shell. Other desktops must invoke the canonical host rather than
mint independent baseline tuples.

## 3 — Adopted architecture

### 3.1 Authority split

The following ownership is binding:

- **Chromium/Remotion raster:** authoritative for quantized pixels DuckTyper
  actually paints under one exact production tuple.
- **DuckTyper analytic layer:** authoritative only for typed affine projection,
  hull support queries, constraint intersection, deterministic minimum
  translation and structured refusal.
- **Production-context raster verifier:** independently determines whether the
  corrected materialized scene satisfies its policy.
- **DOM hashes, `getBBox()`, client rectangles, computed CTMs and resvg:**
  diagnostics and differential witnesses only. None overrides a valid
  production-raster failure.

### 3.2 Three paint classes

Every effective prop context must fail closed into exactly one class:

1. `affine-local`: relevant paint is proved affine-covariant throughout a
   declared transform domain. Store a local raster support hull plus AABB and
   project it analytically.
2. `parametric-qualified`: bounded discrete or continuous parameters affect
   paint. Store qualified boundary/discrete cases or a separately proved
   conservative formula; unknown values refuse.
3. `context-raster`: screen/viewport-dependent, backdrop/inter-layer,
   non-scaling, temporally unresolved or otherwise unproved paint. Measure the
   complete effective production context and cache only by its complete key.

New/unknown paint defaults to `context-raster`. Reuse is earned; it is never
assumed. A fitted `extent(s)=a*s+b` relation is an optional bounded experiment,
not a universal law and not permission to extrapolate.

### 3.3 Support representation and rounding

Qualification stores:

- a diagnostic AABB; and
- a deterministic convex hull enclosing all four corners of every occupied
  raster pixel cell, not merely pixel centers.

Hard physical containment uses every decoded pixel with alpha at least 1 in an
8-bit RGBA image, dilated by separately recorded terms for raster
quantization, measured repeatability, projection rounding and product margin.
A higher alpha threshold may be reported as a perceptual diagnostic but cannot
legalize nonzero paint outside a hard physical boundary unless the operator
later rules a different explicit ink policy.

Support minima round outward/down and maxima outward/up. Safe-rectangle minima
round inward/up and maxima inward/down.

### 3.4 Deterministic containment solver

Placement correction is a pure function of the already-materialized scene.
It consumes zero RNG and does not choose a new seed, redraw, delete a prop or
special-case a fixture, episode, clock, format or seed.

For axis-aligned viewport translation, project zero into the feasible x and y
translation intervals. For a general pre-projection affine correction, solve
the bounded two-variable convex feasibility problem with a deterministic
tie-break. No general optimization dependency is authorized.

Oversize, prohibited axis, correction cap, unknown context, incomplete probe,
oracle disagreement, temporal uncertainty, non-convergence, or an induced
collision/floor violation returns a stable structured refusal. It is never
silently clamped or handed to an order-dependent redraw.

If a `context-raster` prop is not proved translation-equivariant, correction
must remeasure the same materialized scene in a bounded deterministic loop.
Exceeding the recorded cap refuses as `CORRECTION_NON_CONVERGENT`. A new
collision/floor failure refuses as `CORRECTION_INDUCES_COLLISION`.

### 3.5 Policy and delivery separation

The runtime design shall distinguish:

- physical viewport;
- platform UI-safe area;
- editorial safe area; and
- bleed/coverage obligations.

Policy is typed as `contain`, `bleed-cover`, or
`unrestricted-atmosphere`, with explicit hard-inside/must-cover rectangles,
allowed correction axes and optional correction cap. Missing or contradictory
policy refuses. Background bleed has a coverage obligation; it is not exempt
from geometry merely because it may cross a crop boundary.

YouTube vertical and Instagram Reels remain distinct delivery profiles even
when they share 1080x1920 geometry. LinkedIn 4:5 remains in scope. Every
geometry is qualified at its canonical size and a second resolution including
an odd/fractional projection case. Prop-scale and output-resolution
metamorphics are separate tests.

## 4 — Bounded replacement prototype

The next authorized work is **D5-P, prototype only**, rooted from the accepted
clean source ground after Master reconciles the active branch. It may use only
existing Remotion/Chromium, Sharp and repository test/config facilities. It may
not add a dependency, change production placement, generate a full baseline,
or begin checkpoint B.

### 4.1 Required core cases

The prototype contains six named production-grounded cases:

1. historical overflowing `WallPanel variant=clock` at its exact Fixture 994
   values;
2. the same WallPanel with real ancestor blur placement;
3. a pivot-rotated quadratic/cubic path with nontrivial stroke, cap and join;
4. an asymmetric prop under reflection, uniform scale and anisotropic scale;
5. a contact shadow in its real filter/compositing context; and
6. a full-stage intentional bleed element.

The historical `1094.686px` edge remains evidence for the failed nominal model
and failure direction. It is not the expected raster answer.

### 4.2 Prototype sequence and review gates

Master shall execute one bounded packet at a time under RULING-398's evidence
clock:

#### D5-P0 — tuple and source census

- Emit the exact `matormini` render tuple from the render process: host, OS,
  Node, Remotion, Chromium executable/revision/digest, mode/backend, DPR, color
  profile, Sharp/libvips, fonts, assets, lockfile and harness version.
- Symbol-resolve every current world-prop producer and post-generation mutation
  path; census masks, clips, shared IDs, blend/backdrop effects, CSS
  containment, external assets, ancestor clipping and temporal paint.
- Return a read-only receipt and benchmark budget proposal. No source mutation.

#### D5-P1 — raster oracle and capture extent

- Render the real prop component and ancestor paint context on a transparent
  lossless diagnostic surface through the production Remotion browser path.
- Decode raw RGBA, calculate support box, material diagnostic, pixel-cell hull,
  AABB, guard state, decoded-pixel hash and complete receipt.
- Establish same-process and fresh-process determinism.
- Catch the historical WallPanel failure without imposing the nominal answer.
- Validate isolation against paired production-context visible versus
  `visibility:hidden` renders over one already-materialized scene.
- Use gap-free diagonal translated fixed-size probes for off-frame support only
  after proving the wrapper does not change containing blocks, stacking, CTMs,
  viewport inputs, object-bbox resources or paint. Four diagonal probes are
  sufficient only while their union covers the complete dilated rectangle and
  `p <= min(W,H)/2`; otherwise tile gap-free or refuse.
- An alpha-contacting outer guard, missing expected prop identity, coverage gap
  or changed production context is RED, not a guessed bound.

Sparring reviews P1 before reuse classification or solver work.

#### D5-P2 — classification, hull projection and solver

- Classify the six cases under the three-class contract.
- Exercise transform/effect ordering, pivot rotation, reflection, uniform and
  anisotropic scale, inverse affine round-trip and isolated-versus-production
  projection.
- Add pure hull/projection/solver/no-solution tests.
- Add policy-attributed closed-loop verification that distinguishes `contain`
  from `bleed-cover`, detects disappeared/offscreen props, attributes the
  offender, remeasures position-sensitive cases, and revalidates collision and
  floor invariants.
- Mutate/remove one producer registration and prove the completeness census
  fails closed.

Sparring reviews P2 before format expansion or cadence acceptance.

#### D5-P3 — formats, temporal proof and benchmark

- Run all four geometries at canonical and secondary/awkward resolutions.
- Prove bounded normalized convergence under output scale; separately test prop
  scale.
- Classify animation as static, finite-keyframe, certified swept affine, or
  frame-complete context raster. Finite samples alone may not invent a global
  Lipschitz bound.
- Benchmark browser startup, single case, atlas, paired production delta,
  policy-attributed scene verification, decode/scan and hull construction.
- Atlas cells may not use paint/content/strict containment or other clipping;
  prove guard bands, unique resource IDs, permutation stability and
  single-case equality.

Only after P0-P3 pass and Sparring accepts their receipts may Master request a
new ruling for a reviewed baseline design and runtime checkpoint B.

## 5 — Preservation and retirement of A4

The current A4 files remain uncommitted and shall not be rescued into a source
commit. They also shall not be deleted before their paid evidence is durable.

Master's first resting successor shall inventory the three exact hashes in
section 1 and identify which evidence survives in the replacement:

- historical WallPanel RED;
- adversarial fixtures for nested translation/scale, reflection, pivot
  rotation, relative/curved paths, stroke, blur, unknown vocabulary and
  producer drift;
- canonical DOM hashes as secondary drift signals; and
- pure renderer-independent affine/solver tests.

After those obligations are incorporated into P0/P1 fixtures or a durable
receipt, Master may abandon the three uncommitted A4 files and prune the
replacement worktree. The regex parser, manual path bounds, allowlist
vocabulary, `blur * 3` expansion, filter pretense and handwritten baseline
generator do not survive.

The rejected commits `1db9b927...` and its earlier evidence remain immutable
historical artifacts. They are not bases for new implementation.

## 6 — Reconciliation with prior rulings

1. **RULING-383 remains first.** Nothing here is Fixture 994, E04, PR or release
   acceptance. Exact-head `make verify`, fresh Fixture 994 evidence and
   operator eyes/ears still precede E04 and PR review.
2. **RULING-397 is modified at the implementation-shape level, not the goal.**
   Its generic containment requirement and historical RED remain binding. Its
   phrase “small shared projection/envelope seam” is now implemented through
   the raster-qualified support/hull and small solver; it must not be read as
   authority to complete A4.
3. **RULING-398 remains the execution control.** One packet at a time,
   60-minute evidence heartbeat, two-hour durable checkpoint, and Sparring
   reviews between P1/P2/P3. Master summaries never substitute for byte review.
4. **RULING-396 remains the later verification architecture.** P0-P3 produce
   evidence for its render lane; they do not create a second accepted manifest
   or skip its reviewed baseline-governance requirements.
5. **SOW-20 through SOW-27 are preserved as design history but superseded for
   checkpoint A.** D5-I's authorization to generate the handwritten evaluator
   baseline is revoked by this later byte-grounded ruling. Accepted finite-case,
   producer, context, determinism and A-before-B obligations carry forward
   where they do not conflict.

## 7 — Must-not invariants

DuckTyper MUST NOT:

- generate or accept A4's manifest;
- implement general SVG/XML/path/filter painted bounds in a test or resolver;
- let DOM geometry, client rectangles, resvg or analytic bounds override a
  production-raster failure;
- call `blur * 3`, `3 sigma`, a root-scale screen, or a fixed probe distance a
  proof of finite capture;
- certify physical containment from a physical-size raster that can clip or
  omit the offending prop;
- combine contain and deliberate bleed into an unattributed alpha verdict;
- generate and accept a baseline in the same change;
- treat sampled seeds as exhaustive producer-domain proof;
- treat repeat renders as proof that isolation matches production context;
- infer a global temporal bound from finite raster samples;
- use fixture, clock, episode, seed, brand, delivery or aspect-ratio exceptions;
- change RNG draws or seeded-layout distribution without a separate ruling;
- move canonical rendering off `matormini` without tuple requalification and a
  reviewed baseline migration; or
- describe computational evidence as operator picture/audio acceptance.

## 8 — Required resting successor and immediate next act

Master shall file one append-only successor in
`projects/ducktyper/sow/llmals-shared-episode-world-bubble-contract/` that:

1. cites RULING-400 and closes SOW-27's handwritten checkpoint-A authority;
2. records the exact A4 worktree/head/path/hash inventory from section 1;
3. marks A4 manifest generation permanently prohibited;
4. names D5-P0 as the sole next active packet;
5. retains every RULING-383/RULING-397 hold; and
6. starts no DuckTyper mutation until Sparring accepts the P0 read-only census.

**DISPOSITION: PRINCIPAL/STEWARD V4 MODIFIED AND RATIFIED; A4 ORACLE STOPPED;
PRODUCTION CHROMIUM RASTER QUALIFICATION, PROVED SUPPORT REUSE, DETERMINISTIC
SOLVER AND INDEPENDENT CLOSED-LOOP RASTER VERIFICATION ADOPTED; D5-P0 ONLY
AUTHORIZED; RULING-383 AND ALL LATER HOLDS RETAINED.**

— SPARRING, 2026-08-30. The renderer measures; the model predicts and corrects;
an independent production-context raster pass verifies.
