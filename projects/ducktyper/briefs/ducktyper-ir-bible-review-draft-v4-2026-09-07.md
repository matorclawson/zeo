---
n: 10
project: ducktyper
status: ACTIVE
created: '2026-09-07'
updated: '2026-09-07'
genre: brief
requested_by: Operator 2026-09-07 consume both confirmation reviews on issue 605
brief: ducktyper-sparring-ir-bible
prepared_by: Principal (DuckTyper) dtp3, profrod-principal
provenance: V3 profile confirmed by both reviewers; v4 corrects explicit fixture scopes
  and removes duplicate policy authority; prior versions retained.
slug: review-draft-v4
---

# DuckTyper IR Bible — articulated characters and inspectable creative production

**Created:** 2026-09-07 · **Last-updated:** 2026-09-07 · **Status:** `REVIEWED PROFILE; FIXTURE CORRECTION v4`

**Review target:** a rich, explicit intermediate representation that lets Codex, operating
through ZEO Runtime, inspect a production, propose bounded changes, measure their effects and
improve it. It must express excellent character acting and rigging, composition and timing
without hiding decisive behavior in renderer conventions or provider prompts.

**Revision delta:** both reviewers confirmed the v3 declared profiles ready for schema
design. V4 corrects the fixture's omitted contact/crop time scopes and explicitly identifies
its apex-only diagnostics. It removes duplicate track angle policy and makes the hold phase
reference its canonical interval. No evaluation equations or numerical expectations change.
The [confirmation ledger](ducktyper-ir-bible-review-confirmation-v1-2026-09-07.md) records
the exact reviewed commit, the remaining correction and its checks. Earlier versions remain
unchanged. Review confirmation is not production qualification or implementation authority.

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

Bone evaluation follows the explicit DT-2D-1 equations and parent-first order in §14.1.
Channel operations and positive multiplicative scales follow §14.2. Reflection is a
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

**Proposed time contract:** authored timestamps use integer ticks; evaluation uses exact
rational ticks under §14.5, including fractional-rate and shutter samples. Intervals are
start-inclusive/end-exclusive. Source frame index, source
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

Resolve actor/prop transforms and camera motion, but retain support before each crop/mask,
after that operation and after compositing (§14.6). Never judge unintended clipping solely
from surviving paint. An actor can fit inside a viewport yet be hidden by a caption. Pairwise box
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
no location/evidence is not actionable. “Grip/contact positional residual 18 delivery pixels over frames
24–31 under the immutable contact tolerance” is testable. Pointing uses a distinct explicit
ray and angular/forward-direction criterion. Whether the gesture communicates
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
rejection → retain lineage. Each patch names permitted leaf operations, limits, intended effect and expected-parent/value
preconditions. Success criteria, targets and weights belong to a separately pinned EvaluationContract
(§14.7); candidates cannot edit their own passing condition. Candidate text and embedded image instructions
are untrusted data, never authority to change policy or execute effects. Runtime caps cost,
attempts and effects; no improvement or uncertainty yields an explicit stop/abstention.
Selection does not erase losing candidates or mutate the accepted parent. Reverting selection
means a new decision pointing at an earlier immutable revision, with appropriate receipts.

## 10. Complete synthetic authored/resolved conformance fixture

This replaces v1's symbolic-only example. It specifies all geometry, anchors, tracks,
targets, timing obligations and expected results needed for hand derivation. It is a
synthetic actor, not a claim ProfRod has been rigged. No font, image provider or TTS is
needed for this arithmetic. The pi/2 strings denote a mathematical constant in this
**documentation fixture**, not a shipped schema expression language.

The full fixture appears below and as [JSON](evidence/ir-bible-pointing-fixture-v4-2026-09-07.json).
Part coordinates are asset-local, filled opaque, without strokes/filters. Missing pose
channels use the §14 identities. There are no solver constraints: an authored gesture
independently satisfies assertions, showing that an assertion need not be a solver input.
Word-stress uncertainty is synthetic, not measured TTS evidence.

**Explicit fixture scope:** contact and no-unpermitted-crop assertions reference
whole-performance, whose endpoint events reference the initial and settled keys. Admission
requires those endpoint ticks to equal performance.interval exactly; a mismatch refuses as
PERFORMANCE_SCOPE_MISMATCH. In this single-play fixture the interval is [0,96000), containing
60 presented samples, ticks 0 through 94400 at steps of 1600, plus its exact start
(already frame 0). The end is excluded. Missing intervalRef or coverage refuses as
ASSERTION_SCOPE_MISSING; no whole-performance default is inferred.

The two expected apex crop probes are separate point diagnostics. Each names gesture-apex
and an eventOnlyReasonRef resolving to the immutable contract's pointDiagnosticScopes entry;
that entry must authorize the same event and state why an event-only check is appropriate.
This diagnostic authorization does not weaken the interval crop assertion. Production paint
qualification remains UNKNOWN even when the synthetic polygon checks pass.

The arm track references rig.rotationChannels.armRotation as its sole winding-policy source.
performance.phases.hold references phaseIntervals.gesture-hold as its sole endpoint source;
it does not repeat a second endpoint pair. Phase metadata, interval definitions and full
performance endpoint dependencies are explicitly protected from candidate patches.

~~~json
{
  "fixtureId": "dt-ir-review-pointing-v4",
  "purpose": "Complete synthetic arithmetic fixture; no cast or pixel-quality acceptance",
  "profile": "DT-2D-1",
  "ticksPerSecond": 48000,
  "delivery": {
    "widthPx": 64,
    "heightPx": 64,
    "fps": {
      "num": 30,
      "den": 1
    },
    "originTick": 0,
    "sampleOffsetTick": 0,
    "shutter": "none",
    "sceneToDelivery": [
      1,
      0,
      0,
      1,
      0,
      0
    ]
  },
  "rig": {
    "actorToScene": [
      1,
      0,
      0,
      1,
      0,
      0
    ],
    "bones": [
      {
        "id": "root",
        "parent": null,
        "bind": {
          "translation": [
            10,
            20
          ],
          "rotationRad": 0,
          "scale": [
            1,
            1
          ],
          "reflection": "none"
        }
      },
      {
        "id": "arm",
        "parent": "root",
        "bind": {
          "translation": [
            2,
            0
          ],
          "rotationRad": 0,
          "scale": [
            1,
            1
          ],
          "reflection": "none"
        }
      }
    ],
    "parts": [
      {
        "id": "arm-art",
        "bone": "arm",
        "attachment": [
          1,
          0,
          0,
          1,
          0,
          0
        ],
        "polygon": [
          [
            0,
            -0.5
          ],
          [
            4,
            -0.5
          ],
          [
            4,
            0.5
          ],
          [
            0,
            0.5
          ]
        ],
        "drawOrder": 0
      },
      {
        "id": "hand-art",
        "bone": "arm",
        "attachment": [
          1,
          0,
          0,
          1,
          0,
          0
        ],
        "polygon": [
          [
            4,
            -1
          ],
          [
            6,
            -1
          ],
          [
            6,
            1
          ],
          [
            4,
            1
          ]
        ],
        "drawOrder": 1
      },
      {
        "id": "foot-art",
        "bone": "root",
        "attachment": [
          1,
          0,
          0,
          1,
          0,
          0
        ],
        "polygon": [
          [
            0,
            -1
          ],
          [
            2,
            -1
          ],
          [
            2,
            0
          ],
          [
            0,
            0
          ]
        ],
        "drawOrder": 2
      }
    ],
    "anchors": {
      "sole": {
        "bone": "root",
        "point": [
          1,
          0
        ]
      },
      "rayOrigin": {
        "bone": "arm",
        "point": [
          4,
          0
        ]
      },
      "rayThrough": {
        "bone": "arm",
        "point": [
          6,
          0
        ]
      }
    },
    "rotationChannels": {
      "armRotation": {
        "bone": "arm",
        "channel": "rotationDelta",
        "angleDomain": "unwrapped",
        "windingReferenceRad": 0
      }
    }
  },
  "scene": {
    "floor": {
      "id": "floor",
      "segment": [
        [
          0,
          20
        ],
        [
          64,
          20
        ]
      ]
    },
    "label": {
      "id": "bottleneck",
      "box": [
        11,
        29,
        13,
        31
      ],
      "anchor": [
        12,
        30
      ],
      "revealTick": 38400
    }
  },
  "performance": {
    "interval": [
      0,
      96000
    ],
    "timeMap": {
      "kind": "play",
      "destination": [
        0,
        96000
      ],
      "sourceTrim": [
        0,
        96000
      ],
      "rate": {
        "num": 1,
        "den": 1
      },
      "repeatCount": 1
    },
    "tracks": {
      "armRotation": {
        "bone": "arm",
        "channel": "rotationDelta",
        "interpolation": "linear",
        "operation": "replace",
        "weight": 1,
        "priority": 0,
        "keys": [
          {
            "id": "initial",
            "tick": 0,
            "valueRad": 0
          },
          {
            "id": "stroke-start",
            "tick": 24000,
            "valueRad": 0
          },
          {
            "id": "apex",
            "tick": 48000,
            "valueRad": "pi/2"
          },
          {
            "id": "hold-end",
            "tick": 72000,
            "valueRad": "pi/2"
          },
          {
            "id": "settled",
            "tick": 96000,
            "valueRad": 0
          }
        ],
        "rotationChannelRef": "armRotation"
      }
    },
    "phases": {
      "preparation": [
        0,
        24000
      ],
      "stroke": [
        "stroke-start",
        "apex"
      ],
      "hold": {
        "intervalRef": "gesture-hold"
      },
      "retraction": [
        "hold-end",
        "settled"
      ]
    },
    "solverConstraints": []
  },
  "events": {
    "word-stress": {
      "tick": 48000,
      "uncertaintyTicks": [
        -480,
        480
      ],
      "provenance": "Synthetic fixture annotation, not measured speech"
    },
    "gesture-apex": {
      "trackKey": "apex"
    },
    "label-reveal": {
      "tick": 38400
    },
    "gesture-hold-end": {
      "trackKey": "hold-end"
    },
    "performance-start": {
      "trackKey": "initial"
    },
    "performance-end": {
      "trackKey": "settled"
    }
  },
  "evaluationContract": {
    "id": "point-bottleneck-ec1",
    "requiredPointing": {
      "targetRef": "bottleneck",
      "originAnchor": "rayOrigin",
      "throughAnchor": "rayThrough",
      "maxAngleErrorRad": 0.01,
      "forwardOnly": true,
      "intervalRef": "gesture-hold",
      "coverage": "every-presented-sample-plus-start-event"
    },
    "temporalRelations": [
      {
        "a": "gesture-apex",
        "b": "word-stress",
        "offsetWindowTicks": [
          -2400,
          2400
        ]
      },
      {
        "a": "gesture-apex",
        "b": "label-reveal",
        "offsetWindowTicks": [
          0,
          57600
        ]
      }
    ],
    "minimumPreparationTicks": 12000,
    "minimumStrokeTicks": 12000,
    "assertions": [
      {
        "kind": "kinematicContact",
        "source": "sole",
        "target": "floor",
        "maxDistancePx": 1e-09,
        "intervalRef": "whole-performance",
        "coverage": "every-presented-sample-plus-start-event"
      },
      {
        "kind": "noUnpermittedCrop",
        "part": "hand-art",
        "viewport": [
          0,
          0,
          64,
          64
        ],
        "intervalRef": "whole-performance",
        "coverage": "every-presented-sample-plus-start-event"
      }
    ],
    "patchAuthority": {
      "baseFixture": "dt-ir-review-pointing-v4",
      "expectedSelectionRevision": "selection-r0",
      "allow": [
        {
          "op": "replace",
          "path": "/performance/tracks/armRotation/keys/2/tick",
          "expected": 48000,
          "range": [
            45600,
            50400
          ]
        }
      ],
      "protect": [
        "/evaluationContract",
        "/rig",
        "/scene",
        "/events/word-stress",
        "/events/gesture-hold-end",
        "/phaseIntervals",
        "/performance/phases",
        "/performance/interval",
        "/events/performance-start",
        "/events/performance-end"
      ]
    },
    "numericTolerance": 1e-09,
    "productionPaintQualification": "UNKNOWN: synthetic geometry is not a qualified renderer tuple",
    "pointDiagnosticScopes": {
      "viewport-loss-at-apex": {
        "eventRef": "gesture-apex",
        "reason": "Synthetic viewport-loss arithmetic at the apex only; does not establish full-performance crop acceptance or production paint qualification."
      }
    }
  },
  "expected": {
    "atTick24000": {
      "armWorld": [
        1,
        0,
        0,
        1,
        12,
        20
      ],
      "rayThrough": [
        18,
        20
      ],
      "sole": [
        11,
        20
      ]
    },
    "atTick48000": {
      "armWorld": [
        0,
        1,
        -1,
        0,
        12,
        20
      ],
      "rayOrigin": [
        12,
        24
      ],
      "rayThrough": [
        12,
        26
      ],
      "handCorners": [
        [
          13,
          24
        ],
        [
          13,
          26
        ],
        [
          11,
          26
        ],
        [
          11,
          24
        ]
      ],
      "pointingAngleErrorRad": 0,
      "soleFloorDistancePx": 0,
      "apexMinusWordStressIntervalTicks": [
        -480,
        480
      ]
    },
    "acceptedArithmeticPatch": {
      "op": "replace",
      "path": "/performance/tracks/armRotation/keys/2/tick",
      "value": 48480,
      "resultOffsetIntervalTicks": [
        0,
        960
      ],
      "state": "NUMERICALLY_ELIGIBLE; production selection held"
    },
    "rejectedPatch": {
      "op": "replace",
      "path": "/evaluationContract/requiredPointing/targetRef",
      "value": "floor",
      "reason": "PROTECTED_SUCCESS_CONDITION"
    },
    "rejectedSelection": {
      "expectedParent": "selection-r0",
      "actualParent": "selection-r1",
      "reason": "STALE_EXPECTED_PARENT"
    },
    "cropProbeAtApex": {
      "actorTranslateX": 52,
      "preHandBox": [
        63,
        24,
        65,
        26
      ],
      "postViewportBox": [
        63,
        24,
        64,
        26
      ],
      "lostArea": 2,
      "result": "UNPERMITTED_CROP",
      "eventRef": "gesture-apex",
      "eventOnlyReasonRef": "viewport-loss-at-apex"
    },
    "fullyOutsideProbeAtApex": {
      "actorTranslateX": 54,
      "preHandBox": [
        65,
        24,
        67,
        26
      ],
      "postViewportBox": null,
      "lostArea": 4,
      "result": "UNPERMITTED_CROP",
      "eventRef": "gesture-apex",
      "eventOnlyReasonRef": "viewport-loss-at-apex"
    },
    "holdSwingCounterexample": {
      "candidateExtraKey": {
        "id": "hold-swing",
        "tick": 60000,
        "valueRad": "pi"
      },
      "instantaneousApexAngleErrorRad": 0,
      "sampleFrameIndex": 37,
      "sampleTick": 59200,
      "sampleArmRotationRad": "29*pi/30",
      "samplePointingAngleErrorRad": 1.8595896033106174,
      "expectedAssertion": "FAIL_POINTING_INTERVAL",
      "patchAdmission": "REFUSED_NOT_IN_LEAF_ALLOWLIST",
      "purpose": "Tests the assertion independently on a schema-shaped candidate; normal patch authority independently refuses this added key"
    },
    "shiftedWordStress": {
      "wordStressTick": 96000,
      "possibleOffsetTicks": [
        -48480,
        -47520
      ],
      "expectedVerdict": "FAIL"
    },
    "uncertainWordStress": {
      "possibleOffsetTicks": [
        -3000,
        0
      ],
      "expectedVerdict": "UNKNOWN"
    },
    "missingWordStress": {
      "expectedVerdict": "EVIDENCE_UNAVAILABLE"
    }
  },
  "phaseIntervals": {
    "gesture-hold": {
      "startEvent": "gesture-apex",
      "endEvent": "gesture-hold-end",
      "endExclusive": true
    },
    "whole-performance": {
      "startEvent": "performance-start",
      "endEvent": "performance-end",
      "endExclusive": true
    }
  }
}
~~~

At the apex, root is T(10,20); arm origin is (12,20), rotation π/2. An arm point (x,y)
therefore maps to (12-y,20+x). Hand corners are (13,24),(13,26),(11,26),(11,24).
The ray from (12,24) through (12,26) points forward to (12,30) with zero angle error.
The sole at (11,20) lies on the floor. At tick 36000 the arm matrix is
[sqrt(1/2),sqrt(1/2),-sqrt(1/2),sqrt(1/2),12,20], and its ray-through point is
(12+3*sqrt(2),20+3*sqrt(2)). These expected values were specified before any future renderer.

Moving the apex to tick 48480 preserves its π/2 pose at that event and shifts its possible
stress offset to [0,960], inside [-2400,2400]. Preparation/stroke minima still pass.
This makes the patch **numerically eligible**, not selected or visually approved. V3 also
checks pointing throughout [apex,hold-end), not only at the apex; the unchanged π/2 hold
satisfies that interval obligation after the patch.
Target substitution and stale-parent selection must fail even if their metric improves.
Shifting word stress by 48000 ticks without changing the gesture violates synchronization;
retaining a speechAlignmentRef string cannot make it pass.

With actor x translation +52, the hand spans x=63..65 before the viewport; half is removed.
At +54 it vanishes entirely. Both must fail cropping, despite surviving pixels fitting the
viewport or being absent. These supports are mathematical expectations. **Production paint
qualification remains UNKNOWN** until a real renderer/probe tuple is qualified.

The [arithmetic receipt](evidence/ir-bible-review-v3-focused-receipt-2026-09-07.json)
records focused round-2 counterexample and fixture checks against independently stated
expectations. It does not establish product enforcement, two-engine conformance or visual
quality. The previous 38-check v2 receipt remains historical evidence.

The [v4 scope receipt](evidence/ir-bible-review-v4-scope-receipt-2026-09-07.json)
records scope-presence refusal probes, endpoint/reference checks, synthetic full-performance
contact/crop coverage and unchanged numerical expectations. These are documentation checks,
not an implemented production schema validator or renderer.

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

**Review checkpoint, 2026-09-07:** both reviews of v3 at
5061f45567c84c3e53320fcc60a2678b83f69efc recommend proceeding to schema design of the
declared profiles. The questions below remain the original review charter and the broader
research boundaries; they do not open another broad review loop. The v4 fixture consistency
correction is recorded separately from the reviewers' confirmation of v3. Qualification,
calibration, wider expressive obligations and implementation authorization remain distinct.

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

## 14. Proposed normative evaluation profile — DT-2D-1

**Proposal status:** these equations close specific semantic ambiguities for review. They do
not select an engine or claim production qualification. A backend declaring DT-2D-1 must obey
these meanings; different behavior requires a separately specified profile and new resolved
artifacts. Expressive deformation and acting remain in scope. Unqualified capabilities remain
explicit research/acceptance obligations, not silently removed features.

### 14.1 Bind, pose, inheritance and numerical order

Bind pose is immutable registration. Default/rest performance is a separate clip. Let bind
translation/rotation/positive scale be tb, rb, sb; final pose contributions are dp, dr, sp,
with identities zero, zero, one. Translation is in parent coordinate axes. Fixed reflection F
is identity or diag(-1,1,1). Column-vector, x-right/y-down conventions from §5 apply.

**L = ((T(tb + dp) × R(rb + dr)) × S(sb ⊙ sp)) × F**

**W_root = L_root; W_child = W_parent × L_child**, in character space. Actor and camera
transforms follow in the order in §5. Parentheses specify arithmetic order; the rightmost
transform acts first on a point. The child's bind rotation does not rotate dp before addition.
R(theta) has rows [cos(theta), -sin(theta)] and [sin(theta), cos(theta)].

Evaluate parents before children in topological order; among ready independent nodes, use
ascending UTF-8 bytes of stable ID. **Post-order is not parent-before-child.** Constraints have
their own dependency order, unique ordered writes and cycle checks. Recompute changed
descendants before a dependent constraint reads them. Draw order remains independent.
Every resolved actor draw list must have unique integer drawOrder values: duplicates refuse
admission, with no hidden stable-ID or DOM tie-break. Check initial lists and all authored
change events. Reordering or swapping attachments applies an atomic new list at an exact
stepAfter event time; validate that whole list, not transient intermediate assignments.

DT-2D-1 has **full affine inheritance**. A rotated child beneath a nonuniformly scaled parent
can shear: that is the specified result, not an option for a backend to discard scale.
Do not add undefined inheritance booleans. Spine defines named inheritance modes; reproducing
them would require their actual semantics. [Spine format](https://us.esotericsoftware.com/spine-json-format).

Nonuniform scale is not globally banned: squash-and-stretch remains representable. A
morphology can require a part to preserve lengths/angles; admission checks that requirement
or uses a separately specified compensation profile. It cannot silently substitute no-scale
inheritance. An affine-transformed art part is not necessarily Euclidean-rigid. Reflection
is a fixed discrete choice; animated scale is positive and cannot cross zero to flip.
Hiding uses visibility, not zero scale. Singular/nonfinite transforms refuse dependent
operations. For inversion, the 2×2 linear block must satisfy infinity-norm condition number
||A||∞ * ||inverse(A)||∞ <= 1e12; this numerical-admission threshold is distinct from visual
quality tolerances. An inverse that overflows or fails the check refuses.

Use binary64, round-to-nearest ties-to-even, explicit matrix order, no implicit fused
multiply-add, and dot-product accumulation in index order. Skin contributions use ascending
bone ID. Pin math library, compiler/runtime settings and canonical serializer. Within one
pinned tuple, repeated/randomly sought **resolved numeric payloads** must match bit-for-bit
after fixed negative-zero normalization. Receipt IDs and wall clocks are outside that payload.
Across implementations compare channels, anchors and part-support vertices within immutable
unit-bearing fixture tolerances. The suggested 0.05 delivery-pixel pose tolerance needs
calibration; it is not adopted as a universal production gate. This mathematical fixture uses
1e-9 absolute units for its small coordinates.

Resolved geometry equality, decoded pixel equality and encoded-byte equality are distinct.
Pixel identity requires a separately pinned raster tuple. No universal cross-encoder
video-byte identity is promised. Small pose errors can change occupancy at a pixel threshold;
paint qualification has its own error envelope.

### 14.2 Channels, winding, easing and layer equations

A numeric layer supplies values in the bone's parent-coordinate pose space. Delta operations
name an immutable reference pose and sample with explicit reference values; they do not
silently use today's bind pose. Missing channels contribute nothing, even under replace.

For current contribution x, layer value v, reference v_ref, and weight w in [0,1]:

| Operation | Translation and unwrapped rotation | Positive scale |
|---|---|---|
| replace | x := v, requires w=1 | x := v, requires w=1 |
| blend | x := (1-w)*x + w*v | x := exp((1-w)*log(x) + w*log(v)), componentwise |
| addDelta | x := x + w*(v-v_ref) | Forbidden; use multiplyRatio |
| multiplyRatio | Forbidden | x := x * exp(w*log(v/v_ref)), componentwise |

Apply layers in ascending integer priority. Two active writes to the same channel cannot
share priority. Masked-out and nonoverlapping writes do not conflict. Initial contributions
are zero translation/rotation and unit scale. Missing layers are no operation; a zero delta
and unit ratio are neutral for their modes. Matrix lerp is not a substitute.
A replace layer with w != 1 refuses admission; it never degrades silently into blend.
All weights must be finite and within their declared domain.

Every rotation channel declares one immutable channel definition with angleDomain
(**unwrapped** or **shortestArc**) and a common windingReferenceRad. All layers writing that
channel reference the same definition; mismatched domains or reference revisions refuse
admission. Source tracks with other conventions must be explicitly converted before admission.
Unwrapped values retain authored winding, including intentional π and multiple turns.
For shortestArc, lift the first key to reference + wrap(first-reference), where wrap maps to
(-π, π] with +π ties; lift subsequent keys cumulatively using that same wrap rule.
Lift reference-pose samples consistently before layer arithmetic. Never align a layer to
another layer's runtime value or to the last sampled frame.

The review's 350° unwrapped plus 10° shortestArc pair therefore refuses. If both tracks
explicitly use shortestArc with common reference 360°, first keys lift to 350° and 370°;
a 0.5 blend yields 360°. If both are unwrapped, explicit values 350° and 10° blend to 180°;
that is the declared long-winding arithmetic, not permission for an implicit nearest-angle
correction. For +170° to -170° with reference 0, unwrapped midpoint is 0°, shortestArc +180°.

Discrete channels use stepAfter: the new key owns its exact time. Numeric channels specify
linear, stepAfter, or numeric cubic-Bezier easing with x controls in [0,1]. Normalize time,
invert the monotone x curve, then interpolate with its y value. DT-2D-1 uses 60 bisection
steps, updating the left bound when x(mid) <= requestedX, then taking the midpoint;
exact endpoints bypass iteration. Overshoot is admitted only within the channel's valid
domain. Hold each channel's endpoint outside its first/last keys. Duplicate key times fail.

### 14.3 Deformation coordinates and contact solving

For proposed **linear blend skinning**, p0 is a vertex in character bind space with asset
registration already applied. B_i is bone i's bind-world matrix; W_i(t) is its posed matrix
after constraints, also in character space. Pre-skin morph delta d(t) is in bind space:

**p(t) = sum_i w_i * [W_i(t) × inverse(B_i) × (p0 + d(t))].**

Admission checks nonnegative finite weights and abs(sum-1) <= 1e-12, normalizes
once in fixed ordered arithmetic, and pins the result. Renderers do not renormalize silently.
Bind inverses must exist. Actor/camera placement follows skinning once. Compatible path
morphs require matched command/control-point identity. Post-skin morphs, dual-quaternion
skinning and warp deformers need separate semantics and combined-domain qualification.
Naming LBS does not prove its rendered quality or admit all deformations.

Contacts name participants, constrained degrees of freedom (position/orientation), anchors,
reference space, active interval and tolerances. Pointing instead names **two distinct ray
anchors**, origin and through-anchor, and a target anchor. A zero-length ray is invalid;
a target behind the origin fails forward-pointing requirements. Which visible ray reads as
pointing is a cast-specific design/calibration choice.

The proposed planar2R subprofile specifies positive link lengths l1,l2, links resting along
+x, a similarity-transform solver frame, no link-scale animation, and explicit bendSign ±1.
It is not silently applied through a nonuniform/sheared ancestor. For target (x,y) in that
frame, d=hypot(x,y), c=(d*d-l1*l1-l2*l2)/(2*l1*l2):

**theta2 = bendSign * acos(c)**

**theta1 = atan2(y,x) - atan2(l2*sin(theta2), l1+l2*cos(theta2)).**

Convert solved local angles to pose deltas by subtracting bind angles. Reach is the annulus
[abs(l1-l2), l1+l2], not only an outer disc. Roundoff-only c excursions use a pinned epsilon;
geometric failures follow explicit refuse or clampToReachKeepDirection, with clamps recorded.
At d=0 direction/fold orientation is underdetermined: this subprofile refuses. No automatic
branch flip occurs near extension. If joint limits invalidate the selected branch, refuse.
Solved angles are aligned to an explicitly supplied authored winding reference using a
shortest-arc difference with +π ties. A continuous branch-cut traversal or planned branch
change needs authored transitions or a separately qualified deterministic bake; sample order
cannot choose the winding. Continuity checks still apply. Under the y-down convention,
lengths 5/5, target (6,0), bendSign +1 gives elbow (3,-4): above the target line on screen.

This is one specified solver capability, not a unilateral cap on the program. Longer chains,
nonuniform-scale IK, coupled contacts and dynamics remain named design/research obligations.

For a cup transfer, the object has one authoritative pose source at a time. An authored cup
world track with both hands following it is an acyclic option. A transfer occurs atomically
at an exact event time: old owner before, new owner at/after. PreserveWorldPose bakes

**newOffset = inverse(newParentWorld(t)) × objectWorld(t-)**

from the immutable timeline, recording the left-limit pose and dependencies. It never reads
mutable previous-frame state. Singular inverses refuse. Two simultaneous independent object
owners or mutually controlling hands form a coupled system; they cannot fall through to
this acyclic profile. Attach/release events are data, not external effects on frame seeking.
PreserveWorldPose guarantees **C0 only**. Required C1 must separately compare final world
velocity on both sides in destination time; transferring between differently moving parents
can preserve position while changing velocity.

### 14.4 Constraint inputs, assertions and narrative timing

Separate solverConstraints from an immutable EvaluationContract.assertions. A solver's
satisfied flag is not an evaluator result. Distinguish:

1. **Algebraic/kinematic:** independently recompute residuals against original requirements
   from resolved transforms, with analytic fixtures catching shared-transform errors.
2. **Paint contact/visibility:** use qualified actual support or paired production evidence.
   A foot anchor on the floor does not prove the foot artwork touches the floor.
3. **Perceptual/semantic:** inspect rendered/listened evidence under the relevant rubric.

Anchor residuals are useful for class 1, not intrinsically circular because they read resolved
data. They cannot stand in for class 2. Inject a lying solver flag and a misregistered foot:
the corresponding independent checks must catch these different errors. A conservative hull
may enclose empty space; hull intersection alone cannot prove physical paint contact.

Gesture phases name stable events: preparation start/end, stroke start/apex/end, optional
hold, and retraction/settle. TemporalRelation requires eventA - eventB within a named
[minOffset,maxOffset] window. Speech alignment supplies word/stress anchors and uncertainty.
Do not invent stress from a word onset. Classify valid, nonempty possible-offset interval P
against the closed allowed interval A:

| Relationship | Verdict |
|---|---|
| P is wholly contained in A | PASS |
| P is disjoint from A | FAIL |
| P contains both permitted and forbidden offsets | UNKNOWN |
| Required alignment evidence is absent | EVIDENCE_UNAVAILABLE |
| Evidence/interval is malformed or invalid | EVIDENCE_INVALID |

A boundary value in A is permitted. Only PASS with complete required coverage satisfies
acceptance. Definite failures remain failures even if other evidence is unavailable; retain
those unavailable findings too. A certainly late gesture needs retiming, not merely more
precise alignment. Phase minima, windows and uncertainty policy belong to the independent
contract. No universal synchrony window is inferred from literature for our cast/TTS.

Every assertion declares temporal scope: either an explicit intervalRef and coverage or an
eventRef with a contract-authorized reason for evaluating only that event. Naming a phase
alone does not assert its behavior. Sustained pointing in this fixture binds the positive
half-open interval from gesture apex to hold end and checks every presented sample within
it, plus the exact start event. Scope resolves per (performance, segment, cycle, event ID);
a repeated event cannot silently select one occurrence. No presented samples in a required
interval means NO_PRESENTED_COVERAGE, not a vacuous PASS. A definite failing sample yields
FAIL; otherwise any unknown/unavailable/invalid coverage prevents PASS. Continuous-time
assertions need a separately declared qualified coverage method; presented samples do not
prove the behavior between them. Endpoint **event identities** and coverage policy are
protected contract inputs. An authorized timing-leaf patch may move a referenced event only
under the independent contract's existing bounds and temporal obligations; it cannot change
the chosen endpoint references, downgrade interval coverage or weaken those obligations.

Facial channels name actual part/morph bindings and their joint admissible domain.
Viseme/smile/blink conflicts resolve through the explicit layer masks, equations and priorities.
Individually admitted extremes do not imply an admitted combination.

Treat target error as a bounded obligation, not an unbounded optimization reward. Search may
prefer low weighted displacement from an authored reference pose subject to target and
pose-cost bounds, recording both and their fixed weights. An accurate but hyperextended
point or an onset-aligned twitch must fail protected pose/phase requirements or remain
perceptually unacceptable. These metrics cannot prove naturalness by themselves.

### 14.5 Exact sampling, segments, events and loop boundaries

Authored timestamps are integer ticks with a ticks-per-second timebase. **Evaluation times
are exact reduced rational ticks** (numerator, positive denominator), using arbitrary-precision
integers and decimal strings when JSON numeric precision is insufficient. Perform time
mapping, boundary comparisons, local subtraction and normalization entirely in exact rational
arithmetic. In particular, alpha=(q-q_k)/(q_next-q_k) is computed exactly, then converted
**once** to binary64 with round-to-nearest ties-to-even. Do not convert absolute timestamps,
time-map intermediates or shutter offsets before subtraction/division. Easing consumes this
converted dimensionless alpha; time-dependent reference samples obey the same rule.
Nonfinite results, or a nonzero exact fraction that underflows to zero, explicitly refuse as
NUMERIC_RANGE_REFUSED. Ordinary representable rounding follows the declared binary64 rule.

**t_n = originTick + n * ticksPerSecond * fps.den / fps.num**, plus any explicitly declared
rational sample offset. There is no implicit floor/nearest-tick rounding.

At 48,000 tps and 30000/1001 fps, frame 1 is 8008/5 ticks. At 24000/1001 it is exactly 2002.
Flicks (705,600,000 tps) cover useful common rates but cannot promise every rational fps,
retiming factor or shutter subdivision. Backends may use flicks internally with lossless
conversion or an explicitly bounded-error profile; the artifact contract remains rational.
[Flicks specification](https://github.com/facebookarchive/Flicks).

A time map is an ordered, nonoverlapping list of positive-duration play and hold segments
whose destination intervals exactly partition the performance interval: first start equals
performance start, adjacent end/start values match, and final end equals performance end.
Compare rational endpoints exactly. Gaps, overlaps, empty maps for positive performances,
zero-duration segments and out-of-performance segments refuse admission; never clip or infer
holds. Authors express a pause with an explicit hold and no contribution with separate
performance intervals. An endpoint-hold rule on a source channel cannot fill a missing map.
Convert source timebases exactly first. Play declares destination [s,e), source trim [a,b), positive
rational rate r and integer repeat count N, requiring e-s=N*(b-a)/r. At an active time t:

**u=r*(t-s); k=floor(u/(b-a)); q=a+(u-k*(b-a)).**

An unlooped play has N=1. A hold names an exact source sample and destination duration,
without replaying events. Explicit segments settle trim/rate/hold/loop ordering. Negative
playback needs a separately defined time-map profile; reverse *seeking* remains required.

Outside a performance's half-open interval it contributes nothing. Keys may define a closing
value at b for continuity, but source events belong to [a,b). At a loop boundary, the opening
event belongs to the new cycle once. Event projection is immutable occurrence data keyed by
event, segment and cycle, not an imperative callback executed during sampling.

Shutters declare rational offsets, weights and coverage method. Cuts, attachment switches,
visibility steps and other discontinuities partition the interval; smooth bounds cannot cross
them blindly. Unless an explicit exposure profile permits a cut-spanning exposure, shutter
support leaving its shot refuses or requires an explicitly shortened exposure with newly
recorded weights. Events never execute per shutter sample.

A source-loop diagnostic may compare the actual left limit at b with the opening value at a;
a numeric closing key can determine the limit through interpolation, while a discrete key at
excluded b cannot replace the preceding held value. Label that diagnostic's source-time scope.

**Required performance C0/C1 assertions evaluate the final resolved quantity in the assertion's
named coordinate space, after time mapping, blending, constraints and attachment changes.**
C1 uses one-sided derivatives with respect to destination seconds. Name quantity, coordinate
space, units, derivative method and tolerances in the immutable assertion. For a simple scalar,
dx/dt=(dx/dq)*(dq/dt); changing parents/transforms contributes through the full composition.
Matching source derivatives at rates 1 and 2 does not establish matching delivered velocities.
World-space contact/transfer assertions must not accidentally compare only bone-local velocity.
Use analytic derivatives where defined; a declared qualified numerical method must carry its
error/coverage. Central differences across the join can conceal mismatch. Discontinuities and
holds require explicit continuity policy/waivers. Position preservation and equal endpoint
pixels do not establish C1. Unknown derivative evidence cannot become a continuity PASS.

### 14.6 Paint stages, compositional qualification and camera/filter domains

Keep three attributed supports with operation ID and declared purpose:

- preOperationSupport: before the relevant crop, clip or mask;
- postOperationSupport: what survives that operation;
- visibleContribution: what remains after scene compositing.

Judge protected paint loss from pre/post support, not only surviving pixels. A fully offscreen
required hand still fails. An eye mask or behind-desk overlap does not authorize unrelated
viewport cropping. A probe that changes layout/filter context gives unknown, not a bound.
[SVG bounding-box semantics](https://www.w3.org/TR/SVG2/coords.html#BoundingBoxes).

Reuse existing D5 classes. The [painted-bounds design §5.3–5.6 and E5/E7](ducktyper-principal-review-painted-bounds-2026-08-30.md)
already defaults unproved cases to context-raster, requires production A/A comparison,
addresses clipped-away content, and treats the two-term scale fit as a hypothesis.
Its design text is not proof every rig case is implemented or qualified.

| Class | Proposed rig extension | Qualification obligation |
|---|---|---|
| affine-local | Transform admitted local part support by ordered pose/attachment/actor/camera matrices and union | Prove locality/domain, include raster error padding, compare against paired production observations |
| parametric-qualified | A conservative formula over the combined bounded deformation/expression/effect domain | Bind formula/version/domain/error and prove coverage; isolated 1D sweeps are insufficient |
| context-raster | Full effective-context measurement when separability, effects or temporal bounds are unproved | Complete context key and observation coverage; no extrapolated reuse |

For affine-local parts, **H_actor(t) = union_i M_i(t) H_i**, optionally enclosed by an outer
hull. Affine mapping preserves set containment; **matrix products do not commute**.
An enclosing hull can conservatively reject a good layout; it cannot claim precise contact
or visibility. Seam covers, overlap patches, shadows and swapped attachments are explicit
contributors or qualified context effects. Omitting join art invalidates the envelope.

This saves repeated raster work only inside qualified domains; it is not one raster forever,
nor a theorem for arbitrary generated/filtered art. Alpha policy, occupied-pixel-cell hull
convention, raster scale, color/compositing, filter/mask regions, renderer tuple and padding
belong to the evidence. Current D5 support uses alpha >=1/255 pixel cells; a higher material
threshold is diagnostic unless separately adopted. Hulls of pixel centers alone under-cover.

A bound on mesh vertex displacement is insufficient unless surface interpolation, strokes,
joins and effects are covered too. A proposed weight/range or Lipschitz construction must
supply an actual conservative bound over the combined domain. Until verified it is research;
out-of-domain cases return unknown or use context raster. Tolerances cannot be widened merely
to rescue a failed model.

Over smooth shutter intervals, unions of sampled supports dilated by certified maximum
**support-point/effect speed** times the maximum sample gap can be conservative. Bone-anchor
speed is insufficient: rotating part edges move while their anchor stands still. The bound
must cover all contributors throughout the interval; discontinuities are partitioned.
Unproved mesh/filter/temporal bounds remain context-raster or unknown for continuous claims.

Camera scale/rotation/reflection, actual transform-tree placement and filter region are joint
qualification inputs. Local-space blur below a camera transform differs from post-camera
device-space blur. Reuse D5 E5 (real filter/transform ordering) and E7 (optional bounded fit,
not self-promoting evidence). Leaving the qualified camera domain invalidates reuse.
[Filter Effects](https://www.w3.org/TR/filter-effects-1/#FilterProperty).

Qualification references and effect-result receipts bind the **complete artifact-manifest
digest**, including registration metadata and evidence. Semantic digests support lineage and
deduplication, not reuse of qualification after metadata changes. A declared canonical rule
excludes a manifest's own digest field while hashing referenced bytes. Hashes alone do not
prove authorship, authorization or visual quality.

### 14.7 Immutable success conditions and concurrent selection

A separately pinned EvaluationContract binds the brief, protected semantic targets and
relationships, target-definition dependencies, assertions, rubric, tolerances, alignment
uncertainty policy and patch authority. Candidates edit specific permitted leaf fields and
operation types with expected-parent/value preconditions. Permission on a gesture subtree
does not grant permission to change targets, reference poses, phase minima, evidence,
evaluation weights or tolerances. Target-ID indirection is protected too.

Record the dependency closure invalidated by each patch: qualifications, renders, alignment
and scorecards. Selection binds exact candidate/contract/evidence/Runtime receipt revisions.
Use compare-and-swap on the expected parent selection revision; stale state yields a conflict
and a new proposal, not silent replacement. Changing the success condition requires separate
authorization and a new contract revision.

### 14.8 Additional conformance microcases

These are specification arithmetic, not production qualification or engine code:

| Input | Expected result |
|---|---|
| Parent S(2,1), child R(π/4), point (1,0) | (sqrt(2), sqrt(2)/2); silently discarding inherited scale is nonconforming |
| Parent reflection diag(-1,1), child T(2,0)R(π/2), point (1,0) | (-2,1) |
| Current scale 1.05; multiplyRatio value 1.10/reference 1, weight 1 | 1.155; addDelta on scale refuses |
| +170° to -170°, half time | Unwrapped 0°; shortestArc +180° |
| planar2R, lengths 5/5, target (6,0), bend +1 | Elbow (3,-4), wrist (6,0); bend -1 gives elbow (3,4) |
| LBS bind translations 0 and 2 on x; posed translations 0 and 4; p0=(2,0), weights 0.5/0.5 | p=(3,0); inverse bind is essential |
| 48000 tps, 30000/1001 fps, frames 1 and 5 | 8008/5 and 8008 ticks, exactly |
| Equal loop endpoint position; incoming +1 and outgoing -1 units/s; required epsilon_v <2 | C1 fails |

The arithmetic receipt compares hand-specified expected values with direct calculations.
No second production resolver exists by this claim. Engine conformance still requires
independent implementations, shared-bug controls and production-raster qualification.


### 14.9 Round-2 counterexamples and expected outcomes

| Case | Expected result |
|---|---|
| Keys 2^53 and 2^53+2, query 2^53+1, values 0 and 1 | Normalize exactly to 1/2, convert once to 0.5; early absolute conversion giving 0 is nonconforming |
| Query 8008/5 between keys 0 and 24000 | Exact alpha =1001/15000; binary64 hex 0x1.1156f8c384072p-4 |
| Performance [0,96000), segments [0,24000), [48000,96000) | TIME_MAP_GAP; add explicit hold [24000,48000) to make coverage total |
| Segment [-1,24000) in performance [0,96000) | TIME_MAP_OUTSIDE_PERFORMANCE, never clipped |
| Equal source velocities 1 at a join, playback rates 1 and 2 | Final velocities 1 and 2 destination-units/s; FAIL_C1 when tolerance <1 |
| Cup transfer at common position, parent velocities 1 and 2 | C0 preserved; C1 fails under the same bound |
| Possible timing [-480,480], allowed [-2400,2400] | PASS |
| Possible timing [-48480,-47520], same allowed interval | FAIL, not UNKNOWN |
| Possible timing [-3000,0], same allowed interval | UNKNOWN |
| Missing or invalid timing evidence | EVIDENCE_UNAVAILABLE or EVIDENCE_INVALID respectively |
| 350° unwrapped plus 10° shortestArc on one channel | ROTATION_CHANNEL_POLICY_MISMATCH |
| Both shortestArc, common reference 360°, equal blend of first keys 350° and 10° | Lift to 350°/370°; blend to 360° |
| Replace layer weight 0.7 | REPLACE_WEIGHT_INVALID |
| Two entries in a resolved actor draw list share drawOrder 1 | DRAW_ORDER_COLLISION |

For the fixture's hold-swing canary, insert a π key at tick 60000 between the apex and
hold end. Its instantaneous apex error remains zero. Tick 60000 itself is **not** a
30-fps presented sample; frame 37 at tick 59200 is. At that frame the arm angle is
29π/30 and the actual origin/target geometry gives pointing error approximately
1.8595896033 radians, above the unchanged 0.01 bound: FAIL_POINTING_INTERVAL.
This assertion is checked independently on a schema-shaped candidate. The ordinary fixture
patch allowlist already forbids adding that key, so we do not claim the canary passed v2's
entire patch-admission path; it exposes the separate evaluator-scope gap.

The unchanged hold, including the allowed apex-time patch, must continue to pass at every
presented hold sample and its exact start. The fixture's shifted stress interval now returns
the specified FAIL, whereas partial overlap returns UNKNOWN. These repairs have different
causes and must retain different diagnostics.
