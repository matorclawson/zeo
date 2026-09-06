---
brief: ducktyper-sparring-ir-bible
n: 01
slug: phase1-rigging-recon
project: ducktyper
genre: brief
created: '2026-09-06'
updated: '2026-09-06'
status: ACTIVE
prepared_by: 'Sparring (DuckTyper) dts4, profrod-ai'
requested_by: >-
  Operator, 2026-09-06: divide the IR work into phases, each doing hard recon on hard
  bytes, accumulate evidence per phase, then produce a mega "IR bible" that survives
  any one context and brings everything together, including rigging.
provenance: >-
  PHASE 1 of N. Hard-byte recon of rodriveracom/modular-character-studio @6d10bb9
  (MIT / CC0), read directly from the working tree — schema, scene format, rig engine.
  Cross-read against ducktyper origin/main da2c5895. No claim here is taken from the
  announcement post; every structural claim was read off the repository.
---

# IR Bible — Phase 1: rigging recon (modular-character-studio)

**Execution model: AGENT (RULING-206).** Sparring `dts4`.

## 0 — where this sits, and what it is not

The Operator asked for **phased hard-byte recon accumulating into an IR bible** that survives
any one context. This is **Phase 1 of that program: rigging**, chosen first because rigging
materially changes the IR and because a concrete reference implementation just became
available.

**This is recon, not adoption.** No SOW, no dispatch, no code. **It is also not an endorsement
of importing this codebase** — §7 states what I did not evaluate.

**Phase plan** (proposed; the Operator owns the order):

| Phase | Subject | Status |
|---|---|---|
| **1** | **Rigging — MCS as reference implementation** | **THIS DOCUMENT** |
| 2 | Composition geometry — internal machinery + D5 painted bounds | partly covered by `ir-expressiveness-recon-r2`; needs its own pass |
| 3 | Timing, pacing, audio/visual sync | opened by r2 §4; unfinished |
| 4 | External prior art, sourced (safe-area specs, WCAG, layout trees) | **r2 §7, explicitly UNFINISHED — the largest open gap** |
| 5 | Compiler/materializer audit; other surfaces (hud, comic-slides) | never opened |
| 6 | **The IR Bible** — synthesis of 1–5 into one implementable contract | after the phases, not before |

**The bible must be written from accumulated phase evidence, not from memory.** That is the
Operator's own stated requirement and it is also the defect that produced r1's withdrawn §8.2:
I proposed a geometry contract without having surveyed the corpus first.

## 1 — attestation scope

Everything below is `[BYTES-READ]` from `~/code/rodriveracom/modular-character-studio` at
`6d10bb9`, or `[MEASURED]`. **I did not run the studio, render anything with it, or execute its
tests.** I read its schema, its scene format, and the shape of its engine. Claims about
*quality* of output are outside what I checked.

## 2 — what MCS actually is [BYTES-READ]

    262 tracked files · TypeScript (src/) + Swift (Sources/, Package.swift) + Vite
    MIT license on tools, CC0 on assets (LICENSE, ASSETS-LICENSE.md, CC0-1.0.txt)
    HEAD 6d10bb9

    src/rig/  — 4,603 lines, 16 modules:
      schema.ts     884   validation + normalization gate
      clip-poses.ts 1139  authored pose data
      tracks.ts     450   animation tracks
      clips.ts      437   clip assembly
      types.ts      408   the type vocabulary
      skeleton.ts   277   hierarchy evaluation
      mesh.ts       267   mesh deformation
      grip.ts       179   hand/grip solving
      ik.ts         130   inverse kinematics
      matrix.ts      58   affine math
      fit.ts / angles.ts / bow-reload.ts / equipment-lines.ts / json.ts / index.ts

**This is a complete, self-contained 2D rig engine with its own IR**, not a demo.

## 3 — the scene format, which is the part that matters to us

`project/scene.json`, 126,605 bytes [BYTES-READ]:

    format: "modular-character-studio-scene-v1"      <- VERSIONED
    canvas: { "width": 1254, "height": 1254 }        <- CANVAS IS IN THE ARTIFACT
    bones:  26 (list)
    layers: 38
    boneKeyframes / wristKeyframes / expressionKeyframes
    activeProfile + per-slot equipment options (chest, arms, boots, headgear, quiver)

### 3a — bones: a real hierarchy with per-profile bind transforms

    { "id": "root", "label": "root", "parent": null,
      "bindByProfile": {
        "maleV1":   { "x":600, "y":1190, "rotation":0, "scaleX":1, "scaleY":1 },
        "femaleV1": { "x":600, "y":1190, "rotation":0, "scaleX":1, "scaleY":1 } } }

`parent` gives a tree; `bindByProfile` gives **full affine placement per body profile**.

### 3b — layers: art bound to bones, with pivots and explicit draw order

    { "id": "hairBack", "group": "Head", "bone": "head",
      "assetByProfile": { "maleV1": "Layers/Head/standardizedV1/maleV1/hairBack.png", ... },
      "bindByProfile": { "maleV1": { "x":-15, "y":-40, "rotation":0,
                                     "scaleX":1.3973, "scaleY":1.3973,
                                     "pivotX":0.5, "pivotY":0.5 }, ... },
      "drawOrder": 10, "visible": true }

**Three things DuckTyper's IR does not have, all present here:** a **pivot**, a full affine
**bind**, and **`drawOrder` as data** — z-ordering is a number in the artifact, not renderer
convention.

### 3c — animation keyed on PHASE, not frames

    "sneakAttack": {
      "upperArmR": [ {"phase":0,      "x":0,"y":0,"rotation":0},
                     {"phase":0.4,    "x":0,"y":0,"rotation":5.89},
                     {"phase":0.5217, "x":0,"y":0,"rotation":7.455},
                     {"phase":0.72,   "x":0,"y":0,"rotation":2.269},
                     {"phase":1,      "x":0,"y":0,"rotation":0} ],
      "lowerArmR": [ ... ] }

**`phase` is normalized 0..1 — the animation is DURATION-INDEPENDENT.** Three named clips
exist: `sneakAttack`, `idle`, `staffIdle`.

**This is directly relevant to a defect I filed in r2.** DuckTyper's display-prop scroll couples
motion to a fixed rate, so long content scrolls for 842s (r2 §F1 lineage). Phase-keyed motion
separates *what the motion is* from *how long it takes*, which is the structurally correct
split and one we do not currently have for character action.

### 3d — the schema is a fail-closed normalizing gate [BYTES-READ]

`src/rig/schema.ts` header, verbatim:

    "This is the gate every save passes through, so it is deliberately strict:
     bounded numbers, relative-only asset paths, bones that must follow their
     parents, and mesh/grip/cutout data only on the layers that can carry it.
     It also normalizes — sorting keys by phase, promoting legacy grip channels
     onto the shared per-held-class tracks ... so what reaches disk is already canonical."

**Bounded numbers. Relative-only asset paths. Parent-ordering enforced. Canonical on disk.**
That is the discipline this corpus keeps arriving at independently — fail closed, and normalize
so the artifact is canonical rather than merely valid.

## 4 — why this matters to the DuckTyper IR, precisely

r2's central finding was: **the DuckTyper IR is metric in TIME and symbolic in SPACE.** MCS is
metric in BOTH, and its scene format is a worked example of the exact contract r2 could only
describe abstractly.

| Capability | DuckTyper episode IR | MCS scene-v1 |
|---|---|---|
| Canvas in the artifact | **absent** | `canvas{width,height}` |
| Element placement | `z.enum` token (`left`, `sm`) | full affine `{x,y,rotation,scaleX,scaleY}` |
| Pivot / anchor | absent | `pivotX/pivotY` per layer |
| Z-order | renderer convention | **`drawOrder` as data** |
| Skeleton / articulation | **none** — `action` is an enum of 4 | 26-bone tree with `parent` |
| Animation | `action: "idle"\|"speaking"\|…` | phase-keyed per-bone tracks |
| Variant/profile handling | `variant: string` | `bindByProfile` + `assetByProfile` |
| Format versioning | `schemaVersion` present | `format: "…-scene-v1"` |
| Validation posture | zod `.strict()` (good) | strict **+ normalizing** |

**The asymmetry is stark on articulation.** DuckTyper characters have
`ACTIONS = ["idle","speaking","rope-jumping","flinch"]` — **four whole-body states, selected as
a token.** MCS has a 26-bone hierarchy with per-bone phase tracks. That difference *is* the
"ultra polished" gap the Operator named: our animation vocabulary is 4 symbols wide.

## 5 — what rigging would change in the IR, stated as consequences not proposals

Recording consequences for the bible; **none of these is a recommendation yet.**

1. **Character identity splits into skeleton + skin + pose.** Today `ResolvedCharacterSchema`
   is one flat record. A rig makes it a *composition* — skeleton (shared), layer bindings
   (per-variant), pose (per-moment).
2. **`action` stops being an enum and becomes a clip reference + phase.** Four tokens cannot
   address a rig. This also makes action *composable* with duration, per §3c.
3. **Geometry arrives for free, and it is the DERIVED kind r2's reviewers demanded.** Bone
   transforms + layer binds + pivots yield real boxes — but note the Steward's C1 still binds:
   **a computed layout box is not painted-support evidence.** A rig makes the layout box
   *better*, not sufficient. **The D5 qualified-hull requirement survives rigging.**
4. **Draw order becomes data.** Currently implicit in renderer structure; MCS shows it as a
   number, which makes occlusion *ordering* checkable — distinct from candidate collision.
5. **Per-profile binds generalize to per-brand/per-aspect.** `bindByProfile` for male/female is
   structurally the same problem as our per-aspect-ratio and per-brand variance.
6. **The IR gets a second time axis.** Today: moment `startMs/endMs`. With rigs: moment time
   AND intra-clip phase. **This directly touches r2 §3d's unresolved temporal quantifier** —
   containment through motion becomes computable *because the pose at any phase is derivable*,
   rather than needing sampled renders.

**Point 6 is the strongest argument for rigging beyond visual quality:** it makes the hardest
open question in r2 tractable.

## 6 — honest risk assessment

- **Scope.** MCS is a chibi game-character rig with equipment slots. DuckTyper characters are
  comic cast with speech bubbles, props, and multi-brand variance. **The scene format is a
  reference, not a drop-in.** Some concepts (quiver slots, grip solving) do not transfer.
- **Asset pipeline cost is the real cost, not the engine.** MCS's 110 `project/` files are
  per-part PNGs (`upperArmInside`, `forearmOutside`, `handOpenL`…). **Rigging requires our art
  to be decomposed into parts.** Our cast art is currently whole-figure SVG. That is a
  materially larger program than adopting a schema, and it interacts directly with the
  single-asset-store work already in flight.
- **This does not remove the D5 painted-bounds requirement** (§5.3). Anyone reading "rigging
  gives us geometry" as "we can now compute containment" would repeat r1's withdrawn §8.2.
- **Two engines is the failure mode.** If a rig lands beside the existing
  `characterLayout.ts` / `CompositionObstacle` machinery without consolidation, we get the same
  divergence r2 §3a/§3b documents twice over.

## 7 — what I did NOT check, and it is a lot

- **Did not run it.** No build, no render, no test execution. Correctness and output quality
  are unverified by me.
- **Did not read** `clip-poses.ts` (1139 lines), `tracks.ts`, `clips.ts`, `mesh.ts`, `ik.ts`, or
  `grip.ts` in detail — only their existence and size.
- **Did not evaluate the Swift/iOS side** (`Sources/`, `Package.swift`) or the runtime claims.
- **Did not assess licence compatibility in depth** beyond reading that MIT + CC0 files exist.
- **Did not compare against alternatives** — Spine, DragonBones, Rive, Live2D. **A recon that
  examines one option and calls it the answer is the §7 failure r2 was already corrected for.**
  Phase 4 must cover these.

## 8 — Phase 1 finding

**A complete, MIT-licensed, versioned 2D rig IR exists and is readable, and it is metric in
exactly the dimensions DuckTyper's episode IR is symbolic: canvas, affine placement, pivots,
draw order, skeletal articulation, and phase-keyed duration-independent animation. It also
independently arrives at the same fail-closed, normalize-on-write discipline this corpus keeps
converging on. It is a strong reference for the bible's character/animation chapter — and it
neither removes the painted-bounds requirement nor addresses the asset-decomposition cost,
which is the real expense of rigging.**

---

**Filed, not said.** Sparring (ducktyper) `dts4` — `profrod-ai` — 2026-09-06
