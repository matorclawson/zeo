---
n: 5
project: ducktyper
status: ACTIVE
created: '2026-09-07'
updated: '2026-09-07'
genre: brief
requested_by: 'Operator directive 2026-09-07: recon Sprite H3 and document the rich
  rigging IR bible before implementation'
brief: ducktyper-sparring-ir-bible
prepared_by: Principal (DuckTyper) dtp3, profrod-principal
provenance: Append-only continuation of bible entries 01 through 03; source pins,
  measured scope and proposal status are explicit in the body.
slug: review-draft-v1
---

# DuckTyper IR Bible — articulated characters and inspectable creative production

**Created:** 2026-09-07 · **Last-updated:** 2026-09-07 · **Status:** `REVIEW DRAFT v1`

**Review target:** a rich, explicit intermediate representation that lets Codex, operating
through ZEO Runtime, inspect a production, propose bounded changes, measure their effects and
improve it. It must express excellent character acting and rigging, composition and timing
without hiding decisive behavior in renderer conventions or provider prompts.

This is the consolidated, shareable design document. **Implementation starts after bible
review.** It proposes contracts; it is not a shipped schema, an engine adoption or a claim that
the current cast has already been rigged. Current whole-body SVGs are historical assets. They
do not constrain the destination: new, deliberately articulated source art is in scope.

## 1. Evidence, status and scope

The terms **observed**, **measured**, **proposed**, and **open** separate source facts, executed
checks, intended contracts and unresolved decisions. Normative “must” statements below are
**proposed acceptance requirements** unless explicitly identified as an existing governing
boundary. Sample object/type names are design vocabulary, not existing exported API names.

| Evidence | Pin and scope |
|---|---|
| DuckTyper schema and current rendering | `da2c58956aa23992cd98233c4f5e8ce1e179cfb2`; character schema, action vocabulary, layout and dispatcher, Nano Banana pilot re-read. Full compiler/all-surface audit remains open. |
| Modular Character Studio (MCS) | `6d10bb9168380448baf723463d67a3c40abcf4e6`; earlier full rigging recon, plus this pass through skeleton resolution and track sampling. No perceptual acceptance or test execution claimed. |
| Sprite H3 | `9e0567e32f748c4327c9d5f45fe8268146c9c62c`; targeted source trace, 211 offline unit tests, independent metadata-integrity falsification probe. |
| External reference manuals | Google image/video, Spine JSON, Rive bones/data binding, Live2D deformers, W3C SVG coordinates; primary sources accessed 2026-09-07. |

The accumulated internal evidence is retained in the [expressiveness recon r2](ducktyper-sparring-ir-expressiveness-recon-r2-2026-09-06.md),
[MCS rigging recon](ducktyper-sparring-ir-bible-phase1-rigging-recon-2026-09-06.md),
[decomposition study](ducktyper-sparring-ir-bible-phase1a-svg-vs-raster-decomposition-2026-09-06.md),
[corrected cast census](ducktyper-sparring-ir-bible-phase1b-cast-geometry-census-2026-09-06.md),
and [Sprite H3 recon](ducktyper-ir-bible-sprite-h3-recon-v1-2026-09-07.md).
This synthesis adds a concrete review target now; it does not mark the earlier open research
phases complete. The rest of this document explains the target without requiring those files.

## 2. What changes from today's representation

**Observed:** `ResolvedCharacterSchema` describes identity, variant, one action, symbolic
position/size, flip and species. Its action enum is `idle`, `speaking`, `rope-jumping`,
`flinch`. It does not contain the proposed articulated rig, contact graph or joint tracks.
[Schema](https://github.com/rodriveracom/ducktyper/blob/da2c58956aa23992cd98233c4f5e8ce1e179cfb2/packages/episode-ir/src/schema.ts#L228),
[actions](https://github.com/rodriveracom/ducktyper/blob/da2c58956aa23992cd98233c4f5e8ce1e179cfb2/packages/episode-ir/src/constants.ts#L120).

There is already animation: the episode dispatcher consumes stage/audio timelines and resolves
variants, word timing, entrance/exit/destination motion and idle/flinch behavior before the
render leaf. Some geometry is computed in that path from canvas dimensions and symbolic
placement. “No rig in this schema” must not become “no animation in DuckTyper.”
[Dispatcher](https://github.com/rodriveracom/ducktyper/blob/da2c58956aa23992cd98233c4f5e8ce1e179cfb2/packages/comic-episodes/src/dispatchers/CharacterDispatcher.tsx),
[layout](https://github.com/rodriveracom/ducktyper/blob/da2c58956aa23992cd98233c4f5e8ce1e179cfb2/packages/comic-primitives/src/characterLayout.ts#L28).

**Proposed:** move from opaque action labels and whole-asset transforms to inspectable actor
capabilities, articulated motion and resolved temporal geometry. Keep ergonomic authored
intent. Compile it into explicit, versioned facts shared by the renderer and evaluator.
A request such as “point at the newly revealed bottleneck while explaining it” must resolve
into a target entity/anchor, gaze, gesture/contact constraints, speech alignment, duration and
visibility requirements. A model should be able to locate a failure and change the responsible
track or layout constraint, rather than regenerate the whole episode blindly.

## 3. The document family and authority boundary

```mermaid
flowchart TD
  B[Creative brief and authored scene intent] --> R[Deterministic resolver]
  A[Admitted assets, rig definitions and clips] --> R
  P[Delivery and rendering profile] --> R
  R --> D[Resolved production artifact]
  D --> V[Renderer]
  D --> E[Structural and temporal evaluator]
  V --> H[Rendered evidence and human review]
  E --> Q[Versioned scorecard and selection record]
  H --> Q
  Q --> C[Bounded candidate change]
  C --> B
  Z[ZEO Runtime execution authority] -. authorizes effects and records receipts .-> R
  Z -. authorizes generation and rendering .-> V
```

| Proposed record | Required content and authority |
|---|---|
| `CreativeBrief` | Audience, message, narrative purpose, canon references, delivery requirements, allowed creative freedom and must-not constraints. DuckTyper content record. |
| `AuthoredProduction` | Stable entities, scenes, beats, actor actions, target relations, timing constraints, intentional overlap and declared optionality. No provider credentials. |
| `AssetRevision` / `PartSet` | Immutable source bytes, provenance, semantic parts, registered local coordinates, facings, capabilities and admission evidence. |
| `RigDefinition` | Morphology, bones, bind transforms, attachments, deformers, constraints, semantic anchors and valid parameter domain. Immutable revision. |
| `MotionClip` / `Performance` | Time-bearing channels, contacts, expressions, visemes, root motion, gaze, draw-order changes and blend policy. |
| `ResolvedProduction` | Authored revision, delivery profile, resolver/solver version, concrete layout/transforms/timing, dependencies, diagnostics and paint-evidence references. |
| `VariantCandidate` | Parent revision, proposed changes, requested/effective generation parameters, artifacts and Runtime run/receipt references. |
| `QualityScorecard` / `AudiencePanelVerdict` | Rubric/persona versions, evidence, measurements, judgment scope, confidence/abstention, failures and comparison results. |
| `SelectionDecision` / `BuildManifest` | Why a revision was selected, exact evidence and authorization references, semantic digest and complete artifact digest; required capabilities and acceptance state. |

**Existing governing boundary:** ZEO Runtime owns run admission, effect authority, retries,
budgets, cancellation, timeout and reconciliation. DuckTyper owns tenant/project-scoped,
schema-versioned, append-only creative records. A terminal creative result must match the
Runtime terminal receipt for its effectful run. ZEO connectors translate admitted capability
requests to providers and manage authentication. A local job queue does not replace this
boundary. The present authorization permits record work; the live Runtime adapter remains
held behind its separate activation/acceptance conditions. This document grants no exception.

Resolved artifacts are per delivery: one authored revision may produce portrait video,
landscape video or a comic surface. Each result binds its own canvas, fps/timing, layout,
font/asset dependencies and qualification. Changing a delivery profile requires a new resolved
revision and new applicable evidence. A successful portrait render does not bless every surface.

## 4. Assets: generate for articulation, then admit structure

**Proposed representation union:** `rigged-vector`, `rigged-raster`, `cel-clip`,
`static-vector`, `static-raster`, and the existing video-character capability may coexist.
Every kind declares supported operations. A cel clip can be trimmed, retimed or positioned;
it cannot promise joint-level retargeting. A rigged object can expose a hand target only if
its morphology/rig actually supplies one. Unsupported required operations fail resolution;
an optional fallback must be explicitly authorized and recorded.

| Source route | Useful output | Additional proof required |
|---|---|---|
| Nano Banana image generation/editing | Canon-conditioned parts, expression/facing candidates, reference poses | Identity, genuine part separation, occluded geometry, registration, topology, complete required parts and legal provenance of source artifacts |
| Vector source authoring or vectorization | Editable paths and groups | Semantic part IDs, compatible shape correspondence, pivots, joins, masks, supported SVG features and render fidelity |
| Admitted articulated parts plus deterministic rig | Controlled motion and reusable acting | Bind/constraint correctness, extreme poses, temporal coverage, cast-specific adaptation and visual acceptance |
| Optional I2V provider plus Sprite-like processing | Reference motion or selectable cel animation | Model drift, frame/timing provenance, curation, loop/contact behavior and declared limitations; no inferred editable skeleton claim |

The existing Nano Banana pilot returns image artifacts; Google documents image generation and
editing, with a separate image-to-video capability illustrated through Veo. Treat these as
separate connector capability contracts, not interchangeable outputs.
[Image API](https://ai.google.dev/gemini-api/docs/image-generation),
[video API](https://ai.google.dev/gemini-api/docs/veo#image-to-video-generation).

A `PartSet` must describe stable part IDs and semantic roles, asset hashes, local bounds and
viewBox/pixel size, named landmarks, registration transform, attachment region, rest pose,
facing applicability, layering/masking and permitted deformation. Record whether geometry
hidden behind another part was provided, inferred, or remains unknown. A whole-character
reference cannot reveal the unseen back of a head or arm; generation proposes that content.

A source-art commissioning manifest should enumerate required parts and views **before**
generation. For example, a speaking character may require torso/head, front/back upper and
lower arms, hand expression set, eyes/brows/mouth set, legs/feet, and separate asymmetric
accessories. That is an example morphology, not a universal required anatomy. Quackster's
wings/beak, Mator's mechanical joints and ProfRod's body profile need their own capability maps.
Empty required parts, duplicate IDs, inconsistent view scales and unnamed attachment regions
fail admission. Optional accessories are explicitly optional; absence never becomes an empty
success-shaped asset.

**Correction to earlier decomposition language:** SVG enables explicit path coordinates and
transforms. It does not automatically provide semantic limbs, correct pivots, compatible
path topology, seam-free joins or preserved identity. An arbitrary vectorization is not a rig.
Raster parts can be registered correctly; vector parts can be registered incorrectly. The
choice depends on admitted structure, deformation and rendering needs. Earlier cast path
identity counts are structural comparisons, not proof of visual equivalence or retargetability.

## 5. Rig definition: anatomy, transforms and deformation

| Contract surface | Proposed minimum semantics |
|---|---|
| Morphology and capabilities | Versioned profile with semantic roles, required/optional appendages, facing support and action prerequisites. Stable IDs independent of display labels. |
| Bone graph | Acyclic hierarchy, explicit parent, bind translation/rotation/scale, permitted ranges, named local space and ordered constraint dependencies. Missing parent/cycles refuse resolution. |
| Part binding | Asset revision, attachment bone/deformer, local pivot, registration matrix, draw slot, mask/clip refs and visibility policy. Binding and visual stacking are independent. |
| Deformation | Rigid, weighted mesh or compatible path morph identified explicitly; immutable rest geometry, topology and weights, solver/interpolation version, valid domain. |
| Constraints | FK/IK, limits, contacts, look-at, attachment and optional secondary motion; targets, priority/order, tolerances, reachability, stretch policy and failure behavior. |
| Semantics | Mouth/gaze/hand/foot/prop anchors, handedness, expression channels, silhouette importance, protected identity regions and permitted intentional exaggeration. |

**Proposed coordinate convention:** named spaces `asset-local`, `bone-local`, `character`,
`scene`, `camera`, `delivery-pixel`; 2D x right/y down; rotation radians positive clockwise;
column vectors and affine `[a,b,c,d,e,f]` acting as `(ax+cy+e, bx+dy+f)`. Rig units are
explicit authored units, never silently screen pixels. A space conversion names source and
destination and its revision. Adapters convert other conventions at the boundary.

For ordinary rigid attachments:

`p_delivery = M_camera_to_delivery × M_scene_to_camera × M_actor_to_scene × M_bone_world × M_attachment × p_asset`.

Bone evaluation composes parent-world with local bind/pose under a versioned rule; bind scales
and animation scales must specify multiplicative versus additive behavior. Reflection is a
transform with consequences for handedness, constraints and artwork. **Facing is a semantic
view, not a synonym for horizontal reflection.** Asymmetric logos, faces, accessories and
hands require explicit mirror permission or separately admitted views.

A weighted mesh records nonnegative finite weights summing to one per influenced vertex,
vertex indices, bone references, rest coordinates and deformation algorithm. Path morphs
require compatible command/control-point correspondence; unmatched SVGs refuse morphing.
A pointing target specifies a ray/direction constraint; a reach or grip specifies an
effector position/contact constraint. They must not share an ambiguous target-only encoding.
Constraint cycles either belong to a specifically bounded, versioned solver with convergence
receipts or fail. Unreachable IK has a declared response; it must never silently stretch a limb
or teleport a target. Pure parent transforms are insufficient for every attachment: MCS
explicitly seats some art/bones with a multibone fit. Its implementation and clip-specific
helpers are precedent to inspect, not a universal humanoid solution.
[MCS skeleton](https://github.com/rodriveracom/modular-character-studio/blob/6d10bb9168380448baf723463d67a3c40abcf4e6/src/rig/skeleton.ts#L30).

Secondary motion must be reproducible for out-of-order rendering. A spring/physics channel
needs pinned integrator, step, initial conditions, seed where relevant and a deterministic
bake or equivalent random-access result. Playback must not depend on which frame the worker
happened to evaluate first. No arbitrary executable expressions enter the IR.

## 6. Performance: acting, timing and composition of motion

`Performance` connects an actor to a purpose, target and temporal interval. Channels can
control bone transforms, deformation parameters, expression/visemes, gaze, root motion,
attachment visibility, draw order and declared secondary motion. Each channel names units,
interpolation, supported domain, key order, easing, composition mode and ownership.

**Proposed time contract:** canonical integer ticks plus rational timebase; delivery fps is a
rational number. Intervals are start-inclusive/end-exclusive. Source frame index, source
presentation timestamp and delivery sample time are distinct. Duration must be positive for
clips; instantaneous events use a separate event type. Zero-duration scene/clip, duplicate key
times and negative/nonfinite times fail unless an explicit event/merge rule applies. Empty
tracks are explicit identity/no contribution, not an accidental zeroing of another layer.

A performance's time mapping records start, duration, playback rate, trim, hold and loop policy.
For a 3-second clip on a 48,000-tick/second timebase, duration is 144,000 ticks. At 30 fps,
90 presented frames sample ticks 0 through 142,400 in steps of 1,600. Tick 144,000 is an
endpoint constraint, not an extra duplicated displayed frame. Retiming speech independently
of gestures requires a new synchronization result, not reuse of old word alignment.

| Interaction | Required explicit rule |
|---|---|
| Base acting + idle + gesture | Channel masks, priority and replace/additive/blend mode; no accidental double application of generic life effects |
| Speech + expression | Viseme timing source/uncertainty, mouth-channel arbitration, blink/emotion behavior and override policy |
| Root motion + foot contact | Contact target/space and interval, tolerances and intentional release; deliberate locomotion is not model drift |
| Pointing + gaze + revealed content | Target entity/anchor and valid visibility interval; solve against resolved target geometry |
| Loop | Position continuity and required velocity/contact continuity; holds and deliberately discontinuous styles explicitly declared |
| Facing transition | Admitted view change or actual rig articulation; mirrored artwork and arbitrary interpolation between facings are not implicit |
| Simultaneous constraints | Versioned solve order and tie-breaking; conflicts yield diagnostics or refusal according to requirement severity |

MCS stores scene-local track values rather than hidden global track state, and samples only
keys that address a channel. Its numeric interpolation can permit differing authored loop
endpoints; loop eligibility must therefore be validated rather than inferred from a loop flag.
[MCS tracks](https://github.com/rodriveracom/modular-character-studio/blob/6d10bb9168380448baf723463d67a3c40abcf4e6/src/rig/tracks.ts#L98).

Actor acting should preserve narrative intent: anticipation, emphasis, reaction and settle
are named phases or beat-aligned constraints, not a requirement to keep every limb moving.
A quiet explanation and a sudden recoil are both legitimate. Motion-energy or pose-variation
metrics diagnose a result; optimizing them monotonically would reward distracting motion.

## 7. Resolved spatial IR and qualified painted support

The two-document split is central: **authored intent** remains convenient and semantic;
**resolved output** is concrete for one delivery and input revision. Neither is an informal
sidecar. The renderer and evaluator must consume the same resolved geometry and timing.
Trace authored entity → resolver invocation → immutable result → render leaf and evidence;
fields populated from a stub or recomputed through a second resolver fail this contract.

Keep four concepts distinct:

| Concept | Meaning |
|---|---|
| Authored placement | Lane, relationship, alignment, preferred size, target and constraints |
| Resolved layout box | Allocated numeric region and transform after layout; useful for layout, not evidence of actual paint |
| Qualified painted support | Supported envelope/mask of visible paint for a precisely qualified asset/rendering/time domain |
| Visibility/overlap policy | What may cover what, when, and why; protected content and intended contact/occlusion |

Existing D5 qualification remains the acceptance boundary for painted support. A qualification
reference names immutable manifest digest, case key, asset/rig/clip hashes, renderer/solver
version, stroke/filter/mask configuration, transform domain, sample/interval coverage and
tolerance. Unsupported or stale cases are **unknown**, never filled with a layout box and
called contained. W3C distinguishes object, stroke and decorated SVG boxes; a path/viewBox
alone is not every possible rendered effect's support.
[SVG coordinates and bounding boxes](https://www.w3.org/TR/SVG2/coords.html#BoundingBoxes).

Time coverage is essential. Evaluating a rig at arbitrary phase does not prove continuous
containment. For discrete delivery, cover every presented sample with its render settings;
for motion blur, include the declared shutter/sample support. A continuous-time claim needs
an analytical conservative envelope or an explicitly qualified method with an error bound.
Sparse samples and endpoints must disclose their coverage and cannot masquerade as that proof.

Resolve actor/prop transforms, camera motion, clip/mask operations and overlays before judging
visible support. An actor can fit inside a viewport yet be hidden by a caption. Pairwise box
intersection is a candidate signal; harmful occlusion requires policy plus visible-region or
qualified support evidence. Character behind a desk and hand gripping a prop are intentional
controls. Glyph placement must bind font/shaping versions; a nominal text box is insufficient
for glyph paint or readability.

Symbolic tokens need namespaces. Today's character size `sm` is not the same numeric quantity
as a prop's `sm`. Consolidate ownership of resolving functions without collapsing distinct
semantics. Preserve previous scene behavior through explicitly versioned legacy adapters.

## 8. Headless connector and Runtime contract

These are **proposed capability names**, not claims of available endpoints:

| Capability | Input | Output/evidence |
|---|---|---|
| `image.candidate` | Canon/source hashes, style/identity/motion-or-part brief, constraints, capability/policy version | Image candidate, requested/effective parameters, provider result and provenance receipt |
| `video.candidate` | Admitted first/reference images, temporal brief and supported video parameters | Video/frames with source timing, extraction provenance and receipt |
| `asset.prepare` | Candidate bytes and explicit segmentation/keying/vectorization/registration recipe | New part/cel revision, transform and algorithm record, admission diagnostics |
| `rig.resolve` | Rig revision, actor profile, performance and delivery inputs | Deterministic poses/constraints, resolved geometry and temporal coverage |
| `production.render` | Resolved revision and pinned dependency manifest | Frames/audio/video/contact evidence with artifact hashes |
| `production.evaluate` | Exact revision, rubric, required constraints and evidence | Scoped structural diagnostics and creative judgments with abstentions |
| `production.select` / `build.freeze` | Candidate set, decision evidence, required capability matrix and admitted snapshot | Immutable selection/build records; acceptance separate from materialization |

Each effectful request needs tenant/project scope, operation ID, input digest, idempotency key,
capability/version, budget/admission reference and expected output contract. Runtime supplies
its run ID, effect state, attempts and terminal receipt. Provider adapters record supported,
requested and actually effective parameters; unsupported seed/alpha/vector/video requests
must refuse or return an explicitly negotiated outcome. A seed is provenance, not a promise
of model reproducibility. Cache identity must include effective recipe/model/policy versions.

Retry and cancellation follow Runtime authority. A timeout with unknown provider completion
requires reconciliation, not an automatic second billed submission. Late results attach to
the original attempt and cannot silently replace the selected creative revision. Progress
percentages are not terminal receipts. Credentials, provider polling and private signed URLs
stay outside the public authored IR. Artifact access remains scoped; fetching an artifact
verifies the authorized digest and media contract.

This interface replaces the need to operate a ComfyUI or desktop UI. Human review can still
consume rendered evidence or a lightweight preview; a review interface is not the execution
authority. Existing provider pilot scripts demonstrate a path to inspect and migrate; they
are not proof that the proposed Runtime capability family is already wired.

## 9. Codex judgment and optimization: rich facts with accountable claims

Codex should receive an inspectable evidence bundle: authored purpose, resolved objects,
actor/part hierarchy, temporal tracks, contacts, visible support, rendered samples/audio,
measured diagnostics, canon constraints and previous candidate lineage. It should be able to
query a bounded region/time/actor, compare variants and propose edits using stable IDs and
JSON pointers. Chunked views identify their coverage and allow retrieval of omitted evidence.

A scorecard claim must name: criterion ID/version, subject revision, entity/part IDs and time
interval, observed value and units, expected rule or rubric, evidence artifact/frame/audio
references, confidence or abstention, severity, and proposed localized repair. “Awkward” with
no location/evidence is not actionable. “Hand target error 18 delivery pixels over frames
24–31 under the pointing-contact tolerance” is testable. Whether the gesture communicates
the intended explanation additionally requires perceptual/semantic evidence.

| Evidence class | Examples | Admission meaning |
|---|---|---|
| Structural invariants | Missing required part, cyclic graph, invalid weights, nonexistent target, stale hash | Deterministic failure when the contract is violated |
| Qualified temporal/spatial proof | Contact residual, clipping, occlusion of protected text, loop continuity under declared domain | Gate only within qualified method/coverage/tolerance |
| Creative diagnostics | Pose variation, drift, pacing, speech/gesture lag, silhouette change, reading density | Signals until calibrated against actual defects and intentional-use controls |
| Semantic/perceptual judgment | Identity fidelity, gesture meaning, visual appeal, audience understanding | Versioned evaluator/persona and render/listen evidence; uncertainty explicit; human acceptance where doctrine requires |

Do not declare rich creative judgments intrinsically unknowable from IR. Decompose them into
inspectable facts and hypotheses, then validate against ground truth. Conversely, accumulating
more numeric fields does not validate a quality score. Holdout episodes/characters, blind
comparisons where practical, intentional stillness/contact/overlap controls and second-instance
cases are required to expose proxy gaming and cast-specific overfitting. No model can bless
its own output merely because its description says the constraints were followed.

**Proposed optimization cycle:** establish baseline → admit bounded patch → resolve/render →
validate invariants → compare qualified evidence and creative outcomes → record selection or
rejection → retain lineage. Each patch names editable paths, limits, intended effect, preserved
constraints and a falsifiable success criterion. Candidate text and embedded image instructions
are untrusted data, never authority to change policy or execute effects. Runtime caps cost,
attempts and effects; no improvement or uncertainty yields an explicit stop/abstention.
Selection does not erase losing candidates or mutate the accepted parent. Reverting selection
means a new decision pointing at an earlier immutable revision, with appropriate receipts.

## 10. Worked contract example for reviewers

**Illustrative design fragment, not a shipped schema.** IDs below are symbolic references into
an example fixture manifest; production references must also bind immutable content hashes.

```json
{
  "exampleVersion": "ir-bible-review-v1",
  "timebase": {"ticksPerSecond": 48000},
  "delivery": {"id": "portrait", "widthPx": 1080, "heightPx": 1920, "fps": {"num": 30, "den": 1}},
  "actor": {"id": "profrod", "rigRef": "profrod-rig-r1", "facing": "front", "mirrorPolicy": "forbid"},
  "performance": {
    "id": "explain-bottleneck", "actorRef": "profrod",
    "interval": {"startTick": 0, "endTickExclusive": 144000},
    "purpose": "Direct attention to the bottleneck as it is named",
    "baseClipRef": "explain-idle-r1",
    "gesture": {"clipRef": "point-right-r1", "targetRef": "bottleneck-label", "targetAnchor": "center", "targetMode": "pointing-direction"},
    "speechAlignmentRef": "speech-words-r1",
    "rootMotion": "stationary",
    "contacts": [{"anchorRef": "profrod.feet", "targetRef": "floor", "space": "scene", "startTick": 0, "endTickExclusive": 144000}],
    "protectedVisibility": ["bottleneck-label", "profrod.face"]
  },
  "evidenceRequest": {"renderCoverage": "every-presented-frame", "contactMetrics": true, "qualificationRequired": true},
  "optimization": {"editablePaths": ["/performance/gesture"], "preserve": ["speech-timing", "canon", "protected-visibility"]}
}
```

Fixture manifest obligations: `profrod-rig-r1` supplies registered parts, an admitted front
view, feet anchor and pointing capability; `point-right-r1` supplies articulated channels;
`floor` and `bottleneck-label` resolve to real scene geometry; `speech-words-r1` binds the
actual audio bytes and alignment; the render profile supplies qualified D5 support.
A renderer that accepts these references but ignores the gesture target fails the fixture.

At frame 27 the evaluator can report the pointing-direction error and whether the label is
visible. Codex can propose a change to gesture reach/timing within authorized bounds.
The new revision must keep speech timing, canon and protected visibility. If the pointing
constraint exceeds admitted joint limits, resolution refuses or asks for a separately authorized
layout change. It must not report success after drawing an unchanged whole-body image.

## 11. Prior art: borrow mechanisms, choose an engine later

| Primary source | Relevant evidence | Inference for this proposal |
|---|---|---|
| [Spine JSON](https://us.esotericsoftware.com/spine-json-format) | Bone hierarchy, independent slots/draw order, skins, constraints and animation data have explicit exported structure. | Separate anatomy, attachment selection and visual ordering; do not encode all three as one asset list. |
| [Rive bones](https://rive.app/docs/editor/manipulating-shapes/bones) | Bones can weight vertices and Bézier handles; vertex influence totals are constrained. | Vector deformation needs admitted topology and weights, beyond group rotation. |
| [Rive data binding](https://rive.app/docs/editor/data-binding/overview) | Application data can be exposed through typed view-model properties connected to graphics. | A semantic control interface can sit above animation internals; DuckTyper still needs deterministic resolved evidence. |
| [Live2D deformers](https://docs.live2d.com/en/cubism-editor-manual/deformer/) | Warp and rotation deformers control groups of mesh vertices; linear interpolation can shrink rotated shapes. | Interpolation is a visual design decision with testable failure modes, not an interchangeable implementation detail. |
| [MCS rig implementation](https://github.com/rodriveracom/modular-character-studio/blob/6d10bb9168380448baf723463d67a3c40abcf4e6/src/rig/skeleton.ts) | Explicit bind/pose resolution and special attachment fitting exist in a concrete local reference. | Useful mechanics, but profile- and clip-specific assumptions need falsification before reuse. |
| [Sprite H3 freeze](https://github.com/rodriveracom/sprite_h3/blob/9e0567e32f748c4327c9d5f45fe8268146c9c62c/src/sprite_h3/services/builds.py) | Curation preserves source provenance and freezes selected frames into durable products. | Bring provenance/selection/freezing to all creative representations; keep acceptance and complete integrity explicit. |

This is an evidence comparison, not a performance benchmark, licensing recommendation or
engine selection. A future engine decision must account for supported deformation, headless
execution, deterministic seeking, export/IR fidelity, dependency/licensing constraints and
production renders across our actual cast. No runtime package is installed by this document.

## 12. Required review cases and migration boundary

| Case | Observable truth needed before implementation acceptance |
|---|---|
| Second morphology | At least two materially different cast profiles use declared capabilities; no hidden humanoid limb assumptions |
| Asymmetric facing | A logo/accessory stays correct through facing changes; unauthorized reflection refuses |
| Extreme motion | Wrist/neck/shoulder joins and masks stay coherent at maximum admitted poses; rendered inspection required |
| Target interaction | Pointing/grip/gaze consumes real resolved target data; moving the target changes the result or yields unreachable diagnostics |
| Loop and contact | Boundary pose, required velocity continuity and foot/prop contacts are evaluated with declared timing and tolerance |
| Out-of-order sampling | Sequential render and random-access samples agree under the pinned deterministic contract |
| Delivery change | Portrait and landscape get distinct resolution/qualification; one profile's acceptance does not leak to another |
| Occlusion controls | Real clipped/hidden content fails; intentional hand/prop and actor/desk overlaps do not falsely fail |
| Empty/duplicate/missing | Required missing parts, target IDs, clips or evidence fail; explicit optional absence remains represented |
| Provenance tamper | Changing frame, rig, sheet metadata, scorecard or evidence bytes invalidates the consumed artifact envelope |
| Stale/partial freeze | Inspectable incomplete build exists, but cannot satisfy a required production capability matrix |
| Agent regression | A candidate that improves one metric but damages identity, clarity or contact loses selection |
| Runtime reconciliation | Timeout/cancel/late result cannot duplicate billing through ungoverned retries or overwrite selected revision |

**Migration proposal, all implementation held pending review:** commission articulated source
art and admission fixtures; ratify coordinate/time/identity contracts; implement one shared
headless resolve/render/evaluate path; prove whole data flow across two cast morphologies and
two delivery profiles; then migrate legacy surfaces and provider adapters under their own
charters. These are dependency stages, not permission to drop the broader expressive scope.
Existing whole-body assets remain explicitly legacy/static/cel capabilities until replaced by
admitted parts. Old episodes pin old adapters/assets; no silent reinterpretation of an action,
size token or mirror permission. Schema migrations produce new revisions with traceable
source and equivalence/regression evidence.

## 13. Open decisions and the external review request

The rigging and Sprite evidence is grounded. Several earlier bible phases remain unfinished:
complete compiler/materializer and HUD/comic-slides data-flow census; timing/audio/pacing
calibration; sourced delivery safe-area/readability criteria; qualification implementation for
the full deformation/filter domain. These are visible review dependencies, not implemented
contracts or reasons to pretend the present prototype already satisfies this bible.

External reviewers should return concrete counterexamples and proposed contract amendments:

1. Can the part/rig/performance model represent convincing acting across our morphologies,
   facial motion and prop contact? Name a production case it cannot represent.
2. Which deformation primitives and interpolation/constraint rules are necessary, and which
   should remain explicit unsupported capabilities until qualified?
3. Are coordinate, time, mirroring and blend semantics unambiguous enough for two independent
   implementations to produce the same poses? Identify unresolved degrees of freedom.
4. Is the authored/resolved/paint-evidence split sufficient to prevent validator/renderer
   divergence and false containment, including camera movement and motion blur?
5. Does the headless contract preserve Runtime effect authority while giving Codex enough
   localized evidence and editable control to improve real creative outcomes?
6. Which test would falsify each quality claim? Where must the evaluator abstain or defer to
   rendered human judgment? Propose negative controls, not only happy-path samples.
7. What gaps must be closed before schema ratification and implementation charters? Distinguish
   a design blocker from a later empirical calibration requirement.

Review completion means a durable disposition for these questions and the open phase gaps,
plus a revised bible that states accepted semantics and remaining bounded research. It does
not mean that implementation has begun. The operator's documentation-first sequence governs.
