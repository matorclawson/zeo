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
