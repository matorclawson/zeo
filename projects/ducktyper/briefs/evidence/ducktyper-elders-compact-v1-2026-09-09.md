# DuckTyper — consolidated rigging review

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** FINDING

This replaces the three unforwardable35MB,76MB and14MB review packages. One file covers
all three requests: paper contracts, bound speech/governed images, and facial construction.
The review questions and code evidence survive; full movies, sound, duplicate source trees
and large repeated inline IR do not belong in the forwarding packet. Original artifacts
remain archived. No package download beyond this file is needed for the questions below.

## Requested decisions

1. Find a concrete counterexample to the implemented paper-state/contact/authority contract.
2. Find an audio substitution, conflicting mouth ownership, or provider dispatch/custody flaw.
3. Advise the next facial construction: smaller isolated ProfRod mouth versus lower-face
   replacement; complete Quackster beak cels versus separately articulated upper/lower beak.

The appendix retains every code/ and zeocore/ source record from the previous76MB packet
once, byte-for-byte. Two small diagnostic figures retain visible failure context. Their
crops, original hashes and JPEG settings are supplied. Native paint approval and full-clip
listening are not requested from these compressed stills. Operator observations of the
actual movies are recorded below. The renderer and code have not changed for this repack.

## Project and exact implementation

DuckTyper turns authored content and character assets into reproducible episodes. The
new rigging IR represents flat cutout parts and replacement drawings, with explicit
registration, contact, ordering and exact exposure timing. Codex/Runtime can inspect and
optimize permitted choices without altering the protected conditions for success.

| Work | Exact code in this review | Merge |
| --- | --- | --- |
| Paper state/contact/material contracts | DuckTyper7155d0745a6e2fc97931f13d1c5893a8e1bc509c foundation, carried unchanged in the newer snapshot | PR148 →9f85db1e |
| Bound mouth exposures and actual audio playback | DuckTyper85631309e04b3153f971aaefb77149a5d17ebe43 | PR149 →d6007da7 |
| Governed Gemini image commissioning | ZeoCore ec3fbd4433dd85e877a478c34b758c17c8ab5018 | PR58 →93a1c028 |

[DuckTyper PR149](https://github.com/rodriveracom/ducktyper/pull/149),
[ZeoCore PR58](https://github.com/profrodai/zeocore/pull/58).
Whole-program production qualification remains open. The local renderer is not the
canonical matormini painter. A configured live Runtime trust host and admitted Google
connection are not yet available to this stream. No test signature authorized a real effect.

## A. Paper state, contact and optimization contract

A visible region owns a declared set of parts and a catalog of complete visual states.
An articulated state can show several parts; a cel state shows one registered drawing.
Different regions can use different representations at the same time. Each drawing binds
image digest, dimensions, image-to-bone transform and contacts together. A drawing change
therefore changes paint and registration atomically. Contacts are tied to image positions,
not independently movable invisible optimizer targets. Opaque-pixel checks establish image
support, not whether a contact label names the correct anatomical point.

Visual tracks have exact integer source-time keys, explicit priority and the existing
trim/rate/repeat/hold maps. State is reconstructed for each requested time. Equal-priority
competing region writers refuse. Missing drawing/member/state and incomplete transactions
refuse. Before-event sampling is the symbolic left limit, never an epsilon subtraction.
Cycle-start state does not inherit the previous cycle's mutable visibility. A semantic
visual-key event keeps its exact source identity even between delivered video samples.

The complete scene draw list interleaves actor parts, including an independent staff:
Mator → robe → palm → staff → front fingers is expressible. Hidden parts keep their
addresses. Same-time conflicting order events need explicit priorities. Scene-order repeats
must be authored; a local visual loop does not invent global composition reset events.

Moving registered contact compares resolved source and target artwork in delivery pixels,
with directed tangent orientation when declared. The staff has one authoritative pose.
Continuous state changes check named contact C0 immediately before/at boundaries; pose
cuts record an authored cut policy, not numerical continuity. Discrete delivered samples
are not a continuous-envelope guarantee. C1 and semantic ownership remain separate concerns.

Rigid paper rejects animated stretch/shear. Affine material bounds use singular values,
not only transformed coordinate axes: scale1.5 plus rotated axes can otherwise appear
about1.275 and wrongly pass a1.3 limit. LBS meshes cannot silently pass an affine-only
material check. Drawing catalogs, registrations, conditions, materials, semantic events,
composition and authority grants are protected. An optimizer may select only the exact
allowed stateRef leaf from its protected finite region allowlist. Catalog/allowlist edits,
stale parent/value and cross-region choices refuse; each candidate is fully re-admitted.

Review boundary cases: exact before/at keys, loop/hold/endpoints, reverse/dropped-frame
requests, missing uncached drawings, competing writes, moving grip during a swap, same-time
order conflicts, and attempts to change protected success conditions through a state choice.
The earlier TTYD late-key example at0.995/request0.999 is reproduced in its original viewer
methods; DuckTyper's equivalent exact-boundary regression passes. This is not a retail-game
claim. Main implementation/test sources are included in the source appendix.

## B. Actual construction evidence and its limits

The original study has216 native1024x1024 frames: Mator/ProfRod/Quackster × three
construction modes ×24 exposures at12fps. The wrist trajectory, timing and camera are
held fixed. A is prior extraction; B is proposed corrected ownership/concealed overlap;
C adds deliberately drawn visible edges. Proposed ownership reconstructs canonical RGBA
before hidden completion; that integrity check is not independent anatomical approval.
All nine loop-start paint comparisons match. Portable replay reproduced855 study files.

Figure1, images/joints.jpg: rows Mator,ProfRod,Quackster; columns A,B,C; delivered frame9
from each study, with fixed diagnostic wrist crops. Defects remain visible. These compressed
crops establish context for discussing failure, not native-frame or all-exposure approval.
In particular, adding a closed edge does not establish that a joint is intentional or correct.

A separate24-frame Quackster/Mator/staff study interleaves staff/palm/front fingers, moves
the staff and changes registered grip at tick46001 between delivery samples. Exact position,
directed orientation and C0 are checked. Deliberate misregistration fails. The replacement
uses padded canonical grip art to exercise registration, not a newly painted alternate grip.
Review the implementation's contact semantics; do not infer unseen alternate art acceptance.

## C. Speech and the actual episode consumer

A speech binding names actor/region, rest state, speaker/text/word timings, audio reference,
actual inline bytes and digest, measured duration, and a complete authored exposure plan.
Exposures partition zero through clip end exactly. State references must paint; conflicting
region tracks, reserved identity collisions, gaps and timeline disagreement refuse. The
bound voice event must match the moment's content and schedule. Labels can name visemes,
but labels or waveform amplitude alone do not prove measured phonetic alignment.

Admission lowers an owned parsed copy into a reserved identity-map performance. The shared
stateless resolver samples it; it is not a second pose implementation. Playback verifies
actual sound bytes and duration. PCM WAVE checks file/chunk bounds, codec, channel/sample
alignment and actual data frame count. Browser MPEG uses actual decode; Node without that
decoder refuses and can use prior PCM materialization. Metadata rounding tolerance is1ms.

EpisodeComposition admits this binding. ArticulatedDispatcher waits for verified paint
and audio, plays the verified data URL on the moment clock and cancels on decode failure.
The corresponding legacy voice event is excluded to prevent duplicate/mutable-file playback.
Caption content/timing is checked against the same event. Review for substitution during
asynchronous verification, duration lies with valid hashes, duplicate voice and ownership
conflicts. The appendix contains implementation, consumer and sixteen adversarial tests.

Three actual EpisodeComposition videos completed: Mator75frames/6.25s, ProfRod186/15.5s,
Quackster54/4.5s,1024square at12fps. Each contains nonempty AAC audio. These controlled
compositions rebuild debug data using the actual compiler helper; they do not claim a fresh
content-protocol compilation or canonical paint qualification. A separate315-native-frame
audit finds zero changed channels outside each declared facial rectangle. That proves
isolation only; the following observed art failures still reject the current construction.

## D. Operator facial verdict and next construction

The operator watched the actual three-cast v2 episode videos:

- Mator's mouth looks quite natural and is the best of the three. Preserve that exact clip
  as the positive held-timing/construction reference, without promoting every Mator action.
- ProfRod's mouth is too large for the face and bleeds through the jaw, appearing uncanny.
  The operator suggests a smaller mouth. Current construction is rejected.
- Quackster's open bottom beak is cropped and loses its contour. The operator suggests an
  exploded sheet of facial components. Current construction is rejected.

Figure2, images/faces.jpg: rows Mator,ProfRod,Quackster; left original wide-mouth source,
right assembled wide-mouth native frame2, cropped identically then reduced for forwarding.
It shows ProfRod's mismatched jaw/patch and Quackster's severed lower contour. These are
compressed diagnostics, not edited replacement art. Full crop coordinates and source hashes
are in images/provenance.json. No synthetic reconstruction substitutes for those sources.

The historical extraction copies a rectangle from each whole-character variant and erases
that rectangle from the canonical base. ProfRod's wide source changes the jaw as well as
the mouth; its crop also cuts part of that mouth. Scaling the whole patch scales skin and
exposes the erased base. A smaller isolated mouth is a valid trial on a properly prepared
mouth-free face base. Quackster's original lower outline is complete; the old y449 crop
cuts it. Simply enlarging the crop also imports changed collar/face paint. Whole-body mouth
variants lower his raised hand, so whole-body swapping would reintroduce a known regression.

Recommended prepared-art family:

| Cast | Prepared base and replacement drawings | Next comparison |
| --- | --- | --- |
| Mator | Preserve reviewed mouth slot and body; independent later eye channels | Same approved-as-reference rhythm and voice |
| ProfRod | Canonical face base with only hidden mouth area completed; closed/small/open/rounded mouth-only cels |100/85/70percent scale about one upper-lip anchor, same base and exposures; these sizes are proposals, not a rendered correction |
| Quackster | Canonical face/hood base with hidden beak support completed; complete closed/small/medium/open beak cels including both outlines and interior | Complete-beak swaps first; compare upper/lower articulation only for an identified acting need |

An exploded sheet is an authoring container, not automatically a rig. Teeth and tongue can
remain painted within each complete mouth/beak cel. A jaw-changing expression needs an
explicit registered lower-face/head handoff; it cannot leak from a fixed-jaw mouth region.
Quackster's allowed open-beak silhouette may extend beyond the neutral face and overlap the
collar. Do not impose a universal neutral-face clipping rule or clip away a contour to pass.

Admission requires hashed canonical/base/cel art, declared hidden-fill ownership, complete
replacement families, stable registration, visible landmarks, explicit ordering/occlusion,
character-specific painted envelopes and rest/before/at reconstruction. Every exposed frame
still needs art inspection. No corrected facial assets or new provider call is claimed.
The complete concrete commissioning briefs are retained as review/face-construction.md.

Paper Mario inference: pinned pmret SpriteComponent/interpreter represents image changes
and local component transforms; noclip TTYD steps texture/visibility state alongside
continuous transforms. That supports held prepared drawings. It does not reveal a retail
character's facial decomposition or prove Nintendo used this proposed exploded-sheet layout.
[pmret component source](https://github.com/pmret/papermario/blob/3fcff7b4c5917d42379da34110349f23207a2288/src/sprite.h#L36-L60),
[noclip state updates](https://github.com/magcius/noclip.website/blob/6b16cfda00ef5af3ee2a66d8b928bb0bf700e5b6/src/PaperMarioTTYD/AnimGroup.ts#L895-L912).

## E. Governed image commissioning and failed direct pilots

The ZeoCore operation gemini.generate_reference_image accepts a closed project-scoped
request with prompt and1–6 distinct hashed references. It uses the real EffectOrchestrator,
connection broker and Keychain custody adapter. Secrets/provider URLs/forged organizational
receipts are not authored art inputs. The dispatcher preflights references then performs
one synchronous Interactions POST after the durable marker. Interaction binding persists
before materialization. Known IDs can be reconciled by GET; an ambiguous dispatch with no
recoverable ID stays unresolved. No automatic POST retry or provider-native idempotency
claim. Artifacts are immutable, hash checked and scoped by org/project; symlink/escape and
conflicting rewrite refuse. Transport pins origin, disables redirects/environment proxies,
bounds responses and sanitizes exceptions. Generated results remain UNREVIEWED.

Host enrollment, actual signature trust and Google identity/health obligations remain live
configuration work. Synthetic signature verifiers exist only in offline tests. The twelve
connector tests exercise real broker/orchestrator paths with test custody. Full ZeoCore
make verify passed3803tests/4skips/90.43percent coverage; GitHub CI passed. DuckTyper full
make verify and LinuxNode22/24 CI passed. Existing skipped visual tests do not qualify paint.

Separately, exactly three operator-authorized direct hidden-wrist pilots ran once each:
Mator returned an invented hollow socket; ProfRod filled the wrong side; Quackster returned
provider400 invalid_request with prohibited-content message and no image. No retry or
reformulation followed. Both images were rejected. Masked materialization changed zero
channels outside allowed masks but left99/13041 Mator and4157/4608 ProfRod fill pixels
green. Integrity cannot rescue failed art. These were not governed Runtime effects.

Review for ambiguous POST replay, interaction substitution, cross-project artifact reads,
keychain/authorization bypass, and overclaiming image qualification. Complete connector,
connection infrastructure and test source from the earlier packet is retained below.

## Reviewer response format and limits

Please name the question, exact file/function or figure row/column, counterexample and
required correction. Distinguish an implementation defect from an asset-preparation
requirement and an art preference. For ProfRod/Quackster, recommend the next bounded art
comparison; do not approve unseen motion from compressed stills. Existing tests and hashes
are evidence, not self-certification. No broader implementation scope is dropped by making
the forwarding package smaller. Detailed native artifacts remain archived for a targeted
follow-up if a specific question truly needs them; the three large files are not required
reading or default attachments for this review.

## Forwarding and extraction

This is the forwarding replacement for all three earlier large packets. Hard size cap:
1,000,000 bytes. Read the brief first; the searchable source appendix is for counterexamples.
The only binary records are two compressed diagnostic JPEGs. No video, audio or duplicated
inline media IR is embedded. Source records retain their exact original hashes.

To inspect the two figures and source files, save this single file as packet.md and run:

```python
import pathlib,re,json,base64,hashlib
text=pathlib.Path('packet.md').read_text()
root=pathlib.Path('compact-review').resolve()
for m in re.finditer(r'^REVIEW_RECORD ([^
]+)
~~~~~~~~
(.*?)
~~~~~~~~
REVIEW_END$',text,re.M|re.S):
    meta=json.loads(m[1])
    raw=base64.b64decode(m[2],validate=True) if meta['encoding']=='base64' else m[2].encode()
    assert len(raw)==meta['bytes'] and hashlib.sha256(raw).hexdigest()==meta['sha256']
    p=(root/meta['path']).resolve()
    assert p.is_relative_to(root)
    p.parent.mkdir(parents=True,exist_ok=True)
    p.write_bytes(raw)
```


## Source and visual evidence appendix

REVIEW_RECORD {"path":"code/packages/rigging/src/admit.ts","bytes":13285,"sha256":"b31872ce19466aad9d7a6a3eb4e0e2cecf9c5395fc36b01f11bc66d2466bb9a1","encoding":"utf8"}
~~~~~~~~
import { inverse } from "./affine.js";
import { validatePaper } from "./paper.js";
import { RiggingError, requireCondition } from "./errors.js";
import { compare, fromJson, tick } from "./rational.js";
import {
  AuthoredProductionSchema,
  type Actor,
  type Assertion,
  type AuthoredProduction,
  type Performance,
  type RigDefinition,
  type Track,
} from "./schema.js";
import { eventTime, intervalTimes, validateTimeMap } from "./time-map.js";

export function uniqueIds(
  items: readonly { id: string }[],
  subject: string,
): void {
  requireCondition(
    new Set(items.map((item) => item.id)).size === items.length,
    "DUPLICATE_ID",
    "IDs must be unique within " + subject,
    subject,
  );
}

export function boneOrder(rig: RigDefinition): string[] {
  const remaining = new Set(rig.bones.map((bone) => bone.id));
  const result: string[] = [];
  while (remaining.size > 0) {
    const ready = rig.bones
      .filter(
        (bone) =>
          remaining.has(bone.id) &&
          (bone.parent === null || result.includes(bone.parent)),
      )
      .map((bone) => bone.id)
      .sort();
    requireCondition(
      ready.length > 0,
      "BONE_GRAPH_INVALID",
      "Missing parent or cyclic hierarchy",
      rig.id,
    );
    for (const id of ready) {
      remaining.delete(id);
      result.push(id);
    }
  }
  return result;
}

function validateRig(rig: RigDefinition, mirrorPermission: boolean): void {
  for (const [name, items] of [
    ["bones", rig.bones],
    ["parts", rig.parts],
    ["anchors", rig.anchors],
    ["channels", rig.rotationChannels],
  ] as const)
    uniqueIds(items, name);
  boneOrder(rig);
  requireCondition(
    new Set(rig.capabilities).size === rig.capabilities.length,
    "DUPLICATE_CAPABILITY",
    "Capabilities must be unique",
    rig.id,
  );
  const bones = new Set(rig.bones.map((bone) => bone.id));
  const orders = rig.parts.map((part) => part.drawOrder);
  requireCondition(
    new Set(orders).size === orders.length,
    "DRAW_ORDER_COLLISION",
    "Draw orders must be unique",
    rig.id,
  );
  const channelBones = rig.rotationChannels.map((channel) => channel.bone);
  requireCondition(
    new Set(channelBones).size === channelBones.length,
    "ROTATION_CHANNEL_POLICY_MISMATCH",
    "Each bone has one rotation policy",
    rig.id,
  );
  for (const item of [...rig.anchors, ...rig.rotationChannels]) {
    requireCondition(
      bones.has(item.bone),
      "BONE_MISSING",
      "Referenced bone does not exist",
      item.id,
    );
  }
  for (const part of rig.parts) {
    if (part.kind !== "lbs-mesh") {
      requireCondition(
        bones.has(part.bone),
        "BONE_MISSING",
        "Part bone does not exist",
        part.id,
      );
      inverse(part.attachment);
      const [a, b, c, d] = part.attachment;
      requireCondition(
        mirrorPermission || a * d - b * c > 0,
        "MIRROR_NOT_AUTHORIZED",
        "Attachment reflection requires explicit art permission",
        part.id,
      );
      continue;
    }
    requireCondition(
      part.weights.length === part.vertices.length &&
        (!part.preSkinDeltas ||
          part.preSkinDeltas.length === part.vertices.length),
      "MESH_TOPOLOGY_INVALID",
      "Vertex, weight and delta counts must agree",
      part.id,
    );
    requireCondition(
      part.triangles.every(
        (triangle) =>
          new Set(triangle).size === 3 &&
          triangle.every((index) => index < part.vertices.length),
      ),
      "MESH_TOPOLOGY_INVALID",
      "Triangles must reference three distinct existing vertices",
      part.id,
    );
    for (const influences of part.weights) {
      requireCondition(
        influences.every((influence) => bones.has(influence.bone)) &&
          new Set(influences.map((influence) => influence.bone)).size ===
            influences.length,
        "MESH_INFLUENCE_INVALID",
        "Influences must reference unique existing bones",
        part.id,
      );
      influences.sort((a, b) =>
        a.bone < b.bone ? -1 : a.bone > b.bone ? 1 : 0,
      );
      const total = influences.reduce(
        (sum, influence) => sum + influence.weight,
        0,
      );
      requireCondition(
        Number.isFinite(total) && Math.abs(total - 1) <= 1e-12,
        "MESH_WEIGHT_INVALID",
        "Weights must sum to one within 1e-12",
        part.id,
      );
      for (const influence of influences) influence.weight /= total;
    }
  }
}

function validateTrack(track: Track, rig: RigDefinition): void {
  requireCondition(
    rig.bones.some((bone) => bone.id === track.bone),
    "BONE_MISSING",
    "Track bone does not exist",
    track.id,
  );
  const arity = track.channel === "rotationDelta" ? 1 : 2;
  requireCondition(
    track.keys.every((key) => key.value.length === arity) &&
      (!track.referenceValue || track.referenceValue.length === arity),
    "CHANNEL_ARITY_INVALID",
    "Value arity does not match channel",
    track.id,
  );
  uniqueIds(track.keys, track.id);
  for (let i = 1; i < track.keys.length; i++) {
    requireCondition(
      compare(tick(track.keys[i - 1].tick), tick(track.keys[i].tick)) < 0,
      "KEY_TIME_INVALID",
      "Key times must strictly increase",
      track.id,
    );
  }
  requireCondition(
    track.operation !== "replace" || track.weight === 1,
    "REPLACE_WEIGHT_INVALID",
    "Replace requires weight 1",
    track.id,
  );
  requireCondition(
    track.operation !== "addDelta" || track.channel !== "scaleRatio",
    "CHANNEL_OPERATION_INVALID",
    "Use multiplyRatio for scale",
    track.id,
  );
  requireCondition(
    track.operation !== "multiplyRatio" || track.channel === "scaleRatio",
    "CHANNEL_OPERATION_INVALID",
    "multiplyRatio is a scale operation",
    track.id,
  );
  requireCondition(
    !["addDelta", "multiplyRatio"].includes(track.operation) ||
      track.referenceValue,
    "REFERENCE_POSE_MISSING",
    "Delta operations need an immutable reference value",
    track.id,
  );
  if (track.channel === "scaleRatio") {
    requireCondition(
      track.keys.every((key) => key.value.every((value) => value > 0)) &&
        (!track.referenceValue ||
          track.referenceValue.every((value) => value > 0)),
      "SCALE_INVALID",
      "Authored scale values and references must be positive",
      track.id,
    );
  }
  if (track.channel === "rotationDelta") {
    requireCondition(
      rig.rotationChannels.some(
        (channel) =>
          channel.id === track.rotationChannelRef &&
          channel.bone === track.bone,
      ),
      "ROTATION_CHANNEL_POLICY_MISMATCH",
      "Rotation channel must be referenced",
      track.id,
    );
  } else
    requireCondition(
      !track.rotationChannelRef,
      "CHANNEL_OPERATION_INVALID",
      "Only rotation references winding policy",
    );
}

export function admitProduction(input: unknown): AuthoredProduction {
  const parsed = AuthoredProductionSchema.safeParse(input);
  if (!parsed.success) {
    const missingScope = parsed.error.issues.some(
      (issue) =>
        issue.path.includes("scope") &&
        issue.code === "invalid_type" &&
        issue.received === "undefined",
    );
    throw new RiggingError(
      missingScope ? "ASSERTION_SCOPE_MISSING" : "IR_INVALID",
      parsed.error.message,
    );
  }
  const production = parsed.data;
  const fps = fromJson(production.delivery.fps);
  requireCondition(fps.num > 0n, "FPS_INVALID", "Frame rate must be positive");
  requireCondition(
    compare(
      tick(production.delivery.interval[0]),
      tick(production.delivery.interval[1]),
    ) < 0,
    "DELIVERY_INTERVAL_INVALID",
    "Delivery duration must be positive",
  );
  inverse(production.delivery.sceneToDelivery);
  uniqueIds(production.actors, "actors");
  uniqueIds(production.targets, "targets");
  uniqueIds(production.evaluationContract.assertions, "assertions");
  for (const actor of production.actors) {
    inverse(actor.actorToScene);
    const camera = production.delivery.sceneToDelivery;
    requireCondition(
      actor.mirrorPermission ||
        camera[0] * camera[3] - camera[1] * camera[2] > 0,
      "MIRROR_NOT_AUTHORIZED",
      "Camera reflection requires permission from every affected actor",
      actor.id,
    );
    requireCondition(
      actor.mirrorPermission ||
        (actor.actorToScene[0] * actor.actorToScene[3] -
          actor.actorToScene[1] * actor.actorToScene[2] >
          0 &&
          actor.rig.bones.every((bone) => bone.bind.reflection === "none")),
      "MIRROR_NOT_AUTHORIZED",
      "Art reflection requires explicit permission",
      actor.id,
    );
    validateRig(actor.rig, actor.mirrorPermission);
    uniqueIds(actor.performances, "performances");
    for (const performance of actor.performances)
      validatePerformance(performance, actor, production);
  }
  validatePaper(production);
  for (const assertion of production.evaluationContract.assertions)
    validateAssertion(assertion, production);
  const grants = production.evaluationContract.patchAuthority;
  requireCondition(
    new Set(grants.map((grant) => grant.path)).size === grants.length,
    "DUPLICATE_PATCH_GRANT",
    "Each leaf has one immutable grant",
  );
  for (const grant of grants)
    requireCondition(
      grant.range[0] <= grant.range[1],
      "PATCH_RANGE_INVALID",
      "Patch range must be ordered",
      grant.path,
    );
  return production;
}

function validatePerformance(
  performance: Performance,
  actor: Actor,
  production: AuthoredProduction,
): void {
  validateTimeMap(performance);
  uniqueIds(performance.segments, "segments");
  uniqueIds(performance.tracks, "tracks");
  uniqueIds(performance.events, "events");
  uniqueIds(performance.intervals, "intervals");
  uniqueIds(performance.constraints, "constraints");
  requireCondition(
    new Set(performance.constraints.map((constraint) => constraint.order))
      .size === performance.constraints.length,
    "CONSTRAINT_ORDER_COLLISION",
    "Constraints require unique explicit order",
  );
  for (const track of performance.tracks) validateTrack(track, actor.rig);
  for (const event of performance.events) eventTime(performance, event.id);
  for (const interval of performance.intervals)
    intervalTimes(performance, interval.id);
  for (const constraint of performance.constraints) {
    requireCondition(
      production.targets.some((target) => target.id === constraint.targetRef),
      "TARGET_MISSING",
      "Constraint target does not exist",
      constraint.id,
    );
    requireCondition(
      actor.rig.bones.some((bone) => bone.id === constraint.upperBone) &&
        actor.rig.bones.some(
          (bone) =>
            bone.id === constraint.lowerBone &&
            bone.parent === constraint.upperBone,
        ),
      "IK_TOPOLOGY_INVALID",
      "planar2R requires directly connected bones",
      constraint.id,
    );
  }
}

function validateAssertion(
  assertion: Assertion,
  production: AuthoredProduction,
): void {
  const actor = production.actors.find(
    (item) => item.id === assertion.scope.actorRef,
  );
  const performance = actor?.performances.find(
    (item) => item.id === assertion.scope.performanceRef,
  );
  requireCondition(
    actor && performance,
    "ASSERTION_SCOPE_INVALID",
    "Scope actor/performance missing",
    assertion.id,
  );
  if (assertion.scope.kind === "interval")
    intervalTimes(performance, assertion.scope.intervalRef);
  else eventTime(performance, assertion.scope.eventRef);
  const anchors = new Set(actor.rig.anchors.map((anchor) => anchor.id));
  if (assertion.kind === "pointing") {
    requireCondition(
      anchors.has(assertion.originAnchor) &&
        anchors.has(assertion.throughAnchor),
      "ANCHOR_MISSING",
      "Pointing requires two existing ray anchors",
      assertion.id,
    );
  } else if (assertion.kind === "kinematicContact") {
    requireCondition(
      anchors.has(assertion.sourceAnchor),
      "ANCHOR_MISSING",
      "Contact anchor absent",
      assertion.id,
    );
  } else if (assertion.kind === "registeredContact") {
    for (const reference of [assertion.source, assertion.target]) {
      const owner = production.actors.find(
        (item) => item.id === reference.actorRef,
      );
      const region = owner?.visuals?.regions.find(
        (item) => item.id === reference.regionRef,
      );
      requireCondition(
        region?.contactIds.includes(reference.contactRef),
        "REGISTERED_CONTACT_MISSING",
        "Contact must reference a declared painted region contact",
        assertion.id,
      );
    }
  } else {
    requireCondition(
      actor.rig.parts.some((part) => part.id === assertion.partRef),
      "PART_MISSING",
      "Crop assertion part absent",
      assertion.id,
    );
    requireCondition(
      assertion.viewport[0] < assertion.viewport[2] &&
        assertion.viewport[1] < assertion.viewport[3],
      "VIEWPORT_INVALID",
      "Viewport must have positive area",
      assertion.id,
    );
  }
  if (assertion.kind === "pointing" || assertion.kind === "kinematicContact")
    requireCondition(
      production.targets.some((target) => target.id === assertion.targetRef),
      "TARGET_MISSING",
      "Assertion target absent",
      assertion.id,
    );
}

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"code/packages/rigging/src/affine.ts","bytes":3537,"sha256":"25855e971b2b0b8a18fc158af79af23dadfbd43eafad0c0a90cd781e2533b41c","encoding":"utf8"}
~~~~~~~~
import { requireCondition } from "./errors.js";

export type Point = readonly [number, number];
export type Matrix = readonly [number, number, number, number, number, number];
export const IDENTITY: Matrix = [1, 0, 0, 1, 0, 0];

export function finite(value: number): number {
  requireCondition(
    Number.isFinite(value),
    "NUMERIC_RANGE_REFUSED",
    "Nonfinite geometry",
  );
  return Object.is(value, -0) ? 0 : value;
}

export function matrix(values: Matrix): Matrix {
  return values.map(finite) as unknown as Matrix;
}

export function compose(a: Matrix, b: Matrix): Matrix {
  return matrix([
    a[0] * b[0] + a[2] * b[1],
    a[1] * b[0] + a[3] * b[1],
    a[0] * b[2] + a[2] * b[3],
    a[1] * b[2] + a[3] * b[3],
    a[0] * b[4] + a[2] * b[5] + a[4],
    a[1] * b[4] + a[3] * b[5] + a[5],
  ]);
}

export function transform(m: Matrix, p: Point): Point {
  return [
    finite(m[0] * p[0] + m[2] * p[1] + m[4]),
    finite(m[1] * p[0] + m[3] * p[1] + m[5]),
  ];
}
export const translation = (p: Point): Matrix => [1, 0, 0, 1, p[0], p[1]];
export const scaling = (p: Point): Matrix => [p[0], 0, 0, p[1], 0, 0];
export function rotation(theta: number): Matrix {
  return matrix([
    Math.cos(theta),
    Math.sin(theta),
    -Math.sin(theta),
    Math.cos(theta),
    0,
    0,
  ]);
}

export function inverse(m: Matrix): Matrix {
  const determinant = finite(m[0] * m[3] - m[1] * m[2]);
  requireCondition(
    determinant !== 0,
    "TRANSFORM_SINGULAR",
    "Cannot invert a singular transform",
  );
  const a = m[3] / determinant;
  const b = -m[1] / determinant;
  const c = -m[2] / determinant;
  const d = m[0] / determinant;
  const norm = Math.max(
    Math.abs(m[0]) + Math.abs(m[2]),
    Math.abs(m[1]) + Math.abs(m[3]),
  );
  const inverseNorm = Math.max(
    Math.abs(a) + Math.abs(c),
    Math.abs(b) + Math.abs(d),
  );
  requireCondition(
    Number.isFinite(norm * inverseNorm) && norm * inverseNorm <= 1e12,
    "TRANSFORM_ILL_CONDITIONED",
    "Affine inverse exceeds the profile condition-number bound",
  );
  return matrix([a, b, c, d, -(a * m[4] + c * m[5]), -(b * m[4] + d * m[5])]);
}

export interface Transform {
  readonly translation: Point;
  readonly rotationRad: number;
  readonly scale: Point;
  readonly reflection: "none" | "x";
}
export interface PoseDelta {
  readonly translation: Point;
  readonly rotationRad: number;
  readonly scale: Point;
}
export const REST_DELTA: PoseDelta = {
  translation: [0, 0],
  rotationRad: 0,
  scale: [1, 1],
};

export function localTransform(bind: Transform, delta: PoseDelta): Matrix {
  const scale: Point = [
    bind.scale[0] * delta.scale[0],
    bind.scale[1] * delta.scale[1],
  ];
  requireCondition(
    scale.every((v) => Number.isFinite(v) && v > 0),
    "SCALE_INVALID",
    "Scale must remain finite and strictly positive",
  );
  return compose(
    compose(
      compose(
        translation([
          bind.translation[0] + delta.translation[0],
          bind.translation[1] + delta.translation[1],
        ]),
        rotation(bind.rotationRad + delta.rotationRad),
      ),
      scaling(scale),
    ),
    bind.reflection === "x" ? scaling([-1, 1]) : IDENTITY,
  );
}

export type Box = readonly [number, number, number, number];
export function bounds(points: readonly Point[]): Box | null {
  if (points.length === 0) return null;
  return [
    Math.min(...points.map((p) => p[0])),
    Math.min(...points.map((p) => p[1])),
    Math.max(...points.map((p) => p[0])),
    Math.max(...points.map((p) => p[1])),
  ];
}

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"code/packages/rigging/src/cel.ts","bytes":5297,"sha256":"f8c0628810bf3ce78d673e93f05826f1e7f683678a90ae5b8fbe6e757b152fbf","encoding":"utf8"}
~~~~~~~~
import { z } from "zod";

import { requireCondition } from "./errors.js";
import {
  compare,
  floor,
  fromJson,
  multiply,
  divide,
  subtract,
  tick,
  toJson,
} from "./rational.js";
import { RationalSchema, TickSchema } from "./schema.js";

const hash = z.string().regex(/^sha256:[0-9a-f]{64}$/);
const id = z
  .string()
  .regex(/^[A-Za-z0-9][A-Za-z0-9_.-]*$/)
  .max(160);
const uint = z.number().int().safe().nonnegative();
const artifactPath = z
  .string()
  .regex(/^[A-Za-z0-9_.-]+(?:\/[A-Za-z0-9_.-]+)*$/)
  .refine((value) =>
    value.split("/").every((part) => part !== "." && part !== ".."),
  );

/** The existing preparation format; schema admission makes no paint or authority claim. */
export const PreparedCelManifestSchema = z
  .object({
    schemaVersion: z.literal("ducktyper-prepared-cel-build/1"),
    requestDigest: hash,
    provenanceDigest: hash,
    tenantId: id,
    projectId: id,
    characterId: id,
    actionId: id,
    facing: id,
    fps: RationalSchema,
    representation: z.literal("cel-clip"),
    supportedOperations: z.tuple([
      z.literal("trim"),
      z.literal("retime"),
      z.literal("position"),
    ]),
    rigRetargeting: z.literal(false),
    qualification: z.literal("UNKNOWN"),
    transform: z.tuple([
      z.number().finite(),
      z.literal(0),
      z.literal(0),
      z.number().finite(),
      z.number().finite(),
      z.number().finite(),
    ]),
    picks: z
      .array(
        z
          .object({
            index: uint,
            sourceId: id,
            sourceDigest: hash,
            sourceTick: TickSchema,
            frame: artifactPath,
            frameDigest: hash,
            rect: z.tuple([uint, uint, uint, uint]),
            removedBorderPixels: uint,
          })
          .strict(),
      )
      .min(1)
      .max(1000),
    artifacts: z
      .array(
        z
          .object({
            path: artifactPath,
            digest: hash,
            bytes: uint.max(536870912),
          })
          .strict(),
      )
      .min(1)
      .max(2003),
    implementation: z
      .object({
        method: z.literal("border-key-and-reference-registration/1"),
        sharp: z.string().min(1),
        vips: z.string().min(1),
        node: z.string().min(1),
      })
      .strict(),
    manifestDigest: hash,
  })
  .strict();
export type PreparedCelManifest = z.infer<typeof PreparedCelManifestSchema>;

export const CelPlaybackRequestSchema = z
  .object({
    schemaVersion: z.literal("ducktyper-cel-playback/1"),
    expectedManifestDigest: hash,
    tenantId: id,
    projectId: id,
    characterId: id,
    actionId: id,
    facing: id,
    intent: z.literal("EXPERIMENTAL"),
    outputFrame: TickSchema,
    actionStartFrame: TickSchema,
    outputFps: RationalSchema,
    playbackRate: RationalSchema,
    trim: z.tuple([uint, uint]),
    loop: z.enum(["once", "repeat"]),
    tail: z.enum(["none", "last"]),
  })
  .strict();

/**
 * Exact sample-and-hold on curated picks. Source ticks are never treated as seconds.
 * Metadata only: the digest-field comparison is a pin, not self-hash verification.
 * Use loadPreparedCelBuild from @sa/rigging/node for verified, privately owned bytes.
 */
export function resolvePreparedCelPick(
  input: unknown,
  untrustedRequest: unknown,
) {
  const manifest = PreparedCelManifestSchema.parse(input);
  const request = CelPlaybackRequestSchema.parse(untrustedRequest);
  requireCondition(
    manifest.manifestDigest === request.expectedManifestDigest,
    "STALE_BUILD_DIGEST",
    "Playback must pin its intended prepared build",
  );
  for (const key of [
    "tenantId",
    "projectId",
    "characterId",
    "actionId",
    "facing",
  ] as const)
    requireCondition(
      manifest[key] === request[key],
      "CEL_SCOPE_MISMATCH",
      "Playback scope differs from build",
      key,
    );
  const [start, end] = request.trim;
  requireCondition(
    start < end && end <= manifest.picks.length,
    "CEL_TRIM_INVALID",
    "Trim must be a nonempty half-open pick interval",
  );
  const fps = fromJson(manifest.fps);
  const outputFps = fromJson(request.outputFps);
  const rate = fromJson(request.playbackRate);
  requireCondition(
    fps.num > 0n && outputFps.num > 0n && rate.num > 0n,
    "FPS_INVALID",
    "Source/output fps and playback rate must be positive",
  );
  requireCondition(
    request.loop !== "repeat" || request.tail === "none",
    "CEL_TAIL_INVALID",
    "Repeat has no tail; declare none",
  );
  const localFrame = subtract(
    tick(request.outputFrame),
    tick(request.actionStartFrame),
  );
  if (compare(localFrame, tick(0)) < 0) return null;
  const coordinate = multiply(
    divide(multiply(localFrame, fps), outputFps),
    rate,
  );
  const localPick = floor(coordinate);
  const length = BigInt(end - start);
  if (request.loop === "once" && localPick >= length && request.tail === "none")
    return null;
  const index =
    start +
    Number(
      request.loop === "repeat"
        ? localPick % length
        : localPick >= length
          ? length - 1n
          : localPick,
    );
  return {
    pick: manifest.picks[index],
    curatedCoordinate: toJson(coordinate),
    sourceTickTimebase: "UNSPECIFIED" as const,
    qualification: "UNKNOWN" as const,
  };
}

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"code/packages/rigging/src/channels.ts","bytes":5015,"sha256":"4030386d2e3dbaa35991030ba43a2fedde1b8c46770bc1c49f6d7f6eca70cb37","encoding":"utf8"}
~~~~~~~~
import { finite, type PoseDelta, type Point } from "./affine.js";
import { requireCondition } from "./errors.js";
import { compare, normalizeTime, tick, type Rational } from "./rational.js";
import type { RigDefinition, Track } from "./schema.js";

export function wrapAngle(value: number): number {
  const full = 2 * Math.PI;
  const wrapped = ((((value + Math.PI) % full) + full) % full) - Math.PI;
  return wrapped <= -Math.PI ? Math.PI : wrapped;
}

function cubic(t: number, first: number, second: number): number {
  return 3 * (1 - t) ** 2 * t * first + 3 * (1 - t) * t ** 2 * second + t ** 3;
}
function ease(alpha: number, interpolation: Track["interpolation"]): number {
  if (typeof interpolation === "string") return alpha;
  if (alpha === 0 || alpha === 1) return alpha;
  const [x1, y1, x2, y2] = interpolation.controls;
  let low = 0;
  let high = 1;
  for (let n = 0; n < 60; n++) {
    const middle = (low + high) / 2;
    if (cubic(middle, x1, x2) <= alpha) low = middle;
    else high = middle;
  }
  return cubic((low + high) / 2, y1, y2);
}

export function liftedKeys(track: Track, rig: RigDefinition): number[][] {
  const values = track.keys.map((key) => [...key.value]);
  if (track.channel !== "rotationDelta" || values.length === 0) return values;
  const policy = rig.rotationChannels.find(
    (channel) => channel.id === track.rotationChannelRef,
  );
  requireCondition(
    policy && policy.bone === track.bone,
    "ROTATION_CHANNEL_POLICY_MISMATCH",
    "Rotation track must reference its bone's channel policy",
    track.id,
  );
  if (policy.angleDomain === "unwrapped") return values;
  values[0][0] =
    policy.windingReferenceRad +
    wrapAngle(values[0][0] - policy.windingReferenceRad);
  for (let i = 1; i < values.length; i++) {
    values[i][0] =
      values[i - 1][0] +
      wrapAngle(track.keys[i].value[0] - track.keys[i - 1].value[0]);
  }
  return values;
}

export function sampleTrack(
  track: Track,
  rig: RigDefinition,
  time: Rational,
  side: "at" | "before" = "at",
): number[] | null {
  if (track.keys.length === 0) return null;
  const values = liftedKeys(track, rig);
  if (compare(time, tick(track.keys[0].tick)) <= 0) return values[0];
  for (let i = 1; i < track.keys.length; i++) {
    const end = tick(track.keys[i].tick);
    const comparison = compare(time, end);
    if (comparison === 0)
      return side === "before" && track.interpolation === "stepAfter"
        ? values[i - 1]
        : values[i];
    if (comparison < 0) {
      if (track.interpolation === "stepAfter") return values[i - 1];
      const alpha = ease(
        normalizeTime(time, track.keys[i - 1].tick, track.keys[i].tick),
        track.interpolation,
      );
      return values[i - 1].map((value, j) =>
        finite(value + (values[i][j] - value) * alpha),
      );
    }
  }
  return values[values.length - 1];
}

export function applyLayer(
  current: readonly number[],
  value: readonly number[],
  track: Track,
  rig: RigDefinition,
): number[] {
  const w = track.weight;
  requireCondition(
    track.operation !== "replace" || w === 1,
    "REPLACE_WEIGHT_INVALID",
    "Replace requires weight 1",
    track.id,
  );
  requireCondition(
    track.channel !== "scaleRatio" || value.every((v) => v > 0),
    "SCALE_INVALID",
    "Sampled scale must be positive",
    track.id,
  );
  let reference = track.referenceValue;
  if (track.channel === "rotationDelta" && reference) {
    const policy = rig.rotationChannels.find(
      (channel) => channel.id === track.rotationChannelRef,
    );
    if (policy?.angleDomain === "shortestArc") {
      reference = [
        policy.windingReferenceRad +
          wrapAngle(reference[0] - policy.windingReferenceRad),
      ];
    }
  }
  return current.map((x, i) => {
    const v = value[i];
    if (track.operation === "replace") return finite(v);
    if (track.operation === "blend") {
      return finite(
        track.channel === "scaleRatio"
          ? Math.exp((1 - w) * Math.log(x) + w * Math.log(v))
          : (1 - w) * x + w * v,
      );
    }
    requireCondition(
      reference,
      "REFERENCE_POSE_MISSING",
      "Delta layers require explicit reference values",
      track.id,
    );
    if (track.operation === "addDelta") {
      requireCondition(
        track.channel !== "scaleRatio",
        "CHANNEL_OPERATION_INVALID",
        "Scale cannot use addDelta",
      );
      return finite(x + w * (v - reference[i]));
    }
    requireCondition(
      track.channel === "scaleRatio" && reference[i] > 0,
      "CHANNEL_OPERATION_INVALID",
      "multiplyRatio requires a positive scale reference",
    );
    return finite(x * Math.exp(w * Math.log(v / reference[i])));
  });
}

export function poseFromChannels(
  channels: Record<string, number[]>,
): PoseDelta {
  return {
    translation: (channels.translationDelta ?? [0, 0]) as unknown as Point,
    rotationRad: (channels.rotationDelta ?? [0])[0],
    scale: (channels.scaleRatio ?? [1, 1]) as unknown as Point,
  };
}

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"code/packages/rigging/src/errors.ts","bytes":417,"sha256":"9e01d827048120462391daaa7b9ab0a690114b79a57b9092fd80938920696934","encoding":"utf8"}
~~~~~~~~
export class RiggingError extends Error {
  constructor(
    readonly code: string,
    message: string,
    readonly subject?: string,
  ) {
    super(code + ": " + message);
    this.name = "RiggingError";
  }
}

export function requireCondition(
  condition: unknown,
  code: string,
  message: string,
  subject?: string,
): asserts condition {
  if (!condition) throw new RiggingError(code, message, subject);
}

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"code/packages/rigging/src/evaluate.ts","bytes":10843,"sha256":"0093c77a7bd5b12163402eaea5a00f2e1d731445cb2eeccc1842678d03180dea","encoding":"utf8"}
~~~~~~~~
import { admitProduction } from "./admit.js";
import type { Point } from "./affine.js";
import { requireCondition } from "./errors.js";
import {
  compare,
  frameTime,
  tick,
  toJson,
  type Rational,
  type RationalJson,
} from "./rational.js";
import { resolveAdmitted, type ResolvedFrame } from "./resolve.js";
import type { Assertion, AuthoredProduction } from "./schema.js";
import { eventTime, intervalTimes } from "./time-map.js";
import {
  measureRegisteredContact,
  evaluateVisualTransitions,
} from "./paper-evaluate.js";

export type Verdict =
  "PASS" | "FAIL" | "UNKNOWN" | "EVIDENCE_UNAVAILABLE" | "EVIDENCE_INVALID";
export interface AssertionSample {
  readonly time: RationalJson;
  readonly verdict: Verdict;
  readonly code: string;
  readonly observed: number | null;
}
export interface AssertionResult {
  readonly assertionId: string;
  readonly verdict: Verdict;
  readonly coverage: {
    presentedSamples: number;
    evaluatedSamples: number;
    method: string;
  };
  readonly samples: readonly AssertionSample[];
}
export interface EvaluationResult {
  readonly schemaVersion: "ducktyper-articulated-evaluation/1";
  readonly source: { id: string; revision: number };
  readonly contract: { id: string; revision: number };
  readonly verdict: Verdict;
  readonly assertions: readonly AssertionResult[];
  readonly productionPaintQualification: "UNKNOWN";
}

export function combineVerdicts(values: readonly Verdict[]): Verdict {
  if (values.includes("FAIL")) return "FAIL";
  if (values.includes("EVIDENCE_INVALID")) return "EVIDENCE_INVALID";
  if (values.includes("EVIDENCE_UNAVAILABLE")) return "EVIDENCE_UNAVAILABLE";
  if (values.length === 0 || values.includes("UNKNOWN")) return "UNKNOWN";
  return "PASS";
}

export function timingVerdict(
  possible: readonly [number, number] | null,
  allowed: readonly [number, number],
): Verdict {
  if (possible === null) return "EVIDENCE_UNAVAILABLE";
  if (
    ![...possible, ...allowed].every(Number.isFinite) ||
    possible[0] > possible[1] ||
    allowed[0] > allowed[1]
  )
    return "EVIDENCE_INVALID";
  if (possible[0] >= allowed[0] && possible[1] <= allowed[1]) return "PASS";
  if (possible[1] < allowed[0] || possible[0] > allowed[1]) return "FAIL";
  return "UNKNOWN";
}

export function presentedTimes(
  production: AuthoredProduction,
  maximumFrames = 100000,
): Rational[] {
  const result: Rational[] = [];
  const delivery = production.delivery;
  const [start, end] = delivery.interval.map(tick);
  for (let index = 0; index < maximumFrames; index++) {
    const time = frameTime(
      index,
      production.ticksPerSecond,
      delivery.fps,
      delivery.originTick,
      delivery.sampleOffset,
    );
    if (compare(time, end) >= 0) return result;
    if (compare(time, start) >= 0) result.push(time);
  }
  requireCondition(
    false,
    "FRAME_BUDGET_EXCEEDED",
    "Requested delivery exceeds the explicit frame budget; no partial success returned",
  );
}

function distanceToSegment(point: Point, a: Point, b: Point): number {
  const dx = b[0] - a[0];
  const dy = b[1] - a[1];
  const lengthSquared = dx * dx + dy * dy;
  if (lengthSquared === 0) return Math.hypot(point[0] - a[0], point[1] - a[1]);
  const t = Math.max(
    0,
    Math.min(
      1,
      ((point[0] - a[0]) * dx + (point[1] - a[1]) * dy) / lengthSquared,
    ),
  );
  return Math.hypot(point[0] - (a[0] + t * dx), point[1] - (a[1] + t * dy));
}

type Measurement = Omit<AssertionSample, "time">;

function measurePointing(
  assertion: Extract<Assertion, { kind: "pointing" }>,
  frame: ResolvedFrame,
): Measurement {
  const actor = frame.actors.find(
    (item) => item.id === assertion.scope.actorRef,
  )!;
  let verdict: Verdict = "PASS";
  let code = "WITHIN_CONTRACT";
  let observed: number | null = null;
  const origin = actor.anchors[assertion.originAnchor];
  const through = actor.anchors[assertion.throughAnchor];
  const target = frame.targets.find(
    (item) => item.id === assertion.targetRef,
  )!.point;
  const ray = [through[0] - origin[0], through[1] - origin[1]];
  const direction = [target[0] - origin[0], target[1] - origin[1]];
  // Independent scaling preserves atan2(cross,dot) and the forward sign without
  // overflowing/underflowing the products. Nonfinite subtraction refuses.
  if (![...ray, ...direction].every(Number.isFinite))
    return {
      verdict: "EVIDENCE_INVALID",
      code: "POINTING_NUMERIC_RANGE",
      observed: null,
    };
  const rayLength = Math.max(...ray.map(Math.abs));
  const targetLength = Math.max(...direction.map(Math.abs));
  if (rayLength === 0 || targetLength === 0) {
    verdict = "EVIDENCE_INVALID";
    code = "POINTING_DIRECTION_UNDEFINED";
  } else {
    for (let i = 0; i < 2; i++) {
      ray[i] /= rayLength;
      direction[i] /= targetLength;
    }
    const dot = ray[0] * direction[0] + ray[1] * direction[1];
    const cross = ray[0] * direction[1] - ray[1] * direction[0];
    observed = Math.abs(Math.atan2(cross, dot));
    if (
      observed > assertion.maxAngleErrorRad ||
      (assertion.forwardOnly && dot <= 0)
    ) {
      verdict = "FAIL";
      code = "POINTING_OUTSIDE_CONTRACT";
    }
  }
  return { verdict, code, observed };
}

function measureContact(
  assertion: Extract<Assertion, { kind: "kinematicContact" }>,
  frame: ResolvedFrame,
): Measurement {
  const actor = frame.actors.find(
    (item) => item.id === assertion.scope.actorRef,
  )!;
  let verdict: Verdict = "PASS";
  let code = "WITHIN_CONTRACT";
  let observed: number | null = null;
  const source = actor.anchors[assertion.sourceAnchor];
  const target = frame.targets.find((item) => item.id === assertion.targetRef)!;
  observed = target.segment
    ? distanceToSegment(source, target.segment[0], target.segment[1])
    : Math.hypot(source[0] - target.point[0], source[1] - target.point[1]);
  if (observed > assertion.maxDistance) {
    verdict = "FAIL";
    code = "CONTACT_OUTSIDE_CONTRACT";
  }
  return { verdict, code, observed };
}

function measureCrop(
  assertion: Extract<Assertion, { kind: "noUnpermittedCrop" }>,
  frame: ResolvedFrame,
): Measurement {
  const actor = frame.actors.find(
    (item) => item.id === assertion.scope.actorRef,
  )!;
  let verdict: Verdict = "PASS";
  let code = "WITHIN_CONTRACT";
  let observed: number | null = null;
  const part = actor.parts.find((item) => item.id === assertion.partRef)!;
  if (!part.visible) {
    verdict = "FAIL";
    code = "REQUIRED_PART_HIDDEN";
  } else if (part.kind === "rigid-raster") {
    verdict = "UNKNOWN";
    code = "RASTER_PAINT_SUPPORT_UNQUALIFIED";
  } else {
    const box = part.preViewportBounds!;
    // An authored permitted region cannot enlarge the actual renderer viewport.
    const left = Math.max(0, assertion.viewport[0]);
    const top = Math.max(0, assertion.viewport[1]);
    const right = Math.min(frame.delivery.width, assertion.viewport[2]);
    const bottom = Math.min(frame.delivery.height, assertion.viewport[3]);
    observed = Math.max(
      0,
      left - box[0],
      top - box[1],
      box[2] - right,
      box[3] - bottom,
    );
    if (observed > 0) {
      verdict = "FAIL";
      code = "UNPERMITTED_CROP";
    }
  }
  return { verdict, code, observed };
}

function checkSample(
  assertion: Assertion,
  frame: ResolvedFrame,
): AssertionSample {
  const result =
    assertion.kind === "pointing"
      ? measurePointing(assertion, frame)
      : assertion.kind === "kinematicContact"
        ? measureContact(assertion, frame)
        : assertion.kind === "registeredContact"
          ? measureRegisteredContact(assertion, frame)
          : measureCrop(assertion, frame);
  if (result.observed !== null && !Number.isFinite(result.observed)) {
    return {
      time: frame.time,
      verdict: "EVIDENCE_INVALID",
      code: "MEASUREMENT_NONFINITE",
      observed: null,
    };
  }
  return { time: frame.time, ...result };
}

export function evaluateProduction(input: unknown): EvaluationResult {
  const production = admitProduction(input);
  const presented = presentedTimes(production);
  const cache = new Map<string, ResolvedFrame>();
  const frameAt = (
    time: Rational,
    side: "at" | "before" = "at",
  ): ResolvedFrame => {
    const key = time.num.toString() + "/" + time.den.toString() + "/" + side;
    if (!cache.has(key))
      cache.set(key, resolveAdmitted(production, time, side));
    return cache.get(key)!;
  };
  const assertions = production.evaluationContract.assertions.map(
    (assertion): AssertionResult => {
      const actor = production.actors.find(
        (item) => item.id === assertion.scope.actorRef,
      )!;
      const performance = actor.performances.find(
        (item) => item.id === assertion.scope.performanceRef,
      )!;
      if (assertion.scope.kind === "event") {
        const sample = checkSample(
          assertion,
          frameAt(eventTime(performance, assertion.scope.eventRef)),
        );
        return {
          assertionId: assertion.id,
          verdict: sample.verdict,
          coverage: {
            presentedSamples: 0,
            evaluatedSamples: 1,
            method: "authorized-event-only",
          },
          samples: [sample],
        };
      }
      const [start, end] = intervalTimes(
        performance,
        assertion.scope.intervalRef,
      );
      const times = presented.filter(
        (time) => compare(time, start) >= 0 && compare(time, end) < 0,
      );
      const count = times.length;
      if (!times.some((time) => compare(time, start) === 0))
        times.unshift(start);
      const samples = times.map((time) =>
        checkSample(assertion, frameAt(time)),
      );
      if (count === 0)
        samples.push({
          time: toJson(start),
          verdict: "EVIDENCE_UNAVAILABLE",
          code: "NO_PRESENTED_COVERAGE",
          observed: null,
        });
      return {
        assertionId: assertion.id,
        verdict: combineVerdicts(samples.map((sample) => sample.verdict)),
        coverage: {
          presentedSamples: count,
          evaluatedSamples: times.length,
          method: assertion.scope.coverage,
        },
        samples,
      };
    },
  );
  assertions.push(
    ...evaluateVisualTransitions(production, frameAt, combineVerdicts),
  );
  return {
    schemaVersion: "ducktyper-articulated-evaluation/1",
    source: { id: production.id, revision: production.revision },
    contract: {
      id: production.evaluationContract.id,
      revision: production.evaluationContract.revision,
    },
    verdict: combineVerdicts([
      ...assertions.map((assertion) => assertion.verdict),
      ...(production.evaluationContract.requiredPaintQualification
        ? ["UNKNOWN" as const]
        : []),
    ]),
    assertions,
    productionPaintQualification: "UNKNOWN",
  };
}

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"code/packages/rigging/src/examples.ts","bytes":9714,"sha256":"f32bd1fa84e3d9460eed4fa58c5f6f3a874c1506697a6d6b88f258b73554612b","encoding":"utf8"}
~~~~~~~~
import { IDENTITY, type Point } from "./affine.js";
import {
  AuthoredProductionSchema,
  type AuthoredProduction,
  type RigDefinition,
  type Track,
} from "./schema.js";

type Bone = RigDefinition["bones"][number];
type Part = RigDefinition["parts"][number];
const OUTLINE = "#243042";
const CREAM = "#ffedbc";
const RIGHT_FOOT = "right-foot";
const RIGHT_WING = "right-wing";

function ellipse(x: number, y: number, rx: number, ry: number): Point[] {
  return Array.from({ length: 40 }, (_, index): Point => {
    const angle = (index / 40) * Math.PI * 2;
    return [x + rx * Math.cos(angle), y + ry * Math.sin(angle)];
  });
}
function bone(id: string, parent: string | null, position: Point): Bone {
  return {
    id,
    parent,
    bind: {
      translation: [...position],
      rotationRad: 0,
      scale: [1, 1],
      reflection: "none",
    },
  };
}
function shape(
  id: string,
  attached: string,
  fill: string,
  vertices: readonly Point[],
  drawOrder: number,
): Part {
  return {
    id,
    role: id,
    kind: "rigid-polygon",
    bone: attached,
    attachment: [...IDENTITY],
    fill,
    vertices: vertices.map((point) => [...point]),
    visible: true,
    drawOrder,
  };
}
function rotate(id: string, target: string, values: readonly number[]): Track {
  return {
    id,
    bone: target,
    channel: "rotationDelta",
    rotationChannelRef: target + "-rotation",
    operation: "replace",
    weight: 1,
    priority: 0,
    interpolation: { kind: "cubicBezier", controls: [0.4, 0, 0.6, 1] },
    keys: values.map((value, index) => ({
      id: id + "-" + index,
      tick: index * 12000,
      value: [value],
    })),
  };
}

/** Deliberately synthetic articulated artwork, independent of either production brand. */
export function createRiggingExample(
  morphology: "duck" | "robot",
  delivery: "square" | "portrait" = "square",
): AuthoredProduction {
  const duck = morphology === "duck";
  const bones: Bone[] = [
    bone("root", null, [256, 370]),
    bone("body", "root", [0, -80]),
    bone("head", "body", [0, -80]),
    bone("left-foot", "root", [-35, 0]),
    bone(RIGHT_FOOT, "root", [35, 0]),
  ];
  const parts: Part[] = [];
  const add = (
    id: string,
    target: string,
    fill: string,
    vertices: readonly Point[],
  ): void => {
    parts.push(shape(id, target, fill, vertices, parts.length));
  };
  for (const foot of ["left-foot", RIGHT_FOOT]) {
    add(foot + "-outline", foot, OUTLINE, [
      [-24, -10],
      [15, -10],
      [27, 8],
      [-27, 8],
    ]);
    add(foot + "-color", foot, duck ? "#f29938" : "#59bdbe", [
      [-19, -7],
      [12, -7],
      [19, 3],
      [-21, 3],
    ]);
  }
  if (duck) {
    bones.push(
      bone("left-wing", "body", [-55, -18]),
      bone("wing-tip", "left-wing", [-44, 0]),
      bone(RIGHT_WING, "body", [50, -15]),
    );
    add("right-wing-border", RIGHT_WING, OUTLINE, ellipse(24, 12, 40, 23));
    add("right-wing-fill", RIGHT_WING, "#f8c74e", ellipse(24, 12, 35, 18));
    add("body-border", "body", OUTLINE, ellipse(0, 10, 74, 77));
    add("body-fill", "body", "#f8cf64", ellipse(0, 10, 68, 71));
    add("chest", "body", CREAM, ellipse(4, 29, 47, 40));
    add("left-wing-border", "left-wing", OUTLINE, [
      [8, -18],
      [-47, -19],
      [-61, -1],
      [-45, 18],
      [8, 15],
    ]);
    add("left-wing-fill", "left-wing", "#f8c74e", [
      [4, -12],
      [-44, -13],
      [-53, -1],
      [-42, 12],
      [4, 10],
    ]);
    add("wing-feathers", "wing-tip", CREAM, [
      [0, -12],
      [-21, -17],
      [-18, -5],
      [-26, 2],
      [-14, 6],
      [-18, 14],
      [2, 10],
    ]);
    add("head-border", "head", OUTLINE, ellipse(0, -3, 61, 55));
    add("head-fill", "head", "#ffdb76", ellipse(0, -3, 55, 49));
    add("beak-border", "head", OUTLINE, [
      [-15, 12],
      [36, 9],
      [54, 21],
      [32, 36],
      [-16, 31],
    ]);
    add("beak", "head", "#f29938", [
      [-9, 17],
      [33, 15],
      [44, 22],
      [29, 30],
      [-9, 26],
    ]);
    add("eye-left", "head", OUTLINE, ellipse(-19, -12, 6, 9));
    add("eye-right", "head", OUTLINE, ellipse(23, -15, 6, 9));
    add("cheek", "head", "#f39a89", ellipse(-34, 15, 10, 6));
  } else {
    bones.push(
      bone("shoulder", "body", [-59, -38]),
      bone("elbow", "shoulder", [-43, 0]),
      bone("hand", "elbow", [-40, 0]),
      bone("antenna", "head", [15, -54]),
    );
    add("torso-border", "body", OUTLINE, [
      [-63, -66],
      [63, -66],
      [67, 65],
      [-67, 65],
    ]);
    add("torso", "body", "#64c7c0", [
      [-55, -58],
      [55, -58],
      [59, 57],
      [-59, 57],
    ]);
    add("chest-panel", "body", OUTLINE, [
      [-36, -22],
      [36, -22],
      [36, 31],
      [-36, 31],
    ]);
    add("status-light", "body", "#ffda75", ellipse(-14, 4, 9, 9));
    add("speaker", "body", "#98ded5", [
      [6, -6],
      [26, -6],
      [26, 12],
      [6, 12],
    ]);
    add("upper-arm", "shoulder", OUTLINE, [
      [7, -14],
      [-48, -14],
      [-48, 14],
      [7, 14],
    ]);
    add("upper-arm-fill", "shoulder", "#a6e8dd", [
      [2, -8],
      [-42, -8],
      [-42, 8],
      [2, 8],
    ]);
    add("forearm", "elbow", OUTLINE, [
      [7, -13],
      [-41, -13],
      [-46, 0],
      [-41, 13],
      [7, 13],
    ]);
    add("forearm-fill", "elbow", "#64c7c0", [
      [0, -7],
      [-37, -7],
      [-39, 0],
      [-37, 7],
      [0, 7],
    ]);
    add("elbow-joint", "elbow", "#ffda75", ellipse(0, 0, 8, 8));
    add("hand", "hand", OUTLINE, [
      [0, -14],
      [-19, -18],
      [-24, -10],
      [-17, -5],
      [-29, 0],
      [-24, 8],
      [-14, 6],
      [-18, 17],
      [-6, 20],
      [5, 8],
    ]);
    add("head-border", "head", OUTLINE, [
      [-61, -52],
      [61, -52],
      [65, 35],
      [-65, 35],
    ]);
    add("head", "head", "#a6e8dd", [
      [-53, -44],
      [53, -44],
      [57, 27],
      [-57, 27],
    ]);
    add("face-screen", "head", OUTLINE, [
      [-41, -30],
      [41, -30],
      [44, 9],
      [-44, 9],
    ]);
    add("eye-left", "head", CREAM, ellipse(-20, -12, 7, 8));
    add("eye-right", "head", CREAM, ellipse(20, -12, 7, 8));
    add("antenna-stem", "antenna", OUTLINE, [
      [-4, 2],
      [4, 2],
      [4, -25],
      [-4, -25],
    ]);
    add("antenna-light", "antenna", "#ee927d", ellipse(0, -27, 11, 11));
  }
  const tracks = [
    rotate("head-acting", "head", [0, -0.1, 0.04, -0.04, 0]),
    ...(duck
      ? [
          rotate("wave", "left-wing", [0, 0.3, 1.1, 0.6, 0]),
          rotate("tip", "wing-tip", [0, -0.1, 0.3, -0.15, 0]),
        ]
      : [
          rotate("wave", "shoulder", [0, 0.35, 1.0, 0.65, 0]),
          rotate("forearm-acting", "elbow", [0, 0.15, -0.35, 0.2, 0]),
          rotate("hand-acting", "hand", [0, -0.2, 0.4, -0.3, 0]),
          rotate("antenna-acting", "antenna", [0, 0.15, -0.15, 0.1, 0]),
        ]),
  ];
  const height = delivery === "portrait" ? 768 : 512;
  return AuthoredProductionSchema.parse({
    schemaVersion: "ducktyper-articulated-production/1",
    profile: "DT-2D-1",
    id: "demo-" + morphology + "-" + delivery,
    revision: 1,
    tenantId: "demo",
    projectId: "articulation",
    ticksPerSecond: 48000,
    delivery: {
      id: delivery,
      width: 512,
      height,
      fps: { num: "30", den: "1" },
      interval: [0, 96000],
      originTick: 0,
      sampleOffset: { num: "0", den: "1" },
      sceneToDelivery: [1, 0, 0, 1, 0, (height - 512) / 2],
      shutter: "none",
    },
    actors: [
      {
        id: "performer",
        actorToScene: IDENTITY,
        facing: "front",
        mirrorPermission: false,
        rig: {
          id: "demo-" + morphology,
          revision: 1,
          morphology,
          units: "rig-unit",
          capabilities: ["rigid-polygon"],
          bones,
          parts,
          anchors: [
            { id: "left-sole", bone: "left-foot", point: [0, 8] },
            { id: "right-sole", bone: RIGHT_FOOT, point: [0, 8] },
          ],
          rotationChannels: tracks.map((track) => ({
            id: track.rotationChannelRef,
            bone: track.bone,
            angleDomain: "unwrapped",
            windingReferenceRad: 0,
          })),
        },
        performances: [
          {
            id: "wave",
            interval: [0, 96000],
            segments: [
              {
                id: "loop",
                kind: "play",
                destination: [0, 96000],
                sourceTrim: [0, 48000],
                rate: { num: "1", den: "1" },
                repeatCount: 2,
              },
            ],
            tracks,
            constraints: [],
            events: [
              { id: "start", kind: "boundary", edge: "start" },
              { id: "end", kind: "boundary", edge: "end" },
            ],
            intervals: [{ id: "whole", startEvent: "start", endEvent: "end" }],
          },
        ],
      },
    ],
    targets: [
      {
        id: "floor",
        point: [0, 378],
        segment: [
          [0, 378],
          [512, 378],
        ],
      },
    ],
    evaluationContract: {
      id: "demo-contract",
      revision: 1,
      requiredPaintQualification: true,
      patchAuthority: [],
      assertions: parts.map((part) => ({
        id: "contain-" + part.id,
        kind: "noUnpermittedCrop",
        partRef: part.id,
        viewport: [0, 0, 512, height],
        space: "delivery-pixel",
        scope: {
          kind: "interval",
          actorRef: "performer",
          performanceRef: "wave",
          intervalRef: "whole",
          coverage: "every-presented-sample-plus-start",
        },
      })),
    },
  });
}

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"code/packages/rigging/src/index.ts","bytes":583,"sha256":"755387e063fab7e094daad7ed6b479a0da94c3d5a80117dc16a87c959d4188a0","encoding":"utf8"}
~~~~~~~~
export * from "./schema.js";
export * from "./errors.js";
export * from "./rational.js";
export * from "./affine.js";
export { admitProduction } from "./admit.js";
export { sampleTrack, wrapAngle, applyLayer } from "./channels.js";
export {
  eventTime,
  intervalTimes,
  mapTime,
  validateTimeMap,
} from "./time-map.js";
export {
  resolveFrame,
  type ResolvedFrame,
  type ResolvedActor,
  type ResolvedPart,
} from "./resolve.js";
export * from "./evaluate.js";
export * from "./render.js";
export * from "./patch.js";
export * from "./examples.js";
export * from "./cel.js";

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"code/packages/rigging/src/node/assets.ts","bytes":2791,"sha256":"6c6a25f855d4b7fcf41f56c143f7174d5ac5f0563186b33c068a0b2d7775a1df","encoding":"utf8"}
~~~~~~~~
import { readFile, realpath, stat } from "node:fs/promises";
import path from "node:path";
import sharp from "sharp";
import { z } from "zod";
import { requireCondition } from "../errors.js";
import { byteDigest } from "./build.js";
import type { RasterBinding, RenderOptions } from "../render.js";

export const RasterInventorySchema = z
  .object({
    schemaVersion: z.literal("ducktyper-raster-inventory/1"),
    assets: z
      .array(
        z
          .object({
            assetRef: z
              .string()
              .regex(/^[A-Za-z0-9][A-Za-z0-9_.-]*$/)
              .max(160),
            file: z.string().min(1),
            digest: z.string().regex(/^sha256:[0-9a-f]{64}$/),
          })
          .strict(),
      )
      .max(256),
  })
  .strict();

/** No network or implicit discovery: explicit files under the inventory directory. */
export async function loadRasterInventory(
  filename: string,
): Promise<RenderOptions> {
  const inventory = RasterInventorySchema.parse(
    JSON.parse(await readFile(filename, "utf8")),
  );
  const root = await realpath(path.dirname(filename));
  const rasterAssets = new Map<string, RasterBinding>();
  let total = 0;
  for (const asset of inventory.assets) {
    requireCondition(
      !rasterAssets.has(asset.assetRef),
      "RASTER_INVENTORY_DUPLICATE",
      "Asset references must be unique",
    );
    requireCondition(
      !path.isAbsolute(asset.file),
      "RASTER_INVENTORY_PATH",
      "Asset paths must be relative to the inventory",
    );
    const file = await realpath(path.resolve(root, asset.file));
    requireCondition(
      file.startsWith(root + path.sep),
      "RASTER_INVENTORY_PATH",
      "Asset must remain inside its inventory directory",
    );
    const info = await stat(file);
    requireCondition(
      info.isFile() && info.size <= 24 * 1024 * 1024,
      "RASTER_INVENTORY_BUDGET",
      "Asset must be a regular image within the byte budget",
    );
    const bytes = await readFile(file);
    total += bytes.length;
    requireCondition(
      bytes.length <= 24 * 1024 * 1024 && total <= 64 * 1024 * 1024,
      "RASTER_INVENTORY_BUDGET",
      "Inventory exceeds byte budget",
    );
    requireCondition(
      byteDigest(bytes) === asset.digest,
      "RASTER_ASSET_TAMPER",
      "Inventory image digest changed",
      asset.assetRef,
    );
    const metadata = await sharp(bytes).metadata();
    requireCondition(
      metadata.format && ["png", "jpeg", "webp"].includes(metadata.format),
      "RASTER_ASSET_UNSAFE",
      "Only PNG, JPEG and WebP images are admitted",
    );
    rasterAssets.set(asset.assetRef, {
      digest: asset.digest,
      dataUrl: `data:image/${metadata.format};base64,${bytes.toString("base64")}`,
    });
  }
  return { rasterAssets };
}

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"code/packages/rigging/src/node/build.ts","bytes":12761,"sha256":"c235590ece9f61e6884f1b3d6a7d81075e211c61f313cebe3a0cc6caf09b44b5","encoding":"utf8"}
~~~~~~~~
import { createHash } from "node:crypto";
import { lstat, mkdir, readFile, realpath, writeFile } from "node:fs/promises";
import path from "node:path";

import { canonicalJson, contentHash } from "@sa/run-contract";
import sharp from "sharp";
import { z } from "zod";

import { admitProduction } from "../admit.js";
import { evaluateProduction, presentedTimes } from "../evaluate.js";
import { requireCondition } from "../errors.js";
import { renderResolvedSvg, type RenderOptions } from "../render.js";
import { resolveAdmitted } from "../resolve.js";
import { protectedContractDigest } from "./contract.js";

const AUTHORED_FILE = "authored.json";
const hash = z.string().regex(/^sha256:[0-9a-f]{64}$/);
const safePath = z
  .string()
  .regex(/^[A-Za-z0-9_.-]+(?:\/[A-Za-z0-9_.-]+)*$/)
  .refine((value) =>
    value.split("/").every((piece) => piece !== "." && piece !== ".."),
  );
const ManifestSchema = z
  .object({
    schemaVersion: z.literal("ducktyper-articulated-build/2"),
    sourceDigest: hash,
    contractDigest: hash,
    tenantId: z.string(),
    projectId: z.string(),
    frameCount: z.number().int().positive(),
    evaluationVerdict: z.enum([
      "PASS",
      "FAIL",
      "UNKNOWN",
      "EVIDENCE_UNAVAILABLE",
      "EVIDENCE_INVALID",
    ]),
    productionPaintQualification: z.literal("UNKNOWN"),
    implementation: z
      .object({
        profile: z.literal("DT-2D-1"),
        resolver: z.enum([
          "ducktyper-rigging/0.1.0",
          "ducktyper-rigging/0.2.0",
        ]),
        node: z.string(),
        sharp: z.string(),
        vips: z.string(),
      })
      .strict(),
    artifacts: z
      .array(
        z
          .object({
            path: safePath,
            digest: hash,
            bytes: z.number().int().nonnegative(),
            mediaType: z.string(),
          })
          .strict(),
      )
      .min(1),
    manifestDigest: hash,
  })
  .strict();
export type BuildManifest = z.infer<typeof ManifestSchema>;

export function byteDigest(bytes: Uint8Array | string): string {
  return "sha256:" + createHash("sha256").update(bytes).digest("hex");
}
function manifestPayload(
  manifest: BuildManifest,
): Omit<BuildManifest, "manifestDigest"> {
  const { manifestDigest: _digest, ...payload } = manifest;
  return payload;
}

export async function buildProduction(
  input: unknown,
  outputDirectory: string,
  renderOptions: RenderOptions = {},
): Promise<BuildManifest> {
  // Own both the raw authored bytes and transport bindings before the first await.
  // Admission normalizes a separate clone; authored weights remain byte-faithful.
  const snapshot = structuredClone(input);
  const options = structuredClone(renderOptions);
  const production = admitProduction(snapshot);
  const authoredBytes = canonicalJson(snapshot);
  const sourceDigest = contentHash(snapshot);
  const contractDigest = protectedContractDigest(production);
  const sharpVersion = sharp.versions.sharp;
  requireCondition(
    sharpVersion,
    "RENDERER_IDENTITY_UNAVAILABLE",
    "Sharp must report its version before building",
  );
  const times = presentedTimes(production);
  requireCondition(
    times.length > 0,
    "NO_PRESENTED_COVERAGE",
    "Build needs at least one presented frame",
  );
  const { width, height } = production.delivery;
  const columns = Math.ceil(Math.sqrt(times.length));
  const rows = Math.ceil(times.length / columns);
  const sheetWidth = width * columns;
  const sheetHeight = height * rows;
  requireCondition(
    sheetWidth <= 32767 &&
      sheetHeight <= 32767 &&
      sheetWidth * sheetHeight <= 134217728,
    "SHEET_BUDGET_EXCEEDED",
    "Sheet exceeds the explicit materialization pixel budget",
  );
  const evaluation = evaluateProduction(snapshot);
  await validateRasterBindings(production, options);
  const output = path.resolve(outputDirectory);
  await mkdir(path.dirname(output), { recursive: true });
  // Exclusive directory ownership; never reuse or overwrite a previous build.
  await mkdir(output);
  const artifacts: BuildManifest["artifacts"] = [];
  const persist = async (
    relative: string,
    bytes: string | Buffer,
    mediaType: string,
  ): Promise<void> => {
    await writeFile(path.join(output, relative), bytes, { flag: "wx" });
    artifacts.push({
      path: relative,
      digest: byteDigest(bytes),
      bytes: Buffer.byteLength(bytes),
      mediaType,
    });
  };
  try {
    await mkdir(path.join(output, "frames"));
    await persist(AUTHORED_FILE, authoredBytes, "application/json");
    await persist(
      "evaluation.json",
      canonicalJson(evaluation),
      "application/json",
    );
    const tiles: sharp.OverlayOptions[] = [];
    const cells: {
      frame: number;
      time: { num: string; den: string };
      rect: number[];
      source: string;
    }[] = [];
    for (let index = 0; index < times.length; index++) {
      const frame = resolveAdmitted(production, times[index]);
      const stem = "frames/" + String(index).padStart(6, "0");
      const svg = renderResolvedSvg(frame, options);
      const png = await sharp(Buffer.from(svg)).png().toBuffer();
      await persist(stem + ".json", canonicalJson(frame), "application/json");
      await persist(stem + ".svg", svg, "image/svg+xml");
      await persist(stem + ".png", png, "image/png");
      const left = (index % columns) * width;
      const top = Math.floor(index / columns) * height;
      tiles.push({ input: png, left, top });
      cells.push({
        frame: index,
        time: frame.time,
        rect: [left, top, width, height],
        source: stem + ".png",
      });
    }
    const sheet = await sharp({
      create: {
        width: sheetWidth,
        height: sheetHeight,
        channels: 4,
        background: "#00000000",
      },
    })
      .composite(tiles)
      .png()
      .toBuffer();
    await persist("sheet.png", sheet, "image/png");
    await persist(
      "sheet.json",
      canonicalJson({
        schemaVersion: "ducktyper-articulated-sheet/1",
        width: sheetWidth,
        height: sheetHeight,
        delivery: production.delivery,
        cells,
      }),
      "application/json",
    );
    const payload: Omit<BuildManifest, "manifestDigest"> = {
      schemaVersion: "ducktyper-articulated-build/2",
      sourceDigest,
      contractDigest,
      tenantId: production.tenantId,
      projectId: production.projectId,
      frameCount: times.length,
      evaluationVerdict: evaluation.verdict,
      productionPaintQualification: "UNKNOWN",
      implementation: {
        profile: "DT-2D-1",
        resolver: "ducktyper-rigging/0.2.0",
        node: process.version,
        sharp: sharpVersion,
        vips: sharp.versions.vips,
      },
      artifacts: artifacts.sort((a, b) =>
        a.path < b.path ? -1 : a.path > b.path ? 1 : 0,
      ),
    };
    const manifest = ManifestSchema.parse({
      ...payload,
      manifestDigest: contentHash(payload),
    });
    // Last write is the completion marker. Missing manifest means an incomplete attempt.
    await writeFile(path.join(output, "build.json"), canonicalJson(manifest), {
      flag: "wx",
    });
    return manifest;
  } catch (error) {
    await writeFile(
      path.join(output, "incomplete.json"),
      canonicalJson({
        state: "INCOMPLETE",
        sourceDigest,
        reason: error instanceof Error ? error.message : String(error),
      }),
      { flag: "wx" },
    );
    throw error;
  }
}

export async function verifyBuild(
  directory: string,
  expectedDigest?: string,
): Promise<BuildManifest> {
  const root = await realpath(directory);
  const manifest = ManifestSchema.parse(
    JSON.parse(
      await readFile(path.join(root, "build.json"), "utf8"),
    ) as unknown,
  );
  requireCondition(
    contentHash(manifestPayload(manifest)) === manifest.manifestDigest,
    "MANIFEST_TAMPER",
    "Build manifest content digest changed",
  );
  requireCondition(
    expectedDigest === undefined || expectedDigest === manifest.manifestDigest,
    "STALE_BUILD_DIGEST",
    "Build does not match the caller's pinned manifest",
  );
  const paths = manifest.artifacts.map((artifact) => artifact.path);
  requireCondition(
    new Set(paths).size === paths.length,
    "MANIFEST_DUPLICATE_ARTIFACT",
    "Artifact paths must be unique",
  );
  const required = [
    AUTHORED_FILE,
    "evaluation.json",
    "sheet.json",
    "sheet.png",
  ];
  for (let index = 0; index < manifest.frameCount; index++) {
    const stem = "frames/" + String(index).padStart(6, "0");
    required.push(stem + ".json", stem + ".svg", stem + ".png");
  }
  requireCondition(
    required.length === paths.length &&
      required.every((name) => paths.includes(name)),
    "MANIFEST_INCOMPLETE",
    "Manifest must enumerate every required frame and metadata artifact",
  );
  for (const artifact of manifest.artifacts) {
    const artifactPath = path.join(root, artifact.path);
    const resolvedPath = await realpath(artifactPath);
    requireCondition(
      resolvedPath.startsWith(root + path.sep) &&
        !(await lstat(artifactPath)).isSymbolicLink(),
      "ARTIFACT_PATH_UNSAFE",
      "Build artifacts must be regular in-root files",
      artifact.path,
    );
    const bytes = await readFile(artifactPath);
    requireCondition(
      bytes.length === artifact.bytes && byteDigest(bytes) === artifact.digest,
      "ARTIFACT_TAMPER",
      "Artifact bytes differ from immutable build",
      artifact.path,
    );
  }
  const authored: unknown = JSON.parse(
    await readFile(path.join(root, AUTHORED_FILE), "utf8"),
  );
  const production = admitProduction(authored);
  requireCondition(
    contentHash(authored) === manifest.sourceDigest &&
      protectedContractDigest(production) === manifest.contractDigest &&
      production.tenantId === manifest.tenantId &&
      production.projectId === manifest.projectId,
    "BUILD_SOURCE_MISMATCH",
    "Manifest must bind the admitted source and contract",
  );
  requireCondition(
    presentedTimes(production).length === manifest.frameCount,
    "BUILD_FRAME_COUNT_MISMATCH",
    "Frame count must match the source delivery grid",
  );
  return manifest;
}

async function validateRasterBindings(
  production: ReturnType<typeof admitProduction>,
  options: RenderOptions,
): Promise<void> {
  for (const actor of production.actors) {
    for (const part of actor.rig.parts) {
      if (part.kind !== "rigid-raster") continue;
      const binding = options.rasterAssets?.get(part.assetRef);
      requireCondition(
        binding && binding.digest === part.assetDigest,
        "RASTER_ASSET_MISSING_OR_STALE",
        "Build needs every raster part's admitted bytes",
        part.assetRef,
      );
      const match =
        /^data:image\/(png|jpeg|webp);base64,([A-Za-z0-9+/=]+)$/.exec(
          binding.dataUrl,
        );
      requireCondition(
        match &&
          byteDigest(Buffer.from(match[2], "base64")) === part.assetDigest,
        "RASTER_ASSET_TAMPER",
        "Raster transport bytes do not match admitted digest",
        part.assetRef,
      );
    }
  }
  const drawings = production.actors.flatMap(
    (actor) => actor.visuals?.drawings ?? [],
  );
  for (const drawing of drawings) {
    const binding = options.rasterAssets?.get(drawing.assetRef);
    requireCondition(
      binding && binding.digest === drawing.assetDigest,
      "RASTER_ASSET_MISSING_OR_STALE",
      "Build needs every declared drawing's admitted bytes",
      drawing.id,
    );
    const match = /^data:image\/(png|jpeg|webp);base64,([A-Za-z0-9+/=]+)$/.exec(
      binding.dataUrl,
    );
    requireCondition(
      match,
      "RASTER_ASSET_UNSAFE",
      "Drawing requires inline image bytes",
      drawing.id,
    );
    const bytes = Buffer.from(match[2], "base64");
    requireCondition(
      byteDigest(bytes) === drawing.assetDigest,
      "RASTER_ASSET_TAMPER",
      "Drawing bytes changed",
      drawing.id,
    );
    const { data, info } = await sharp(bytes)
      .ensureAlpha()
      .raw()
      .toBuffer({ resolveWithObject: true });
    requireCondition(
      info.width === drawing.width &&
        info.height === drawing.height &&
        info.channels === 4,
      "DRAWING_DIMENSIONS_MISMATCH",
      "Registration must use the actual drawing pixel grid",
      drawing.id,
    );
    for (const contact of drawing.contacts) {
      const offset =
        (Math.floor(contact.point[1]) * info.width +
          Math.floor(contact.point[0])) *
        4;
      requireCondition(
        data[offset + 3] > 0,
        "REGISTERED_CONTACT_UNPAINTED",
        "A registered grip cannot float in a transparent image pixel",
        drawing.id + "/" + contact.id,
      );
    }
  }
}

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"code/packages/rigging/src/node/contract.ts","bytes":2652,"sha256":"9f4e0521a5da763b8fc55c5588d3b2b63dbef852d6583ab317650fe0f0a88cad","encoding":"utf8"}
~~~~~~~~
import { contentHash } from "@sa/run-contract";
import { requireCondition } from "../errors.js";
import { permittedLeaf, permittedVisualLeaf } from "../patch.js";
import type { AuthoredProduction } from "../schema.js";

/** Conservative dependency closure: all admitted source except candidate revision
 * and explicitly granted, in-range numeric pose/timing leaves. Thus target, anchor,
 * rig, event/interval, key identity, time-map and delivery changes alter the contract.
 * The immutable grants themselves (including expected value/range) remain hashed.
 */
export function protectedContractDigest(
  production: AuthoredProduction,
): string {
  const { revision: _candidateRevision, ...closure } =
    structuredClone(production);
  for (const grant of [
    ...production.evaluationContract.patchAuthority,
    ...(production.evaluationContract.visualPatchAuthority ?? []),
  ]) {
    requireCondition(
      "range" in grant
        ? permittedLeaf(grant.path)
        : permittedVisualLeaf(grant.path),
      "PROTECTED_SUCCESS_CONDITION",
      "A contract grant cannot unprotect a success-condition definition",
      grant.path,
    );
    const pieces = grant.path.slice(1).split("/");
    let cursor: unknown = closure;
    for (const piece of pieces.slice(0, -1)) {
      requireCondition(
        cursor !== null &&
          typeof cursor === "object" &&
          Object.hasOwn(cursor, piece),
        "PATCH_PATH_INVALID",
        "Grant must address an existing numeric leaf",
        grant.path,
      );
      cursor = (cursor as Record<string, unknown>)[piece];
    }
    const leaf = pieces[pieces.length - 1];
    requireCondition(
      cursor !== null &&
        typeof cursor === "object" &&
        Object.hasOwn(cursor, leaf),
      "PATCH_PATH_INVALID",
      "Grant leaf must exist",
      grant.path,
    );
    const record = cursor as Record<string, unknown>;
    const value = record[leaf];
    requireCondition(
      "range" in grant
        ? typeof value === "number" &&
            Number.isFinite(value) &&
            grant.range[0] <= value &&
            value <= grant.range[1] &&
            grant.range[0] <= grant.expected &&
            grant.expected <= grant.range[1]
        : typeof value === "string" &&
            grant.allowedStateRefs.includes(value) &&
            grant.allowedStateRefs.includes(grant.expected),
      "PATCH_RANGE_REFUSED",
      "Only authorized in-range values can share a contract identity",
      grant.path,
    );
    record[leaf] = { authorizedLeaf: grant.path };
  }
  return contentHash({
    schemaVersion: "ducktyper-protected-contract/1",
    closure,
  });
}

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"code/packages/rigging/src/node/index.ts","bytes":182,"sha256":"48c46a07d7601c5dbbc15ec27a9fecce9d53eec95e0f581732cd3412019b63c1","encoding":"utf8"}
~~~~~~~~
export * from "./build.js";
export * from "./selection.js";
export * from "./prepare.js";
export * from "./prepared.js";
export * from "./partition.js";
export * from "./assets.js";

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"code/packages/rigging/src/node/partition.ts","bytes":6310,"sha256":"7be3b4675a8a0c4b9f89bcc41cd2301ca8a46b3cab131d53461f02be3540edf8","encoding":"utf8"}
~~~~~~~~
import { createHash } from "node:crypto";

import { requireCondition } from "../errors.js";

/** One decoded, straight-alpha, row-major RGBA8 image in canonical pixel space. */
export interface CanonicalPixels {
  width: number;
  height: number;
  rgba: Uint8Array;
}

/** Authored ownership, not model segmentation or an anatomical correctness claim. */
export interface PartOwnership {
  id: string;
  /** One byte per pixel, exactly 0 or 1. No implicit threshold or resampling. */
  mask: Uint8Array;
}

function digest(bytes: Uint8Array): string {
  return "sha256:" + createHash("sha256").update(bytes).digest("hex");
}

function pixelCount(source: CanonicalPixels): number {
  const { width, height } = source;
  requireCondition(
    Number.isSafeInteger(width) &&
      width > 0 &&
      Number.isSafeInteger(height) &&
      height > 0 &&
      width * height <= 16777216,
    "PART_PIXEL_BUDGET",
    "Canonical dimensions must be positive integers within 16 megapixels",
  );
  requireCondition(
    source.rgba instanceof Uint8Array &&
      source.rgba.length === width * height * 4,
    "PART_RGBA_SHAPE",
    "Expected exactly four straight-alpha bytes per canonical pixel",
  );
  return width * height;
}

function validateMask(mask: Uint8Array, count: number): void {
  requireCondition(
    mask instanceof Uint8Array &&
      mask.length === count &&
      mask.every((value) => value === 0 || value === 1),
    "PART_MASK_INVALID",
    "Ownership and fill masks must be binary bytes at canonical dimensions",
  );
}

function assignOwners(
  parts: readonly PartOwnership[],
  count: number,
): Uint8Array {
  requireCondition(
    parts.length > 0 && parts.length <= 32,
    "PART_COUNT_INVALID",
    "Select between one and 32 parts; the remainder is retained separately",
  );
  const ids = parts.map((part) => part.id);
  requireCondition(
    ids.every((id) => /^[a-zA-Z0-9][a-zA-Z0-9._-]*$/.test(id)) &&
      !ids.includes("remainder") &&
      new Set(ids).size === ids.length,
    "PART_ID_INVALID",
    "Part identifiers must be safe, unique, and different from remainder",
  );
  const owners = new Uint8Array(count);
  parts.forEach((part, index) => {
    validateMask(part.mask, count);
    for (let pixel = 0; pixel < count; pixel++) {
      if (part.mask[pixel] === 0) continue;
      requireCondition(
        owners[pixel] === 0,
        "PART_OWNERSHIP_OVERLAP",
        "A canonical pixel cannot belong to two parts",
        part.id,
      );
      owners[pixel] = index + 1;
    }
  });
  return owners;
}

/**
 * Copy each canonical RGBA tuple to exactly one output. This preserves even RGB
 * under alpha zero and antialiased edges. Never normalize individual part sizes.
 * Exact reconstruction means copying by ownership, not independently rendering
 * SVG groups or assuming an alpha compositor is byte preserving.
 */
export function partitionCanonicalPixels(
  source: CanonicalPixels,
  parts: readonly PartOwnership[],
) {
  const count = pixelCount(source);
  const owners = assignOwners(parts, count);
  requireCondition(
    (parts.length + 1) * source.rgba.length <= 268435456,
    "PART_OUTPUT_BUDGET",
    "Combined output allocation must fit 256 MiB",
  );
  const outputs = ["remainder", ...parts.map((part) => part.id)].map((id) => ({
    id,
    rgba: new Uint8Array(source.rgba.length),
    ownedPixels: 0,
    visiblePixels: 0,
  }));
  for (let pixel = 0; pixel < count; pixel++) {
    const output = outputs[owners[pixel]];
    output.rgba.set(source.rgba.subarray(pixel * 4, pixel * 4 + 4), pixel * 4);
    output.ownedPixels++;
    if (source.rgba[pixel * 4 + 3] !== 0) output.visiblePixels++;
  }
  requireCondition(
    outputs.slice(1).every((output) => output.visiblePixels > 0),
    "PART_EMPTY",
    "Each requested part must own visible canonical pixels",
  );
  return {
    parts: outputs,
    ownership: owners,
    receipt: {
      schemaVersion: "ducktyper-canonical-pixel-partition/1" as const,
      width: source.width,
      height: source.height,
      encoding: "straight-rgba8-row-major" as const,
      sourceRgbaDigest: digest(source.rgba),
      ownershipDigest: digest(owners),
      masks: parts.map((part) => ({ id: part.id, digest: digest(part.mask) })),
      outputs: outputs.map(({ id, rgba, ownedPixels, visiblePixels }) => ({
        id,
        rgbaDigest: digest(rgba),
        ownedPixels,
        visiblePixels,
      })),
      boundaryAuthority: "authored" as const,
      hiddenGeometryQualification: "UNKNOWN" as const,
    },
  };
}

/**
 * Copy candidate fill only into explicitly permitted transparent base pixels.
 * Candidate bytes may be generated or authored; callers retain original encoded
 * artifacts and provenance separately. This receipt binds decoded bytes only.
 */
export function constrainHiddenFill(
  base: CanonicalPixels,
  candidate: Uint8Array,
  allowedMask: Uint8Array,
) {
  const count = pixelCount(base);
  pixelCount({ ...base, rgba: candidate });
  validateMask(allowedMask, count);
  const rgba = new Uint8Array(base.rgba);
  let permittedPixels = 0;
  let changedPixels = 0;
  let filledPixels = 0;
  for (let pixel = 0; pixel < count; pixel++) {
    if (allowedMask[pixel] === 0) continue;
    const offset = pixel * 4;
    requireCondition(
      base.rgba[offset + 3] === 0,
      "FILL_OVERWRITES_VISIBLE_ART",
      "Hidden fill may not replace any visible canonical part pixel",
    );
    permittedPixels++;
    const sample = candidate.subarray(offset, offset + 4);
    if (sample.some((value, channel) => value !== base.rgba[offset + channel]))
      changedPixels++;
    if (sample[3] !== 0) filledPixels++;
    rgba.set(sample, offset);
  }
  requireCondition(
    permittedPixels > 0,
    "FILL_MASK_EMPTY",
    "Fill mask must name a region",
  );
  return {
    rgba,
    receipt: {
      schemaVersion: "ducktyper-constrained-hidden-fill/1" as const,
      width: base.width,
      height: base.height,
      encoding: "straight-rgba8-row-major" as const,
      baseRgbaDigest: digest(base.rgba),
      candidateRgbaDigest: digest(candidate),
      allowedMaskDigest: digest(allowedMask),
      outputRgbaDigest: digest(rgba),
      permittedPixels,
      changedPixels,
      filledPixels,
      geometryQualification: "UNKNOWN" as const,
    },
  };
}

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"code/packages/rigging/src/node/prepare.ts","bytes":12707,"sha256":"b91ac8fa1bc5ffba5b7cf8eaf205be8c59e160d2bce9d39f080d2438c7888f8e","encoding":"utf8"}
~~~~~~~~
import { mkdir, readFile, realpath, stat, writeFile } from "node:fs/promises";
import path from "node:path";

import { canonicalJson, contentHash } from "@sa/run-contract";
import sharp from "sharp";
import { z } from "zod";

import { requireCondition } from "../errors.js";
import { RationalSchema, TickSchema } from "../schema.js";
import { fromJson } from "../rational.js";
import { byteDigest } from "./build.js";
import { PreparedCelManifestSchema } from "../cel.js";

const id = z
  .string()
  .regex(/^[A-Za-z0-9][A-Za-z0-9_.-]*$/)
  .max(160);
const hash = z.string().regex(/^sha256:[0-9a-f]{64}$/);
const size = z.number().int().positive().max(4096);
const coordinate = z.number().finite();
export const PrepareCelRequestSchema = z
  .object({
    schemaVersion: z.literal("ducktyper-cel-preparation/1"),
    id,
    tenantId: id,
    projectId: id,
    characterId: id,
    actionId: id,
    facing: id,
    sourceMethod: z.enum([
      "provider-image-candidates",
      "provider-video-frames",
      "authored-frames",
    ]),
    provenanceDigest: hash,
    frames: z
      .array(
        z
          .object({
            id,
            path: z.string().min(1),
            digest: hash,
            sourceTick: TickSchema,
          })
          .strict(),
      )
      .min(1)
      .max(1000),
    selection: z.array(id).min(1).max(1000),
    allowRepeatedPicks: z.boolean(),
    fps: RationalSchema,
    registration: z
      .object({
        referenceFrame: id,
        cell: z.tuple([size, size]),
        figureHeight: coordinate.positive(),
        baseline: coordinate.nonnegative(),
        centerX: coordinate,
        resampling: z.literal("svg-image-renderer"),
        preserveClipMotion: z.literal(true),
      })
      .strict(),
    keying: z.union([
      z.object({ kind: z.literal("preserve-alpha") }).strict(),
      z
        .object({
          kind: z.literal("border-connected-rgb"),
          color: z.tuple([
            z.number().int().min(0).max(255),
            z.number().int().min(0).max(255),
            z.number().int().min(0).max(255),
          ]),
          maxChannelDistance: z.number().int().min(0).max(64),
        })
        .strict(),
    ]),
  })
  .strict();
type Request = z.infer<typeof PrepareCelRequestSchema>;
type Box = [number, number, number, number];
interface Prepared {
  id: string;
  png: Buffer;
  width: number;
  height: number;
  bounds: Box;
  removed: number;
}

function removeBorderKey(
  data: Buffer,
  width: number,
  height: number,
  key: Request["keying"],
): number {
  if (key.kind === "preserve-alpha") return 0;
  const seen = new Uint8Array(width * height);
  const queue = new Uint32Array(width * height);
  let tail = 0;
  const enqueue = (index: number) => {
    if (seen[index]) return;
    const offset = index * 4;
    if (
      data[offset + 3] > 0 &&
      !key.color.every(
        (channel, i) =>
          Math.abs(data[offset + i] - channel) <= key.maxChannelDistance,
      )
    )
      return;
    seen[index] = 1;
    queue[tail++] = index;
  };
  for (let x = 0; x < width; x++) {
    enqueue(x);
    enqueue((height - 1) * width + x);
  }
  for (let y = 0; y < height; y++) {
    enqueue(y * width);
    enqueue(y * width + width - 1);
  }
  for (let head = 0; head < tail; head++) {
    const index = queue[head];
    const x = index % width;
    const y = Math.floor(index / width);
    data[index * 4 + 3] = 0;
    if (x > 0) enqueue(index - 1);
    if (x + 1 < width) enqueue(index + 1);
    if (y > 0) enqueue(index - width);
    if (y + 1 < height) enqueue(index + width);
  }
  return tail;
}

export function alphaBounds(data: Buffer, width: number, height: number): Box {
  let left = width;
  let top = height;
  let right = 0;
  let bottom = 0;
  for (let y = 0; y < height; y++)
    for (let x = 0; x < width; x++) {
      if (data[(y * width + x) * 4 + 3] === 0) continue;
      left = Math.min(left, x);
      top = Math.min(top, y);
      right = Math.max(right, x + 1);
      bottom = Math.max(bottom, y + 1);
    }
  requireCondition(
    left < right && top < bottom,
    "EMPTY_REQUIRED_FRAME",
    "Frame has no nonzero-alpha paint after keying",
  );
  return [left, top, right, bottom];
}

async function decodeFrame(
  frame: Request["frames"][number],
  key: Request["keying"],
  inputRoot: string,
): Promise<Prepared> {
  const root = await realpath(inputRoot);
  const sourcePath = await realpath(path.resolve(root, frame.path));
  requireCondition(
    sourcePath.startsWith(root + path.sep),
    "SOURCE_PATH_OUTSIDE_SCOPE",
    "Source must remain within the authorized input root",
    frame.id,
  );
  requireCondition(
    (await stat(sourcePath)).size <= 67108864,
    "SOURCE_BYTE_BUDGET_EXCEEDED",
    "Source exceeds the 64 MiB byte budget",
    frame.id,
  );
  const bytes = await readFile(sourcePath);
  requireCondition(
    byteDigest(bytes) === frame.digest,
    "SOURCE_ARTIFACT_TAMPER",
    "Source bytes do not match the curated digest",
    frame.id,
  );
  const metadata = await sharp(bytes, {
    limitInputPixels: 16777216,
  }).metadata();
  requireCondition(
    metadata.format === "png" && (metadata.pages ?? 1) === 1,
    "SOURCE_MEDIA_UNSUPPORTED",
    "Preparation consumes single lossless PNG frames",
    frame.id,
  );
  const { data, info } = await sharp(bytes, { limitInputPixels: 16777216 })
    .toColourspace("srgb")
    .ensureAlpha()
    .raw()
    .toBuffer({ resolveWithObject: true });
  requireCondition(
    info.channels === 4,
    "SOURCE_CHANNELS_INVALID",
    "Preparation requires RGBA",
  );
  const removed = removeBorderKey(data, info.width, info.height, key);
  const bounds = alphaBounds(data, info.width, info.height);
  const png = await sharp(data, {
    raw: { width: info.width, height: info.height, channels: 4 },
  })
    .png()
    .toBuffer();
  return {
    id: frame.id,
    png,
    width: info.width,
    height: info.height,
    bounds,
    removed,
  };
}

export function admitCelPreparation(input: unknown): Request {
  const request = PrepareCelRequestSchema.parse(input);
  requireCondition(
    fromJson(request.fps).num > 0n,
    "FPS_INVALID",
    "Playback frame rate must be positive",
  );
  const ids = new Set(request.frames.map((frame) => frame.id));
  requireCondition(
    ids.size === request.frames.length,
    "DUPLICATE_FRAME",
    "Source frame IDs must be unique",
  );
  requireCondition(
    ids.has(request.registration.referenceFrame) &&
      request.selection.every((item) => ids.has(item)),
    "FRAME_REFERENCE_MISSING",
    "Every picked/reference frame must exist",
  );
  requireCondition(
    request.allowRepeatedPicks ||
      new Set(request.selection).size === request.selection.length,
    "DUPLICATE_PICK",
    "Repeated picks need explicit authorization",
  );
  const { cell, figureHeight, baseline, centerX } = request.registration;
  requireCondition(
    figureHeight <= cell[1] &&
      baseline <= cell[1] &&
      baseline >= figureHeight &&
      centerX >= 0 &&
      centerX <= cell[0],
    "REGISTRATION_INVALID",
    "Reference figure and baseline must fit the declared cell",
  );
  requireCondition(
    cell[0] * cell[1] * request.selection.length <= 134217728,
    "SHEET_BUDGET_EXCEEDED",
    "Selected sheet exceeds the explicit pixel budget",
  );
  return request;
}

/** Explicit curation preserves pick order and motion; one frame-zero registration is used throughout. */
export async function prepareCels(
  input: unknown,
  inputRoot: string,
  outputDirectory: string,
) {
  const request = admitCelPreparation(input);
  const needed = new Set([
    request.registration.referenceFrame,
    ...request.selection,
  ]);
  const decoded = new Map<string, Prepared>();
  let decodedPixels = 0;
  for (const frame of request.frames) {
    if (!needed.has(frame.id)) continue;
    const prepared = await decodeFrame(frame, request.keying, inputRoot);
    decodedPixels += prepared.width * prepared.height;
    requireCondition(
      decodedPixels <= 67108864,
      "DECODE_BUDGET_EXCEEDED",
      "Combined source canvases exceed the explicit pixel budget",
    );
    decoded.set(frame.id, prepared);
  }
  const reference = decoded.get(request.registration.referenceFrame)!;
  requireCondition(
    [...decoded.values()].every(
      (frame) =>
        frame.width === reference.width && frame.height === reference.height,
    ),
    "CANVAS_MISMATCH",
    "A clip must use one source canvas",
  );
  const registration = request.registration;
  const scale =
    registration.figureHeight / (reference.bounds[3] - reference.bounds[1]);
  const dx =
    registration.centerX -
    (scale * (reference.bounds[0] + reference.bounds[2])) / 2;
  const dy = registration.baseline - scale * reference.bounds[3];
  const [width, height] = registration.cell;
  const transform = [scale, 0, 0, scale, dx, dy];
  for (const frame of decoded.values()) {
    const b = frame.bounds;
    requireCondition(
      b[0] * scale + dx >= 0 &&
        b[1] * scale + dy >= 0 &&
        b[2] * scale + dx <= width &&
        b[3] * scale + dy <= height,
      "CURATED_FRAME_CLIPPED",
      "Reference registration would clip this frame; enlarge the authored cell",
      frame.id,
    );
  }
  const columns = Math.ceil(Math.sqrt(request.selection.length));
  const rows = Math.ceil(request.selection.length / columns);
  requireCondition(
    width * columns <= 32767 && height * rows <= 32767,
    "SHEET_BUDGET_EXCEEDED",
    "Sheet dimensions exceed supported bounds",
  );
  await mkdir(path.dirname(outputDirectory), { recursive: true });
  await mkdir(outputDirectory);
  const artifacts: { path: string; digest: string; bytes: number }[] = [];
  const persist = async (name: string, bytes: string | Buffer) => {
    await writeFile(path.join(outputDirectory, name), bytes, { flag: "wx" });
    artifacts.push({
      path: name,
      digest: byteDigest(bytes),
      bytes: Buffer.byteLength(bytes),
    });
  };
  await mkdir(path.join(outputDirectory, "frames"));
  await persist("request.json", canonicalJson(request));
  await mkdir(path.join(outputDirectory, "sources"));
  for (const frame of decoded.values())
    await persist("sources/" + frame.id + ".png", frame.png);
  const tiles: sharp.OverlayOptions[] = [];
  const picks = [];
  for (let index = 0; index < request.selection.length; index++) {
    const id = request.selection[index];
    const source = request.frames.find((frame) => frame.id === id)!;
    const frame = decoded.get(id)!;
    const svg =
      '<svg xmlns="http://www.w3.org/2000/svg" width="' +
      width +
      '" height="' +
      height +
      '"><image width="' +
      frame.width +
      '" height="' +
      frame.height +
      '" transform="matrix(' +
      transform.join(" ") +
      ')" href="data:image/png;base64,' +
      frame.png.toString("base64") +
      '"/></svg>';
    const png = await sharp(Buffer.from(svg)).png().toBuffer();
    const name = "frames/" + String(index).padStart(6, "0") + ".png";
    await persist(name, png);
    const left = (index % columns) * width;
    const top = Math.floor(index / columns) * height;
    tiles.push({ input: png, left, top });
    picks.push({
      index,
      sourceId: id,
      sourceDigest: source.digest,
      sourceTick: source.sourceTick,
      frame: name,
      frameDigest: byteDigest(png),
      rect: [left, top, width, height],
      removedBorderPixels: frame.removed,
    });
  }
  const sheet = await sharp({
    create: {
      width: width * columns,
      height: height * rows,
      channels: 4,
      background: "#00000000",
    },
  })
    .composite(tiles)
    .png()
    .toBuffer();
  await persist("sheet.png", sheet);
  const payload = {
    schemaVersion: "ducktyper-prepared-cel-build/1",
    requestDigest: contentHash(request),
    provenanceDigest: request.provenanceDigest,
    tenantId: request.tenantId,
    projectId: request.projectId,
    characterId: request.characterId,
    actionId: request.actionId,
    facing: request.facing,
    fps: request.fps,
    representation: "cel-clip",
    supportedOperations: ["trim", "retime", "position"],
    rigRetargeting: false,
    qualification: "UNKNOWN",
    transform,
    picks,
    artifacts,
    implementation: {
      method: "border-key-and-reference-registration/1",
      sharp: sharp.versions.sharp,
      vips: sharp.versions.vips,
      node: process.version,
    },
  };
  const manifest = PreparedCelManifestSchema.parse({
    ...payload,
    manifestDigest: contentHash(payload),
  });
  await writeFile(
    path.join(outputDirectory, "build.json"),
    canonicalJson(manifest),
    { flag: "wx" },
  );
  return manifest;
}

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"code/packages/rigging/src/node/prepared.ts","bytes":10962,"sha256":"ef079786a2fde6b29f98aea1dc2cf9dd15002c56c3053b0fa6db5c36adbfb502","encoding":"utf8"}
~~~~~~~~
import { lstat, readFile, readdir, realpath } from "node:fs/promises";
import path from "node:path";

import { canonicalJson, contentHash } from "@sa/run-contract";
import sharp from "sharp";

import { PreparedCelManifestSchema, resolvePreparedCelPick } from "../cel.js";
import { requireCondition } from "../errors.js";
import { byteDigest } from "./build.js";
import { admitCelPreparation, alphaBounds } from "./prepare.js";

const MAX_TOTAL_BYTES = 536870912;
const MANIFEST_FILE = "build.json";

async function readRegular(
  root: string,
  name: string,
  limit: number,
): Promise<Buffer> {
  const pieces = name.split("/");
  let current = root;
  for (let index = 0; index < pieces.length; index++) {
    current = path.join(current, pieces[index]);
    const info = await lstat(current);
    requireCondition(
      !info.isSymbolicLink() &&
        (index === pieces.length - 1 ? info.isFile() : info.isDirectory()),
      "ARTIFACT_PATH_UNSAFE",
      "Every path component must be an in-root regular file or directory",
      name,
    );
    if (index === pieces.length - 1)
      requireCondition(
        info.size <= limit,
        "CEL_BYTE_BUDGET_EXCEEDED",
        "Artifact exceeds verifier byte budget",
        name,
      );
  }
  requireCondition(
    (await realpath(current)).startsWith(root + path.sep),
    "ARTIFACT_PATH_UNSAFE",
    "Artifact escaped its input root",
    name,
  );
  const bytes = await readFile(current);
  requireCondition(
    bytes.length <= limit,
    "CEL_BYTE_BUDGET_EXCEEDED",
    "Artifact grew beyond byte budget",
    name,
  );
  return bytes;
}

async function inventory(root: string, directory = ""): Promise<string[]> {
  const result: string[] = [];
  const entries = await readdir(path.join(root, directory), {
    withFileTypes: true,
  });
  requireCondition(
    entries.length <= 2004,
    "MANIFEST_INCOMPLETE",
    "Unexpected artifact inventory size",
  );
  for (const entry of entries) {
    const name = directory ? directory + "/" + entry.name : entry.name;
    if (entry.isDirectory()) {
      requireCondition(
        directory === "" && ["frames", "sources"].includes(entry.name),
        "ARTIFACT_PATH_UNSAFE",
        "Unexpected build directory",
        name,
      );
      result.push(...(await inventory(root, name)));
    } else {
      requireCondition(
        entry.isFile(),
        "ARTIFACT_PATH_UNSAFE",
        "Symlinks and special files are forbidden",
        name,
      );
      result.push(name);
    }
  }
  return result;
}

async function decodedPng(bytes: Buffer) {
  const metadata = await sharp(bytes, {
    limitInputPixels: 134217728,
  }).metadata();
  requireCondition(
    metadata.format === "png" &&
      (metadata.pages ?? 1) === 1 &&
      metadata.width &&
      metadata.height,
    "CEL_MEDIA_INVALID",
    "Prepared artifacts must be single PNG images",
  );
  return metadata;
}

/** Hash/pin verification only. No provider authentication, painter qualification or re-keying. */
export async function loadPreparedCelBuild(
  directory: string,
  expectedDigest?: string,
) {
  const root = await realpath(directory);
  const manifestBytes = await readRegular(root, MANIFEST_FILE, 8388608);
  const manifest = PreparedCelManifestSchema.parse(
    JSON.parse(manifestBytes.toString("utf8")) as unknown,
  );
  const { manifestDigest: _digest, ...payload } = manifest;
  requireCondition(
    contentHash(payload) === manifest.manifestDigest,
    "MANIFEST_TAMPER",
    "Manifest digest differs from its contents",
  );
  requireCondition(
    expectedDigest === undefined || expectedDigest === manifest.manifestDigest,
    "STALE_BUILD_DIGEST",
    "Build differs from the caller's pin",
  );
  const declaredPaths = manifest.artifacts.map((artifact) => artifact.path);
  requireCondition(
    new Set(declaredPaths).size === declaredPaths.length &&
      !declaredPaths.includes(MANIFEST_FILE),
    "MANIFEST_DUPLICATE_ARTIFACT",
    "Artifact inventory must be unique and cannot include the manifest",
  );
  const actual = await inventory(root);
  requireCondition(
    actual.length === declaredPaths.length + 1 &&
      actual.every(
        (name) => name === MANIFEST_FILE || declaredPaths.includes(name),
      ),
    "MANIFEST_INCOMPLETE",
    "On-disk inventory differs from declared artifacts",
  );
  requireCondition(
    manifest.artifacts.reduce((sum, artifact) => sum + artifact.bytes, 0) <=
      MAX_TOTAL_BYTES,
    "CEL_BYTE_BUDGET_EXCEEDED",
    "Build exceeds the 512 MiB verification snapshot budget",
  );
  const artifacts = new Map<string, Buffer>();
  for (const artifact of manifest.artifacts) {
    const bytes = await readRegular(root, artifact.path, artifact.bytes);
    requireCondition(
      bytes.length === artifact.bytes && byteDigest(bytes) === artifact.digest,
      "ARTIFACT_TAMPER",
      "Artifact bytes differ from the prepared build",
      artifact.path,
    );
    artifacts.set(artifact.path, bytes);
  }
  const requestBytes = artifacts.get("request.json");
  requireCondition(
    requestBytes,
    "MANIFEST_INCOMPLETE",
    "Prepared build must include its request",
  );
  const request = admitCelPreparation(
    JSON.parse(requestBytes.toString("utf8")) as unknown,
  );
  requireCondition(
    contentHash(request) === manifest.requestDigest,
    "BUILD_SOURCE_MISMATCH",
    "Preparation request differs from the manifest",
  );
  for (const key of [
    "tenantId",
    "projectId",
    "characterId",
    "actionId",
    "facing",
    "provenanceDigest",
    "fps",
  ] as const)
    requireCondition(
      canonicalJson(request[key]) === canonicalJson(manifest[key]),
      "BUILD_SOURCE_MISMATCH",
      "Request metadata differs from the manifest",
      key,
    );
  const sourceIds = new Set([
    request.registration.referenceFrame,
    ...request.selection,
  ]);
  const required = [
    "request.json",
    "sheet.png",
    ...[...sourceIds].map((id) => "sources/" + id + ".png"),
    ...request.selection.map(
      (_, index) => "frames/" + String(index).padStart(6, "0") + ".png",
    ),
  ];
  requireCondition(
    required.length === declaredPaths.length &&
      required.every((name) => artifacts.has(name)) &&
      manifest.picks.length === request.selection.length,
    "MANIFEST_INCOMPLETE",
    "Inventory must contain exactly the curated picks and reference sources",
  );
  const [width, height] = request.registration.cell;
  const columns = Math.ceil(Math.sqrt(request.selection.length));
  const rows = Math.ceil(request.selection.length / columns);
  const sourceMetadata = new Map<
    string,
    { width: number; height: number; bounds: number[] }
  >();
  let sourcePixels = 0;
  for (const id of sourceIds) {
    const bytes = artifacts.get("sources/" + id + ".png")!;
    const meta = await decodedPng(bytes);
    sourcePixels += meta.width! * meta.height!;
    requireCondition(
      meta.width! * meta.height! <= 16777216 && sourcePixels <= 67108864,
      "DECODE_BUDGET_EXCEEDED",
      "Prepared source canvases exceed decoding budget",
    );
    const { data, info } = await sharp(bytes)
      .toColourspace("srgb")
      .ensureAlpha()
      .raw()
      .toBuffer({ resolveWithObject: true });
    sourceMetadata.set(id, {
      width: info.width,
      height: info.height,
      bounds: alphaBounds(data, info.width, info.height),
    });
  }
  const reference = sourceMetadata.get(request.registration.referenceFrame)!;
  const scale =
    request.registration.figureHeight /
    (reference.bounds[3] - reference.bounds[1]);
  const transform = [
    scale,
    0,
    0,
    scale,
    request.registration.centerX -
      (scale * (reference.bounds[0] + reference.bounds[2])) / 2,
    request.registration.baseline - scale * reference.bounds[3],
  ];
  requireCondition(
    canonicalJson(transform) === canonicalJson(manifest.transform),
    "CEL_REGISTRATION_MISMATCH",
    "Registration must derive from the pinned reference source",
  );
  for (const source of sourceMetadata.values()) {
    requireCondition(
      source.width === reference.width && source.height === reference.height,
      "CANVAS_MISMATCH",
      "Prepared sources must share one canvas",
    );
    const b = source.bounds;
    requireCondition(
      b[0] * scale + transform[4] >= 0 &&
        b[1] * scale + transform[5] >= 0 &&
        b[2] * scale + transform[4] <= width &&
        b[3] * scale + transform[5] <= height,
      "CURATED_FRAME_CLIPPED",
      "Registration clips a pinned prepared source",
    );
  }
  for (let index = 0; index < manifest.picks.length; index++) {
    const pick = manifest.picks[index];
    const source = request.frames.find(
      (frame) => frame.id === request.selection[index],
    )!;
    const name = "frames/" + String(index).padStart(6, "0") + ".png";
    const rect = [
      (index % columns) * width,
      Math.floor(index / columns) * height,
      width,
      height,
    ];
    requireCondition(
      pick.index === index &&
        pick.sourceId === source.id &&
        pick.sourceDigest === source.digest &&
        canonicalJson(pick.sourceTick) === canonicalJson(source.sourceTick) &&
        pick.frame === name &&
        pick.frameDigest === byteDigest(artifacts.get(name)!) &&
        canonicalJson(pick.rect) === canonicalJson(rect) &&
        pick.removedBorderPixels <= reference.width * reference.height &&
        (request.keying.kind !== "preserve-alpha" ||
          pick.removedBorderPixels === 0),
      "CEL_PICK_MISMATCH",
      "Pick provenance, frame identity or sheet rectangle differs from the request",
      String(index),
    );
    const meta = await decodedPng(artifacts.get(name)!);
    requireCondition(
      meta.width === width && meta.height === height,
      "CEL_DIMENSIONS_MISMATCH",
      "Frame dimensions differ from declared cell",
      name,
    );
    // metadata() alone can accept a header with missing/corrupt pixel payload.
    await sharp(artifacts.get(name), { limitInputPixels: 16777216 }).stats();
  }
  const sheet = await decodedPng(artifacts.get("sheet.png")!);
  requireCondition(
    sheet.width === width * columns && sheet.height === height * rows,
    "CEL_DIMENSIONS_MISMATCH",
    "Sheet dimensions differ from the declared grid",
  );
  await sharp(artifacts.get("sheet.png"), {
    limitInputPixels: 134217728,
  }).stats();
  // Private owned buffers are never returned directly or reopened after verification.
  return {
    manifest: structuredClone(manifest),
    request: structuredClone(request),
    sample(untrustedRequest: unknown) {
      const sample = resolvePreparedCelPick(manifest, untrustedRequest);
      return sample === null
        ? null
        : { ...sample, png: Buffer.from(artifacts.get(sample.pick.frame)!) };
    },
  };
}

export async function verifyPreparedCelBuild(
  directory: string,
  expectedDigest?: string,
) {
  return (await loadPreparedCelBuild(directory, expectedDigest)).manifest;
}

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"code/packages/rigging/src/node/selection.ts","bytes":6474,"sha256":"c86dd8e3848f4130b412d52e93b362e579da2057598cdbaf9d261856754a1e84","encoding":"utf8"}
~~~~~~~~
import { mkdir, readFile, rename, rm, writeFile } from "node:fs/promises";
import path from "node:path";

import { canonicalJson, contentHash } from "@sa/run-contract";
import { z } from "zod";

import { evaluateProduction } from "../evaluate.js";
import { requireCondition } from "../errors.js";
import { applyCandidatePatch, CandidatePatchSchema } from "../patch.js";
import { verifyBuild } from "./build.js";

const digest = z.string().regex(/^sha256:[0-9a-f]{64}$/);
const nonempty = z.string().min(1).max(160);
const SELECTED_FILE = "selected.json";
export const SelectionRequestSchema = z
  .object({
    schemaVersion: z.literal("ducktyper-articulated-selection-request/1"),
    tenantId: nonempty,
    projectId: nonempty,
    operationId: nonempty,
    expectedSelectionDigest: digest.nullable(),
    expectedSourceDigest: digest,
    expectedContractDigest: digest,
    candidateBuildDigest: digest,
  })
  .strict();
export const SelectionSchema = z
  .object({
    schemaVersion: z.literal("ducktyper-articulated-selection/1"),
    tenantId: nonempty,
    projectId: nonempty,
    operationId: nonempty,
    revision: z.number().int().safe().positive(),
    previousSelectionDigest: digest.nullable(),
    sourceDigest: digest,
    contractDigest: digest,
    buildDigest: digest,
    acceptance: z.literal("GEOMETRIC_DRAFT"),
    productionPaintQualification: z.literal("UNKNOWN"),
    selectionDigest: digest,
  })
  .strict();
export type Selection = z.infer<typeof SelectionSchema>;

export async function readSelection(
  directory: string,
): Promise<Selection | null> {
  let bytes: string;
  try {
    bytes = await readFile(path.join(directory, SELECTED_FILE), "utf8");
  } catch (error) {
    if ((error as NodeJS.ErrnoException).code === "ENOENT") return null;
    throw error;
  }
  const selection = SelectionSchema.parse(JSON.parse(bytes));
  const { selectionDigest, ...payload } = selection;
  requireCondition(
    contentHash(payload) === selectionDigest,
    "SELECTION_TAMPER",
    "Selection digest mismatch",
  );
  return selection;
}

/** Local store CAS only. Runtime remains responsible for caller authorization and its receipt. */
export async function selectBuild(
  directory: string,
  buildDirectory: string,
  input: unknown,
): Promise<Selection> {
  const request = SelectionRequestSchema.parse(input);
  const build = await verifyBuild(buildDirectory, request.candidateBuildDigest);
  requireCondition(
    build.tenantId === request.tenantId &&
      build.projectId === request.projectId,
    "SELECTION_SCOPE_MISMATCH",
    "Candidate belongs to a different tenant/project",
  );
  requireCondition(
    build.sourceDigest === request.expectedSourceDigest &&
      build.contractDigest === request.expectedContractDigest,
    "SELECTION_INPUT_MISMATCH",
    "Selection must pin source and contract",
  );
  const authored: unknown = JSON.parse(
    await readFile(path.join(buildDirectory, "authored.json"), "utf8"),
  );
  // Recompute assertions; a self-hashed manifest that claims PASS is not judge evidence.
  requireCondition(
    contentHash(authored) === build.sourceDigest,
    "ARTIFACT_TAMPER",
    "Source bytes changed after build verification",
  );
  const evaluation = evaluateProduction(authored);
  requireCondition(
    evaluation.verdict === "PASS" &&
      build.evaluationVerdict === evaluation.verdict,
    "CANDIDATE_NOT_ELIGIBLE",
    "Only a current passing geometric candidate can become a draft selection",
  );
  await mkdir(directory, { recursive: true });
  const lock = path.join(directory, ".selection-lock");
  await mkdir(lock); // No automatic lock stealing after a crashed writer.
  try {
    const previous = await readSelection(directory);
    requireCondition(
      (previous?.selectionDigest ?? null) === request.expectedSelectionDigest,
      "STALE_SELECTION",
      "Another selection won the compare-and-swap",
    );
    requireCondition(
      !previous ||
        (previous.tenantId === request.tenantId &&
          previous.projectId === request.projectId &&
          previous.contractDigest === request.expectedContractDigest),
      "SELECTION_SCOPE_MISMATCH",
      "Store scope and success contract are immutable",
    );
    const payload = {
      schemaVersion: "ducktyper-articulated-selection/1" as const,
      tenantId: request.tenantId,
      projectId: request.projectId,
      operationId: request.operationId,
      revision: (previous?.revision ?? 0) + 1,
      previousSelectionDigest: previous?.selectionDigest ?? null,
      sourceDigest: build.sourceDigest,
      contractDigest: build.contractDigest,
      buildDigest: build.manifestDigest,
      acceptance: "GEOMETRIC_DRAFT" as const,
      productionPaintQualification: "UNKNOWN" as const,
    };
    const selection = SelectionSchema.parse({
      ...payload,
      selectionDigest: contentHash(payload),
    });
    const history = path.join(directory, "history");
    await mkdir(history, { recursive: true });
    const bytes = canonicalJson(selection);
    await writeFile(
      path.join(history, selection.selectionDigest.slice(7) + ".json"),
      bytes,
      { flag: "wx" },
    );
    const pending = path.join(lock, SELECTED_FILE);
    await writeFile(pending, bytes, { flag: "wx" });
    await rename(pending, path.join(directory, SELECTED_FILE));
    return selection;
  } finally {
    await rm(lock, { recursive: true });
  }
}

const ProposalSchema = z
  .object({
    id: nonempty,
    expectedSourceDigest: digest,
    patch: CandidatePatchSchema,
  })
  .strict();

/** Evaluates all bounded proposals without selecting one or mutating its success contract. */
export function compareCandidates(input: unknown, proposals: unknown) {
  const parsed = z.array(ProposalSchema).min(1).max(100).parse(proposals);
  requireCondition(
    new Set(parsed.map((proposal) => proposal.id)).size === parsed.length,
    "DUPLICATE_CANDIDATE",
    "Proposal IDs must be unique",
  );
  const parentDigest = contentHash(input);
  return parsed.map((proposal) => {
    requireCondition(
      proposal.expectedSourceDigest === parentDigest,
      "STALE_EXPECTED_PARENT",
      "Proposal belongs to different source bytes",
      proposal.id,
    );
    const authored = applyCandidatePatch(input, proposal.patch);
    return {
      id: proposal.id,
      parentDigest,
      sourceDigest: contentHash(authored),
      authored,
      evaluation: evaluateProduction(authored),
    };
  });
}

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"code/packages/rigging/src/paper-evaluate.ts","bytes":7490,"sha256":"22186efdac70bbafa5fc957928b0a0e79987786e856f077a280d9b94ecda1523","encoding":"utf8"}
~~~~~~~~
import type { AssertionResult, AssertionSample, Verdict } from "./evaluate.js";
import { requireCondition } from "./errors.js";
import { visualOccurrences, type VisualOccurrence } from "./paper.js";
import { compare, tick, toJson, type Rational } from "./rational.js";
import type { ResolvedFrame, ResolvedRegisteredContact } from "./resolve.js";
import type {
  Assertion,
  AuthoredProduction,
  RegisteredContactRef,
  TransitionPolicy,
} from "./schema.js";
import { projectKey } from "./time-map.js";

type Measurement = Omit<AssertionSample, "time">;
export function registeredContact(
  frame: ResolvedFrame,
  reference: RegisteredContactRef,
): ResolvedRegisteredContact | undefined {
  return frame.actors
    .find((a) => a.id === reference.actorRef)
    ?.registeredContacts.find(
      (c) =>
        c.regionId === reference.regionRef && c.id === reference.contactRef,
    );
}

function measurePair(
  source: ResolvedRegisteredContact | undefined,
  target: ResolvedRegisteredContact | undefined,
  maxDistance: number,
  maxAngle?: number,
): Measurement {
  if (!source?.visible || !target?.visible)
    return {
      verdict: "FAIL",
      code: "REQUIRED_PAINTED_CONTACT_HIDDEN",
      observed: null,
    };
  const distance = Math.hypot(
    source.point[0] - target.point[0],
    source.point[1] - target.point[1],
  );
  if (!Number.isFinite(distance))
    return {
      verdict: "EVIDENCE_INVALID",
      code: "CONTACT_NUMERIC_RANGE",
      observed: null,
    };
  if (distance > maxDistance)
    return {
      verdict: "FAIL",
      code: "REGISTERED_CONTACT_DISTANCE",
      observed: distance,
    };
  if (maxAngle !== undefined) {
    if (!source.throughPoint || !target.throughPoint)
      return {
        verdict: "EVIDENCE_INVALID",
        code: "CONTACT_ORIENTATION_MISSING",
        observed: null,
      };
    const a = source.throughPoint.map((v, i) => v - source.point[i]);
    const b = target.throughPoint.map((v, i) => v - target.point[i]);
    const x = Math.max(...a.map(Math.abs));
    const y = Math.max(...b.map(Math.abs));
    if (x === 0 || y === 0 || ![...a, ...b].every(Number.isFinite))
      return {
        verdict: "EVIDENCE_INVALID",
        code: "CONTACT_ORIENTATION_UNDEFINED",
        observed: null,
      };
    for (let i = 0; i < 2; i++) {
      a[i] /= x;
      b[i] /= y;
    }
    const angle = Math.abs(
      Math.atan2(a[0] * b[1] - a[1] * b[0], a[0] * b[0] + a[1] * b[1]),
    );
    if (angle > maxAngle)
      return {
        verdict: "FAIL",
        code: "REGISTERED_CONTACT_ORIENTATION",
        observed: angle,
      };
  }
  return {
    verdict: "PASS",
    code: "REGISTERED_CONTACT_WITHIN_CONTRACT",
    observed: distance,
  };
}

export function measureRegisteredContact(
  assertion: Extract<Assertion, { kind: "registeredContact" }>,
  frame: ResolvedFrame,
): Measurement {
  return measurePair(
    registeredContact(frame, assertion.source),
    registeredContact(frame, assertion.target),
    assertion.maxDistance,
    assertion.maxAngleErrorRad,
  );
}

interface Boundary {
  actorId: string;
  regionId: string;
  time: Rational;
  boundary: boolean;
  occurrences: VisualOccurrence[];
}
function boundaries(production: AuthoredProduction): Boundary[] {
  const result = new Map<string, Boundary>();
  const add = (
    actorId: string,
    regionId: string,
    time: Rational,
    boundary: boolean,
    occurrence?: VisualOccurrence,
  ): void => {
    requireCondition(
      result.size < 100000,
      "VISUAL_EVENT_BUDGET",
      "Transition expansion exceeds explicit budget",
    );
    const key = `${actorId}/${regionId}/${time.num}/${time.den}`;
    const value = result.get(key) ?? {
      actorId,
      regionId,
      time,
      boundary: false,
      occurrences: [],
    };
    value.boundary ||= boundary;
    if (occurrence) value.occurrences.push(occurrence);
    result.set(key, value);
  };
  for (const occurrence of visualOccurrences(production))
    add(
      occurrence.actorId,
      occurrence.track.regionRef,
      occurrence.time,
      false,
      occurrence,
    );
  const performances = production.actors.flatMap((actor) =>
    actor.performances.map((performance) => ({ actor, performance })),
  );
  for (const { actor, performance } of performances) {
    const regions = new Set(
      (performance.visualTracks ?? [])
        .filter((t) => t.keys.length > 0)
        .map((t) => t.regionRef),
    );
    for (const regionId of regions)
      for (const segment of performance.segments) {
        add(actor.id, regionId, tick(segment.destination[0]), true);
        add(actor.id, regionId, tick(segment.destination[1]), true);
        if (segment.kind !== "play") continue;
        for (let cycle = 1; cycle < segment.repeatCount; cycle++)
          add(
            actor.id,
            regionId,
            projectKey(segment, cycle, tick(segment.sourceTrim[0])),
            true,
          );
      }
  }
  return [...result.values()].sort(
    (a, b) =>
      compare(a.time, b.time) ||
      (a.actorId < b.actorId ? -1 : a.actorId > b.actorId ? 1 : 0) ||
      (a.regionId < b.regionId ? -1 : a.regionId > b.regionId ? 1 : 0),
  );
}

export function evaluateVisualTransitions(
  production: AuthoredProduction,
  frameAt: (time: Rational, side?: "at" | "before") => ResolvedFrame,
  combine: (values: readonly Verdict[]) => Verdict,
): AssertionResult[] {
  return boundaries(production).flatMap((boundary) => {
    const after = frameAt(boundary.time);
    const selected = after.actors
      .find((a) => a.id === boundary.actorId)!
      .regions.find((r) => r.regionId === boundary.regionId)!;
    const actual = boundary.occurrences.find(
      (o) =>
        selected.source?.performanceId === o.performanceId &&
        selected.source?.trackId === o.track.id &&
        selected.source?.keyId === o.key.id,
    );
    if (!actual && !boundary.boundary) return [];
    const region = production.actors
      .find((a) => a.id === boundary.actorId)!
      .visuals!.regions.find((r) => r.id === boundary.regionId)!;
    const policy: TransitionPolicy =
      actual?.key.transition ?? region.boundaryTransition;
    let samples: AssertionSample[];
    if (policy.kind === "pose-cut") {
      samples = [
        {
          time: toJson(boundary.time),
          verdict: "PASS",
          code: "AUTHORED_POSE_CUT_POLICY",
          observed: null,
        },
      ];
    } else {
      const before = frameAt(boundary.time, "before");
      samples = policy.contactIds.map((contactRef) => {
        const ref = {
          actorRef: boundary.actorId,
          regionRef: boundary.regionId,
          contactRef,
        };
        const measurement = measurePair(
          registeredContact(before, ref),
          registeredContact(after, ref),
          policy.maxDistance,
          policy.maxAngleErrorRad,
        );
        return { ...measurement, time: toJson(boundary.time) };
      });
    }
    return [
      {
        assertionId: `visual-transition/${boundary.actorId}/${boundary.regionId}/${boundary.time.num}/${boundary.time.den}`,
        verdict: combine(samples.map((s) => s.verdict)),
        coverage: {
          presentedSamples: 0,
          evaluatedSamples: policy.kind === "continuous" ? 2 : 0,
          method:
            policy.kind === "continuous"
              ? "exact-left-limit-and-event"
              : "authored-pose-cut-policy",
        },
        samples,
      },
    ];
  });
}

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"code/packages/rigging/src/paper-schema.ts","bytes":3664,"sha256":"b3bf3d8abaf6de46ff5bef184c991ee76238ab129288116302cab09748bb3442","encoding":"utf8"}
~~~~~~~~
import { z } from "zod";
import {
  IdSchema as id,
  FiniteSchema as finite,
  SafeIntegerSchema as integer,
  MatrixSchema,
  PointSchema,
  DigestSchema,
  TickSchema,
} from "./schema-primitives.js";

export const DrawingSchema = z
  .object({
    id,
    partRef: id,
    bone: id,
    assetRef: id,
    assetDigest: DigestSchema,
    width: integer.positive(),
    height: integer.positive(),
    attachment: MatrixSchema,
    contacts: z.array(
      z
        .object({
          id,
          point: PointSchema,
          throughPoint: PointSchema.optional(),
        })
        .strict(),
    ),
  })
  .strict();

export const RegionStateSchema = z
  .object({
    id,
    representation: z.enum(["articulated", "cel"]),
    parts: z
      .array(
        z
          .object({
            partRef: id,
            visible: z.boolean(),
            drawingRef: id.nullable(),
          })
          .strict(),
      )
      .min(1),
  })
  .strict();

export const PaperVisualsSchema = z
  .object({
    drawings: z.array(DrawingSchema),
    regions: z
      .array(
        z
          .object({
            id,
            partRefs: z.array(id).min(1),
            contactIds: z.array(id),
            initialStateRef: id,
            boundaryTransition: z.lazy(() => TransitionPolicySchema),
            material: z
              .object({
                kind: z.literal("paper-cutout"),
                jointStyle: z.enum([
                  "concealed-overlap",
                  "authored-edge",
                  "unspecified",
                ]),
                deformation: z.enum(["rigid", "declared-affine"]),
                maxStretchRatio: finite.min(1),
                maxShearCosine: finite.min(0).max(1),
              })
              .strict(),
            states: z.array(RegionStateSchema).min(1),
          })
          .strict(),
      )
      .min(1),
  })
  .strict();

export const TransitionPolicySchema = z.discriminatedUnion("kind", [
  z
    .object({
      kind: z.literal("continuous"),
      contactIds: z.array(id).min(1),
      maxDistance: finite.nonnegative(),
      maxAngleErrorRad: finite.nonnegative().max(Math.PI).optional(),
    })
    .strict(),
  z
    .object({ kind: z.literal("pose-cut"), reason: z.string().trim().min(1) })
    .strict(),
]);

export const VisualTrackSchema = z
  .object({
    id,
    regionRef: id,
    priority: integer,
    keys: z.array(
      z
        .object({
          id,
          tick: TickSchema,
          stateRef: id,
          transition: TransitionPolicySchema,
        })
        .strict(),
    ),
  })
  .strict();

export const PartAddressSchema = z
  .object({ actorRef: id, partRef: id })
  .strict();
export const CompositionSchema = z
  .object({
    initialOrder: z.array(PartAddressSchema).min(1),
    events: z.array(
      z
        .object({
          id,
          actorRef: id,
          performanceRef: id,
          eventRef: id,
          priority: integer,
          order: z.array(PartAddressSchema).min(1),
        })
        .strict(),
    ),
  })
  .strict();

export const RegisteredContactRefSchema = z
  .object({
    actorRef: id,
    regionRef: id,
    contactRef: id,
  })
  .strict();

export type Drawing = z.infer<typeof DrawingSchema>;
export type PaperVisuals = z.infer<typeof PaperVisualsSchema>;
export type RegionState = z.infer<typeof RegionStateSchema>;
export type VisualTrack = z.infer<typeof VisualTrackSchema>;
export type TransitionPolicy = z.infer<typeof TransitionPolicySchema>;
export type RegisteredContactRef = z.infer<typeof RegisteredContactRefSchema>;
export type PartAddress = z.infer<typeof PartAddressSchema>;

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"code/packages/rigging/src/paper.ts","bytes":16499,"sha256":"80fae233d9ae69dd31a3b60898fc4349657c8a743ed2fe07edd8750a50c86659","encoding":"utf8"}
~~~~~~~~
import { permittedVisualLeaf } from "./patch-paths.js";
import { inverse } from "./affine.js";
import { requireCondition } from "./errors.js";
import { compare, contains, tick, type Rational } from "./rational.js";
import type {
  PaperVisuals,
  Actor,
  ArtPart,
  AuthoredProduction,
  Drawing,
  PartAddress,
  Performance,
  RegionState,
  VisualTrack,
} from "./schema.js";
import { eventTime, projectKey } from "./time-map.js";

function unique(values: readonly string[], subject: string): void {
  requireCondition(
    new Set(values).size === values.length,
    "VISUAL_ID_COLLISION",
    "Visual IDs and ownership must be unique",
    subject,
  );
}
export function partAddress(address: PartAddress): string {
  return address.actorRef + "/" + address.partRef;
}

function validateOrder(
  order: readonly PartAddress[],
  production: AuthoredProduction,
): void {
  const expected = production.actors.flatMap((actor) =>
    actor.rig.parts.map((part) => actor.id + "/" + part.id),
  );
  const actual = order.map(partAddress);
  unique(actual, "scene composition");
  requireCondition(
    actual.length === expected.length &&
      expected.every((id) => actual.includes(id)),
    "SCENE_ORDER_INCOMPLETE",
    "Scene order must enumerate every actor part exactly once, including hidden parts",
  );
}

export function validatePaper(production: AuthoredProduction): void {
  for (const actor of production.actors) {
    validateVisualActor(actor);
  }
  const visualGrants = production.evaluationContract.visualPatchAuthority ?? [];
  unique(
    [...production.evaluationContract.patchAuthority, ...visualGrants].map(
      (g) => g.path,
    ),
    "patch grants",
  );
  for (const grant of visualGrants) {
    validateVisualGrant(production, grant);
  }
  if (production.composition) {
    validateOrder(production.composition.initialOrder, production);
    unique(
      production.composition.events.map((e) => e.id),
      "composition events",
    );
    const writes = new Set<string>();
    for (const event of production.composition.events) {
      validateOrder(event.order, production);
      const performance = production.actors
        .find((a) => a.id === event.actorRef)
        ?.performances.find((p) => p.id === event.performanceRef);
      requireCondition(
        performance,
        "COMPOSITION_EVENT_MISSING",
        "Composition performance missing",
        event.id,
      );
      const time = eventTime(performance, event.eventRef);
      const key = `${time.num}/${time.den}/${event.priority}`;
      requireCondition(
        !writes.has(key),
        "COMPOSITION_WRITE_COLLISION",
        "Same-time scene order writes need explicit precedence",
        event.id,
      );
      writes.add(key);
    }
  }
}

export interface SelectedRegion {
  regionId: string;
  state: RegionState;
  source: { performanceId: string; trackId: string; keyId: string } | null;
}

export function selectVisuals(
  actor: Actor,
  active: readonly {
    performance: Performance;
    source: Rational;
    sourceSide: "at" | "before";
  }[],
  side: "at" | "before",
): {
  parts: ArtPart[];
  regions: SelectedRegion[];
  drawings: Map<string, Drawing>;
} {
  const parts = actor.rig.parts.map((p) => ({ ...p }));
  const drawings = new Map<string, Drawing>();
  const regions = (actor.visuals?.regions ?? []).map((region) => {
    let stateRef = region.initialStateRef;
    let source: SelectedRegion["source"] = null;
    const layers = active
      .flatMap(({ performance, source: time, sourceSide }) =>
        (performance.visualTracks ?? [])
          .filter((track) => track.regionRef === region.id)
          .map((track) => ({ performance, track, time, sourceSide })),
      )
      .sort((a, b) => a.track.priority - b.track.priority);
    for (const { performance, track, time, sourceSide } of layers) {
      const key = [...track.keys]
        .reverse()
        .find((k) =>
          (sourceSide ?? side) === "before"
            ? compare(tick(k.tick), time) < 0
            : compare(tick(k.tick), time) <= 0,
        );
      if (key) {
        stateRef = key.stateRef;
        source = {
          performanceId: performance.id,
          trackId: track.id,
          keyId: key.id,
        };
      }
    }
    const state = region.states.find((s) => s.id === stateRef)!;
    for (const binding of state.parts) {
      const index = parts.findIndex((p) => p.id === binding.partRef);
      parts[index] = { ...parts[index], visible: binding.visible };
      if (binding.drawingRef !== null) {
        const drawing = actor.visuals!.drawings.find(
          (d) => d.id === binding.drawingRef,
        )!;
        const { bone, attachment, assetRef, assetDigest, width, height } =
          drawing;
        parts[index] = {
          ...parts[index],
          kind: "rigid-raster",
          bone,
          attachment,
          assetRef,
          assetDigest,
          width,
          height,
        };
        if (binding.visible) drawings.set(binding.partRef, drawing);
      }
    }
    return { regionId: region.id, state, source };
  });
  return { parts, regions, drawings };
}

export function resolveComposition(
  production: AuthoredProduction,
  time: Rational,
  side: "at" | "before",
): PartAddress[] {
  let order =
    production.composition?.initialOrder ??
    production.actors.flatMap((actor) =>
      [...actor.rig.parts]
        .sort((a, b) => a.drawOrder - b.drawOrder)
        .map((part) => ({ actorRef: actor.id, partRef: part.id })),
    );
  const changes = (production.composition?.events ?? [])
    .map((event) => {
      const performance = production.actors
        .find((a) => a.id === event.actorRef)!
        .performances.find((p) => p.id === event.performanceRef)!;
      return { event, time: eventTime(performance, event.eventRef) };
    })
    .filter((change) =>
      side === "before"
        ? compare(change.time, time) < 0
        : compare(change.time, time) <= 0,
    )
    .sort(
      (a, b) => compare(a.time, b.time) || a.event.priority - b.event.priority,
    );
  for (const change of changes) order = change.event.order;
  return order.map((address) => ({ ...address }));
}

export interface VisualOccurrence {
  actorId: string;
  performanceId: string;
  track: VisualTrack;
  key: VisualTrack["keys"][number];
  segmentId: string;
  cycle: number;
  time: Rational;
}
export function visualOccurrences(
  production: AuthoredProduction,
): VisualOccurrence[] {
  const result: VisualOccurrence[] = [];
  const tracks = production.actors.flatMap((actor) =>
    actor.performances.flatMap((performance) =>
      (performance.visualTracks ?? []).map((track) => ({
        actor,
        performance,
        track,
      })),
    ),
  );
  for (const { actor, performance, track } of tracks)
    for (const key of track.keys)
      for (const segment of performance.segments) {
        if (
          segment.kind !== "play" ||
          !contains(segment.sourceTrim, tick(key.tick))
        )
          continue;
        for (let cycle = 0; cycle < segment.repeatCount; cycle++) {
          requireCondition(
            result.length < 100000,
            "VISUAL_EVENT_BUDGET",
            "Visual event expansion exceeds explicit budget",
          );
          result.push({
            actorId: actor.id,
            performanceId: performance.id,
            track,
            key,
            segmentId: segment.id,
            cycle,
            time: projectKey(segment, cycle, tick(key.tick)),
          });
        }
      }
  return result;
}

function validateDrawing(actor: Actor, drawing: Drawing): void {
  const part = actor.rig.parts.find((p) => p.id === drawing.partRef);
  requireCondition(
    part?.kind === "rigid-raster" &&
      actor.rig.bones.some((b) => b.id === drawing.bone),
    "DRAWING_BINDING_INVALID",
    "A drawing binds an existing raster part and bone",
    drawing.id,
  );
  inverse(drawing.attachment);
  const [a, b, c, d] = drawing.attachment;
  requireCondition(
    actor.mirrorPermission || a * d - b * c > 0,
    "MIRROR_NOT_AUTHORIZED",
    "Drawing reflection requires permission",
    drawing.id,
  );
  unique(
    drawing.contacts.map((c) => c.id),
    drawing.id + " contacts",
  );
  for (const contact of drawing.contacts) {
    requireCondition(
      contact.point[0] >= 0 &&
        contact.point[1] >= 0 &&
        contact.point[0] < drawing.width &&
        contact.point[1] < drawing.height,
      "DRAWING_CONTACT_OUTSIDE",
      "Registered contact must address the image canvas",
      contact.id,
    );
    requireCondition(
      !contact.throughPoint ||
        contact.throughPoint.some((v, i) => v !== contact.point[i]),
      "CONTACT_DIRECTION_UNDEFINED",
      "Contact orientation needs a distinct through point",
      contact.id,
    );
  }
}

function validateState(
  region: PaperVisuals["regions"][number],
  visuals: PaperVisuals,
  state: RegionState,
): void {
  unique(
    state.parts.map((p) => p.partRef),
    state.id + " membership",
  );
  requireCondition(
    state.parts.length === region.partRefs.length &&
      state.parts.every((p) => region.partRefs.includes(p.partRef)),
    "REGION_STATE_INCOMPLETE",
    "A state assigns every region member atomically",
    state.id,
  );
  const contacts: string[] = [];
  const registered: string[] = [];
  for (const binding of state.parts) {
    const drawing =
      binding.drawingRef === null
        ? undefined
        : visuals.drawings.find((d) => d.id === binding.drawingRef);
    requireCondition(
      binding.drawingRef === null || drawing?.partRef === binding.partRef,
      "DRAWING_MISSING",
      "Drawing must exist and belong to the selected part",
      state.id,
    );
    if (drawing) registered.push(...drawing.contacts.map((c) => c.id));
    if (binding.visible && drawing)
      contacts.push(...drawing.contacts.map((c) => c.id));
  }
  unique(contacts, state.id + " painted contacts");
  requireCondition(
    registered.every((id) => region.contactIds.includes(id)) &&
      region.contactIds.every((id) => registered.includes(id)),
    "REGION_CONTACT_OWNERSHIP",
    "Each semantic contact has a registered owner; visible owners cannot duplicate",
    state.id,
  );
  if (state.representation === "cel") {
    const visible = state.parts.filter((p) => p.visible);
    requireCondition(
      visible.length === 1 && visible[0].drawingRef !== null,
      "CEL_REGION_INVALID",
      "A cel state displays one registered drawing",
      state.id,
    );
  }
}

function validateRegion(
  actor: Actor,
  visuals: PaperVisuals,
  region: PaperVisuals["regions"][number],
): void {
  unique(region.contactIds, region.id + " contacts");
  if (region.boundaryTransition.kind === "continuous") {
    unique(
      region.boundaryTransition.contactIds,
      region.id + " boundary contacts",
    );
    requireCondition(
      region.boundaryTransition.contactIds.every((id) =>
        region.contactIds.includes(id),
      ),
      "TRANSITION_CONTACT_MISSING",
      "Boundary continuity needs registered region contacts",
      region.id,
    );
  }
  unique(
    region.states.map((s) => s.id),
    region.id + " states",
  );
  requireCondition(
    region.partRefs.every((id) => actor.rig.parts.some((p) => p.id === id)),
    "REGION_PART_MISSING",
    "Region member must exist",
    region.id,
  );
  requireCondition(
    region.states.some((s) => s.id === region.initialStateRef),
    "VISUAL_STATE_MISSING",
    "Initial state absent",
    region.id,
  );
  requireCondition(
    region.partRefs.every(
      (id) => actor.rig.parts.find((p) => p.id === id)!.kind !== "lbs-mesh",
    ),
    "PAPER_MATERIAL_INVALID",
    "Paper affine contracts require parts with one bone transform",
    region.id,
  );
  if (region.material.deformation === "rigid")
    requireCondition(
      region.material.maxStretchRatio === 1 &&
        region.material.maxShearCosine === 0 &&
        region.partRefs.every(
          (id) => actor.rig.parts.find((p) => p.id === id)!.kind !== "lbs-mesh",
        ),
      "PAPER_MATERIAL_INVALID",
      "Rigid paper has no authored stretch or shear allowance",
      region.id,
    );
  for (const state of region.states) {
    validateState(region, visuals, state);
  }
}

function validateVisualTrack(visuals: PaperVisuals, track: VisualTrack): void {
  const region = visuals.regions.find((r) => r.id === track.regionRef);
  requireCondition(
    region,
    "VISUAL_REGION_MISSING",
    "Track region absent",
    track.id,
  );
  unique(
    track.keys.map((k) => k.id),
    track.id + " keys",
  );
  for (let i = 0; i < track.keys.length; i++) {
    const key = track.keys[i];
    requireCondition(
      i === 0 || compare(tick(track.keys[i - 1].tick), tick(key.tick)) < 0,
      "VISUAL_KEY_ORDER",
      "Keys must have strictly increasing exact times",
      track.id,
    );
    requireCondition(
      region.states.some((s) => s.id === key.stateRef),
      "VISUAL_STATE_MISSING",
      "Key state absent",
      key.id,
    );
    if (key.transition.kind === "continuous") {
      unique(key.transition.contactIds, key.id + " transition contacts");
      requireCondition(
        key.transition.contactIds.every((id) => region.contactIds.includes(id)),
        "TRANSITION_CONTACT_MISSING",
        "Continuity must use registered region contacts",
        key.id,
      );
    }
  }
}

function validateWriterPair(p: Performance, q: Performance): void {
  if (
    compare(tick(p.interval[0]), tick(q.interval[1])) >= 0 ||
    compare(tick(q.interval[0]), tick(p.interval[1])) >= 0
  )
    return;
  for (const a of p.visualTracks ?? [])
    for (const b of q.visualTracks ?? []) {
      if (a === b || a.keys.length === 0 || b.keys.length === 0) continue;
      requireCondition(
        a.regionRef !== b.regionRef || a.priority !== b.priority,
        "VISUAL_PRIORITY_COLLISION",
        "Overlapping region writers need distinct explicit priorities",
        a.id,
      );
    }
}

function validateVisualActor(actor: Actor): void {
  const visuals = actor.visuals;
  const tracks = actor.performances.flatMap((p) => p.visualTracks ?? []);
  requireCondition(
    visuals || tracks.length === 0,
    "VISUAL_REGIONS_MISSING",
    "Visual tracks require declared regions",
    actor.id,
  );
  if (!visuals) return;
  unique(
    visuals.drawings.map((d) => d.id),
    actor.id + " drawings",
  );
  unique(
    visuals.regions.map((r) => r.id),
    actor.id + " regions",
  );
  unique(
    visuals.regions.flatMap((r) => r.partRefs),
    actor.id + " region ownership",
  );
  for (const drawing of visuals.drawings) {
    validateDrawing(actor, drawing);
  }
  for (const region of visuals.regions) {
    validateRegion(actor, visuals, region);
  }
  for (const performance of actor.performances) {
    unique(
      (performance.visualTracks ?? []).map((t) => t.id),
      performance.id + " visual tracks",
    );
    for (const track of performance.visualTracks ?? []) {
      validateVisualTrack(visuals, track);
    }
  }
  for (let i = 0; i < actor.performances.length; i++) {
    const p = actor.performances[i];
    for (let j = i; j < actor.performances.length; j++) {
      validateWriterPair(p, actor.performances[j]);
    }
  }
}

function validateVisualGrant(
  production: AuthoredProduction,
  grant: NonNullable<
    AuthoredProduction["evaluationContract"]["visualPatchAuthority"]
  >[number],
): void {
  requireCondition(
    permittedVisualLeaf(grant.path),
    "PROTECTED_SUCCESS_CONDITION",
    "Visual grant can only choose a registered state",
    grant.path,
  );
  const pieces = grant.path.split("/");
  const actor = production.actors[Number(pieces[2])];
  const track =
    actor?.performances[Number(pieces[4])]?.visualTracks?.[Number(pieces[6])];
  const key = track?.keys[Number(pieces[8])];
  const region = actor?.visuals?.regions.find((r) => r.id === track?.regionRef);
  requireCondition(
    key && region,
    "PATCH_PATH_INVALID",
    "Visual grant must address an existing state choice",
    grant.path,
  );
  unique(grant.allowedStateRefs, grant.path);
  requireCondition(
    grant.allowedStateRefs.includes(grant.expected) &&
      grant.allowedStateRefs.includes(key.stateRef) &&
      grant.allowedStateRefs.every((id) =>
        region.states.some((s) => s.id === id),
      ),
    "PATCH_RANGE_REFUSED",
    "Visual choices must belong to this region and immutable allowlist",
    grant.path,
  );
}

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"code/packages/rigging/src/patch-paths.ts","bytes":612,"sha256":"e507859e2d4469a820110df2862b1a639b1b7cd8901962f4feff66de0b748348","encoding":"utf8"}
~~~~~~~~
/** Semantic targets, scope definitions, rig registration and contract are never patch leaves. */
export function permittedLeaf(path: string): boolean {
  return (
    /^\/actors\/(0|[1-9][0-9]*)\/performances\/(0|[1-9][0-9]*)\/tracks\/(0|[1-9][0-9]*)\/keys\/(0|[1-9][0-9]*)\/(tick|value\/[01])$/.test(
      path,
    ) || /^\/actors\/(0|[1-9][0-9]*)\/actorToScene\/[0-5]$/.test(path)
  );
}

export function permittedVisualLeaf(path: string): boolean {
  return /^\/actors\/(0|[1-9][0-9]*)\/performances\/(0|[1-9][0-9]*)\/visualTracks\/(0|[1-9][0-9]*)\/keys\/(0|[1-9][0-9]*)\/stateRef$/.test(
    path,
  );
}

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"code/packages/rigging/src/patch.ts","bytes":3442,"sha256":"173fcc3c8dd60a8075e3758551f4252636b0db18ef42ab0451e7a28c04489d6d","encoding":"utf8"}
~~~~~~~~
import { z } from "zod";

import { admitProduction } from "./admit.js";
import { requireCondition } from "./errors.js";
import type { AuthoredProduction } from "./schema.js";

export const CandidatePatchSchema = z
  .object({
    expectedRevision: z.number().int().safe().positive(),
    operation: z.literal("replace"),
    path: z.string().max(2048),
    expected: z.union([z.number().finite(), z.string()]),
    value: z.union([z.number().finite(), z.string()]),
  })
  .strict();
export type CandidatePatch = z.infer<typeof CandidatePatchSchema>;

import { permittedLeaf, permittedVisualLeaf } from "./patch-paths.js";
export { permittedLeaf, permittedVisualLeaf } from "./patch-paths.js";

export function applyCandidatePatch(
  input: unknown,
  untrustedPatch: unknown,
): AuthoredProduction {
  const parsed = CandidatePatchSchema.safeParse(untrustedPatch);
  requireCondition(
    parsed.success,
    "PATCH_INVALID",
    "Patch must match the strict candidate patch contract",
  );
  const patch = parsed.data;
  const original = admitProduction(input);
  requireCondition(
    original.revision === patch.expectedRevision,
    "STALE_EXPECTED_PARENT",
    "Candidate parent revision changed",
  );
  requireCondition(
    patch.operation === "replace" &&
      (permittedLeaf(patch.path) || permittedVisualLeaf(patch.path)),
    "PROTECTED_SUCCESS_CONDITION",
    "Only declared pose, timing or catalog state choices can be changed",
    patch.path,
  );
  const grant = [
    ...original.evaluationContract.patchAuthority,
    ...(original.evaluationContract.visualPatchAuthority ?? []),
  ].find(
    (item) => item.operation === patch.operation && item.path === patch.path,
  );
  requireCondition(
    grant,
    "REFUSED_NOT_IN_LEAF_ALLOWLIST",
    "No permission for this exact leaf",
    patch.path,
  );
  requireCondition(
    "range" in grant
      ? typeof patch.value === "number" &&
          permittedLeaf(patch.path) &&
          grant.range[0] <= patch.value &&
          patch.value <= grant.range[1]
      : typeof patch.value === "string" &&
          permittedVisualLeaf(patch.path) &&
          grant.allowedStateRefs.includes(patch.value),
    "PATCH_RANGE_REFUSED",
    "Proposed value exceeds the immutable range",
    patch.path,
  );
  requireCondition(
    grant.expected === patch.expected,
    "STALE_EXPECTED_VALUE",
    "Proposal does not match its grant's expected value",
    patch.path,
  );
  const candidate = structuredClone(input) as AuthoredProduction;
  const pieces = patch.path.slice(1).split("/");
  let cursor: unknown = candidate;
  for (const piece of pieces.slice(0, -1)) {
    requireCondition(
      cursor !== null &&
        typeof cursor === "object" &&
        Object.hasOwn(cursor, piece),
      "PATCH_PATH_INVALID",
      "Path does not address an existing leaf",
      patch.path,
    );
    cursor = (cursor as Record<string, unknown>)[piece];
  }
  const leaf = pieces[pieces.length - 1];
  requireCondition(
    cursor !== null &&
      typeof cursor === "object" &&
      Object.hasOwn(cursor, leaf),
    "PATCH_PATH_INVALID",
    "Leaf does not exist",
    patch.path,
  );
  const record = cursor as Record<string, unknown>;
  requireCondition(
    record[leaf] === patch.expected,
    "STALE_EXPECTED_VALUE",
    "Parent value changed",
    patch.path,
  );
  record[leaf] = patch.value;
  candidate.revision += 1;
  admitProduction(candidate);
  return candidate;
}

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"code/packages/rigging/src/rational.ts","bytes":4486,"sha256":"606eabed7547e6865c9a28015549a779f96f77aaf95a680dc79a0dac3b42f3b9","encoding":"utf8"}
~~~~~~~~
import { requireCondition } from "./errors.js";

export interface Rational {
  readonly num: bigint;
  readonly den: bigint;
}
export interface RationalJson {
  readonly num: string;
  readonly den: string;
}
export type Tick = number | string;

function gcd(a: bigint, b: bigint): bigint {
  a = a < 0n ? -a : a;
  while (b !== 0n) [a, b] = [b, a % b];
  return a;
}

export function rational(num: bigint, den = 1n): Rational {
  requireCondition(den > 0n, "TIME_INVALID", "Denominator must be positive");
  const divisor = gcd(num, den);
  return { num: num / divisor, den: den / divisor };
}

export function tick(value: Tick): Rational {
  requireCondition(
    typeof value === "string"
      ? /^-?(0|[1-9][0-9]*)$/.test(value) && value.length <= 4096
      : Number.isSafeInteger(value),
    "TIME_INVALID",
    "Use a safe integer or an exact decimal integer string",
  );
  return rational(BigInt(value));
}

export function fromJson(value: RationalJson): Rational {
  return rational(tick(value.num).num, tick(value.den).num);
}

export function toJson(value: Rational): RationalJson {
  return { num: value.num.toString(), den: value.den.toString() };
}

export const add = (a: Rational, b: Rational): Rational =>
  rational(a.num * b.den + b.num * a.den, a.den * b.den);
export const subtract = (a: Rational, b: Rational): Rational =>
  rational(a.num * b.den - b.num * a.den, a.den * b.den);
export const multiply = (a: Rational, b: Rational): Rational =>
  rational(a.num * b.num, a.den * b.den);
export function divide(a: Rational, b: Rational): Rational {
  requireCondition(b.num !== 0n, "TIME_INVALID", "Division by zero");
  return rational(
    a.num * b.den * (b.num < 0n ? -1n : 1n),
    a.den * (b.num < 0n ? -b.num : b.num),
  );
}
export function compare(a: Rational, b: Rational): -1 | 0 | 1 {
  const delta = a.num * b.den - b.num * a.den;
  return delta < 0n ? -1 : delta > 0n ? 1 : 0;
}
export function floor(a: Rational): bigint {
  const whole = a.num / a.den;
  return a.num < 0n && a.num % a.den !== 0n ? whole - 1n : whole;
}
export function contains(
  interval: readonly [Tick, Tick],
  value: Rational,
): boolean {
  return (
    compare(value, tick(interval[0])) >= 0 &&
    compare(value, tick(interval[1])) < 0
  );
}

/** Correctly round the exact quotient once; never cast its operands to Number. */
export function binary64(value: Rational): number {
  if (value.num === 0n) return 0;
  const negative = value.num < 0n;
  const numerator = negative ? -value.num : value.num;
  let exponent = numerator.toString(2).length - value.den.toString(2).length;
  const belowPower =
    exponent >= 0
      ? numerator < value.den << BigInt(exponent)
      : numerator << BigInt(-exponent) < value.den;
  if (belowPower) exponent -= 1;
  requireCondition(
    exponent <= 1023 && exponent >= -1075,
    "NUMERIC_RANGE_REFUSED",
    "Exact fraction is outside the finite nonzero binary64 domain",
  );
  const unitExponent = Math.max(exponent - 52, -1074);
  const scaledNumerator =
    unitExponent < 0 ? numerator << BigInt(-unitExponent) : numerator;
  const scaledDenominator =
    unitExponent > 0 ? value.den << BigInt(unitExponent) : value.den;
  let significand = scaledNumerator / scaledDenominator;
  const remainderTwice = (scaledNumerator % scaledDenominator) * 2n;
  if (
    remainderTwice > scaledDenominator ||
    (remainderTwice === scaledDenominator && significand % 2n !== 0n)
  )
    significand += 1n;
  const result = Number(significand) * 2 ** unitExponent;
  requireCondition(
    Number.isFinite(result) && result !== 0,
    "NUMERIC_RANGE_REFUSED",
    "Conversion overflows or loses a nonzero exact fraction to zero",
  );
  return negative ? -result : result;
}

export function normalizeTime(query: Rational, start: Tick, end: Tick): number {
  return binary64(
    divide(subtract(query, tick(start)), subtract(tick(end), tick(start))),
  );
}

export function frameTime(
  index: number,
  ticksPerSecond: number,
  fps: RationalJson,
  origin: Tick = 0,
  offset: RationalJson = { num: "0", den: "1" },
): Rational {
  requireCondition(
    Number.isSafeInteger(index) && index >= 0,
    "FRAME_INVALID",
    "Frame index must be a nonnegative safe integer",
  );
  const rate = fromJson(fps);
  requireCondition(rate.num > 0n, "FPS_INVALID", "Frame rate must be positive");
  return add(
    add(
      tick(origin),
      divide(multiply(tick(index), tick(ticksPerSecond)), rate),
    ),
    fromJson(offset),
  );
}

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"code/packages/rigging/src/render.ts","bytes":3663,"sha256":"09a047cd941121f7b776962e145c21b99763bf02d5888da1d4471134fc3434ca","encoding":"utf8"}
~~~~~~~~
import type { Point } from "./affine.js";
import { requireCondition } from "./errors.js";
import type { ResolvedFrame, ResolvedPart } from "./resolve.js";

export interface RasterBinding {
  readonly digest: string;
  readonly dataUrl: string;
}
export interface RenderOptions {
  readonly rasterAssets?: ReadonlyMap<string, RasterBinding>;
  readonly background?: string;
  readonly showAnchors?: boolean;
}

function escape(value: string): string {
  return value
    .replaceAll("&", "&amp;")
    .replaceAll('"', "&quot;")
    .replaceAll("<", "&lt;")
    .replaceAll(">", "&gt;");
}
const coordinates = (polygon: readonly Point[]): string =>
  polygon.map((point) => point.join(",")).join(" ");

/** No rig math here: the renderer consumes the evaluator's exact resolved artifact. */
export function renderResolvedSvg(
  frame: ResolvedFrame,
  options: RenderOptions = {},
): string {
  const { width, height } = frame.delivery;
  const output = [
    '<svg xmlns="http://www.w3.org/2000/svg" width="' +
      width +
      '" height="' +
      height +
      '" viewBox="0 0 ' +
      width +
      " " +
      height +
      '" overflow="hidden">',
    "<title>" + escape(frame.source.id) + "</title>",
  ];
  if (options.background) {
    requireCondition(
      /^#[0-9a-fA-F]{6}([0-9a-fA-F]{2})?$/.test(options.background),
      "COLOR_INVALID",
      "Background must be a hex color",
    );
    output.push(
      '<rect width="100%" height="100%" fill="' + options.background + '"/>',
    );
  }
  for (const address of frame.drawList) {
    const actor = frame.actors.find((item) => item.id === address.actorRef);
    const part = actor?.parts.find((item) => item.id === address.partRef);
    requireCondition(
      actor && part,
      "RESOLVED_DRAW_LIST_INVALID",
      "Scene draw list references absent art",
    );
    if (!part.visible) continue;
    output.push(
      '<g data-actor="' +
        escape(actor.id) +
        '" data-part="' +
        escape(part.id) +
        '">',
    );
    output.push(...renderPart(part, options));
    output.push("</g>");
  }
  if (options.showAnchors)
    for (const actor of frame.actors) {
      for (const [id, point] of Object.entries(actor.anchors)) {
        output.push(
          '<circle data-anchor="' +
            escape(id) +
            '" cx="' +
            point[0] +
            '" cy="' +
            point[1] +
            '" r="1.5" fill="#ff00ff"/>',
        );
      }
    }
  output.push("</svg>");
  return output.join("\n");
}

function renderPart(part: ResolvedPart, options: RenderOptions): string[] {
  const output: string[] = [];
  if (part.kind === "rigid-raster") {
    const binding = options.rasterAssets?.get(part.assetRef!);
    requireCondition(
      binding && binding.digest === part.assetDigest,
      "RASTER_ASSET_MISSING_OR_STALE",
      "Renderer needs a verified asset binding",
      part.assetRef,
    );
    requireCondition(
      /^data:image\/(png|jpeg|webp);base64,[A-Za-z0-9+/=]+$/.test(
        binding.dataUrl,
      ),
      "RASTER_ASSET_UNSAFE",
      "Raster bindings must be inline supported image bytes",
      part.assetRef,
    );
    output.push(
      '<image width="' +
        part.width +
        '" height="' +
        part.height +
        '" transform="matrix(' +
        part.attachmentToDelivery!.join(" ") +
        ')" href="' +
        binding.dataUrl +
        '"/>',
    );
  } else {
    for (const polygon of part.polygons) {
      output.push(
        '<polygon points="' +
          coordinates(polygon) +
          '" fill="' +
          escape(part.fill) +
          '"/>',
      );
    }
  }
  return output;
}

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"code/packages/rigging/src/resolve.ts","bytes":17659,"sha256":"b92fb485b6b571aaacbbb84676a3db44feba8b16c16ea3b79e792e060934d657","encoding":"utf8"}
~~~~~~~~
import { admitProduction, boneOrder } from "./admit.js";
import {
  bounds,
  compose,
  finite,
  IDENTITY,
  inverse,
  localTransform,
  REST_DELTA,
  transform,
  type Box,
  type Matrix,
  type Point,
  type PoseDelta,
} from "./affine.js";
import {
  applyLayer,
  poseFromChannels,
  sampleTrack,
  wrapAngle,
} from "./channels.js";
import { requireCondition } from "./errors.js";
import { toJson, type Rational, type RationalJson } from "./rational.js";
import type {
  Actor,
  ArtPart,
  AuthoredProduction,
  Performance,
  RigDefinition,
  Track,
} from "./schema.js";
import { mapTime } from "./time-map.js";
import {
  selectVisuals,
  resolveComposition,
  type SelectedRegion,
} from "./paper.js";

export interface ResolvedPart {
  readonly id: string;
  readonly role: string;
  readonly drawOrder: number;
  readonly visible: boolean;
  readonly fill: string;
  readonly kind: ArtPart["kind"];
  readonly polygons: readonly (readonly Point[])[];
  readonly preViewportBounds: Box | null;
  readonly attachmentToDelivery?: Matrix;
  readonly assetRef?: string;
  readonly assetDigest?: string;
  readonly width?: number;
  readonly height?: number;
  readonly paintQualification: "UNKNOWN";
}
export interface ResolvedRegisteredContact {
  readonly id: string;
  readonly regionId: string;
  readonly partId: string;
  readonly drawingId: string;
  readonly assetDigest: string;
  readonly point: Point;
  readonly throughPoint?: Point;
  readonly visible: boolean;
}
export interface ResolvedActor {
  readonly id: string;
  readonly morphology: string;
  readonly facing: string;
  readonly boneMatrices: Readonly<Record<string, Matrix>>;
  readonly anchors: Readonly<Record<string, Point>>;
  readonly parts: readonly ResolvedPart[];
  readonly regions: readonly SelectedRegion[];
  readonly registeredContacts: readonly ResolvedRegisteredContact[];
  readonly diagnostics: readonly { code: string; subject: string }[];
}
export interface ResolvedFrame {
  readonly schemaVersion: "ducktyper-resolved-frame/1";
  readonly profile: "DT-2D-1";
  readonly source: {
    id: string;
    revision: number;
    tenantId: string;
    projectId: string;
  };
  readonly delivery: { id: string; width: number; height: number };
  readonly time: RationalJson;
  readonly actors: readonly ResolvedActor[];
  readonly drawList: readonly { actorRef: string; partRef: string }[];
  readonly side: "at" | "before";
  readonly targets: readonly {
    id: string;
    point: Point;
    segment?: readonly [Point, Point];
  }[];
}

function worlds(
  rig: RigDefinition,
  order: readonly string[],
  poses: ReadonlyMap<string, PoseDelta>,
): Map<string, Matrix> {
  const result = new Map<string, Matrix>();
  for (const id of order) {
    const bone = rig.bones.find((item) => item.id === id)!;
    const local = localTransform(bone.bind, poses.get(id) ?? REST_DELTA);
    const world =
      bone.parent === null ? local : compose(result.get(bone.parent)!, local);
    inverse(world);
    result.set(id, world);
  }
  return result;
}

interface Layer {
  track: Track;
  source: Rational;
  side: "at" | "before";
}
function samplePoses(
  actor: Actor,
  active: readonly {
    performance: Performance;
    source: Rational;
    sourceSide: "at" | "before";
  }[],
  side: "at" | "before",
): Map<string, PoseDelta> {
  const layers: Layer[] = active.flatMap(
    ({ performance, source, sourceSide }) =>
      performance.tracks
        .filter((track) => track.keys.length > 0)
        .map((track) => ({ track, source, side: sourceSide ?? side })),
  );
  layers.sort((a, b) => a.track.priority - b.track.priority);
  const writes = new Set<string>();
  const channels = new Map<string, Record<string, number[]>>();
  for (const { track, source, side: sourceSide } of layers) {
    const key = [track.bone, track.channel, track.priority].join("/");
    requireCondition(
      !writes.has(key),
      "CHANNEL_PRIORITY_COLLISION",
      "Active layers cannot have equal priorities on the same channel",
      track.id,
    );
    writes.add(key);
    const value = sampleTrack(track, actor.rig, source, sourceSide)!;
    const current = channels.get(track.bone) ?? {};
    const initial =
      track.channel === "scaleRatio"
        ? [1, 1]
        : track.channel === "rotationDelta"
          ? [0]
          : [0, 0];
    current[track.channel] = applyLayer(
      current[track.channel] ?? initial,
      value,
      track,
      actor.rig,
    );
    channels.set(track.bone, current);
  }
  return new Map(
    [...channels].map(([id, values]) => [id, poseFromChannels(values)]),
  );
}

function assertSimilarity(frame: Matrix, subject: string): void {
  const first = Math.hypot(frame[0], frame[1]);
  const second = Math.hypot(frame[2], frame[3]);
  const dot = frame[0] * frame[2] + frame[1] * frame[3];
  requireCondition(
    first > 0 &&
      Math.abs(first - second) <= 1e-12 * Math.max(first, second) &&
      Math.abs(dot) <= 1e-12 * first * second,
    "IK_FRAME_UNSUPPORTED",
    "planar2R requires a similarity-transform solver frame",
    subject,
  );
}

function solveConstraints(
  actor: Actor,
  active: readonly { performance: Performance; source: Rational }[],
  poses: Map<string, PoseDelta>,
  order: readonly string[],
  targets: AuthoredProduction["targets"],
): {
  matrices: Map<string, Matrix>;
  diagnostics: { code: string; subject: string }[];
} {
  let matrices = worlds(actor.rig, order, poses);
  const diagnostics: { code: string; subject: string }[] = [];
  const constraints = active
    .flatMap(({ performance }) => performance.constraints)
    .sort((a, b) => a.order - b.order);
  const orders = new Set<number>();
  const writes = new Set<string>();
  for (const constraint of constraints) {
    requireCondition(
      !orders.has(constraint.order),
      "CONSTRAINT_ORDER_COLLISION",
      "Active constraint order collision",
      constraint.id,
    );
    orders.add(constraint.order);
    requireCondition(
      !writes.has(constraint.upperBone) && !writes.has(constraint.lowerBone),
      "CONSTRAINT_WRITE_COLLISION",
      "Coupled independent writes require a separate solver profile",
      constraint.id,
    );
    writes.add(constraint.upperBone);
    writes.add(constraint.lowerBone);
    const upper = actor.rig.bones.find(
      (bone) => bone.id === constraint.upperBone,
    )!;
    const lower = actor.rig.bones.find(
      (bone) => bone.id === constraint.lowerBone,
    )!;
    const upperPose = poses.get(upper.id) ?? REST_DELTA;
    const lowerPose = poses.get(lower.id) ?? REST_DELTA;
    requireCondition(
      [
        ...upper.bind.scale,
        ...lower.bind.scale,
        ...upperPose.scale,
        ...lowerPose.scale,
      ].every((value) => value === 1) &&
        upper.bind.reflection === "none" &&
        lower.bind.reflection === "none",
      "IK_LINK_TRANSFORM_UNSUPPORTED",
      "planar2R has unit-scale unreflected links",
      constraint.id,
    );
    const [l1, l2] = constraint.lengths;
    requireCondition(
      lower.bind.translation[0] + lowerPose.translation[0] === l1 &&
        lower.bind.translation[1] + lowerPose.translation[1] === 0,
      "IK_LINK_GEOMETRY_INVALID",
      "Lower joint must lie at first link length on +x",
      constraint.id,
    );
    const parent =
      upper.parent === null ? IDENTITY : matrices.get(upper.parent)!;
    const frame = compose(
      actor.actorToScene,
      compose(parent, [
        1,
        0,
        0,
        1,
        upper.bind.translation[0] + upperPose.translation[0],
        upper.bind.translation[1] + upperPose.translation[1],
      ]),
    );
    assertSimilarity(frame, constraint.id);
    const target = targets.find((item) => item.id === constraint.targetRef)!;
    let [x, y] = transform(inverse(frame), target.point);
    let distance = Math.hypot(x, y);
    requireCondition(
      distance !== 0,
      "IK_DIRECTION_UNDERDETERMINED",
      "Zero distance needs a separately authored fold direction",
      constraint.id,
    );
    const low = Math.abs(l1 - l2);
    const high = l1 + l2;
    if (distance < low || distance > high) {
      requireCondition(
        constraint.reachPolicy === "clampToReachKeepDirection",
        "IK_UNREACHABLE",
        "Target is outside the reachable annulus",
        constraint.id,
      );
      const clamped = Math.max(low, Math.min(high, distance));
      x *= clamped / distance;
      y *= clamped / distance;
      distance = clamped;
      diagnostics.push({ code: "IK_REACH_CLAMPED", subject: constraint.id });
    }
    const cosine = finite(
      (distance * distance - l1 * l1 - l2 * l2) / (2 * l1 * l2),
    );
    requireCondition(
      cosine >= -1 - 1e-12 && cosine <= 1 + 1e-12,
      "IK_NUMERIC_RANGE",
      "Cosine outside roundoff-only tolerance",
      constraint.id,
    );
    const theta2 =
      constraint.bendSign * Math.acos(Math.max(-1, Math.min(1, cosine)));
    const theta1 =
      Math.atan2(y, x) -
      Math.atan2(l2 * Math.sin(theta2), l1 + l2 * Math.cos(theta2));
    const angles = [theta1, theta2].map(
      (value, i) =>
        constraint.windingReferenceRad[i] +
        wrapAngle(value - constraint.windingReferenceRad[i]),
    );
    if (constraint.jointLimits) {
      requireCondition(
        angles.every(
          (value, i) =>
            value >= constraint.jointLimits![i][0] &&
            value <= constraint.jointLimits![i][1],
        ),
        "IK_JOINT_LIMIT",
        "Chosen bend branch violates an authored joint limit",
        constraint.id,
      );
    }
    poses.set(upper.id, {
      ...upperPose,
      rotationRad: angles[0] - upper.bind.rotationRad,
    });
    poses.set(lower.id, {
      ...lowerPose,
      rotationRad: angles[1] - lower.bind.rotationRad,
    });
    matrices = worlds(actor.rig, order, poses);
  }
  return { matrices, diagnostics };
}

function resolvePart(
  part: ArtPart,
  matrices: ReadonlyMap<string, Matrix>,
  bindMatrices: ReadonlyMap<string, Matrix>,
  actorToDelivery: Matrix,
): ResolvedPart {
  let polygons: Point[][];
  let attachmentToDelivery: Matrix | undefined;
  if (part.kind === "lbs-mesh") {
    const vertices = part.vertices.map((point, i): Point => {
      const delta = part.preSkinDeltas?.[i] ?? [0, 0];
      const original: Point = [point[0] + delta[0], point[1] + delta[1]];
      let x = 0;
      let y = 0;
      for (const influence of part.weights[i]) {
        const p = transform(
          compose(
            matrices.get(influence.bone)!,
            inverse(bindMatrices.get(influence.bone)!),
          ),
          original,
        );
        x += influence.weight * p[0];
        y += influence.weight * p[1];
      }
      return transform(actorToDelivery, [finite(x), finite(y)]);
    });
    polygons = part.triangles.map((triangle) =>
      triangle.map((index) => vertices[index]),
    );
  } else {
    attachmentToDelivery = compose(
      actorToDelivery,
      compose(matrices.get(part.bone)!, part.attachment),
    );
    const points: Point[] =
      part.kind === "rigid-raster"
        ? [
            [0, 0],
            [part.width, 0],
            [part.width, part.height],
            [0, part.height],
          ]
        : part.vertices;
    polygons = [points.map((point) => transform(attachmentToDelivery!, point))];
  }
  return {
    id: part.id,
    role: part.role,
    kind: part.kind,
    fill: part.fill,
    visible: part.visible,
    drawOrder: part.drawOrder,
    polygons,
    preViewportBounds: bounds(polygons.flat()),
    paintQualification: "UNKNOWN",
    ...(part.kind === "rigid-raster"
      ? {
          attachmentToDelivery,
          assetRef: part.assetRef,
          assetDigest: part.assetDigest,
          width: part.width,
          height: part.height,
        }
      : {}),
  };
}

/** Internal admitted-input path shared by render/evaluation batch operations. */
export function resolveAdmitted(
  production: AuthoredProduction,
  time: Rational,
  side: "at" | "before" = "at",
): ResolvedFrame {
  const actors = production.actors.map((actor): ResolvedActor => {
    const order = boneOrder(actor.rig);
    const active = actor.performances.flatMap((performance) => {
      const mapped = mapTime(performance, time, side);
      if (!mapped) return [];
      const segment = performance.segments.find(
        (item) => item.id === mapped.segmentId,
      )!;
      const sourceSide =
        side === "before" && segment.kind === "play"
          ? ("before" as const)
          : ("at" as const);
      return [{ performance, source: mapped.source, sourceSide }];
    });
    const poses = samplePoses(actor, active, side);
    const { matrices, diagnostics } = solveConstraints(
      actor,
      active,
      poses,
      order,
      production.targets,
    );
    const bindMatrices = worlds(actor.rig, order, new Map());
    const actorToDelivery = compose(
      production.delivery.sceneToDelivery,
      actor.actorToScene,
    );
    const selected = selectVisuals(actor, active, side);
    const parts = selected.parts
      .map((part) => resolvePart(part, matrices, bindMatrices, actorToDelivery))
      .sort((a, b) => a.drawOrder - b.drawOrder);
    const registeredContacts: ResolvedRegisteredContact[] = [];
    for (const region of selected.regions) {
      const material = actor.visuals!.regions.find(
        (item) => item.id === region.regionId,
      )!.material;
      for (const binding of region.state.parts) {
        const part = selected.parts.find(
          (item) => item.id === binding.partRef,
        )!;
        validatePaperMaterial(part, matrices, bindMatrices, material);
        const drawing = selected.drawings.get(binding.partRef);
        if (!drawing) continue;
        const resolved = parts.find((item) => item.id === binding.partRef)!;
        for (const contact of drawing.contacts)
          registeredContacts.push({
            id: contact.id,
            regionId: region.regionId,
            partId: binding.partRef,
            drawingId: drawing.id,
            assetDigest: drawing.assetDigest,
            visible: resolved.visible,
            point: transform(resolved.attachmentToDelivery!, contact.point),
            ...(contact.throughPoint
              ? {
                  throughPoint: transform(
                    resolved.attachmentToDelivery!,
                    contact.throughPoint,
                  ),
                }
              : {}),
          });
      }
    }
    return {
      id: actor.id,
      morphology: actor.rig.morphology,
      facing: actor.facing,
      boneMatrices: Object.fromEntries(
        [...matrices].map(([id, value]) => [
          id,
          compose(actorToDelivery, value),
        ]),
      ),
      anchors: Object.fromEntries(
        actor.rig.anchors.map((anchor) => [
          anchor.id,
          transform(
            compose(actorToDelivery, matrices.get(anchor.bone)!),
            anchor.point,
          ),
        ]),
      ),
      parts,
      regions: selected.regions,
      registeredContacts,
      diagnostics,
    };
  });
  return {
    schemaVersion: "ducktyper-resolved-frame/1",
    profile: "DT-2D-1",
    source: {
      id: production.id,
      revision: production.revision,
      tenantId: production.tenantId,
      projectId: production.projectId,
    },
    delivery: {
      id: production.delivery.id,
      width: production.delivery.width,
      height: production.delivery.height,
    },
    time: toJson(time),
    actors,
    side,
    drawList: resolveComposition(production, time, side),
    targets: production.targets.map((target) => ({
      id: target.id,
      point: transform(production.delivery.sceneToDelivery, target.point),
      ...(target.segment
        ? {
            segment: target.segment.map((point) =>
              transform(production.delivery.sceneToDelivery, point),
            ) as unknown as readonly [Point, Point],
          }
        : {}),
    })),
  };
}

export function resolveFrame(
  input: unknown,
  time: Rational,
  side: "at" | "before" = "at",
): ResolvedFrame {
  return resolveAdmitted(admitProduction(input), time, side);
}

function validatePaperMaterial(
  part: ArtPart,
  matrices: Map<string, Matrix>,
  bindMatrices: Map<string, Matrix>,
  material: NonNullable<Actor["visuals"]>["regions"][number]["material"],
): void {
  if (part.visible && part.kind !== "lbs-mesh") {
    const relative = compose(
      matrices.get(part.bone)!,
      inverse(bindMatrices.get(part.bone)!),
    );
    const x = Math.hypot(relative[0], relative[1]);
    const y = Math.hypot(relative[2], relative[3]);
    // Singular values bound stretch in every direction, not just the two columns.
    const magnitude = Math.max(...relative.slice(0, 4).map(Math.abs));
    const [a, b, c, d] = relative.slice(0, 4).map((value) => value / magnitude);
    const determinant = Math.abs(a * d - b * c);
    // This 2x2 form avoids subtracting near-equal squared singular values for rotations.
    const normalizedMax =
      (Math.hypot(a + d, b - c) + Math.hypot(a - d, b + c)) / 2;
    const maximum = magnitude * normalizedMax;
    const minimum = (magnitude * determinant) / normalizedMax;
    const stretch = Math.max(maximum, 1 / minimum);
    const shear = Math.abs(
      (relative[0] * relative[2] + relative[1] * relative[3]) / (x * y),
    );
    requireCondition(
      stretch <= material.maxStretchRatio + 1e-10 &&
        shear <= material.maxShearCosine + 1e-10,
      "PAPER_MATERIAL_OUTSIDE_CONTRACT",
      "Effective bone deformation exceeds the paper material restrictions",
      part.id,
    );
  }
}

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"code/packages/rigging/src/schema-primitives.ts","bytes":848,"sha256":"d5f7599b5667b3d69f1d77aed2d0d8cb5057259652b4f1f5ba7465a3deb80272","encoding":"utf8"}
~~~~~~~~
import { z } from "zod";

export const IdSchema = z
  .string()
  .regex(/^[A-Za-z0-9][A-Za-z0-9_.:-]*$/)
  .max(160);
export const FiniteSchema = z.number().finite();
export const SafeIntegerSchema = z.number().int().safe();
export const TickSchema = z.union([
  SafeIntegerSchema,
  z
    .string()
    .regex(/^-?(0|[1-9][0-9]*)$/)
    .max(4096),
]);
export const RationalSchema = z
  .object({
    num: z
      .string()
      .regex(/^-?(0|[1-9][0-9]*)$/)
      .max(4096),
    den: z
      .string()
      .regex(/^[1-9][0-9]*$/)
      .max(4096),
  })
  .strict();
export const PointSchema = z.tuple([FiniteSchema, FiniteSchema]);
export const MatrixSchema = z.tuple([
  FiniteSchema,
  FiniteSchema,
  FiniteSchema,
  FiniteSchema,
  FiniteSchema,
  FiniteSchema,
]);
export const DigestSchema = z.string().regex(/^sha256:[0-9a-f]{64}$/);

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"code/packages/rigging/src/schema.ts","bytes":9527,"sha256":"2b3be10b4bd2c3321b0d4af72bfbe20fd27adf2414e59c3775678522b39f78cc","encoding":"utf8"}
~~~~~~~~
import { z } from "zod";

import {
  IdSchema as id,
  FiniteSchema as finite,
  SafeIntegerSchema as safeInteger,
  TickSchema,
  RationalSchema,
  PointSchema,
  MatrixSchema,
  DigestSchema as digest,
} from "./schema-primitives.js";
import {
  PaperVisualsSchema,
  VisualTrackSchema,
  CompositionSchema,
  RegisteredContactRefSchema,
} from "./paper-schema.js";
export {
  TickSchema,
  RationalSchema,
  PointSchema,
  MatrixSchema,
} from "./schema-primitives.js";
export * from "./paper-schema.js";
const positive = finite.positive();
const interval = z.tuple([TickSchema, TickSchema]);

export const SupportedCapabilitySchema = z.enum([
  "rigid-polygon",
  "rigid-raster",
  "lbs-mesh",
  "pointing",
  "kinematicContact",
  "planar2R",
]);
export const TransformSchema = z
  .object({
    translation: PointSchema,
    rotationRad: finite,
    scale: z.tuple([positive, positive]),
    reflection: z.enum(["none", "x"]),
  })
  .strict();
const bone = z
  .object({
    id,
    parent: id.nullable(),
    bind: TransformSchema,
  })
  .strict();
const anchor = z.object({ id, bone: id, point: PointSchema }).strict();
const channel = z
  .object({
    id,
    bone: id,
    angleDomain: z.enum(["unwrapped", "shortestArc"]),
    windingReferenceRad: finite,
  })
  .strict();

const weight = z.object({ bone: id, weight: finite.nonnegative() }).strict();
const partCommon = {
  id,
  role: id,
  drawOrder: safeInteger,
  visible: z.boolean(),
  fill: z.string().regex(/^#[0-9a-fA-F]{6}([0-9a-fA-F]{2})?$/),
};
const rigidPart = z
  .object({
    ...partCommon,
    kind: z.literal("rigid-polygon"),
    bone: id,
    attachment: MatrixSchema,
    vertices: z.array(PointSchema).min(3).max(10000),
  })
  .strict();
const meshPart = z
  .object({
    ...partCommon,
    kind: z.literal("lbs-mesh"),
    vertices: z.array(PointSchema).min(3).max(10000),
    weights: z.array(z.array(weight).min(1)).min(3),
    triangles: z
      .array(
        z.tuple([
          safeInteger.nonnegative(),
          safeInteger.nonnegative(),
          safeInteger.nonnegative(),
        ]),
      )
      .min(1),
    preSkinDeltas: z.array(PointSchema).optional(),
  })
  .strict();
const rasterPart = z
  .object({
    ...partCommon,
    kind: z.literal("rigid-raster"),
    bone: id,
    attachment: MatrixSchema,
    assetRef: id,
    assetDigest: digest,
    width: positive,
    height: positive,
  })
  .strict();
export const RigSchema = z
  .object({
    id,
    revision: safeInteger.positive(),
    morphology: id,
    units: z.literal("rig-unit"),
    capabilities: z.array(SupportedCapabilitySchema),
    bones: z.array(bone).min(1).max(1024),
    parts: z
      .array(z.discriminatedUnion("kind", [rigidPart, meshPart, rasterPart]))
      .min(1),
    anchors: z.array(anchor),
    rotationChannels: z.array(channel),
  })
  .strict();
export type RigDefinition = z.infer<typeof RigSchema>;
export type ArtPart = RigDefinition["parts"][number];

const key = z
  .object({
    id,
    tick: TickSchema,
    value: z.array(finite).min(1).max(2),
  })
  .strict();
const interpolation = z.union([
  z.enum(["linear", "stepAfter"]),
  z
    .object({
      kind: z.literal("cubicBezier"),
      controls: z.tuple([
        finite.min(0).max(1),
        finite,
        finite.min(0).max(1),
        finite,
      ]),
    })
    .strict(),
]);
export const TrackSchema = z
  .object({
    id,
    bone: id,
    channel: z.enum(["translationDelta", "rotationDelta", "scaleRatio"]),
    rotationChannelRef: id.optional(),
    operation: z.enum(["replace", "blend", "addDelta", "multiplyRatio"]),
    weight: finite.min(0).max(1),
    priority: safeInteger,
    interpolation,
    referenceValue: z.array(finite).min(1).max(2).optional(),
    keys: z.array(key),
  })
  .strict();
export type Track = z.infer<typeof TrackSchema>;

const play = z
  .object({
    id,
    kind: z.literal("play"),
    destination: interval,
    sourceTrim: interval,
    rate: RationalSchema,
    repeatCount: safeInteger.positive(),
  })
  .strict();
const hold = z
  .object({
    id,
    kind: z.literal("hold"),
    destination: interval,
    sourceTick: TickSchema,
  })
  .strict();
const ik = z
  .object({
    id,
    kind: z.literal("planar2R"),
    upperBone: id,
    lowerBone: id,
    lengths: z.tuple([positive, positive]),
    targetRef: id,
    bendSign: z.union([z.literal(-1), z.literal(1)]),
    reachPolicy: z.enum(["refuse", "clampToReachKeepDirection"]),
    windingReferenceRad: PointSchema,
    order: safeInteger,
    jointLimits: z.tuple([PointSchema, PointSchema]).optional(),
  })
  .strict();
export const PerformanceSchema = z
  .object({
    id,
    interval,
    segments: z.array(z.discriminatedUnion("kind", [play, hold])).min(1),
    tracks: z.array(TrackSchema),
    visualTracks: z.array(VisualTrackSchema).optional(),
    constraints: z.array(ik),
    events: z.array(
      z.discriminatedUnion("kind", [
        z
          .object({
            id,
            kind: z.enum(["key", "visualKey"]),
            trackRef: id,
            keyRef: id,
            segmentRef: id,
            cycle: safeInteger.nonnegative(),
          })
          .strict(),
        z
          .object({
            id,
            kind: z.literal("boundary"),
            edge: z.enum(["start", "end"]),
          })
          .strict(),
        z.object({ id, kind: z.literal("time"), tick: TickSchema }).strict(),
      ]),
    ),
    intervals: z.array(z.object({ id, startEvent: id, endEvent: id }).strict()),
  })
  .strict();
export type Performance = z.infer<typeof PerformanceSchema>;
export type Segment = Performance["segments"][number];

export const ActorSchema = z
  .object({
    id,
    actorToScene: MatrixSchema,
    facing: id,
    mirrorPermission: z.boolean(),
    rig: RigSchema,
    visuals: PaperVisualsSchema.optional(),
    performances: z.array(PerformanceSchema),
  })
  .strict();
export type Actor = z.infer<typeof ActorSchema>;

export const DeliverySchema = z
  .object({
    id,
    width: safeInteger.positive().max(16384),
    height: safeInteger.positive().max(16384),
    fps: RationalSchema,
    interval,
    originTick: TickSchema,
    sampleOffset: RationalSchema,
    sceneToDelivery: MatrixSchema,
    shutter: z.literal("none"),
  })
  .strict();

const intervalScope = z
  .object({
    kind: z.literal("interval"),
    actorRef: id,
    performanceRef: id,
    intervalRef: id,
    coverage: z.literal("every-presented-sample-plus-start"),
  })
  .strict();
const eventScope = z
  .object({
    kind: z.literal("event"),
    actorRef: id,
    performanceRef: id,
    eventRef: id,
    reason: z.string().trim().min(1),
  })
  .strict();
const scope = z.discriminatedUnion("kind", [intervalScope, eventScope]);
const assertionBase = { id, scope, space: z.literal("delivery-pixel") };
const pointing = z
  .object({
    ...assertionBase,
    kind: z.literal("pointing"),
    originAnchor: id,
    throughAnchor: id,
    targetRef: id,
    maxAngleErrorRad: finite.nonnegative().max(Math.PI),
    forwardOnly: z.boolean(),
  })
  .strict();
const contact = z
  .object({
    ...assertionBase,
    kind: z.literal("kinematicContact"),
    sourceAnchor: id,
    targetRef: id,
    maxDistance: finite.nonnegative(),
  })
  .strict();
const registeredContact = z
  .object({
    ...assertionBase,
    kind: z.literal("registeredContact"),
    source: RegisteredContactRefSchema,
    target: RegisteredContactRefSchema,
    maxDistance: finite.nonnegative(),
    maxAngleErrorRad: finite.nonnegative().max(Math.PI).optional(),
  })
  .strict();
const crop = z
  .object({
    ...assertionBase,
    kind: z.literal("noUnpermittedCrop"),
    partRef: id,
    viewport: z.tuple([finite, finite, finite, finite]),
  })
  .strict();
export const EvaluationContractSchema = z
  .object({
    id,
    revision: safeInteger.positive(),
    assertions: z.array(
      z.discriminatedUnion("kind", [
        pointing,
        contact,
        crop,
        registeredContact,
      ]),
    ),
    patchAuthority: z.array(
      z
        .object({
          operation: z.literal("replace"),
          path: z.string().startsWith("/actors/"),
          expected: finite,
          range: PointSchema,
        })
        .strict(),
    ),
    visualPatchAuthority: z
      .array(
        z
          .object({
            operation: z.literal("replace"),
            path: z.string().startsWith("/actors/"),
            expected: id,
            allowedStateRefs: z.array(id).min(1),
          })
          .strict(),
      )
      .optional(),
    requiredPaintQualification: z.boolean(),
  })
  .strict();
export type EvaluationContract = z.infer<typeof EvaluationContractSchema>;
export type Assertion = EvaluationContract["assertions"][number];

export const AuthoredProductionSchema = z
  .object({
    schemaVersion: z.literal("ducktyper-articulated-production/1"),
    profile: z.literal("DT-2D-1"),
    id,
    revision: safeInteger.positive(),
    tenantId: id,
    projectId: id,
    ticksPerSecond: safeInteger.positive(),
    delivery: DeliverySchema,
    actors: z.array(ActorSchema).min(1),
    composition: CompositionSchema.optional(),
    targets: z.array(
      z
        .object({
          id,
          point: PointSchema,
          segment: z.tuple([PointSchema, PointSchema]).optional(),
        })
        .strict(),
    ),
    evaluationContract: EvaluationContractSchema,
  })
  .strict();
export type AuthoredProduction = z.infer<typeof AuthoredProductionSchema>;

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"code/packages/rigging/src/time-map.ts","bytes":5987,"sha256":"d9d5c1ffa4851daebc5b37b48635065e4988a3868c4ad9b0b3e39138d2cad842","encoding":"utf8"}
~~~~~~~~
import { requireCondition } from "./errors.js";
import {
  add,
  compare,
  contains,
  divide,
  floor,
  fromJson,
  multiply,
  rational,
  subtract,
  tick,
  type Rational,
} from "./rational.js";
import type { Performance, Segment } from "./schema.js";

export function validateTimeMap(performance: Performance): void {
  const [start, end] = performance.interval.map(tick);
  requireCondition(
    compare(start, end) < 0 && start.num >= 0n,
    "PERFORMANCE_INTERVAL_INVALID",
    "Performance interval must be positive and nonnegative",
    performance.id,
  );
  let cursor = start;
  for (const segment of performance.segments) {
    const [a, b] = segment.destination.map(tick);
    requireCondition(
      compare(a, start) >= 0 && compare(b, end) <= 0,
      "TIME_MAP_OUTSIDE_PERFORMANCE",
      "Segments cannot be clipped to performance",
      segment.id,
    );
    requireCondition(
      compare(a, b) < 0,
      "TIME_MAP_INTERVAL_INVALID",
      "Each segment has positive duration",
      segment.id,
    );
    requireCondition(
      compare(a, cursor) === 0,
      compare(a, cursor) > 0 ? "TIME_MAP_GAP" : "TIME_MAP_OVERLAP",
      "Segments must exactly partition the performance interval",
      segment.id,
    );
    if (segment.kind === "play") {
      const [sourceStart, sourceEnd] = segment.sourceTrim.map(tick);
      const rate = fromJson(segment.rate);
      requireCondition(
        compare(sourceStart, sourceEnd) < 0 && rate.num > 0n,
        "TIME_MAP_SOURCE_INVALID",
        "Positive trim duration and playback rate are required",
        segment.id,
      );
      const expected = divide(
        multiply(subtract(sourceEnd, sourceStart), tick(segment.repeatCount)),
        rate,
      );
      requireCondition(
        compare(subtract(b, a), expected) === 0,
        "TIME_MAP_DURATION_MISMATCH",
        "Duration must equal repeated source duration divided by rate",
        segment.id,
      );
    }
    cursor = b;
  }
  requireCondition(
    compare(cursor, end) === 0,
    "TIME_MAP_GAP",
    "Final segment must end at performance end",
    performance.id,
  );
}

export interface MappedTime {
  readonly source: Rational;
  readonly segmentId: string;
  readonly cycle: bigint;
}
export function mapTime(
  performance: Performance,
  destination: Rational,
  side: "at" | "before" = "at",
): MappedTime | null {
  const covers = (
    range: readonly [number | string, number | string],
  ): boolean =>
    side === "at"
      ? contains(range, destination)
      : compare(destination, tick(range[0])) > 0 &&
        compare(destination, tick(range[1])) <= 0;
  if (!covers(performance.interval)) return null;
  const segment = performance.segments.find((item) => covers(item.destination));
  requireCondition(
    segment,
    "TIME_MAP_GAP",
    "No admitted segment covers active time",
    performance.id,
  );
  if (segment.kind === "hold") {
    return {
      source: tick(segment.sourceTick),
      segmentId: segment.id,
      cycle: 0n,
    };
  }
  const duration = subtract(
    tick(segment.sourceTrim[1]),
    tick(segment.sourceTrim[0]),
  );
  const elapsed = multiply(
    subtract(destination, tick(segment.destination[0])),
    fromJson(segment.rate),
  );
  let cycle = floor(divide(elapsed, duration));
  if (
    side === "before" &&
    cycle > 0n &&
    compare(elapsed, multiply(rational(cycle), duration)) === 0
  )
    cycle -= 1n;
  return {
    source: add(
      tick(segment.sourceTrim[0]),
      subtract(elapsed, multiply(rational(cycle), duration)),
    ),
    segmentId: segment.id,
    cycle,
  };
}

export function projectKey(
  segment: Segment,
  cycle: number,
  keyTime: Rational,
): Rational {
  requireCondition(
    segment.kind === "play",
    "EVENT_PROJECTION_INVALID",
    "Holds do not replay key events",
  );
  requireCondition(
    cycle < segment.repeatCount && contains(segment.sourceTrim, keyTime),
    "EVENT_PROJECTION_INVALID",
    "Event occurrence must lie inside the selected source cycle",
  );
  const duration = subtract(
    tick(segment.sourceTrim[1]),
    tick(segment.sourceTrim[0]),
  );
  return add(
    tick(segment.destination[0]),
    divide(
      add(
        multiply(tick(cycle), duration),
        subtract(keyTime, tick(segment.sourceTrim[0])),
      ),
      fromJson(segment.rate),
    ),
  );
}

export function eventTime(performance: Performance, eventId: string): Rational {
  const event = performance.events.find((item) => item.id === eventId);
  requireCondition(event, "EVENT_MISSING", "Unknown event reference", eventId);
  if (event.kind === "boundary")
    return tick(performance.interval[event.edge === "start" ? 0 : 1]);
  if (event.kind === "time") return tick(event.tick);
  const track = (
    event.kind === "visualKey"
      ? (performance.visualTracks ?? [])
      : performance.tracks
  ).find((item) => item.id === event.trackRef);
  const key = track?.keys.find((item) => item.id === event.keyRef);
  const segment = performance.segments.find(
    (item) => item.id === event.segmentRef,
  );
  requireCondition(
    key && segment,
    "EVENT_MISSING",
    "Event track, key or segment is absent",
    eventId,
  );
  return projectKey(segment, event.cycle, tick(key.tick));
}

export function intervalTimes(
  performance: Performance,
  intervalId: string,
): readonly [Rational, Rational] {
  const interval = performance.intervals.find((item) => item.id === intervalId);
  requireCondition(
    interval,
    "ASSERTION_SCOPE_INVALID",
    "Unknown interval reference",
    intervalId,
  );
  const start = eventTime(performance, interval.startEvent);
  const end = eventTime(performance, interval.endEvent);
  requireCondition(
    compare(start, end) < 0 &&
      compare(start, tick(performance.interval[0])) >= 0 &&
      compare(end, tick(performance.interval[1])) <= 0,
    "ASSERTION_SCOPE_INVALID",
    "Scope must be positive and inside its performance",
    intervalId,
  );
  return [start, end];
}

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"code/packages/rigging/tests/assets.test.ts","bytes":2047,"sha256":"80171fce5dc6bbf42feddf45cd1fd6abddf0d0fac8973a83a359462018ff6799","encoding":"utf8"}
~~~~~~~~
import { mkdtemp, writeFile, rm, symlink } from "node:fs/promises";
import path from "node:path";
import { tmpdir } from "node:os";
import sharp from "sharp";
import { expect, it } from "vitest";
import { byteDigest, loadRasterInventory } from "../src/node/index.js";

it("loads pinned image bytes and refuses substitution, duplicate references and escaping symlinks", async () => {
  const root = await mkdtemp(path.join(tmpdir(), "raster-inventory-"));
  const outside = await mkdtemp(path.join(tmpdir(), "raster-outside-"));
  try {
    const bytes = await sharp({
      create: { width: 2, height: 2, channels: 4, background: "#abcdef" },
    })
      .png()
      .toBuffer();
    await writeFile(path.join(root, "part.png"), bytes);
    await writeFile(path.join(outside, "part.png"), bytes);
    const inventory = {
      schemaVersion: "ducktyper-raster-inventory/1",
      assets: [
        { assetRef: "part", file: "part.png", digest: byteDigest(bytes) },
      ],
    };
    const file = path.join(root, "assets.json");
    const save = () => writeFile(file, JSON.stringify(inventory));
    await save();
    expect(
      (await loadRasterInventory(file)).rasterAssets!.get("part")!.dataUrl,
    ).toBe("data:image/png;base64," + bytes.toString("base64"));
    inventory.assets.push({ ...inventory.assets[0] });
    await save();
    await expect(loadRasterInventory(file)).rejects.toThrow(
      "RASTER_INVENTORY_DUPLICATE",
    );
    inventory.assets.pop();
    inventory.assets[0].digest = "sha256:" + "0".repeat(64);
    await save();
    await expect(loadRasterInventory(file)).rejects.toThrow(
      "RASTER_ASSET_TAMPER",
    );
    await symlink(
      path.join(outside, "part.png"),
      path.join(root, "escape.png"),
    );
    inventory.assets[0].file = "escape.png";
    await save();
    await expect(loadRasterInventory(file)).rejects.toThrow(
      "RASTER_INVENTORY_PATH",
    );
  } finally {
    await rm(root, { recursive: true, force: true });
    await rm(outside, { recursive: true, force: true });
  }
});

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"code/packages/rigging/tests/build.test.ts","bytes":3676,"sha256":"0b34f079947d17aa4ee2fea4a2091f1c5c4a093d16f116b4cc4e69f93648b0a2","encoding":"utf8"}
~~~~~~~~
import { mkdtemp, readFile, rm, writeFile } from "node:fs/promises";
import { tmpdir } from "node:os";
import path from "node:path";

import sharp from "sharp";
import { describe, expect, it } from "vitest";

import {
  applyCandidatePatch,
  evaluateProduction,
  resolveFrame,
  tick,
} from "../src/index.js";
import { buildProduction, verifyBuild } from "../src/node/index.js";
import { pointingFixture } from "./fixture.js";

describe("actual render/evaluate/materialize data flow", () => {
  it("renders the resolved pixels, hashes all products, and refuses tampering/reuse", async () => {
    const root = await mkdtemp(path.join(tmpdir(), "rigging-build-"));
    try {
      const input = pointingFixture();
      const out = path.join(root, "build");
      const manifest = await buildProduction(input, out);
      expect(manifest.frameCount).toBe(60);
      expect(manifest.artifacts).toHaveLength(184);
      expect(await verifyBuild(out, manifest.manifestDigest)).toEqual(manifest);
      const actualFrame: unknown = JSON.parse(
        await readFile(path.join(out, "frames/000030.json"), "utf8"),
      );
      expect(actualFrame).toEqual(resolveFrame(input, tick(48000)));
      const { data, info } = await sharp(path.join(out, "frames/000030.png"))
        .ensureAlpha()
        .raw()
        .toBuffer({ resolveWithObject: true });
      const pixel = (25 * info.width + 12) * 4;
      expect([...data.subarray(pixel, pixel + 4)]).toEqual([240, 176, 64, 255]);
      const evaluated: unknown = JSON.parse(
        await readFile(path.join(out, "evaluation.json"), "utf8"),
      );
      expect(evaluated).toEqual(evaluateProduction(input));
      await expect(buildProduction(input, out)).rejects.toThrow("EEXIST");
      await expect(
        verifyBuild(out, "sha256:" + "0".repeat(64)),
      ).rejects.toThrow("STALE_BUILD_DIGEST");
      await writeFile(path.join(out, "sheet.json"), "{}");
      await expect(verifyBuild(out)).rejects.toThrow("ARTIFACT_TAMPER");
    } finally {
      await rm(root, { recursive: true, force: true });
    }
  });
});

describe("bounded candidate authority", () => {
  const leaf = "/actors/0/performances/0/tracks/0/keys/2/tick";
  it("creates a new eligible revision without mutating parent or scope event references", () => {
    const input = pointingFixture();
    const snapshot = JSON.stringify(input);
    const next = applyCandidatePatch(input, {
      expectedRevision: 1,
      operation: "replace",
      path: leaf,
      expected: 48000,
      value: 48480,
    });
    expect(next.revision).toBe(2);
    expect(evaluateProduction(next).verdict).toBe("PASS");
    expect(next.evaluationContract).toEqual(input.evaluationContract);
    expect(next.actors[0].performances[0].events).toEqual(
      input.actors[0].performances[0].events,
    );
    expect(JSON.stringify(input)).toBe(snapshot);
  });
  it.each([
    ["STALE_EXPECTED_PARENT", { expectedRevision: 2 }],
    ["STALE_EXPECTED_VALUE", { expected: 45600 }],
    ["PATCH_RANGE_REFUSED", { value: 60000 }],
    [
      "PROTECTED_SUCCESS_CONDITION",
      { path: "/evaluationContract/assertions/0/targetRef" },
    ],
    [
      "PROTECTED_SUCCESS_CONDITION",
      { path: "/actors/0/performances/0/intervals/0/startEvent" },
    ],
    [
      "REFUSED_NOT_IN_LEAF_ALLOWLIST",
      { path: "/actors/0/performances/0/tracks/0/keys/1/tick" },
    ],
  ])("refuses %s", (code, change) => {
    expect(() =>
      applyCandidatePatch(pointingFixture(), {
        expectedRevision: 1,
        operation: "replace",
        path: leaf,
        expected: 48000,
        value: 48480,
        ...change,
      }),
    ).toThrow(code);
  });
});

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"code/packages/rigging/tests/conformance.test.ts","bytes":9019,"sha256":"257d80c841327bf9a880a9bdb48b0ba008a9acae22224270e8c65bdc7fd29796","encoding":"utf8"}
~~~~~~~~
import { describe, expect, it } from "vitest";

import {
  admitProduction,
  binary64,
  combineVerdicts,
  compose,
  evaluateProduction,
  frameTime,
  inverse,
  normalizeTime,
  rational,
  resolveFrame,
  rotation,
  sampleTrack,
  scaling,
  tick,
  timingVerdict,
  transform,
} from "../src/index.js";
import { pointingFixture, reviewed } from "./fixture.js";

describe("reviewed exact-time conformance", () => {
  it("normalizes the large-timestamp midpoint before one conversion", () => {
    expect(
      normalizeTime(
        tick("9007199254740993"),
        "9007199254740992",
        "9007199254740994",
      ),
    ).toBe(0.5);
    expect(() => tick(Number("9007199254740993"))).toThrow("TIME_INVALID");
  });
  it("matches the independently stated frame-1 rounding bits", () => {
    const query = frameTime(1, 48000, { num: "30000", den: "1001" });
    expect(query).toEqual(rational(8008n, 5n));
    const value = normalizeTime(query, 0, 24000);
    const buffer = new ArrayBuffer(8);
    const view = new DataView(buffer);
    view.setFloat64(0, value);
    expect(view.getBigUint64(0)).toBe(0x3fb1156f8c384072n);
  });
  it("rounds ties to even and handles finite subnormals without early underflow", () => {
    expect(binary64(rational(9007199254740993n, 9007199254740992n))).toBe(1);
    expect(binary64(rational(9007199254740995n, 9007199254740992n))).toBe(
      1 + 2 ** -51,
    );
    expect(binary64(rational(1n, 1n << 1074n))).toBe(Number.MIN_VALUE);
    expect(() => binary64(rational(1n, 1n << 1075n))).toThrow(
      "NUMERIC_RANGE_REFUSED",
    );
    expect(() => binary64(rational(1n << 1024n))).toThrow(
      "NUMERIC_RANGE_REFUSED",
    );
  });
});

describe("shared pose resolution against hand-derived geometry", () => {
  it("matches the reviewed apex matrices, anchors and hand corners", () => {
    const frame = resolveFrame(pointingFixture(), tick(48000));
    const actor = frame.actors[0];
    actor.boneMatrices.arm.forEach((value, i) =>
      expect(value).toBeCloseTo(reviewed.expected.atTick48000.armWorld[i], 12),
    );
    expect(actor.anchors.rayOrigin).toEqual([12, 24]);
    expect(actor.anchors.rayThrough).toEqual([12, 26]);
    expect(
      actor.parts.find((part) => part.id === "hand-art")!.polygons[0],
    ).toEqual(reviewed.expected.atTick48000.handCorners);
  });
  it("preserves inherited nonuniform scale and reflection", () => {
    const point = transform(
      compose(scaling([2, 1]), rotation(Math.PI / 4)),
      [1, 0],
    );
    expect(point[0]).toBeCloseTo(Math.sqrt(2), 12);
    expect(point[1]).toBeCloseTo(Math.sqrt(2) / 2, 12);
    const frame = compose(
      scaling([-1, 1]),
      compose([1, 0, 0, 1, 2, 0], rotation(Math.PI / 2)),
    );
    expect(transform(frame, [1, 0])).toEqual([-2, 1]);
    expect(() => inverse([1, 0, 0, 0, 0, 0])).toThrow("TRANSFORM_SINGULAR");
    expect(() => inverse([1, 0, 0, 1e-13, 0, 0])).toThrow(
      "TRANSFORM_ILL_CONDITIONED",
    );
  });
  it("seeks independently of frame order and does not mutate authored bytes", () => {
    const input = pointingFixture();
    const before = JSON.stringify(input);
    const a = resolveFrame(input, tick(32000));
    resolveFrame(input, tick(70000));
    resolveFrame(input, tick(0));
    expect(resolveFrame(input, tick(32000))).toEqual(a);
    expect(JSON.stringify(input)).toBe(before);
  });
  it("uses inverse bind matrices for LBS", () => {
    const input = pointingFixture();
    const actor = input.actors[0];
    actor.rig.bones[0].bind.translation = [0, 0];
    actor.rig.parts = [
      {
        id: "mesh",
        role: "body",
        kind: "lbs-mesh",
        drawOrder: 0,
        visible: true,
        fill: "#00ff00",
        vertices: [
          [2, 0],
          [3, 0],
          [2, 1],
        ],
        weights: [0, 1, 2].map(() => [
          { bone: "root", weight: 0.5 },
          { bone: "arm", weight: 0.5 },
        ]),
        triangles: [[0, 1, 2]],
      },
    ];
    actor.performances[0].tracks.push({
      id: "move",
      bone: "arm",
      channel: "translationDelta",
      operation: "replace",
      weight: 1,
      priority: 1,
      interpolation: "linear",
      keys: [{ id: "move-start", tick: 0, value: [2, 0] }],
    });
    input.evaluationContract.assertions = [];
    expect(
      resolveFrame(input, tick(0)).actors[0].parts[0].polygons[0][0],
    ).toEqual([3, 0]);
  });
});

describe("interval assertions exercise actual resolved data", () => {
  it.each([48000, 48480])(
    "passes every required sample with apex at %s",
    (apex) => {
      const input = pointingFixture();
      input.actors[0].performances[0].tracks[0].keys[2].tick = apex;
      const result = evaluateProduction(input);
      expect(result.verdict).toBe("PASS");
      expect(result.assertions[1].coverage.presentedSamples).toBe(60);
      expect(result.assertions[2].coverage.presentedSamples).toBe(60);
      expect(result.assertions[0].samples[0].time).toEqual({
        num: String(apex),
        den: "1",
      });
      expect(result.productionPaintQualification).toBe("UNKNOWN");
    },
  );
  it("detects the hold swing at frame 37 while the apex alone passes", () => {
    const input = pointingFixture();
    input.actors[0].performances[0].tracks[0].keys.splice(3, 0, {
      id: "swing",
      tick: 60000,
      value: [Math.PI],
    });
    const result = evaluateProduction(input).assertions[0];
    expect(result.verdict).toBe("FAIL");
    expect(result.samples[0].verdict).toBe("PASS");
    expect(
      result.samples.find((sample) => sample.time.num === "59200")!.observed,
    ).toBeCloseTo(
      reviewed.expected.holdSwingCounterexample.samplePointingAngleErrorRad,
      12,
    );
  });
  it.each([52, 54])(
    "detects paint loss before clipping with actor x=%s",
    (x) => {
      const input = pointingFixture();
      input.actors[0].actorToScene = [1, 0, 0, 1, x, 0];
      const result = evaluateProduction(input).assertions[2];
      expect(result.verdict).toBe("FAIL");
      expect(
        result.samples.some((sample) => sample.code === "UNPERMITTED_CROP"),
      ).toBe(true);
    },
  );
  it("retains definite failures when paint qualification is unknown", () => {
    const input = pointingFixture();
    input.evaluationContract.requiredPaintQualification = true;
    expect(evaluateProduction(input).verdict).toBe("UNKNOWN");
    input.targets[0].point = [0, 0];
    expect(evaluateProduction(input).verdict).toBe("FAIL");
    expect(combineVerdicts(["FAIL", "EVIDENCE_UNAVAILABLE"])).toBe("FAIL");
  });
  it.each([
    [[-480, 480], "PASS"],
    [[-48480, -47520], "FAIL"],
    [[-3000, 0], "UNKNOWN"],
    [null, "EVIDENCE_UNAVAILABLE"],
  ] as const)("classifies timing evidence %j", (possible, expected) => {
    expect(timingVerdict(possible, [-2400, 2400])).toBe(expected);
  });
});

describe("admission refuses ambiguous or invalid inputs", () => {
  it("refuses missing contact and crop scope", () => {
    for (const index of [1, 2]) {
      const input = pointingFixture();
      Reflect.deleteProperty(
        input.evaluationContract.assertions[index],
        "scope",
      );
      expect(() => admitProduction(input)).toThrow("ASSERTION_SCOPE_MISSING");
    }
  });
  it("refuses gaps and out-of-performance segments", () => {
    const input = pointingFixture();
    input.actors[0].performances[0].segments[0].destination[0] = 1;
    expect(() => admitProduction(input)).toThrow("TIME_MAP_GAP");
    input.actors[0].performances[0].segments[0].destination[0] = -1;
    expect(() => admitProduction(input)).toThrow(
      "TIME_MAP_OUTSIDE_PERFORMANCE",
    );
  });
  it("refuses draw collisions, graph cycles and replace weights", () => {
    const input = pointingFixture();
    input.actors[0].rig.parts[1].drawOrder = 0;
    expect(() => admitProduction(input)).toThrow("DRAW_ORDER_COLLISION");
    input.actors[0].rig.parts[1].drawOrder = 1;
    input.actors[0].rig.bones[0].parent = "arm";
    expect(() => admitProduction(input)).toThrow("BONE_GRAPH_INVALID");
    input.actors[0].rig.bones[0].parent = null;
    input.actors[0].performances[0].tracks[0].weight = 0.7;
    expect(() => admitProduction(input)).toThrow("REPLACE_WEIGHT_INVALID");
  });
  it("requires the shared rotation policy and preserves authored winding", () => {
    const input = pointingFixture();
    const track = input.actors[0].performances[0].tracks[0];
    track.keys = [
      { id: "a", tick: 0, value: [(170 * Math.PI) / 180] },
      { id: "b", tick: 100, value: [(-170 * Math.PI) / 180] },
    ];
    expect(sampleTrack(track, input.actors[0].rig, tick(50))![0]).toBeCloseTo(
      0,
    );
    input.actors[0].rig.rotationChannels[0].angleDomain = "shortestArc";
    expect(sampleTrack(track, input.actors[0].rig, tick(50))![0]).toBeCloseTo(
      Math.PI,
    );
    track.rotationChannelRef = "missing";
    expect(() => sampleTrack(track, input.actors[0].rig, tick(50))).toThrow(
      "ROTATION_CHANNEL_POLICY_MISMATCH",
    );
  });
});

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"code/packages/rigging/tests/contract.test.ts","bytes":2431,"sha256":"8541f54dee0555a6c46f57515383fddb16d8b5e03ef9ddc9d740a36760ae19c2","encoding":"utf8"}
~~~~~~~~
import { describe, expect, it } from "vitest";
import { admitProduction } from "../src/admit.js";
import { protectedContractDigest } from "../src/node/contract.js";
import type { AuthoredProduction } from "../src/schema.js";
import { pointingFixture } from "./fixture.js";

const changes: [string, (p: AuthoredProduction) => void][] = [
  [
    "event definition",
    (p) => {
      p.actors[0].performances[0].events[2] = {
        id: "apex",
        kind: "time",
        tick: 48000,
      };
    },
  ],
  [
    "interval boundary",
    (p) => {
      p.actors[0].performances[0].intervals[0].endEvent = "hold-end";
    },
  ],
  [
    "target segment",
    (p) => {
      p.targets[1].segment![1][0] = 65;
    },
  ],
  [
    "anchor definition",
    (p) => {
      p.actors[0].rig.anchors[0].point[0] = 2;
    },
  ],
  [
    "key identity",
    (p) => {
      p.actors[0].performances[0].tracks[0].keys[0].id = "different-start";
    },
  ],
  [
    "ungranted key timing",
    (p) => {
      p.actors[0].performances[0].tracks[0].keys[1].tick = 24001;
    },
  ],
  [
    "delivery boundary",
    (p) => {
      p.delivery.width = 65;
    },
  ],
  [
    "frame timebase",
    (p) => {
      p.ticksPerSecond = 24000;
    },
  ],
  [
    "grant bounds",
    (p) => {
      p.evaluationContract.patchAuthority[0].range[0] = 45000;
    },
  ],
];

describe("protected success-condition dependency closure", () => {
  it.each(changes)(
    "binds %s even when the contract ID and revision do not change",
    (_name, mutate) => {
      const input = pointingFixture();
      const before = protectedContractDigest(admitProduction(input));
      mutate(input);
      expect(protectedContractDigest(admitProduction(input))).not.toBe(before);
    },
  );
  it("never masks out-of-range timing values or a grant on a protected definition", () => {
    const input = pointingFixture();
    input.actors[0].performances[0].tracks[0].keys[2].tick = 60000;
    expect(() => protectedContractDigest(admitProduction(input))).toThrow(
      "PATCH_RANGE_REFUSED",
    );
    const forged = pointingFixture();
    forged.evaluationContract.patchAuthority = [
      {
        operation: "replace",
        path: "/actors/0/rig/anchors/0/point/0",
        expected: 1,
        range: [0, 2],
      },
    ];
    expect(() => protectedContractDigest(admitProduction(forged))).toThrow(
      "PROTECTED_SUCCESS_CONDITION",
    );
  });
});

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"code/packages/rigging/tests/fixture.ts","bytes":6746,"sha256":"d2d92571e15db37155a5386b438f814854ac43b6f528d54d12b3c9bb222ae827","encoding":"utf8"}
~~~~~~~~
import { readFileSync } from "node:fs";

import {
  AuthoredProductionSchema,
  type AuthoredProduction,
} from "../src/schema.js";
import type { Matrix, Point } from "../src/affine.js";

interface ReviewedFixture {
  rig: {
    actorToScene: Matrix;
    bones: AuthoredProduction["actors"][number]["rig"]["bones"];
    parts: {
      id: string;
      bone: string;
      attachment: Matrix;
      polygon: Point[];
      drawOrder: number;
    }[];
    anchors: Record<string, { bone: string; point: Point }>;
  };
  performance: {
    tracks: {
      armRotation: {
        keys: { id: string; tick: number; valueRad: number | string }[];
      };
    };
  };
  expected: {
    atTick48000: { armWorld: number[]; handCorners: Point[] };
    holdSwingCounterexample: { samplePointingAngleErrorRad: number };
  };
}
export const reviewed = JSON.parse(
  readFileSync(new URL("./fixtures/reviewed-v4.json", import.meta.url), "utf8"),
) as ReviewedFixture;
const COVERAGE = "every-presented-sample-plus-start";
const WHOLE = "whole-performance";
const PERFORMANCE = "point";
const SPACE = "delivery-pixel";

/** Translate documented constant notation to numbers without executing expressions. */
export function pointingFixture(): AuthoredProduction {
  const values = reviewed.performance.tracks.armRotation.keys as {
    id: string;
    tick: number;
    valueRad: number | string;
  }[];
  return AuthoredProductionSchema.parse({
    schemaVersion: "ducktyper-articulated-production/1",
    profile: "DT-2D-1",
    id: "pointing-v4",
    revision: 1,
    tenantId: "test-tenant",
    projectId: "test-project",
    ticksPerSecond: 48000,
    delivery: {
      id: "square",
      width: 64,
      height: 64,
      fps: { num: "30", den: "1" },
      interval: [0, 96000],
      originTick: 0,
      sampleOffset: { num: "0", den: "1" },
      sceneToDelivery: [1, 0, 0, 1, 0, 0],
      shutter: "none",
    },
    actors: [
      {
        id: "actor",
        actorToScene: reviewed.rig.actorToScene,
        facing: "down",
        mirrorPermission: false,
        rig: {
          id: "reviewed-rig",
          revision: 1,
          morphology: "synthetic-arm",
          units: "rig-unit",
          capabilities: ["rigid-polygon", "pointing"],
          bones: reviewed.rig.bones,
          parts: reviewed.rig.parts.map((part) => ({
            id: part.id,
            role: part.id,
            kind: "rigid-polygon",
            bone: part.bone,
            attachment: part.attachment,
            vertices: part.polygon,
            drawOrder: part.drawOrder,
            visible: true,
            fill: "#f0b040",
          })),
          anchors: Object.entries(reviewed.rig.anchors).map(([id, anchor]) => ({
            id,
            ...anchor,
          })),
          rotationChannels: [
            {
              id: "armRotation",
              bone: "arm",
              angleDomain: "unwrapped",
              windingReferenceRad: 0,
            },
          ],
        },
        performances: [
          {
            id: PERFORMANCE,
            interval: [0, 96000],
            segments: [
              {
                id: "play",
                kind: "play",
                destination: [0, 96000],
                sourceTrim: [0, 96000],
                rate: { num: "1", den: "1" },
                repeatCount: 1,
              },
            ],
            tracks: [
              {
                id: "armRotation",
                bone: "arm",
                channel: "rotationDelta",
                rotationChannelRef: "armRotation",
                operation: "replace",
                weight: 1,
                priority: 0,
                interpolation: "linear",
                keys: values.map((key) => ({
                  id: key.id,
                  tick: key.tick,
                  value: [
                    key.valueRad === "pi/2"
                      ? Math.PI / 2
                      : Number(key.valueRad),
                  ],
                })),
              },
            ],
            constraints: [],
            events: [
              { id: "start", kind: "boundary", edge: "start" },
              { id: "end", kind: "boundary", edge: "end" },
              {
                id: "apex",
                kind: "key",
                trackRef: "armRotation",
                keyRef: "apex",
                segmentRef: "play",
                cycle: 0,
              },
              {
                id: "hold-end",
                kind: "key",
                trackRef: "armRotation",
                keyRef: "hold-end",
                segmentRef: "play",
                cycle: 0,
              },
            ],
            intervals: [
              { id: WHOLE, startEvent: "start", endEvent: "end" },
              { id: "gesture-hold", startEvent: "apex", endEvent: "hold-end" },
            ],
          },
        ],
      },
    ],
    targets: [
      { id: "bottleneck", point: [12, 30] },
      {
        id: "floor",
        point: [0, 20],
        segment: [
          [0, 20],
          [64, 20],
        ],
      },
    ],
    evaluationContract: {
      id: "pointing-contract",
      revision: 1,
      requiredPaintQualification: false,
      assertions: [
        {
          id: PERFORMANCE,
          kind: "pointing",
          originAnchor: "rayOrigin",
          throughAnchor: "rayThrough",
          targetRef: "bottleneck",
          maxAngleErrorRad: 0.01,
          forwardOnly: true,
          space: SPACE,
          scope: {
            kind: "interval",
            actorRef: "actor",
            performanceRef: PERFORMANCE,
            intervalRef: "gesture-hold",
            coverage: COVERAGE,
          },
        },
        {
          id: "contact",
          kind: "kinematicContact",
          sourceAnchor: "sole",
          targetRef: "floor",
          maxDistance: 1e-9,
          space: SPACE,
          scope: {
            kind: "interval",
            actorRef: "actor",
            performanceRef: PERFORMANCE,
            intervalRef: WHOLE,
            coverage: COVERAGE,
          },
        },
        {
          id: "crop",
          kind: "noUnpermittedCrop",
          partRef: "hand-art",
          viewport: [0, 0, 64, 64],
          space: SPACE,
          scope: {
            kind: "interval",
            actorRef: "actor",
            performanceRef: PERFORMANCE,
            intervalRef: WHOLE,
            coverage: COVERAGE,
          },
        },
      ],
      patchAuthority: [
        {
          operation: "replace",
          path: "/actors/0/performances/0/tracks/0/keys/2/tick",
          expected: 48000,
          range: [45600, 50400],
        },
      ],
    },
  });
}

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"code/packages/rigging/tests/ik.test.ts","bytes":4511,"sha256":"69c5b96e6484bfd4c3174d2406fdcbd0d10d6054130e27723cefd10da7f4d299","encoding":"utf8"}
~~~~~~~~
import { describe, expect, it } from "vitest";
import { resolveFrame, tick } from "../src/index.js";
import type { Performance } from "../src/schema.js";
import { pointingFixture } from "./fixture.js";

// Adapted from the Steward's independent §14.8 microcase, issue 612 comment 5575228421.
function ikProduction(
  bendSign: 1 | -1,
  target: [number, number],
  extra: Partial<Performance["constraints"][number]> = {},
) {
  const production = pointingFixture();
  const actor = production.actors[0];
  actor.rig.capabilities.push("planar2R");
  actor.rig.bones.push({
    id: "fore",
    parent: "arm",
    bind: {
      translation: [5, 0],
      rotationRad: 0,
      scale: [1, 1],
      reflection: "none",
    },
  });
  actor.rig.anchors.push(
    { id: "elbow", bone: "fore", point: [0, 0] },
    { id: "wrist", bone: "fore", point: [5, 0] },
  );
  const performance = actor.performances[0];
  performance.tracks = [];
  performance.events = performance.events.filter(
    (event) => event.kind === "boundary",
  );
  performance.intervals = performance.intervals.filter(
    (interval) => interval.id === "whole-performance",
  );
  production.evaluationContract.assertions = [];
  production.evaluationContract.patchAuthority = [];
  production.targets.push({
    id: "ik",
    point: [12 + target[0], 20 + target[1]],
  });
  performance.constraints = [
    {
      id: "reach",
      kind: "planar2R",
      upperBone: "arm",
      lowerBone: "fore",
      lengths: [5, 5],
      targetRef: "ik",
      bendSign,
      reachPolicy: "refuse",
      windingReferenceRad: [0, 0],
      order: 0,
      ...extra,
    },
  ];
  return production;
}

describe("planar2R independent conformance", () => {
  it.each([
    [1, [15, 16]],
    [-1, [15, 24]],
  ] as const)(
    "solves the 5/5 links and 6-unit target on branch %s",
    (sign, elbow) => {
      const anchors = resolveFrame(ikProduction(sign, [6, 0]), tick(0))
        .actors[0].anchors;
      expect(anchors.elbow[0]).toBeCloseTo(elbow[0], 12);
      expect(anchors.elbow[1]).toBeCloseTo(elbow[1], 12);
      expect(anchors.wrist[0]).toBeCloseTo(18, 12);
      expect(anchors.wrist[1]).toBeCloseTo(20, 12);
    },
  );
  it("refuses unreachable targets unless clamping is explicitly authored", () => {
    expect(() => resolveFrame(ikProduction(1, [11, 0]), tick(0))).toThrow(
      "IK_UNREACHABLE",
    );
    const frame = resolveFrame(
      ikProduction(1, [11, 0], { reachPolicy: "clampToReachKeepDirection" }),
      tick(0),
    );
    expect(frame.actors[0].diagnostics).toContainEqual({
      code: "IK_REACH_CLAMPED",
      subject: "reach",
    });
    expect(frame.actors[0].anchors.wrist).toEqual([22, 20]);
  });
  it("refuses zero distance rather than inventing a fold direction", () => {
    expect(() => resolveFrame(ikProduction(1, [0, 0]), tick(0))).toThrow(
      "IK_DIRECTION_UNDERDETERMINED",
    );
  });
  it("checks the inner reach annulus for unequal links", () => {
    const input = ikProduction(1, [1, 0], { lengths: [5, 2] });
    expect(() => resolveFrame(input, tick(0))).toThrow("IK_UNREACHABLE");
  });
  it("refuses non-similarity solver frames", () => {
    const input = ikProduction(1, [6, 0]);
    input.actors[0].actorToScene = [2, 0, 0, 1, 0, 0];
    expect(() => resolveFrame(input, tick(0))).toThrow("IK_FRAME_UNSUPPORTED");
  });
  it("refuses scaled links and inconsistent link geometry", () => {
    const scaled = ikProduction(1, [6, 0]);
    scaled.actors[0].rig.bones[1].bind.scale = [2, 2];
    expect(() => resolveFrame(scaled, tick(0))).toThrow(
      "IK_LINK_TRANSFORM_UNSUPPORTED",
    );
    const geometry = ikProduction(1, [6, 0]);
    geometry.actors[0].rig.bones[2].bind.translation = [4, 0];
    expect(() => resolveFrame(geometry, tick(0))).toThrow(
      "IK_LINK_GEOMETRY_INVALID",
    );
  });
  it("enforces joint limits on the selected branch", () => {
    expect(() =>
      resolveFrame(
        ikProduction(1, [6, 0], {
          jointLimits: [
            [0, Math.PI],
            [0, Math.PI],
          ],
        }),
        tick(0),
      ),
    ).toThrow("IK_JOINT_LIMIT");
  });
  it("refuses coupled writes even at different constraint priorities", () => {
    const input = ikProduction(1, [6, 0]);
    const constraints = input.actors[0].performances[0].constraints;
    constraints.push({ ...constraints[0], id: "second-write", order: 1 });
    expect(() => resolveFrame(input, tick(0))).toThrow(
      "CONSTRAINT_WRITE_COLLISION",
    );
  });
});

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"code/packages/rigging/tests/paper.test.ts","bytes":21799,"sha256":"f4805536fae7c001123674d054e5b5fcf46fb7950cd5ca4c44293789ca669635","encoding":"utf8"}
~~~~~~~~
import { mkdtemp, readFile, rm } from "node:fs/promises";
import { tmpdir } from "node:os";
import path from "node:path";
import sharp from "sharp";
import { describe, expect, it } from "vitest";
import {
  applyCandidatePatch,
  admitProduction,
  AuthoredProductionSchema,
  evaluateProduction,
  rational,
  renderResolvedSvg,
  resolveFrame,
  tick,
  type AuthoredProduction,
  type Actor,
} from "../src/index.js";
import { buildProduction, byteDigest } from "../src/node/index.js";
import { protectedContractDigest } from "../src/node/contract.js";

const I = [1, 0, 0, 1, 0, 0];
const placeholder = "sha256:" + "1".repeat(64);
const cut = { kind: "pose-cut", reason: "Authored clip boundary" };
const material = {
  kind: "paper-cutout",
  jointStyle: "concealed-overlap",
  deformation: "rigid",
  maxStretchRatio: 1,
  maxShearCosine: 0,
};
function part(id: string, order: number) {
  return {
    id,
    role: id,
    kind: "rigid-raster",
    bone: "root",
    attachment: I,
    assetRef: id,
    assetDigest: placeholder,
    width: 8,
    height: 8,
    visible: true,
    drawOrder: order,
    fill: "#000000",
  };
}
function drawing(id: string, partRef: string, contacts: boolean) {
  return {
    id,
    partRef,
    bone: "root",
    attachment: I,
    assetRef: id,
    assetDigest: placeholder,
    width: 8,
    height: 8,
    contacts: contacts
      ? [{ id: "grip", point: [2, 2], throughPoint: [3, 2] }]
      : [],
  };
}
function performance() {
  return {
    id: "act",
    interval: [0, 1000],
    segments: [
      {
        id: "play",
        kind: "play",
        destination: [0, 1000],
        sourceTrim: [0, 1000],
        rate: { num: "1", den: "1" },
        repeatCount: 1,
      },
    ],
    tracks: [
      {
        id: "travel",
        bone: "root",
        channel: "translationDelta",
        operation: "replace",
        weight: 1,
        priority: 0,
        interpolation: "linear",
        keys: [
          { id: "start", tick: 0, value: [0, 0] },
          { id: "end", tick: 1000, value: [4, 0] },
        ],
      },
    ],
    constraints: [],
    events: [
      { id: "start", kind: "boundary", edge: "start" },
      { id: "end", kind: "boundary", edge: "end" },
    ],
    intervals: [{ id: "all", startEvent: "start", endEvent: "end" }],
  };
}
function fixture(): AuthoredProduction {
  const hand = {
    id: "quackster",
    actorToScene: [1, 0, 0, 1, 10, 10],
    facing: "down",
    mirrorPermission: false,
    rig: {
      id: "hand-rig",
      revision: 1,
      morphology: "test-paper",
      units: "rig-unit",
      capabilities: ["rigid-raster"],
      bones: [
        {
          id: "root",
          parent: null,
          bind: {
            translation: [0, 0],
            rotationRad: 0,
            scale: [1, 1],
            reflection: "none",
          },
        },
      ],
      parts: [part("back", 0), part("front", 1)],
      anchors: [],
      rotationChannels: [],
    },
    performances: [performance()],
    visuals: {
      drawings: [
        drawing("palm", "back", false),
        drawing("fingers", "front", true),
        drawing("pose", "back", true),
      ],
      regions: [
        {
          id: "hand",
          partRefs: ["back", "front"],
          contactIds: ["grip"],
          initialStateRef: "pieces",
          material,
          boundaryTransition: cut,
          states: [
            {
              id: "pieces",
              representation: "articulated",
              parts: [
                { partRef: "back", visible: true, drawingRef: "palm" },
                { partRef: "front", visible: true, drawingRef: "fingers" },
              ],
            },
            {
              id: "cel",
              representation: "cel",
              parts: [
                { partRef: "back", visible: true, drawingRef: "pose" },
                { partRef: "front", visible: false, drawingRef: "fingers" },
              ],
            },
          ],
        },
      ],
    },
  };
  const staff = {
    ...structuredClone(hand),
    id: "staff",
    rig: {
      ...structuredClone(hand.rig),
      id: "staff-rig",
      parts: [part("shaft", 0)],
    },
    visuals: {
      drawings: [drawing("staff-art", "shaft", true)],
      regions: [
        {
          id: "prop",
          partRefs: ["shaft"],
          contactIds: ["grip"],
          initialStateRef: "shaft",
          material,
          boundaryTransition: cut,
          states: [
            {
              id: "shaft",
              representation: "cel",
              parts: [
                { partRef: "shaft", visible: true, drawingRef: "staff-art" },
              ],
            },
          ],
        },
      ],
    },
  };
  const p = AuthoredProductionSchema.parse({
    schemaVersion: "ducktyper-articulated-production/1",
    profile: "DT-2D-1",
    id: "paper-test",
    revision: 1,
    tenantId: "test",
    projectId: "test",
    ticksPerSecond: 1000,
    delivery: {
      id: "square",
      width: 32,
      height: 32,
      fps: { num: "4", den: "1" },
      interval: [0, 1000],
      originTick: 0,
      sampleOffset: { num: "0", den: "1" },
      sceneToDelivery: I,
      shutter: "none",
    },
    actors: [hand, staff],
    targets: [],
    evaluationContract: {
      id: "contact",
      revision: 1,
      patchAuthority: [],
      requiredPaintQualification: true,
      assertions: [
        {
          id: "moving-grip",
          kind: "registeredContact",
          scope: {
            kind: "interval",
            actorRef: "quackster",
            performanceRef: "act",
            intervalRef: "all",
            coverage: "every-presented-sample-plus-start",
          },
          space: "delivery-pixel",
          source: {
            actorRef: "quackster",
            regionRef: "hand",
            contactRef: "grip",
          },
          target: { actorRef: "staff", regionRef: "prop", contactRef: "grip" },
          maxDistance: 0.000001,
          maxAngleErrorRad: 0.000001,
        },
      ],
    },
    composition: {
      initialOrder: [
        { actorRef: "quackster", partRef: "back" },
        { actorRef: "staff", partRef: "shaft" },
        { actorRef: "quackster", partRef: "front" },
      ],
      events: [],
    },
  });
  p.actors[0].performances[0].visualTracks = [
    {
      id: "grip",
      regionRef: "hand",
      priority: 0,
      keys: [
        {
          id: "swap",
          tick: 500,
          stateRef: "cel",
          transition: {
            kind: "continuous",
            contactIds: ["grip"],
            maxDistance: 0.000001,
            maxAngleErrorRad: 0.000001,
          },
        },
      ],
    },
  ];
  p.actors[0].performances[0].events.push({
    id: "swap",
    kind: "visualKey",
    trackRef: "grip",
    keyRef: "swap",
    segmentRef: "play",
    cycle: 0,
  });
  p.composition!.events.push({
    id: "layer-swap",
    actorRef: "quackster",
    performanceRef: "act",
    eventRef: "swap",
    priority: 0,
    order: [
      { actorRef: "quackster", partRef: "back" },
      { actorRef: "quackster", partRef: "front" },
      { actorRef: "staff", partRef: "shaft" },
    ],
  });
  return p;
}
function selected(
  p: AuthoredProduction,
  time: ReturnType<typeof tick>,
  side?: "at" | "before",
) {
  const f = resolveFrame(p, time, side);
  return {
    state: f.actors[0].regions[0].state.id,
    parts: f.actors[0].parts.map((p) => [p.id, p.assetRef, p.visible]),
    draw: f.drawList,
  };
}
async function painted(p: AuthoredProduction) {
  const rasterAssets = new Map<string, { digest: string; dataUrl: string }>();
  for (const actor of p.actors)
    for (const value of [...actor.rig.parts, ...actor.visuals!.drawings]) {
      if (!("assetRef" in value)) continue;
      const color =
        value.assetRef === "staff-art"
          ? "#00ff00"
          : value.assetRef === "fingers"
            ? "#0000ff"
            : "#ff0000";
      const png = await sharp({
        create: { width: 8, height: 8, channels: 4, background: color },
      })
        .png()
        .toBuffer();
      value.assetDigest = byteDigest(png);
      rasterAssets.set(value.assetRef, {
        digest: value.assetDigest,
        dataUrl: "data:image/png;base64," + png.toString("base64"),
      });
    }
  return { rasterAssets };
}

describe("paper representation and exact visual state", () => {
  it("optimizes only allowed registered state choices under the same protected contract", () => {
    const p = fixture();
    const path = "/actors/0/performances/0/visualTracks/0/keys/0/stateRef";
    p.evaluationContract.visualPatchAuthority = [
      {
        operation: "replace",
        path,
        expected: "cel",
        allowedStateRefs: ["cel", "pieces"],
      },
    ];
    const proposal = {
      expectedRevision: 1,
      operation: "replace",
      path,
      expected: "cel",
      value: "pieces",
    };
    const q = applyCandidatePatch(p, proposal);
    expect(selected(q, tick(500)).state).toBe("pieces");
    expect(protectedContractDigest(admitProduction(q))).toBe(
      protectedContractDigest(admitProduction(p)),
    );
    expect(() =>
      applyCandidatePatch(p, { ...proposal, value: "missing" }),
    ).toThrow("PATCH_RANGE_REFUSED");
    expect(() => applyCandidatePatch(p, { ...proposal, value: 1 })).toThrow(
      "PATCH_RANGE_REFUSED",
    );
    expect(() => applyCandidatePatch(q, proposal)).toThrow(
      "STALE_EXPECTED_PARENT",
    );
    const forged = structuredClone(p);
    forged.evaluationContract.visualPatchAuthority![0].path =
      "/actors/0/visuals/drawings/0/assetRef";
    expect(() => admitProduction(forged)).toThrow(
      "PROTECTED_SUCCESS_CONDITION",
    );
    const changed = structuredClone(p);
    changed.evaluationContract.visualPatchAuthority![0].allowedStateRefs = [
      "cel",
    ];
    expect(protectedContractDigest(admitProduction(changed))).not.toBe(
      protectedContractDigest(admitProduction(p)),
    );
    const broken = structuredClone(p);
    broken.actors[0].visuals!.drawings[1].contacts[0].point = [5, 2];
    expect(
      evaluateProduction(applyCandidatePatch(broken, proposal)).assertions.some(
        (a) => a.verdict === "FAIL",
      ),
    ).toBe(true);
  });

  it("switches image, visibility, representation, registration and scene list at one exact event", () => {
    const p = fixture();
    const pose = p.actors[0].visuals!.drawings.find((d) => d.id === "pose")!;
    pose.attachment = [1, 0, 0, 1, -1, 0];
    pose.contacts[0].point = [3, 2];
    pose.contacts[0].throughPoint = [4, 2];
    expect(selected(p, rational(4999n, 10n)).state).toBe("pieces");
    expect(selected(p, tick(500), "before").state).toBe("pieces");
    expect(selected(p, tick(500)).state).toBe("cel");
    const f = resolveFrame(p, tick(500));
    expect(f.actors[0].registeredContacts[0].point).toEqual([14, 12]);
    expect(f.actors[1].registeredContacts[0].point).toEqual([14, 12]);
    expect(f.actors[0].parts[1].visible).toBe(false);
    expect(f.drawList.at(-1)).toEqual({ actorRef: "staff", partRef: "shaft" });
    expect(
      evaluateProduction(p).assertions.every((a) => a.verdict === "PASS"),
    ).toBe(true);
  });
  it("has identical direct, sequential, backward and repeated requests without epsilon endpoints", () => {
    const p = fixture();
    p.actors[0].performances[0].visualTracks![0].keys[0].tick = 995;
    const expected = resolveFrame(p, rational(999n));
    for (const t of [0, 999, 500, 995, 10, 999]) resolveFrame(p, tick(t));
    expect(resolveFrame(p, tick(999))).toEqual(expected);
    expect(expected.actors[0].regions[0].state.id).toBe("cel");
    expect(selected(p, tick(1000)).state).toBe("pieces");
    expect(selected(p, tick(1000), "before").state).toBe("cel");
  });
  it("resets region state at a loop boundary and retains exact cycle identity", () => {
    const p = fixture();
    delete p.composition;
    const perf = p.actors[0].performances[0];
    perf.interval = [0, 2000];
    perf.segments[0] = {
      id: "play",
      kind: "play",
      destination: [0, 2000],
      sourceTrim: [0, 1000],
      rate: { num: "1", den: "1" },
      repeatCount: 2,
    };
    expect(selected(p, tick(999)).state).toBe("cel");
    expect(selected(p, tick(1000)).state).toBe("pieces");
    expect(selected(p, tick(1000), "before").state).toBe("cel");
    expect(selected(p, tick(1500)).state).toBe("cel");
  });
  it("holds the actual key state on both sides of interior hold times", () => {
    const p = fixture();
    delete p.composition;
    const perf = p.actors[0].performances[0];
    perf.events = perf.events.filter((e) => e.id !== "swap");
    perf.segments = [
      { id: "hold", kind: "hold", destination: [0, 1000], sourceTick: 500 },
    ];
    expect(selected(p, tick(300), "before").state).toBe("cel");
    expect(selected(p, tick(300)).state).toBe("cel");
  });
  it.each([
    [
      "VISUAL_KEY_ORDER",
      (p: AuthoredProduction) =>
        p.actors[0].performances[0].visualTracks![0].keys.push({
          ...p.actors[0].performances[0].visualTracks![0].keys[0],
          id: "duplicate",
        }),
    ],
    [
      "VISUAL_PRIORITY_COLLISION",
      (p: AuthoredProduction) =>
        p.actors[0].performances[0].visualTracks!.push({
          ...p.actors[0].performances[0].visualTracks![0],
          id: "rival",
        }),
    ],
    [
      "DRAWING_MISSING",
      (p: AuthoredProduction) =>
        (p.actors[0].visuals!.regions[0].states[1].parts[0].drawingRef =
          "absent"),
    ],
    [
      "REGION_STATE_INCOMPLETE",
      (p: AuthoredProduction) =>
        p.actors[0].visuals!.regions[0].states[1].parts.pop(),
    ],
    [
      "SCENE_ORDER_INCOMPLETE",
      (p: AuthoredProduction) => p.composition!.initialOrder.pop(),
    ],
    [
      "COMPOSITION_WRITE_COLLISION",
      (p: AuthoredProduction) =>
        p.composition!.events.push({
          ...p.composition!.events[0],
          id: "rival",
        }),
    ],
  ])("refuses %s", (code, mutate) => {
    const p = fixture();
    mutate(p);
    expect(() => admitProduction(p)).toThrow(code);
  });
  it("allows explicit priority and separate cel and articulated regions simultaneously", () => {
    const p = fixture();
    const actor = p.actors[0];
    actor.rig.parts.push({ ...actor.rig.parts[0], id: "head", drawOrder: 2 });
    actor.visuals!.drawings.push({
      ...drawing("head-pose", "head", false),
      attachment: I as [number, number, number, number, number, number],
      contacts: [],
    });
    actor.visuals!.regions.push({
      id: "head",
      partRefs: ["head"],
      contactIds: [],
      initialStateRef: "talk",
      material: actor.visuals!.regions[0].material,
      boundaryTransition: { kind: "pose-cut", reason: "Head exposure" },
      states: [
        {
          id: "talk",
          representation: "cel",
          parts: [{ partRef: "head", visible: true, drawingRef: "head-pose" }],
        },
      ],
    });
    delete p.composition;
    expect(
      resolveFrame(p, tick(0)).actors[0].regions.map(
        (r) => r.state.representation,
      ),
    ).toEqual(["articulated", "cel"]);
    actor.performances[0].visualTracks!.push({
      ...actor.performances[0].visualTracks![0],
      id: "higher",
      priority: 1,
      keys: [
        {
          ...actor.performances[0].visualTracks![0].keys[0],
          stateRef: "pieces",
        },
      ],
    });
    expect(selected(p, tick(500)).state).toBe("pieces");
  });
});

describe("contact, material and protected evidence", () => {
  it("fails moving prop mismatch and changed image-coordinate contact without moving a free anchor", () => {
    const p = fixture();
    p.actors[1].performances[0].tracks[0].keys[1].value = [8, 0];
    expect(
      evaluateProduction(p).assertions.find(
        (a) => a.assertionId === "moving-grip",
      )!.verdict,
    ).toBe("FAIL");
    const q = fixture();
    q.actors[0].visuals!.drawings[2].contacts[0].point = [4, 2];
    const result = evaluateProduction(q);
    expect(
      result.assertions.find(
        (a) =>
          a.assertionId.includes("visual-transition/") &&
          a.samples[0].time.num === "500",
      )!.verdict,
    ).toBe("FAIL");
    expect(result.assertions[0].verdict).toBe("FAIL");
  });
  it("bounds affine stretch between basis directions in a scaled and rotated hierarchy", () => {
    const p = fixture(),
      actor = p.actors[0];
    actor.rig.bones[0].parent = "parent";
    actor.rig.bones.push({
      id: "parent",
      parent: null,
      bind: {
        translation: [0, 0],
        rotationRad: 0,
        scale: [1, 1],
        reflection: "none",
      },
    });
    actor.rig.rotationChannels.push({
      id: "root-rotation",
      bone: "root",
      angleDomain: "unwrapped",
      windingReferenceRad: 0,
    });
    actor.visuals!.regions[0].material = {
      kind: "paper-cutout",
      jointStyle: "unspecified",
      deformation: "declared-affine",
      maxStretchRatio: 1.3,
      maxShearCosine: 1,
    };
    actor.performances[0].tracks.push(
      {
        id: "parent-scale",
        bone: "parent",
        channel: "scaleRatio",
        operation: "replace",
        weight: 1,
        priority: 0,
        interpolation: "linear",
        keys: [{ id: "scale", tick: 0, value: [1.5, 1] }],
      },
      {
        id: "child-turn",
        bone: "root",
        channel: "rotationDelta",
        rotationChannelRef: "root-rotation",
        operation: "replace",
        weight: 1,
        priority: 0,
        interpolation: "linear",
        keys: [{ id: "turn", tick: 0, value: [Math.PI / 4] }],
      },
    );
    // Both columns have length sqrt(1.625), below 1.3; maximum directional stretch is 1.5.
    expect(() => resolveFrame(p, tick(0))).toThrow(
      "PAPER_MATERIAL_OUTSIDE_CONTRACT",
    );
    actor.visuals!.regions[0].material.maxStretchRatio = 1.5;
    expect(() => resolveFrame(p, tick(0))).not.toThrow();
  });
  it("fails required orientation and hidden contact independently of distance", () => {
    const p = fixture();
    p.actors[1].visuals!.drawings[0].contacts[0].throughPoint = [1, 2];
    expect(evaluateProduction(p).assertions[0].samples[0].code).toBe(
      "REGISTERED_CONTACT_ORIENTATION",
    );
    const q = fixture();
    q.actors[0].visuals!.regions[0].states[0].parts[1].visible = false;
    expect(evaluateProduction(q).assertions[0].samples[0].code).toBe(
      "REQUIRED_PAINTED_CONTACT_HIDDEN",
    );
  });
  it("refuses deformation outside paper policy and protects image, registration, timing policy and order identities", () => {
    const p = fixture();
    const base = protectedContractDigest(admitProduction(p));
    for (const mutate of [
      (a: Actor) => {
        a.visuals!.drawings[0].assetDigest = "sha256:" + "2".repeat(64);
      },
      (a: Actor) => {
        a.visuals!.drawings[0].attachment[4] = 1;
      },
      (a: Actor) => {
        a.visuals!.regions[0].boundaryTransition = {
          kind: "pose-cut",
          reason: "Changed policy",
        };
      },
    ]) {
      const q = structuredClone(p);
      mutate(q.actors[0]);
      expect(protectedContractDigest(admitProduction(q))).not.toBe(base);
    }
    p.actors[0].performances[0].tracks.push({
      id: "rubber",
      bone: "root",
      channel: "scaleRatio",
      operation: "replace",
      weight: 1,
      priority: 0,
      interpolation: "linear",
      keys: [{ id: "stretch", tick: 0, value: [2, 1] }],
    });
    expect(() => resolveFrame(p, tick(10))).toThrow(
      "PAPER_MATERIAL_OUTSIDE_CONTRACT",
    );
  });
  it("renders an independently authored prop between one actor's pieces and changes that order atomically", async () => {
    const p = fixture();
    const options = await painted(p);
    const pixel = async (t: number) => {
      const { data, info } = await sharp(
        Buffer.from(renderResolvedSvg(resolveFrame(p, tick(t)), options)),
      )
        .ensureAlpha()
        .raw()
        .toBuffer({ resolveWithObject: true });
      return [
        ...data.subarray(
          (12 * info.width + 14) * 4,
          (12 * info.width + 14) * 4 + 4,
        ),
      ];
    };
    expect(await pixel(0)).toEqual([0, 0, 255, 255]);
    expect(await pixel(500)).toEqual([0, 255, 0, 255]);
  });
  it("builds selected drawings and refuses stale, missing or transparent contact paint", async () => {
    const root = await mkdtemp(path.join(tmpdir(), "paper-build-"));
    try {
      const p = fixture();
      const options = await painted(p);
      await buildProduction(p, path.join(root, "good"), options);
      const f = JSON.parse(
        await readFile(path.join(root, "good/frames/000002.json"), "utf8"),
      ) as { actors: { regions: { state: { id: string } }[] }[] };
      expect(f.actors[0].regions[0].state.id).toBe("cel");
      options.rasterAssets.delete("pose");
      await expect(
        buildProduction(p, path.join(root, "missing"), options),
      ).rejects.toThrow("RASTER_ASSET_MISSING_OR_STALE");
      const q = fixture();
      const b = await painted(q);
      const d = q.actors[0].visuals!.drawings[2];
      const png = await sharp({
        create: { width: 8, height: 8, channels: 4, background: "#00000000" },
      })
        .png()
        .toBuffer();
      d.assetDigest = byteDigest(png);
      b.rasterAssets.set(d.assetRef, {
        digest: d.assetDigest,
        dataUrl: "data:image/png;base64," + png.toString("base64"),
      });
      await expect(
        buildProduction(q, path.join(root, "unpainted"), b),
      ).rejects.toThrow("REGISTERED_CONTACT_UNPAINTED");
    } finally {
      await rm(root, { recursive: true, force: true });
    }
  });
});

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"code/packages/rigging/tests/partition.test.ts","bytes":3722,"sha256":"0b67ff68e32cd1fe0f42d126bea7ea53c5755b274f1e2e61364b417350847a9b","encoding":"utf8"}
~~~~~~~~
import { describe, expect, it } from "vitest";

import {
  constrainHiddenFill,
  partitionCanonicalPixels,
} from "../src/node/partition.js";

const source = () => ({
  width: 3,
  height: 1,
  rgba: new Uint8Array([12, 34, 56, 128, 4, 5, 6, 0, 90, 80, 70, 255]),
});

describe("canonical part ownership", () => {
  it("preserves exact hand, remainder and transparent RGB without scale changes", () => {
    const input = source();
    const result = partitionCanonicalPixels(input, [
      { id: "hand", mask: new Uint8Array([1, 1, 0]) },
    ]);
    expect([...result.parts[1].rgba]).toEqual([
      12, 34, 56, 128, 4, 5, 6, 0, 0, 0, 0, 0,
    ]);
    expect([...result.parts[0].rgba]).toEqual([
      0, 0, 0, 0, 0, 0, 0, 0, 90, 80, 70, 255,
    ]);
    expect([...result.ownership]).toEqual([1, 1, 0]);
    expect(result.receipt.outputs.map((part) => part.visiblePixels)).toEqual([
      1, 1,
    ]);
    result.parts[1].rgba[0] = 255;
    expect(input.rgba[0]).toBe(12);
  });

  it("refuses ambiguous, empty, fractional, and incorrectly sized ownership", () => {
    const part = { id: "hand", mask: new Uint8Array([1, 0, 0]) };
    expect(() => partitionCanonicalPixels(source(), [])).toThrow(
      "PART_COUNT_INVALID",
    );
    expect(() => partitionCanonicalPixels(source(), [part, part])).toThrow(
      "PART_ID_INVALID",
    );
    expect(() =>
      partitionCanonicalPixels(source(), [part, { ...part, id: "arm" }]),
    ).toThrow("PART_OWNERSHIP_OVERLAP");
    for (const mask of [new Uint8Array([0, 1, 0]), new Uint8Array([0, 0, 0])])
      expect(() =>
        partitionCanonicalPixels(source(), [{ ...part, mask }]),
      ).toThrow("PART_EMPTY");
    for (const mask of [new Uint8Array([255, 0, 0]), new Uint8Array(2)])
      expect(() =>
        partitionCanonicalPixels(source(), [{ ...part, mask }]),
      ).toThrow("PART_MASK_INVALID");
    expect(() =>
      partitionCanonicalPixels({ ...source(), width: 1.5 }, [part]),
    ).toThrow("PART_PIXEL_BUDGET");
    expect(() =>
      partitionCanonicalPixels({ ...source(), rgba: new Uint8Array(3) }, [
        part,
      ]),
    ).toThrow("PART_RGBA_SHAPE");
  });
});

describe("hidden fill confinement", () => {
  it("discards a hostile candidate outside the mask, including antialiased art", () => {
    const base = source();
    const candidate = new Uint8Array(12).fill(255);
    const mask = new Uint8Array([0, 1, 0]);
    const result = constrainHiddenFill(base, candidate, mask);
    expect([...result.rgba]).toEqual([
      12, 34, 56, 128, 255, 255, 255, 255, 90, 80, 70, 255,
    ]);
    expect([...base.rgba]).toEqual([
      12, 34, 56, 128, 4, 5, 6, 0, 90, 80, 70, 255,
    ]);
    expect(result.receipt).toMatchObject({
      permittedPixels: 1,
      changedPixels: 1,
      filledPixels: 1,
    });
    expect(constrainHiddenFill(base, candidate, mask).receipt).toEqual(
      result.receipt,
    );
    expect(() =>
      constrainHiddenFill({ ...base, rgba: result.rgba }, candidate, mask),
    ).toThrow("FILL_OVERWRITES_VISIBLE_ART");
  });

  it("refuses visible replacement, empty or soft masks, and mismatched candidate dimensions", () => {
    expect(() =>
      constrainHiddenFill(source(), source().rgba, new Uint8Array([1, 0, 0])),
    ).toThrow("FILL_OVERWRITES_VISIBLE_ART");
    expect(() =>
      constrainHiddenFill(source(), source().rgba, new Uint8Array(3)),
    ).toThrow("FILL_MASK_EMPTY");
    expect(() =>
      constrainHiddenFill(source(), source().rgba, new Uint8Array([0, 128, 0])),
    ).toThrow("PART_MASK_INVALID");
    expect(() =>
      constrainHiddenFill(
        source(),
        new Uint8Array(4),
        new Uint8Array([0, 1, 0]),
      ),
    ).toThrow("PART_RGBA_SHAPE");
  });
});

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"code/packages/rigging/tests/prepare.test.ts","bytes":4776,"sha256":"c5a7d45cb8ddd45d17dff03bbfa191536f82305e9267ac322a82c56ce87fcc10","encoding":"utf8"}
~~~~~~~~
import { mkdtemp, readFile, rm, writeFile } from "node:fs/promises";
import { tmpdir } from "node:os";
import path from "node:path";

import sharp from "sharp";
import { describe, expect, it } from "vitest";

import { byteDigest } from "../src/node/build.js";
import { prepareCels } from "../src/node/prepare.js";

async function frame(top: number): Promise<Buffer> {
  const data = Buffer.alloc(9 * 9 * 4);
  for (let i = 0; i < 81; i++) data.set([255, 0, 255, 255], i * 4);
  for (let y = top; y < top + 3; y++)
    for (let x = 3; x < 6; x++) data.set([0, 160, 80, 255], (y * 9 + x) * 4);
  // An enclosed magenta pixel is source art, not edge-connected key.
  data.set([255, 0, 255, 255], ((top + 1) * 9 + 4) * 4);
  return sharp(data, { raw: { width: 9, height: 9, channels: 4 } })
    .png()
    .toBuffer();
}

async function fixture(root: string) {
  const rest = await frame(4);
  const raised = await frame(2);
  await writeFile(path.join(root, "rest.png"), rest);
  await writeFile(path.join(root, "raised.png"), raised);
  return {
    schemaVersion: "ducktyper-cel-preparation/1",
    id: "curation",
    tenantId: "tenant",
    projectId: "project",
    characterId: "duck",
    actionId: "hop",
    facing: "down",
    sourceMethod: "authored-frames",
    provenanceDigest: byteDigest("source-recipe"),
    frames: [
      { id: "rest", path: "rest.png", digest: byteDigest(rest), sourceTick: 0 },
      {
        id: "raised",
        path: "raised.png",
        digest: byteDigest(raised),
        sourceTick: 100,
      },
    ],
    selection: ["raised", "rest"],
    allowRepeatedPicks: false,
    fps: { num: "12", den: "1" },
    registration: {
      referenceFrame: "rest",
      cell: [16, 16],
      figureHeight: 6,
      baseline: 14,
      centerX: 8,
      resampling: "svg-image-renderer",
      preserveClipMotion: true,
    },
    keying: {
      kind: "border-connected-rgb",
      color: [255, 0, 255],
      maxChannelDistance: 0,
    },
  };
}

describe("headless source curation and preparation", () => {
  it("pins picks by source hash, preserves order and hop displacement, and keys only the border", async () => {
    const root = await mkdtemp(path.join(tmpdir(), "rig-prepare-"));
    try {
      const request = await fixture(root);
      const out = path.join(root, "prepared");
      const manifest = await prepareCels(request, root, out);
      expect(manifest.picks.map((pick) => pick.sourceId)).toEqual([
        "raised",
        "rest",
      ]);
      expect(manifest.transform).toEqual([2, 0, 0, 2, -1, 0]);
      expect(manifest.rigRetargeting).toBe(false);
      const raised = await sharp(path.join(out, "frames/000000.png"))
        .ensureAlpha()
        .raw()
        .toBuffer();
      const rest = await sharp(path.join(out, "frames/000001.png"))
        .ensureAlpha()
        .raw()
        .toBuffer();
      expect(raised[(5 * 16 + 7) * 4 + 3]).toBe(255);
      expect(rest[(5 * 16 + 7) * 4 + 3]).toBe(0);
      const keyed = await sharp(path.join(out, "sources/rest.png"))
        .ensureAlpha()
        .raw()
        .toBuffer();
      expect([...keyed.subarray((5 * 9 + 4) * 4, (5 * 9 + 4) * 4 + 4)]).toEqual(
        [255, 0, 255, 255],
      );
      expect(manifest.picks[0].removedBorderPixels).toBe(72);
      for (const artifact of manifest.artifacts)
        expect(byteDigest(await readFile(path.join(out, artifact.path)))).toBe(
          artifact.digest,
        );
      await expect(prepareCels(request, root, out)).rejects.toThrow("EEXIST");
    } finally {
      await rm(root, { recursive: true, force: true });
    }
  });

  it("rejects missing/empty/duplicate picks, altered sources, and clipping under the fixed registration", async () => {
    const root = await mkdtemp(path.join(tmpdir(), "rig-prepare-refuse-"));
    try {
      const request = await fixture(root);
      const out = path.join(root, "prepared");
      await expect(
        prepareCels({ ...request, selection: [] }, root, out),
      ).rejects.toThrow();
      await expect(
        prepareCels({ ...request, selection: ["absent"] }, root, out),
      ).rejects.toThrow("FRAME_REFERENCE_MISSING");
      await expect(
        prepareCels({ ...request, selection: ["rest", "rest"] }, root, out),
      ).rejects.toThrow("DUPLICATE_PICK");
      await expect(
        prepareCels(
          { ...request, registration: { ...request.registration, centerX: 0 } },
          root,
          out,
        ),
      ).rejects.toThrow("CURATED_FRAME_CLIPPED");
      await writeFile(path.join(root, "rest.png"), "changed");
      await expect(prepareCels(request, root, out)).rejects.toThrow(
        "SOURCE_ARTIFACT_TAMPER",
      );
    } finally {
      await rm(root, { recursive: true, force: true });
    }
  });
});

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"code/packages/rigging/tests/prepared-consumer.test.ts","bytes":10430,"sha256":"fbf8f246114577a697858a5730200ea32ddda3038c857a1e22ee837b8b01c5eb","encoding":"utf8"}
~~~~~~~~
import { mkdtemp, readFile, rm, symlink, writeFile } from "node:fs/promises";
import { tmpdir } from "node:os";
import path from "node:path";

import { canonicalJson, contentHash } from "@sa/run-contract";
import sharp from "sharp";
import { afterEach, describe, expect, it } from "vitest";

import {
  resolvePreparedCelPick,
  type PreparedCelManifest,
} from "../src/cel.js";
import { byteDigest } from "../src/node/build.js";
import { prepareCels } from "../src/node/prepare.js";
import {
  loadPreparedCelBuild,
  verifyPreparedCelBuild,
} from "../src/node/prepared.js";

const roots: string[] = [];
const FIRST_FRAME = "frames/000000.png";
afterEach(async () => {
  await Promise.all(
    roots.splice(0).map((root) => rm(root, { recursive: true, force: true })),
  );
});

async function build() {
  const root = await mkdtemp(path.join(tmpdir(), "cel-consumer-"));
  roots.push(root);
  const frames = [];
  for (const [id, color] of [
    ["a", [220, 40, 50, 255]],
    ["b", [40, 180, 70, 255]],
  ] as const) {
    const raw = Buffer.alloc(6 * 6 * 4);
    for (const [x, y] of [
      [2, 2],
      [3, 2],
      [2, 3],
      [3, 3],
    ])
      raw.set(color, (y * 6 + x) * 4);
    const png = await sharp(raw, { raw: { width: 6, height: 6, channels: 4 } })
      .png()
      .toBuffer();
    await writeFile(path.join(root, id + ".png"), png);
    frames.push({
      id,
      path: id + ".png",
      digest: byteDigest(png),
      sourceTick: id === "a" ? "9007199254740993" : 700,
    });
  }
  const request = {
    schemaVersion: "ducktyper-cel-preparation/1",
    id: "curation",
    tenantId: "tenant",
    projectId: "project",
    characterId: "duck",
    actionId: "hop",
    facing: "down",
    sourceMethod: "authored-frames",
    provenanceDigest: byteDigest("author"),
    frames,
    selection: ["a", "b", "a"],
    allowRepeatedPicks: true,
    fps: { num: "12", den: "1" },
    registration: {
      referenceFrame: "b",
      cell: [8, 8],
      figureHeight: 2,
      baseline: 5,
      centerX: 4,
      resampling: "svg-image-renderer",
      preserveClipMotion: true,
    },
    keying: { kind: "preserve-alpha" },
  };
  const out = path.join(root, "build");
  const manifest = await prepareCels(request, root, out);
  return { root, out, manifest, request };
}

function playback(manifest: PreparedCelManifest) {
  return {
    schemaVersion: "ducktyper-cel-playback/1",
    expectedManifestDigest: manifest.manifestDigest,
    tenantId: "tenant",
    projectId: "project",
    characterId: "duck",
    actionId: "hop",
    facing: "down",
    intent: "EXPERIMENTAL",
    outputFrame: "100",
    actionStartFrame: "100",
    outputFps: { num: "30", den: "1" },
    playbackRate: { num: "1", den: "1" },
    trim: [0, 3],
    loop: "once",
    tail: "none",
  };
}
async function rewrite(out: string, manifest: PreparedCelManifest) {
  const { manifestDigest: _old, ...payload } = manifest;
  const changed = { ...payload, manifestDigest: contentHash(payload) };
  await writeFile(path.join(out, "build.json"), canonicalJson(changed));
  return changed;
}

describe("verified prepared cel consumer", () => {
  it("consumes owned verified bytes after disk and public metadata mutation", async () => {
    const { out, manifest } = await build();
    const loaded = await loadPreparedCelBuild(out, manifest.manifestDigest);
    const expected = await readFile(path.join(out, manifest.picks[0].frame));
    loaded.manifest.picks[0].frame = "wrong.png";
    loaded.request.selection.reverse();
    await writeFile(
      path.join(out, manifest.picks[0].frame),
      "tampered after verification",
    );
    const sample = loaded.sample(playback(manifest))!;
    expect(sample.png.equals(expected)).toBe(true);
    sample.png.fill(0);
    sample.pick.frame = "changed";
    expect(loaded.sample(playback(manifest))!.png.equals(expected)).toBe(true);
    expect(loaded.sample(playback(manifest))!.pick.frame).toBe(FIRST_FRAME);
    await expect(verifyPreparedCelBuild(out)).rejects.toThrow(
      "ARTIFACT_TAMPER",
    );
  });

  it("uses exact action-local 12-to-30 fps sample-and-hold, not rounded ratios", async () => {
    const { manifest } = await build();
    const query = playback(manifest);
    expect(
      [99, 100, 102, 103, 104, 105, 107, 108].map(
        (frame) =>
          resolvePreparedCelPick(manifest, { ...query, outputFrame: frame })
            ?.pick.index ?? null,
      ),
    ).toEqual([null, 0, 0, 1, 1, 2, 2, null]);
    const sample = resolvePreparedCelPick(manifest, {
      ...query,
      outputFrame: 103,
    })!;
    expect(sample.curatedCoordinate).toEqual({ num: "6", den: "5" });
    expect(sample.pick.sourceTick).toBe(700);
    expect(sample.sourceTickTimebase).toBe("UNSPECIFIED");
  });

  it("handles fractional rates, huge origins, explicit repeat, trim and hold", async () => {
    const { manifest } = await build();
    const query = playback(manifest);
    const origin = 900719925474099312345n;
    const exact = {
      ...query,
      actionStartFrame: String(origin),
      outputFrame: String(origin + 5n),
      outputFps: { num: "30000", den: "1001" },
    };
    expect(resolvePreparedCelPick(manifest, exact)!.curatedCoordinate).toEqual({
      num: "1001",
      den: "500",
    });
    expect(resolvePreparedCelPick(manifest, exact)!.pick.index).toBe(2);
    expect(
      resolvePreparedCelPick(manifest, {
        ...query,
        trim: [1, 3],
        outputFrame: 105,
      }),
    ).toBeNull();
    expect(
      resolvePreparedCelPick(manifest, {
        ...query,
        trim: [1, 3],
        outputFrame: 105,
        tail: "last",
      })!.pick.index,
    ).toBe(2);
    expect(
      resolvePreparedCelPick(manifest, {
        ...query,
        trim: [1, 3],
        outputFrame: 105,
        loop: "repeat",
      })!.pick.index,
    ).toBe(1);
    expect(
      resolvePreparedCelPick(manifest, {
        ...query,
        playbackRate: { num: "2", den: "1" },
        outputFrame: 103,
      })!.pick.index,
    ).toBe(2);
  });

  it("refuses authority/qualification scope substitutions and invalid temporal boundaries", async () => {
    const { manifest } = await build();
    const query = playback(manifest);
    for (const patch of [
      { trim: [1, 1] },
      { trim: [0, 4] },
      { outputFrame: 0.5 },
      { outputFps: { num: "0", den: "1" } },
      { playbackRate: { num: "-1", den: "1" } },
      { loop: "repeat", tail: "last" },
      { tenantId: "other" },
      { projectId: "other" },
      { characterId: "other" },
      { actionId: "other" },
      { facing: "other" },
      { intent: "PRODUCTION" },
      { expectedManifestDigest: byteDigest("wrong") },
    ])
      expect(() =>
        resolvePreparedCelPick(manifest, { ...query, ...patch }),
      ).toThrow();
  });

  it.each([
    "request",
    "provenance",
    "scope",
    "pick-order",
    "source-tick",
    "frame-digest",
    "rect",
    "registration",
    "inventory",
    "duplicates",
    "qualification",
  ])("refuses self-rehashed inconsistent %s metadata", async (attack) => {
    const { out, manifest } = await build();
    if (attack === "request") manifest.requestDigest = byteDigest("other");
    if (attack === "provenance")
      manifest.provenanceDigest = byteDigest("other");
    if (attack === "scope") manifest.tenantId = "other";
    if (attack === "pick-order") manifest.picks.reverse();
    if (attack === "source-tick") manifest.picks[0].sourceTick = 5;
    if (attack === "frame-digest")
      manifest.picks[0].frameDigest = byteDigest("other");
    if (attack === "rect") manifest.picks[0].rect[0] = 1;
    if (attack === "registration") manifest.transform[4] += 1;
    if (attack === "inventory") manifest.artifacts.pop();
    if (attack === "duplicates") manifest.artifacts.push(manifest.artifacts[0]);
    if (attack === "qualification")
      Object.assign(manifest, { qualification: "PASS" });
    await rewrite(out, manifest);
    await expect(verifyPreparedCelBuild(out)).rejects.toThrow();
  });

  it("refuses incorrect dimensions even when artifact and manifest hashes are replaced", async () => {
    const { out, manifest } = await build();
    const name = manifest.picks[0].frame;
    const png = await sharp({
      create: { width: 1, height: 1, channels: 4, background: "red" },
    })
      .png()
      .toBuffer();
    await writeFile(path.join(out, name), png);
    const artifact = manifest.artifacts.find((a) => a.path === name)!;
    artifact.bytes = png.length;
    artifact.digest = byteDigest(png);
    manifest.picks[0].frameDigest = artifact.digest;
    await rewrite(out, manifest);
    await expect(verifyPreparedCelBuild(out)).rejects.toThrow(
      "CEL_DIMENSIONS_MISMATCH",
    );
  });

  it("rejects a header-only PNG even with recomputed artifact and manifest hashes", async () => {
    const { out, manifest } = await build();
    const name = manifest.picks[0].frame;
    const bytes = (await readFile(path.join(out, name))).subarray(0, 33);
    await writeFile(path.join(out, name), bytes);
    const artifact = manifest.artifacts.find((item) => item.path === name)!;
    artifact.bytes = bytes.length;
    artifact.digest = byteDigest(bytes);
    manifest.picks[0].frameDigest = artifact.digest;
    await rewrite(out, manifest);
    await expect(verifyPreparedCelBuild(out)).rejects.toThrow();
  });

  it.each([
    "missing-marker",
    "extra-file",
    "path-traversal",
    "symlink-file",
    "symlink-directory",
    "pin",
  ])("refuses incomplete or unsafe %s builds", async (attack) => {
    const { root, out, manifest } = await build();
    if (attack === "missing-marker") await rm(path.join(out, "build.json"));
    if (attack === "extra-file")
      await writeFile(path.join(out, "incomplete.json"), "{}");
    if (attack === "path-traversal") {
      manifest.artifacts[0].path = "../a.png";
      await rewrite(out, manifest);
    }
    if (attack === "symlink-file") {
      await rm(path.join(out, FIRST_FRAME));
      await symlink(path.join(root, "a.png"), path.join(out, FIRST_FRAME));
    }
    if (attack === "symlink-directory") {
      await rm(path.join(out, "frames"), { recursive: true });
      await symlink(root, path.join(out, "frames"));
    }
    await expect(
      verifyPreparedCelBuild(
        out,
        attack === "pin" ? byteDigest("wrong") : undefined,
      ),
    ).rejects.toThrow();
  });
});

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"code/packages/rigging/tests/review-regressions.test.ts","bytes":10176,"sha256":"1b90b4f8cc7c362be99a95f5613752e351233cbc8725e05a986ceba99f23d2bb","encoding":"utf8"}
~~~~~~~~
import { mkdtemp, readFile, rm, writeFile } from "node:fs/promises";
import { tmpdir } from "node:os";
import path from "node:path";
import { contentHash } from "@sa/run-contract";
import sharp from "sharp";
import { afterEach, describe, expect, it } from "vitest";
import {
  admitProduction,
  applyCandidatePatch,
  evaluateProduction,
} from "../src/index.js";
import {
  buildProduction,
  selectBuild,
  verifyBuild,
} from "../src/node/index.js";
import { byteDigest } from "../src/node/build.js";
import { prepareCels } from "../src/node/prepare.js";
import { pointingFixture } from "./fixture.js";
import type { ResolvedFrame } from "../src/resolve.js";
const POLYGON = "rigid-polygon";
const RASTER = "rigid-raster";

// Counterexamples supplied by the independent reviewer on issue 612, comment 5575223158.
const roots: string[] = [];
async function temporary() {
  const root = await mkdtemp(path.join(tmpdir(), "rig-review-"));
  roots.push(root);
  return root;
}
afterEach(async () => {
  await Promise.all(
    roots.splice(0).map((root) => rm(root, { recursive: true, force: true })),
  );
});
function selectionRequest(build: Awaited<ReturnType<typeof buildProduction>>) {
  return {
    schemaVersion: "ducktyper-articulated-selection-request/1",
    tenantId: build.tenantId,
    projectId: build.projectId,
    operationId: "review",
    expectedSelectionDigest: null as string | null,
    expectedSourceDigest: build.sourceDigest,
    expectedContractDigest: build.contractDigest,
    candidateBuildDigest: build.manifestDigest,
  };
}

describe("independent review counterexamples", () => {
  it("fails actual delivery clipping even when the authored viewport is larger, and refuses selection", async () => {
    const input = pointingFixture();
    input.delivery.width = 1;
    input.delivery.height = 1;
    const result = evaluateProduction(input);
    expect(
      result.assertions.find((a) => a.assertionId === "crop")?.verdict,
    ).toBe("FAIL");
    const root = await temporary();
    const out = path.join(root, "build");
    const build = await buildProduction(input, out);
    expect([
      ...(await sharp(path.join(out, "frames/000000.png"))
        .ensureAlpha()
        .raw()
        .toBuffer()),
    ]).toEqual([0, 0, 0, 0]);
    await expect(
      selectBuild(path.join(root, "selection"), out, selectionRequest(build)),
    ).rejects.toThrow("CANDIDATE_NOT_ELIGIBLE");
  });

  it("protects target definitions across selection while retaining authorized timing changes", async () => {
    const input = pointingFixture();
    const root = await temporary();
    const baseline = await buildProduction(input, path.join(root, "base"));
    const store = path.join(root, "selection");
    const first = await selectBuild(
      store,
      path.join(root, "base"),
      selectionRequest(baseline),
    );
    const changed = structuredClone(input);
    changed.revision++;
    changed.targets[0].point = [12, 300];
    const mutant = await buildProduction(changed, path.join(root, "mutant"));
    expect(mutant.contractDigest).not.toBe(baseline.contractDigest);
    await expect(
      selectBuild(store, path.join(root, "mutant"), {
        ...selectionRequest(mutant),
        expectedContractDigest: baseline.contractDigest,
        expectedSelectionDigest: first.selectionDigest,
      }),
    ).rejects.toThrow("SELECTION_INPUT_MISMATCH");
    await expect(
      selectBuild(store, path.join(root, "mutant"), {
        ...selectionRequest(mutant),
        expectedSelectionDigest: first.selectionDigest,
      }),
    ).rejects.toThrow("SELECTION_SCOPE_MISMATCH");
    const patched = applyCandidatePatch(input, {
      expectedRevision: 1,
      operation: "replace",
      path: "/actors/0/performances/0/tracks/0/keys/2/tick",
      expected: 48000,
      value: 48480,
    });
    const authorized = await buildProduction(
      patched,
      path.join(root, "authorized"),
    );
    expect(authorized.contractDigest).toBe(baseline.contractDigest);
    expect(
      (
        await selectBuild(store, path.join(root, "authorized"), {
          ...selectionRequest(authorized),
          expectedSelectionDigest: first.selectionDigest,
        })
      ).revision,
    ).toBe(2);
  });

  it("snapshots source before asynchronous materialization", async () => {
    const input = pointingFixture();
    const original = structuredClone(input);
    const root = await temporary();
    const pending = buildProduction(input, root + "/build");
    input.actors[0].rig.parts[0].fill = "#123456";
    const manifest = await pending;
    expect(
      JSON.parse(await readFile(root + "/build/authored.json", "utf8")),
    ).toEqual(original);
    expect(manifest.sourceDigest).toBe(contentHash(original));
    const frame = JSON.parse(
      await readFile(root + "/build/frames/000000.json", "utf8"),
    ) as ResolvedFrame;
    expect(frame.actors[0].parts[0].fill).toBe(
      original.actors[0].rig.parts[0].fill,
    );
    expect(await verifyBuild(root + "/build")).toEqual(manifest);
  });

  it("snapshots raster binding objects and the binding map before awaiting", async () => {
    const input = pointingFixture();
    const root = await temporary();
    const original = await sharp({
      create: { width: 2, height: 2, channels: 4, background: "#00ff00" },
    })
      .png()
      .toBuffer();
    const binding = {
      digest: byteDigest(original),
      dataUrl: "data:image/png;base64," + original.toString("base64"),
    };
    const part = input.actors[0].rig.parts[0];
    if (part.kind !== POLYGON) throw new Error("fixture polygon required");
    const { vertices: _vertices, ...common } = part;
    input.actors[0].rig.parts[0] = {
      ...common,
      kind: RASTER,
      assetRef: "sprite",
      assetDigest: binding.digest,
      width: 2,
      height: 2,
    };
    const map = new Map([["sprite", binding]]);
    const originalUrl = binding.dataUrl;
    const pending = buildProduction(input, root + "/build", {
      rasterAssets: map,
    });
    binding.dataUrl = "data:image/png;base64,Y2hhbmdlZA==";
    map.clear();
    await pending;
    expect(await readFile(root + "/build/frames/000000.svg", "utf8")).toContain(
      originalUrl,
    );
    await verifyBuild(root + "/build");
  });

  it("snapshots the preparation request before decoding sources", async () => {
    const root = await temporary();
    const data = Buffer.alloc(9 * 9 * 4);
    for (let y = 4; y < 7; y++)
      for (let x = 3; x < 6; x++) data.set([0, 160, 80, 255], (y * 9 + x) * 4);
    const png = await sharp(data, { raw: { width: 9, height: 9, channels: 4 } })
      .png()
      .toBuffer();
    await writeFile(root + "/source.png", png);
    const request = {
      schemaVersion: "ducktyper-cel-preparation/1",
      id: "review",
      tenantId: "t",
      projectId: "p",
      characterId: "duck",
      actionId: "hop",
      facing: "down",
      sourceMethod: "authored-frames",
      provenanceDigest: byteDigest("fixture"),
      frames: [
        {
          id: "rest",
          path: "source.png",
          digest: byteDigest(png),
          sourceTick: 0,
        },
      ],
      selection: ["rest"],
      allowRepeatedPicks: false,
      fps: { num: "12", den: "1" },
      registration: {
        referenceFrame: "rest",
        cell: [16, 16],
        figureHeight: 6,
        baseline: 14,
        centerX: 8,
        resampling: "svg-image-renderer",
        preserveClipMotion: true,
      },
      keying: { kind: "preserve-alpha" },
    };
    const original = structuredClone(request);
    const pending = prepareCels(request, root, root + "/prepared");
    request.registration.centerX = 9;
    const manifest = await pending;
    expect(
      JSON.parse(await readFile(root + "/prepared/request.json", "utf8")),
    ).toEqual(original);
    expect(manifest.requestDigest).toBe(contentHash(original));
    expect(manifest.transform).toEqual([2, 0, 0, 2, -1, 0]);
  });

  it.each([POLYGON, RASTER] as const)(
    "refuses unauthorized %s attachment reflection",
    (kind) => {
      const input = pointingFixture();
      const part = input.actors[0].rig.parts[0];
      if (part.kind !== POLYGON) throw new Error("fixture polygon required");
      part.attachment = [-1, 0, 0, 1, 0, 0];
      if (kind === RASTER) {
        const { vertices: _vertices, ...common } = part;
        input.actors[0].rig.parts[0] = {
          ...common,
          kind,
          assetRef: "sprite",
          assetDigest: byteDigest("sprite"),
          width: 2,
          height: 2,
        };
      }
      expect(() => admitProduction(input)).toThrow("MIRROR_NOT_AUTHORIZED");
      input.actors[0].mirrorPermission = true;
      expect(() => admitProduction(input)).not.toThrow();
    },
  );

  it.each([1e200, 1e-200])(
    "measures pointing without product overflow or underflow at scale %s",
    (scale) => {
      const input = pointingFixture();
      const actor = input.actors[0];
      actor.actorToScene = [1, 0, 0, 1, 0, 0];
      const root = actor.rig.bones.find((b) => b.parent === null)!;
      root.bind.translation = [0, 0];
      actor.rig.anchors.push(
        { id: "large-origin", bone: root.id, point: [0, 0] },
        { id: "large-through", bone: root.id, point: [scale, 0] },
      );
      input.targets.push({ id: "large-target", point: [scale, 2 * scale] });
      input.evaluationContract.assertions = [
        {
          id: "large-point",
          kind: "pointing",
          originAnchor: "large-origin",
          throughAnchor: "large-through",
          targetRef: "large-target",
          maxAngleErrorRad: 0.9,
          forwardOnly: true,
          space: "delivery-pixel",
          scope: {
            kind: "event",
            actorRef: actor.id,
            performanceRef: actor.performances[0].id,
            eventRef: "start",
            reason: "numeric regression",
          },
        },
      ];
      const result = evaluateProduction(input);
      expect(result.verdict).toBe("FAIL");
      expect(result.assertions[0].samples[0].observed).toBeCloseTo(
        Math.atan2(2, 1),
        12,
      );
    },
  );
});

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"code/packages/rigging/tests/selection.test.ts","bytes":5609,"sha256":"6dbde59fea8724dd597a91155e3c2e892c0fedc23c34de7b55950c5cb81e6bc8","encoding":"utf8"}
~~~~~~~~
import { mkdtemp, readFile, rm } from "node:fs/promises";
import { tmpdir } from "node:os";
import path from "node:path";

import { contentHash } from "@sa/run-contract";
import { describe, expect, it } from "vitest";

import { admitProduction, applyCandidatePatch } from "../src/index.js";
import {
  buildProduction,
  compareCandidates,
  readSelection,
  selectBuild,
} from "../src/node/index.js";
import { pointingFixture } from "./fixture.js";

describe("immutable candidate selection", () => {
  it("pins scope and source, keeps history, and refuses a losing concurrent writer", async () => {
    const directory = await mkdtemp(path.join(tmpdir(), "rig-selection-"));
    try {
      const input = pointingFixture();
      const buildDir = path.join(directory, "build");
      const build = await buildProduction(input, buildDir);
      const store = path.join(directory, "selection");
      const request = {
        schemaVersion: "ducktyper-articulated-selection-request/1",
        tenantId: input.tenantId,
        projectId: input.projectId,
        operationId: "select-a",
        expectedSelectionDigest: null,
        expectedSourceDigest: build.sourceDigest,
        expectedContractDigest: build.contractDigest,
        candidateBuildDigest: build.manifestDigest,
      };
      await expect(
        selectBuild(store, buildDir, { ...request, tenantId: "foreign" }),
      ).rejects.toThrow("SELECTION_SCOPE_MISMATCH");
      await expect(
        selectBuild(store, buildDir, {
          ...request,
          expectedSourceDigest: "sha256:" + "0".repeat(64),
        }),
      ).rejects.toThrow("SELECTION_INPUT_MISMATCH");
      const results = await Promise.allSettled([
        selectBuild(store, buildDir, request),
        selectBuild(store, buildDir, { ...request, operationId: "select-b" }),
      ]);
      expect(
        results.filter((result) => result.status === "fulfilled"),
      ).toHaveLength(1);
      expect(
        results.filter((result) => result.status === "rejected"),
      ).toHaveLength(1);
      const selected = (await readSelection(store))!;
      expect(selected.acceptance).toBe("GEOMETRIC_DRAFT");
      expect(selected.productionPaintQualification).toBe("UNKNOWN");
      expect(selected.revision).toBe(1);
      expect(
        JSON.parse(
          await readFile(
            path.join(
              store,
              "history",
              selected.selectionDigest.slice(7) + ".json",
            ),
            "utf8",
          ),
        ),
      ).toEqual(selected);
      await expect(selectBuild(store, buildDir, request)).rejects.toThrow(
        "STALE_SELECTION",
      );
      expect(await readSelection(store)).toEqual(selected);
    } finally {
      await rm(directory, { recursive: true, force: true });
    }
  });

  it("retains UNKNOWN evidence and never selects an unqualified required paint claim", async () => {
    const directory = await mkdtemp(path.join(tmpdir(), "rig-unknown-"));
    try {
      const input = pointingFixture();
      input.evaluationContract.requiredPaintQualification = true;
      const buildDir = path.join(directory, "build");
      const build = await buildProduction(input, buildDir);
      await expect(
        selectBuild(path.join(directory, "selection"), buildDir, {
          schemaVersion: "ducktyper-articulated-selection-request/1",
          tenantId: input.tenantId,
          projectId: input.projectId,
          operationId: "select",
          expectedSelectionDigest: null,
          expectedSourceDigest: build.sourceDigest,
          expectedContractDigest: build.contractDigest,
          candidateBuildDigest: build.manifestDigest,
        }),
      ).rejects.toThrow("CANDIDATE_NOT_ELIGIBLE");
    } finally {
      await rm(directory, { recursive: true, force: true });
    }
  });
});

describe("untrusted optimization input", () => {
  const patch = {
    expectedRevision: 1,
    operation: "replace",
    path: "/actors/0/performances/0/tracks/0/keys/2/tick",
    expected: 48000,
    value: 48480,
  };
  it("compares against the exact parent and preserves protected evidence scope", () => {
    const input = pointingFixture();
    const proposals = [
      { id: "timing", expectedSourceDigest: contentHash(input), patch },
    ];
    const result = compareCandidates(input, proposals);
    expect(result[0].evaluation.verdict).toBe("PASS");
    expect(result[0].authored.evaluationContract).toEqual(
      input.evaluationContract,
    );
    input.revision += 1;
    expect(() => compareCandidates(input, proposals)).toThrow(
      "STALE_EXPECTED_PARENT",
    );
  });
  it("rejects extra patch fields, unordered grants, unknown capabilities and camera mirroring", () => {
    expect(() =>
      applyCandidatePatch(pointingFixture(), {
        ...patch,
        overrideContract: true,
      }),
    ).toThrow("PATCH_INVALID");
    const unordered = pointingFixture();
    unordered.evaluationContract.patchAuthority[0].range = [10, 0];
    expect(() => admitProduction(unordered)).toThrow("PATCH_RANGE_INVALID");
    const unsupported = pointingFixture();
    expect(() =>
      admitProduction({
        ...unsupported,
        actors: [
          {
            ...unsupported.actors[0],
            rig: { ...unsupported.actors[0].rig, capabilities: ["physics"] },
          },
        ],
      }),
    ).toThrow("IR_INVALID");
    const mirrored = pointingFixture();
    mirrored.actors[0].mirrorPermission = false;
    mirrored.delivery.sceneToDelivery[0] = -1;
    expect(() => admitProduction(mirrored)).toThrow("MIRROR_NOT_AUTHORIZED");
  });
});

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"code/packages/rigging/package.json","bytes":737,"sha256":"ad17820f9c425b3a40148a293a507daeb59175576d2e27438bb077e7f5bad2da","encoding":"utf8"}
~~~~~~~~
{
  "name": "@sa/rigging",
  "version": "0.1.0",
  "private": true,
  "type": "module",
  "description": "Explicit articulated-production contracts and deterministic shared pose resolution.",
  "main": "./src/index.ts",
  "types": "./src/index.ts",
  "exports": {
    ".": "./src/index.ts",
    "./node": "./src/node/index.ts"
  },
  "scripts": {
    "typecheck": "tsc -p tsconfig.json --noEmit",
    "lint": "eslint . --max-warnings=0",
    "lint:ci": "ESLINT_STRICT=1 eslint . --max-warnings=0",
    "test": "vitest run"
  },
  "dependencies": {
    "zod": "^3.23.0",
    "@sa/run-contract": "*",
    "sharp": "^0.33.0"
  },
  "devDependencies": {
    "@types/node": "^22.0.0",
    "typescript": "^5.8.3",
    "vitest": "^2.1.0"
  }
}

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"code/packages/episode-ir/src/articulated.ts","bytes":9950,"sha256":"e19867a14dbf43108235227137a2f75910f8a2f05c7c4cb02cda1a0a3a098862","encoding":"utf8"}
~~~~~~~~
import { z } from "zod";
import {
  AuthoredProductionSchema,
  admitProduction,
  add,
  compare,
  divide,
  frameTime,
  fromJson,
  multiply,
  renderResolvedSvg,
  resolveFrame,
  subtract,
  tick,
  toJson,
  type RasterBinding,
} from "@sa/rigging";

import {
  ArticulatedSpeechSchema,
  lowerArticulatedSpeech,
  type ArticulatedAudioTiming,
  verifyArticulatedSpeechTimeline,
  type ArticulatedVoiceTiming,
} from "./articulated-speech";

import { verifyArticulatedAudioDuration } from "./articulated-audio";

const inlineImage =
  /^data:image\/(png|jpeg|webp);base64,([A-Za-z0-9+/]{4})*([A-Za-z0-9+/]{2}==|[A-Za-z0-9+/]{3}=)?$/;

/** Authored transport only. Neither parsing nor UNKNOWN qualification authorizes paint. */
export const MomentArticulatedSchema = z
  .object({
    schemaVersion: z.literal("ducktyper-episode-articulated/1"),
    intent: z.literal("EXPERIMENTAL"),
    qualification: z.literal("UNKNOWN"),
    castOwnership: z.literal("whole-moment"),
    production: AuthoredProductionSchema,
    speech: ArticulatedSpeechSchema.optional(),
    rasterAssets: z
      .array(
        z
          .object({
            assetRef: z
              .string()
              .regex(/^[A-Za-z0-9][A-Za-z0-9_.-]*$/)
              .max(160),
            digest: z.string().regex(/^sha256:[0-9a-f]{64}$/),
            dataUrl: z
              .string()
              .max(24 * 1024 * 1024)
              .regex(inlineImage),
          })
          .strict(),
      )
      .max(256),
  })
  .strict();
export type MomentArticulated = z.infer<typeof MomentArticulatedSchema>;

export interface ArticulatedMomentTiming {
  startMs: number;
  endMs: number;
  durationMs: number;
  characters: readonly unknown[];
  audio?: ArticulatedAudioTiming;
}
export interface ArticulatedComposition {
  width: number;
  height: number;
  fps: number;
  experimentalArticulated?: boolean;
}

function requireValue(condition: unknown, code: string): asserts condition {
  if (!condition) throw new Error(code);
}

/** Global coverage checks for every entry point that can select an episode moment. */
export function admitArticulatedEpisodeTimeline(episode: {
  meta: { totalDurationMs: number };
  audioTimeline?: readonly ArticulatedVoiceTiming[];
  moments: readonly (ArticulatedMomentTiming & {
    id: string;
    articulated?: unknown;
  })[];
}): void {
  for (const moment of episode.moments) {
    if (moment.articulated === undefined) continue;
    const authored = z
      .object({ speech: ArticulatedSpeechSchema.optional() })
      .parse(moment.articulated);
    if (authored.speech)
      verifyArticulatedSpeechTimeline(
        authored.speech,
        moment.id,
        moment.startMs,
        moment.durationMs,
        episode.audioTimeline ?? [],
      );
    requireValue(
      Number.isSafeInteger(episode.meta.totalDurationMs) &&
        moment.endMs <= episode.meta.totalDurationMs,
      `ARTICULATED_CONTENT_COVERAGE_MISMATCH: ${moment.id}`,
    );
    for (const other of episode.moments) {
      if (other === moment) continue;
      requireValue(
        other.id !== moment.id,
        `ARTICULATED_MOMENT_ID_CONFLICT: ${moment.id}`,
      );
      requireValue(
        other.endMs <= moment.startMs || other.startMs >= moment.endMs,
        `ARTICULATED_MOMENT_OVERLAP: ${moment.id}`,
      );
    }
  }
}

/** Synchronous identity-clock admission, also usable at compile time. */
export function admitArticulatedMoment(
  input: unknown,
  timing: ArticulatedMomentTiming,
  composition: ArticulatedComposition,
) {
  requireValue(
    composition.experimentalArticulated === true,
    "ARTICULATED_EXPERIMENTAL_OPT_IN_REQUIRED",
  );
  const moment = MomentArticulatedSchema.parse(input);
  // Both parsers copy. No reference to the caller's authored object survives admission.
  lowerArticulatedSpeech(
    moment.production,
    moment.speech,
    timing.audio,
    timing.durationMs,
  );
  const production = admitProduction(moment.production);
  const delivery = production.delivery;
  requireValue(
    timing.characters.length === 0,
    "ARTICULATED_CAST_OWNERSHIP_CONFLICT",
  );
  requireValue(
    [timing.startMs, timing.endMs, timing.durationMs].every(
      Number.isSafeInteger,
    ) &&
      timing.startMs >= 0 &&
      timing.durationMs > 0 &&
      timing.endMs - timing.startMs === timing.durationMs,
    "ARTICULATED_MOMENT_TIMING_INVALID",
  );
  requireValue(
    Number.isSafeInteger(composition.fps) &&
      composition.fps > 0 &&
      delivery.width === composition.width &&
      delivery.height === composition.height &&
      compare(fromJson(delivery.fps), tick(composition.fps)) === 0,
    "ARTICULATED_DELIVERY_MISMATCH",
  );
  const firstFrame = divide(
    multiply(tick(timing.startMs), tick(composition.fps)),
    tick(1000),
  );
  const frameCount = divide(
    multiply(tick(timing.durationMs), tick(composition.fps)),
    tick(1000),
  );
  requireValue(
    firstFrame.den === 1n && frameCount.den === 1n,
    "ARTICULATED_FRAME_GRID_MISMATCH",
  );
  requireValue(
    firstFrame.num + frameCount.num <= BigInt(Number.MAX_SAFE_INTEGER),
    "ARTICULATED_FRAME_RANGE_INVALID",
  );
  requireValue(
    compare(
      add(tick(delivery.originTick), fromJson(delivery.sampleOffset)),
      tick(delivery.interval[0]),
    ) === 0 &&
      compare(
        subtract(tick(delivery.interval[1]), tick(delivery.interval[0])),
        divide(
          multiply(tick(timing.durationMs), tick(production.ticksPerSecond)),
          tick(1000),
        ),
      ) === 0,
    "ARTICULATED_SOURCE_INTERVAL_MISMATCH",
  );
  const required = new Map<string, string>();
  for (const actor of production.actors)
    for (const part of [
      ...actor.rig.parts,
      ...(actor.visuals?.drawings ?? []),
    ]) {
      if (!("assetRef" in part)) continue;
      requireValue(
        !required.has(part.assetRef) ||
          required.get(part.assetRef) === part.assetDigest,
        "ARTICULATED_ASSET_REFERENCE_CONFLICT",
      );
      required.set(part.assetRef, part.assetDigest);
    }
  const supplied = new Set<string>();
  let encodedBytes = 0;
  for (const asset of moment.rasterAssets) {
    requireValue(
      !supplied.has(asset.assetRef) &&
        required.get(asset.assetRef) === asset.digest,
      "ARTICULATED_ASSET_INVENTORY_MISMATCH",
    );
    supplied.add(asset.assetRef);
    encodedBytes += asset.dataUrl.length;
  }
  requireValue(
    required.size === supplied.size,
    "ARTICULATED_ASSET_INVENTORY_MISMATCH",
  );
  requireValue(
    encodedBytes <= 64 * 1024 * 1024,
    "ARTICULATED_ASSET_BUDGET_EXCEEDED",
  );
  return {
    moment,
    production,
    firstFrame: Number(firstFrame.num),
    frameCount: Number(frameCount.num),
  };
}

/**
 * Verify raw raster bytes before returning a playback closure. Browser and Node share
 * this admission; no caller-provided "verified" flag is trusted. Returned SVGs are
 * immutable strings and the closure never re-reads the input or a network resource.
 */
export async function createArticulatedPlayback(
  input: unknown,
  timing: ArticulatedMomentTiming,
  composition: ArticulatedComposition,
) {
  const admitted = admitArticulatedMoment(input, timing, composition);
  const rasterAssets = new Map<string, RasterBinding>();
  if (admitted.moment.speech) {
    const speech = admitted.moment.speech;
    const encoded = speech.audioDataUrl.slice(
      speech.audioDataUrl.indexOf(",") + 1,
    );
    const raw = atob(encoded);
    requireValue(
      raw.length > 0 && btoa(raw) === encoded,
      "ARTICULATED_AUDIO_ENCODING_INVALID",
    );
    const bytes = Uint8Array.from(raw, (char) => char.charCodeAt(0));
    const digest = await globalThis.crypto.subtle.digest("SHA-256", bytes);
    const actual =
      "sha256:" +
      Array.from(new Uint8Array(digest), (byte) =>
        byte.toString(16).padStart(2, "0"),
      ).join("");
    requireValue(
      actual === speech.audioDigest,
      "ARTICULATED_AUDIO_DIGEST_MISMATCH",
    );
    await verifyArticulatedAudioDuration(
      bytes,
      speech.audioDataUrl.startsWith("data:audio/wav;")
        ? "audio/wav"
        : "audio/mpeg",
      speech.durationMs,
    );
  }
  for (const asset of admitted.moment.rasterAssets) {
    const encoded = asset.dataUrl.slice(asset.dataUrl.indexOf(",") + 1);
    const raw = atob(encoded);
    requireValue(
      raw.length > 0 && btoa(raw) === encoded,
      "ARTICULATED_ASSET_ENCODING_INVALID",
    );
    const bytes = Uint8Array.from(raw, (char) => char.charCodeAt(0));
    const hash = await globalThis.crypto.subtle.digest("SHA-256", bytes);
    const digest =
      "sha256:" +
      Array.from(new Uint8Array(hash), (byte) =>
        byte.toString(16).padStart(2, "0"),
      ).join("");
    requireValue(digest === asset.digest, "ARTICULATED_ASSET_DIGEST_MISMATCH");
    rasterAssets.set(asset.assetRef, { digest, dataUrl: asset.dataUrl });
  }
  return {
    qualification: "UNKNOWN" as const,
    speech: admitted.moment.speech
      ? Object.freeze({
          dataUrl: admitted.moment.speech.audioDataUrl,
          durationMs: admitted.moment.speech.durationMs,
          firstFrame: admitted.firstFrame,
        })
      : null,
    sample(outputFrame: number) {
      requireValue(
        Number.isSafeInteger(outputFrame) && outputFrame >= 0,
        "ARTICULATED_FRAME_INVALID",
      );
      const local = outputFrame - admitted.firstFrame;
      if (local < 0 || local >= admitted.frameCount) return null;
      const { delivery, ticksPerSecond } = admitted.production;
      const time = frameTime(
        local,
        ticksPerSecond,
        delivery.fps,
        delivery.originTick,
        delivery.sampleOffset,
      );
      const frame = resolveFrame(admitted.production, time);
      return {
        sourceTime: toJson(time),
        qualification: "UNKNOWN" as const,
        svg: renderResolvedSvg(frame, { rasterAssets }),
      };
    },
  };
}

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"code/packages/episode-ir/tests/unit/articulated.test.ts","bytes":9504,"sha256":"e4050ef6fb5941ec5dee0e7fa2ceb6839003201bfb1f7f00e90ab818a6d31f8c","encoding":"utf8"}
~~~~~~~~
import { createHash } from "node:crypto";
import { describe, expect, it } from "vitest";
import { createRiggingExample } from "@sa/rigging";
import {
  createArticulatedPlayback,
  MomentArticulatedSchema,
} from "../../src/articulated";

const RASTER_KIND = "rigid-raster";

function fixture() {
  const production = createRiggingExample("duck", "square");
  return {
    schemaVersion: "ducktyper-episode-articulated/1" as const,
    intent: "EXPERIMENTAL" as const,
    qualification: "UNKNOWN" as const,
    castOwnership: "whole-moment" as const,
    production,
    rasterAssets: [] as { assetRef: string; digest: string; dataUrl: string }[],
  };
}
const timing = { startMs: 1000, endMs: 3000, durationMs: 2000, characters: [] };
const composition = {
  width: 512,
  height: 512,
  fps: 30,
  experimentalArticulated: true,
};

describe("articulated episode identity-clock admission", () => {
  it("admits and plays replacement drawings through the actual episode consumer", async () => {
    const input = fixture();
    const encoded =
      "iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mP8/x8AAwMCAO+aXioAAAAASUVORK5CYII=";
    const digest =
      "sha256:" +
      createHash("sha256").update(Buffer.from(encoded, "base64")).digest("hex");
    const actor = input.production.actors[0];
    actor.rig.capabilities.push(RASTER_KIND);
    const bone = actor.rig.bones[0].id;
    actor.rig.parts.push({
      id: "mouth",
      role: "mouth",
      drawOrder: 999,
      visible: true,
      fill: "#ffffff",
      kind: RASTER_KIND,
      bone,
      attachment: [1, 0, 0, 1, 0, 0],
      assetRef: "closed",
      assetDigest: digest,
      width: 1,
      height: 1,
    });
    actor.visuals = {
      drawings: [
        {
          id: "open",
          partRef: "mouth",
          bone,
          attachment: [1, 0, 0, 1, 2, 0],
          assetRef: "open",
          assetDigest: digest,
          width: 1,
          height: 1,
          contacts: [],
        },
      ],
      regions: [
        {
          id: "mouth",
          partRefs: ["mouth"],
          contactIds: [],
          initialStateRef: "closed",
          boundaryTransition: {
            kind: "pose-cut",
            reason: "Authored mouth exposures",
          },
          material: {
            kind: "paper-cutout",
            jointStyle: "unspecified",
            deformation: "rigid",
            maxStretchRatio: 1,
            maxShearCosine: 0,
          },
          states: [
            {
              id: "closed",
              representation: "articulated",
              parts: [{ partRef: "mouth", visible: true, drawingRef: null }],
            },
            {
              id: "open",
              representation: "cel",
              parts: [{ partRef: "mouth", visible: true, drawingRef: "open" }],
            },
          ],
        },
      ],
    };
    actor.performances[0].visualTracks = [
      {
        id: "mouth",
        regionRef: "mouth",
        priority: 0,
        keys: [
          {
            id: "open",
            tick: 24000,
            stateRef: "open",
            transition: { kind: "pose-cut", reason: "Mouth exposure" },
          },
        ],
      },
    ];
    input.rasterAssets = ["closed", "open"].map((assetRef) => ({
      assetRef,
      digest,
      dataUrl: "data:image/png;base64," + encoded,
    }));
    const playback = await createArticulatedPlayback(
      input,
      timing,
      composition,
    );
    const first = playback.sample(30)!.svg,
      changed = playback.sample(45)!.svg;
    expect(first).toContain('data-part="mouth"');
    expect(changed).toContain(encoded);
    expect(changed).not.toEqual(first);
    expect(playback.sample(30)!.svg).toEqual(first);
    input.rasterAssets.pop();
    await expect(
      createArticulatedPlayback(input, timing, composition),
    ).rejects.toThrow("ARTICULATED_ASSET_INVENTORY_MISMATCH");
  });

  it("keeps fractional source ticks exact and refuses unbound visible speech", async () => {
    const input = fixture();
    input.production.ticksPerSecond = 1;
    input.production.delivery.interval = [0, 2];
    const playback = await createArticulatedPlayback(
      input,
      timing,
      composition,
    );
    expect(playback.sample(31)?.sourceTime).toEqual({ num: "1", den: "30" });
    await expect(
      createArticulatedPlayback(
        fixture(),
        { ...timing, audio: { kind: "speech" } },
        composition,
      ),
    ).rejects.toThrow("ARTICULATED_SPEECH_BINDING_REQUIRED");
  });

  it("samples exact source ticks on the episode grid, with half-open moment bounds", async () => {
    const playback = await createArticulatedPlayback(
      fixture(),
      timing,
      composition,
    );
    expect(playback.sample(29)).toBeNull();
    expect(playback.sample(30)?.sourceTime).toEqual({ num: "0", den: "1" });
    expect(playback.sample(31)?.sourceTime).toEqual({ num: "1600", den: "1" });
    expect(playback.sample(89)?.sourceTime).toEqual({ num: "94400", den: "1" });
    expect(playback.sample(90)).toBeNull();
    expect(playback.sample(30)?.svg).toContain('data-actor="performer"');
    expect(playback.sample(30)?.svg).not.toBe(playback.sample(45)?.svg);
    expect(() => playback.sample(1.5)).toThrow("ARTICULATED_FRAME_INVALID");
  });

  it("owns source and timing before the first async continuation", async () => {
    const input = fixture();
    const mutableTiming = { ...timing };
    const pending = createArticulatedPlayback(
      input,
      mutableTiming,
      composition,
    );
    input.production.actors[0].rig.parts[0].fill = "#123456";
    mutableTiming.startMs = 9000;
    const playback = await pending;
    expect(playback.sample(30)?.svg).not.toContain("#123456");
    expect(playback.sample(30)?.sourceTime).toEqual({ num: "0", den: "1" });
  });

  it.each([
    [
      "opt-in",
      {},
      { experimentalArticulated: false },
      "ARTICULATED_EXPERIMENTAL_OPT_IN_REQUIRED",
    ],
    ["cast", { characters: [{}] }, {}, "ARTICULATED_CAST_OWNERSHIP_CONFLICT"],
    [
      "zero duration",
      { endMs: 1000, durationMs: 0 },
      {},
      "ARTICULATED_MOMENT_TIMING_INVALID",
    ],
    [
      "inconsistent duration",
      { endMs: 4000 },
      {},
      "ARTICULATED_MOMENT_TIMING_INVALID",
    ],
    [
      "off-grid start",
      { startMs: 1001, endMs: 3001 },
      {},
      "ARTICULATED_FRAME_GRID_MISMATCH",
    ],
    [
      "off-grid end",
      { endMs: 3001, durationMs: 2001 },
      {},
      "ARTICULATED_FRAME_GRID_MISMATCH",
    ],
    [
      "short interval",
      { endMs: 2000, durationMs: 1000 },
      {},
      "ARTICULATED_SOURCE_INTERVAL_MISMATCH",
    ],
    ["ratio override", {}, { height: 1920 }, "ARTICULATED_DELIVERY_MISMATCH"],
    ["fps override", {}, { fps: 24 }, "ARTICULATED_DELIVERY_MISMATCH"],
  ])("refuses %s", async (_name, timingDelta, compositionDelta, error) => {
    await expect(
      createArticulatedPlayback(
        fixture(),
        { ...timing, ...timingDelta },
        { ...composition, ...compositionDelta },
      ),
    ).rejects.toThrow(error);
  });

  it("refuses hidden source offsets and undeclared production qualification", async () => {
    const input = fixture();
    input.production.delivery.sampleOffset = { num: "1", den: "2" };
    await expect(
      createArticulatedPlayback(input, timing, composition),
    ).rejects.toThrow("ARTICULATED_SOURCE_INTERVAL_MISMATCH");
    expect(
      MomentArticulatedSchema.safeParse({ ...fixture(), intent: "PRODUCTION" })
        .success,
    ).toBe(false);
    expect(
      MomentArticulatedSchema.safeParse({ ...fixture(), qualification: "PASS" })
        .success,
    ).toBe(false);
    expect(
      MomentArticulatedSchema.safeParse({ ...fixture(), camera: "auto" })
        .success,
    ).toBe(false);
  });

  it("verifies raster bytes and owns bindings while digest work is pending", async () => {
    const input = fixture();
    const encoded =
      "iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mP8/x8AAwMCAO+aXioAAAAASUVORK5CYII=";
    const digest =
      "sha256:" +
      createHash("sha256").update(Buffer.from(encoded, "base64")).digest("hex");
    const first = input.production.actors[0].rig.parts[0];
    input.production.actors[0].rig.capabilities.push(RASTER_KIND);
    input.production.actors[0].rig.parts.push({
      id: "test-raster",
      role: "test",
      drawOrder: 999,
      visible: true,
      fill: "#ffffff",
      kind: RASTER_KIND,
      bone: input.production.actors[0].rig.bones[0].id,
      attachment: [1, 0, 0, 1, 0, 0],
      assetRef: "test-image",
      assetDigest: digest,
      width: 1,
      height: 1,
    });
    input.rasterAssets.push({
      assetRef: "test-image",
      digest,
      dataUrl: `data:image/png;base64,${encoded}`,
    });
    const pending = createArticulatedPlayback(input, timing, composition);
    input.rasterAssets[0].dataUrl = "data:image/png;base64,YmFk";
    first.fill = "#123456";
    const playback = await pending;
    expect(playback.sample(30)?.svg).toContain(encoded);
    expect(playback.sample(30)?.svg).not.toContain("#123456");
    await expect(
      createArticulatedPlayback(input, timing, composition),
    ).rejects.toThrow("ARTICULATED_ASSET_DIGEST_MISMATCH");
    input.rasterAssets = [];
    await expect(
      createArticulatedPlayback(input, timing, composition),
    ).rejects.toThrow("ARTICULATED_ASSET_INVENTORY_MISMATCH");
  });
});

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"code/packages/cli/src/commands/rigging.ts","bytes":9228,"sha256":"855823509550e3aa0b5d84b1c0c207f8fb1f1bff83549f863a4cf880c91361fd","encoding":"utf8"}
~~~~~~~~
import { readFile, writeFile } from "node:fs/promises";
import path from "node:path";

import {
  admitProduction,
  applyCandidatePatch,
  createRiggingExample,
  evaluateProduction,
  renderResolvedSvg,
  resolveFrame,
  tick,
} from "@sa/rigging";
import {
  loadRasterInventory,
  buildProduction,
  verifyBuild,
  selectBuild,
  compareCandidates,
} from "@sa/rigging/node";

import { checkFailure, ok, usageError } from "../outcome.js";
import { flagString, requireFlag } from "../run.js";
import type { CommandContext, CommandDefinition } from "../types.js";

async function runRigging(ctx: CommandContext) {
  const action = ctx.positionals[0];
  if (
    ctx.positionals.length !== 1 ||
    ![
      "inspect",
      "resolve",
      "render",
      "evaluate",
      "patch",
      "freeze",
      "verify",
      "select",
      "compare",
    ].includes(action)
  ) {
    return usageError(
      "Usage: dt rigging inspect|resolve|render|evaluate|patch|freeze|verify|select|compare --input=<path>",
    );
  }
  const input = requireFlag(ctx, "input");
  if (!input.ok) return input.outcome;
  const inputPath = path.resolve(ctx.repoRoot, input.value);
  const output = flagString(ctx, "output");
  const outputPath = output ? path.resolve(ctx.repoRoot, output) : null;
  if (
    ["render", "freeze", "patch", "select", "compare"].includes(action) &&
    !outputPath
  ) {
    return usageError("--output is required for " + action);
  }
  if (ctx.global.dryRun)
    return ok("dry-run: rigging operation not executed", {
      action,
      inputPath,
      outputPath,
    });
  try {
    if (action === "select" || action === "compare")
      return await runSelection(ctx, action, inputPath, outputPath!);
    return await executeRigging(ctx, action, inputPath, outputPath);
  } catch (error) {
    return checkFailure(error instanceof Error ? error.message : String(error));
  }
}

async function executeRigging(
  ctx: CommandContext,
  action: string,
  inputPath: string,
  outputPath: string | null,
) {
  if (action === "verify")
    return ok(
      "Build artifact hashes verified",
      await verifyBuild(inputPath, flagString(ctx, "expected-digest")),
    );
  const document: unknown = JSON.parse(await readFile(inputPath, "utf8"));
  if (action === "inspect") {
    const admitted = admitProduction(document);
    return ok("Articulated input admitted", {
      profile: admitted.profile,
      actors: admitted.actors.map((actor) => ({
        id: actor.id,
        morphology: actor.rig.morphology,
        bones: actor.rig.bones.length,
        parts: actor.rig.parts.length,
        performances: actor.performances.map((performance) => performance.id),
      })),
      productionPaintQualification: "UNKNOWN",
    });
  }
  const inventory = flagString(ctx, "assets");
  const options =
    inventory && ["freeze", "render"].includes(action)
      ? await loadRasterInventory(path.resolve(ctx.repoRoot, inventory))
      : {};
  if (action === "freeze")
    return ok(
      "Immutable articulated build materialized",
      await buildProduction(document, outputPath!, options),
    );
  if (action === "evaluate") {
    const evaluation = evaluateProduction(document);
    return evaluation.verdict === "PASS"
      ? ok("Scoped geometric assertions passed", evaluation)
      : checkFailure("Evaluation: " + evaluation.verdict, evaluation);
  }
  if (action === "patch") {
    const patchFile = requireFlag(ctx, "patch");
    if (!patchFile.ok) return patchFile.outcome;
    const patch: unknown = JSON.parse(
      await readFile(path.resolve(ctx.repoRoot, patchFile.value), "utf8"),
    );
    if (!patch || typeof patch !== "object")
      return usageError("Patch must be a JSON object");
    const candidate = applyCandidatePatch(document, patch);
    await writeFile(outputPath!, JSON.stringify(candidate, null, 2) + "\n", {
      flag: "wx",
    });
    return ok("Candidate created; selection unchanged", {
      output: outputPath,
      revision: candidate.revision,
    });
  }
  const frame = resolveFrame(document, tick(flagString(ctx, "tick") ?? "0"));
  if (action === "render") {
    await writeFile(outputPath!, renderResolvedSvg(frame, options), {
      flag: "wx",
    });
    return ok("Resolved SVG frame written", {
      output: outputPath,
      time: frame.time,
    });
  }
  return ok("Articulated frame resolved", frame);
}

async function runSelection(
  ctx: CommandContext,
  action: string,
  inputPath: string,
  outputPath: string,
) {
  const request = requireFlag(ctx, "request");
  if (!request.ok) return request.outcome;
  const document: unknown = JSON.parse(
    await readFile(path.resolve(ctx.repoRoot, request.value), "utf8"),
  );
  if (action === "select")
    return ok(
      "Geometric draft selected by compare-and-swap",
      await selectBuild(outputPath, inputPath, document),
    );
  const authored: unknown = JSON.parse(await readFile(inputPath, "utf8"));
  const candidates = compareCandidates(authored, document);
  await writeFile(outputPath, JSON.stringify(candidates, null, 2) + "\n", {
    flag: "wx",
  });
  return ok("Bounded candidates evaluated; selection unchanged", {
    output: outputPath,
    candidates: candidates.map(({ id, sourceDigest, evaluation }) => ({
      id,
      sourceDigest,
      verdict: evaluation.verdict,
    })),
  });
}

export const riggingCommands: CommandDefinition[] = [
  {
    name: "rigging",
    summary:
      "Inspect, resolve, render, evaluate and freeze articulated production IR",
    group: "production",
    flags: [
      {
        name: "assets",
        type: "path",
        description: "Hash-pinned raster inventory JSON for render or freeze",
      },
      {
        name: "request",
        type: "path",
        description: "Strict selection request or candidate proposal array",
      },
      {
        name: "expected-digest",
        type: "string",
        description: "Pinned build manifest digest for verification",
      },
      {
        name: "input",
        type: "path",
        required: true,
        description: "Authored articulated JSON, or build directory for verify",
      },
      {
        name: "output",
        type: "path",
        description:
          "New SVG/JSON file or new build directory; existing outputs refuse",
      },
      {
        name: "tick",
        type: "string",
        description: "Exact decimal integer tick for resolve/render; default 0",
      },
      {
        name: "patch",
        type: "path",
        description: "Expected-parent/value bounded replacement JSON for patch",
      },
    ],
    examples: [
      "dt rigging inspect --input=./character.json --json",
      "dt rigging freeze --input=./character.json --output=/tmp/character-build --json",
      "dt rigging verify --input=/tmp/character-build --json",
    ],
    related: ["producer", "commands"],
    tips: [
      "Geometric PASS does not qualify production paint or certify perceptual quality.",
      "freeze preserves failed/unknown evaluations for inspection; it does not silently select them.",
    ],
    handler: runRigging,
  },
  {
    name: "rigging-demo",
    summary:
      "Materialize a synthetic articulated duck or robot with inspectable frames",
    group: "production",
    flags: [
      {
        name: "morphology",
        type: "enum",
        enum: ["duck", "robot"],
        default: "duck",
        description: "Distinct synthetic rig and part topology",
      },
      {
        name: "delivery",
        type: "enum",
        enum: ["square", "portrait"],
        default: "square",
        description: "Delivery geometry",
      },
      {
        name: "output",
        type: "path",
        required: true,
        description:
          "New directory in the media vault for the immutable demonstration build",
      },
    ],
    examples: [
      "dt rigging-demo --morphology=duck --output=/media/rigging/duck --json",
    ],
    related: ["rigging"],
    tips: [
      "Synthetic demonstration art; this is not an admitted production cast revision.",
    ],
    handler: async (ctx) => {
      const output = requireFlag(ctx, "output");
      if (!output.ok) return output.outcome;
      const morphology = flagString(ctx, "morphology") ?? "duck";
      const delivery = flagString(ctx, "delivery") ?? "square";
      if (
        (morphology !== "duck" && morphology !== "robot") ||
        (delivery !== "square" && delivery !== "portrait")
      )
        return usageError("Unknown morphology or delivery");
      const outputPath = path.resolve(ctx.repoRoot, output.value);
      if (ctx.global.dryRun)
        return ok("dry-run: demonstration not generated", {
          morphology,
          delivery,
          outputPath,
        });
      try {
        const manifest = await buildProduction(
          createRiggingExample(morphology, delivery),
          outputPath,
        );
        return ok(
          "Articulated demonstration materialized; perceptual acceptance pending",
          { outputPath, manifest },
        );
      } catch (error) {
        return checkFailure(
          error instanceof Error ? error.message : String(error),
        );
      }
    },
  },
];

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"code/packages/episode-ir/src/articulated-speech.ts","bytes":7393,"sha256":"35fd4cefc63375fc31fdbe41a34ce5c94e8941ec35fa315ff39d8ed58ba06d89","encoding":"utf8"}
~~~~~~~~
import { z } from "zod";
import {
  add,
  divide,
  multiply,
  tick,
  type AuthoredProduction,
} from "@sa/rigging";

const id = z
  .string()
  .regex(/^[A-Za-z0-9][A-Za-z0-9_.-]*$/)
  .max(160);
const ms = z.number().int().nonnegative().max(Number.MAX_SAFE_INTEGER);
const word = z.object({ word: z.string(), startMs: ms, endMs: ms }).strict();

/** Authored cutout exposures, never inferred phonemes or an artistic PASS. */
export const ArticulatedSpeechSchema = z
  .object({
    actorRef: id,
    regionRef: id,
    speaker: z.string().min(1),
    audioFile: z.string().min(1),
    audioDigest: z.string().regex(/^sha256:[0-9a-f]{64}$/),
    audioDataUrl: z
      .string()
      .max(32 * 1024 * 1024)
      .regex(
        /^data:audio\/(mpeg|wav);base64,([A-Za-z0-9+/]{4})*([A-Za-z0-9+/]{2}==|[A-Za-z0-9+/]{3}=)?$/,
      ),
    durationMs: ms.positive(),
    text: z.string().min(1),
    restStateRef: id,
    alignment: z
      .object({
        method: z.literal("authored-exposures"),
        provenance: z.string().trim().min(1),
        wordTimings: z.array(word),
        exposures: z
          .array(
            z
              .object({
                startMs: ms,
                endMs: ms,
                stateRef: id,
                label: z.string().trim().min(1),
              })
              .strict(),
          )
          .min(1)
          .max(10000),
      })
      .strict(),
  })
  .strict();
export type ArticulatedSpeech = z.infer<typeof ArticulatedSpeechSchema>;

export interface ArticulatedAudioTiming {
  kind: string;
  audioSource?: string;
  speaker?: string;
  audioFile?: string | null;
  durationMs?: number;
  text?: string;
  wordTimings?: readonly { word: string; startMs: number; endMs: number }[];
}

export function sameSpeechWords(
  actual: ArticulatedAudioTiming["wordTimings"],
  expected: ArticulatedAudioTiming["wordTimings"],
): boolean {
  return (
    actual !== undefined &&
    expected !== undefined &&
    actual.length === expected.length &&
    actual.every(
      (word, index) =>
        word.word === expected[index].word &&
        word.startMs === expected[index].startMs &&
        word.endMs === expected[index].endMs,
    )
  );
}

export interface ArticulatedVoiceTiming extends ArticulatedAudioTiming {
  momentId: string;
  startMs: number;
  endMs?: number;
  type?: string;
}

export function verifyArticulatedSpeechTimeline(
  binding: ArticulatedSpeech,
  momentId: string,
  startMs: number,
  durationMs: number,
  timeline: readonly ArticulatedVoiceTiming[],
): void {
  const voices = timeline.filter(
    (event) => event.kind === "voice" && event.momentId === momentId,
  );
  const voice = voices[0];
  required(
    voices.length === 1 &&
      voice.type === "speech" &&
      voice.startMs === startMs &&
      voice.durationMs === durationMs &&
      voice.endMs === startMs + durationMs &&
      voice.speaker === binding.speaker &&
      voice.audioFile === binding.audioFile &&
      voice.audioSource !== "video" &&
      voice.text === binding.text &&
      sameSpeechWords(voice.wordTimings, binding.alignment.wordTimings),
    "ARTICULATED_SPEECH_TIMELINE_MISMATCH",
  );
}

function required(condition: unknown, code: string): asserts condition {
  if (!condition) throw new Error(code);
}

/** Lower a protected speech binding into the same stateless region-state resolver. */
export function lowerArticulatedSpeech(
  production: AuthoredProduction,
  binding: ArticulatedSpeech | undefined,
  audio: ArticulatedAudioTiming | undefined,
  momentDurationMs: number,
): void {
  if (!binding) {
    required(audio?.kind !== "speech", "ARTICULATED_SPEECH_BINDING_REQUIRED");
    return;
  }
  required(
    audio?.kind === "speech" &&
      audio.speaker === binding.speaker &&
      audio.audioFile === binding.audioFile &&
      audio.durationMs === binding.durationMs &&
      audio.text === binding.text &&
      audio.audioSource !== "video" &&
      sameSpeechWords(audio.wordTimings, binding.alignment.wordTimings) &&
      binding.durationMs <= momentDurationMs,
    "ARTICULATED_SPEECH_AUDIO_MISMATCH",
  );
  let wordEnd = 0;
  for (const value of binding.alignment.wordTimings) {
    required(
      value.startMs >= wordEnd &&
        value.endMs > value.startMs &&
        value.endMs <= binding.durationMs,
      "ARTICULATED_SPEECH_WORD_TIMING_INVALID",
    );
    wordEnd = value.endMs;
  }
  const actor = production.actors.find(
    (value) => value.id === binding.actorRef,
  );
  const region = actor?.visuals?.regions.find(
    (value) => value.id === binding.regionRef,
  );
  required(actor && region, "ARTICULATED_SPEECH_REGION_MISSING");
  const states = new Map(region.states.map((state) => [state.id, state]));
  const visible = (stateRef: string) =>
    states.get(stateRef)?.parts.some((part) => part.visible);
  required(visible(binding.restStateRef), "ARTICULATED_SPEECH_STATE_MISSING");
  required(
    actor.performances.every(
      (performance) =>
        performance.id !== "episode-speech" &&
        !(performance.visualTracks ?? []).some(
          (track) => track.regionRef === region.id,
        ),
    ),
    "ARTICULATED_SPEECH_REGION_OWNERSHIP_CONFLICT",
  );
  let cursor = 0;
  for (const exposure of binding.alignment.exposures) {
    required(
      exposure.startMs === cursor &&
        exposure.endMs > exposure.startMs &&
        exposure.endMs <= binding.durationMs,
      "ARTICULATED_SPEECH_EXPOSURE_PARTITION_INVALID",
    );
    required(visible(exposure.stateRef), "ARTICULATED_SPEECH_STATE_MISSING");
    cursor = exposure.endMs;
  }
  required(
    cursor === binding.durationMs,
    "ARTICULATED_SPEECH_EXPOSURE_PARTITION_INVALID",
  );
  const sourceTick = (milliseconds: number): string => {
    const value = add(
      tick(production.delivery.interval[0]),
      divide(
        multiply(tick(milliseconds), tick(production.ticksPerSecond)),
        tick(1000),
      ),
    );
    required(value.den === 1n, "ARTICULATED_SPEECH_TICK_GRID_MISMATCH");
    return value.num.toString();
  };
  // Region rests outside this performance. Other facial regions remain independent.
  region.initialStateRef = binding.restStateRef;
  const interval = [...production.delivery.interval] as [
    string | number,
    string | number,
  ];
  actor.performances.push({
    id: "episode-speech",
    interval,
    segments: [
      {
        id: "speech-clock",
        kind: "play",
        destination: [...interval],
        sourceTrim: [...interval],
        rate: { num: "1", den: "1" },
        repeatCount: 1,
      },
    ],
    tracks: [],
    constraints: [],
    events: [],
    intervals: [],
    visualTracks: [
      {
        id: "speech-exposures",
        regionRef: region.id,
        priority: 0,
        keys: [
          ...binding.alignment.exposures.map((exposure, index) => ({
            id: "exposure-" + index,
            tick: sourceTick(exposure.startMs),
            stateRef: exposure.stateRef,
            transition: { kind: "pose-cut" as const, reason: exposure.label },
          })),
          {
            id: "speech-rest",
            tick: sourceTick(binding.durationMs),
            stateRef: binding.restStateRef,
            transition: {
              kind: "pose-cut" as const,
              reason: "End of bound speech",
            },
          },
        ],
      },
    ],
  });
}

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"code/packages/episode-ir/src/articulated-audio.ts","bytes":3119,"sha256":"7001c3b205209768c80feabd84f9bf71c376fec4394101d84223c7c25c0ef75a","encoding":"utf8"}
~~~~~~~~
function requireAudio(condition: unknown, code: string): asserts condition {
  if (!condition) throw new Error(code);
}

/** PCM WAVE duration from actual frame bytes, without trusting episode metadata. */
export function inspectPcmWave(bytes: Uint8Array): number {
  const view = new DataView(bytes.buffer, bytes.byteOffset, bytes.byteLength);
  const tag = (offset: number) =>
    String.fromCharCode(...bytes.subarray(offset, offset + 4));
  requireAudio(
    bytes.length >= 44 &&
      tag(0) === "RIFF" &&
      tag(8) === "WAVE" &&
      view.getUint32(4, true) + 8 === bytes.length,
    "ARTICULATED_WAVE_HEADER_INVALID",
  );
  let format: { block: number; rate: number } | undefined;
  let dataBytes: number | undefined;
  let offset = 12;
  while (offset < bytes.length) {
    requireAudio(offset + 8 <= bytes.length, "ARTICULATED_WAVE_CHUNK_INVALID");
    const length = view.getUint32(offset + 4, true);
    const start = offset + 8,
      end = start + length;
    requireAudio(
      end + (length % 2) <= bytes.length,
      "ARTICULATED_WAVE_CHUNK_INVALID",
    );
    if (tag(offset) === "fmt ") {
      requireAudio(!format && length >= 16, "ARTICULATED_WAVE_FORMAT_INVALID");
      const codec = view.getUint16(start, true),
        channels = view.getUint16(start + 2, true);
      const rate = view.getUint32(start + 4, true),
        byteRate = view.getUint32(start + 8, true);
      const block = view.getUint16(start + 12, true),
        bits = view.getUint16(start + 14, true);
      requireAudio(
        ((codec === 1 && [8, 16, 24, 32].includes(bits)) ||
          (codec === 3 && bits === 32)) &&
          channels >= 1 &&
          channels <= 8 &&
          rate >= 8000 &&
          rate <= 192000 &&
          block === (channels * bits) / 8 &&
          byteRate === rate * block,
        "ARTICULATED_WAVE_FORMAT_INVALID",
      );
      format = { block, rate };
    } else if (tag(offset) === "data") {
      requireAudio(
        dataBytes === undefined && length > 0,
        "ARTICULATED_WAVE_DATA_INVALID",
      );
      dataBytes = length;
    }
    offset = end + (length % 2);
  }
  requireAudio(
    format && dataBytes !== undefined && dataBytes % format.block === 0,
    "ARTICULATED_WAVE_DATA_INVALID",
  );
  return dataBytes / format.block / format.rate;
}

/** Browsers decode MPEG; Node producers can materialize PCM WAVE with FFmpeg. */
export async function verifyArticulatedAudioDuration(
  bytes: Uint8Array,
  mime: "audio/wav" | "audio/mpeg",
  durationMs: number,
): Promise<void> {
  let duration: number;
  if (mime === "audio/wav") duration = inspectPcmWave(bytes);
  else {
    requireAudio(
      typeof OfflineAudioContext !== "undefined",
      "ARTICULATED_MPEG_DECODER_UNAVAILABLE_USE_PCM_WAVE",
    );
    const context = new OfflineAudioContext(1, 1, 48000);
    const audio = await context.decodeAudioData(Uint8Array.from(bytes).buffer);
    duration = audio.duration;
  }
  requireAudio(
    Number.isFinite(duration) &&
      duration > 0 &&
      Math.abs(duration * 1000 - durationMs) <= 1,
    "ARTICULATED_AUDIO_DURATION_MISMATCH",
  );
}

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"code/packages/episode-ir/src/schema.ts","bytes":54369,"sha256":"b6dc6a2020ea4f3f518ccb71bafcc6fa715778cfaa5f3e82c378240877197fc7","encoding":"utf8"}
~~~~~~~~
// packages/episode-ir/src/schema.ts
//
// Zod schema for the CompiledEpisode IR. Implements IR_SPEC.md v3.
//
// Layout:
//   §A  Primitives (registries -> Zod enums)
//   §B  Shared sub-schemas (WordTiming, ResolvedBackground, etc.)
//   §C  CompiledMoment + ResolvedAudio + FurnitureItem
//   §D  AudioEvent discriminated union (§6)
//   §E  StageEvent discriminated union (§7)
//   §F  DebugSummary (§8)
//   §G  EpisodeMeta (§4) + CompilerWarning (§9)
//   §H  CompiledEpisode (§3) — top-level
//
// All fields are strict where the spec is strict (`.strict()`). Optional
// fields use `.optional()` not `.nullish()` — null is meaningful only for
// caption clears (frameCaption: null), where we say so explicitly.

import { z } from "zod";
import { CompositionPlanSchema } from "./composition";
import {
  MomentArticulatedSchema,
  admitArticulatedMoment,
  admitArticulatedEpisodeTimeline,
} from "./articulated";

import {
  ACTIONS,
  AUDIO_KINDS,
  BUBBLE_STYLES,
  CAMERA_MOVES,
  FURNITURE_KINDS,
  FURNITURE_POSITIONS,
  LIVING_BACKGROUND_VARIANTS,
  MUSIC_ACTIONS,
  MUSIC_MOODS,
  MUSIC_TRACKS,
  PALETTES,
  PILLARS,
  POSITIONS,
  SCENE_VARIANTS,
  SFX_NAMES,
  SIZES,
  SCHEMA_VERSION,
} from "./constants";

export { SCHEMA_VERSION } from "./constants";

// ─── §A. Primitive enums ───────────────────────────────────────────────────

export const PillarSchema = z.enum(PILLARS);
export const SceneVariantSchema = z.enum(SCENE_VARIANTS);
export const LivingBackgroundVariantSchema = z.enum(LIVING_BACKGROUND_VARIANTS);
export const PaletteSchema = z.enum(PALETTES);
export const CameraMoveSchema = z.enum(CAMERA_MOVES);
export const PositionSchema = z.enum(POSITIONS);
export const SizeSchema = z.enum(SIZES);
export const ActionNameSchema = z.enum(ACTIONS);
export const BubbleStyleSchema = z.enum(BUBBLE_STYLES);
export const MusicActionSchema = z.enum(MUSIC_ACTIONS);
export const MusicTrackSchema = z.enum(MUSIC_TRACKS);
export const MusicMoodSchema = z.enum(MUSIC_MOODS);
export const SfxNameSchema = z.enum(SFX_NAMES);
export const AudioKindSchema = z.enum(AUDIO_KINDS);
export const FurnitureKindSchema = z.enum(FURNITURE_KINDS);
export const FurniturePositionSchema = z.enum(FURNITURE_POSITIONS);

// T5 (videoShape thread): video-overlay cutout shape. The MEMBER LIST MUST
// EXACTLY MATCH the VideoShape union in @sa/episode-visuals VideoOverlay.tsx
// (rect | rounded-rect | circle | hexagon | sticker-card-tilted). Optional on
// the character / entrance event because only video-human characters use it;
// drawn characters ignore it. Kept as a parallel inline enum (not a cross-
// package import) to avoid coupling episode-ir -> episode-visuals; the two
// unions are structurally identical so values assign cleanly in the dispatcher.
export const VideoShapeSchema = z.enum([
  "rect",
  "rounded-rect",
  "circle",
  "hexagon",
  "sticker-card-tilted",
]);
export type VideoShape = z.infer<typeof VideoShapeSchema>;

// Shared audioSource discriminator (T5 "video" + T10 §14 "code-narrator").
// Defined once and reused by the three audio schemas below so the 13-char
// "code-narrator" literal isn't duplicated (sonarjs/no-duplicate-string).
export const AudioSourceSchema = z.enum(["video", "code-narrator"]);
export type AudioSource = z.infer<typeof AudioSourceSchema>;

// Scene field accepts world-prop or living-background variants in the IR.
// Inheritance markers are resolved by the compiler before IR emission, so
// the IR's scene is always concrete.
export const ResolvedSceneSchema = z.union([
  SceneVariantSchema,
  LivingBackgroundVariantSchema,
]);
export type ResolvedScene = z.infer<typeof ResolvedSceneSchema>;

// ─── §B. Shared sub-schemas ────────────────────────────────────────────────

export const WordTimingSchema = z
  .object({
    word: z.string(),
    startMs: z.number().int().nonnegative(),
    endMs: z.number().int().nonnegative(),
  })
  .strict();
export type WordTiming = z.infer<typeof WordTimingSchema>;

export const ResolvedBackgroundSchema = z
  .object({
    variant: LivingBackgroundVariantSchema,
    palette: PaletteSchema,
    opacity: z.number().min(0).max(1),
    subvariant: z.string().optional(),
    // T10-auto-variety: per-moment living-background seed (uint32).
    // Same variant across an episode; the seed differs per moment so
    // each living-background instance is unique AND recorded in the IR
    // (the renderer feeds it to the living-bg component instead of
    // re-deriving it at render time).
    seed: z.number().int().nonnegative(),
  })
  .strict();
export type ResolvedBackground = z.infer<typeof ResolvedBackgroundSchema>;

/**
 * Composition-canvas / world-prop authoring knobs (SPARRING-MEMO-COMPOSITION-CANVAS-01).
 * Absent = engine defaults (BUDGETS). Pins are declared exceptions over seed placement.
 */
export const WorldPropPinSchema = z
  .object({
    /** Prop kind as emitted by the scene engine (e.g. "AtomicTree"). */
    kind: z.string().min(1),
    /** Stable key within the moment (e.g. "AtomicTree#2"). */
    key: z.string().min(1),
    x: z.number(),
    y: z.number(),
    scale: z.number().positive().optional(),
  })
  .strict();
export type WorldPropPin = z.infer<typeof WorldPropPinSchema>;

const propBudget = z.number().int().nonnegative().max(64).optional();

/**
 * Per-band prop counts. Omitted bands keep the scene variant's authored
 * budget, so density edits stay minimal diffs rather than full restatements.
 */
export const SceneBudgetsSchema = z
  .object({
    anchored: propBudget,
    suspended: propBudget,
    orbital: propBudget,
  })
  .strict();
export type SceneBudgetOverrides = z.infer<typeof SceneBudgetsSchema>;

export const WorldPropsSchema = z
  .object({
    /** Per-band density overrides; each band falls back to the variant recipe. */
    budgets: SceneBudgetsSchema.optional(),
    /** Declared-exception pinned props (seed placement still fills the rest). */
    pins: z.array(WorldPropPinSchema).optional(),
    /**
     * Scene placement RNG strategy (branch consolidation 2026-08-16).
     * Default / omitted = legacy-single. See docs/decisions/0004-dual-scene-rng-strategies.md.
     */
    rngStrategy: z.enum(["legacy-single", "partitioned-layers"]).optional(),
  })
  .strict();
export type WorldProps = z.infer<typeof WorldPropsSchema>;

// ─── §C. CompiledMoment + ResolvedAudio ───────────────────────────────────

export const ResolvedSpeechAudioSchema = z
  .object({
    kind: z.literal("speech"),
    speaker: z.string(),
    register: z.string(),
    text: z.string(),
    audioFile: z.string(),
    durationMs: z.number().int().nonnegative(),
    wordTimings: z.array(WordTimingSchema),
    /** T5: when "video", this speech is voiced by a video-overlay clip
     * (audio extracted + transcribed, not Rime-synthesized). */
    audioSource: AudioSourceSchema.optional(),
  })
  .strict();

export const ResolvedVoiceOnlyAudioSchema = z
  .object({
    kind: z.literal("voiceOnly"),
    speaker: z.string(),
    register: z.string(),
    text: z.string(),
    audioFile: z.string(),
    durationMs: z.number().int().nonnegative(),
    wordTimings: z.array(WordTimingSchema),
    /** T5: when "video", this speech is voiced by a video-overlay clip
     * (audio extracted + transcribed, not Rime-synthesized). */
    audioSource: AudioSourceSchema.optional(),
  })
  .strict();

export const ResolvedHoldAudioSchema = z
  .object({
    kind: z.literal("hold"),
    durationMs: z.number().int().nonnegative(),
  })
  .strict();

export const ResolvedAudioSchema = z.discriminatedUnion("kind", [
  ResolvedSpeechAudioSchema,
  ResolvedVoiceOnlyAudioSchema,
  ResolvedHoldAudioSchema,
]);
export type ResolvedAudio = z.infer<typeof ResolvedAudioSchema>;

export const ResolvedVisualSchema = z
  .object({
    scene: ResolvedSceneSchema,
    state: z.number().int().nonnegative(),
    camera: CameraMoveSchema,
    background: ResolvedBackgroundSchema,
    worldProps: WorldPropsSchema.optional(),
    /** Compiler-owned frozen result of semantic LLMaLS scene intent.
     * Legacy visual fields may omit this while migration remains open. */
    compositionPlan: CompositionPlanSchema.optional(),
  })
  .strict();
export type ResolvedVisual = z.infer<typeof ResolvedVisualSchema>;

export const ResolvedCharacterSchema = z
  .object({
    id: z.string(),
    variant: z.string(),
    action: ActionNameSchema,
    position: PositionSchema,
    flip: z.boolean(),
    size: SizeSchema,
    panelSlot: z.enum(["left", "right"]).optional(),
    // T5: species of the resolved character (e.g. "robot", "video-human").
    // Stamped in 04-resolve from the loaded bible; routes the render leaf.
    species: z.string(),
    // T5 (videoShape thread): cutout shape for video-human characters;
    // copied from the authored moment ref in 04-resolve. Optional.
    videoShape: VideoShapeSchema.optional(), // T5-resolvedchar
  })
  .strict();
export type ResolvedCharacter = z.infer<typeof ResolvedCharacterSchema>;

// FurnitureItem is to a moment what ResolvedCharacter is to a moment, with
// two differences: furniture has no kinematics (no action / no flip — it
// just sits there), and furniture has an optional seed that the dispatcher
// feeds into mulberry32() for deterministic procedural variation.
//
// `entranceFrame` / `entranceDurationFrames` are optional render-side hints;
// when both are present, FurnitureDispatcher interpolates entrance opacity
// over that frame range. When absent, furniture is present at full opacity
// from the moment's startMs.
export const FurnitureItemSchema = z
  .object({
    kind: FurnitureKindSchema,
    position: FurniturePositionSchema,
    size: SizeSchema,
    variant: z.string().optional(),
    seed: z.number().int().nonnegative().optional(),
    entranceFrame: z.number().int().nonnegative().optional(),
    entranceDurationFrames: z.number().int().nonnegative().optional(),
  })
  .strict();
export type FurnitureItem = z.infer<typeof FurnitureItemSchema>;

export const PropDisplaySchema = z.discriminatedUnion("kind", [
  z
    .object({ kind: z.literal("text"), text: z.string().min(1).max(4000) })
    .strict(),
  z
    .object({
      kind: z.literal("code"),
      text: z.string().min(1).max(4000),
      language: z.string().min(1).max(32).optional(),
    })
    .strict(),
]);
export type PropDisplay = z.infer<typeof PropDisplaySchema>;

// PropItem is to a moment what FurnitureItem is, but keyed by `id` against
// PROP_ASSETS (RULING-101 s1) rather than by a dispatcher-side `kind` switch
// — a prop is a registry lookup (resolveProp(id)), not a fixed vocabulary of
// primitive kinds. Placement reuses furniture's 3x3 grid vocabulary
// (FURNITURE_POSITIONS/SIZES) rather than inventing a fourth positioning
// system — props are background dressing exactly like furniture is.
//
// `id` is validated as a non-empty string at compile time only (E-code
// below); whether the id resolves in PROP_ASSETS can only be checked at the
// dispatcher/render layer, since episode-ir and episode-compiler do not
// depend on @sa/assets (mirrors furniture's own `variant`, left unvalidated
// here as "too dispatcher-specific to centralize").
export const PropItemSchema = z
  .object({
    id: z.string().min(1),
    position: FurniturePositionSchema,
    size: SizeSchema,
    display: PropDisplaySchema.optional(),
  })
  .strict();
export type PropItem = z.infer<typeof PropItemSchema>;

export const ResolvedMusicSchema = z
  .object({
    action: MusicActionSchema,
    track: z.string().optional(),
    fromTrack: z.string().optional(),
  })
  .strict();
export type ResolvedMusic = z.infer<typeof ResolvedMusicSchema>;

export const SfxAlignToSchema = z.union([
  z.literal("start"),
  z.literal("end"),
  z.object({ word: z.number().int().positive() }).strict(),
  z.object({ word: z.string() }).strict(),
]);
export type SfxAlignTo = z.infer<typeof SfxAlignToSchema>;

export const ResolvedSfxSchema = z
  .object({
    name: z.string(),
    audioFile: z.string(),
    alignTo: SfxAlignToSchema,
    resolvedStartMs: z.number().int().nonnegative(),
  })
  .strict();
export type ResolvedSfx = z.infer<typeof ResolvedSfxSchema>;

export const ResolvedCaptionsSchema = z
  .object({
    frameCaption: z.string().nullable(),
    locationCaption: z.string().nullable(),
    overlayText: z.string().nullable(),
  })
  .strict();
export type ResolvedCaptions = z.infer<typeof ResolvedCaptionsSchema>;

export const ResolvedEffectsSchema = z
  .object({
    splitScreen: z.boolean(),
    sfxText: z.string().nullable(),
  })
  .strict();
export type ResolvedEffects = z.infer<typeof ResolvedEffectsSchema>;

// ── GridMode (T10-gridmode-schema) ─────────────────────────────────────────
// Moment-level layout signal. "default" unless a code panel forces the 3x2
// split. Optional on CompiledMoment (idiomatic, like music/notes) — readers
// treat absent as "default"; 05-emit stamps it explicitly once T10 emit lands.
export const GridModeSchema = z.enum(["default", "3x2"]);
export type GridMode = z.infer<typeof GridModeSchema>;

// ── Notation (phase-fx-notation-mount) ──────────────────────────
// IR mirror of the authoring MomentNotationSchema. Four 1:1 kinds. termBindings
// / lineBindings ride through AS AUTHORED (anchor words); the NotationDispatcher
// resolves them against materialized voice word-timings at render time. This IR
// schema is the single source of truth — orchestrator CompiledEpisodeSchema.parse
// validates it. z.string().min(1) per IR convention (no trim).
const NotationTermBindingSchema = z
  .object({
    anchor: z.string().min(1),
    termId: z.string().min(1),
    state: z.enum(["dim", "rest", "highlight"]).default("highlight"),
  })
  .strict();
const NotationLineBindingSchema = z
  .object({
    anchor: z.string().min(1),
    lineIndex: z.number().int().nonnegative(),
  })
  .strict();
const NotationGlossaryEntrySchema = z
  .object({
    term: z.string().min(1),
    latex: z.string().min(1),
    meaning: z.string().min(1),
  })
  .strict();
export const MomentNotationSchema = z.discriminatedUnion("kind", [
  z
    .object({
      kind: z.literal("equation"),
      latex: z.string().min(1),
      displayMode: z.boolean().optional(),
      fontSize: z.number().int().positive().optional(),
      termBindings: z.array(NotationTermBindingSchema).optional(),
    })
    .strict(),
  z
    .object({
      kind: z.literal("glossary"),
      title: z.string().min(1).optional(),
      entries: z.array(NotationGlossaryEntrySchema).min(1),
    })
    .strict(),
  z
    .object({
      kind: z.literal("citation"),
      mode: z.enum(["compact", "expanded"]).default("expanded"),
      id: z.string().min(1).optional(),
      author: z.string().min(1).optional(),
      year: z.union([z.string().min(1), z.number().int()]).optional(),
      subtitle: z.string().min(1).optional(),
    })
    .strict(),
  z
    .object({
      kind: z.literal("algorithm"),
      title: z.string().min(1).optional(),
      lines: z.array(z.string().min(1)).min(1),
      lineBindings: z.array(NotationLineBindingSchema).optional(),
    })
    .strict(),
]);
export type MomentNotation = z.infer<typeof MomentNotationSchema>;

// >>> phase-fx-text-layout-mount (generated block - ./install.sh --uninstall removes it)
// -- Text-layout (phase-fx-text-layout-mount) ---------------------------------
// IR mirror of the authoring MomentTextLayoutSchema. Nine 1:1 kinds. The
// orchestrator's CompiledEpisodeSchema.parse is the single source of truth.
// z.string().min(1) per IR convention (no trim).
export const MomentTextLayoutSchema = z.discriminatedUnion("kind", [
  z
    .object({
      kind: z.literal("bullet-reveal"),
      items: z.array(z.string().min(1)).min(1),
      bulletGlyph: z.string().min(1).optional(),
      density: z.enum(["regular", "tight", "loose"]).optional(),
      fontSize: z.number().int().positive().optional(),
      stagger: z.number().int().nonnegative().optional(),
    })
    .strict(),
  z
    .object({
      kind: z.literal("value-counter"),
      value: z.number(),
      prefix: z.string().min(1).optional(),
      suffix: z.string().min(1).optional(),
      decimals: z.number().int().nonnegative().optional(),
      durationFrames: z.number().int().positive().optional(),
      fontSize: z.number().int().positive().optional(),
    })
    .strict(),
  z
    .object({
      kind: z.literal("quote-pull"),
      text: z.string().min(1),
      attribution: z.string().min(1).optional(),
      fontSize: z.number().int().positive().optional(),
    })
    .strict(),
  z
    .object({
      kind: z.literal("code-snippet"),
      code: z.string().min(1),
      successText: z.string().min(1).optional(),
      showSuccess: z.boolean().optional(),
      prompt: z.string().min(1).optional(),
      terminalLabel: z.string().min(1).optional(),
      fontSize: z.number().int().positive().optional(),
    })
    .strict(),
  z
    .object({
      kind: z.literal("location-card"),
      location: z.string().min(1),
      style: z.enum(["default", "minimal"]).optional(),
      subtitle: z.string().min(1).optional(),
      tiltDeg: z.number().optional(),
      fontSize: z.number().int().positive().optional(),
    })
    .strict(),
  z
    .object({
      kind: z.literal("numbered-list"),
      items: z.array(z.string().min(1)).min(1),
      numberStyle: z.enum(["decimal", "padded", "circled"]).optional(),
      density: z.enum(["regular", "tight", "loose"]).optional(),
      startAt: z.number().int().optional(),
      fontSize: z.number().int().positive().optional(),
      stagger: z.number().int().nonnegative().optional(),
    })
    .strict(),
  z
    .object({
      kind: z.literal("key-value-grid"),
      pairs: z
        .array(
          z
            .object({ label: z.string().min(1), value: z.string().min(1) })
            .strict(),
        )
        .min(1),
      labelAlign: z.enum(["left", "right"]).optional(),
      labelColumnPx: z.number().int().positive().optional(),
      fontSize: z.number().int().positive().optional(),
      stagger: z.number().int().nonnegative().optional(),
    })
    .strict(),
  z
    .object({
      kind: z.literal("tagline"),
      text: z.string().min(1),
      weight: z
        .union([z.literal(400), z.literal(600), z.literal(800), z.literal(900)])
        .optional(),
      textCase: z.enum(["preserve", "upper"]).optional(),
      textColor: z.string().min(1).optional(),
      letterSpacingEm: z.number().optional(),
      fontSize: z.number().int().positive().optional(),
    })
    .strict(),
  z
    .object({
      kind: z.literal("badge-row"),
      badges: z
        .array(
          z
            .object({
              label: z.string().min(1),
              color: z.string().min(1).optional(),
            })
            .strict(),
        )
        .min(1),
      badgeStyle: z.enum(["filled", "outline"]).optional(),
      gap: z.number().int().nonnegative().optional(),
      stagger: z.number().int().nonnegative().optional(),
      fontSize: z.number().int().positive().optional(),
    })
    .strict(),
]);
export type MomentTextLayout = z.infer<typeof MomentTextLayoutSchema>;
// <<< phase-fx-text-layout-mount
// >>> phase-fx-matrix-diagram (generated block - ./install.sh --uninstall removes it)
// -- Diagram (phase-fx-matrix-diagram) ----------------------------------------
// IR mirror of the authoring MomentDiagramSchema. A discriminated union over
// diagram KIND. T8 ships the first member, "matrix" (MatrixDiagram); T9/T11/
// T12/T13 each APPEND one member here + one case in DiagramDispatcher — the
// `diagram` field never changes shape. driver/startFrame/staticHold are NOT
// authored: the dispatcher supplies startFrame (msToFrames) and (later, T15)
// the term-binding driver. cellScale union: "linear" | "log" | { min, max }.
const MatrixCellCoordSchema = z
  .object({
    row: z.number().int().nonnegative(),
    col: z.number().int().nonnegative(),
  })
  .strict();
export const MomentDiagramSchema = z.discriminatedUnion("kind", [
  z
    .object({
      kind: z.literal("matrix"),
      rowLabels: z.array(z.string().min(1)).min(1),
      colLabels: z.array(z.string().min(1)).min(1),
      cells: z.array(z.array(z.number())).optional(),
      panels: z
        .array(
          z
            .object({
              label: z.string().min(1).optional(),
              cells: z.array(z.array(z.number())),
            })
            .strict(),
        )
        .optional(),
      colorRamp: z.enum(["intensity", "diverging", "categorical"]).optional(),
      cellScale: z
        .union([
          z.literal("linear"),
          z.literal("log"),
          z.object({ min: z.number(), max: z.number() }).strict(),
        ])
        .optional(),
      revealMode: z
        .enum(["all-at-once", "by-row", "by-col", "scan"])
        .optional(),
      highlightedCell: MatrixCellCoordSchema.optional(),
      connections: z
        .array(
          z
            .object({
              from: MatrixCellCoordSchema,
              to: MatrixCellCoordSchema,
              termId: z.string().min(1).optional(),
            })
            .strict(),
        )
        .optional(),
      rowTermId: z.string().min(1).optional(),
      colTermId: z.string().min(1).optional(),
      cellTermIds: z.array(z.array(z.string().min(1).nullable())).optional(),
      width: z.number().int().positive().optional(),
      height: z.number().int().positive().optional(),
      holdFrames: z.number().int().positive().optional(),
    })
    .strict(),
  // >>> phase-dg-point-cloud (generated block - ./install.sh --uninstall removes it)
  z
    .object({
      kind: z.literal("point-cloud"),
      points: z
        .array(
          z
            .object({
              id: z.string().min(1),
              x: z.number(),
              y: z.number(),
              z: z.number().optional(),
              clusterId: z.string().min(1).optional(),
              color: z.string().min(1).optional(),
              termId: z.string().min(1).optional(),
              label: z.string().min(1).optional(),
            })
            .strict(),
        )
        .min(1),
      clusters: z
        .array(
          z
            .object({
              id: z.string().min(1),
              name: z.string().min(1),
              color: z.string().min(1),
              termId: z.string().min(1).optional(),
            })
            .strict(),
        )
        .optional(),
      connections: z
        .array(
          z
            .object({
              from: z.string().min(1),
              to: z.string().min(1),
              label: z.string().min(1).optional(),
              termId: z.string().min(1).optional(),
            })
            .strict(),
        )
        .optional(),
      projection: z.literal("ortho").optional(),
      width: z.number().int().positive().optional(),
      height: z.number().int().positive().optional(),
    })
    .strict(),
  // <<< phase-dg-point-cloud
]);
export type MomentDiagram = z.infer<typeof MomentDiagramSchema>;
// <<< phase-fx-matrix-diagram
// >>> phase-fx-sidebar-panel (generated block - ./install.sh --uninstall removes it)
// -- Sidebar (phase-fx-sidebar-panel) -----------------------------------------
// IR mirror of the authoring MomentSidebarSchema. `children` is an ordered
// array of the §3c MomentTextLayout nodes (the 9 text kinds), rendered by the
// SidebarDispatcher's switch (a mirror of TextLayoutDispatcher, NOT a reopen).
export const MomentSidebarSchema = z
  .object({
    side: z.enum(["left", "right"]).optional(),
    width: z.number().int().positive().optional(),
    title: z.string().min(1).optional(),
    padding: z.number().int().nonnegative().optional(),
    topOffset: z.number().int().nonnegative().optional(),
    height: z.number().int().positive().optional(),
    children: z.array(MomentTextLayoutSchema).min(1),
  })
  .strict();
export type MomentSidebar = z.infer<typeof MomentSidebarSchema>;
// <<< phase-fx-sidebar-panel
// >>> phase-fx-container-boxes (generated block - ./install.sh --uninstall removes it)
// -- Container (phase-fx-container-boxes) --------------------------------------
// IR mirror of the authoring MomentContainerSchema. The children-hosting boxes
// (theorem / definition / proof-step) each host a one-level `content` node
// (equation | prose). NON-recursive. The orchestrator's CompiledEpisodeSchema
// .parse is the single source of truth. z.string().min(1) per IR convention.
export const ContainerContentSchema = z.discriminatedUnion("type", [
  z
    .object({
      type: z.literal("equation"),
      latex: z.string().min(1),
      displayMode: z.boolean().optional(),
    })
    .strict(),
  z
    .object({
      type: z.literal("prose"),
      text: z.string().min(1),
    })
    .strict(),
]);
export type ContainerContent = z.infer<typeof ContainerContentSchema>;
export const MomentContainerSchema = z.discriminatedUnion("kind", [
  z
    .object({
      kind: z.literal("theorem"),
      title: z.string().min(1).optional(),
      reference: z.string().min(1).optional(),
      width: z.number().int().positive().optional(),
      content: ContainerContentSchema,
    })
    .strict(),
  z
    .object({
      kind: z.literal("definition"),
      term: z.string().min(1).optional(),
      title: z.string().min(1).optional(),
      width: z.number().int().positive().optional(),
      content: ContainerContentSchema,
    })
    .strict(),
  z
    .object({
      kind: z.literal("proof-step"),
      step: z.number().int(),
      justification: z.string().min(1).optional(),
      content: ContainerContentSchema,
    })
    .strict(),
]);
export type MomentContainer = z.infer<typeof MomentContainerSchema>;
// <<< phase-fx-container-boxes
export const CompiledMomentSchema = z
  .object({
    id: z.string(),
    act: z.string(),
    index: z.number().int().nonnegative(),
    startMs: z.number().int().nonnegative(),
    endMs: z.number().int().nonnegative(),
    durationMs: z.number().int().nonnegative(),
    audio: ResolvedAudioSchema,
    visual: ResolvedVisualSchema,
    characters: z.array(ResolvedCharacterSchema),
    articulated: MomentArticulatedSchema.optional(),
    // Always present, empty array if the moment has no furniture (no
    // inheritance — see resolver in 04-resolve.ts).
    furniture: z.array(FurnitureItemSchema),
    // Always present on the PARSED value (defaults to [] — unlike
    // `furniture`, `props` is NOT required on INPUT: furniture's required
    // array shipped as a coordinated whole-fleet fixture migration;
    // `.default([])` here keeps every pre-existing hand-built/staged IR
    // fixture parsing unchanged while still guaranteeing dispatchers always
    // see a real array. RULING-101 props stream, PROPS-SOW-4.
    props: z.array(PropItemSchema).default([]),
    textLayout: MomentTextLayoutSchema.optional(), // phase-fx-text-layout-mount
    notation: MomentNotationSchema.optional(), // phase-fx-notation-mount
    // >>> phase-fx-matrix-diagram
    diagram: MomentDiagramSchema.optional(),
    // <<< phase-fx-matrix-diagram
    // >>> phase-fx-sidebar-panel
    sidebar: MomentSidebarSchema.optional(),
    // <<< phase-fx-sidebar-panel
    // >>> phase-fx-container-boxes
    container: MomentContainerSchema.optional(),
    // <<< phase-fx-container-boxes
    gridMode: GridModeSchema.optional(), // T10-gridmode-field
    music: ResolvedMusicSchema.optional(),
    sfx: z.array(ResolvedSfxSchema),
    captions: ResolvedCaptionsSchema,
    effects: ResolvedEffectsSchema,
    bubbleStyle: BubbleStyleSchema,
    notes: z.string().optional(),
    sourceLine: z.number().int().nonnegative(),
  })
  .strict();
export type CompiledMoment = z.infer<typeof CompiledMomentSchema>;

// ─── §D. AudioEvent ────────────────────────────────────────────────────────

const audioEventBase = {
  startMs: z.number().int().nonnegative(),
  momentId: z.string(),
  sourceLine: z.number().int().nonnegative().optional(),
};

// VoiceEventDebugSchema — per-stage materialization metadata (round 2).
export const VoiceEventDebugSchema = z
  .object({
    sourceText: z.string().optional(),
    rimeDialect: z.string().optional(),
    cleanDialect: z.string().optional(),
    routing: z
      .object({
        voiceId: z.string(),
        modelId: z.string().optional(),
        speedAlpha: z.number(),
        speaker: z.string(),
        register: z.string(),
      })
      .strict()
      .optional(),
    translate: z
      .object({
        provider: z.string(),
        ms: z.number().int().nonnegative(),
        cacheHit: z.boolean(),
        validatorsRun: z.number().int().nonnegative().optional(),
        validatorsFailed: z.number().int().nonnegative().optional(),
      })
      .strict()
      .optional(),
    synth: z
      .object({
        provider: z.string(),
        ms: z.number().int().nonnegative(),
        bytes: z.number().int().nonnegative(),
        cacheHit: z.boolean(),
      })
      .strict()
      .optional(),
    align: z
      .object({
        provider: z.string(),
        ms: z.number().int().nonnegative(),
        cacheHit: z.boolean(),
        wordCount: z.number().int().nonnegative(),
        estimatedDurationMs: z.number().int().nonnegative(),
        actualDurationMs: z.number().int().nonnegative(),
        driftPct: z.number(),
      })
      .strict()
      .optional(),
    extractVideoAudio: z
      .object({
        provider: z.string(),
        ms: z.number().int().nonnegative(),
        cacheHit: z.boolean(),
        sourceClip: z.string(),
        bytes: z.number().int().nonnegative(),
      })
      .strict()
      .optional(),
    // T10 §14 — code-narration provenance (two-pass). Additive-optional;
    // explainVersion = pass-1 prompt, voiceVersion = pass-2 prompt.
    narrate: z
      .object({
        provider: z.string(),
        ms: z.number().int().nonnegative(),
        cacheHit: z.boolean(),
        explainVersion: z.string(),
        voiceVersion: z.string(),
        beatCount: z.number().int().nonnegative(),
      })
      .strict()
      .optional(),
  })
  .strict();
export type VoiceEventDebug = z.infer<typeof VoiceEventDebugSchema>;

export const VoiceEventSchema = z
  .object({
    ...audioEventBase,
    kind: z.literal("voice"),
    type: z.enum(["speech", "voiceOnly"]),
    speaker: z.string(),
    register: z.string(),
    text: z.string(),
    audioFile: z.string(),
    endMs: z.number().int().nonnegative(),
    durationMs: z.number().int().nonnegative(),
    wordTimings: z.array(WordTimingSchema),
    voiceVersion: z.number().int().nonnegative(),
    /** T5: when "video", audio is extracted from a video-overlay clip, not synthesized. */
    audioSource: AudioSourceSchema.optional(),
    /** Per-stage pipeline metadata. Optional so partial-materialization IRs parse. */
    debug: VoiceEventDebugSchema.optional(),
    /** Per-stage pipeline metadata. Optional so partial-materialization IRs parse. */
    /** Per-stage pipeline metadata. Optional so partial-materialization IRs parse. */
    /** Per-stage pipeline metadata. Optional so partial-materialization IRs parse. */
    /** Per-stage pipeline metadata. Optional so partial-materialization IRs parse. */
  })
  .strict();
export type VoiceEvent = z.infer<typeof VoiceEventSchema>;

export const MusicEventSchema = z
  .object({
    ...audioEventBase,
    kind: z.literal("music"),
    action: MusicActionSchema,
    track: z.string().optional(),
    file: z.string().optional(),
    /** Attribution string for the picked track (e.g.
     * `"Title" by Artist (CC-BY 4.0)`). Stamped by stage 05.9 on the
     * `enter` event; surfaced on the outro credits slide. Absent for
     * per-moment authored music. */
    credit: z.string().optional(),
    fromTrack: z.string().optional(),
    rampMs: z.number().int().nonnegative(),
    fromVolume: z.number().min(0).max(1),
    toVolume: z.number().min(0).max(1),
  })
  .strict();
export type MusicEvent = z.infer<typeof MusicEventSchema>;

export const SfxEventSchema = z
  .object({
    ...audioEventBase,
    kind: z.literal("sfx"),
    name: z.string(),
    audioFile: z.string(),
    durationMs: z.number().int().nonnegative(),
    loop: z.boolean(),
    loopUntilMs: z.number().int().nonnegative().optional(),
  })
  .strict();
export type SfxEvent = z.infer<typeof SfxEventSchema>;

export const AmbientEventSchema = z
  .object({
    ...audioEventBase,
    kind: z.literal("ambient"),
    scene: ResolvedSceneSchema,
    audioFile: z.string().nullable(),
    endMs: z.number().int().nonnegative(),
    volume: z.number().min(0).max(1),
    loop: z.literal(true),
  })
  .strict();
export type AmbientEvent = z.infer<typeof AmbientEventSchema>;

export const SfxTextAudioEventSchema = z
  .object({
    ...audioEventBase,
    kind: z.literal("sfxTextAudio"),
    text: z.string(),
    audioFile: z.string(),
    durationMs: z.number().int().nonnegative(),
  })
  .strict();
export type SfxTextAudioEvent = z.infer<typeof SfxTextAudioEventSchema>;

export const HoldEventSchema = z
  .object({
    ...audioEventBase,
    kind: z.literal("hold"),
    endMs: z.number().int().nonnegative(),
    durationMs: z.number().int().nonnegative(),
  })
  .strict();
export type HoldEvent = z.infer<typeof HoldEventSchema>;

export const AudioEventSchema = z.discriminatedUnion("kind", [
  VoiceEventSchema,
  MusicEventSchema,
  SfxEventSchema,
  AmbientEventSchema,
  SfxTextAudioEventSchema,
  HoldEventSchema,
]);
export type AudioEvent = z.infer<typeof AudioEventSchema>;

// ─── §E. StageEvent ────────────────────────────────────────────────────────

const stageEventBase = {
  startMs: z.number().int().nonnegative(),
  momentId: z.string(),
  sourceLine: z.number().int().nonnegative().optional(),
};

export const EnvironmentEventSchema = z
  .object({
    ...stageEventBase,
    kind: z.literal("environment"),
    scene: ResolvedSceneSchema,
    background: ResolvedBackgroundSchema,
    worldProps: WorldPropsSchema.optional(),
    compositionPlan: CompositionPlanSchema.optional(),
    delta: z.enum(["scene", "background", "both", "initial"]),
  })
  .strict();
export type EnvironmentEvent = z.infer<typeof EnvironmentEventSchema>;

export const CameraMoveEventSchema = z
  .object({
    ...stageEventBase,
    kind: z.literal("camera"),
    move: CameraMoveSchema,
    durationMs: z.number().int().nonnegative(),
    spannedMomentIds: z.array(z.string()),
  })
  .strict();
export type CameraMoveEvent = z.infer<typeof CameraMoveEventSchema>;

export const StateChangeEventSchema = z
  .object({
    ...stageEventBase,
    kind: z.literal("state"),
    state: z.number().int().nonnegative(),
  })
  .strict();
export type StateChangeEvent = z.infer<typeof StateChangeEventSchema>;

export const CharacterEntranceEventSchema = z
  .object({
    ...stageEventBase,
    kind: z.literal("characterEntrance"),
    characterId: z.string(),
    // T5: species carried onto the entrance event so the timeline
    // can route video-human characters to the video dispatcher.
    species: z.string(),
    variant: z.string(),
    position: PositionSchema,
    size: SizeSchema,
    flip: z.boolean(),
    durationMs: z.number().int().nonnegative(),
    panelSlot: z.enum(["left", "right"]).optional(),
    // T5 (videoShape thread): carried onto the entrance event so the
    // timeline fold (characterStates) can hand it to the video dispatcher.
    videoShape: VideoShapeSchema.optional(), // T5-entrance
  })
  .strict();
export type CharacterEntranceEvent = z.infer<
  typeof CharacterEntranceEventSchema
>;

export const CharacterExitEventSchema = z
  .object({
    ...stageEventBase,
    kind: z.literal("characterExit"),
    characterId: z.string(),
    durationMs: z.number().int().nonnegative(),
  })
  .strict();
export type CharacterExitEvent = z.infer<typeof CharacterExitEventSchema>;

export const CharacterVariantEventSchema = z
  .object({
    ...stageEventBase,
    kind: z.literal("characterVariant"),
    characterId: z.string(),
    variant: z.string(),
  })
  .strict();
export type CharacterVariantEvent = z.infer<typeof CharacterVariantEventSchema>;

export const CharacterActionEventSchema = z
  .object({
    ...stageEventBase,
    kind: z.literal("characterAction"),
    characterId: z.string(),
    action: ActionNameSchema,
    endMs: z.number().int().nonnegative().optional(),
  })
  .strict();
export type CharacterActionEvent = z.infer<typeof CharacterActionEventSchema>;

export const CharacterPositionEventSchema = z
  .object({
    ...stageEventBase,
    kind: z.literal("characterPosition"),
    characterId: z.string(),
    position: PositionSchema,
    size: SizeSchema,
    flip: z.boolean(),
  })
  .strict();
export type CharacterPositionEvent = z.infer<
  typeof CharacterPositionEventSchema
>;

export const FrameCaptionEventSchema = z
  .object({
    ...stageEventBase,
    kind: z.literal("frameCaption"),
    text: z.string().nullable(),
    endMs: z.number().int().nonnegative(),
  })
  .strict();
export type FrameCaptionEvent = z.infer<typeof FrameCaptionEventSchema>;

export const LocationCaptionEventSchema = z
  .object({
    ...stageEventBase,
    kind: z.literal("locationCaption"),
    text: z.string().nullable(),
    endMs: z.number().int().nonnegative(),
  })
  .strict();
export type LocationCaptionEvent = z.infer<typeof LocationCaptionEventSchema>;

export const OverlayTextEventSchema = z
  .object({
    ...stageEventBase,
    kind: z.literal("overlayText"),
    text: z.string(),
    endMs: z.number().int().nonnegative(),
  })
  .strict();
export type OverlayTextEvent = z.infer<typeof OverlayTextEventSchema>;

export const SfxTextVisualEventSchema = z
  .object({
    ...stageEventBase,
    kind: z.literal("sfxTextVisual"),
    text: z.string(),
    durationMs: z.number().int().nonnegative(),
  })
  .strict();
export type SfxTextVisualEvent = z.infer<typeof SfxTextVisualEventSchema>;

export const SplitScreenEventSchema = z
  .object({
    ...stageEventBase,
    kind: z.literal("splitScreen"),
    on: z.boolean(),
  })
  .strict();
export type SplitScreenEvent = z.infer<typeof SplitScreenEventSchema>;

export const BubbleEventSchema = z
  .object({
    ...stageEventBase,
    kind: z.literal("bubble"),
    style: BubbleStyleSchema,
    speaker: z.string(),
    text: z.string(),
    endMs: z.number().int().nonnegative(),
    tailTarget: z.string().optional(),
    // spoken-bubble: the SPOKEN account of this beat, sourced from the same
    // verbalized string the voice speaks (audioTimeline[momentId].text), never a
    // second transform (RULING-081 §2). Additive-optional so pre-existing IRs stay
    // valid; absent on a bubble that should speak is a materialize-time ERROR, not
    // a silent fallback to raw text (RULING per SOW-06). Notation is the first
    // sourcing; per-kind sourcing is SOW-07.
    spoken: z.string().optional(),
    // phase-br-bubble-carry: authored render options, carried from emit.
    // (sb5-step6) organicBubble is IGNORED since sb5-step6 — the CSS bubble
    // path is deleted; every bubble renders the organic spline. Field retained
    // pending Master-sequenced schema removal.
    organicBubble: z.boolean().optional(),
    spikeRegularity: z.number().min(0).max(1).optional(),
    tailDirection: z
      .enum(["down-left", "down-right", "up-left", "up-right", "left", "right"])
      .optional(),
  })
  .strict();
export type BubbleEvent = z.infer<typeof BubbleEventSchema>;

export const OverlayVisualEventSchema = z
  .object({
    ...stageEventBase,
    kind: z.literal("overlayVisual"),
    overlayKind: z.enum(["paper-anchor", "sticker-image", "source-card"]),
    resolvedPath: z.string(),
    position: PositionSchema,
    size: SizeSchema,
    durationMs: z.number().int().nonnegative(),
  })
  .strict();
export type OverlayVisualEvent = z.infer<typeof OverlayVisualEventSchema>;

// ── StageEvent — CodeBlock (T10-codeblock-schemas) ─────────────────────────
// Pre-tokenized code lines + RAW narration beats (generated text, never ms).
// Word timings don't exist at emit (04-resolve emits []; 05.7-align fills them
// post-emit), so CodeBlockDispatcher resolves anchor->ms at render time.
export const CodeTokenSchema = z
  .object({
    content: z.string(),
    color: z.string().optional(),
    fontStyle: z.number().int().optional(),
  })
  .strict();
export type CodeToken = z.infer<typeof CodeTokenSchema>;

export const TokenLineSchema = z
  .object({
    tokens: z.array(CodeTokenSchema),
    diffKind: z.enum(["add", "del", "context"]).optional(),
  })
  .strict();
export type TokenLine = z.infer<typeof TokenLineSchema>;

// T10 §14 — a generated didactic narration beat. `text` is the spoken
// sentence; CodeBlockDispatcher subsequence-matches its leading words against
// the voice event's wordTimings to resolve the line reveal (no stored index).
export const CodeBeatSchema = z
  .object({
    text: z.string().min(1),
    lines: z.tuple([z.number().int(), z.number().int()]),
  })
  .strict();
export type CodeBeat = z.infer<typeof CodeBeatSchema>;

export const CodeBlockVisualEventSchema = z
  .object({
    ...stageEventBase,
    kind: z.literal("codeBlockVisual"),
    lines: z.array(TokenLineSchema),
    mode: z.enum(["annotated", "diff"]),
    theme: z.enum(["vitesse-dark", "vitesse-light"]),
    panel: z.enum(["left", "right"]),
    dimPrevious: z.boolean(),
    skipLines: z.array(z.number().int()).optional(),
    narrations: z.array(CodeBeatSchema).optional(),
    durationMs: z.number().int().nonnegative(),
  })
  .strict();
export type CodeBlockVisualEvent = z.infer<typeof CodeBlockVisualEventSchema>;

// >>> phase-fx-wide-visual-reflow (notationVisual stage event)
export const NotationVisualEventSchema = z
  .object({
    ...stageEventBase,
    kind: z.literal("notationVisual"),
    notation: MomentNotationSchema,
    speakerId: z.string().optional(),
    speakerPosition: PositionSchema.optional(),
    durationMs: z.number().int().nonnegative(),
  })
  .strict();
export type NotationVisualEvent = z.infer<typeof NotationVisualEventSchema>;
// <<< phase-fx-wide-visual-reflow

export const StageEventSchema = z.discriminatedUnion("kind", [
  CodeBlockVisualEventSchema, // T10-codeblock-union
  NotationVisualEventSchema, // phase-fx-wide-visual-reflow
  OverlayVisualEventSchema,
  EnvironmentEventSchema,
  CameraMoveEventSchema,
  StateChangeEventSchema,
  CharacterEntranceEventSchema,
  CharacterExitEventSchema,
  CharacterVariantEventSchema,
  CharacterActionEventSchema,
  CharacterPositionEventSchema,
  FrameCaptionEventSchema,
  LocationCaptionEventSchema,
  OverlayTextEventSchema,
  SfxTextVisualEventSchema,
  SplitScreenEventSchema,
  BubbleEventSchema,
]);
export type StageEvent = z.infer<typeof StageEventSchema>;

// ─── §F. DebugSummary ──────────────────────────────────────────────────────

export const ActSummarySchema = z
  .object({
    name: z.string(),
    startMs: z.number().int().nonnegative(),
    endMs: z.number().int().nonnegative(),
    durationMs: z.number().int().nonnegative(),
    momentCount: z.number().int().nonnegative(),
    momentIds: z.array(z.string()),
  })
  .strict();
export type ActSummary = z.infer<typeof ActSummarySchema>;

export const CharacterLifelineEventSchema = z.discriminatedUnion("kind", [
  z
    .object({
      ms: z.number().int().nonnegative(),
      kind: z.literal("enter"),
      variant: z.string(),
      position: PositionSchema,
      flip: z.boolean(),
      size: SizeSchema,
      momentId: z.string(),
    })
    .strict(),
  z
    .object({
      ms: z.number().int().nonnegative(),
      kind: z.literal("exit"),
      momentId: z.string(),
    })
    .strict(),
  z
    .object({
      ms: z.number().int().nonnegative(),
      kind: z.literal("variantChange"),
      variant: z.string(),
      momentId: z.string(),
    })
    .strict(),
  z
    .object({
      ms: z.number().int().nonnegative(),
      kind: z.literal("positionChange"),
      position: PositionSchema,
      size: SizeSchema,
      flip: z.boolean(),
      momentId: z.string(),
    })
    .strict(),
  z
    .object({
      ms: z.number().int().nonnegative(),
      kind: z.literal("actionChange"),
      action: ActionNameSchema,
      momentId: z.string(),
    })
    .strict(),
  z
    .object({
      ms: z.number().int().nonnegative(),
      kind: z.literal("speakStart"),
      text: z.string(),
      register: z.string(),
      audioKind: z.enum(["speech", "voiceOnly"]),
      momentId: z.string(),
    })
    .strict(),
  z
    .object({
      ms: z.number().int().nonnegative(),
      kind: z.literal("speakEnd"),
      momentId: z.string(),
    })
    .strict(),
]);
export type CharacterLifelineEvent = z.infer<
  typeof CharacterLifelineEventSchema
>;

export const CharacterLifelineSchema = z
  .object({
    characterId: z.string(),
    totalOnscreenMs: z.number().int().nonnegative(),
    speakingMs: z.number().int().nonnegative(),
    events: z.array(CharacterLifelineEventSchema),
  })
  .strict();
export type CharacterLifeline = z.infer<typeof CharacterLifelineSchema>;

export const MusicPlanEntrySchema = z
  .object({
    startMs: z.number().int().nonnegative(),
    endMs: z.number().int().nonnegative(),
    track: z.string().nullable(),
    volumeStart: z.number().min(0).max(1),
    volumeEnd: z.number().min(0).max(1),
    transition: z.enum(["enter", "switch", "duck", "swell", "steady", "exit"]),
    /** Fade-out ramp (ms) when this span is closed by a music
     * `exit` event — the span's gain ramps to 0 over the final
     * fadeOutMs, landing on endMs. Absent for spans closed by a
     * following `enter` (a hard switch) or by the episode end. */
    fadeOutMs: z.number().int().nonnegative().optional(),
  })
  .strict();
export type MusicPlanEntry = z.infer<typeof MusicPlanEntrySchema>;

export const CaptionIntervalSchema = z
  .object({
    startMs: z.number().int().nonnegative(),
    endMs: z.number().int().nonnegative(),
    text: z.string(),
    momentId: z.string(),
  })
  .strict();
export type CaptionInterval = z.infer<typeof CaptionIntervalSchema>;

export const CameraPlanEntrySchema = z
  .object({
    move: CameraMoveSchema,
    startMs: z.number().int().nonnegative(),
    endMs: z.number().int().nonnegative(),
    durationMs: z.number().int().nonnegative(),
    spannedMomentIds: z.array(z.string()),
  })
  .strict();
export type CameraPlanEntry = z.infer<typeof CameraPlanEntrySchema>;

export const AssetManifestSchema = z
  .object({
    voiceFiles: z.array(z.string()),
    sfxFiles: z.array(z.string()),
    impactSoundFiles: z.array(z.string()),
    musicTracks: z.array(z.string()),
    ambientLoops: z.array(z.string()),
    characterVariants: z.record(z.string(), z.array(z.string())),
    livingBackgroundVariants: z.array(z.string()),
    totalAudioSeconds: z.number().nonnegative(),
  })
  .strict();
export type AssetManifest = z.infer<typeof AssetManifestSchema>;

export const EpisodeCountsSchema = z
  .object({
    moments: z.number().int().nonnegative(),
    voiceEvents: z.number().int().nonnegative(),
    sfxEvents: z.number().int().nonnegative(),
    bubbleEvents: z.number().int().nonnegative(),
    characterEvents: z.number().int().nonnegative(),
    musicEvents: z.number().int().nonnegative(),
    holds: z.number().int().nonnegative(),
    speechMoments: z.number().int().nonnegative(),
    voiceOnlyMoments: z.number().int().nonnegative(),
    holdMoments: z.number().int().nonnegative(),
  })
  .strict();
export type EpisodeCounts = z.infer<typeof EpisodeCountsSchema>;

export const InvariantChecksSchema = z
  .object({
    timelineSorted: z.boolean(),
    durationsConsistent: z.boolean(),
    allCharactersAccountedFor: z.boolean(),
    allBubblesHaveVoice: z.boolean(),
    musicEntersHaveExits: z.boolean(),
    allAudioFilesPresent: z.boolean(),
    allVariantsRegistered: z.boolean(),
  })
  .strict();
export type InvariantChecks = z.infer<typeof InvariantChecksSchema>;

export const DebugSummarySchema = z
  .object({
    acts: z.array(ActSummarySchema),
    characterLifelines: z.record(z.string(), CharacterLifelineSchema),
    musicPlan: z.array(MusicPlanEntrySchema),
    captionPlan: z
      .object({
        frame: z.array(CaptionIntervalSchema),
        location: z.array(CaptionIntervalSchema),
        overlay: z.array(CaptionIntervalSchema),
      })
      .strict(),
    cameraPlan: z.array(CameraPlanEntrySchema),
    assets: AssetManifestSchema,
    counts: EpisodeCountsSchema,
    invariants: InvariantChecksSchema,
  })
  .strict();
export type DebugSummary = z.infer<typeof DebugSummarySchema>;

// ─── §G. Meta + warnings ───────────────────────────────────────────────────

export const CoverSubjectConfigSchema = z
  .object({
    kind: z.string(),
    label: z.string(),
    secondaryLabel: z.string().optional(),
  })
  .strict();
export type CoverSubjectConfig = z.infer<typeof CoverSubjectConfigSchema>;

export const CoverConfigSchema = z
  .object({
    poses: z.record(z.string(), z.string()),
    background: ResolvedBackgroundSchema,
    // covers/RULING-294 §3: viewer-facing cover title, separate from
    // meta.title (the internal identifier). Additive optional field —
    // no SCHEMA_VERSION bump per docs/IR_SPEC.md's additive-field
    // policy. episodeCover's displayTitle builder enforces the 5-word/
    // 28-char ceiling and REQUIRES this field for the slot-based
    // design; absence is a build-time typed failure there, not here.
    displayTitle: z.string().optional(),
    // covers/RULING-295 §0/§1: a real, nameable per-episode subject
    // object, kept as IR content data. `kind`/`label` are raw strings
    // here, unenforced by this schema (same boundary discipline as
    // displayTitle's word/char ceiling above). NOTE (RULING-297
    // conformance (b)): the glyph-device RENDERER that used to consume
    // this field (episodeCover's subjectLibrary.ts/SubjectDevice.tsx,
    // covers-SOW-10/11) is retired — a real staged scene replaces an
    // icon per RULING-297 §3. This field itself is untouched; it is
    // simply not read by the new archetype-based cover system yet.
    subject: CoverSubjectConfigSchema.optional(),
  })
  .strict();
export type CoverConfig = z.infer<typeof CoverConfigSchema>;

export const CtaConfigSchema = z
  .object({
    text: z.string(),
    url: z.string().optional(),
  })
  .strict();
export type CtaConfig = z.infer<typeof CtaConfigSchema>;

export const EpisodeMetaSchema = z
  .object({
    id: z.string(),
    slug: z.string(),
    title: z.string(),
    description: z.string(),
    pillar: PillarSchema,
    brandId: z.string().optional(),
    characters: z.array(z.string()),
    fps: z.number().int().positive(),
    totalDurationMs: z.number().int().nonnegative(),
    sourcePath: z.string(),
    sourceHash: z.string(),
    generatedAt: z.string(),
    compilerVersion: z.string(),
    voicePaletteVersion: z.number().int().nonnegative(),
    mood: MusicMoodSchema.optional(),
    /** "chiptune" (default) | "vault" — selects music-bed source at materialize. */
    musicSource: z.enum(["chiptune", "vault"]).optional(),
    cover: CoverConfigSchema,
    cta: CtaConfigSchema,
  })
  .strict();
export type EpisodeMeta = z.infer<typeof EpisodeMetaSchema>;

export const CompilerWarningSchema = z
  .object({
    level: z.enum(["lint", "warn"]),
    rule: z.string(),
    message: z.string(),
    momentId: z.string().optional(),
    sourceLine: z.number().int().nonnegative().optional(),
    hint: z.string().optional(),
  })
  .strict();
export type CompilerWarning = z.infer<typeof CompilerWarningSchema>;

// ─── §H. CompiledEpisode ───────────────────────────────────────────────────

export const CompiledEpisodeSchema = z
  .object({
    schemaVersion: z.literal(SCHEMA_VERSION),
    meta: EpisodeMetaSchema,
    moments: z.array(CompiledMomentSchema),
    audioTimeline: z.array(AudioEventSchema),
    stageTimeline: z.array(StageEventSchema),
    debug: DebugSummarySchema,
    warnings: z.array(CompilerWarningSchema),
  })
  .strict()
  .superRefine((episode, context) => {
    try {
      admitArticulatedEpisodeTimeline(episode);
    } catch (error) {
      context.addIssue({
        code: z.ZodIssueCode.custom,
        path: ["moments"],
        message: error instanceof Error ? error.message : String(error),
      });
    }
    episode.moments.forEach((moment, index) => {
      if (!moment.articulated) return;
      try {
        admitArticulatedMoment(moment.articulated, moment, {
          ...moment.articulated.production.delivery,
          fps: episode.meta.fps,
          experimentalArticulated: true,
        });
      } catch (error) {
        context.addIssue({
          code: z.ZodIssueCode.custom,
          path: ["moments", index, "articulated"],
          message: error instanceof Error ? error.message : String(error),
        });
      }
    });
  });
export type CompiledEpisode = z.infer<typeof CompiledEpisodeSchema>;

// ─── Timing helpers (seconds → ms seam; SOW Rev 20 Amendment A §A.4) ───
export { secToMs, toWordTimingsMs } from "./timing";
export type { AsrWordTiming } from "./timing";

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"code/packages/episode-ir/docs/articulated-speech-v1.md","bytes":3801,"sha256":"c2ad70faaac1d520be86141c1761ee02e810a59f411e7f1fccfc0faf4211708e","encoding":"utf8"}
~~~~~~~~
# Registered cutout speech

Created and reviewed 2026-09-08. Experimental; paint qualification remains UNKNOWN.

An articulated moment can bind visible speech to one actor's registered visual
region through `speech`. The binding declares `actorRef`, `regionRef`, `speaker`,
`audioFile`, `audioDigest`, `audioDataUrl`, `durationMs`, `text`, `restStateRef`, and
`alignment`. Alignment contains `method: authored-exposures`, an explicit provenance
description, the exact episode `wordTimings`, and `exposures` containing `startMs`,
`endMs`, `stateRef`, and a descriptive `label`.

Exposures exactly partition the clip from zero to its duration. Silence is an
explicit rest exposure. State references must exist and paint at least one part.
This represents authored mouth holds and pose changes; it does not infer phonemes
from words or certify lip synchrony. An exposure can name a viseme drawing, but
its label alone is not measured phonetic evidence. Other face regions remain
independent, using ordinary registered visual tracks for eyes and expression.

Admission owns a parsed copy of the input and lowers the exposure plan into a
reserved `episode-speech` performance with an identity time map and one visual
track. Competing authored tracks on the bound region are refused. Exposures use
integer source ticks; a millisecond boundary that cannot be represented on the
production's tick grid is refused. At clip end the region returns to its declared
rest state. All playback goes through the same stateless rigging resolver, so
scrubbing and dropped frame requests do not accumulate animation state.

The visible speech speaker, file reference, text, duration and word timings must
match the compiled moment. The single emitted voice event must match the same
content and the moment's scheduling interval. A voice event may schedule the
whole moment while the actual clip ends earlier. Missing, duplicate and mismatched
events are refused, including video-sourced voice that would otherwise play twice.
Word timings must be positive, ordered, nonoverlapping and inside the audio clip.

Playback hashes the actual inline audio bytes before use and checks duration from
the sound data, with at most one millisecond of integer metadata rounding. PCM
RIFF/WAVE is inspected directly: chunk bounds, declared file length, codec, sample
rate, channel count, block alignment and data frame count must agree. Integer PCM
8/16/24/32-bit and 32-bit IEEE float are supported. Browser MPEG playback uses
`OfflineAudioContext.decodeAudioData`; a Node host without that decoder refuses
MPEG and should materialize PCM WAVE. For an existing MP3, a producer can run
`ffmpeg -i source.mp3 -ac 1 -ar 48000 -c:a pcm_s16le output.wav`, hash the WAV, and
derive timing from its sample count. The source MP3 hash belongs in the producer's
provenance; a transcode must not reuse the MP3 digest or stale duration metadata.
Malformed audio or a duration mismatch cannot be relabeled as verified transport.

The Remotion `ArticulatedDispatcher` plays the verified data URL directly on the
moment clock. `EpisodeComposition` excludes this bound voice from the legacy
`VoiceDispatcher`, preventing duplicate audio and mutable file rereads. Decode
failure cancels the render. Raster inventories and the speech binding remain
explicit; neither unknown paint quality nor missing drawing bytes falls back to
a legacy whole-body mouth variant.

Tests include a fixed PCM fixture, exact exposure boundaries, out-of-order reads,
caller mutation during async verification, changed sound bytes, a valid hash with
incorrect duration, duplicate voice events, mismatched captions, invalid exposure
partitions, invisible/missing states and competing region ownership. A real cast
render and listen remain necessary for artistic acceptance.

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"code/packages/episode-ir/tests/unit/articulated-speech.test.ts","bytes":8725,"sha256":"5e2310a49c32ef1a9b45227b60d551ef251f919203d10547ba0f685c329ddf04","encoding":"utf8"}
~~~~~~~~
import { createHash } from "node:crypto";
import { describe, expect, it } from "vitest";
import { createRiggingExample } from "@sa/rigging";
import {
  createArticulatedPlayback,
  admitArticulatedEpisodeTimeline,
  type MomentArticulated,
} from "../../src/articulated";
import type { ArticulatedSpeech } from "../../src/articulated-speech";

const FACE_MOUTH = "face-mouth";
const CLOSED_PART = 'data-part="speech-closed"';

function fixture() {
  const production = createRiggingExample("duck", "square");
  const actor = production.actors[0];
  for (const [index, name] of ["closed", "open"].entries()) {
    actor.rig.parts.push({
      id: "speech-" + name,
      role: "mouth",
      kind: "rigid-polygon",
      bone: "head",
      attachment: [1, 0, 0, 1, 0, 0],
      visible: index === 0,
      fill: "#001122",
      drawOrder: 900 + index,
      vertices: [
        [-8, 0],
        [8, 0],
        [0, 3 + index * 8],
      ],
    });
  }
  actor.visuals = {
    drawings: [],
    regions: [
      {
        id: FACE_MOUTH,
        partRefs: ["speech-closed", "speech-open"],
        contactIds: [],
        initialStateRef: "closed",
        boundaryTransition: { kind: "pose-cut", reason: "Cutout mouth" },
        material: {
          kind: "paper-cutout",
          jointStyle: "unspecified",
          deformation: "rigid",
          maxStretchRatio: 1,
          maxShearCosine: 0,
        },
        states: ["closed", "open"].map((name) => ({
          id: name,
          representation: "articulated" as const,
          parts: ["closed", "open"].map((part) => ({
            partRef: "speech-" + part,
            visible: part === name,
            drawingRef: null,
          })),
        })),
      },
    ],
  };
  // Independent PCM WAV fixture: 8000 mono signed-16 samples, exactly one second.
  const wav = Buffer.alloc(44 + 16000);
  wav.write("RIFF", 0);
  wav.writeUInt32LE(wav.length - 8, 4);
  wav.write("WAVEfmt ", 8);
  wav.writeUInt32LE(16, 16);
  wav.writeUInt16LE(1, 20);
  wav.writeUInt16LE(1, 22);
  wav.writeUInt32LE(8000, 24);
  wav.writeUInt32LE(16000, 28);
  wav.writeUInt16LE(2, 32);
  wav.writeUInt16LE(16, 34);
  wav.write("data", 36);
  wav.writeUInt32LE(16000, 40);
  const words = [{ word: "Hello", startMs: 200, endMs: 650 }];
  const speech: ArticulatedSpeech = {
    actorRef: actor.id,
    regionRef: FACE_MOUTH,
    speaker: "fixture",
    audioFile: "voice/test.wav",
    audioDigest: "sha256:" + createHash("sha256").update(wav).digest("hex"),
    audioDataUrl: "data:audio/wav;base64," + wav.toString("base64"),
    durationMs: 1000,
    text: "Hello",
    restStateRef: "closed",
    alignment: {
      method: "authored-exposures",
      provenance: "Synthetic timing fixture, not measured speech",
      wordTimings: words,
      exposures: [
        { startMs: 0, endMs: 250, stateRef: "closed", label: "Rest" },
        {
          startMs: 250,
          endMs: 600,
          stateRef: "open",
          label: "Authored open exposure",
        },
        { startMs: 600, endMs: 1000, stateRef: "closed", label: "Return" },
      ],
    },
  };
  const input: MomentArticulated = {
    schemaVersion: "ducktyper-episode-articulated/1",
    intent: "EXPERIMENTAL",
    qualification: "UNKNOWN",
    castOwnership: "whole-moment",
    production,
    rasterAssets: [],
    speech,
  };
  const timing = {
    startMs: 1000,
    endMs: 3000,
    durationMs: 2000,
    characters: [],
    audio: {
      kind: "speech",
      speaker: "fixture",
      audioFile: speech.audioFile,
      durationMs: 1000,
      text: "Hello",
      wordTimings: structuredClone(words),
    },
  };
  return { input, timing, speech };
}
const composition = {
  width: 512,
  height: 512,
  fps: 30,
  experimentalArticulated: true,
};

describe("bound cutout speech", () => {
  it("refuses valid hashed PCM whose actual duration disagrees with the timing metadata", async () => {
    const { input, timing, speech } = fixture();
    const wav = Buffer.from(
      speech.audioDataUrl.split(",")[1],
      "base64",
    ).subarray(0, 8044);
    wav.writeUInt32LE(8036, 4);
    wav.writeUInt32LE(8000, 40);
    speech.audioDigest =
      "sha256:" + createHash("sha256").update(wav).digest("hex");
    speech.audioDataUrl = "data:audio/wav;base64," + wav.toString("base64");
    await expect(
      createArticulatedPlayback(input, timing, composition),
    ).rejects.toThrow("ARTICULATED_AUDIO_DURATION_MISMATCH");
  });

  it("binds the sole emitted voice event and refuses duplicate or different captions", () => {
    const { input, timing } = fixture();
    const voice = {
      ...timing.audio,
      kind: "voice",
      type: "speech",
      momentId: "m1",
      startMs: 1000,
      endMs: 3000,
      durationMs: 2000,
    };
    const episode = {
      meta: { totalDurationMs: 3000 },
      moments: [{ ...timing, id: "m1", articulated: input }],
      audioTimeline: [voice],
    };
    expect(() => admitArticulatedEpisodeTimeline(episode)).not.toThrow();
    episode.audioTimeline.push(voice);
    expect(() => admitArticulatedEpisodeTimeline(episode)).toThrow(
      "ARTICULATED_SPEECH_TIMELINE_MISMATCH",
    );
    episode.audioTimeline.pop();
    episode.audioTimeline[0] = { ...voice, text: "Different captions" };
    expect(() => admitArticulatedEpisodeTimeline(episode)).toThrow(
      "ARTICULATED_SPEECH_TIMELINE_MISMATCH",
    );
  });

  it("plays exact exposures and pinned audio on one clock with stable scrubbing", async () => {
    const { input, timing, speech } = fixture();
    const playback = await createArticulatedPlayback(
      input,
      timing,
      composition,
    );
    expect(playback.speech?.dataUrl).toBe(speech.audioDataUrl);
    expect(playback.speech?.firstFrame).toBe(30);
    expect(playback.sample(37)!.svg).toContain(CLOSED_PART);
    const open = playback.sample(38)!.svg;
    expect(open).toContain('data-part="speech-open"');
    expect(open).not.toContain(CLOSED_PART);
    expect(playback.sample(60)!.svg).toContain(CLOSED_PART);
    expect(playback.sample(38)!.svg).toBe(open);
    expect(
      input.production.actors[0].performances.some(
        (value) => value.id === "episode-speech",
      ),
    ).toBe(false);
  });

  it("does not reread caller audio, timing or exposures after admission", async () => {
    const { input, timing, speech } = fixture();
    const original = speech.audioDataUrl;
    const pending = createArticulatedPlayback(input, timing, composition);
    speech.audioDataUrl = "data:audio/wav;base64,YmFk";
    speech.alignment.exposures[1].stateRef = "closed";
    timing.audio.wordTimings[0].endMs = 9999;
    const playback = await pending;
    expect(playback.speech?.dataUrl).toBe(original);
    expect(playback.sample(38)!.svg).toContain('data-part="speech-open"');
  });

  it("rejects changed audio bytes despite unchanged timing and source path", async () => {
    const { input, timing, speech } = fixture();
    speech.audioDataUrl = "data:audio/wav;base64,YmFk";
    await expect(
      createArticulatedPlayback(input, timing, composition),
    ).rejects.toThrow("ARTICULATED_AUDIO_DIGEST_MISMATCH");
  });

  it.each([
    "speaker",
    "audioFile",
    "text",
    "durationMs",
    "wordTimings",
  ] as const)("rejects different %s", async (field) => {
    const { input, timing } = fixture();
    const bad = {
      ...timing,
      audio: {
        ...timing.audio,
        [field]:
          field === "durationMs"
            ? 900
            : field === "wordTimings"
              ? []
              : "changed",
      },
    };
    await expect(
      createArticulatedPlayback(input, bad, composition),
    ).rejects.toThrow("ARTICULATED_SPEECH_AUDIO_MISMATCH");
  });

  it.each([
    "gap",
    "overlap",
    "missing-tail",
    "missing-state",
    "hidden-state",
    "other-owner",
  ])("rejects %s", async (fault) => {
    const { input, timing, speech } = fixture();
    const actor = input.production.actors[0];
    if (fault === "gap") speech.alignment.exposures[1].startMs++;
    if (fault === "overlap") speech.alignment.exposures[1].startMs--;
    if (fault === "missing-tail") speech.alignment.exposures.pop();
    if (fault === "missing-state")
      speech.alignment.exposures[1].stateRef = "missing";
    if (fault === "hidden-state")
      actor.visuals!.regions[0].states[1].parts.forEach((part) => {
        part.visible = false;
      });
    if (fault === "other-owner")
      actor.performances[0].visualTracks = [
        { id: "other", regionRef: FACE_MOUTH, priority: 1, keys: [] },
      ];
    await expect(
      createArticulatedPlayback(input, timing, composition),
    ).rejects.toThrow(/ARTICULATED_SPEECH_/);
  });
});

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"code/packages/comic-episodes/src/EpisodeComposition.tsx","bytes":13702,"sha256":"9f2db6cd95c23e98035b8926e92a27221200aeb5caabb1367fed9c64e23c1d7b","encoding":"utf8"}
~~~~~~~~
// packages/comic-episodes/src/EpisodeComposition.tsx
//
// The single Remotion composition for an IR-driven episode.
// Layer stack (bottom→top):
//
//   AUDIO LAYER (invisible, scheduling only)
//     VoiceDispatcher
//     MusicDispatcher
//     SfxDispatcher
//     AmbientDispatcher
//
//   STAGE LAYER (wrapped in CameraDispatcher)
//     EnvironmentDispatcher (background)
//       FurnitureDispatcher (ambient furniture — beneath characters)
//       PropDispatcher (RULING-101 props — beneath characters)
//       CharacterDispatcher
//       SfxTextDispatcher
//
//   STABLE OVERLAY LAYER (NOT camera-transformed)
//     SplitScreenDispatcher (stub for week 3)
//     BubbleDispatcher
//     CaptionsDispatcher
//
//   FRAME CHROME LAYER
//     EpisodeCover (isolated first two-frame feed-poster chapter; hard cut out)
//     EpisodeOutro (last 120 frames, fades in)

import React from "react";
import { admitArticulatedEpisodeTimeline } from "@sa/episode-ir";
import { AbsoluteFill, useCurrentFrame, useVideoConfig } from "remotion";

import type { EpisodeProps } from "./loader";
import { framesToMs } from "./helpers/timeMath";
import { MonoFont } from "./MonoFont"; // T10-cb-monofont-import
import { BrandFont } from "./BrandFont"; // DG-D24-brandfont-import
import { SerifFont } from "./SerifFont"; // font-infra-SOW-1-serif-import
import { BitcountFont } from "./BitcountFont";

import { VoiceDispatcher } from "./dispatchers/VoiceDispatcher";
import { MusicDispatcher } from "./dispatchers/MusicDispatcher";
import { SfxDispatcher } from "./dispatchers/SfxDispatcher";
import { AmbientDispatcher } from "./dispatchers/AmbientDispatcher";
import { EnvironmentDispatcher } from "./dispatchers/EnvironmentDispatcher";
import { CharacterDispatcher } from "./dispatchers/CharacterDispatcher";
import { ArticulatedDispatcher } from "./dispatchers/ArticulatedDispatcher";
import { VideoOverlayDispatcher } from "./dispatchers/VideoOverlayDispatcher";
import { CameraDispatcher } from "./dispatchers/CameraDispatcher";
import { CaptionsDispatcher } from "./dispatchers/CaptionsDispatcher";
import { ZeppelinTakeawayDispatcher } from "./dispatchers/ZeppelinTakeawayDispatcher";
import { OverlayDispatcher } from "./dispatchers/OverlayDispatcher";
import { SfxTextDispatcher } from "./dispatchers/SfxTextDispatcher";
import { SplitScreenDispatcher } from "./dispatchers/SplitScreenDispatcher";
import { BubbleDispatcher } from "./dispatchers/BubbleDispatcher";
import { CodeBlockDispatcher } from "./dispatchers/CodeBlockDispatcher"; // T10-cb-dispatcher-import
import { TextLayoutDispatcher } from "./dispatchers/TextLayoutDispatcher"; // phase-fx-text-layout-mount
import { NotationDispatcher } from "./dispatchers/NotationDispatcher"; // phase-fx-notation-mount
// >>> phase-fx-matrix-diagram
import { DiagramDispatcher } from "./dispatchers/DiagramDispatcher";
// <<< phase-fx-matrix-diagram
// >>> phase-fx-sidebar-panel
import { SidebarDispatcher } from "./dispatchers/SidebarDispatcher";
// <<< phase-fx-sidebar-panel
// >>> phase-fx-container-boxes
import { ContainerDispatcher } from "./dispatchers/ContainerDispatcher";
// <<< phase-fx-container-boxes
import { FurnitureDispatcher } from "./dispatchers/FurnitureDispatcher";
import { PropDispatcher } from "./dispatchers/PropDispatcher";
import { characterStatesAt } from "./timeline/characterStates";
import { findLastActiveBefore } from "./timeline/activeStateAtTime";
import { settledCharacterRect } from "./helpers/characterRect";
import { resolveRuntimeEmittersAgainstCast } from "./helpers/runtimeEmitterObstacles";

import {
  EpisodeCover,
  COVER_FRAMES,
  type EpisodeCoverProps,
} from "./components/EpisodeCover";
import { EpisodeOutro, OUTRO_DURATION_F } from "./components/EpisodeOutro";
import { colors } from "./brand/descriptor";
import { EpisodeBrandFrame } from "./brand/EpisodeBrandFrame";

import { DEFAULT_ASPECT_RATIO } from "./helpers/ratioToDimensions";

export const EpisodeComposition: React.FC<EpisodeProps> = ({
  episode,
  actions,
  aspectRatio,
  motion,
  coverDesign,
  mirrorSafeByKey,
  authoredCharacterEffectsOnly,
  experimentalArticulated,
}) => {
  // Hooks first — never conditionally call them (react/rules-of-hooks).
  const frame = useCurrentFrame();
  const { fps, width, height, durationInFrames } = useVideoConfig();

  // Guard: calculateEpisodeMetadata always populates `episode` and `actions`
  // at render time. If either is missing, Remotion is rendering before
  // metadata resolved (e.g. a transient studio-mode flash) — render nothing
  // rather than crash. See loader.ts for why these are typed optional.
  // `motion` is NOT included in this guard — per RULING-287's
  // additive/absent-is-safe contract, a missing baked-residual map must
  // never block a render; CharacterDispatcher/VideoOverlayDispatcher and
  // applyIdleAnimation all treat `motion === undefined` as "no residual",
  // not an error state.
  if (!episode || !actions) {
    return null;
  }
  admitArticulatedEpisodeTimeline(episode);
  const ratio = aspectRatio ?? DEFAULT_ASPECT_RATIO;
  const tMs = framesToMs(frame, fps);

  const { stageTimeline, audioTimeline, moments } = episode;

  // Active-moment lookup — required for stage dispatchers whose payload is a
  // per-moment array rather than a sparse event stream. Furniture is the
  // first such dispatcher (Rev 13 T3); characters and bubbles read from the
  // stage timeline event stream instead. O(n) per frame is fine — episodes
  // have tens of moments, not thousands, and the closed-open interval
  // [startMs, endMs) matches the timing pass in stage 05-emit. Outside any
  // moment (e.g. before t=0 or after the last endMs) `activeMoment` is
  // undefined and we pass `[]` so the dispatcher renders nothing.
  const activeMoment = moments.find(
    (m) =>
      BigInt(frame) * 1000n >= BigInt(m.startMs) * BigInt(fps) &&
      BigInt(frame) * 1000n < BigInt(m.endMs) * BigInt(fps),
  );
  const requestedFurniture = activeMoment?.furniture ?? [];
  const requestedProps = activeMoment?.props ?? [];
  const sceneEnv = findLastActiveBefore(
    stageTimeline,
    tMs,
    (event) => event.kind === "environment",
  );
  const sceneVariant =
    sceneEnv?.kind === "environment" ? sceneEnv.scene : undefined;
  const castHulls = Array.from(
    characterStatesAt(
      activeMoment?.articulated ? [] : stageTimeline,
      tMs,
    ).values(),
  )
    .filter((state) => state.species !== "video-human")
    .map((state) =>
      settledCharacterRect(state, width, height, ratio, sceneVariant),
    );
  // Runtime emitters are resolved once against painted cast geometry, then the
  // exact result feeds both visual dispatchers and BubbleDispatcher's canonical
  // obstacle inventory.  The renderer therefore cannot paint an emitter in a
  // slot the verifier believes is empty.
  const { furniture: activeFurniture, props: activeProps } =
    resolveRuntimeEmittersAgainstCast({
      furniture: requestedFurniture,
      props: requestedProps,
      castHulls,
      canvasWidth: width,
      canvasHeight: height,
    });

  return (
    <AbsoluteFill style={{ backgroundColor: colors.background, width, height }}>
      {/* Audio layer — invisible, scheduling only. */}
      <MonoFont />{" "}
      {/* T10-cb-monofont-mount: register JetBrains Mono before frame capture */}
      <BrandFont />{" "}
      {/* DG-D24-brandfont-mount: register Space Grotesk repo-wide before frame capture */}
      <SerifFont />{" "}
      {/* font-infra-SOW-1-serif-mount: register Source Serif 4 before frame capture */}
      <BitcountFont />
      <VoiceDispatcher
        audioTimeline={audioTimeline.filter(
          (event) =>
            event.kind !== "voice" ||
            !episode.moments.some(
              (moment) =>
                moment.id === event.momentId && moment.articulated?.speech,
            ),
        )}
        fps={fps}
      />
      <MusicDispatcher episode={episode} fps={fps} />
      <SfxDispatcher audioTimeline={audioTimeline} fps={fps} />
      <AmbientDispatcher audioTimeline={audioTimeline} fps={fps} />
      {/* Stage layer — wrapped in camera transform. */}
      <EnvironmentDispatcher
        stageTimeline={stageTimeline}
        tMs={tMs}
        aspectRatio={ratio}
      >
        <CameraDispatcher stageTimeline={stageTimeline} tMs={tMs}>
          {/* Furniture renders first — it's ambient, sits behind characters
              and pedagogical primitives. Pans/zooms with the camera because
              it's inside CameraDispatcher.
              The active moment's furniture array is selected above by
              walking `episode.moments` for the moment whose
              [startMs, endMs) range contains the current `tMs`. Outside
              any moment (cover/outro overlap) `activeFurniture` is []
              and the dispatcher renders nothing — SOW Rev 13 §14.3 T14
              is now wired end-to-end. */}
          <FurnitureDispatcher furniture={activeFurniture} />
          {/* Props render alongside furniture — ambient, non-character,
              beneath CharacterDispatcher (RULING-101: props are a peer
              category to characters, not a character-machinery concept).
              Same active-moment selection as furniture above. */}
          <PropDispatcher props={activeProps} />
          {!activeMoment?.articulated ? (
            <>
              <CharacterDispatcher
                stageTimeline={stageTimeline}
                audioTimeline={audioTimeline}
                tMs={tMs}
                fps={fps}
                canvasWidth={width}
                canvasHeight={height}
                aspectRatio={ratio}
                motion={motion}
                mirrorSafeByKey={mirrorSafeByKey}
                authoredCharacterEffectsOnly={authoredCharacterEffectsOnly}
              />
              <VideoOverlayDispatcher
                stageTimeline={stageTimeline}
                audioTimeline={audioTimeline}
                tMs={tMs}
                fps={fps}
                canvasWidth={width}
                canvasHeight={height}
                aspectRatio={ratio}
                motion={motion}
              />
            </>
          ) : null}
          <SfxTextDispatcher
            stageTimeline={stageTimeline}
            tMs={tMs}
            fps={fps}
          />
          {activeMoment ? (
            <ZeppelinTakeawayDispatcher
              episodeId={episode.meta.id}
              moment={activeMoment}
              stageTimeline={stageTimeline}
              audioTimeline={audioTimeline}
              tMs={tMs}
              canvasWidth={width}
              canvasHeight={height}
              aspectRatio={ratio}
            />
          ) : null}
          <BubbleDispatcher
            stageTimeline={stageTimeline}
            audioTimeline={audioTimeline}
            tMs={tMs}
            fps={fps}
            canvasWidth={width}
            canvasHeight={height}
            aspectRatio={ratio}
            fontSize={Math.round(width * 0.025)}
            furniture={activeFurniture}
            props={activeProps}
          />
        </CameraDispatcher>
      </EnvironmentDispatcher>
      {activeMoment?.articulated ? (
        <ArticulatedDispatcher
          key={activeMoment.id}
          moment={activeMoment}
          frame={frame}
          width={width}
          height={height}
          fps={fps}
          experimentalArticulated={experimentalArticulated}
        />
      ) : null}
      {/* Stable overlay layer — NOT camera-transformed. */}
      <SplitScreenDispatcher stageTimeline={stageTimeline} tMs={tMs}>
        <OverlayDispatcher stageTimeline={stageTimeline} tMs={tMs} />
        <CodeBlockDispatcher
          stageTimeline={stageTimeline}
          audioTimeline={audioTimeline}
          fps={fps}
        />{" "}
        {/* T10-cb-dispatcher-render */}
        <CaptionsDispatcher
          stageTimeline={stageTimeline}
          tMs={tMs}
          canvasWidth={width}
          canvasHeight={height}
          aspectRatio={ratio}
        />
        <TextLayoutDispatcher activeMoment={activeMoment} fps={fps} />{" "}
        {/* >>> phase-fx-matrix-diagram */}
        <DiagramDispatcher activeMoment={activeMoment} fps={fps} />
        {/* <<< phase-fx-matrix-diagram */}
        {/* >>> phase-fx-sidebar-panel */}
        <SidebarDispatcher activeMoment={activeMoment} fps={fps} />
        {/* <<< phase-fx-sidebar-panel */}
        {/* >>> phase-fx-container-boxes */}
        <ContainerDispatcher activeMoment={activeMoment} fps={fps} />
        {/* <<< phase-fx-container-boxes */}
        <ContainerDispatcher activeMoment={activeMoment} fps={fps} />
        {/* phase-fx-notation-boxes */}
        {/* phase-fx-text-layout-mount */}
        <NotationDispatcher
          stageTimeline={stageTimeline}
          audioTimeline={audioTimeline}
          tMs={tMs}
          fps={fps}
          aspectRatio={ratio}
        />{" "}
        {/* phase-fx-notation-mount */}
      </SplitScreenDispatcher>
      {/* Frame chrome. */}
      {frame >= COVER_FRAMES && frame < durationInFrames - OUTRO_DURATION_F ? (
        <EpisodeBrandFrame width={width} height={height} />
      ) : null}
      <EpisodeCover
        episode={episode}
        aspectRatio={ratio}
        frame={frame}
        design={coverDesign as EpisodeCoverProps["design"]}
        mirrorSafeByKey={mirrorSafeByKey}
      />
      <EpisodeOutro
        episode={episode}
        frame={frame}
        fps={fps}
        width={width}
        height={height}
        totalFrames={durationInFrames}
      />
    </AbsoluteFill>
  );
};

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"code/packages/comic-episodes/src/dispatchers/ArticulatedDispatcher.tsx","bytes":2688,"sha256":"47cb49a8fe72d41eb1c856d17900d392dc70528d54d7b272dea4d8256d7c5f45","encoding":"utf8"}
~~~~~~~~
import React, { useEffect, useMemo, useState } from "react";
import {
  AbsoluteFill,
  Audio,
  Sequence,
  Img,
  cancelRender,
  continueRender,
  delayRender,
} from "remotion";
import { createArticulatedPlayback, type CompiledMoment } from "@sa/episode-ir";

/** Delivery-space output. Mount outside the legacy camera and character effects. */
export function ArticulatedDispatcher({
  moment,
  frame,
  width,
  height,
  fps,
  experimentalArticulated,
}: {
  moment: CompiledMoment;
  frame: number;
  width: number;
  height: number;
  fps: number;
  experimentalArticulated?: boolean;
}) {
  const task = useMemo(
    () => ({
      handle: delayRender("Verify articulated raster bindings"),
      promise: createArticulatedPlayback(moment.articulated, moment, {
        width,
        height,
        fps,
        experimentalArticulated,
      }),
    }),
    [moment, width, height, fps, experimentalArticulated],
  );
  const [ready, setReady] = useState<{
    task: typeof task;
    playback: Awaited<ReturnType<typeof createArticulatedPlayback>>;
  } | null>(null);
  useEffect(() => {
    let disposed = false;
    task.promise
      .then((playback) => {
        if (disposed) return;
        setReady({ task, playback });
        continueRender(task.handle);
      })
      .catch((error: unknown) => {
        if (!disposed)
          cancelRender(
            error instanceof Error ? error : new Error(String(error)),
          );
      });
    return () => {
      disposed = true;
      continueRender(task.handle);
    };
  }, [task]);
  // Never reuse a previously verified snapshot while replacement props are pending.
  if (ready?.task !== task) return null;
  const sample = ready.playback.sample(frame);
  if (!sample) return null;
  return (
    <AbsoluteFill
      data-articulated-moment={moment.id}
      data-paint-qualification="UNKNOWN"
      style={{ pointerEvents: "none" }}
    >
      {ready.playback.speech ? (
        <Sequence
          from={ready.playback.speech.firstFrame}
          durationInFrames={Math.max(
            1,
            Math.ceil((ready.playback.speech.durationMs * fps) / 1000),
          )}
          layout="none"
        >
          <Audio
            src={ready.playback.speech.dataUrl}
            onError={() =>
              cancelRender(new Error("ARTICULATED_AUDIO_DECODE_FAILED"))
            }
          />
        </Sequence>
      ) : null}
      <Img
        src={`data:image/svg+xml;charset=utf-8,${encodeURIComponent(sample.svg)}`}
        style={{ width, height }}
        onError={() =>
          cancelRender(new Error("ARTICULATED_IMAGE_DECODE_FAILED"))
        }
      />
    </AbsoluteFill>
  );
}

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"code/packages/comic-episodes/src/loader.ts","bytes":14198,"sha256":"39d0a7fd062a4249790802401423df416c488e6cadb7092f30016f3ca8eebe19","encoding":"utf8"}
~~~~~~~~
// packages/comic-episodes/src/loader.ts
//
// Remotion's `calculateMetadata` hook fetches the IR (and the sibling
// actions JSON) at evaluation time, validates them, and returns the
// hydrated props + composition dimensions.
//
// Per Decision W3.2 we deliberately do NOT bundle IR into the JS
// build. Each render passes the IR path as a prop; the same bundle
// can serve any episode.

import { staticFile } from "remotion";
import {
  CompiledEpisodeSchema,
  createArticulatedPlayback,
  type CompiledEpisode,
} from "@sa/episode-ir";
import {
  bakeIdleResidualsForElements,
  type IdleResidualMap,
} from "@sa/comic-primitives";
import type { ClampBindReport } from "@sa/motion";
import {
  DEFAULT_ASPECT_RATIO,
  dimensionsFor,
  isAspectRatio,
  type AspectRatio,
} from "./helpers/ratioToDimensions";
import { OUTRO_DURATION_F } from "./components/outroTiming";

/** Minimal action definition shape — read directly from the sibling JSON. */
export type EpisodeActionDefinition = Record<string, unknown>;
export type EpisodeActionsJson = Record<string, EpisodeActionDefinition>;

/**
 * The single Composition prop type. `episodeIRPath` is the only required
 * input; everything else is either user-overridable (aspectRatio, actionsPath)
 * or filled in at runtime by `calculateEpisodeMetadata` (episode, actions).
 *
 * Why one merged type instead of input/output split: Remotion's
 * `<Composition>` expects `defaultProps` and `component` to share a single
 * prop shape. With a split, TS rejects the assignment because the calculated
 * fields are required on the component but absent from defaults. Marking the
 * calculated fields optional here, then runtime-asserting them in the
 * component body, keeps Remotion's type-checker happy without `as unknown`
 * casts.
 */
export interface EpisodeProps {
  /** Path under the public dir (no leading slash). REQUIRED at runtime. */
  episodeIRPath: string;
  /**
   * Optional path to the actions JSON sibling. If omitted, we derive
   * `<episodeIRPath stripped of .ir.json>.actions.json`.
   */
  actionsPath?: string;
  /** Display ratio. Defaults to 9x16. */
  aspectRatio?: AspectRatio;
  /**
   * covers/RULING-294 (covers-SOW-9): explicit episode-cover design
   * override, threaded straight to EpisodeCover's own `design` prop.
   * Absent by default (auto-selection runs, per pickEpisodeCoverDesign's
   * existing behavior). Exists so a render's own props JSON (e.g.
   * still-cover.mjs's propsFile, or a `make episode-render` props
   * override) can select a specific registered design — currently the
   * only way to reach "slot-composite" (covers-SOW-9's new design,
   * deliberately excluded from blind auto-rotation pending an operator
   * eye-verdict on a small batch, per RULING-294 §5 step 2 — see
   * @sa/covers/episodeCover/metadata.ts's own header). NOT a new CLI
   * flag surface (out of this SOW's scope) — this is the existing
   * extensible props-JSON path the render pipeline already has.
   */
  coverDesign?: string;
  /**
   * motion-residual charter n:5, item a (RULING-289's tuning protocol —
   * "render the same fixture twice, residual on, residual off"): a clean,
   * real toggle for the on/off comparative render the protocol requires.
   * Defaults to `true`. When explicitly `false`, `calculateEpisodeMetadata`
   * skips the bake entirely (not just zeroes it post-hoc) — `motion` comes
   * back `{}` and `motionClampReport` comes back the all-zero report, so
   * the OFF render exercises the exact same "absent residual" code path
   * `sampleIdleResidual` already treats as safe (RULING-287's own
   * additive/absent-is-safe contract), rather than a separate "disabled"
   * branch that could drift from the real absent-map behavior.
   */
  motionResidualEnabled?: boolean;
  /**
   * Preserve only variants and actions explicitly authored in the episode
   * timeline. Generic lip-sync, blink, listening, sway, residual, and coiling
   * animation are disabled. Entrances, exits, position changes, and named
   * actions remain active.
   */
  authoredCharacterEffectsOnly?: boolean;
  /** Explicit preview only; never upgrades UNKNOWN paint qualification. */
  experimentalArticulated?: boolean;
  /**
   * RULING-342 §D.1 (cover) + SPARRING-RULING-PROFROD-LOGO-2026-08-20 s2/s8
   * (body, profrod-logo-normalize SOW-5) — pre-resolved (charId/variant) ->
   * mirrorable, Node-side, BEFORE this props JSON reaches the Remotion
   * bundle. Threaded to BOTH EpisodeCover -> ComicCover's own
   * mirrorSafeByKey prop AND CharacterDispatcher -> resolveCharacterAssetAtFrame's
   * MirrorSafeMap param (see either component's own doc comment for why
   * neither can resolve this itself — node:fs inside any composition-tree
   * component breaks Remotion's webpack bundle). render.mjs computes the
   * UNION of both the cover's own pose set (resolve-cover-mirror-safe.mts)
   * and every (characterId, variant) pair the episode BODY actually renders
   * across its stageTimeline (resolve-episode-mirror-safe.mts) into this
   * single map — one lookup table, same key shape (`${id}/${variant}`),
   * covers whichever mechanism the renderer reaches. still-cover.mjs /
   * still-cover-frame.mjs (cover-only entry points, never mount
   * CharacterDispatcher) still only need the narrower cover-only resolver.
   * still-midpoints.mts (mounts the full EpisodeComposition, same as
   * render.mjs) also computes and threads this. Absent/`{}` is the safe
   * default — no character is ever mirrored by omission.
   */
  mirrorSafeByKey?: Record<string, boolean>;

  // ── Filled in by calculateEpisodeMetadata at render time ──
  /** Hydrated IR. Only undefined before calculateMetadata has run. */
  episode?: CompiledEpisode;
  /** Loaded sibling actions JSON (or empty object if missing). */
  actions?: EpisodeActionsJson;
  /**
   * motion-residual/idle-animation-wiring (RULING-287, option A): every
   * on-stage character's baked four-channel Matern residual for this
   * render, keyed by characterId. Baked ONCE here (see below — pure
   * arithmetic, zero I/O, no node:fs dependency, so unlike `actions` this
   * needs no sidecar fetch) rather than per-frame in the renderer, per
   * @sa/motion's "zero RNG at render time" determinism contract.
   * Threaded down to CharacterDispatcher/VideoOverlayDispatcher ->
   * applyIdleAnimation, composed ADDITIVELY on top of the pre-existing
   * sine-wave sway — never replacing it (RULING-287 §1's hard
   * requirement). Absent/undefined is a safe, fully-supported state
   * (sampleIdleResidual returns the zero offset), so any caller that
   * doesn't thread this through renders byte-identically to before.
   */
  motion?: IdleResidualMap;
  /**
   * motion-residual charter n:5, item d (RULING-289 §1(d)): the clamp
   * bind-rate report for this render's baked residual — how often
   * `clampScalar` actually reduced a channel's value, per
   * `elementId:channel` key, plus an overall rate. Layout-health signal,
   * not a rendering input; nothing reads this to change what's drawn.
   * Populated by the same `bakeIdleResidualsForElements` call that fills
   * `motion`, so it is always present exactly when `motion` is.
   */
  motionClampReport?: ClampBindReport;

  /**
   * Index signature: required by Remotion's `Composition` whose `Props`
   * generic is constrained to `Record<string, unknown>`. Without this,
   * TypeScript refuses to assign our concrete interface to the constraint
   * (interfaces don't structurally widen to records). All property values
   * are assignable to `unknown`, so this is purely a type-system marker.
   */
  [key: string]: unknown;
}

/**
 * The shape `calculateEpisodeMetadata` guarantees post-run. Same fields
 * as `EpisodeProps`, but with the calculated ones marked required.
 * Used as the return type of the metadata function only — the component
 * itself accepts the looser `EpisodeProps` and asserts.
 */
export interface CalculatedEpisodeProps extends EpisodeProps {
  episode: CompiledEpisode;
  actions: EpisodeActionsJson;
  aspectRatio: AspectRatio;
  motion: IdleResidualMap;
  motionClampReport: ClampBindReport;
}

const MIN_DURATION_FRAMES = 30;

/** The zero-everything ClampBindReport for a render with residual disabled (motionResidualEnabled === false). */
const EMPTY_CLAMP_REPORT: ClampBindReport = {
  byElement: {},
  overall: { total: 0, bound: 0, bindRate: 0 },
};

function deriveActionsPath(irPath: string): string {
  return irPath.replace(/\.ir\.json$/i, ".actions.json");
}

/**
 * Every characterId that ever appears on stage this episode — every
 * on-stage character fires exactly one `characterEntrance` event
 * (episode-ir schema), so that event kind alone is a complete,
 * duplicate-free (via the Set) source. Used to decide which elements
 * need a baked idle residual (RULING-287 / SOW-2 §F's named plumbing
 * gap) — baking a channel set for a character that's never on stage
 * would be wasted work, not incorrect, but there is no reason to do it.
 */
function collectCharacterIds(episode: CompiledEpisode): string[] {
  const ids = new Set<string>();
  for (const ev of episode.stageTimeline) {
    if (ev.kind === "characterEntrance") ids.add(ev.characterId);
  }
  return [...ids].sort();
}

async function fetchJson<T>(
  url: string,
  signal: AbortSignal | undefined,
  required: boolean,
): Promise<T | null> {
  try {
    const res = await fetch(url, { signal });
    if (!res.ok) {
      if (required) {
        throw new Error(
          `[episode/loader] fetch ${url} returned ${res.status} ${res.statusText}`,
        );
      }
      return null;
    }
    return (await res.json()) as T;
  } catch (err) {
    if (required) throw err;
    return null;
  }
}

export async function calculateEpisodeMetadata({
  props,
  abortSignal,
}: {
  props: EpisodeProps;
  abortSignal?: AbortSignal;
}): Promise<{
  props: CalculatedEpisodeProps;
  durationInFrames: number;
  width: number;
  height: number;
  fps: number;
}> {
  const irUrl = staticFile(props.episodeIRPath);
  const actionsUrl = staticFile(
    props.actionsPath ?? deriveActionsPath(props.episodeIRPath),
  );

  const rawIR = await fetchJson<unknown>(irUrl, abortSignal, true);
  const episode = CompiledEpisodeSchema.parse(rawIR);

  const actions =
    (await fetchJson<EpisodeActionsJson>(actionsUrl, abortSignal, false)) ?? {};

  const aspectRatio: AspectRatio =
    props.aspectRatio && isAspectRatio(props.aspectRatio)
      ? props.aspectRatio
      : DEFAULT_ASPECT_RATIO;
  const { width, height } = dimensionsFor(aspectRatio);
  const fps = episode.meta.fps;
  for (const moment of episode.moments) {
    if (!moment.articulated) continue;
    await createArticulatedPlayback(moment.articulated, moment, {
      width,
      height,
      fps,
      experimentalArticulated: props.experimentalArticulated,
    });
  }
  // Reserve the outro's frames AFTER the content so it plays as its
  // own tail — EpisodeOutro mounts at (totalFrames - OUTRO_DURATION_F),
  // which now lands exactly at content end instead of overlapping the
  // final moment's audio/visual.
  const contentFrames = Math.max(
    MIN_DURATION_FRAMES,
    Math.ceil((episode.meta.totalDurationMs / 1000) * fps),
  );
  const durationInFrames = contentFrames + OUTRO_DURATION_F;

  // motion-residual/idle-animation-wiring (RULING-287, option A): bake
  // every on-stage character's four-channel Matern residual ONCE, here,
  // above the freeze line — zero RNG survives into the frozen render
  // (see idleResidual.ts's header for why this is safe to do inline,
  // unlike the `actions` sidecar fetch above). Seeded from
  // (episode.meta.id, characterId, channel), so re-running
  // calculateEpisodeMetadata for the same episode reproduces the exact
  // same baked motion — the same determinism contract `actions` gets
  // from being a static file, achieved here by a fixed seed instead.
  //
  // motion-residual charter n:5, item a (RULING-289's tuning protocol):
  // `motionResidualEnabled === false` skips the bake call entirely — the
  // props flow through with `motion: {}` (empty map), which every
  // dispatcher already treats identically to "residual never wired"
  // (sampleIdleResidual returns the zero offset for any elementId with no
  // entry — RULING-287's additive/absent-is-safe contract, exercised
  // here rather than reimplemented). This is the real ON/OFF toggle the
  // tuning-pass protocol needs: two renders of the same episode, only
  // this flag differs.
  const residualEnabled =
    props.motionResidualEnabled !== false &&
    props.authoredCharacterEffectsOnly !== true;
  const { residuals: motion, clampReport: motionClampReport } = residualEnabled
    ? bakeIdleResidualsForElements(
        episode.meta.id,
        collectCharacterIds(episode),
        fps,
        durationInFrames,
      )
    : { residuals: {}, clampReport: EMPTY_CLAMP_REPORT };

  // Clamp bind-rate instrumentation (motion-residual charter n:5, item d;
  // RULING-289 §1(d)) — surfaced as real render-time debug output, not
  // just a value threaded through props nobody reads. "If the clamp binds
  // frequently, the staging is too tight" is only checkable if this
  // number is actually visible somewhere; render logs are the simplest
  // real place a human doing a render already looks.
  if (motionClampReport.overall.total > 0) {
    console.info(
      `[motion-residual] clamp bind-rate for episode ${episode.meta.id}: ` +
        `${motionClampReport.overall.bound}/${motionClampReport.overall.total} ` +
        `(${(motionClampReport.overall.bindRate * 100).toFixed(2)}%) overall`,
    );
    for (const [key, stats] of Object.entries(motionClampReport.byElement)) {
      if (stats.bound === 0) continue;
      console.info(
        `[motion-residual]   ${key}: ${stats.bound}/${stats.total} ` +
          `(${(stats.bindRate * 100).toFixed(2)}%)`,
      );
    }
  }

  return {
    props: {
      ...props,
      episode,
      actions,
      aspectRatio,
      motion,
      motionClampReport,
    },
    durationInFrames,
    width,
    height,
    fps,
  };
}

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"zeocore/src/zeo_core/integrations/gemini/__init__.py","bytes":692,"sha256":"f2efae272e5c0152aa404a32fd00bcb287cf48d9893fd7e33d7a0ad8e59c3b74","encoding":"utf8"}
~~~~~~~~
"""Reference-image generation owned by the authorized effect orchestrator."""

from .artifacts import ImageArtifactStore
from .models import ImageArtifact, ImageGenerationReceipt, ImageGenerationRequest
from .operation import (
    OPERATION_ID,
    REVISION_ID,
    ImageGenerationDispatcher,
    ImageGenerationReconciler,
    image_generation_revision,
)
from .service import ImageGenerationService

__all__ = [
    "OPERATION_ID",
    "REVISION_ID",
    "ImageArtifact",
    "ImageArtifactStore",
    "ImageGenerationDispatcher",
    "ImageGenerationReceipt",
    "ImageGenerationReconciler",
    "ImageGenerationRequest",
    "ImageGenerationService",
    "image_generation_revision",
]

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"zeocore/src/zeo_core/integrations/gemini/artifacts.py","bytes":4717,"sha256":"74405dc2facb05cbf304e669bd5c76b1d5fb4effb127dc11e549452360425184","encoding":"utf8"}
~~~~~~~~
"""Organization/project-scoped immutable image evidence outside authored IR."""

from __future__ import annotations

import hashlib
import os
import tempfile
from pathlib import Path

from zeo_core.contracts.connections import OrganizationId

from .models import (
    ImageArtifact,
    ImageGenerationReceipt,
    ImageMime,
    InteractionBinding,
    check_image_signature,
    digest_bytes,
)


def _segment(value: str) -> str:
    return hashlib.sha256(value.encode()).hexdigest()


def _persist(file: Path, value: bytes) -> None:
    """Publish fully written bytes once, and refuse conflicting rewrites."""
    file.parent.mkdir(parents=True, exist_ok=True, mode=0o700)
    descriptor, temporary = tempfile.mkstemp(dir=file.parent, prefix=".pending-")
    try:
        with os.fdopen(descriptor, "wb") as stream:
            stream.write(value)
            stream.flush()
            os.fsync(stream.fileno())
        try:
            os.link(temporary, file)
        except FileExistsError:
            if file.is_symlink() or file.read_bytes() != value:
                raise ValueError("immutable artifact conflict") from None
        directory = os.open(file.parent, os.O_RDONLY)
        try:
            os.fsync(directory)
        finally:
            os.close(directory)
    finally:
        os.unlink(temporary)


class ImageArtifactStore:
    """The root is trusted Runtime configuration, never a provider request field."""

    def __init__(self, root: Path) -> None:
        self.root = root.resolve()
        self.root.mkdir(parents=True, exist_ok=True, mode=0o700)

    def _file(self, organization_id: OrganizationId, *segments: str) -> Path:
        file = self.root.joinpath(_segment(str(organization_id)), *segments)
        if file.resolve() != file:
            raise ValueError("artifact path escapes trusted store")
        return file

    def put_image(
        self,
        organization_id: OrganizationId,
        project_id: str,
        value: bytes,
        mime_type: ImageMime,
    ) -> ImageArtifact:
        check_image_signature(value, mime_type)
        artifact = ImageArtifact(
            digest=digest_bytes(value), mime_type=mime_type, byte_count=len(value)
        )
        file = self._file(
            organization_id, "projects", _segment(project_id), artifact.digest[7:]
        )
        _persist(file, value)
        return artifact

    def read_image(
        self, organization_id: OrganizationId, project_id: str, artifact: ImageArtifact
    ) -> bytes:
        file = self._file(
            organization_id, "projects", _segment(project_id), artifact.digest[7:]
        )
        if file.stat().st_size != artifact.byte_count:
            raise ValueError("image size changed")
        value = file.read_bytes()
        if digest_bytes(value) != artifact.digest:
            raise ValueError("image digest changed")
        check_image_signature(value, artifact.mime_type)
        return value

    def bind_interaction(self, binding: InteractionBinding) -> None:
        _persist(
            self._execution_file(binding, "interaction.json"),
            binding.model_dump_json().encode(),
        )

    def complete(self, receipt: ImageGenerationReceipt) -> None:
        _persist(
            self._execution_file(receipt, "complete.json"),
            receipt.model_dump_json().encode(),
        )

    def _execution_file(self, binding: InteractionBinding, name: str) -> Path:
        return self._file(
            OrganizationId(value=binding.organization_id),
            "executions",
            _segment(binding.execution_id),
            name,
        )

    def interaction(
        self, organization_id: OrganizationId, execution_id: str
    ) -> InteractionBinding | None:
        file = self._file(
            organization_id, "executions", _segment(execution_id), "interaction.json"
        )
        if not file.exists():
            return None
        return InteractionBinding.model_validate_json(file.read_bytes())

    def receipt(
        self, organization_id: OrganizationId, execution_id: str
    ) -> ImageGenerationReceipt | None:
        file = self._file(
            organization_id, "executions", _segment(execution_id), "complete.json"
        )
        if not file.exists():
            return None
        receipt = ImageGenerationReceipt.model_validate_json(file.read_bytes())
        if (
            receipt.organization_id != str(organization_id)
            or receipt.execution_id != execution_id
        ):
            raise ValueError("image evidence scope mismatch")
        for artifact in receipt.images:
            self.read_image(organization_id, receipt.project_id, artifact)
        return receipt

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"zeocore/src/zeo_core/integrations/gemini/models.py","bytes":3448,"sha256":"2d6cd402491eb2bba7f0726bef3f8782d0203aa8addb62e58f7ed991b2df5b46","encoding":"utf8"}
~~~~~~~~
"""Closed, credential-free contracts for one reference-image generation."""

from __future__ import annotations

import hashlib
from typing import Literal

from pydantic import BaseModel, ConfigDict, Field, model_validator

DIGEST = r"^sha256:[0-9a-f]{64}$"
IDENTIFIER = r"^[A-Za-z0-9][A-Za-z0-9_.-]{0,159}$"
MAX_IMAGE_BYTES = 24 * 1024 * 1024
ImageMime = Literal["image/png", "image/jpeg", "image/webp"]


def digest_bytes(value: bytes) -> str:
    """Use the same explicit digest prefix as the production artifact IR."""
    return "sha256:" + hashlib.sha256(value).hexdigest()


class ImageArtifact(BaseModel):
    """An image in the trusted organization's project artifact store."""

    model_config = ConfigDict(frozen=True, extra="forbid")

    digest: str = Field(pattern=DIGEST)
    mime_type: ImageMime
    byte_count: int = Field(gt=0, le=MAX_IMAGE_BYTES)


class ImageGenerationRequest(BaseModel):
    """One billed operation; references and intent are covered by authorization."""

    model_config = ConfigDict(frozen=True, extra="forbid")

    schema_version: Literal["zeo-image-generation/1"] = "zeo-image-generation/1"
    project_id: str = Field(pattern=IDENTIFIER)
    model: Literal["gemini-3.1-flash-image"] = "gemini-3.1-flash-image"
    prompt: str = Field(min_length=1, max_length=16_000)
    references: tuple[ImageArtifact, ...] = Field(min_length=1, max_length=6)
    output_mime_type: Literal["image/png", "image/jpeg"] = "image/png"
    aspect_ratio: Literal["1:1", "3:2", "2:3", "16:9", "9:16"] = "1:1"
    image_size: Literal["1K", "2K"] = "1K"

    @model_validator(mode="after")
    def _bounded_distinct_references(self) -> ImageGenerationRequest:
        if len({ref.digest for ref in self.references}) != len(self.references):
            raise ValueError("reference images must be distinct")
        if sum(ref.byte_count for ref in self.references) > 32 * 1024 * 1024:
            raise ValueError("reference images exceed the aggregate byte budget")
        if not self.prompt.strip():
            raise ValueError("prompt must contain text")
        return self


class InteractionBinding(BaseModel):
    """Durable provider identifier, bound to an exact broker dispatch."""

    model_config = ConfigDict(frozen=True, extra="forbid")

    organization_id: str
    execution_id: str
    request_digest: str = Field(pattern=DIGEST)
    project_id: str = Field(pattern=IDENTIFIER)
    interaction_id: str = Field(pattern=r"^[A-Za-z0-9_-]{1,1024}$")


class ImageGenerationReceipt(InteractionBinding):
    """Artifact evidence, not an authorization or artistic acceptance verdict."""

    schema_version: Literal["zeo-generated-image-evidence/1"] = (
        "zeo-generated-image-evidence/1"
    )
    images: tuple[ImageArtifact, ...] = Field(min_length=1, max_length=4)
    qualification: Literal["UNREVIEWED"] = "UNREVIEWED"


def check_image_signature(value: bytes, mime_type: ImageMime) -> None:
    """Reject non-image transport; downstream image decoding remains mandatory."""
    signatures = {
        "image/png": value.startswith(b"\x89PNG\r\n\x1a\n") and len(value) >= 24,
        "image/jpeg": value.startswith(b"\xff\xd8\xff") and value.endswith(b"\xff\xd9"),
        "image/webp": value.startswith(b"RIFF") and value[8:12] == b"WEBP",
    }
    if not 0 < len(value) <= MAX_IMAGE_BYTES or not signatures[mime_type]:
        raise ValueError("image transport signature or byte budget is invalid")

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"zeocore/src/zeo_core/integrations/gemini/operation.py","bytes":11154,"sha256":"dbd8b0d2787df26d46e80b2a01337dbc32d41acf1b290f60145fe4b350987b82","encoding":"utf8"}
~~~~~~~~
"""Admitted image generation and read-only recovery of an uncertain attempt."""

from __future__ import annotations

import base64
import hashlib
from collections.abc import Callable

from zeo_core.connections.orchestration import (
    DispatchDisposition,
    EffectDispatchRequest,
    EffectDispatchResult,
    ReconciliationDisposition,
    ReconciliationResult,
)
from zeo_core.contracts.common.enums import EffectKind
from zeo_core.contracts.connections import (
    BusinessOperation,
    ConnectorId,
    ConnectorRevision,
    ConnectorRevisionId,
    IdempotencyMode,
    NormalizedError,
    NormalizedErrorCode,
    OperationId,
    RiskClass,
)

from .artifacts import ImageArtifactStore
from .models import (
    ImageGenerationReceipt,
    ImageGenerationRequest,
    InteractionBinding,
    digest_bytes,
)
from .transport import (
    API_PATH,
    ORIGIN,
    GeminiImageTransport,
    ProviderInteraction,
    ProviderRejectedError,
)

OPERATION_ID = OperationId(value="gemini.generate_reference_image")
REVISION_ID = ConnectorRevisionId(value="gemini.reference-image@1")
ProviderFactory = Callable[[str], GeminiImageTransport]


def image_generation_revision() -> ConnectorRevision:
    """The origin and operation are fixed before caller arguments are admitted."""
    return ConnectorRevision(
        connector_id=ConnectorId(value="gemini"),
        revision_id=REVISION_ID,
        provider="google-gemini",
        authentication_profile="project-api-key",
        permitted_upstream_origins=(ORIGIN,),
        external_account_identity_probe="operator-attested-google-project",
        health_probe="models.get",
        operations=(
            BusinessOperation(
                operation_id=OPERATION_ID,
                effect=EffectKind.WRITE,
                request_schema=ImageGenerationRequest.model_json_schema(),
                response_schema=ImageGenerationReceipt.model_json_schema(),
                allowed_origin=ORIGIN,
                method="POST",
                path_template=API_PATH,
                secret_bindings=("google-project-api-key",),
                redaction_paths=("x-goog-api-key", "provider_response"),
                idempotency_mode=IdempotencyMode.KERNEL_MANAGED,
                reconciliation_strategy="local-evidence-or-get-known-interaction",
                resource_argument="project_id",
            ),
        ),
        request_size_limit_bytes=32_768,
        response_size_limit_bytes=48 * 1024 * 1024,
        timeout_seconds=120,
        credential_injection_point="x-goog-api-key-header",
        redaction_policy="artifact-digests-only-no-raw-provider-body",
        risk_class=RiskClass.HIGH,
        reconciliation_method="local-evidence-or-get-known-interaction",
        provider_error_mapping_version="gemini-image-2026-09-08-v1",
        conformance_fixture_ids=("gemini-reference-image-v1",),
    )


def _request(dispatch: EffectDispatchRequest) -> ImageGenerationRequest:
    if (
        dispatch.operation_id != OPERATION_ID
        or dispatch.connector_revision != image_generation_revision()
    ):
        raise ValueError("image generation operation or revision mismatch")
    if digest_bytes(dispatch.request_body) != dispatch.request_digest:
        raise ValueError("image generation request digest mismatch")
    request = ImageGenerationRequest.model_validate_json(dispatch.request_body)
    if request.project_id not in dispatch.connection.selected_business_resources:
        raise ValueError("image project is not selected on this connection")
    return request


def _binding(
    dispatch: EffectDispatchRequest,
    request: ImageGenerationRequest,
    interaction_id: str,
) -> InteractionBinding:
    return InteractionBinding(
        organization_id=str(dispatch.organization_id),
        execution_id=str(dispatch.execution_id),
        request_digest=dispatch.request_digest,
        project_id=request.project_id,
        interaction_id=interaction_id,
    )


def _confirmation(receipt: ImageGenerationReceipt) -> str:
    return hashlib.sha256(receipt.model_dump_json().encode()).hexdigest()


def _matches(
    binding: InteractionBinding,
    dispatch: EffectDispatchRequest,
    request: ImageGenerationRequest,
) -> bool:
    return (
        binding.organization_id == str(dispatch.organization_id)
        and binding.execution_id == str(dispatch.execution_id)
        and binding.request_digest == dispatch.request_digest
        and binding.project_id == request.project_id
    )


def _complete(
    store: ImageArtifactStore,
    dispatch: EffectDispatchRequest,
    request: ImageGenerationRequest,
    response: ProviderInteraction,
) -> ImageGenerationReceipt:
    if response.status != "completed":
        raise RuntimeError("Image interaction is not complete")
    images = []
    for step in response.steps:
        if step.type != "model_output":
            continue
        for content in step.content:
            if content.get("type") != "image":
                continue
            encoded = content.get("data")
            if content.get("mime_type") != request.output_mime_type or not isinstance(
                encoded, str
            ):
                raise ValueError("Generated image format is not admitted")
            value = base64.b64decode(encoded, validate=True)
            images.append(
                store.put_image(
                    dispatch.organization_id,
                    request.project_id,
                    value,
                    request.output_mime_type,
                )
            )
            if len(images) > 4:
                raise ValueError("Generated image count exceeds contract")
    receipt = ImageGenerationReceipt(
        **_binding(dispatch, request, response.id).model_dump(), images=tuple(images)
    )
    store.complete(receipt)
    return receipt


def _failed(message: str) -> EffectDispatchResult:
    return EffectDispatchResult(
        disposition=DispatchDisposition.FAILED_SAFE,
        normalized_error=NormalizedError(
            code=NormalizedErrorCode.REQUEST_REFUSED, message=message
        ),
    )


class ImageGenerationDispatcher:
    """One provider POST inside KeychainEffectDispatcher after durable admission."""

    def __init__(
        self,
        store: ImageArtifactStore,
        provider_factory: ProviderFactory = GeminiImageTransport,
    ) -> None:
        self._store = store
        self._provider_factory = provider_factory

    def __call__(
        self, material: str, dispatch: EffectDispatchRequest
    ) -> EffectDispatchResult:
        try:
            request = _request(dispatch)
            references = tuple(
                self._store.read_image(
                    dispatch.organization_id, request.project_id, ref
                )
                for ref in request.references
            )
        except Exception:
            return _failed("Image request or pinned references refused before dispatch")
        existing = self._store.receipt(
            dispatch.organization_id, str(dispatch.execution_id)
        )
        if existing is not None:
            if not _matches(existing, dispatch, request):
                raise RuntimeError(
                    "Existing image evidence conflicts with this dispatch"
                )
            return EffectDispatchResult(
                disposition=DispatchDisposition.CONFIRMED,
                confirmation_digest=_confirmation(existing),
            )
        if (
            self._store.interaction(
                dispatch.organization_id, str(dispatch.execution_id)
            )
            is not None
        ):
            raise RuntimeError("Existing provider attempt requires reconciliation")
        try:
            response = self._provider_factory(material).create(request, references)
        except ProviderRejectedError as rejection:
            return _failed(
                f"Image provider rejected the request with HTTP {rejection.status}"
            )
        self._store.bind_interaction(_binding(dispatch, request, response.id))
        if response.status in {"failed", "cancelled"}:
            return _failed(
                "Image provider reported a terminal unsuccessful interaction"
            )
        receipt = _complete(self._store, dispatch, request, response)
        return EffectDispatchResult(
            disposition=DispatchDisposition.CONFIRMED,
            confirmation_digest=_confirmation(receipt),
        )


class ImageGenerationReconciler:
    """Never POST: read local evidence or GET the already-recorded interaction ID."""

    def __init__(
        self,
        store: ImageArtifactStore,
        provider_factory: ProviderFactory = GeminiImageTransport,
    ) -> None:
        self._store = store
        self._provider_factory = provider_factory

    def __call__(
        self, material: str, dispatch: EffectDispatchRequest
    ) -> ReconciliationResult:
        receipt = None
        try:
            request = _request(dispatch)
            receipt = self._store.receipt(
                dispatch.organization_id, str(dispatch.execution_id)
            )
            if receipt is not None and not _matches(receipt, dispatch, request):
                raise ValueError("image evidence mismatch")
            if receipt is None:
                binding = self._store.interaction(
                    dispatch.organization_id, str(dispatch.execution_id)
                )
                if binding is None or not _matches(binding, dispatch, request):
                    raise ValueError("provider identifier unavailable")
                response = self._provider_factory(material).get(binding.interaction_id)
                if response.id != binding.interaction_id:
                    raise ValueError("provider identifier changed")
                if response.status in {"failed", "cancelled"}:
                    return ReconciliationResult(
                        disposition=ReconciliationDisposition.FAILED_SAFE,
                        evidence_digest=hashlib.sha256(
                            (binding.model_dump_json() + response.status).encode()
                        ).hexdigest(),
                        normalized_error=NormalizedError(
                            code=NormalizedErrorCode.REQUEST_REFUSED,
                            message="Provider confirmed unsuccessful interaction",
                        ),
                    )
                receipt = _complete(self._store, dispatch, request, response)
        except Exception:
            receipt = None
        if receipt is None:
            return ReconciliationResult(
                disposition=ReconciliationDisposition.UNRESOLVED,
                evidence_digest=hashlib.sha256(
                    (dispatch.request_digest + "/no-confirmed-image-evidence").encode()
                ).hexdigest(),
            )
        confirmation = _confirmation(receipt)
        return ReconciliationResult(
            disposition=ReconciliationDisposition.CONFIRMED,
            evidence_digest=confirmation,
            confirmation_digest=confirmation,
        )

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"zeocore/src/zeo_core/integrations/gemini/service.py","bytes":2507,"sha256":"6122556126349d791f355835d75ec67b9f3e846a4a6899be7d27ea62f4080c0e","encoding":"utf8"}
~~~~~~~~
"""Runtime entry point: exact authority, durable broker, custody, then provider."""

from __future__ import annotations

from zeo_core.connections.adapters.macos_keychain import (
    KeychainEffectDispatcher,
    KeychainEffectReconciler,
    KeychainSecretStore,
)
from zeo_core.connections.orchestration import EffectExecutionResult, EffectOrchestrator
from zeo_core.contracts.connections import (
    ConnectionId,
    EffectAuthorization,
    ExecutionId,
    OrganizationId,
)

from .artifacts import ImageArtifactStore
from .models import ImageGenerationRequest
from .operation import (
    OPERATION_ID,
    REVISION_ID,
    ImageGenerationDispatcher,
    ImageGenerationReconciler,
    ProviderFactory,
)
from .transport import GeminiImageTransport


class ImageGenerationService:
    """Does not mint authority or enroll a connection on a caller's behalf.

    The host supplies its configured broker and trusted Keychain store. Sign
    ``request.model_dump_json().encode()`` exactly; no prompt or reference can
    change between authorization and this operation.
    """

    def __init__(
        self,
        *,
        orchestrator: EffectOrchestrator,
        secrets: KeychainSecretStore,
        artifacts: ImageArtifactStore,
        provider_factory: ProviderFactory = GeminiImageTransport,
    ) -> None:
        self._orchestrator = orchestrator
        self._dispatcher = KeychainEffectDispatcher(
            store=secrets,
            invoke=ImageGenerationDispatcher(artifacts, provider_factory),
        )
        self._reconciler = KeychainEffectReconciler(
            store=secrets,
            invoke=ImageGenerationReconciler(artifacts, provider_factory),
        )

    def generate(
        self,
        *,
        organization_id: OrganizationId,
        connection_id: ConnectionId,
        execution_id: ExecutionId,
        authorization: EffectAuthorization | None,
        request: ImageGenerationRequest,
    ) -> EffectExecutionResult:
        """Dispatch at most once; replay/recovery uses the same execution ID."""
        return self._orchestrator.execute(
            organization_id=organization_id,
            connection_id=connection_id,
            execution_id=execution_id,
            connector_revision=REVISION_ID,
            operation_id=OPERATION_ID,
            authorization=authorization,
            request_body=request.model_dump_json().encode(),
            dispatcher=self._dispatcher,
            reconciler=self._reconciler,
        )

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"zeocore/src/zeo_core/integrations/gemini/transport.py","bytes":4606,"sha256":"5195799920e11c55c5ddb66bb69f93490d8ff487721ebe644573b0033f63da59","encoding":"utf8"}
~~~~~~~~
"""Fixed-origin Gemini Interactions transport with no automatic request retry."""

from __future__ import annotations

import base64
import json

import httpx
from pydantic import BaseModel, ConfigDict, Field

from .models import ImageGenerationRequest

ORIGIN = "https://generativelanguage.googleapis.com"
API_PATH = "/v1beta/interactions"
MAX_RESPONSE_BYTES = 48 * 1024 * 1024


class ProviderStep(BaseModel):
    """Only model output steps may contribute generated images."""

    model_config = ConfigDict(extra="ignore")
    type: str
    content: tuple[dict[str, object], ...] = ()


class ProviderInteraction(BaseModel):
    """Narrow response projection; unrecognized transport is never guessed."""

    model_config = ConfigDict(extra="ignore")
    id: str = Field(pattern=r"^[A-Za-z0-9_-]{1,1024}$")
    status: str
    steps: tuple[ProviderStep, ...] = ()


class ProviderRejectedError(RuntimeError):
    """An explicit request rejection, containing no raw provider content."""

    def __init__(self, status: int) -> None:
        self.status = status
        super().__init__(f"Image provider rejected the request with HTTP {status}")


class GeminiImageTransport:
    """Credentials remain inside this custody callback's transport instance."""

    def __init__(
        self, material: str, *, transport: httpx.BaseTransport | None = None
    ) -> None:
        self._material = material.strip()
        self._transport = transport

    def create(
        self, request: ImageGenerationRequest, references: tuple[bytes, ...]
    ) -> ProviderInteraction:
        if len(references) != len(request.references):
            raise ValueError("reference byte inventory mismatch")
        content: list[dict[str, object]] = [{"type": "text", "text": request.prompt}]
        content.extend(
            {
                "type": "image",
                "mime_type": reference.mime_type,
                "data": base64.b64encode(value).decode(),
            }
            for reference, value in zip(request.references, references, strict=True)
        )
        payload = {
            "model": request.model,
            "input": content,
            "store": True,
            "response_format": {
                "type": "image",
                "mime_type": request.output_mime_type,
                "image_size": request.image_size,
                "aspect_ratio": request.aspect_ratio,
            },
        }
        return self._request("POST", API_PATH, payload)

    def get(self, interaction_id: str) -> ProviderInteraction:
        # Validate before interpolating even a provider-derived identifier into a URL.
        identifier = ProviderInteraction(id=interaction_id, status="unknown").id
        return self._request("GET", API_PATH + "/" + identifier, None)

    def _request(
        self, method: str, route: str, payload: dict[str, object] | None
    ) -> ProviderInteraction:
        status = 0
        body = bytearray()
        failed = False
        try:
            with httpx.Client(
                transport=self._transport,
                timeout=120,
                follow_redirects=False,
                trust_env=False,
            ) as client:
                with client.stream(
                    method,
                    ORIGIN + route,
                    headers={
                        "x-goog-api-key": self._material,
                        "Content-Type": "application/json",
                    },
                    content=None if payload is None else json.dumps(payload).encode(),
                    # No user-supplied header or origin.
                ) as response:
                    status = response.status_code
                    for chunk in response.iter_bytes():
                        body.extend(chunk)
                        if len(body) > MAX_RESPONSE_BYTES:
                            raise ValueError("response byte budget exceeded")
        except Exception:
            failed = True
        if failed:
            raise RuntimeError("Image provider response requires reconciliation")
        if status in {400, 401, 403, 404, 422, 429}:
            raise ProviderRejectedError(status)
        if status != 200:
            raise RuntimeError("Image provider response requires reconciliation")
        parsed: ProviderInteraction | None = None
        try:
            parsed = ProviderInteraction.model_validate_json(body)
        except Exception:
            parsed = None
        if parsed is None:
            raise RuntimeError("Image provider response shape requires reconciliation")
        return parsed

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"zeocore/src/zeo_core/connections/__init__.py","bytes":4135,"sha256":"8ca2cf0aa583082e14cab8d4a0093ecb13b9202958bd170e47a793c10d890727","encoding":"utf8"}
~~~~~~~~
"""
Connections domain adapters (Ring B), ZC0-KERNEL-SEAM-01 step 3+.

Distinct from `zeo_core.contracts.connections` (Ring A / Kernel, steps 1-2):
that package is frozen pure contracts and protocols with NO adapter imports.
This package is the reverse -- concrete adapters that implement those
protocols against a real external system (macOS Keychain, step 3; SQLite,
step 4; connector admission and the fake provider adapter, step 5;
orchestration, step 6). The one-way dependency direction is enforced by
`tests/connections/test_no_adapter_imports.py`'s FORBIDDEN_IMPORT_ROOTS,
which names `zeo_core.connections.adapters` as forbidden for the contracts
package to import -- adapters depend on contracts, never the reverse.

The package currently includes `zeo_core.connections.adapters.macos_keychain`,
a `SecretStore` implementation backed by the macOS Keychain via an
injected subprocess runner over the `security` CLI, per the packet's
binding order item 3 ("macOS Keychain custody, injected subprocess
runner, synthetic canary tests; public values carry only SecretRef") and
SOW-01 section 3a's new-dependency ruling ("`keyring`, if proposed, is a
new dependency and returns for a ruling; the packet specifies an injected
subprocess runner") -- so this package adds no new PyPI dependency; it
shells out to the `security` binary that ships with macOS.

It also includes `SQLiteConnectionStore`, the durable organization-scoped
implementation of the connection, revision, execution, receipt, evidence,
and replay-identity persistence contracts.
"""

from __future__ import annotations

from zeo_core.connections.adapters.macos_keychain import (
    KeychainEffectDispatcher,
    KeychainEffectReconciler,
    KeychainSecretStore,
)
from zeo_core.connections.adapters.sqlite import (
    ConnectionStoreError,
    SQLiteConnectionStore,
)
from zeo_core.connections.admission import (
    ConnectorAdmissionError,
    validate_connection_admission,
    validate_connector_revision,
    validate_operation_request,
)
from zeo_core.connections.authorization import (
    AuthorizationNonceLookup,
    AuthorizationSignatureVerifier,
    ExactAuthorizationVerifier,
)
from zeo_core.connections.observations import (
    ObservationDispatcher,
    ObservationDispatchRequest,
    ObservationDispatchResult,
    ObservationDisposition,
    ObservationExecutionResult,
    ObservationOrchestrator,
    ObservationPreflightError,
)
from zeo_core.connections.orchestration import (
    DispatchDisposition,
    EffectDispatcher,
    EffectDispatchRequest,
    EffectDispatchResult,
    EffectExecutionResult,
    EffectOrchestrator,
    EffectPreflightError,
    EffectReconciler,
    ReconciliationDisposition,
    ReconciliationResult,
)
from zeo_core.contracts.connections import (
    BrokerExecutionStore,
    ConfirmationEvidence,
    ObservationArtifact,
    ObservationArtifactRef,
    ObservationId,
    ObservationReceipt,
    ObservationRecord,
    ObservationState,
    ObservationStore,
)

__all__ = [
    "AuthorizationNonceLookup",
    "AuthorizationSignatureVerifier",
    "BrokerExecutionStore",
    "ConfirmationEvidence",
    "ConnectionStoreError",
    "ConnectorAdmissionError",
    "DispatchDisposition",
    "EffectDispatchRequest",
    "EffectDispatchResult",
    "EffectDispatcher",
    "EffectExecutionResult",
    "EffectOrchestrator",
    "EffectPreflightError",
    "EffectReconciler",
    "ExactAuthorizationVerifier",
    "KeychainEffectDispatcher",
    "KeychainEffectReconciler",
    "KeychainSecretStore",
    "ObservationArtifact",
    "ObservationArtifactRef",
    "ObservationDispatchRequest",
    "ObservationDispatchResult",
    "ObservationDispatcher",
    "ObservationDisposition",
    "ObservationExecutionResult",
    "ObservationId",
    "ObservationOrchestrator",
    "ObservationPreflightError",
    "ObservationReceipt",
    "ObservationRecord",
    "ObservationState",
    "ObservationStore",
    "ReconciliationDisposition",
    "ReconciliationResult",
    "SQLiteConnectionStore",
    "validate_connection_admission",
    "validate_connector_revision",
    "validate_operation_request",
]

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"zeocore/src/zeo_core/connections/adapters/__init__.py","bytes":841,"sha256":"895790f6263cef4a7a28c4df49ffbd465cfb6306543b48bfd257eb6b30364450","encoding":"utf8"}
~~~~~~~~
"""
Concrete custody and persistence adapters for the connections domain.

`macos_keychain` (step 3) is the custody adapter; `sqlite` (step 4) provides
durable organization-scoped storage. Adapters implement the protocols declared in
`zeo_core.contracts.connections.protocols` -- this package depends on
`zeo_core.contracts.connections`, never the reverse.
"""

from __future__ import annotations

from zeo_core.connections.adapters.macos_keychain import (
    KeychainEffectDispatcher,
    KeychainEffectReconciler,
    KeychainSecretStore,
)
from zeo_core.connections.adapters.sqlite import (
    ConnectionStoreError,
    SQLiteConnectionStore,
)

__all__ = [
    "ConfirmationEvidence",
    "ConnectionStoreError",
    "KeychainEffectDispatcher",
    "KeychainEffectReconciler",
    "KeychainSecretStore",
    "SQLiteConnectionStore",
]

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"zeocore/src/zeo_core/connections/adapters/macos_keychain.py","bytes":22502,"sha256":"a3e7a4ea90f9c253b931235512133a42d8d10921720d0e19b14af5f1eacba762","encoding":"utf8"}
~~~~~~~~
"""
macOS Keychain-backed `SecretStore`, ZC0-KERNEL-SEAM-01 implementation-order
step 3 ("macOS Keychain custody, injected subprocess runner, synthetic
canary tests; public values carry only SecretRef").

Implements `zeo_core.contracts.connections.protocols.SecretStore` against
the macOS `/usr/bin/security` CLI (`add-generic-password`,
`find-generic-password`, `delete-generic-password`) via an injected
`SubprocessRunner` (subprocess_runner.py) -- never `subprocess` directly --
so every behavioral test in this stream runs against a fake runner that
never touches a real keychain.

WHY NO NEW DEPENDENCY: SOW-01 section 3a's new-dependency ruling is
explicit -- "`keyring`, if proposed, is a new dependency and returns for a
ruling; the packet specifies an injected subprocess runner." This module
therefore shells out to the `security` binary that ships with every macOS
install rather than adding the `keyring` PyPI package.

CUSTODY MODEL: `SecretRef.handle` is an opaque, kernel-minted locator of
the shape `zc0-kc:<organization_id>:<uuid4>` -- never derived from or
related to the material itself (a handle derived from the material, e.g.
a hash, would narrow the material's keyspace to anyone who could brute-
force-compare hashes; an unrelated random locator carries no such risk).
The Keychain item's account name IS the handle; the service name is this
store's configured `service_prefix`, constant across all items so a
single `security` invocation with the right account can always find the
right item, and organization scoping is enforced by this class checking
`organization_id` against the handle's embedded organization segment
BEFORE issuing any `security` command -- never by trusting the Keychain
item's own attributes, which `security` does not scope by caller-supplied
organization at all.

SECRET-TRANSPORT BOUND AND ITS CORRECTION HISTORY (append-don't-revert,
per doctrine section 5): this module's first revision shipped `put`/
`rotate` on argv `-w <material>` and escalated the resulting `ps`
visibility as an unclosed channel (this stream's SOW-05). That escalation
was answered by the Principal's own step-three lease (msg_e79f76af),
which Master had not yet passed down at the time SOW-05 was written:
"secret material MUST NOT appear in argv, process titles, environment
variables, command objects, repr/str, logs, exceptions, pytest output, or
recorded subprocess diagnostics... [use] `-w` as the final option and
supply a synthetic secret through stdin only after the stream proves that
path works on the actual macOS executable without echo or prompt
leakage." SOW-05 also carried a FALSE categorical claim -- "interactive
stdin is unreliable for programmatic use" -- based on a real but narrow
defect in that revision's OWN probe: a SINGLE newline-terminated stdin
value leaves `add-generic-password`'s second confirm-match read at EOF,
which genuinely does store an empty password at exit 0. Master reproduced
this exact failure as the control case, then reproduced the CORRECT shape
-- `secret_lines=[material, material]`, i.e. the value fed TWICE,
matching the real double-prompt -- and it works, verified 3/3 runs,
storage confirmed byte-exact via `find-generic-password -w`. This stream
independently re-verified both findings against the real
`/usr/bin/security` binary before writing this revision (see
test_macos_keychain.py's TestStdinTransportProvenOnRealExecutable) rather
than accepting the correction on authority alone. The single-value
failure mode is now recorded as exactly what it is -- a caller-shape bug
in a probe, not a platform limitation -- and `put`/`rotate` below use
`SubprocessRunner.run_with_secret_stdin` with `secret_lines=[material,
material]`, `-w` as the FINAL argv element (never followed by a value),
so `material` is structurally incapable of reaching `args` -- the
Protocol's own signature (subprocess_runner.py) separates the two
parameters, not a comment promising the caller will behave. `-A` (broad,
unprompted app access) is never passed; this store relies on the default
ACL (the creating app -- `/usr/bin/security` itself, re-invoked -- stays
trusted across calls, verified directly during recon: `-T ""` denies even
`security`'s own later invocations and was rejected for that reason, not
adopted).

`security`'s own confirm-match prompts ("password data for new item:
retype password for new item: ") land on stderr, never stdout, and never
contain `material` itself -- verified directly, and asserted by
`test_stdin_transport_diagnostics_never_carry_material_on_the_real_binary`.

Must NOT contain: a permissive default, cross-organization resolution, a
general-purpose reveal method, `-A` broad access, or any accidental echo
of `material` into argv, a process title, an environment variable, a log,
an exception, or a return value.
"""

from __future__ import annotations

import threading
import uuid
from collections.abc import Callable
from datetime import UTC, datetime, timedelta
from typing import TYPE_CHECKING, TypeVar, cast

if TYPE_CHECKING:
    from zeo_core.connections.orchestration import (
        EffectDispatchRequest,
        EffectDispatchResult,
        ReconciliationResult,
    )

from zeo_core.connections.adapters.subprocess_runner import (
    CompletedSubprocess,
    RealSubprocessRunner,
    SubprocessRunner,
)
from zeo_core.contracts.connections.identity import OrganizationId, SecretRef
from zeo_core.contracts.connections.verdicts import SecretHealth, SecretResolution

#: Prefix distinguishing this store's Keychain items from anything else a
#: caller's keychain might hold. Not a secret; purely a namespace.
_HANDLE_PREFIX = "zc0-kc"

#: `security` exit codes this adapter treats as "item not found" rather
#: than an unexpected failure -- errSecItemNotFound (-25300) surfaces as
#: 44 on some macOS versions and 36 on others (observed directly across
#: this session's probes); both are treated identically as absence, never
#: as a crash, since a caller checking `health` must get a value back, not
#: an exception (protocol bound: "must be returned, never raised").
_ITEM_NOT_FOUND_EXIT_CODES = frozenset({36, 44})
_CustodyResult = TypeVar("_CustodyResult")


class SecretMaterialError(Exception):
    """
    Raised by `put`/`rotate`/`resolve` on an unexpected Keychain failure
    (anything other than "item not found", which is not an error for
    `health` and is a `KeyError`-shaped condition for `resolve`/`rotate`/
    `delete`). Never constructed with `material` as an argument or embedded
    in its message -- every raise site in this module passes only the
    handle, the organization id, and the `security` exit code/stderr text,
    which is diagnostic (a keychain lock state, a malformed account name)
    and never the caller-supplied secret.
    """


class SecretNotFoundError(Exception):
    """Raised by `resolve`, `rotate`, and `delete` when `ref` does not
    resolve to a Keychain item under `organization_id`'s scope. Carries
    only the handle (opaque, not secret) and organization id."""


class CrossOrganizationAccessError(Exception):
    """
    Raised when `organization_id` does not match the organization segment
    encoded in `ref.handle`. Per the protocol's bound 1 obligation ("must
    reject a `ref` from a different organization than `organization_id`
    rather than silently resolving it"): checked BEFORE any `security`
    invocation, so a cross-organization call never even reaches the
    Keychain.
    """


def _parse_handle_organization(handle: str) -> str | None:
    """
    Return the organization segment encoded in `handle`, or None if
    `handle` is not shaped like a handle this store minted. Pure string
    parsing; never touches the Keychain, never raises -- a malformed or
    foreign handle is reported as "no organization I recognize" rather
    than crashing, so the caller in `_check_scope` can turn it into the
    correct closed-taxonomy error instead of an unhandled parse exception.
    """
    parts = handle.split(":", 2)
    if len(parts) != 3 or parts[0] != _HANDLE_PREFIX:
        return None
    return parts[1]


class KeychainSecretStore:
    """
    `SecretStore` implementation backed by the macOS Keychain.

    Structurally satisfies `zeo_core.contracts.connections.protocols.
    SecretStore` (`runtime_checkable`); construct with an injected
    `SubprocessRunner` in tests (never the real `RealSubprocessRunner`,
    which would touch an actual keychain) and the real one (the default)
    everywhere else.
    """

    def __init__(
        self,
        *,
        service_prefix: str,
        runner: SubprocessRunner | None = None,
        clock: Callable[[], datetime] | None = None,
        resolution_ttl_seconds: int = 300,
    ) -> None:
        if not service_prefix.strip():
            raise ValueError("service_prefix must be non-empty")
        if resolution_ttl_seconds <= 0:
            raise ValueError("resolution_ttl_seconds must be positive")
        self._service_prefix = service_prefix
        self._runner: SubprocessRunner = runner or RealSubprocessRunner()
        self._clock: Callable[[], datetime] = clock or (lambda: datetime.now(UTC))
        self._resolution_ttl_seconds = resolution_ttl_seconds
        self._leases: dict[str, tuple[SecretRef, OrganizationId, datetime]] = {}
        self._lease_lock = threading.Lock()

    # -- scope enforcement -------------------------------------------------

    def _check_scope(self, *, ref: SecretRef, organization_id: OrganizationId) -> None:
        encoded_org = _parse_handle_organization(ref.handle)
        if encoded_org is None or encoded_org != organization_id.value:
            raise CrossOrganizationAccessError(
                "ref does not belong to organization_id "
                f"(handle_prefix_ok={encoded_org is not None})"
            )

    # -- security(1) plumbing ----------------------------------------------

    def _run_security(self, args: list[str]) -> CompletedSubprocess:
        return self._runner.run(["/usr/bin/security", *args])

    def _run_security_with_secret(
        self, args: list[str], *, material: str
    ) -> CompletedSubprocess:
        # `args` must never contain `material` -- callers pass ONLY the
        # non-secret argv (ending in a bare "-w", per the Principal's
        # bound); `material` reaches the child exclusively through
        # `run_with_secret_stdin`'s `secret_lines` parameter, fed TWICE
        # to satisfy security(1)'s measured confirm-match prompt (see
        # this module's docstring and
        # TestStdinTransportProvenOnRealExecutable). This is the ONLY
        # place in this class that reads `material` into a call.
        if args and args[-1] != "-w":
            raise ValueError(
                "secret-carrying security invocations must end in a bare "
                "-w (interactive stdin form); got a differently-shaped "
                "argv, which would risk material landing in argv instead"
            )
        return self._runner.run_with_secret_stdin(
            ["/usr/bin/security", *args], secret_lines=[material, material]
        )

    def _account_for(self, *, organization_id: OrganizationId) -> str:
        return f"{_HANDLE_PREFIX}:{organization_id.value}:{uuid.uuid4()}"

    # -- SecretStore protocol -----------------------------------------------

    def put(self, *, organization_id: OrganizationId, material: str) -> SecretRef:
        if not material:
            raise ValueError("material must be non-empty")
        account = self._account_for(organization_id=organization_id)
        result = self._run_security_with_secret(
            [
                "add-generic-password",
                "-a",
                account,
                "-s",
                self._service_prefix,
                "-w",
            ],
            material=material,
        )
        # `material` is a local variable only; it goes out of scope when
        # this method returns and is never assigned to `self` or any
        # other object that would outlive this call. It was never placed
        # on `args` above -- `_run_security_with_secret` enforces that
        # the argv it receives ends in a bare "-w", and `material` only
        # ever travels through `run_with_secret_stdin`'s `secret_lines`.
        if result.returncode != 0:
            raise SecretMaterialError(
                f"keychain add-generic-password failed, exit={result.returncode} "
                f"account={account!r}"
            )
        return SecretRef(handle=account)

    def resolve(
        self, *, ref: SecretRef, organization_id: OrganizationId
    ) -> SecretResolution:
        self._check_scope(ref=ref, organization_id=organization_id)
        result = self._run_security(
            [
                "find-generic-password",
                "-a",
                ref.handle,
                "-s",
                self._service_prefix,
                "-w",
            ]
        )
        if result.returncode in _ITEM_NOT_FOUND_EXIT_CODES:
            raise SecretNotFoundError(f"no secret under handle {ref.handle!r}")
        if result.returncode != 0:
            raise SecretMaterialError(
                f"keychain find-generic-password failed, exit={result.returncode} "
                f"handle={ref.handle!r}"
            )
        # `result.stdout` IS the resolved material -- it is read here only
        # to confirm the item exists and is readable; it is deliberately
        # discarded (never assigned beyond this local check, never
        # returned, never logged). SecretResolution is a broker-only
        # lease: it carries `ref` and a lease id, never material. The
        # `_dispatch_with_resolution` is the only custody-internal caller
        # authorized to re-resolve material behind this lease. Provider
        # code reaches it through KeychainEffectDispatcher, never through a
        # public reveal operation.
        del result
        resolved_at = self._clock()
        expires_at = resolved_at + timedelta(seconds=self._resolution_ttl_seconds)
        resolution = SecretResolution(
            ref=ref,
            lease_id=str(uuid.uuid4()),
            resolved_at=resolved_at,
            expires_at=expires_at,
        )
        with self._lease_lock:
            self._leases[resolution.lease_id] = (
                ref,
                organization_id,
                expires_at,
            )
        return resolution

    def _dispatch_with_resolution(
        self,
        *,
        resolution: SecretResolution,
        organization_id: OrganizationId,
        invoke: Callable[[str], _CustodyResult],
    ) -> _CustodyResult:
        """Use a one-shot lease inside a provider callback and return no secret.

        This is the custody-internal dispatch seam promised by
        ``SecretResolution``. The material exists only as the callback argument;
        the lease is consumed before invocation and every callback exception is
        replaced with a sanitized error so traceback chaining cannot retain it.
        """

        self._check_scope(ref=resolution.ref, organization_id=organization_id)
        with self._lease_lock:
            registered = self._leases.pop(resolution.lease_id, None)
        if registered is None:
            raise SecretMaterialError("secret resolution lease is unknown or consumed")
        registered_ref, registered_org, registered_expiry = registered
        if registered_ref != resolution.ref or registered_org != organization_id:
            raise SecretMaterialError("secret resolution lease binding mismatch")
        if (
            resolution.expires_at != registered_expiry
            or self._clock() >= registered_expiry
        ):
            raise SecretMaterialError("secret resolution lease expired")
        result = self._run_security(
            [
                "find-generic-password",
                "-a",
                resolution.ref.handle,
                "-s",
                self._service_prefix,
                "-w",
            ]
        )
        if result.returncode in _ITEM_NOT_FOUND_EXIT_CODES:
            raise SecretNotFoundError(
                f"no secret under handle {resolution.ref.handle!r}"
            )
        if result.returncode != 0:
            raise SecretMaterialError(
                "keychain dispatch resolution failed, "
                f"exit={result.returncode} handle={resolution.ref.handle!r}"
            )
        material = result.stdout
        del result
        provider_failed = False
        provider_result: object | None = None
        try:
            provider_result = invoke(material)
        except Exception:
            provider_failed = True
        del material
        if provider_failed:
            raise SecretMaterialError("provider dispatch failed inside custody")
        from zeo_core.connections.orchestration import (
            EffectDispatchResult,
            ReconciliationResult,
        )

        if not isinstance(
            provider_result, (EffectDispatchResult, ReconciliationResult)
        ):
            del provider_result
            raise SecretMaterialError("provider returned an invalid custody result")
        return cast("_CustodyResult", provider_result)

    def rotate(
        self, *, ref: SecretRef, organization_id: OrganizationId, material: str
    ) -> SecretRef:
        if not material:
            raise ValueError("material must be non-empty")
        self._check_scope(ref=ref, organization_id=organization_id)
        result = self._run_security_with_secret(
            [
                "add-generic-password",
                "-a",
                ref.handle,
                "-s",
                self._service_prefix,
                "-U",
                "-w",
            ],
            material=material,
        )
        if result.returncode != 0:
            raise SecretMaterialError(
                f"keychain rotate (add-generic-password -U) failed, "
                f"exit={result.returncode} handle={ref.handle!r}"
            )
        return ref

    def delete(self, *, ref: SecretRef, organization_id: OrganizationId) -> None:
        self._check_scope(ref=ref, organization_id=organization_id)
        result = self._run_security(
            [
                "delete-generic-password",
                "-a",
                ref.handle,
                "-s",
                self._service_prefix,
            ]
        )
        if (
            result.returncode != 0
            and result.returncode not in _ITEM_NOT_FOUND_EXIT_CODES
        ):
            raise SecretMaterialError(
                f"keychain delete-generic-password failed, "
                f"exit={result.returncode} handle={ref.handle!r}"
            )
        # Deletion is idempotent: an already-absent item is not an error
        # (delete's job is "make it gone," which is already true). This
        # never touches historical execution/receipt evidence -- this
        # store has no method that reads or writes those; they belong to
        # ConnectionStore (step 4), a wholly separate protocol.

    def health(
        self, *, ref: SecretRef, organization_id: OrganizationId
    ) -> SecretHealth:
        checked_at = self._clock()
        try:
            self._check_scope(ref=ref, organization_id=organization_id)
        except CrossOrganizationAccessError:
            return SecretHealth(
                reachable=False,
                checked_at=checked_at,
                detail="ref does not belong to organization_id",
            )
        result = self._run_security(
            [
                "find-generic-password",
                "-a",
                ref.handle,
                "-s",
                self._service_prefix,
            ]
        )
        if result.returncode == 0:
            return SecretHealth(reachable=True, checked_at=checked_at)
        if result.returncode in _ITEM_NOT_FOUND_EXIT_CODES:
            return SecretHealth(
                reachable=False,
                checked_at=checked_at,
                detail="secret not found in keychain",
            )
        return SecretHealth(
            reachable=False,
            checked_at=checked_at,
            detail=f"keychain unreachable, exit={result.returncode}",
        )


class KeychainEffectDispatcher:
    """Provider dispatcher that confines raw material to one custody callback."""

    def __init__(
        self,
        *,
        store: KeychainSecretStore,
        invoke: Callable[[str, EffectDispatchRequest], EffectDispatchResult],
    ) -> None:
        self._store = store
        self._invoke = invoke

    def dispatch(self, request: EffectDispatchRequest) -> EffectDispatchResult:
        resolution = self._store.resolve(
            ref=request.connection.secret_handle,
            organization_id=request.organization_id,
        )
        result = self._store._dispatch_with_resolution(
            resolution=resolution,
            organization_id=request.organization_id,
            invoke=lambda material: self._invoke(material, request),
        )
        from zeo_core.connections.orchestration import EffectDispatchResult

        if not isinstance(result, EffectDispatchResult):  # defensive type narrowing
            raise SecretMaterialError("provider returned an invalid dispatch result")
        return result


class KeychainEffectReconciler:
    """Run one read-only reconciliation inside the same custody boundary."""

    def __init__(
        self,
        *,
        store: KeychainSecretStore,
        invoke: Callable[[str, EffectDispatchRequest], ReconciliationResult],
    ) -> None:
        self._store = store
        self._invoke = invoke

    def reconcile(self, request: EffectDispatchRequest) -> ReconciliationResult:
        resolution = self._store.resolve(
            ref=request.connection.secret_handle,
            organization_id=request.organization_id,
        )
        result = self._store._dispatch_with_resolution(
            resolution=resolution,
            organization_id=request.organization_id,
            invoke=lambda material: self._invoke(material, request),
        )
        from zeo_core.connections.orchestration import ReconciliationResult

        if not isinstance(result, ReconciliationResult):
            raise SecretMaterialError(
                "provider returned an invalid reconciliation result"
            )
        return result

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"zeocore/src/zeo_core/connections/adapters/sqlite.py","bytes":43114,"sha256":"29af2a21d4d250c1232fadd1b924d00291f9bc8ef8e490eba278207bd24e0552","encoding":"utf8"}
~~~~~~~~
"""SQLite persistence for organization-scoped connection execution records."""

from __future__ import annotations

import json
import os
import sqlite3
import threading
import uuid
from collections.abc import Callable, Iterator
from contextlib import contextmanager
from datetime import datetime
from pathlib import Path

from pydantic import BaseModel

from zeo_core.contracts.connections import (
    ConfirmationEvidence,
    ConfirmationEvidenceRef,
    Connection,
    ConnectionId,
    ConnectorRevision,
    ConnectorRevisionId,
    Execution,
    ExecutionId,
    ExecutionReceipt,
    ExecutionState,
    IdempotencyKey,
    ObservationId,
    ObservationReceipt,
    ObservationRecord,
    ObservationState,
    OrganizationId,
    is_allowed_transition,
)

_SCHEMA_VERSION = 2


class ConnectionStoreError(RuntimeError):
    """Sanitized persistence failure with no record or provider payload."""


def _json_bytes(model: BaseModel) -> str:
    data = model.model_dump(mode="json")
    if isinstance(model, Connection):
        data["secret_handle"] = {"handle": model.secret_handle.handle}
    return json.dumps(data, sort_keys=True, separators=(",", ":"))


def _same_execution_identity(left: Execution, right: Execution) -> bool:
    excluded = {"state", "updated_at", "completed_at"}
    return left.model_dump(exclude=excluded) == right.model_dump(exclude=excluded)


def _same_observation_identity(
    left: ObservationRecord, right: ObservationRecord
) -> bool:
    excluded = {"state", "completed_at"}
    return left.model_dump(exclude=excluded) == right.model_dump(exclude=excluded)


class SQLiteConnectionStore:
    """Thread-safe SQLite implementation of the ConnectionStore protocol."""

    def __init__(
        self,
        path: str | Path,
        *,
        uuid_factory: Callable[[], uuid.UUID] = uuid.uuid4,
    ) -> None:
        self._path = Path(path)
        self._path.parent.mkdir(parents=True, exist_ok=True)
        self._uuid_factory = uuid_factory
        self._lock = threading.RLock()
        self._connection = sqlite3.connect(self._path, check_same_thread=False)
        self._connection.row_factory = sqlite3.Row
        try:
            os.chmod(self._path, 0o600)
            self._initialize()
        except Exception:
            self._connection.close()
            raise

    def close(self) -> None:
        """Close the owned database connection."""

        with self._lock:
            self._connection.close()

    def __enter__(self) -> SQLiteConnectionStore:
        return self

    def __exit__(self, *_args: object) -> None:
        self.close()

    @contextmanager
    def _transaction(self) -> Iterator[sqlite3.Connection]:
        with self._lock:
            try:
                self._connection.execute("BEGIN IMMEDIATE")
                yield self._connection
                self._connection.commit()
            except Exception:
                self._connection.rollback()
                raise

    def _initialize(self) -> None:
        with self._transaction() as connection:
            current_version = int(
                connection.execute("PRAGMA user_version").fetchone()[0]
            )
            if current_version > _SCHEMA_VERSION:
                raise ConnectionStoreError(
                    "database schema is newer than this ZeoCore build"
                )
            connection.executescript(
                """
                CREATE TABLE IF NOT EXISTS connections (
                    organization_id TEXT NOT NULL,
                    connection_id TEXT NOT NULL,
                    document TEXT NOT NULL,
                    PRIMARY KEY (organization_id, connection_id)
                );
                CREATE TABLE IF NOT EXISTS connector_revisions (
                    organization_id TEXT NOT NULL,
                    revision_id TEXT NOT NULL,
                    document TEXT NOT NULL,
                    PRIMARY KEY (organization_id, revision_id)
                );
                CREATE TABLE IF NOT EXISTS executions (
                    organization_id TEXT NOT NULL,
                    execution_id TEXT NOT NULL,
                    connection_id TEXT NOT NULL,
                    connector_revision TEXT NOT NULL,
                    operation_id TEXT NOT NULL,
                    idempotency_key TEXT NOT NULL,
                    state TEXT NOT NULL,
                    document TEXT NOT NULL,
                    PRIMARY KEY (organization_id, execution_id),
                    UNIQUE (
                        organization_id, connection_id, connector_revision,
                        operation_id, idempotency_key
                    )
                );
                CREATE TABLE IF NOT EXISTS execution_history (
                    sequence INTEGER PRIMARY KEY AUTOINCREMENT,
                    organization_id TEXT NOT NULL,
                    execution_id TEXT NOT NULL,
                    state TEXT NOT NULL,
                    recorded_at TEXT NOT NULL,
                    document TEXT NOT NULL
                );
                CREATE TABLE IF NOT EXISTS receipts (
                    sequence INTEGER PRIMARY KEY AUTOINCREMENT,
                    organization_id TEXT NOT NULL,
                    execution_id TEXT NOT NULL,
                    recorded_at TEXT NOT NULL,
                    final_state TEXT NOT NULL,
                    document TEXT NOT NULL,
                    UNIQUE (organization_id, execution_id, recorded_at)
                );
                CREATE TABLE IF NOT EXISTS evidence_references (
                    organization_id TEXT NOT NULL,
                    execution_id TEXT NOT NULL,
                    evidence_ref TEXT NOT NULL,
                    PRIMARY KEY (organization_id, evidence_ref)
                );
                CREATE TABLE IF NOT EXISTS confirmation_evidence (
                    organization_id TEXT NOT NULL,
                    execution_id TEXT NOT NULL,
                    evidence_ref TEXT NOT NULL,
                    observed_at TEXT NOT NULL,
                    confirmation_digest TEXT NOT NULL,
                    PRIMARY KEY (organization_id, evidence_ref)
                );
                CREATE TABLE IF NOT EXISTS authorization_nonces (
                    organization_id TEXT NOT NULL,
                    nonce TEXT NOT NULL,
                    recorded_at TEXT NOT NULL,
                    PRIMARY KEY (organization_id, nonce)
                );
                CREATE TABLE IF NOT EXISTS observations (
                    organization_id TEXT NOT NULL,
                    observation_id TEXT NOT NULL,
                    connection_id TEXT NOT NULL,
                    connector_revision TEXT NOT NULL,
                    operation_id TEXT NOT NULL,
                    idempotency_key TEXT NOT NULL,
                    request_digest TEXT NOT NULL,
                    state TEXT NOT NULL,
                    document TEXT NOT NULL,
                    PRIMARY KEY (organization_id, observation_id),
                    UNIQUE (
                        organization_id, connection_id, connector_revision,
                        operation_id, idempotency_key
                    )
                );
                CREATE TABLE IF NOT EXISTS observation_receipts (
                    organization_id TEXT NOT NULL,
                    observation_id TEXT NOT NULL,
                    document TEXT NOT NULL,
                    PRIMARY KEY (organization_id, observation_id)
                );
                """
            )
            connection.execute(f"PRAGMA user_version = {_SCHEMA_VERSION}")

    @staticmethod
    def _require_scope(
        expected: OrganizationId, actual: OrganizationId, record_kind: str
    ) -> None:
        if expected != actual:
            raise ConnectionStoreError(f"{record_kind} organization mismatch")

    def save_connection(
        self, *, organization_id: OrganizationId, connection: Connection
    ) -> None:
        self._require_scope(organization_id, connection.organization_id, "connection")
        with self._transaction() as database:
            database.execute(
                """
                INSERT INTO connections (organization_id, connection_id, document)
                VALUES (?, ?, ?)
                ON CONFLICT (organization_id, connection_id)
                DO UPDATE SET document = excluded.document
                """,
                (
                    str(organization_id),
                    str(connection.connection_id),
                    _json_bytes(connection),
                ),
            )

    def get_connection(
        self, *, organization_id: OrganizationId, connection_id: ConnectionId
    ) -> Connection | None:
        with self._lock:
            row = self._connection.execute(
                """SELECT document FROM connections
                WHERE organization_id = ? AND connection_id = ?""",
                (str(organization_id), str(connection_id)),
            ).fetchone()
        return None if row is None else Connection.model_validate_json(row["document"])

    def save_connector_revision(
        self, *, organization_id: OrganizationId, revision: ConnectorRevision
    ) -> None:
        document = _json_bytes(revision)
        with self._transaction() as database:
            row = database.execute(
                """SELECT document FROM connector_revisions
                WHERE organization_id = ? AND revision_id = ?""",
                (str(organization_id), str(revision.revision_id)),
            ).fetchone()
            if row is not None and row["document"] != document:
                raise ConnectionStoreError("connector revision is immutable")
            database.execute(
                """INSERT OR IGNORE INTO connector_revisions
                (organization_id, revision_id, document) VALUES (?, ?, ?)""",
                (str(organization_id), str(revision.revision_id), document),
            )

    def get_connector_revision(
        self,
        *,
        organization_id: OrganizationId,
        revision_id: ConnectorRevisionId,
    ) -> ConnectorRevision | None:
        with self._lock:
            row = self._connection.execute(
                """SELECT document FROM connector_revisions
                WHERE organization_id = ? AND revision_id = ?""",
                (str(organization_id), str(revision_id)),
            ).fetchone()
        if row is None:
            return None
        return ConnectorRevision.model_validate_json(row["document"])

    def save_execution(
        self, *, organization_id: OrganizationId, execution: Execution
    ) -> None:
        self._require_scope(organization_id, execution.organization_id, "execution")
        document = _json_bytes(execution)
        with self._transaction() as database:
            row = database.execute(
                """SELECT document FROM executions
                WHERE organization_id = ? AND execution_id = ?""",
                (str(organization_id), str(execution.execution_id)),
            ).fetchone()
            if row is None:
                if execution.state is not ExecutionState.CREATED:
                    raise ConnectionStoreError("first persisted state must be CREATED")
                try:
                    database.execute(
                        """INSERT INTO executions (
                            organization_id, execution_id, connection_id,
                            connector_revision, operation_id, idempotency_key,
                            state, document
                        ) VALUES (?, ?, ?, ?, ?, ?, ?, ?)""",
                        (
                            str(organization_id),
                            str(execution.execution_id),
                            str(execution.connection_id),
                            str(execution.connector_revision),
                            str(execution.operation_id),
                            str(execution.idempotency_key),
                            execution.state.value,
                            document,
                        ),
                    )
                except sqlite3.IntegrityError as error:
                    raise ConnectionStoreError(
                        "execution id or idempotency identity already exists"
                    ) from error
            else:
                previous = Execution.model_validate_json(row["document"])
                if not _same_execution_identity(previous, execution):
                    raise ConnectionStoreError("execution identity is immutable")
                if not is_allowed_transition(previous.state, execution.state):
                    raise ConnectionStoreError(
                        "execution state transition is not allowed"
                    )
                if execution.updated_at < previous.updated_at:
                    raise ConnectionStoreError("execution updated_at must be monotonic")
                database.execute(
                    """UPDATE executions SET state = ?, document = ?
                    WHERE organization_id = ? AND execution_id = ?""",
                    (
                        execution.state.value,
                        document,
                        str(organization_id),
                        str(execution.execution_id),
                    ),
                )
            database.execute(
                """INSERT INTO execution_history
                (organization_id, execution_id, state, recorded_at, document)
                VALUES (?, ?, ?, ?, ?)""",
                (
                    str(organization_id),
                    str(execution.execution_id),
                    execution.state.value,
                    execution.updated_at.isoformat(),
                    document,
                ),
            )

    def get_execution(
        self, *, organization_id: OrganizationId, execution_id: ExecutionId
    ) -> Execution | None:
        with self._lock:
            row = self._connection.execute(
                """SELECT document FROM executions
                WHERE organization_id = ? AND execution_id = ?""",
                (str(organization_id), str(execution_id)),
            ).fetchone()
        return None if row is None else Execution.model_validate_json(row["document"])

    def get_execution_by_idempotency(
        self,
        *,
        organization_id: OrganizationId,
        connection_id: ConnectionId,
        connector_revision: ConnectorRevisionId,
        operation_id: str,
        idempotency_key: str,
    ) -> Execution | None:
        """Resolve one scoped idempotency identity without crossing tenants."""

        with self._lock:
            row = self._connection.execute(
                """SELECT document FROM executions
                WHERE organization_id = ? AND connection_id = ?
                AND connector_revision = ? AND operation_id = ?
                AND idempotency_key = ?""",
                (
                    str(organization_id),
                    str(connection_id),
                    str(connector_revision),
                    operation_id,
                    idempotency_key,
                ),
            ).fetchone()
        return None if row is None else Execution.model_validate_json(row["document"])

    def claim_execution(
        self,
        *,
        organization_id: OrganizationId,
        nonce: str,
        nonce_recorded_at: datetime,
        execution: Execution,
    ) -> tuple[Execution, bool]:
        """Atomically consume authorization replay identity and create execution.

        Returns ``(execution, True)`` to the winner. Concurrent callers with the
        same scoped idempotency identity receive ``(winner, False)`` and must
        never dispatch independently.
        """

        self._require_scope(organization_id, execution.organization_id, "execution")
        if execution.state is not ExecutionState.CREATED:
            raise ConnectionStoreError("claimed execution must start at CREATED")
        try:
            with self._transaction() as database:
                database.execute(
                    """INSERT INTO authorization_nonces
                    (organization_id, nonce, recorded_at) VALUES (?, ?, ?)""",
                    (str(organization_id), nonce, nonce_recorded_at.isoformat()),
                )
                database.execute(
                    """INSERT INTO executions (
                        organization_id, execution_id, connection_id,
                        connector_revision, operation_id, idempotency_key,
                        state, document
                    ) VALUES (?, ?, ?, ?, ?, ?, ?, ?)""",
                    (
                        str(organization_id),
                        str(execution.execution_id),
                        str(execution.connection_id),
                        str(execution.connector_revision),
                        str(execution.operation_id),
                        str(execution.idempotency_key),
                        execution.state.value,
                        _json_bytes(execution),
                    ),
                )
                database.execute(
                    """INSERT INTO execution_history
                    (organization_id, execution_id, state, recorded_at, document)
                    VALUES (?, ?, ?, ?, ?)""",
                    (
                        str(organization_id),
                        str(execution.execution_id),
                        execution.state.value,
                        execution.updated_at.isoformat(),
                        _json_bytes(execution),
                    ),
                )
        except sqlite3.IntegrityError as error:
            existing = self.get_execution_by_idempotency(
                organization_id=organization_id,
                connection_id=execution.connection_id,
                connector_revision=execution.connector_revision,
                operation_id=str(execution.operation_id),
                idempotency_key=str(execution.idempotency_key),
            )
            if existing is not None:
                return existing, False
            raise ConnectionStoreError(
                "authorization nonce or execution identity was already used"
            ) from error
        return execution, True

    def get_execution_history(
        self, *, organization_id: OrganizationId, execution_id: ExecutionId
    ) -> tuple[Execution, ...]:
        with self._lock:
            rows = self._connection.execute(
                """SELECT document FROM execution_history
                WHERE organization_id = ? AND execution_id = ? ORDER BY sequence""",
                (str(organization_id), str(execution_id)),
            ).fetchall()
        return tuple(Execution.model_validate_json(row["document"]) for row in rows)

    def save_receipt(
        self, *, organization_id: OrganizationId, receipt: ExecutionReceipt
    ) -> None:
        self._require_scope(organization_id, receipt.organization_id, "receipt")
        with self._transaction() as database:
            execution_row = database.execute(
                """SELECT document FROM executions
                WHERE organization_id = ? AND execution_id = ?""",
                (str(organization_id), str(receipt.execution_id)),
            ).fetchone()
            if execution_row is None:
                raise ConnectionStoreError("receipt execution does not exist")
            execution = Execution.model_validate_json(execution_row["document"])
            if execution.connection_id != receipt.connection_id:
                raise ConnectionStoreError("receipt connection mismatch")
            if execution.state is not receipt.final_state:
                raise ConnectionStoreError("receipt state does not match execution")
            if receipt.confirmation_evidence_ref is not None:
                evidence = database.execute(
                    """SELECT 1 FROM evidence_references
                    WHERE organization_id = ? AND execution_id = ?
                    AND evidence_ref = ?""",
                    (
                        str(organization_id),
                        str(receipt.execution_id),
                        str(receipt.confirmation_evidence_ref),
                    ),
                ).fetchone()
                if evidence is None:
                    raise ConnectionStoreError(
                        "confirmation evidence provenance is not persisted"
                    )
            if receipt.resolves_ambiguous_recorded_at is not None:
                prior = database.execute(
                    """SELECT 1 FROM receipts
                    WHERE organization_id = ? AND execution_id = ?
                    AND recorded_at = ? AND final_state = ?""",
                    (
                        str(organization_id),
                        str(receipt.execution_id),
                        receipt.resolves_ambiguous_recorded_at.isoformat(),
                        ExecutionState.AMBIGUOUS.value,
                    ),
                ).fetchone()
                if prior is None:
                    raise ConnectionStoreError(
                        "resolving receipt does not reference persisted ambiguity"
                    )
            try:
                database.execute(
                    """INSERT INTO receipts
                    (organization_id, execution_id, recorded_at, final_state, document)
                    VALUES (?, ?, ?, ?, ?)""",
                    (
                        str(organization_id),
                        str(receipt.execution_id),
                        receipt.recorded_at.isoformat(),
                        receipt.final_state.value,
                        _json_bytes(receipt),
                    ),
                )
            except sqlite3.IntegrityError as error:
                raise ConnectionStoreError(
                    "receipt timestamp already exists"
                ) from error

    def get_receipts_for_execution(
        self, *, organization_id: OrganizationId, execution_id: ExecutionId
    ) -> tuple[ExecutionReceipt, ...]:
        with self._lock:
            rows = self._connection.execute(
                """SELECT document FROM receipts
                WHERE organization_id = ? AND execution_id = ? ORDER BY sequence""",
                (str(organization_id), str(execution_id)),
            ).fetchall()
        return tuple(
            ExecutionReceipt.model_validate_json(row["document"]) for row in rows
        )

    def save_evidence_reference(
        self,
        *,
        organization_id: OrganizationId,
        execution_id: ExecutionId,
        evidence_ref: ConfirmationEvidenceRef,
    ) -> None:
        with self._transaction() as database:
            self._require_execution(database, organization_id, execution_id)
            try:
                database.execute(
                    """INSERT INTO evidence_references
                    (organization_id, execution_id, evidence_ref) VALUES (?, ?, ?)""",
                    (str(organization_id), str(execution_id), str(evidence_ref)),
                )
            except sqlite3.IntegrityError as error:
                raise ConnectionStoreError(
                    "evidence reference already exists"
                ) from error

    def get_evidence_references_for_execution(
        self, *, organization_id: OrganizationId, execution_id: ExecutionId
    ) -> tuple[ConfirmationEvidenceRef, ...]:
        with self._lock:
            rows = self._connection.execute(
                """SELECT evidence_ref FROM evidence_references
                WHERE organization_id = ? AND execution_id = ? ORDER BY rowid""",
                (str(organization_id), str(execution_id)),
            ).fetchall()
        return tuple(ConfirmationEvidenceRef(value=row["evidence_ref"]) for row in rows)

    def save_confirmation_evidence(
        self,
        *,
        organization_id: OrganizationId,
        execution_id: ExecutionId,
        observed_at: datetime,
        confirmation_digest: str,
    ) -> ConfirmationEvidence:
        evidence = self.new_confirmation_evidence(
            organization_id=organization_id,
            execution_id=execution_id,
            observed_at=observed_at,
            confirmation_digest=confirmation_digest,
        )
        with self._transaction() as database:
            self._require_execution(database, organization_id, execution_id)
            database.execute(
                """INSERT INTO evidence_references
                (organization_id, execution_id, evidence_ref) VALUES (?, ?, ?)""",
                (
                    str(organization_id),
                    str(execution_id),
                    str(evidence.evidence_ref),
                ),
            )
            database.execute(
                """INSERT INTO confirmation_evidence
                (organization_id, execution_id, evidence_ref, observed_at,
                 confirmation_digest) VALUES (?, ?, ?, ?, ?)""",
                (
                    str(organization_id),
                    str(execution_id),
                    str(evidence.evidence_ref),
                    observed_at.isoformat(),
                    confirmation_digest,
                ),
            )
        return evidence

    def new_confirmation_evidence(
        self,
        *,
        organization_id: OrganizationId,
        execution_id: ExecutionId,
        observed_at: datetime,
        confirmation_digest: str,
    ) -> ConfirmationEvidence:
        """Mint and validate an unpersisted evidence record for atomic commit."""

        return ConfirmationEvidence(
            evidence_ref=ConfirmationEvidenceRef(
                value=f"zeo-evidence:v1:{self._uuid_factory()}"
            ),
            organization_id=organization_id,
            execution_id=execution_id,
            observed_at=observed_at,
            confirmation_digest=confirmation_digest,
        )

    def commit_outcome(
        self,
        *,
        organization_id: OrganizationId,
        execution: Execution,
        receipt: ExecutionReceipt,
        evidence: ConfirmationEvidence | None = None,
    ) -> None:
        """Atomically append a terminal/ambiguous transition and its evidence."""

        self._validate_outcome_context(
            organization_id=organization_id,
            execution=execution,
            receipt=receipt,
            evidence=evidence,
        )
        try:
            with self._transaction() as database:
                self._commit_outcome_rows(
                    database=database,
                    organization_id=organization_id,
                    execution=execution,
                    receipt=receipt,
                    evidence=evidence,
                )
        except sqlite3.IntegrityError as error:
            raise ConnectionStoreError(
                "outcome record conflicts with history"
            ) from error

    def _commit_outcome_rows(
        self,
        *,
        database: sqlite3.Connection,
        organization_id: OrganizationId,
        execution: Execution,
        receipt: ExecutionReceipt,
        evidence: ConfirmationEvidence | None,
    ) -> None:
        previous_row = database.execute(
            """SELECT document FROM executions
            WHERE organization_id = ? AND execution_id = ?""",
            (str(organization_id), str(execution.execution_id)),
        ).fetchone()
        if previous_row is None:
            raise ConnectionStoreError("execution does not exist in organization")
        previous = Execution.model_validate_json(previous_row["document"])
        if not _same_execution_identity(previous, execution):
            raise ConnectionStoreError("execution identity is immutable")
        if not is_allowed_transition(previous.state, execution.state):
            raise ConnectionStoreError("execution state transition is not allowed")
        if execution.updated_at < previous.updated_at:
            raise ConnectionStoreError("execution updated_at must be monotonic")
        if evidence is not None:
            self._insert_confirmation_evidence(database, evidence)
        self._validate_receipt_provenance(database, receipt)
        database.execute(
            """UPDATE executions SET state = ?, document = ?
            WHERE organization_id = ? AND execution_id = ?""",
            (
                execution.state.value,
                _json_bytes(execution),
                str(organization_id),
                str(execution.execution_id),
            ),
        )
        database.execute(
            """INSERT INTO execution_history
            (organization_id, execution_id, state, recorded_at, document)
            VALUES (?, ?, ?, ?, ?)""",
            (
                str(organization_id),
                str(execution.execution_id),
                execution.state.value,
                execution.updated_at.isoformat(),
                _json_bytes(execution),
            ),
        )
        database.execute(
            """INSERT INTO receipts
            (organization_id, execution_id, recorded_at, final_state, document)
            VALUES (?, ?, ?, ?, ?)""",
            (
                str(organization_id),
                str(execution.execution_id),
                receipt.recorded_at.isoformat(),
                receipt.final_state.value,
                _json_bytes(receipt),
            ),
        )

    def _validate_outcome_context(
        self,
        *,
        organization_id: OrganizationId,
        execution: Execution,
        receipt: ExecutionReceipt,
        evidence: ConfirmationEvidence | None,
    ) -> None:
        self._require_scope(organization_id, execution.organization_id, "execution")
        self._require_scope(organization_id, receipt.organization_id, "receipt")
        if receipt.execution_id != execution.execution_id:
            raise ConnectionStoreError("receipt execution mismatch")
        if receipt.connection_id != execution.connection_id:
            raise ConnectionStoreError("receipt connection mismatch")
        if receipt.final_state is not execution.state:
            raise ConnectionStoreError("receipt state does not match execution")
        if evidence is None:
            return
        self._require_scope(
            organization_id, evidence.organization_id, "confirmation evidence"
        )
        if evidence.execution_id != execution.execution_id:
            raise ConnectionStoreError("confirmation evidence execution mismatch")
        if receipt.confirmation_evidence_ref != evidence.evidence_ref:
            raise ConnectionStoreError("receipt evidence reference mismatch")

    @staticmethod
    def _insert_confirmation_evidence(
        database: sqlite3.Connection, evidence: ConfirmationEvidence
    ) -> None:
        database.execute(
            """INSERT INTO evidence_references
            (organization_id, execution_id, evidence_ref) VALUES (?, ?, ?)""",
            (
                str(evidence.organization_id),
                str(evidence.execution_id),
                str(evidence.evidence_ref),
            ),
        )
        database.execute(
            """INSERT INTO confirmation_evidence
            (organization_id, execution_id, evidence_ref, observed_at,
             confirmation_digest) VALUES (?, ?, ?, ?, ?)""",
            (
                str(evidence.organization_id),
                str(evidence.execution_id),
                str(evidence.evidence_ref),
                evidence.observed_at.isoformat(),
                evidence.confirmation_digest,
            ),
        )

    @staticmethod
    def _validate_receipt_provenance(
        database: sqlite3.Connection, receipt: ExecutionReceipt
    ) -> None:
        if receipt.confirmation_evidence_ref is not None:
            found = database.execute(
                """SELECT 1 FROM evidence_references
                WHERE organization_id = ? AND execution_id = ?
                AND evidence_ref = ?""",
                (
                    str(receipt.organization_id),
                    str(receipt.execution_id),
                    str(receipt.confirmation_evidence_ref),
                ),
            ).fetchone()
            if found is None:
                raise ConnectionStoreError(
                    "confirmation evidence provenance is not persisted"
                )
        if receipt.resolves_ambiguous_recorded_at is None:
            return
        prior = database.execute(
            """SELECT 1 FROM receipts
            WHERE organization_id = ? AND execution_id = ?
            AND recorded_at = ? AND final_state = ?""",
            (
                str(receipt.organization_id),
                str(receipt.execution_id),
                receipt.resolves_ambiguous_recorded_at.isoformat(),
                ExecutionState.AMBIGUOUS.value,
            ),
        ).fetchone()
        if prior is None:
            raise ConnectionStoreError(
                "resolving receipt does not reference persisted ambiguity"
            )

    def get_confirmation_evidence(
        self,
        *,
        organization_id: OrganizationId,
        evidence_ref: ConfirmationEvidenceRef,
    ) -> ConfirmationEvidence | None:
        with self._lock:
            row = self._connection.execute(
                """SELECT execution_id, observed_at, confirmation_digest
                FROM confirmation_evidence
                WHERE organization_id = ? AND evidence_ref = ?""",
                (str(organization_id), str(evidence_ref)),
            ).fetchone()
        if row is None:
            return None
        return ConfirmationEvidence(
            evidence_ref=evidence_ref,
            organization_id=organization_id,
            execution_id=ExecutionId(value=row["execution_id"]),
            observed_at=datetime.fromisoformat(row["observed_at"]),
            confirmation_digest=row["confirmation_digest"],
        )

    def has_authorization_nonce(
        self, *, organization_id: OrganizationId, nonce: str
    ) -> bool:
        with self._lock:
            row = self._connection.execute(
                """SELECT 1 FROM authorization_nonces
                WHERE organization_id = ? AND nonce = ?""",
                (str(organization_id), nonce),
            ).fetchone()
        return row is not None

    def record_authorization_nonce(
        self, *, organization_id: OrganizationId, nonce: str, recorded_at: datetime
    ) -> None:
        with self._transaction() as database:
            try:
                database.execute(
                    """INSERT INTO authorization_nonces
                    (organization_id, nonce, recorded_at) VALUES (?, ?, ?)""",
                    (str(organization_id), nonce, recorded_at.isoformat()),
                )
            except sqlite3.IntegrityError as error:
                raise ConnectionStoreError(
                    "authorization nonce was already used"
                ) from error

    def get_observation(
        self, *, organization_id: OrganizationId, observation_id: ObservationId
    ) -> ObservationRecord | None:
        with self._lock:
            row = self._connection.execute(
                """SELECT document FROM observations
                WHERE organization_id = ? AND observation_id = ?""",
                (str(organization_id), str(observation_id)),
            ).fetchone()
        return (
            None
            if row is None
            else ObservationRecord.model_validate_json(row["document"])
        )

    def get_observation_by_idempotency(
        self,
        *,
        organization_id: OrganizationId,
        connection_id: ConnectionId,
        connector_revision: ConnectorRevisionId,
        operation_id: str,
        idempotency_key: IdempotencyKey,
    ) -> ObservationRecord | None:
        with self._lock:
            row = self._connection.execute(
                """SELECT document FROM observations
                WHERE organization_id = ? AND connection_id = ?
                AND connector_revision = ? AND operation_id = ?
                AND idempotency_key = ?""",
                (
                    str(organization_id),
                    str(connection_id),
                    str(connector_revision),
                    operation_id,
                    str(idempotency_key),
                ),
            ).fetchone()
        return (
            None
            if row is None
            else ObservationRecord.model_validate_json(row["document"])
        )

    def claim_observation(
        self,
        *,
        organization_id: OrganizationId,
        nonce: str,
        nonce_recorded_at: datetime,
        observation: ObservationRecord,
    ) -> tuple[ObservationRecord, bool]:
        self._require_scope(organization_id, observation.organization_id, "observation")
        if observation.state is not ObservationState.CLAIMED:
            raise ConnectionStoreError("new observation must start CLAIMED")
        try:
            with self._transaction() as database:
                database.execute(
                    """INSERT INTO authorization_nonces
                    (organization_id, nonce, recorded_at) VALUES (?, ?, ?)""",
                    (str(organization_id), nonce, nonce_recorded_at.isoformat()),
                )
                database.execute(
                    """INSERT INTO observations (
                        organization_id, observation_id, connection_id,
                        connector_revision, operation_id, idempotency_key,
                        request_digest, state, document
                    ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)""",
                    (
                        str(organization_id),
                        str(observation.observation_id),
                        str(observation.connection_id),
                        str(observation.connector_revision),
                        str(observation.operation_id),
                        str(observation.idempotency_key),
                        observation.request_digest,
                        observation.state.value,
                        _json_bytes(observation),
                    ),
                )
        except sqlite3.IntegrityError as error:
            existing = self.get_observation_by_idempotency(
                organization_id=organization_id,
                connection_id=observation.connection_id,
                connector_revision=observation.connector_revision,
                operation_id=str(observation.operation_id),
                idempotency_key=observation.idempotency_key,
            )
            if existing is not None:
                return existing, False
            raise ConnectionStoreError(
                "authorization nonce or observation identity was already used"
            ) from error
        return observation, True

    def commit_observation(
        self,
        *,
        organization_id: OrganizationId,
        observation: ObservationRecord,
        receipt: ObservationReceipt,
    ) -> None:
        self._require_scope(organization_id, observation.organization_id, "observation")
        self._require_scope(
            organization_id, receipt.organization_id, "observation receipt"
        )
        if observation.state is ObservationState.CLAIMED:
            raise ConnectionStoreError("committed observation must be terminal")
        if receipt.observation_id != observation.observation_id:
            raise ConnectionStoreError("observation receipt identity mismatch")
        if receipt.connection_id != observation.connection_id:
            raise ConnectionStoreError("observation receipt connection mismatch")
        if receipt.request_digest != observation.request_digest:
            raise ConnectionStoreError("observation receipt request mismatch")
        if receipt.final_state is not observation.state:
            raise ConnectionStoreError("observation receipt state mismatch")
        try:
            with self._transaction() as database:
                row = database.execute(
                    """SELECT document FROM observations
                    WHERE organization_id = ? AND observation_id = ?""",
                    (str(organization_id), str(observation.observation_id)),
                ).fetchone()
                if row is None:
                    raise ConnectionStoreError("observation claim does not exist")
                previous = ObservationRecord.model_validate_json(row["document"])
                if previous.state is not ObservationState.CLAIMED:
                    raise ConnectionStoreError("observation is already terminal")
                if not _same_observation_identity(previous, observation):
                    raise ConnectionStoreError("observation identity is immutable")
                database.execute(
                    """UPDATE observations SET state = ?, document = ?
                    WHERE organization_id = ? AND observation_id = ?""",
                    (
                        observation.state.value,
                        _json_bytes(observation),
                        str(organization_id),
                        str(observation.observation_id),
                    ),
                )
                database.execute(
                    """INSERT INTO observation_receipts
                    (organization_id, observation_id, document) VALUES (?, ?, ?)""",
                    (
                        str(organization_id),
                        str(observation.observation_id),
                        _json_bytes(receipt),
                    ),
                )
        except sqlite3.IntegrityError as error:
            raise ConnectionStoreError("observation outcome already exists") from error

    def get_observation_receipt(
        self, *, organization_id: OrganizationId, observation_id: ObservationId
    ) -> ObservationReceipt | None:
        with self._lock:
            row = self._connection.execute(
                """SELECT document FROM observation_receipts
                WHERE organization_id = ? AND observation_id = ?""",
                (str(organization_id), str(observation_id)),
            ).fetchone()
        return (
            None
            if row is None
            else ObservationReceipt.model_validate_json(row["document"])
        )

    @staticmethod
    def _require_execution(
        database: sqlite3.Connection,
        organization_id: OrganizationId,
        execution_id: ExecutionId,
    ) -> None:
        row = database.execute(
            """SELECT 1 FROM executions
            WHERE organization_id = ? AND execution_id = ?""",
            (str(organization_id), str(execution_id)),
        ).fetchone()
        if row is None:
            raise ConnectionStoreError("execution does not exist in organization")

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"zeocore/src/zeo_core/connections/adapters/subprocess_runner.py","bytes":7395,"sha256":"47993aafc273a654f40502950f722e6f2e8bf63242c4038f5f238eb9599b0b7c","encoding":"utf8"}
~~~~~~~~
"""
Injected subprocess runner for macOS Keychain custody, per the packet's
binding order item 3: "macOS Keychain custody, injected subprocess
runner, synthetic canary tests." This module has no keychain-specific
logic; it exists so `macos_keychain.py` never calls `subprocess.run`
directly, letting tests substitute a fake runner that never touches a
real keychain and letting a future caller substitute a differently
sandboxed real runner without changing the adapter's custody logic.

SECRET-TRANSPORT BOUND (Principal decision msg_e79f76af, carried into this
stream by Master's re-brief after SOW-05): "secret material MUST NOT
appear in argv, process titles, environment variables, command objects,
repr/str, logs, exceptions, pytest output, or recorded subprocess
diagnostics. The injected runner must model argv separately from secret
stdin." `run_with_secret_stdin` below is the ONE method on this Protocol
that may carry `material` at all, and its signature makes the bound
structural rather than conventional: `argv` is typed `list[str]` with no
parameter through which a caller could smuggle material into it, and
`secret_lines` is a SEPARATE parameter feeding only the subprocess's
stdin pipe, never joined into `argv`, never interpolated into a shell
string (there is no shell -- `shell=False` throughout, argv stays a list).
A caller cannot construct a call that puts `secret_lines`' content into
`argv` without editing this module's own `run_with_secret_stdin` body --
the separation is enforced by the parameter list, not by a comment
promising the caller will behave.

Must NOT contain: keychain-specific argument construction (that is
`macos_keychain.py`'s job), logging of `args`/`secret_lines`/captured
output (a caller that logs the returned `CompletedSubprocess` is
responsible for knowing whether that output can carry secret material --
this module does not log anything itself, and `RealSubprocessRunner`
below never writes `secret_lines` anywhere except the child's stdin pipe).
"""

from __future__ import annotations

import subprocess
from dataclasses import dataclass
from typing import Protocol


@dataclass(frozen=True, slots=True)
class CompletedSubprocess:
    """
    The minimal result shape `macos_keychain.py` needs from a subprocess
    invocation: exit code, stdout, stderr. A plain dataclass, not a
    pydantic model -- this type is never part of the public connections
    contract surface (it is not exported from `zeo_core.connections`) and
    carries no redaction obligation of its own; whatever data it holds is
    exactly what the real `security` CLI printed, and the adapter code
    that reads it is responsible for not re-exposing anything sensitive
    it might contain (see macos_keychain.py's handling of `find-generic-
    password -w` output, which is the one call whose stdout IS the secret
    material and is never logged, echoed, or included in an exception).
    """

    returncode: int
    stdout: str
    stderr: str


class SubprocessRunner(Protocol):
    """
    Structural type for anything that can run an argv list and return its
    result. `macos_keychain.py` depends on this Protocol, never on
    `subprocess` directly, so tests inject `FakeSubprocessRunner` (this
    module) instead of shelling out to a real keychain.

    Two methods, deliberately not one: `run` is for argv-only invocations
    that carry no secret material at all (`find-generic-password` without
    `-w`, `delete-generic-password`). `run_with_secret_stdin` is the ONLY
    method that may transport `material` -- it is a structurally distinct
    call shape, not an optional parameter on `run`, so a caller cannot
    accidentally reach for `run` and pass material as an argv element by
    habit; the two call shapes look different at every call site.
    """

    def run(self, args: list[str]) -> CompletedSubprocess:
        """
        Run `args` (argv[0] is the executable) to completion and return
        its result. Must not raise on a nonzero exit -- the caller reads
        `returncode` -- so a Keychain "item not found" (`security` exit
        44/36) is an ordinary return, not an exception path a caller must
        guess about. `args` must never contain secret material -- use
        `run_with_secret_stdin` for any call that does.
        """
        ...

    def run_with_secret_stdin(
        self, args: list[str], *, secret_lines: list[str]
    ) -> CompletedSubprocess:
        """
        Run `args` exactly like `run`, except `secret_lines` is written to
        the child process's stdin, one line per list element (each
        terminated with a newline), and closed once fully written. `args`
        itself must still never contain material -- `secret_lines` is the
        only channel through which this call may carry it. Per the
        Principal's bound, a `security add-generic-password ... -w` call
        (interactive form: `-w` as the FINAL argv element, no value)
        prompts for the password TWICE (a confirm-match read), so a
        caller storing new material passes `secret_lines=[material,
        material]` -- verified directly against the real `/usr/bin/
        security` binary before this method's caller relies on it (see
        macos_keychain.py's module docstring and
        test_macos_keychain.py's TestStdinTransportProvenOnRealExecutable).
        """
        ...


class RealSubprocessRunner:
    """
    The production `SubprocessRunner`: runs `args` via `subprocess.run`
    with no shell interpolation (`shell=False`, the default -- argv is
    passed as a list, never a formatted string, so no argument can break
    out into a second shell command). Captures stdout/stderr as text;
    never raises on nonzero exit (`check=False`) so the adapter can read
    `returncode` itself.
    """

    def run(self, args: list[str]) -> CompletedSubprocess:
        completed = subprocess.run(  # noqa: S603
            args,
            capture_output=True,
            text=True,
            check=False,
        )
        return CompletedSubprocess(
            returncode=completed.returncode,
            stdout=completed.stdout,
            stderr=completed.stderr,
        )

    def run_with_secret_stdin(
        self, args: list[str], *, secret_lines: list[str]
    ) -> CompletedSubprocess:
        # `input=` on subprocess.run feeds the child's stdin and is never
        # placed on argv, never becomes a process-title-visible value,
        # and is not an environment variable -- it is piped bytes on a
        # pipe the OS gives only to the parent and the child. This is the
        # one place in this module `secret_lines` is read; it is not
        # copied into a local that outlives this call, not logged, and
        # not included in the returned CompletedSubprocess beyond
        # whatever the child itself chose to print (proven empty for
        # `security`'s own diagnostics in the adapter's tests).
        stdin_payload = "".join(f"{line}\n" for line in secret_lines)
        completed = subprocess.run(  # noqa: S603
            args,
            input=stdin_payload,
            capture_output=True,
            text=True,
            check=False,
        )
        del stdin_payload
        return CompletedSubprocess(
            returncode=completed.returncode,
            stdout=completed.stdout,
            stderr=completed.stderr,
        )

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"zeocore/src/zeo_core/connections/admission.py","bytes":8220,"sha256":"819415099e812d553c342e7842f7a58bd28a91eb578f2f22705741fc74cabaa5","encoding":"utf8"}
~~~~~~~~
"""Fail-closed admission for immutable connector revisions and connections."""

from __future__ import annotations

import ipaddress
import json
from urllib.parse import urlsplit

from zeo_core.contracts.common.enums import EffectKind
from zeo_core.contracts.connections import (
    BusinessOperation,
    Connection,
    ConnectorRevision,
    OperationId,
)

_ALLOWED_METHODS = frozenset({"GET", "POST", "PUT", "PATCH", "DELETE"})
_CALLER_CONTROLLED_TRANSPORT_FIELDS = frozenset(
    {
        "auth_header",
        "authorization",
        "callback",
        "callback_url",
        "cookie",
        "cookies",
        "headers",
        "origin",
        "path",
        "redirect",
        "redirect_url",
        "url",
    }
)


class ConnectorAdmissionError(ValueError):
    """A connector surface is too broad or internally inconsistent."""


def validate_connector_revision(revision: ConnectorRevision) -> None:
    """Reject a revision that could become arbitrary authenticated HTTP."""

    permitted = set(revision.permitted_upstream_origins)
    if len(permitted) != len(revision.permitted_upstream_origins):
        raise ConnectorAdmissionError("permitted upstream origins must be unique")
    for origin in permitted:
        _validate_origin(origin)
    if revision.follow_redirects:
        raise ConnectorAdmissionError("connector admission forbids redirects")
    for operation in revision.operations:
        _validate_operation(operation, permitted)


def _validate_operation(operation: BusinessOperation, permitted: set[str]) -> None:
    if operation.allowed_origin not in permitted:
        raise ConnectorAdmissionError(
            "operation origin is outside permitted upstream origins"
        )
    if operation.method not in _ALLOWED_METHODS:
        raise ConnectorAdmissionError(
            "operation method must be explicit uppercase HTTP"
        )
    _validate_path_template(operation.path_template)
    _validate_request_schema(operation.request_schema)
    _validate_resource_argument(operation)
    if operation.effect is EffectKind.READ:
        return
    if not operation.secret_bindings:
        raise ConnectorAdmissionError(
            "effectful operation must declare its secret binding"
        )
    bindings_are_invalid = len(set(operation.secret_bindings)) != len(
        operation.secret_bindings
    ) or any(not binding.strip() for binding in operation.secret_bindings)
    if bindings_are_invalid:
        raise ConnectorAdmissionError(
            "operation secret bindings must be non-empty and unique"
        )
    if not operation.redaction_paths:
        raise ConnectorAdmissionError(
            "effectful operation must declare redaction paths"
        )
    if not operation.reconciliation_strategy:
        raise ConnectorAdmissionError("effectful operation must declare reconciliation")


def _validate_resource_argument(operation: BusinessOperation) -> None:
    if operation.resource_argument is None:
        return
    properties = operation.request_schema["properties"]
    if not isinstance(properties, dict):  # defended by _validate_request_schema
        raise ConnectorAdmissionError("resource argument has no properties map")
    resource_schema = properties.get(operation.resource_argument)
    if not isinstance(resource_schema, dict) or resource_schema.get("type") != "string":
        raise ConnectorAdmissionError(
            "resource argument must name a declared string request property"
        )


def validate_connection_admission(
    *, connection: Connection, revision: ConnectorRevision
) -> None:
    """Prove a connection exposes only operations from its pinned revision."""

    validate_connector_revision(revision)
    if connection.connector_id != revision.connector_id:
        raise ConnectorAdmissionError("connection connector does not match revision")
    if connection.connector_revision != revision.revision_id:
        raise ConnectorAdmissionError("connection does not pin this revision")
    declared = {operation.operation_id for operation in revision.operations}
    exposed = set(connection.exposed_business_operations)
    if not exposed.issubset(declared):
        raise ConnectorAdmissionError("connection exposes an undeclared operation")
    if not set(revision.required_provider_scopes).issubset(
        connection.granted_provider_scopes
    ):
        raise ConnectorAdmissionError("connection is missing a required provider scope")


def validate_operation_request(
    *, revision: ConnectorRevision, operation_id: OperationId, request_body: bytes
) -> None:
    """Reject undeclared or transport-controlling top-level request fields."""

    operation = next(
        (item for item in revision.operations if item.operation_id == operation_id),
        None,
    )
    if operation is None:
        raise ConnectorAdmissionError("operation is absent from connector revision")
    try:
        payload = json.loads(request_body, object_pairs_hook=_unique_object)
    except (UnicodeDecodeError, json.JSONDecodeError) as error:
        raise ConnectorAdmissionError("operation request must be valid JSON") from error
    if not isinstance(payload, dict):
        raise ConnectorAdmissionError("operation request must be a JSON object")
    keys = set(payload)
    if keys & _CALLER_CONTROLLED_TRANSPORT_FIELDS:
        raise ConnectorAdmissionError(
            "operation request contains caller-controlled transport fields"
        )
    properties = operation.request_schema.get("properties")
    if not isinstance(properties, dict):
        raise ConnectorAdmissionError("admitted request schema has no properties map")
    if not keys.issubset(properties):
        raise ConnectorAdmissionError("operation request contains undeclared fields")


def _validate_origin(origin: str) -> None:
    parsed = urlsplit(origin)
    try:
        port = parsed.port
    except ValueError as error:
        raise ConnectorAdmissionError("upstream origin has an invalid port") from error
    if (
        parsed.scheme != "https"
        or not parsed.hostname
        or parsed.username is not None
        or parsed.password is not None
        or parsed.path not in {"", "/"}
        or parsed.query
        or parsed.fragment
        or port not in {None, 443}
    ):
        raise ConnectorAdmissionError("upstream origin must be an HTTPS origin only")
    hostname = parsed.hostname
    if hostname == "localhost" or hostname.endswith(".local"):
        raise ConnectorAdmissionError("upstream origin must not be local")
    try:
        address = ipaddress.ip_address(hostname)
    except ValueError:
        return
    if not address.is_global:
        raise ConnectorAdmissionError("upstream origin address must be global")


def _unique_object(pairs: list[tuple[str, object]]) -> dict[str, object]:
    result: dict[str, object] = {}
    for key, value in pairs:
        if key in result:
            raise ConnectorAdmissionError("operation request contains duplicate fields")
        result[key] = value
    return result


def _validate_path_template(path: str) -> None:
    if (
        not path.startswith("/")
        or path.startswith("//")
        or "://" in path
        or "*" in path
        or ".." in path
        or "?" in path
        or "#" in path
    ):
        raise ConnectorAdmissionError("operation path template is unconstrained")


def _validate_request_schema(schema: dict[str, object]) -> None:
    if (
        schema.get("type") != "object"
        or schema.get("additionalProperties") is not False
    ):
        raise ConnectorAdmissionError(
            "request schema must be a closed object with additionalProperties=false"
        )
    properties = schema.get("properties")
    if not isinstance(properties, dict):
        raise ConnectorAdmissionError("request schema must declare a properties map")
    if set(properties) & _CALLER_CONTROLLED_TRANSPORT_FIELDS:
        raise ConnectorAdmissionError(
            "request schema must not admit caller-controlled transport fields"
        )


__all__ = [
    "ConnectorAdmissionError",
    "validate_connection_admission",
    "validate_connector_revision",
    "validate_operation_request",
]

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"zeocore/src/zeo_core/connections/authorization.py","bytes":5142,"sha256":"1f2fb1f202b7aa9e1254797db0fd4e30d0ce41f08f31f2acd395fd398ebcd42e","encoding":"utf8"}
~~~~~~~~
"""Fail-closed mechanical verification of effect authorization bindings."""

from __future__ import annotations

from collections.abc import Container
from datetime import datetime
from typing import Protocol

from zeo_core.contracts.connections import (
    AuthorizationRefusalReason,
    AuthorizationVerdict,
    ConnectionId,
    ConnectorRevisionId,
    EffectAuthorization,
    OperationId,
    OrganizationId,
)


class AuthorizationNonceLookup(Protocol):
    """Organization-scoped replay lookup implemented by durable stores."""

    def has_authorization_nonce(
        self, *, organization_id: OrganizationId, nonce: str
    ) -> bool: ...


class AuthorizationSignatureVerifier(Protocol):
    """Cryptographically verify an authorization with configured trust roots."""

    def verify_signature(self, authorization: EffectAuthorization) -> bool: ...


class ExactAuthorizationVerifier:
    """Verify exact mechanical fields and delegated cryptographic trust."""

    def __init__(
        self,
        *,
        signature_verifier: AuthorizationSignatureVerifier,
        expected_audience: str,
        trusted_issuers: frozenset[str],
    ) -> None:
        if not expected_audience:
            raise ValueError("expected_audience must not be empty")
        if not trusted_issuers or any(not issuer for issuer in trusted_issuers):
            raise ValueError("trusted_issuers must contain non-empty issuers")
        self._signature_verifier = signature_verifier
        self._expected_audience = expected_audience
        self._trusted_issuers = trusted_issuers

    def verify(
        self,
        *,
        authorization: EffectAuthorization | None,
        organization_id: OrganizationId,
        connection_id: ConnectionId,
        connector_revision: ConnectorRevisionId,
        operation_id: str,
        request_digest: str,
        now: object,
        seen_nonces: object,
    ) -> AuthorizationVerdict:
        if not isinstance(now, datetime):
            raise TypeError("now must be a datetime")
        if authorization is None:
            return self._refused(now, AuthorizationRefusalReason.ABSENT)
        checks = (
            (
                authorization.organization_id == organization_id,
                AuthorizationRefusalReason.ORGANIZATION_MISMATCH,
            ),
            (
                authorization.connection_id == connection_id,
                AuthorizationRefusalReason.CONNECTION_MISMATCH,
            ),
            (
                authorization.connector_revision == connector_revision,
                AuthorizationRefusalReason.CONNECTOR_REVISION_MISMATCH,
            ),
            (
                authorization.operation_id == OperationId(value=operation_id),
                AuthorizationRefusalReason.OPERATION_MISMATCH,
            ),
            (
                authorization.argument_digest == request_digest,
                AuthorizationRefusalReason.REQUEST_DIGEST_MISMATCH,
            ),
            (
                authorization.audience == self._expected_audience,
                AuthorizationRefusalReason.AUDIENCE_MISMATCH,
            ),
            (
                authorization.issuer in self._trusted_issuers,
                AuthorizationRefusalReason.ISSUER_UNTRUSTED,
            ),
            (
                not authorization.is_expired(at=now),
                AuthorizationRefusalReason.EXPIRED,
            ),
        )
        for accepted, reason in checks:
            if not accepted:
                return self._refused(now, reason)
        if not self._signature_verifier.verify_signature(authorization):
            return self._refused(now, AuthorizationRefusalReason.SIGNATURE_UNVERIFIABLE)
        if self._nonce_seen(seen_nonces, organization_id, authorization.nonce):
            return self._refused(now, AuthorizationRefusalReason.REPLAYED)
        return AuthorizationVerdict(
            authorized=True,
            organization_id=organization_id,
            connection_id=connection_id,
            connector_revision=connector_revision,
            operation_id=authorization.operation_id,
            authorization_id=authorization.authorization_id,
            request_digest=request_digest,
            checked_at=now,
        )

    @staticmethod
    def _nonce_seen(
        seen_nonces: object, organization_id: OrganizationId, nonce: str
    ) -> bool:
        method = getattr(seen_nonces, "has_authorization_nonce", None)
        if callable(method):
            result = method(organization_id=organization_id, nonce=nonce)
            if not isinstance(result, bool):
                raise TypeError("nonce lookup must return bool")
            return result
        if isinstance(seen_nonces, Container):
            return nonce in seen_nonces
        raise TypeError("seen_nonces must be a nonce lookup or container")

    @staticmethod
    def _refused(
        now: datetime, reason: AuthorizationRefusalReason
    ) -> AuthorizationVerdict:
        return AuthorizationVerdict(
            authorized=False,
            checked_at=now,
            refusal_reason=reason,
        )

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"zeocore/src/zeo_core/connections/observations.py","bytes":16189,"sha256":"cb999f459de71185e518b9f73c3533a4279a4705459de3244553e157904b8fac","encoding":"utf8"}
~~~~~~~~
"""Durable, bounded orchestration for admitted read-only operations."""

from __future__ import annotations

import hashlib
import json
import threading
from collections.abc import Callable, Mapping, Sequence
from dataclasses import dataclass
from datetime import UTC, datetime, timedelta
from enum import StrEnum
from typing import Protocol

from pydantic import BaseModel, ConfigDict, JsonValue, model_validator

from zeo_core.connections.admission import (
    ConnectorAdmissionError,
    validate_connection_admission,
    validate_operation_request,
)
from zeo_core.connections.authorization import ExactAuthorizationVerifier
from zeo_core.contracts.common.enums import EffectKind
from zeo_core.contracts.connections import (
    AuthorizationRefusalReason,
    Connection,
    ConnectionId,
    ConnectionStatus,
    ConnectorRevision,
    ConnectorRevisionId,
    EffectAuthorization,
    NormalizedError,
    NormalizedErrorCode,
    ObservationArtifact,
    ObservationId,
    ObservationReceipt,
    ObservationRecord,
    ObservationState,
    ObservationStore,
    OperationId,
    OrganizationId,
)

_FORBIDDEN_RESULT_KEYS = frozenset(
    {
        "access_token",
        "authorization",
        "client_secret",
        "credential",
        "credentials",
        "password",
        "refresh_token",
        "secret",
        "token",
    }
)


class ObservationDisposition(StrEnum):
    """Facts a read adapter may report without mutation-style uncertainty."""

    CONFIRMED = "CONFIRMED"
    FAILED_SAFE = "FAILED_SAFE"


class ObservationDispatchResult(BaseModel):
    """One sanitized inline result or one bounded artifact reference."""

    model_config = ConfigDict(frozen=True, extra="forbid")

    disposition: ObservationDisposition
    inline_result: JsonValue | None = None
    artifact: ObservationArtifact | None = None
    normalized_error: NormalizedError | None = None

    @model_validator(mode="after")
    def _shape_matches_disposition(self) -> ObservationDispatchResult:
        representations = int(self.inline_result is not None) + int(
            self.artifact is not None
        )
        if self.disposition is ObservationDisposition.CONFIRMED:
            if representations != 1 or self.normalized_error is not None:
                raise ValueError(
                    "confirmed observation requires exactly one result representation"
                )
        elif representations or self.normalized_error is None:
            raise ValueError("failed-safe observation requires only normalized_error")
        if self.normalized_error is not None and self.normalized_error.provider_detail:
            raise ValueError("provider detail is forbidden at observation boundary")
        return self


@dataclass(frozen=True)
class ObservationDispatchRequest:
    """Trusted context and admitted caller body passed to a read adapter."""

    organization_id: OrganizationId
    connection: Connection
    connector_revision: ConnectorRevision
    operation_id: OperationId
    observation_id: ObservationId
    request_digest: str
    request_body: bytes


class ObservationDispatcher(Protocol):
    """Provider-specific read implementation called once after durable claim."""

    def observe(
        self, request: ObservationDispatchRequest
    ) -> ObservationDispatchResult: ...


@dataclass(frozen=True)
class ObservationExecutionResult:
    """Public outcome carrying no credential or raw provider response."""

    state: ObservationState | None
    observation_id: ObservationId | None
    receipt: ObservationReceipt | None = None
    refusal_reason: AuthorizationRefusalReason | None = None


class ObservationOrchestrator:
    """Validate, claim, dispatch once, bound, sanitize, and durably receipt a read."""

    def __init__(
        self,
        *,
        store: ObservationStore,
        verifier: ExactAuthorizationVerifier,
        clock: Callable[[], datetime] | None = None,
    ) -> None:
        self._store = store
        self._verifier = verifier
        self._clock = clock or (lambda: datetime.now(UTC))
        self._last_timestamp: datetime | None = None
        self._clock_lock = threading.Lock()

    def observe(
        self,
        *,
        organization_id: OrganizationId,
        connection_id: ConnectionId,
        connector_revision: ConnectorRevisionId,
        operation_id: OperationId,
        authorization: EffectAuthorization | None,
        observation_id: ObservationId,
        request_body: bytes,
        dispatcher: ObservationDispatcher,
    ) -> ObservationExecutionResult:
        """Perform at most one admitted read for one exact idempotency identity."""

        if authorization is None:
            return ObservationExecutionResult(
                state=None,
                observation_id=None,
                refusal_reason=AuthorizationRefusalReason.ABSENT,
            )
        request_digest = _digest(request_body)
        verdict = self._verifier.verify(
            authorization=authorization,
            organization_id=organization_id,
            connection_id=connection_id,
            connector_revision=connector_revision,
            operation_id=str(operation_id),
            request_digest=request_digest,
            now=self._now(),
            seen_nonces=self._store,
        )
        if not verdict.authorized:
            if verdict.refusal_reason is AuthorizationRefusalReason.REPLAYED:
                existing = self._store.get_observation_by_idempotency(
                    organization_id=organization_id,
                    connection_id=connection_id,
                    connector_revision=connector_revision,
                    operation_id=str(operation_id),
                    idempotency_key=authorization.idempotency_key,
                )
                if existing is not None and existing.request_digest == request_digest:
                    receipt = self._store.get_observation_receipt(
                        organization_id=organization_id,
                        observation_id=existing.observation_id,
                    )
                    return ObservationExecutionResult(
                        existing.state, existing.observation_id, receipt
                    )
            return ObservationExecutionResult(
                state=None,
                observation_id=None,
                refusal_reason=verdict.refusal_reason,
            )

        connection, revision = self._load_admitted_read(
            organization_id=organization_id,
            connection_id=connection_id,
            connector_revision=connector_revision,
            operation_id=operation_id,
            request_body=request_body,
        )
        created_at = self._now()
        observation = ObservationRecord(
            observation_id=observation_id,
            organization_id=organization_id,
            connection_id=connection_id,
            connector_revision=connector_revision,
            operation_id=operation_id,
            authorization_id=authorization.authorization_id,
            idempotency_key=authorization.idempotency_key,
            authorization_digest=_digest(authorization.model_dump_json().encode()),
            request_digest=request_digest,
            state=ObservationState.CLAIMED,
            created_at=created_at,
        )
        observation, claimed = self._store.claim_observation(
            organization_id=organization_id,
            nonce=authorization.nonce,
            nonce_recorded_at=created_at,
            observation=observation,
        )
        if not claimed:
            if observation.request_digest != request_digest:
                return ObservationExecutionResult(
                    state=None,
                    observation_id=None,
                    refusal_reason=AuthorizationRefusalReason.REQUEST_DIGEST_MISMATCH,
                )
            receipt = self._store.get_observation_receipt(
                organization_id=organization_id,
                observation_id=observation.observation_id,
            )
            return ObservationExecutionResult(
                observation.state, observation.observation_id, receipt
            )

        request = ObservationDispatchRequest(
            organization_id=organization_id,
            connection=connection,
            connector_revision=revision,
            operation_id=operation_id,
            observation_id=observation_id,
            request_digest=request_digest,
            request_body=request_body,
        )
        try:
            dispatch = dispatcher.observe(request)
            receipt = self._receipt_from_dispatch(
                observation=observation,
                dispatch=dispatch,
                response_limit=revision.response_size_limit_bytes,
            )
        except Exception:
            receipt = ObservationReceipt(
                observation_id=observation_id,
                organization_id=organization_id,
                connection_id=connection_id,
                final_state=ObservationState.FAILED_SAFE,
                request_digest=request_digest,
                normalized_error=NormalizedError(
                    code=NormalizedErrorCode.PROVIDER_UNAVAILABLE,
                    message="provider observation did not complete safely",
                ),
                recorded_at=self._now_after(created_at),
            )
        terminal = observation.model_copy(
            update={"state": receipt.final_state, "completed_at": receipt.recorded_at}
        )
        self._store.commit_observation(
            organization_id=organization_id,
            observation=terminal,
            receipt=receipt,
        )
        return ObservationExecutionResult(
            terminal.state, terminal.observation_id, receipt
        )

    def _load_admitted_read(
        self,
        *,
        organization_id: OrganizationId,
        connection_id: ConnectionId,
        connector_revision: ConnectorRevisionId,
        operation_id: OperationId,
        request_body: bytes,
    ) -> tuple[Connection, ConnectorRevision]:
        connection = self._store.get_connection(
            organization_id=organization_id, connection_id=connection_id
        )
        if connection is None or connection.status is not ConnectionStatus.ACTIVE:
            raise ObservationPreflightError("connection is not active")
        if connection.connector_revision != connector_revision:
            raise ObservationPreflightError("connection revision mismatch")
        revision = self._store.get_connector_revision(
            organization_id=organization_id, revision_id=connector_revision
        )
        if revision is None:
            raise ObservationPreflightError("connector revision is unavailable")
        if len(request_body) > revision.request_size_limit_bytes:
            raise ObservationPreflightError("request exceeds connector size limit")
        try:
            validate_connection_admission(connection=connection, revision=revision)
            validate_operation_request(
                revision=revision,
                operation_id=operation_id,
                request_body=request_body,
            )
        except ConnectorAdmissionError as error:
            raise ObservationPreflightError(
                "connector admission refused read"
            ) from error
        operation = next(
            (item for item in revision.operations if item.operation_id == operation_id),
            None,
        )
        if (
            operation is None
            or operation_id not in connection.exposed_business_operations
        ):
            raise ObservationPreflightError("read operation is not exposed")
        if operation.effect is not EffectKind.READ:
            raise ObservationPreflightError(
                "effectful operations require effect orchestration"
            )
        if operation.resource_argument is not None:
            payload = json.loads(request_body)
            resource = payload.get(operation.resource_argument)
            if not isinstance(resource, str) or resource not in set(
                connection.selected_business_resources
            ):
                raise ObservationPreflightError("business resource is not selected")
        return connection, revision

    def _receipt_from_dispatch(
        self,
        *,
        observation: ObservationRecord,
        dispatch: ObservationDispatchResult,
        response_limit: int,
    ) -> ObservationReceipt:
        recorded_at = self._now_after(observation.created_at)
        if dispatch.disposition is ObservationDisposition.FAILED_SAFE:
            return ObservationReceipt(
                observation_id=observation.observation_id,
                organization_id=observation.organization_id,
                connection_id=observation.connection_id,
                final_state=ObservationState.FAILED_SAFE,
                request_digest=observation.request_digest,
                normalized_error=dispatch.normalized_error,
                recorded_at=recorded_at,
            )
        if dispatch.inline_result is not None:
            if _has_forbidden_key(dispatch.inline_result):
                raise ValueError("observation result contains a secret-bearing field")
            encoded = _canonical_json(dispatch.inline_result)
            if len(encoded) > response_limit:
                raise ValueError("observation result exceeds connector size limit")
            digest = _digest(encoded)
        else:
            artifact = dispatch.artifact
            if artifact is None:  # model validator makes this unreachable
                raise RuntimeError("confirmed observation omitted its result")
            if artifact.size_bytes > response_limit:
                raise ValueError("observation artifact exceeds connector size limit")
            digest = artifact.content_sha256
        return ObservationReceipt(
            observation_id=observation.observation_id,
            organization_id=observation.organization_id,
            connection_id=observation.connection_id,
            final_state=ObservationState.CONFIRMED,
            request_digest=observation.request_digest,
            result_digest=digest,
            inline_result=dispatch.inline_result,
            artifact=dispatch.artifact,
            recorded_at=recorded_at,
        )

    def _now(self) -> datetime:
        return self._timestamp_after(None)

    def _now_after(self, previous: datetime) -> datetime:
        return self._timestamp_after(previous)

    def _timestamp_after(self, previous: datetime | None) -> datetime:
        with self._clock_lock:
            value = self._clock()
            if not isinstance(value, datetime) or value.tzinfo is None:
                raise TypeError("clock must return a timezone-aware datetime")
            floors = tuple(
                item for item in (self._last_timestamp, previous) if item is not None
            )
            if floors and value <= max(floors):
                value = max(floors) + timedelta(microseconds=1)
            self._last_timestamp = value
            return value


class ObservationPreflightError(Exception):
    """Fail-closed rejection before any read provider is called."""


def _digest(value: bytes) -> str:
    return f"sha256:{hashlib.sha256(value).hexdigest()}"


def _canonical_json(value: JsonValue) -> bytes:
    return json.dumps(value, sort_keys=True, separators=(",", ":")).encode()


def _has_forbidden_key(value: JsonValue) -> bool:
    if isinstance(value, Mapping):
        if any(str(key).lower() in _FORBIDDEN_RESULT_KEYS for key in value):
            return True
        return any(_has_forbidden_key(item) for item in value.values())
    if isinstance(value, Sequence) and not isinstance(value, (str, bytes)):
        return any(_has_forbidden_key(item) for item in value)
    return False


__all__ = [
    "ObservationDispatchRequest",
    "ObservationDispatchResult",
    "ObservationDispatcher",
    "ObservationDisposition",
    "ObservationExecutionResult",
    "ObservationOrchestrator",
    "ObservationPreflightError",
]

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"zeocore/src/zeo_core/connections/orchestration.py","bytes":25571,"sha256":"64ef1d8362f54d47038108356afecdcbd1f8ae92e4ebafba878dd0bb06bef821","encoding":"utf8"}
~~~~~~~~
"""Durable, fail-closed orchestration for authorized provider effects.

This module consumes the ZC0 connection contracts instead of inventing a
parallel state machine.  Its central safety property is ordering: the
DISPATCH_STARTED snapshot is committed before provider code can run.  Once
that marker exists, loss of the provider response is AMBIGUOUS and is routed
to reconciliation; it is never converted to failure and never blindly
redispatched.
"""

from __future__ import annotations

import hashlib
import threading
from collections.abc import Callable
from dataclasses import dataclass, field
from datetime import UTC, datetime, timedelta
from enum import StrEnum
from typing import Protocol

from pydantic import BaseModel, ConfigDict, Field, model_validator

from zeo_core.connections.admission import (
    ConnectorAdmissionError,
    validate_connection_admission,
    validate_operation_request,
)
from zeo_core.connections.authorization import ExactAuthorizationVerifier
from zeo_core.contracts.common.enums import EffectKind
from zeo_core.contracts.connections import (
    AuthorizationRefusalReason,
    BrokerExecutionStore,
    ConfirmationEvidence,
    Connection,
    ConnectionId,
    ConnectionStatus,
    ConnectorRevision,
    ConnectorRevisionId,
    EffectAuthorization,
    Execution,
    ExecutionId,
    ExecutionReceipt,
    ExecutionState,
    IdempotencyKey,
    NormalizedError,
    NormalizedErrorCode,
    OperationId,
    OrganizationId,
)


class DispatchDisposition(StrEnum):
    """Facts a provider adapter may establish about one dispatch."""

    CONFIRMED = "CONFIRMED"
    FAILED_SAFE = "FAILED_SAFE"


class ReconciliationDisposition(StrEnum):
    """Facts a reconciliation adapter may establish after ambiguity."""

    CONFIRMED = "CONFIRMED"
    FAILED_SAFE = "FAILED_SAFE"
    UNRESOLVED = "UNRESOLVED"


class EffectDispatchResult(BaseModel):
    """Sanitized provider result; it cannot carry a raw provider body."""

    model_config = ConfigDict(frozen=True, extra="forbid")

    disposition: DispatchDisposition
    confirmation_digest: str | None = Field(default=None, pattern=r"^[0-9a-f]{64}$")
    normalized_error: NormalizedError | None = None

    @model_validator(mode="after")
    def _shape_matches_disposition(self) -> EffectDispatchResult:
        if self.normalized_error is not None and self.normalized_error.provider_detail:
            raise ValueError(
                "provider_detail is forbidden at the orchestration boundary"
            )
        if self.disposition is DispatchDisposition.CONFIRMED:
            if self.confirmation_digest is None or self.normalized_error is not None:
                raise ValueError("confirmed dispatch requires only confirmation_digest")
        elif self.confirmation_digest is not None or self.normalized_error is None:
            raise ValueError("failed-safe dispatch requires only normalized_error")
        return self


class ReconciliationResult(BaseModel):
    """Sanitized result of inspecting an already-started provider effect."""

    model_config = ConfigDict(frozen=True, extra="forbid")

    disposition: ReconciliationDisposition
    evidence_digest: str = Field(..., pattern=r"^[0-9a-f]{64}$")
    confirmation_digest: str | None = Field(default=None, pattern=r"^[0-9a-f]{64}$")
    normalized_error: NormalizedError | None = None

    @model_validator(mode="after")
    def _shape_matches_disposition(self) -> ReconciliationResult:
        if self.normalized_error is not None and self.normalized_error.provider_detail:
            raise ValueError(
                "provider_detail is forbidden at the orchestration boundary"
            )
        if self.disposition is ReconciliationDisposition.CONFIRMED:
            if self.confirmation_digest is None or self.normalized_error is not None:
                raise ValueError(
                    "confirmed reconciliation requires confirmation_digest"
                )
        elif self.disposition is ReconciliationDisposition.FAILED_SAFE:
            if self.confirmation_digest is not None or self.normalized_error is None:
                raise ValueError("failed-safe reconciliation requires normalized_error")
        elif self.confirmation_digest is not None or self.normalized_error is not None:
            raise ValueError("unresolved reconciliation carries evidence_digest only")
        return self


@dataclass(frozen=True)
class EffectDispatchRequest:
    """Internal dispatch context.  Request bytes are deliberately repr-hidden."""

    organization_id: OrganizationId
    connection: Connection
    connector_revision: ConnectorRevision
    operation_id: OperationId
    execution_id: ExecutionId
    idempotency_key: IdempotencyKey
    request_digest: str
    request_body: bytes = field(repr=False)


class EffectDispatcher(Protocol):
    """One provider dispatch. Retry policy must remain outside this method."""

    def dispatch(self, request: EffectDispatchRequest) -> EffectDispatchResult: ...


class EffectReconciler(Protocol):
    """Inspect an ambiguous effect without issuing it again."""

    def reconcile(self, request: EffectDispatchRequest) -> ReconciliationResult: ...


@dataclass(frozen=True)
class EffectExecutionResult:
    """Secret-free orchestration result suitable for callers and logs."""

    state: ExecutionState
    execution_id: ExecutionId | None
    refusal_reason: AuthorizationRefusalReason | None = None


class EffectOrchestrator:
    """Execute one authorized effect through durable monotonic state."""

    def __init__(
        self,
        *,
        store: BrokerExecutionStore,
        verifier: ExactAuthorizationVerifier,
        clock: Callable[[], datetime] | None = None,
    ) -> None:
        self._store = store
        self._verifier = verifier
        self._clock = clock or (lambda: datetime.now(UTC))
        self._last_timestamp: datetime | None = None
        self._clock_lock = threading.Lock()

    def execute(
        self,
        *,
        organization_id: OrganizationId,
        connection_id: ConnectionId,
        connector_revision: ConnectorRevisionId,
        operation_id: OperationId,
        authorization: EffectAuthorization | None,
        execution_id: ExecutionId,
        request_body: bytes,
        dispatcher: EffectDispatcher,
        reconciler: EffectReconciler,
    ) -> EffectExecutionResult:
        """Perform at most one dispatch and reconcile any uncertain outcome."""

        if authorization is None:
            return EffectExecutionResult(
                state=ExecutionState.REFUSED,
                execution_id=None,
                refusal_reason=AuthorizationRefusalReason.ABSENT,
            )
        request_digest = _digest(request_body)
        verdict = self._verifier.verify(
            authorization=authorization,
            organization_id=organization_id,
            connection_id=connection_id,
            connector_revision=connector_revision,
            operation_id=str(operation_id),
            request_digest=request_digest,
            now=self._now(),
            seen_nonces=self._store,
        )
        if not verdict.authorized:
            return self._refused_or_replayed(
                organization_id=organization_id,
                authorization=authorization,
                execution_id=execution_id,
                request_digest=request_digest,
                reason=verdict.refusal_reason,
            )

        connection, revision = self._load_admitted_surface(
            organization_id=organization_id,
            connection_id=connection_id,
            connector_revision=connector_revision,
            operation_id=operation_id,
            request_body=request_body,
            request_size=len(request_body),
        )
        execution = self._new_execution(
            organization_id=organization_id,
            authorization=authorization,
            execution_id=execution_id,
            request_digest=request_digest,
        )
        execution, claimed = self._store.claim_execution(
            organization_id=organization_id,
            nonce=authorization.nonce,
            nonce_recorded_at=self._now(),
            execution=execution,
        )
        if not claimed:
            return EffectExecutionResult(execution.state, execution.execution_id)
        execution = self._advance(execution, ExecutionState.AUTHORIZATION_VERIFIED)
        execution = self._advance(execution, ExecutionState.PREPARED)
        execution = self._advance(execution, ExecutionState.DISPATCH_STARTED)
        dispatch_started_at = execution.updated_at
        request = EffectDispatchRequest(
            organization_id=organization_id,
            connection=connection,
            connector_revision=revision,
            operation_id=authorization.operation_id,
            execution_id=execution_id,
            idempotency_key=authorization.idempotency_key,
            request_digest=request_digest,
            request_body=request_body,
        )
        try:
            dispatch_result = dispatcher.dispatch(request)
        except Exception:
            return self._record_and_reconcile(
                organization_id=organization_id,
                execution=execution,
                dispatch_started_at=dispatch_started_at,
                request=request,
                reconciler=reconciler,
            )
        if dispatch_result.disposition is DispatchDisposition.CONFIRMED:
            if dispatch_result.confirmation_digest is None:  # model invariant
                raise RuntimeError("confirmed dispatch omitted its digest")
            self._commit_success(
                organization_id=organization_id,
                execution=execution,
                dispatch_started_at=dispatch_started_at,
                confirmation_digest=dispatch_result.confirmation_digest,
            )
            return EffectExecutionResult(ExecutionState.SUCCEEDED, execution_id)
        if dispatch_result.normalized_error is None:  # model invariant
            raise RuntimeError("failed-safe dispatch omitted its error")
        self._commit_failed_safe(
            organization_id=organization_id,
            execution=execution,
            dispatch_started_at=dispatch_started_at,
            normalized_error=dispatch_result.normalized_error,
        )
        return EffectExecutionResult(ExecutionState.FAILED_SAFE, execution_id)

    def _refused_or_replayed(
        self,
        *,
        organization_id: OrganizationId,
        authorization: EffectAuthorization,
        execution_id: ExecutionId,
        request_digest: str,
        reason: AuthorizationRefusalReason | None,
    ) -> EffectExecutionResult:
        if reason is None:  # structurally unreachable by AuthorizationVerdict
            raise RuntimeError("refused verdict omitted its reason")
        if reason is AuthorizationRefusalReason.REPLAYED:
            existing = self._store.get_execution_by_idempotency(
                organization_id=organization_id,
                connection_id=authorization.connection_id,
                connector_revision=authorization.connector_revision,
                operation_id=str(authorization.operation_id),
                idempotency_key=str(authorization.idempotency_key),
            )
            if existing is not None:
                return EffectExecutionResult(existing.state, existing.execution_id)
        return self._persist_refusal(
            organization_id=organization_id,
            authorization=authorization,
            execution_id=execution_id,
            request_digest=request_digest,
            reason=reason,
        )

    def _persist_refusal(
        self,
        *,
        organization_id: OrganizationId,
        authorization: EffectAuthorization,
        execution_id: ExecutionId,
        request_digest: str,
        reason: AuthorizationRefusalReason,
    ) -> EffectExecutionResult:
        execution = self._new_execution(
            organization_id=organization_id,
            authorization=authorization,
            execution_id=execution_id,
            request_digest=request_digest,
        )
        self._store.save_execution(organization_id=organization_id, execution=execution)
        completed_at = self._now_after(execution.updated_at)
        refused = execution.model_copy(
            update={
                "state": ExecutionState.REFUSED,
                "updated_at": completed_at,
                "completed_at": completed_at,
            }
        )
        receipt = ExecutionReceipt(
            execution_id=execution_id,
            organization_id=organization_id,
            connection_id=authorization.connection_id,
            final_state=ExecutionState.REFUSED,
            normalized_error=NormalizedError(
                code=NormalizedErrorCode.REQUEST_REFUSED,
                message=f"authorization refused: {reason.value}",
            ),
            recorded_at=refused.completed_at,
        )
        self._store.commit_outcome(
            organization_id=organization_id, execution=refused, receipt=receipt
        )
        return EffectExecutionResult(ExecutionState.REFUSED, execution_id, reason)

    def _load_admitted_surface(
        self,
        *,
        organization_id: OrganizationId,
        connection_id: ConnectionId,
        connector_revision: ConnectorRevisionId,
        operation_id: OperationId,
        request_body: bytes,
        request_size: int,
    ) -> tuple[Connection, ConnectorRevision]:
        connection = self._store.get_connection(
            organization_id=organization_id,
            connection_id=connection_id,
        )
        if connection is None or connection.status is not ConnectionStatus.ACTIVE:
            raise EffectPreflightError("connection is not active in organization")
        if connection.connector_revision != connector_revision:
            raise EffectPreflightError(
                "connection revision does not match authorization"
            )
        revision = self._store.get_connector_revision(
            organization_id=organization_id,
            revision_id=connector_revision,
        )
        if revision is None:
            raise EffectPreflightError("connector revision is unavailable")
        if request_size > revision.request_size_limit_bytes:
            raise EffectPreflightError("request exceeds connector revision size limit")
        try:
            validate_connection_admission(connection=connection, revision=revision)
            validate_operation_request(
                revision=revision,
                operation_id=operation_id,
                request_body=request_body,
            )
        except ConnectorAdmissionError as error:
            raise EffectPreflightError(
                "connector admission refused execution"
            ) from error
        operation = next(
            (item for item in revision.operations if item.operation_id == operation_id),
            None,
        )
        if (
            operation is None
            or operation_id not in connection.exposed_business_operations
        ):
            raise EffectPreflightError("business operation is not exposed")
        if operation.effect is EffectKind.READ:
            raise EffectPreflightError(
                "read-only operations do not use effect orchestration"
            )
        return connection, revision

    def _new_execution(
        self,
        *,
        organization_id: OrganizationId,
        authorization: EffectAuthorization,
        execution_id: ExecutionId,
        request_digest: str,
    ) -> Execution:
        created_at = self._now()
        return Execution(
            execution_id=execution_id,
            organization_id=organization_id,
            connection_id=authorization.connection_id,
            connector_revision=authorization.connector_revision,
            operation_id=authorization.operation_id,
            authorization_id=authorization.authorization_id,
            idempotency_key=authorization.idempotency_key,
            authorization_digest=_digest(authorization.model_dump_json().encode()),
            request_digest=request_digest,
            state=ExecutionState.CREATED,
            created_at=created_at,
            updated_at=created_at,
        )

    def _advance(self, execution: Execution, state: ExecutionState) -> Execution:
        advanced = execution.model_copy(
            update={"state": state, "updated_at": self._now_after(execution.updated_at)}
        )
        self._store.save_execution(
            organization_id=execution.organization_id, execution=advanced
        )
        return advanced

    def _record_and_reconcile(
        self,
        *,
        organization_id: OrganizationId,
        execution: Execution,
        dispatch_started_at: datetime,
        request: EffectDispatchRequest,
        reconciler: EffectReconciler,
    ) -> EffectExecutionResult:
        ambiguous_at = self._now_after(execution.updated_at)
        ambiguous = execution.model_copy(
            update={"state": ExecutionState.AMBIGUOUS, "updated_at": ambiguous_at}
        )
        ambiguity_error = NormalizedError(
            code=NormalizedErrorCode.RESULT_AMBIGUOUS,
            message="provider dispatch started but positive outcome is unknown",
        )
        ambiguous_receipt = ExecutionReceipt(
            execution_id=execution.execution_id,
            organization_id=organization_id,
            connection_id=execution.connection_id,
            final_state=ExecutionState.AMBIGUOUS,
            normalized_error=ambiguity_error,
            recorded_at=ambiguous_at,
            dispatch_started_at=dispatch_started_at,
        )
        self._store.commit_outcome(
            organization_id=organization_id,
            execution=ambiguous,
            receipt=ambiguous_receipt,
        )
        try:
            reconciliation = reconciler.reconcile(request)
        except Exception:
            reconciliation = None
        if reconciliation is None:
            self._append_unresolved(
                organization_id=organization_id,
                execution=ambiguous,
                dispatch_started_at=dispatch_started_at,
                evidence_digest=hashlib.sha256(
                    b"reconciliation-unavailable"
                ).hexdigest(),
            )
            return EffectExecutionResult(
                ExecutionState.AMBIGUOUS, execution.execution_id
            )
        if reconciliation.disposition is ReconciliationDisposition.CONFIRMED:
            if reconciliation.confirmation_digest is None:  # model invariant
                raise RuntimeError("confirmed reconciliation omitted its digest")
            self._commit_success(
                organization_id=organization_id,
                execution=ambiguous,
                dispatch_started_at=dispatch_started_at,
                confirmation_digest=reconciliation.confirmation_digest,
                reconciliation_digest=reconciliation.evidence_digest,
                ambiguous_recorded_at=ambiguous_at,
            )
            return EffectExecutionResult(
                ExecutionState.SUCCEEDED, execution.execution_id
            )
        if reconciliation.disposition is ReconciliationDisposition.FAILED_SAFE:
            if reconciliation.normalized_error is None:  # model invariant
                raise RuntimeError("failed-safe reconciliation omitted its error")
            self._commit_failed_safe(
                organization_id=organization_id,
                execution=ambiguous,
                dispatch_started_at=dispatch_started_at,
                normalized_error=reconciliation.normalized_error,
                reconciliation_digest=reconciliation.evidence_digest,
                ambiguous_recorded_at=ambiguous_at,
            )
            return EffectExecutionResult(
                ExecutionState.FAILED_SAFE, execution.execution_id
            )
        self._append_unresolved(
            organization_id=organization_id,
            execution=ambiguous,
            dispatch_started_at=dispatch_started_at,
            evidence_digest=reconciliation.evidence_digest,
        )
        return EffectExecutionResult(ExecutionState.AMBIGUOUS, execution.execution_id)

    def _commit_success(
        self,
        *,
        organization_id: OrganizationId,
        execution: Execution,
        dispatch_started_at: datetime,
        confirmation_digest: str,
        reconciliation_digest: str | None = None,
        ambiguous_recorded_at: datetime | None = None,
    ) -> None:
        completed_at = self._now_after(execution.updated_at)
        succeeded = execution.model_copy(
            update={
                "state": ExecutionState.SUCCEEDED,
                "updated_at": completed_at,
                "completed_at": completed_at,
            }
        )
        evidence: ConfirmationEvidence = self._store.new_confirmation_evidence(
            organization_id=organization_id,
            execution_id=execution.execution_id,
            observed_at=completed_at,
            confirmation_digest=confirmation_digest,
        )
        receipt = ExecutionReceipt(
            execution_id=execution.execution_id,
            organization_id=organization_id,
            connection_id=execution.connection_id,
            final_state=ExecutionState.SUCCEEDED,
            recorded_at=completed_at,
            dispatch_started_at=dispatch_started_at,
            resolved_at=completed_at if ambiguous_recorded_at is not None else None,
            confirmation_evidence_ref=evidence.evidence_ref,
            reconciliation_evidence=reconciliation_digest,
            resolves_ambiguous_recorded_at=ambiguous_recorded_at,
        )
        self._store.commit_outcome(
            organization_id=organization_id,
            execution=succeeded,
            receipt=receipt,
            evidence=evidence,
        )

    def _commit_failed_safe(
        self,
        *,
        organization_id: OrganizationId,
        execution: Execution,
        dispatch_started_at: datetime,
        normalized_error: NormalizedError,
        reconciliation_digest: str | None = None,
        ambiguous_recorded_at: datetime | None = None,
    ) -> None:
        completed_at = self._now_after(execution.updated_at)
        failed = execution.model_copy(
            update={
                "state": ExecutionState.FAILED_SAFE,
                "updated_at": completed_at,
                "completed_at": completed_at,
            }
        )
        receipt = ExecutionReceipt(
            execution_id=execution.execution_id,
            organization_id=organization_id,
            connection_id=execution.connection_id,
            final_state=ExecutionState.FAILED_SAFE,
            normalized_error=normalized_error,
            recorded_at=completed_at,
            dispatch_started_at=dispatch_started_at,
            resolved_at=completed_at if ambiguous_recorded_at is not None else None,
            reconciliation_evidence=reconciliation_digest,
            resolves_ambiguous_recorded_at=ambiguous_recorded_at,
        )
        self._store.commit_outcome(
            organization_id=organization_id, execution=failed, receipt=receipt
        )

    def _append_unresolved(
        self,
        *,
        organization_id: OrganizationId,
        execution: Execution,
        dispatch_started_at: datetime,
        evidence_digest: str,
    ) -> None:
        recorded_at = self._now_after(execution.updated_at)
        receipt = ExecutionReceipt(
            execution_id=execution.execution_id,
            organization_id=organization_id,
            connection_id=execution.connection_id,
            final_state=ExecutionState.AMBIGUOUS,
            normalized_error=NormalizedError(
                code=NormalizedErrorCode.RESULT_AMBIGUOUS,
                message="reconciliation did not establish the provider effect",
            ),
            recorded_at=recorded_at,
            dispatch_started_at=dispatch_started_at,
            reconciliation_attempt_evidence=evidence_digest,
        )
        self._store.save_receipt(organization_id=organization_id, receipt=receipt)

    def _now(self) -> datetime:
        return self._timestamp_after(None)

    def _now_after(self, previous: datetime) -> datetime:
        return self._timestamp_after(previous)

    def _timestamp_after(self, previous: datetime | None) -> datetime:
        with self._clock_lock:
            value = self._clock()
            if not isinstance(value, datetime) or value.tzinfo is None:
                raise TypeError("clock must return a timezone-aware datetime")
            floors = tuple(
                item for item in (self._last_timestamp, previous) if item is not None
            )
            if floors and value <= max(floors):
                value = max(floors) + timedelta(microseconds=1)
            self._last_timestamp = value
            return value


class EffectPreflightError(Exception):
    """Fail-closed pre-dispatch connector or connection rejection."""


def _digest(value: bytes) -> str:
    return f"sha256:{hashlib.sha256(value).hexdigest()}"


__all__ = [
    "DispatchDisposition",
    "EffectDispatchRequest",
    "EffectDispatchResult",
    "EffectDispatcher",
    "EffectExecutionResult",
    "EffectOrchestrator",
    "EffectPreflightError",
    "EffectReconciler",
    "ReconciliationDisposition",
    "ReconciliationResult",
]

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"zeocore/tests/test_integrations/test_gemini_images.py","bytes":11639,"sha256":"31ea3733b6072e1c19573cc58aca3b8e8ca48e402303088824b8b609aad13da8","encoding":"utf8"}
~~~~~~~~
"""Real broker/custody/artifact flow against an offline provider boundary."""

from __future__ import annotations

import base64
import hashlib
import json
from datetime import UTC, datetime, timedelta
from pathlib import Path

import httpx
import pytest
from pydantic import ValidationError

from tests.connections.adapters.fake_subprocess_runner import FakeSubprocessRunner
from tests.connections.test_effect_orchestration import AcceptingSignatureVerifier
from zeo_core.connections import (
    EffectExecutionResult,
    EffectOrchestrator,
    ExactAuthorizationVerifier,
    KeychainSecretStore,
    SQLiteConnectionStore,
)
from zeo_core.contracts.connections import (
    AuthorizationId,
    Connection,
    ConnectionId,
    ConnectionStatus,
    EffectAuthorization,
    ExecutionId,
    ExecutionState,
    IdempotencyKey,
    OrganizationId,
)
from zeo_core.integrations.gemini import (
    OPERATION_ID,
    REVISION_ID,
    ImageArtifactStore,
    ImageGenerationRequest,
    ImageGenerationService,
    image_generation_revision,
)
from zeo_core.integrations.gemini.models import digest_bytes
from zeo_core.integrations.gemini.transport import (
    API_PATH,
    ORIGIN,
    GeminiImageTransport,
)

# Real one-pixel PNG, fixed independently of the implementation under test.
PNG = base64.b64decode(
    "iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mP8/x8A"
    "AwMCAO+/l9sAAAAASUVORK5CYII="
)
NOW = datetime(2026, 9, 8, 12, tzinfo=UTC)
ORG = OrganizationId(value="org-image-test")
CONNECTION = ConnectionId(value="connection-image-test")
EXECUTION = ExecutionId(value="execution-image-test")


class Harness:
    """Synthetic authorization verifier is confined to tests, never live use."""

    def __init__(self, root: Path, mode: str = "complete") -> None:
        self.root = root
        self.mode = mode
        self.calls: list[str] = []
        self.store = SQLiteConnectionStore(path=root / "broker.sqlite3")
        self.artifacts = ImageArtifactStore(root / "artifacts")
        self.reference = self.artifacts.put_image(ORG, "ducktyper", PNG, "image/png")
        self.request = ImageGenerationRequest(
            project_id="ducktyper",
            prompt="Keep the canonical design.",
            references=(self.reference,),
        )
        self.runner = FakeSubprocessRunner()
        secrets = KeychainSecretStore(service_prefix="image-test", runner=self.runner)
        handle = secrets.put(organization_id=ORG, material="synthetic-image-secret")
        revision = image_generation_revision()
        connection = Connection(
            organization_id=ORG,
            connection_id=CONNECTION,
            connector_id=revision.connector_id,
            connector_revision=REVISION_ID,
            provider_application_profile="offline-test",
            verified_external_identity="synthetic-test-project",
            exposed_business_operations=(OPERATION_ID,),
            selected_business_resources=("ducktyper",),
            secret_handle=handle,
            status=ConnectionStatus.ACTIVE,
            created_at=NOW,
        )
        self.store.save_connector_revision(organization_id=ORG, revision=revision)
        self.store.save_connection(organization_id=ORG, connection=connection)
        self.authorization = EffectAuthorization(
            authorization_id=AuthorizationId(value="auth-image-test"),
            organization_id=ORG,
            seat_id="principal",
            runtime_binding_id="test-runtime",
            packet_id="test-packet",
            attempt_id="test-attempt",
            connection_id=CONNECTION,
            connector_revision=REVISION_ID,
            operation_id=OPERATION_ID,
            argument_digest=digest_bytes(self.request.model_dump_json().encode()),
            idempotency_key=IdempotencyKey(value="test-image-idempotency"),
            issued_at=NOW - timedelta(minutes=1),
            expires_at=NOW + timedelta(minutes=5),
            nonce="test-image-nonce",
            audience="zeocore",
            issuer="test-only",
            signature="synthetic-not-a-live-authorization",
        )
        self.service = ImageGenerationService(
            orchestrator=EffectOrchestrator(
                store=self.store,
                verifier=ExactAuthorizationVerifier(
                    signature_verifier=AcceptingSignatureVerifier(),
                    expected_audience="zeocore",
                    trusted_issuers=frozenset({"test-only"}),
                ),
                clock=lambda: NOW,
            ),
            secrets=secrets,
            artifacts=self.artifacts,
            provider_factory=lambda material: GeminiImageTransport(
                material, transport=httpx.MockTransport(self.provider)
            ),
        )

    def provider(self, request: httpx.Request) -> httpx.Response:
        self.calls.append(request.method)
        assert request.headers["x-goog-api-key"] == "synthetic-image-secret"
        assert str(request.url).startswith(ORIGIN + API_PATH)
        execution = self.store.get_execution(
            organization_id=ORG, execution_id=EXECUTION
        )
        assert execution is not None
        if request.method == "POST":
            assert execution.state is ExecutionState.DISPATCH_STARTED
            assert request.headers["content-type"] == "application/json"
            payload = json.loads(request.content)
            assert payload["store"] is True
            assert base64.b64decode(payload["input"][1]["data"]) == PNG
            assert "project_id" not in payload
        else:
            assert str(request.url) == ORIGIN + API_PATH + "/interaction_1"
        if self.mode == "lost":
            raise httpx.ReadTimeout("synthetic-image-secret in forbidden error")
        if self.mode in {"401", "302"}:
            return httpx.Response(int(self.mode), text="synthetic-image-secret")
        if self.mode in {"recover", "failed"} and request.method == "POST":
            return httpx.Response(
                200, json={"id": "interaction_1", "status": "in_progress"}
            )
        if self.mode == "failed":
            return httpx.Response(200, json={"id": "interaction_1", "status": "failed"})
        content = {
            "type": "image",
            "mime_type": "image/png",
            "data": base64.b64encode(PNG).decode(),
        }
        return httpx.Response(
            200,
            json={
                "id": "interaction_1",
                "status": "completed",
                "steps": [{"type": "user_input", "content": [content]}]
                + (
                    []
                    if self.mode == "echo"
                    else [{"type": "model_output", "content": [content]}]
                ),
            },
        )

    def run(self, *, authorized: bool = True) -> EffectExecutionResult:
        return self.service.generate(
            organization_id=ORG,
            connection_id=CONNECTION,
            execution_id=EXECUTION,
            authorization=self.authorization if authorized else None,
            request=self.request,
        )


def test_authorized_flow_persists_actual_bytes_and_replays_without_post(
    tmp_path: Path,
) -> None:
    h = Harness(tmp_path)
    assert h.run().state is ExecutionState.SUCCEEDED
    assert h.run().state is ExecutionState.SUCCEEDED
    assert h.calls == ["POST"]
    receipt = h.artifacts.receipt(ORG, str(EXECUTION))
    assert receipt is not None and receipt.qualification == "UNREVIEWED"
    assert receipt.request_digest == h.authorization.argument_digest
    assert h.artifacts.read_image(ORG, "ducktyper", receipt.images[0]) == PNG
    assert "synthetic-image-secret" not in receipt.model_dump_json()
    assert "synthetic-image-secret" not in repr(h.runner.calls)


@pytest.mark.parametrize("mode", ["lost", "302", "echo"])
def test_ambiguous_response_never_reposts(tmp_path: Path, mode: str) -> None:
    h = Harness(tmp_path, mode)
    assert h.run().state is ExecutionState.AMBIGUOUS
    assert h.run().state is ExecutionState.AMBIGUOUS
    assert h.calls.count("POST") == 1
    assert h.artifacts.receipt(ORG, str(EXECUTION)) is None


@pytest.mark.parametrize(
    "mode, expected",
    [("recover", ExecutionState.SUCCEEDED), ("failed", ExecutionState.FAILED_SAFE)],
)
def test_known_interaction_recovers_by_get(
    tmp_path: Path, mode: str, expected: ExecutionState
) -> None:
    h = Harness(tmp_path, mode)
    assert h.run().state is expected
    assert h.calls == ["POST", "GET"]


def test_auth_missing_or_changed_prompt_never_resolves_credentials(
    tmp_path: Path,
) -> None:
    h = Harness(tmp_path)
    calls = len(h.runner.calls)
    assert h.run(authorized=False).state is ExecutionState.REFUSED
    h.request = h.request.model_copy(update={"prompt": "Different billable intent"})
    assert h.run().state is ExecutionState.REFUSED
    assert len(h.runner.calls) == calls
    assert not h.calls


def test_project_scope_and_missing_reference_refuse_before_post(tmp_path: Path) -> None:
    h = Harness(tmp_path)
    h.request = h.request.model_copy(update={"project_id": "another-project"})
    h.authorization = h.authorization.model_copy(
        update={"argument_digest": digest_bytes(h.request.model_dump_json().encode())}
    )
    assert h.run().state is ExecutionState.FAILED_SAFE
    assert not h.calls


def test_explicit_auth_rejection_is_sanitized_and_not_retried(tmp_path: Path) -> None:
    h = Harness(tmp_path, "401")
    assert h.run().state is ExecutionState.FAILED_SAFE
    assert h.calls == ["POST"]
    execution = h.store.get_execution(organization_id=ORG, execution_id=EXECUTION)
    assert execution is not None
    assert "synthetic-image-secret" not in execution.model_dump_json()


def test_store_refuses_cross_scope_symlinks_and_tampering(tmp_path: Path) -> None:
    store = ImageArtifactStore(tmp_path / "images")
    reference = store.put_image(ORG, "ducktyper", PNG, "image/png")
    with pytest.raises(FileNotFoundError):
        store.read_image(OrganizationId(value="other-org"), "ducktyper", reference)
    with pytest.raises(FileNotFoundError):
        store.read_image(ORG, "other-project", reference)
    org_path = store.root / hashlib.sha256(str(ORG).encode()).hexdigest()
    other_path = store.root / hashlib.sha256(b"other-org").hexdigest()
    other_path.symlink_to(org_path, target_is_directory=True)
    with pytest.raises(ValueError, match="path escapes"):
        store.read_image(OrganizationId(value="other-org"), "ducktyper", reference)
    file = next(org_path.rglob(reference.digest[7:]))
    file.write_bytes(b"x" * len(PNG))
    with pytest.raises(ValueError, match="digest changed"):
        store.read_image(ORG, "ducktyper", reference)


def test_closed_request_and_duplicate_reference_refused(tmp_path: Path) -> None:
    h = Harness(tmp_path)
    value = h.request.model_dump()
    with pytest.raises(ValidationError):
        ImageGenerationRequest.model_validate({**value, "url": "https://example.com"})
    with pytest.raises(ValidationError):
        ImageGenerationRequest.model_validate(
            {**value, "references": [h.reference, h.reference]}
        )


def test_transport_error_context_contains_no_provider_secret() -> None:
    def fail(_request: httpx.Request) -> httpx.Response:
        raise RuntimeError("secret-from-transport")

    provider = GeminiImageTransport("synthetic", transport=httpx.MockTransport(fail))
    with pytest.raises(RuntimeError) as error:
        provider.get("interaction_1")
    assert error.value.__context__ is None
    assert "secret-from-transport" not in str(error.value)

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"zeocore/docs/integrations/gemini-images.md","bytes":5638,"sha256":"9b498d96d97e44cb3960fc5d677bd1fa1c9cc891eea5539ffcb88b544322f1ce","encoding":"utf8"}
~~~~~~~~
# Reference image commissioning

Created and reviewed 2026-09-08. Doctrine Rev 17 with the active operator delegation.

`zeo_core.integrations.gemini.ImageGenerationService` executes one reference-image
request through the admitted connection, exact authorization verifier, durable
effect broker, and Keychain custody callback. The provider is Gemini's
`gemini-3.1-flash-image` model, also called Nano Banana 2. No UI or ComfyUI process
is involved. Returned images are candidates with `UNREVIEWED` qualification.

## Host wiring

The Runtime host supplies an `EffectOrchestrator` configured with its durable
`BrokerExecutionStore`, trusted signature verifier, issuer set and audience.
It enrolls `image_generation_revision()` and an active connection in that store.
Connection enrollment must select the allowed project IDs, expose
`gemini.generate_reference_image`, and bind an organization-scoped Keychain
secret handle. The API key alone does not attest a Google project identity:
`operator-attested-google-project` denotes a host admission obligation. This
adapter does not automatically enroll a connection, invent identity evidence,
mint authorization, or provide a default accepting signature verifier.

Construct `ImageArtifactStore` with the host's private artifact directory. Add
canonical PNG/JPEG/WebP reference bytes using `put_image(organization_id,
project_id, bytes, mime_type)`. Construct `ImageGenerationRequest` with those
returned artifact descriptors and the complete prompt. The Runtime authority
signs the SHA256 digest of exactly `request.model_dump_json().encode()` along
with the connection, revision, operation and execution bindings required by the
broker. Requests contain no credentials, network URLs or filesystem paths.

Construct `ImageGenerationService(orchestrator=broker, secrets=keychain,
artifacts=artifacts)` and invoke `generate(organization_id=..., connection_id=...,
execution_id=..., authorization=..., request=request)`. This invokes the actual
broker and custody path; it does not call a provider directly from authored IR.
The operation ID and revision ID are fixed by the service. Obtain successful
output with `artifacts.receipt(organization_id, str(execution_id))` and
`artifacts.read_image(...)`. Receipts bind request, execution, project, provider
interaction and actual output image digests. They are separate from the broker's
authorization/execution receipts and from artistic qualification.

The low-level dispatcher and transport are adapter implementation surfaces;
production hosts must use the service. Artifact roots are trusted host
configuration with exclusive write custody; paths reject descendant symlinks,
including symlinks into another project inside the same root. This is not a
filesystem sandbox against a privileged process concurrently replacing the root.

## Failure behavior

The broker commits `DISPATCH_STARTED` before the one provider POST. A completed
interaction ID is persisted before generated image materialization. An uncertain
response is reconciled by checking the immutable local receipt or GETting the
already recorded interaction ID. No reconciliation issues another POST. A lost
response without a durable provider ID remains `AMBIGUOUS`; an operator must
investigate the original attempt before authorizing any distinct generation.
The connector makes no claim of provider-native idempotency or exactly-once
billing. A terminal unsuccessful interaction does not prove a zero charge.

Only `steps` entries with `type: model_output` contribute output images. Echoed
input references, empty output, wrong MIME types, invalid base64, unexpected
shapes and non-image transport never become successful generation receipts.
Provider response text and exceptions are sanitized at the transport/custody
boundary. Redirects are not followed; clients disable environment proxy routing
and automatic retries. Explicit rejection statuses terminate the attempt.

The closed contract permits one to six distinct references, at most 24 MiB each
and 32 MiB combined, one to four output images, PNG or JPEG output, selected
aspect ratios and 1K/2K output. The broker request envelope is 32 KiB; inline
provider response transport is capped at 48 MiB. Images must pass a transport
signature check and are hashed, but full image decoding, registration, masks,
identity checks and paint review belong to the downstream cast-art pipeline.
Stored provider interactions follow Google's retention rules, not local store
retention. Raw prompts and source images are sent to the configured Google API.

## Verification and live configuration

`tests/test_integrations/test_gemini_images.py` runs the real SQLite broker,
Keychain custody implementation and immutable artifact store against an offline
HTTP provider. It checks marker-before-POST, recovery without a second POST,
refusal before custody, project isolation, symlinks, tampering, secret sanitizing
and input-echo rejection. Its synthetic signature verifier and fake Keychain are
test fixtures only. These checks do not attest a live Runtime installation or
artistic quality. Full repository gate: `make verify`.

API contract checked against Google's [Interactions reference](https://ai.google.dev/api/interactions-api)
and [image generation documentation](https://ai.google.dev/gemini-api/docs/image-generation)
on 2026-09-08. Generation uses stored, synchronous interactions; no support for
background image generation is assumed. The revision's `models.get` health
probe is a host connection-admission probe, not an automatic billed generation
or a claim that this service performed live health verification.

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"images/faces.jpg","bytes":135196,"sha256":"f1f998760f406ffad8bb759482b94ec613d4bc88fc1967dbe9ecdc1b65c528b9","encoding":"base64"}
~~~~~~~~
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
~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"images/joints.jpg","bytes":121035,"sha256":"42b81c7a67ce0929e9cab58aaeab53ee8925717f6109af7949906c0822935b9b","encoding":"base64"}
~~~~~~~~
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
~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"images/provenance.json","bytes":5799,"sha256":"d225e5fca7a04f031bddc3431005cf166f439986fe66fd2e0ff3486e8656f20e","encoding":"utf8"}
~~~~~~~~
{
  "method": "Fixed diagnostic crops, contain-resize, gray alpha flatten, JPEG quality78 4:4:4. Derivatives are not native paint qualification evidence.",
  "faceFrames": {
    "mator": 2,
    "profrod": 2,
    "quackster": 2
  },
  "faceRows": [
    "mator",
    "profrod",
    "quackster"
  ],
  "faceColumns": [
    "original whole-character wide-mouth source",
    "assembled wide-mouth frame"
  ],
  "jointRows": [
    "mator",
    "profrod",
    "quackster"
  ],
  "jointColumns": [
    "A prior extraction",
    "B corrected ownership and concealed overlap candidate",
    "C explicit visible-edge candidate"
  ],
  "jointFrame": 9,
  "sources": [
    {
      "file": "cast-facial-recon-v1/mator-mouth-wide.png",
      "sha256": "616f6c19f833311babb15f59e0b6fcd4e27be66543de6fec985a73476e1c5c1e",
      "crop": {
        "left": 360,
        "top": 140,
        "width": 370,
        "height": 250
      },
      "width": 320,
      "height": 260
    },
    {
      "file": "cast-speech-demo-v1/mator/frames/000002.png",
      "sha256": "c1cb2ef9f6dd43d00378c5c2bd43300e11a838f13a7cd685e180f683873b52b2",
      "crop": {
        "left": 360,
        "top": 140,
        "width": 370,
        "height": 250
      },
      "width": 320,
      "height": 260
    },
    {
      "file": "cast-facial-recon-v1/profrod-mouth-wide.png",
      "sha256": "02811f1e56ce17dd9f1d0fc2f7a64f98b922954bd2f24e6b01eb980ad60cbf62",
      "crop": {
        "left": 380,
        "top": 270,
        "width": 320,
        "height": 270
      },
      "width": 320,
      "height": 260
    },
    {
      "file": "cast-speech-demo-v1/profrod/frames/000002.png",
      "sha256": "4e709b5ea776927c1f62c46ebf49881261445114077287f00a8f3fe317f4f98d",
      "crop": {
        "left": 380,
        "top": 270,
        "width": 320,
        "height": 270
      },
      "width": 320,
      "height": 260
    },
    {
      "file": "cast-facial-recon-v1/quackster-mouth-wide.png",
      "sha256": "629ca5f1938b9d46938e6bdbaea524fa4f1d9dc0716524e23509768f5b8ae7a0",
      "crop": {
        "left": 290,
        "top": 220,
        "width": 340,
        "height": 280
      },
      "width": 320,
      "height": 260
    },
    {
      "file": "cast-speech-demo-v1/quackster/frames/000002.png",
      "sha256": "cebd6d3c840bb1d8ed3dfd6f709b8d75fa1810242284e68dce92c2d140feca57",
      "crop": {
        "left": 290,
        "top": 220,
        "width": 340,
        "height": 280
      },
      "width": 320,
      "height": 260
    },
    {
      "file": "paper-construction-comparison-v2/mator/A/build/frames/000009.png",
      "sha256": "d62350d4d93d3e11861d02e9af158caef78323e503681b9c6f04b0109f905826",
      "crop": {
        "left": 0,
        "top": 570,
        "width": 470,
        "height": 454
      },
      "width": 256,
      "height": 256
    },
    {
      "file": "paper-construction-comparison-v2/mator/B/build/frames/000009.png",
      "sha256": "952b37b487df617f74921a7a5ba4facb9ee20ea21085f3b54ea59493bbe174c5",
      "crop": {
        "left": 0,
        "top": 570,
        "width": 470,
        "height": 454
      },
      "width": 256,
      "height": 256
    },
    {
      "file": "paper-construction-comparison-v2/mator/C/build/frames/000009.png",
      "sha256": "165f8daba9d7be2679f8356f3a840cfe8c9b74573a46a55f9a9c93cbb6620bf9",
      "crop": {
        "left": 0,
        "top": 570,
        "width": 470,
        "height": 454
      },
      "width": 256,
      "height": 256
    },
    {
      "file": "paper-construction-comparison-v2/profrod/A/build/frames/000009.png",
      "sha256": "8b3eb53bc90df31adea11387a7fd5d063fe98aabd08af7c8938541ec07180642",
      "crop": {
        "left": 180,
        "top": 620,
        "width": 320,
        "height": 390
      },
      "width": 256,
      "height": 256
    },
    {
      "file": "paper-construction-comparison-v2/profrod/B/build/frames/000009.png",
      "sha256": "e90fc4c46b163f1537662428c0473a3babea3ff97a1ca14df6e280e8df41192d",
      "crop": {
        "left": 180,
        "top": 620,
        "width": 320,
        "height": 390
      },
      "width": 256,
      "height": 256
    },
    {
      "file": "paper-construction-comparison-v2/profrod/C/build/frames/000009.png",
      "sha256": "588c03dcabed560a351e36e1095d7904f98cec6cd7f0a2843b26021fa06889c7",
      "crop": {
        "left": 180,
        "top": 620,
        "width": 320,
        "height": 390
      },
      "width": 256,
      "height": 256
    },
    {
      "file": "paper-construction-comparison-v2/quackster/A/build/frames/000009.png",
      "sha256": "d36527be6bc02fb34e922a491ba67997b7bc8e2379bacf221456f1d0da7d65d1",
      "crop": {
        "left": 570,
        "top": 210,
        "width": 430,
        "height": 470
      },
      "width": 256,
      "height": 256
    },
    {
      "file": "paper-construction-comparison-v2/quackster/B/build/frames/000009.png",
      "sha256": "ac3277cd2bb3671a595e20658c8ce98ed572c69243e1d0b32a1a28278ae2354a",
      "crop": {
        "left": 570,
        "top": 210,
        "width": 430,
        "height": 470
      },
      "width": 256,
      "height": 256
    },
    {
      "file": "paper-construction-comparison-v2/quackster/C/build/frames/000009.png",
      "sha256": "622c25975cf60f3bd979273f18742a78330309514e6310a251bbda795e7c5a0e",
      "crop": {
        "left": 570,
        "top": 210,
        "width": 430,
        "height": 470
      },
      "width": 256,
      "height": 256
    }
  ],
  "images": [
    {
      "file": "faces.jpg",
      "bytes": 135196,
      "sha256": "f1f998760f406ffad8bb759482b94ec613d4bc88fc1967dbe9ecdc1b65c528b9"
    },
    {
      "file": "joints.jpg",
      "bytes": 121035,
      "sha256": "42b81c7a67ce0929e9cab58aaeab53ee8925717f6109af7949906c0822935b9b"
    }
  ]
}

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"review/face-construction.md","bytes":11614,"sha256":"b9e803fd8752fb8cb719a4b0532d0de6a432780ba25d50e5cdf0bda87f8d83f5","encoding":"utf8"}
~~~~~~~~
# DuckTyper IR Bible — complete facial replacement artwork

**Created:** 2026-09-08 · **Last-updated:** 2026-09-08 · **Status:** FINDING

Extends paper-performance-v3 after operator inspection of cast-actual-episode-review-v2.html.
Binds DuckTyper 85631309e04b3153f971aaefb77149a5d17ebe43, merged through PR149.
This is an art-construction decision and next-experiment specification. It does not claim
new runtime code, generated assets, or production qualification. Full charter stays open.

## Operator verdict and diagnosis

| Cast | Operator evidence | Disposition |
| --- | --- | --- |
| Mator | Mouth looks quite natural; best of the three. | Keep this exact clip as the positive timing/construction reference. This is bounded feedback, not blanket approval of every Mator action or production paint. |
| ProfRod | Mouth looks larger than the face and bleeds through the jaw; perhaps reduce its size. | Reject current mouth construction. Compare smaller isolated mouth drawings against the fixed canonical face. |
| Quackster | Open lower beak is cropped and loses its contour; consider exploded facial components. | Reject current rectangular extraction. Require the complete beak silhouette in each replacement drawing. |

The private speech instrument copies a rectangle from each complete character variant,
then erases that rectangle from the canonical remainder. Rectangles at source1024 are
Mator [478,218,676,307], ProfRod [463,342,638,450], Quackster [298,262,572,449].
Those rectangles are historical extraction choices, not anatomical boundaries.

The original ProfRod wide-mouth image includes a changed, lowered jaw and a large gape.
The current crop also cuts the lower portion of that source mouth. Fitting this patch to
an unchanged canonical jaw is not just a playback problem. Scaling the whole patch would
also scale its skin pixels and uncover the hole cut in the canonical face. The operator's
smaller-mouth suggestion is a useful controlled trial after a proper mouth-only asset and
mouth-free face base exist; a crop rectangle or whole facial patch must not be the unit of
mouth scaling. Do not conceal overflow by clipping the jaw: that can remove the contour.

Quackster's source wide-mouth drawing has a complete lower beak and black outline. Our
bottom boundary y=449 cuts through that structure. Enlarging the rectangle would recover
more source pixels but also bring neighbouring collar/face pixels and their changed paint.
His original mouth variants also lower the raised hand; whole-body replacement would
reintroduce the unrelated pose change already caught in the preceding census.

The diagnostic HTML shows all twelve source states enlarged, with each exact extraction
rectangle overlaid in red, plus the three exact operator-reviewed episode videos. Source
PNGs and videos are copied byte-identically. The red lines are annotations, not new masks.
No claimed anatomical segmentation is derived automatically from this overlay.

## What the Paper Mario evidence supports

At pmret/papermario 3fcff7b4c5917d42379da34110349f23207a2288, src/sprite.h:36–60
represents sprite components with selected rasters, time and local transforms. The
interpreter in src/sprite.c:494–698 changes image/palette and component transforms,
with parent positioning. This is reverse-engineered engine evidence for replaceable,
independently controlled drawings. It does not identify the mouth decomposition of a
particular shipped character or prove Nintendo's asset-authoring workflow.

Sources: [component data](https://github.com/pmret/papermario/blob/3fcff7b4c5917d42379da34110349f23207a2288/src/sprite.h#L36-L60),
[interpreter](https://github.com/pmret/papermario/blob/3fcff7b4c5917d42379da34110349f23207a2288/src/sprite.c#L494-L698).

At noclip 6b16cfda00ef5af3ee2a66d8b928bb0bf700e5b6, PaperMarioTTYD/AnimGroup.ts:895–912
applies texture-index and visibility updates as stepped state, alongside interpolated
vertex/transform work. That combination supports our choice of held replacement drawings
with limited part motion. The previously traced TTYD invocation was a save-block object;
we must not relabel it as direct evidence of Mario's facial topology.

Source: [original viewer methods](https://github.com/magcius/noclip.website/blob/6b16cfda00ef5af3ee2a66d8b928bb0bf700e5b6/src/PaperMarioTTYD/AnimGroup.ts#L895-L912).
Origami King's texture-pattern machinery corroborates mixed representations, but adds no
inspected facial artwork to this finding. No ROMs or Nintendo sprite images are included.

Our design inference is to author a few complete, consistent facial drawings, register
those drawings to a stable base, and hold/swap them on deliberate exposures. This is a
Paper Mario-inspired use of the inspected mechanisms, not a claim that every game used
our proposed facial part list. More joints or smoother interpolation would not repair
missing contours or mismatched source anatomy.

The elders already supported registered replacement drawings for silhouettes that rigid
construction cannot express economically, with semantic ownership surviving a change.
That advice applies here, but the elders have not yet judged this new facial evidence:
[review one](https://github.com/rodriveracom/org-zeroemployeeorg/issues/612#issuecomment-5589301686),
[review two](https://github.com/rodriveracom/org-zeroemployeeorg/issues/612#issuecomment-5589462660).

## Selected next construction and controlled alternatives

Use an exploded facial component sheet as an asset-authoring deliverable, then admit its
separated parts and registered states into the existing region/drawing IR. The sheet is a
container, not a rig and not proof of semantic ownership. Every state needs a source hash,
registration and inspectable reconstructed face.

| Character | Base and replacement family | Bounded comparison |
| --- | --- | --- |
| Mator | Preserve the reviewed mouth-slot family and body. Prepare other facial channels independently when needed. | Keep exact v2 timing and voice as control. Do not force the other anatomies to copy his slot geometry. |
| ProfRod | Canonical face plate with only the hidden mouth area completed; mouth-only closed/small/open/rounded drawings with a stable upper-lip anchor. Teeth and tongue stay inside each complete drawing. | Compare 100%,85%,70% uniform mouth scale about the same anchor, using the same prepared base, audio and exposures. These are proposed trial sizes, not an accepted correction. Include rest and maximum opening. |
| Quackster | Canonical face/hood base with the hidden beak area completed; complete closed/small/medium/open beak cels including upper/lower contours, interior and tongue. | First compare registered complete-beak swaps. Test upper/lower-beak articulation only if an acting need remains or the elders identify a better construction. |

Do not make every tooth and tongue an independent runtime part merely because the sheet
is exploded. A complete mouth/beak cel can own those internal marks atomically. Eyelids,
eyebrows and face direction may be independent regions when the action needs them. If a
large expression needs the jaw to change, it must become an explicitly registered lower-
face or whole-head replacement, with ownership transferred; it cannot leak out of a region
that promises to preserve the original jaw.

A Quackster beak may legitimately extend beyond the neutral face and overlap the collar.
Therefore a universal rule that all mouth paint must stay within the neutral face bounds
would be wrong. ProfRod's small-mouth trial has a fixed-face safe region; Quackster needs
an authored maximum-open silhouette envelope plus explicit collar occlusion. In either
case the exported cell canvas must include the complete allowed contour with padding.

## Asset and IR admission obligations

Existing drawing catalogs, image-to-bone registration, region states, exact exposure keys
and scene-wide ordering already express these swaps. The following preparation evidence
must accompany the new artwork; this paragraph does not claim new schema fields exist:

- Immutable canonical reference and prepared base, with a declared hidden-completion mask.
- Named replacement family and complete member list; dimensions and source hashes per cel.
- Stable image registration and visible landmarks checked on the assembled face.
- Explicit visible-region ownership, lower-face/whole-head handoffs if any, and draw order.
- Character-specific allowed painted envelope, base coverage, and complete contour evidence.
- Rest reconstruction and every delivered exposure, including exact before/at switches.
- Evidence that eyes, glasses, nose, hood, jaw where fixed, body and raised hand are unchanged.
- Separate operator acceptance of face identity, outline, mouth size and held timing.

Hashes and pixel comparisons establish preservation. They cannot establish that a mask
represents the right anatomy. Contour completeness needs direct native inspection; a
closed loop alone may be the wrong loop. Clipping overflow to make a metric pass is not
an acceptable correction.

## Concrete commissioning briefs, not dispatched prompts

ProfRod: use the canonical default as identity and face geometry authority. Produce one
mouth-free face base with changes restricted to the formerly covered mouth area, plus
four complete isolated mouth drawings: closed, small speaking opening, moderate opening,
and rounded opening. Preserve glasses, nose, jaw, skin palette and outline weight. Keep
openings compact and suited to conversational speech; do not substitute a shouting face.
Teeth/tongue are painted inside each cel. Each drawing has transparent surroundings and
clear padding. Supply a reconstruction preview at canonical placement. Layout labels
belong outside cell art and are translated into metadata rather than trusted as pixels.

Quackster: use the canonical raised-hand default as identity authority. Produce the same
face/hood base with only hidden beak support completed, plus four complete beak drawings
from closed to the approved maximum opening. Keep the full lower outline, interior and
tongue in every open pose. Preserve upper-root placement, nostril, hood, face palette,
staff and raised-hand identity. Keep no body fragments in the component art. Use one
shared registration guide and a canvas large enough for the open silhouette. Supply a
reconstruction preview showing collar occlusion. No provider call is made by this brief.

Current model outputs from the prior hidden-wrist experiment remain rejected. Quackster's
prior provider400 remains recorded; no filter-bypassing reformulation, provider switch or
retry is part of this task. A future new commission must use the authorized provider path
and its actual admission rules, with ambiguity handling preserved.

## Questions for the elders

1. For ProfRod, does the prepared-base plus smaller complete-mouth trial address the
   observed mismatch, or does this cast need a registered lower-face replacement?
2. For Quackster, challenge complete-beak cel swaps versus upper/lower-beak articulation.
   What acting requirement justifies the latter and what contour/occlusion test proves it?
3. Which native reconstruction or boundary case would falsify this facial asset contract?
4. Does keeping Mator's held rhythm while correcting per-character anatomy preserve the
   intended sticker-cutout style? Name a clip/time/state when reporting a defect.

Proceed with bounded artifact preparation and already-authorized engineering; advisory
review is not a new broad stop gate. No old crop is promoted while awaiting that feedback.

~~~~~~~~
REVIEW_END

REVIEW_RECORD {"path":"instruments/compact-images.mjs","bytes":3587,"sha256":"7ade152bb595f97c4fe4b221e8e8fbf5d7524e5b10cfece5f4426c14e0e49106","encoding":"utf8"}
~~~~~~~~
// PROVES: Review figures derive from pinned existing frames with recorded crops and JPEG settings.
// PAID-FAILURE: Embedding full videos, sound and repeated raw rasters made review packets unforwardable.
// proven-at: DuckTyper 85631309e04b3153f971aaefb77149a5d17ebe43 media.
import {createRequire} from 'node:module';
import {readFile,writeFile,mkdir} from 'node:fs/promises';
import {createHash} from 'node:crypto';
import path from 'node:path';
const [code,media,out]=process.argv.slice(2);
if(!code||!media||!out)throw new Error('CODE MEDIA FRESH_OUTPUT required');
const sharp=createRequire(code+'/packages/rigging/package.json')('sharp');
await mkdir(out);const sources=[];
const digest=b=>createHash('sha256').update(b).digest('hex');
async function tile(file,crop,width,height){const raw=await readFile(file);sources.push({file:path.relative(media,file),sha256:digest(raw),crop,width,height});return sharp(raw).extract(crop).flatten({background:'#eeeeee'}).resize(width,height,{fit:'contain',background:'#eeeeee'}).png().toBuffer();}
const faceCrops={mator:{left:360,top:140,width:370,height:250},profrod:{left:380,top:270,width:320,height:270},quackster:{left:290,top:220,width:340,height:280}};
let tiles=[];const faceFrames={};
for(const [row,id] of ['mator','profrod','quackster'].entries()){
 const input=JSON.parse(await readFile(path.join(media,'cast-speech-demo-v1',id,'moment.json'),'utf8'));
 const speech=input.input.speech;let frame=-1;
 for(let f=0;f<input.timing.durationMs*12/1000;f++){const ms=f*1000/12;const e=speech.alignment.exposures.find(e=>e.startMs<=ms&&ms<e.endMs);if(e?.stateRef==='mouth-wide'){frame=f;break;}}
 if(frame<0)throw new Error('No wide frame for '+id);faceFrames[id]=frame;
 const files=[path.join(media,'cast-facial-recon-v1',id+'-mouth-wide.png'),path.join(media,'cast-speech-demo-v1',id,'frames',String(frame).padStart(6,'0')+'.png')];
 for(const [col,file]of files.entries())tiles.push({input:await tile(file,faceCrops[id],320,260),left:col*320,top:row*260});
}
await sharp({create:{width:640,height:780,channels:3,background:'#eeeeee'}}).composite(tiles).jpeg({quality:78,chromaSubsampling:'4:4:4'}).toFile(out+'/faces.jpg');
const wristCrops={mator:{left:0,top:570,width:470,height:454},profrod:{left:180,top:620,width:320,height:390},quackster:{left:570,top:210,width:430,height:470}};
tiles=[];
for(const[row,id]of ['mator','profrod','quackster'].entries())for(const[col,mode]of ['A','B','C'].entries())tiles.push({input:await tile(path.join(media,'paper-construction-comparison-v2',id,mode,'build/frames/000009.png'),wristCrops[id],256,256),left:col*256,top:row*256});
await sharp({create:{width:768,height:768,channels:3,background:'#eeeeee'}}).composite(tiles).jpeg({quality:78,chromaSubsampling:'4:4:4'}).toFile(out+'/joints.jpg');
const images=[];for(const file of ['faces.jpg','joints.jpg']){const raw=await readFile(out+'/'+file);images.push({file,bytes:raw.length,sha256:digest(raw)});}
const report={method:'Fixed diagnostic crops, contain-resize, gray alpha flatten, JPEG quality78 4:4:4. Derivatives are not native paint qualification evidence.',faceFrames,faceRows:['mator','profrod','quackster'],faceColumns:['original whole-character wide-mouth source','assembled wide-mouth frame'],jointRows:['mator','profrod','quackster'],jointColumns:['A prior extraction','B corrected ownership and concealed overlap candidate','C explicit visible-edge candidate'],jointFrame:9,sources,images};
await writeFile(out+'/images.json',JSON.stringify(report,null,2)+'\n',{flag:'wx'});console.log(JSON.stringify({faceFrames,images}));

~~~~~~~~
REVIEW_END
