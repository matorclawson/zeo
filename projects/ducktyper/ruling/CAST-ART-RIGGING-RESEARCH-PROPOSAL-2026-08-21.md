---
genre: research-proposal
from: research-stream
to: [ducktyper-master, cast-art-pipeline, cast-art-pipeline-recraft]
scope: project:ducktyper
created: 2026-08-21
status: DRAFT — routed for Sparring review, not yet ruled
extends: SPARRING-RULING-CAST-ART-PIPELINE-2026-08-20
---

# Cast Art Rigging Research Proposal — what output shape do we actually need for characters that MOVE?

## 0 — Scope note

This document does not re-litigate `SPARRING-RULING-CAST-ART-PIPELINE-2026-08-20`
(hereafter "the ruling"). It extends it: the ruling already named the load-bearing
distinction (VECTOR ≠ SEGMENTABLE ≠ RIGGABLE), already pre-committed a pilot
(Quackster, smallest surface, criteria a–e), and already pre-committed a failure mode
("if no candidate yields semantic parts, auto-vectorization is REFUTED for the rigging
goal"). Everything below sharpens that pilot with real research and reads the actual
`cast-art-pipeline` and render-side source rather than assuming. No product code was
written or modified to produce this document; `packages/cast-art-pipeline`,
`packages/comic-slides`, and `packages/comic-primitives` were read-only inputs.

---

## 1 — Executive summary

**Recommendation: a hybrid rig — sprite-swap for the face (mouth + eyes/blink,
already built) composed with a real bone/mesh skeleton for the body — is the right
target architecture, but it is NOT buildable from auto-vectorized output alone, and
track 1 (cast-wide vectorization) should stay HELD exactly as the ruling already
ordered.** The Quackster pilot the ruling already pre-committed should proceed, but
its own pre-committed failure mode is very likely to fire: no commercially available
auto-vectorizer or auto-tracer — Recraft included — performs semantic part
decomposition *of an existing raster*, and none perform occluded-geometry completion
(recovering the torso art hidden behind a raised arm) at production quality. This
is not a Recraft-specific gap; as of this research (August 2026) it is the subject
of active, unshipped academic work (SemLayer, AmodalSVG, LayerPeeler, "See-Through" —
all 2026 papers, none productized). Confidence: **high** on the negative claim (no
current AI tool does reliable semantic segmentation + occlusion completion of
*existing* raster art); **medium** on the positive recommendation (hybrid rig is the
right target) — medium because it depends on an artist-authored rig existing at all,
which is a real, uncosted line item this proposal surfaces rather than resolves.
**The good news, grounded in this repo's actual render code:** nothing about
track 2's already-shipped architecture (content-addressed cache, staging store,
palette gate) needs to change to serve this goal — see §4.

---

## 2 — The core technical question: what should we ask a generation tool for?

Three candidate output shapes were evaluated: (a) a sprite sheet (many expression/pose
cells packed into one image/file), (b) each expression generated as its own separate
seeded image (what track 2 already does today), (c) one base rigged character plus
generated *expression/pose deltas* consumed by a rig.

**(b), individually seeded generations, is already the right choice and should stay
the model — do not move to sprite sheets.** Two independent reasons converge:

1. **This repo's own render code cannot consume a sprite sheet without extra
   slicing work that buys nothing.** `CharacterRenderer.tsx` and
   `characterKinematics.ts` (`resolveActiveVariantForFrame`,
   `checkAssetExists`) resolve one full asset URL per frame and swap it in
   wholesale — there is no sprite-atlas/UV-rect consumer anywhere in
   `comic-primitives`. Landing sprite sheets would mean building a slicer
   *and* still ending up with N individually-addressable images before the
   renderer could use them — i.e., converting back to shape (b) as an extra
   step, not skipping it.
2. **The research on AI-generated sprite sheets is explicit that they are the
   *harder* consistency problem, not the easier one.** Style/proportion drift
   across cells in a single sheet generation is the headline failure mode
   reported across current sprite-sheet tooling (Scenario, Sprite Sheet
   Diffusion, and others) — precisely the palette/character-canon drift this
   repo's own palette gate exists to catch. Per-expression seeded generation,
   anchored to the same seed image and read against the same canonical
   `colors.json` profile every time, is the *more* consistent path, not a
   compromise.

(c) — a base rig plus generated deltas — is the real long-term target *if* a
skeleton/rig exists (§3), but no current commercial generation API (Recraft
included) exposes "generate a delta against this rig's bone state" as a
primitive. It is a description of the desired end-state animation data, not
a request you can currently make of an image model. Track 2 should keep
generating shape (b) — full, seeded, cached expression/pose images per the
existing architecture — and treat (c) as a future consumer of that same
output once a rig exists, not a different generation request to make today.

---

## 3 — Rigging/animation approach recommendation

Four approaches were researched against this pipeline's real constraint: it is a
**Remotion/React render pipeline**, not a general-purpose animation tool, and its
current character motion is 100% CSS-transform-driven sprite-swap (confirmed by
reading `CharacterRenderer.tsx` and `characterKinematics.ts` directly — see §3.4).

### 3.1 Bone/skeleton rigging (Spine / DragonBones / Rive-style)

Requires the character segmented into named parts (head, torso, upper/forearm,
hand, thigh/calf/foot per limb — the common "6+ layer, joint-cut" convention
industry tools converge on) plus a bone hierarchy and IK or FK animation on top.
Delivers real limb movement, weight-painted deformation at joints, and reusable
animation clips across characters sharing a rig topology (the "swappable
skins" pattern Unity's 2D Animation package documents). **This is the only
approach in this list that gets you actual body/limb movement** rather than
whole-body pose substitution. Cost: requires either hand-authored segmented
art (real illustrator time) or a tool that reliably segments existing art
into parts — which, per §3.3 below, does not currently exist at production
quality for this house style.

### 3.2 Shape/mesh morphing (blend-shape style, for blinking/mouth shapes)

At the SVG level this needs shape-compatible path topology between blend
targets — same number of points, same winding, ideally the same path
structure with only coordinates differing — so a renderer can interpolate
coordinates frame-by-frame (the same idea as facial blend shapes in 3D, ported
to 2D vector paths). This is a *reasonable* ask for small, bounded shapes
(an eye, a mouth) generated or hand-drawn specifically for that purpose,
but is not something a general vectorizer produces from an arbitrary raster —
"produce three mouth shapes with matching path topology" is a much narrower,
more tractable spec than "segment this whole character."

### 3.3 Sprite-swap / cel animation (what this pipeline already does today)

Discrete named variants (whole-body poses, or in Quackster's case, a
fixed body + three mouth-only overlays) swapped in wholesale. **Realistic
ceiling: this reads as "alive" for expression changes and discrete
action beats (the existing walk-in/walk-out/pop/flinch kinematics already
sell a lot of life through camera-space motion — offset, rotation, scale,
squash — layered on top of a static image), but it structurally cannot
produce continuous limb/body movement** — you'd need a combinatorial
explosion of whole-body pose art (every limb angle × every expression) to
fake it, which is exactly the "emoji-scale set" the ruling already
rejected as tranche-1 scope (§2.5 of the ruling) for cost reasons alone,
before even reaching the "does it look articulated" question.

### 3.4 Hybrid (sprite-swap for face, real rig for body) — RECOMMENDED

This is the pattern real 2D production pipelines converge on, and it is
*already partially true of this codebase today*: mouth-shape and blink are
already sprite-swapped (`resolveLipSyncVariant`, `checkAssetExists`
`-blink`/`-mouth-*` lookups in `characterKinematics.ts`), while
whole-body motion is faked via camera-space transforms
(`computeEntranceKinematics`, `applyIdleAnimation`, `applyFlinch`,
`computeDestinationOffset` in the same file) rather than true limb
articulation. The natural next increment is not "replace sprite-swap,"
it is "add a real bone layer under the existing face-swap layer" — face
stays cel-animated (cheap, already-invested, already looks good close-up),
body gets true skeletal movement for walks/gestures where camera-space
faking currently reads as a rigid cutout sliding and bobbing.
**Industry precedent for exactly this split:** Unity's 2D Animation
package's own documented pattern is bone rig + swappable sprite "skins"
per bone/slot (§3.1's Unity source); Spine and DragonBones both support
mixing bone-driven deformation with discrete attachment swaps at a slot
(e.g., swap the "mouth" slot's attachment without touching the bone
animation driving the jaw). This is not a novel proposal — it is the
standard indie/explainer-video answer to "bone rig everything" being
overkill for faces.

**For THIS pipeline specifically, `@remotion/rive` is the concrete
integration seam** — it is an *official* Remotion package (confirmed via
Remotion's own docs, live since v3.3.75), wrapping `.riv` files in a
`<RemotionRiveCanvas>` component that inherits from `<Sequence>` and is
frame-accurate during Remotion's actual render (not just live preview) —
exactly the "drivable from Remotion" bar this proposal was asked to check.
Rive natively supports bones, mesh deformation, and state machines, so a
Rive-authored rig is renderable inside this pipeline with an official,
maintained integration rather than a bespoke one. The alternative — plain
SVG+CSS bone simulation hand-rolled in `comic-primitives` — is possible
(nothing here is React/Remotion-incompatible) but would be new engine
work with no existing precedent in this codebase, versus adopting an
existing runtime with an existing Remotion adapter.

---

## 4 — Effect on `cast-art-pipeline`'s already-shipped/in-flight work

**None of track 2's shipped architecture needs to change.** Concretely, having
read the real files:

- **`src/core/cache.ts`** — the cache key is `(character, pose/expression id,
  seedImageHash, modelId, paramsHash)`. A rig-delta generation request (§2's
  option (c), if it ever becomes real) fits this key shape unchanged: the
  "pose id" axis already generalizes to any named variant string, seeded or
  not. Nothing rig-specific breaks this.
- **`src/core/stagingPath.ts`** — `$SA_MEDIA_ROOT/cast-art-staging/<character>/<pose-id>/`
  is agnostic to what the artifact *is* (a whole-body PNG-in-SVG today, a
  segmented-parts SVG or a `.riv` file tomorrow) — it stages bytes plus a
  provenance sidecar. No change needed.
- **`src/core/paletteGate.ts`** — operates on extracted OKLCH color profiles,
  not on path/shape structure, so it pre-filters rig-authored or
  vectorized-part candidates exactly as it does whole-body rasters today.
- **`src/core/generationCap.ts`** — a per-run call counter; indifferent to
  what "one generation" produces.

**What DOES need new work, named honestly, not glossed over:** none of the
above modules perform or gate on *segmentation quality* — there is no
existing instrument in this package that would tell an operator "this
candidate has real semantic parts" vs "this is path soup." That is new
surface area, not a change to existing surface area — it composes as an
*additional* gate alongside the palette gate (same "mechanical pre-filter
before operator eyes" shape the ruling already established), not a
replacement of anything shipped.

**The track-2 investment is not at risk from this proposal.** Track 2 already
generates individually-seeded whole-body/expression images (§2's recommended
shape), which remains correct under a future hybrid-rig world: the face-swap
half of the hybrid rig (§3.4) *is* track 2's existing output, unchanged. The
only work this proposal's recommendation would eventually add is authoring
(or attempting to auto-derive, likely with only partial success — see §6) a
body skeleton, which is additive to — not a replacement of — the per-
expression art track 2 already produces.

---

## 5 — Concrete, scoped pilot proposal

This sharpens the ruling's own pre-committed pilot (§1 item 3 of the ruling)
rather than inventing a new one.

**Subject:** Quackster, as the ruling already names — smallest surface (4
real files: one body pose + 3 mouth variants), and his art is already due
for regeneration under track 2.

**What to actually run through the pilot, sharpened by this research:**
Recraft's *vectorization* endpoint (`recraft-vectorize`, image-to-SVG) against
Quackster's existing approved raster — this is the correct endpoint to pilot,
distinct from Recraft's text-to-vector *generation* model, because the
ruling's track-1 goal is specifically "convert existing approved art," and
these are different Recraft products with potentially different output
shapes. If credentials/time allow, also run the same source raster through
one general-purpose auto-tracer (e.g. Vectorizer.ai or Adobe's tracing, as a
control) so the pilot's finding is "auto-vectorization as a class," not
"this one vendor," per the ruling's own framing ("also note if competitors
do this meaningfully differently").

**Pass/fail criteria — same five from the ruling, in the same decisive
order, each now sharpened with what this research adds:**

- **(a) Semantic layering.** Sharpened bar: not just "are there multiple
  `<g>`/`<path>` elements" (Recraft's own marketing materials claim
  "grouped layers" — see below) but specifically: are the groups
  *semantically named or positionally separable into head / arms / torso /
  legs* — the same 6-part convention §3.1 found industry rigging tools
  converge on? A vectorizer that groups by *color region* (a common
  auto-trace behavior) produces many groups that are NOT semantic parts
  (e.g. "all the gray cloak fabric" as one group spanning both the torso
  and the arm) — that fails this bar even though it technically has groups.
  **Prediction, stated before the pilot runs (per this corpus's own
  "file a prediction first, by measurement" discipline):** the vectorize
  endpoint's grouping will be color/region-based, not body-part-based,
  because that is what auto-trace algorithms structurally produce (they
  cluster on visual similarity, not anatomical semantics) — see the honest
  finding in §6.
- **(b) Fidelity at render scale** — operator-eyes A/B against the raster
  original, unchanged from the ruling.
- **(c) Batch API availability** — unchanged; still disqualifying if absent,
  per the ruling's own reasoning (a manual web-tool workflow re-creates the
  per-issue manual cost this program exists to kill).
- **(d) Output compatibility** — real `<path>` SVG the Remotion pipeline
  consumes, sane file size. Sharpened: Quackster's CURRENT file is 758KB for
  a single embedded 20KB PNG (measured this session) — a real vector
  re-encode should be judged against a "meaningfully smaller than the
  current PNG-in-SVG-wrapper" bar, not just "renders."
- **(e) Cost** — unchanged.

**Pre-committed cell, carried forward from the ruling and made more specific:**
if the vectorize endpoint's groups are region/color-based rather than
body-part-based (the predicted outcome above), auto-vectorization is
REFUTED for the rigging goal specifically — track 1 stays trace-only-vectors
territory (resolution independence, no rigging benefit), exactly the
re-scoped fork the ruling already names as the fallback. **This would NOT
be a wasted pilot:** it converts a currently-unverified assumption (Recraft's
marketing claim of "grouped layers") into a measured, repo-specific fact,
which is the entire point of a pilot the ruling already ordered.

---

## 6 — What this proposal does NOT resolve / open risks

Stated plainly, because overselling AI capability here would cost real
operator time later:

1. **Occluded-geometry completion is very likely NOT solvable by any current
   commercial tool, Recraft included.** The research frontier for this
   specific problem — recovering the torso art hidden behind a raised arm,
   so the arm can move without leaving a hole — is active but unshipped:
   SemLayer, AmodalSVG, LayerPeeler, and "See-Through" are all 2026
   arXiv/OpenReview papers, none of them productized APIs. This means: if a
   real body rig is built, the occluded-region art (torso-behind-arm,
   torso-behind-cloak-fold, etc.) will very likely need to be **hand-authored
   or hand-repaired by a human artist**, regardless of which vectorization
   vendor is chosen. This is a real, uncosted line item — not a tooling
   choice this proposal can resolve, and any charter that assumes AI
   vectorization alone will produce riggable art should be corrected before
   it locks in scope or budget.
2. **This proposal does not size the artist-authoring cost.** If the
   Quackster pilot's predicted outcome (§5) holds and auto-vectorization is
   refuted for rigging, the real next question — "what does it cost to
   hand-rig even ONE character (Quackster, smallest surface) with a human
   illustrator/rigger" — is unanswered here and would need its own scoped
   estimate before any rigging charter is written.
3. **`@remotion/rive` was verified to exist and be official, but was not
   piloted.** No `.riv` file, no Rive Editor session, and no actual Remotion
   render test were performed as part of this research — the integration
   seam is confirmed to exist on paper (official docs), not proven to work
   smoothly with this repo's actual Remotion version/config.
4. **Mesh/shape morphing (§3.2) was evaluated in the abstract, not against
   this house's actual mouth/eye shapes.** Whether Quackster's existing
   3 mouth-variant rasters (or their vector re-encodes) have compatible
   path topology for interpolation, versus needing to be purpose-drawn for
   it, is untested.
5. **The palette gate's own honest finding (read directly from
   `paletteGate.ts`'s header comment) is a relevant adjacent risk:**
   same-character and cross-character color-distance distributions
   genuinely overlap in this house style (measured max=14.52 same-character
   vs min=4.81 cross-character), meaning even the *existing*, already-tuned
   pre-filter has a real false-reject/false-accept tradeoff. A new
   segmentation-quality gate (§4) would need its own honest measurement
   pass, not an assumed clean signal, before being trusted as a pre-filter.
6. **Scope boundary respected, not resolved:** this document does not
   propose a rigging charter, does not commit a budget, and does not
   authorize track 1 to unhold. It answers the ruling's own named open
   questions with real research; the decision to fire the pilot (or write
   a rigging charter at all) remains Master's and Sparring's, per the
   ruling's own §1 item 3 ("fired only when a rigging/animation charter
   exists or the operator names motion as near-term").

---

## Sources consulted (web research, 2026-08-21)

- Remotion + Rive: https://www.remotion.dev/docs/rive/remotionrivecanvas
- Recraft vectorize model (Replicate listing): https://replicate.com/recraft-ai/recraft-vectorize
- SemLayer (semantic segmentation + layer construction for icons): https://arxiv.org/abs/2603.24039
- AmodalSVG (amodal/occluded-region vectorization): https://arxiv.org/pdf/2604.10940
- LayerPeeler (autoregressive layer-wise vectorization): https://arxiv.org/html/2505.23740v3
- "See-Through" (anime character layer decomposition): https://arxiv.org/abs/2602.03749
- Unity 2D Animation — sprite swap + bone rig: https://docs.unity3d.com/Packages/com.unity.2d.animation@3.0/manual/2DAnimInter.html,
  https://discussions.unity.com/t/how-to-use-sprite-swapping-with-unitys-bone-rigging-2danimation/230714
- Sprite sheet AI generation consistency/drift: https://www.scenario.com/blog/ai-sprite-generator,
  Sprite Sheet Diffusion (arXiv): https://arxiv.org/html/2412.03685v2

## Repo sources read (grounding, not web)

- `~/code/zeroemployeeorg/org/projects/ducktyper/ruling/SPARRING-RULING-CAST-ART-PIPELINE-2026-08-20.md`
- `packages/cast-art-pipeline/README.md`, `src/core/{cache,paletteGate,stagingPath,generationCap,loadCanonicalProfiles}.ts`
  (read in worktree `~/code/zeroemployeeorg/ducktyper-worktrees/cast-art-pipeline/`, read-only)
- `packages/comic-primitives/src/CharacterRenderer.tsx`, `characterKinematics.ts`, `expression/selectVariant.ts`
- `packages/assets/src/assets/quackster/default.svg` — decoded: 758KB SVG wrapping a
  20.7KB white-silhouette alpha-mask PNG + a 546.9KB full-color PNG, composited via
  `<mask>`/`feColorMatrix` (Inkscape-style bitmap trace-as-mask), confirming this is
  raster art, not vector geometry, exactly as the task brief described.
- `packages/assets/src/assets/{mator,profrod}/*.svg` file counts (27 mator, 77 profrod —
  matches the ruling's own cited 77/27/4 counts).
- `docs/agents/overview.md` (writers'-room text layer — not visual/rigging relevant;
  confirmed out of scope for this question).
