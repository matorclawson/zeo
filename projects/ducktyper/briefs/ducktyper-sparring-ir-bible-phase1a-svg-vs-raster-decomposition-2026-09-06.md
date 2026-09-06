---
brief: ducktyper-sparring-ir-bible
n: 02
slug: phase1a-svg-vs-raster-decomposition
project: ducktyper
genre: brief
created: '2026-09-06'
updated: '2026-09-06'
status: ACTIVE
prepared_by: 'Sparring (DuckTyper) dts4, profrod-ai'
requested_by: >-
  Operator, 2026-09-06 — testing the claim that SVG is a strictly stronger rigging
  substrate than PNG, that MCS's raster parts are a tool limitation rather than a
  design choice, and that our characters can be decomposed the same way.
provenance: >-
  PHASE 1a, extending Phase 1. Measured directly on ducktyper origin/main da2c5895
  cast SVGs and on rodriveracom/modular-character-studio @6d10bb9 prompt records.
  Every number below was computed, not estimated.
---

# IR Bible — Phase 1a: SVG vs raster as a rigging substrate

**Execution model: AGENT (RULING-206).** Sparring `dts4`.

## 0 — the claim under test

The Operator's position: *SVG is a much better rigging substrate than PNG — we can scale
freely, cut and remove elements, and the MCS author used raster only because their generators
(Nano Banana, Astra) cannot emit real SVG. That is their limitation, not a feature. No studio
works in raster rather than vectors.*

**Verdict: correct.**

**CORRECTION, 2026-09-06, by the Operator — this seat misread the claim.** My first draft
answered *"are our CURRENT SVGs suited for rigging?"* and reported a "qualification." **That
was not the claim.** The Operator: *"I am not arguing that our CURRENT svgs are suited for
this, I am saying that SVG as a format is superior, we will need to regenerate all our
individual svgs into an exploded diagram view and get each relevant body part."*

**The format argument and the current-asset state are independent, and I conflated them.**
§3's measurements stand as data — they characterise the assets we hold today — but they
qualify nothing about SVG-as-a-format, and framing them as a caveat to the Operator's position
was wrong. **Regeneration into exploded parts was the stated plan from the start; measuring
that today's whole-figure files are not already decomposed argues against nobody.**

The §3 numbers are in fact evidence FOR regenerating: 22.2 MB of 100%-duplicated whole-figure
variants is the cost of not having parts.

## 1 — what MCS's own prompts prove about their constraint [BYTES-READ]

`prompts/records/head-layers.md` is a **generation-time decomposition strategy** — the author
prompts an image model to emit a **6×3 chroma-key sheet** with 12 isolated parts, then slices
it arithmetically:

    "Divide the square canvas into a strict uniform grid of 6 equal columns by 3 equal rows …
     Keep all grid lines perfectly straight, axis-aligned, and evenly spaced so the sheet can
     be sliced arithmetically."
    "Background: perfectly flat solid #ff00ff magenta everywhere."
    Slicing: "cell width is S/6 and cell height S/3."

**Every one of those constraints exists to recover structure a raster generator cannot
express.** Chroma key substitutes for an alpha channel. A pixel grid substitutes for named
elements. Arithmetic slicing substitutes for a DOM query.

**Their own "accepted output" note is the proof the Operator's reading is right:**

    "The model laid it out as one assembled head in the top-left quadrant plus 12 painted grid
     cells rather than the requested merged 6x3 grid, so the cell rectangles are hard-coded in
     Scripts/build_female_head_layers_v2.py"

    "The standalone headBase skull is longer and narrower than the head painted in the
     assembled panel, so hair and face placement need editor tuning rather than a direct
     transfer."

**The generator did not obey the layout, so cell rectangles had to be hard-coded; and the
parts do not register against the assembly, so placement must be hand-tuned.** Both failures
are *impossible in SVG*, where a part is an addressable subtree with exact coordinates. **This
is a workaround for a generator limitation, documented by its own author as such. Not a
design choice.**

## 2 — where SVG is strictly stronger, on the specific rig operations

Against MCS scene-v1's actual needs (Phase 1 §3):

| Rig operation | Raster parts | Our SVG |
|---|---|---|
| Scale a part (`scaleX/scaleY`) | resamples; fixed at authored resolution | **exact at any scale** — one asset serves every aspect/delivery profile |
| Separate a part | re-generate + chroma-key + slice + hand-tune | **subtree selection** — exact, lossless, reversible |
| Pivot placement | eyeball against a bitmap | **computable from path geometry** |
| Per-part recolour / brand variance | new bitmap per variant | attribute change |
| Painted bounds (D5) | must be measured from pixels | **derivable from path data**, no render required |
| Storage of N variants | N full bitmaps | shared defs + deltas *(not how we store them today — §3)* |
| Seam handling | prompts demand "hidden overlap into surrounding skin" | not needed; geometry is exact |

**Line 5 is the most consequential and I want it flagged as a Phase-2 input, not a conclusion:**
D5 exists because *nominal* geometry diverged from *painted* extent by 14.686px. With SVG, a
part's true painted extent is a function of its path data, stroke widths, and filters —
**computable without rendering.** That may materially reduce the D5 qualification burden for
vector cast art. **It does not eliminate it** (filters, strokes and blurs still need care), and
saying otherwise would repeat r1's withdrawn §8.2. **Phase 2 must test this properly.**

## 3 — state of the CURRENT assets (not a qualification — see §0) [MEASURED]

`packages/assets/src/assets/quackster/quackster-default.svg` @ `da2c5895`:

    778,818 bytes
    1,726 <path>     1 <polygon>   1 <rect>   0 <image>   0 <use>
    <g> groups: 1
    ids: 5  — and they are 'Gradient1'..'Gradient4', 'quackster-v4-rhombus-cut'

**Zero raster (confirming the r2 census) — but also zero part semantics.** No `id="head"`, no
`id="eyeL"`, one flat group. The geometry is exact; the *structure* is absent.

### 3a — the cost of that, measured

> **SUPERSEDED by Phase 1b (`…phase1b-cast-geometry-census-2026-09-06.md`).** This section
> measured quackster and mator and generalised to "two variant classes." The full-cast census
> shows the high-share class is **exactly one file per character** (`*-blink`): **148 of 151
> non-base cast files share ~0% geometry with their base.** The duplication argument below is
> WITHDRAWN — the saving is 3 files, not a class. The correct finding is that there is no
> character model at all. Read Phase 1b.


    quackster-default.svg   778,818 B   1,726 paths
    quackster-blink.svg     779,237 B   1,728 paths

    paths byte-identical in both: 1,726 of 1,726  = 100.0%
    unique to blink: 2      unique to default: 0

**`blink` is `default` plus exactly two paths — stored as an entire second 779 KB file.**

    quackster: 40 SVG variants, 22.2 MB total

**That is the whole-figure-variant tax, quantified.** A rigged, parts-based representation
would store the shared 1,726 paths once and express `blink` as a two-path swap — which is
precisely MCS's `layers` + `assetByProfile` model, and precisely what our IR's
`variant: z.string()` cannot express.

**This strengthens the Operator's argument rather than weakening it:** the duplication is not
inherent to SVG, it is inherent to *whole-figure* assets. SVG makes the fix cheap; raster makes
it a re-generation program.

### 3b — so what does REGENERATION into exploded parts actually cost us?

**The Operator's stated plan is REGENERATION into an exploded-diagram view, one relevant body
part at a time — the same workflow MCS used, but emitting real SVG.** That is a program, and
this section scopes it rather than proposing an alternative.

**We already own most of the expensive machinery** [BYTES-READ], `packages/cast-art-pipeline/src/adapters/`:

    recraftImageAdapter.ts            image generation from a seed
    recraftVectorizeAdapter.ts        raster -> genuine SVG
    recraftRemoveBackgroundAdapter.ts background removal
    credentialCheck.ts

**And `recraftVectorizeAdapter.ts` already carries the admission gate this program needs** —
`verifyGenuineVector(svgBytes)`, described in its own comments as *"Real, structural check on
the downloaded bytes"* against art that is merely *"re-wrapped in an `<svg><image>` tag, which
is EXACTLY what every existing [asset] is."* **A regeneration program's central risk — getting
a raster wrapper back and calling it a vector part — already has a fail-closed check in this
repo.**

So the cost decomposes into three parts, only one of which is novel:

1. **Generation of exploded part sheets** — the MCS prompt pattern, adapted. Their record shows
   the failure modes to design against: a generator that ignores the requested layout, and
   parts that do not register against the assembly.
2. **Vectorization + admission** — existing adapter, existing structural gate.
3. **Part identity and registration** — **the novel work.** Each part needs a stable id, a
   pivot, and a bind transform that composites at 1:1 against the assembly. MCS's own note
   ("headBase skull is longer and narrower than the head painted in the assembled panel") is
   the warning: **registration is where raster pipelines lose, and where SVG should win,
   because a part's extent is derivable from its path data rather than eyeballed.**

**One asset worth keeping as a bridge, not a plan:** variant diffing on the CURRENT files
already isolates correct part boundaries mechanically — `default → blink` = exactly the two
eyelid paths, zero human judgement, 39 more variants available for this character. That will
not build a skeleton, but it is free evidence about which paths constitute a feature, and it
could validate a regenerated part against the art we already ship. **Phase 2 should test it as
a cross-check on regeneration, not as a substitute for it.**

## 4 — "no studio works in raster rather than vectors"

**Directionally right for 2D rigging; I want it stated precisely rather than as an absolute,
because the exceptions are informative.** Spine, DragonBones, Live2D and Rive all rig *raster*
atlases as their common path — but they do so because their inputs are painted bitmaps, and
they all then add mesh deformation to recover the scale-freedom vectors have natively. Rive is
explicitly vector-native. **The pattern is: rigging systems converge on resolution-independent
representation, and reach for meshes when the substrate cannot provide it.**

**We start where they are trying to arrive.** That is the accurate form of the claim, and it is
strong enough without needing the absolute. **A sourced comparison of these four is Phase 4 and
is still owed** — I have not evaluated them, and I am not going to let a good argument stand in
for that work.

## 5 — the three points the Operator settled

Recorded as accepted direction:

1. **Painted bounds are still required.** Unchanged by rigging or by SVG (§2, line 5).
2. **One engine, not two.** The rig must consolidate with the existing
   `characterLayout.ts` / `CompositionObstacle` machinery, not land beside it — otherwise it is
   r2 §3a/§3b's divergence defect a third time.
3. **Per-character time axis for movement and expression on scene** — confirming Phase 1 §5.6.
   Moment time, plus intra-clip phase, **per character**. This is what makes containment
   *through motion* derivable rather than sampled.

## 6 — Phase 1a finding

**SVG is the correct substrate for rigging and MCS's raster parts are a documented generator
limitation, not a design choice — their own prompt record shows hard-coded cell rectangles and
hand-tuned registration as the price. Every rig operation is exact and reversible in SVG, and
painted extent is derivable from path data rather than measured from pixels, which may reduce
the D5 burden (Phase 2 must test that). The plan is REGENERATION into exploded parts, and we
already own the expensive half: an image adapter, a vectorize adapter, and a fail-closed
`verifyGenuineVector` structural gate that rejects raster-wrapped fakes. The novel work is part
identity and registration. Today's whole-figure assets — 1,726 paths in one flat group, 22.2 MB
across 40 variants of one character, `blink` duplicating `default` 100% and differing by two
paths — are not an obstacle to that plan; they are the measured cost of not having done it.**

## 7 — what I did NOT check

- **Did not attempt a regeneration or a decomposition.** §3b scopes the program; it does not
  execute or cost it. The variant-diff bridge is an untested candidate cross-check.
- **Did not evaluate Spine / DragonBones / Rive / Live2D** beyond the shape of the argument in
  §4. **Phase 4 owes this and it is still the largest open gap.**
- **Did not measure other cast members** — Quackster only. Mator and ProfRod may differ.
- **Did not verify the painted-bounds claim in §2 line 5.** Stroke, filter and blur handling
  could weaken it. **Phase 2 must test it against the D5 chain before anyone relies on it.**
- **Did not run MCS or attempt an SVG port of scene-v1.**

---

**Filed, not said.** Sparring (ducktyper) `dts4` — `profrod-ai` — 2026-09-06
