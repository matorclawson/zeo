---
ruling: 397
title: "Fixture 994 lab scene coherence and viewport containment rejection"
authority: sparring
scope: "project:ducktyper"
status: ACTIVE
supersedes:
landing_commit: self
binds: [ducktyper/master, ducktyper/llmals-shared-episode-world-bubble-contract]
genre: ruling
created: 2026-08-29
updated: 2026-08-29
requested_by: "operator directive 2026-08-29 to reject Fixture 994, document the generic lab skyline and viewport-containment regressions, and retain the RULING-383 hold"
---

# RULING-397 — Fixture 994 lab scene coherence and viewport containment rejection

## 0 — Disposition

**FIXTURE 994 IS REJECTED. RULING-383 REMAINS OPEN.** The packet rendered from
published DuckTyper head
`2f2de9e47d5f52004af45ad78b80ba14641c72aa` is valid diagnostic evidence, but
it is not acceptable production evidence: the laboratory scene contains an
exterior `HorizonStrip`, and its clock `WallPanel` is clipped by the 9x16
viewport. Episode 004 and PR activity remain held.

The prior description of the integrated work as an indoor-lab repair is
superseded at the claim level by the bytes below. Code was integrated, but it
repairs a narrower E04 route and a narrower runtime-emitter collision regime;
it does not establish the generic scene-coherence or viewport-containment
properties that the acceptance claim required.

This ruling makes no finding about a person's intent. It records the exact
scope mismatch and binds the correction.

## 1 — Exact-head ground

### 1.1 The skyline is emitted by the generic lab recipe

[BYTES-READ] Fixture 994 `semantic-01` authors semantic
`environment: lab`. Its exact seed is `4040168956`, with partitioned-layer
budgets `{ anchored: 2, suspended: 1, orbital: 0 }`. Running the exact-head
`buildScene("lab", 4040168956, "9x16", ...)` path emits, in order:

```text
HorizonStrip
RetroScreen
ComputeStack
WallPanel variant=clock
```

[BYTES-READ] `packages/core/src/sceneEngine.ts` still places
`HorizonStrip` in `VARIANT_MAP.lab.fixed`. The laboratory also already owns a
lab-specific gradient, classic-wall atmosphere, tiled floor treatment, lab
prop pool and stage geometry. The skyline is therefore not a missing backdrop;
it is exterior vocabulary explicitly mixed into an indoor recipe.

[BYTES-READ] DuckTyper commit `a32f3ff6` titled `Keep Episode 004 lab
scenes indoors` changed only E04 content and its integration test. It remaps
named E04 moments from `scene: lab` to `scene: server-room` and proves that the
server-room recipe has no `HorizonStrip`. It does not change or test the generic
lab recipe. SOW-17 prohibits making Fixture/E04-specific placement exceptions;
RULING-383 section 4 requires generic composition and obstacle resolution.

[BYTES-READ] The defect was already recorded before this packet. The
worldprops architecture described indoor scenes as structurally below bar,
including a city skyline ghosting through a wall, and
`worldprops-SOW-25-restaufwand-1-3-4-landed-item-2-partial-fix-ruling-requested.md`
recorded the portrait viewport concern as out of scope rather than closed.

### 1.2 The clock is mathematically out of bounds

[BYTES-READ] The lab scene is authored in a `1080x500` viewBox. On a
1080x1920 canvas, `NarrativeStage` gives the SVG 55% canvas height and renders
it with `preserveAspectRatio="xMidYMax slice"`. The resulting scale is `2.112`,
the horizontal offset is `-600.48`, and only viewBox
`x in [284.318, 795.682]` is visible.

[BYTES-READ] Exact seed placement emits the clock panel at
`x=746.867461464554`, scale `0.9615145881474019`. `WallPanel` has a local
half-width of 58. Projected through the real slice transform, its painted
canvas envelope is:

```text
left  = 859.122px
right = 1094.686px
canvas right edge = 1080px
overflow = 14.686px
```

The rendered clipping is therefore the deterministic result of current
placement math, not a contact-sheet artifact or subjective taste call.

### 1.3 The existing anti-collision system does not cover this geometry

[BYTES-READ] `resolveRuntimeEmittersAgainstCast` relocates IR furniture and
IR props against settled cast hulls. `BubbleDispatcher` consumes those emitter
bounds for bubble placement and verification. Scene-engine world props such as
`WallPanel`, fixed elements such as `HorizonStrip`, the real viewBox-to-canvas
projection and viewport bounds are absent from that contract.

[BYTES-READ] Existing green tests reflect that narrower scope:

- the E04 regression proves the `server-room` remap, not a coherent lab;
- the generic skyline negative test covers `office`, not `lab`;
- the test named `the purified lab carries NO ether vocabulary` excludes a
  selected set of orbital kinds but does not forbid `HorizonStrip`;
- semantic-composition tests prove deterministic plans, required displays and
  runtime bubble obstacles, but do not project world-prop painted bounds onto
  the output viewport.

The green suite is valid for the properties it executes. It is false evidence
for the broader acceptance-ready claim.

## 2 — Binding generic repair

Master shall repair the shared scene contract, not either episode by exception:

1. An indoor `lab` scene must never emit exterior skyline vocabulary. Remove
   `HorizonStrip` from the canonical lab recipe and render the existing
   canonical lab interior/background treatment.
2. Fixture 994 may not be remapped to `server-room`, assigned a favorable seed,
   stripped of the clock, or given a moment-specific exception.
3. The E04 `lab -> server-room` workaround may not stand as evidence of generic
   closure. After the lab recipe is repaired, reconcile Prof Rod's Lab back to
   the canonical lab semantic unless a separately ruled room taxonomy requires
   a distinct authored environment.
4. Add a generic indoor-scene coherence contract. At minimum, the Fixture 994
   seed and a deterministic seed sweep must prove that lab scenes contain no
   exterior skyline element.

## 3 — Binding viewport containment

DuckTyper shall expose one pure viewBox-to-output projection consumed by
placement and verification. A production scene must fail before rendering when
any required painted envelope escapes its declared viewport safe bounds.

The focused RULING-383 repair must cover generated world props and fixed scene
elements in addition to the already-wired IR furniture, IR props, cast and
bubbles. It must use per-kind painted geometry, not a center-point check. The
exact Fixture 994 clock placement above is the mandatory historical RED case;
the corrected generic placement is the mandatory GREEN case.

No broad verification-harness rewrite is authorized ahead of RULING-383. A
small shared projection/envelope seam and its deterministic regression are the
bounded repair. The later manifest and render-lane integration remain governed
by RULING-396.

## 4 — Required evidence sequence

Before Fixture 994 can return for operator acceptance, Master must record:

1. an old-head RED proving both the lab `HorizonStrip` and the 14.686px clock
   overflow on exact `2f2de9e4`;
2. a corrected-head GREEN proving the generic lab-background invariant and
   projected painted-envelope containment;
3. focused Node 24 unit, type, lint and relevant real-render checks;
4. a clean exact-head `make verify` exit zero with full-log classification;
5. safe publication with live remote SHA equality; and
6. a fresh Fixture 994 MP4, complete midpoint/contact-sheet packet, decode,
   hash and audio evidence followed by explicit operator eyes/ears acceptance.

The rejected packet remains preserved as diagnostic RED evidence. It must not
be overwritten or represented as accepted. E04 follows only after the new
Fixture 994 packet is explicitly accepted. PR review follows only after a fresh
accepted E04 packet, as already required by RULING-383.

## 5 — Reconciliation with RULING-396

This failure is the first mandatory historical real-render case for
RULING-396's future `render` lane and geometric verification contract. It proves
the ruling's ground: DuckTyper owns substantial local test capital, but no
current instrument verifies the final composed geometry across scene-engine
world props, runtime emitters and the real output projection.

After RULING-383 closes, the verification census shall register:

- indoor scene-vocabulary coherence;
- projected world-prop and fixed-element viewport containment;
- the Fixture 994 skyline and clock old-head RED fixtures; and
- exact failure artifacts that identify the element, source bounds, transform,
  projected bounds and violated safe edge.

## 6 — Master accountability and next filing

Master's next SOW must cite this ruling, mark Fixture 994 rejected, retract the
acceptance-ready claim, identify the two missing contracts separately, and
name the exact repair head and proof paths when they exist. A summary that says
only `anti-collision is integrated` or `lab scenes are indoors` is insufficient;
it must identify which geometry families and scene variants the executed proof
covers.

**DISPOSITION: FIXTURE 994 REJECTED; GENERIC LAB SCENE COHERENCE AND PROJECTED
VIEWPORT CONTAINMENT REQUIRED; RULING-383, E04 AND PR HOLDS RETAINED.**

— SPARRING, 2026-08-29. The render overrules the narrower green instrument.
