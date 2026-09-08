---
n: 4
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
slug: sprite-h3-recon-v1
---

# IR Bible — Sprite H3 pipeline recon

**Created:** 2026-09-07 · **Last-updated:** 2026-09-07 · **Status:** `FINDING`

**Purpose:** extract useful generation, frame-processing and provenance mechanisms for a
headless DuckTyper rigging pipeline controlled through ZEO. Read alongside the
[consolidated reviewer bible](ducktyper-ir-bible-review-draft-v1-2026-09-07.md), which defines
the proposed destination. This is evidence and design input; it does not authorize implementation.

## 1. Ground and limits

Sprite H3 was inspected locally at commit
`9e0567e32f748c4327c9d5f45fe8268146c9c62c` on clean `main` in
`rodriveracom/sprite_h3`. The source describes itself as v0.1.0. Source permalinks below pin
that commit. DuckTyper was compared at `da2c58956aa23992cd98233c4f5e8ce1e179cfb2`;
Modular Character Studio (MCS) at `6d10bb9168380448baf723463d67a3c40abcf4e6`.

`READ` means source inspected; `MEASURED` means a local executed check; `PROPOSED` means a
DuckTyper design choice requiring review. No ComfyUI job, image-provider call, image
vectorization, or product implementation was run. No perceptual quality or cast identity
acceptance is claimed. This was a targeted pipeline recon, not a full application/security audit.

## 2. The actual pipeline and useful boundary

| Stage | READ evidence | Consequence for DuckTyper |
|---|---|---|
| Generation request | `models.py:486` carries first frame, prompt, dimensions, frame count, fps, seed, sampler settings and optional last frame. `backends/base.py` declares an I2V protocol. | Preserve requested versus effective parameters, but define capabilities by output kind. Sampler/CFG fields do not belong to every provider. |
| Concrete invocation | `services/run.py:132` constructs `ComfyBackend` from Comfy workflow configuration. | The protocol's existence does not make the shipped application provider-pluggable. Replacing Comfy requires an actual adapter and invocation change. |
| Processing source | `services/process.py:121` onward prefers decoded lossless frame files; video decoding is a recorded fallback. `models.py:508` distinguishes raw frames from preview video. | Record extraction origin, codec/decoder and frame timing. An MP4 preview cannot silently become the same evidence as pre-encode PNGs. |
| Key and register | `processing/snap.py:93` computes one scale and translation from frame zero; `services/process.py` applies the same transform to the clip. | Clip-level calibration preserves subsequent drift for evaluation. Independent recentering of every frame could hide a generation defect or destroy intentional motion. |
| Review | `processing/review.py:1` explicitly describes measurements and warning aids. `snap.py:205` classifies trajectory trends; `snap.py:280` converts them to review/regenerate suggestions. | These thresholds are model/task-specific heuristics, not a general aesthetic or motion-quality oracle. |
| Select | `documents/slot.py` pins run, cell, processing revision, original frame index and file digests. `services/slots.py:268` atomically replaces the slot document. | Reuse stable identities and byte pinning. A mutable draft slot is not an append-only creative decision record. |
| Snapshot and freeze | `web/builds.py:139` reads project and slots under the project lock, then passes that snapshot to `freeze`; `services/builds.py:451` materializes it. | Capture a coherent input revision before work starts. Our immutable content records must name the snapshot and matching Runtime receipt. |
| Export | `services/builds.py:172` checks frozen artifacts. Partial builds and stale selections can be materialized. | An inspectable freeze is useful even before acceptance. Publication needs a separate required-slot, integrity and quality admission policy. |

Pinned source: [models](https://github.com/rodriveracom/sprite_h3/blob/9e0567e32f748c4327c9d5f45fe8268146c9c62c/src/sprite_h3/models.py#L486),
[backend construction](https://github.com/rodriveracom/sprite_h3/blob/9e0567e32f748c4327c9d5f45fe8268146c9c62c/src/sprite_h3/services/run.py#L132),
[processing](https://github.com/rodriveracom/sprite_h3/blob/9e0567e32f748c4327c9d5f45fe8268146c9c62c/src/sprite_h3/services/process.py#L121),
[registration and diagnosis](https://github.com/rodriveracom/sprite_h3/blob/9e0567e32f748c4327c9d5f45fe8268146c9c62c/src/sprite_h3/processing/snap.py#L93),
[review](https://github.com/rodriveracom/sprite_h3/blob/9e0567e32f748c4327c9d5f45fe8268146c9c62c/src/sprite_h3/processing/review.py),
[slot contract](https://github.com/rodriveracom/sprite_h3/blob/9e0567e32f748c4327c9d5f45fe8268146c9c62c/src/sprite_h3/documents/slot.py),
[snapshot caller](https://github.com/rodriveracom/sprite_h3/blob/9e0567e32f748c4327c9d5f45fe8268146c9c62c/src/sprite_h3/web/builds.py#L139).

This is primarily a **cel animation production system**: it selects and plays pictures. MCS
provides the complementary **articulated rig** example: part bindings, transforms, constraints
and animation tracks. Selecting frames does not recover editable joints; fitting joints from
frames would be another inference stage with its own uncertainty and validation.

## 3. Registration, timing and packing details worth retaining

For reference foreground height H and frame-zero foreground height h, Sprite H3 uses scale
H/h, horizontal center alignment and bottom alignment (`snap.py:93–110`). An empty first
foreground is rejected. Subsequent frames share that calibration. The background estimator,
keying tolerance, alpha threshold, spill handling and source resolution affect the measured
silhouette; changing them changes the evidence.

`processing/pack.py:106–177` composes clip registration with pack-cell fitting and a common
feet baseline. `pack_frame:241` applies the composed transform directly to the keyed pixels;
normalized images serve review. This avoids repeated resampling through an intermediate
review canvas. `resample=none` refuses a non-unit scale. The file also distinguishes a last
occupied pixel row from a continuous bbox coordinate (`pack.py:261`). Our IR must name which
coordinate convention each measurement uses.

The drift classifier requires a series of at least four samples, sufficient normalized trend
and predominantly same-sign changes. The current constants include a 5% trend boundary and
0.8 same-sign fraction (`snap.py:28–34,205–232`). A deliberate walk, approach or zoom can
look like drift under those assumptions. Compare measurements against declared root-motion,
contact and camera policy before calling a defect. A one-frame clip is not a loop proof.

Review computes consecutive-pair and end-to-start comparisons and offers cycle-aware frame
suggestions (`review.py:793` onward). Smoothly matching endpoint pictures is insufficient to
prove timing, contact continuity, velocity continuity, narrative timing or anatomical plausibility.
A generated last-frame request is a constraint requested of a model, not an observed guarantee.

Sources: [pack transforms](https://github.com/rodriveracom/sprite_h3/blob/9e0567e32f748c4327c9d5f45fe8268146c9c62c/src/sprite_h3/processing/pack.py#L106),
[sequence review](https://github.com/rodriveracom/sprite_h3/blob/9e0567e32f748c4327c9d5f45fe8268146c9c62c/src/sprite_h3/processing/review.py#L793).

## 4. Freeze integrity has two different meanings

READ: `services/slots.py:301–350` includes the effective packing recipe in a selection identity:
cell geometry, anchor, resampling and duration can invalidate the current freeze even when
selected frame bytes stay unchanged. Selection order matters. Timestamps and notes are
excluded from that semantic content hash.

READ: `services/builds.py:82` classifies missing/broken/stale as partial and selected/stale as
packable. Stale geometry may be repacked into current geometry. A completed freeze can report
partial; unavailable source facings may be represented as `no-source` without making its
`partial` flag true. Therefore even `partial=false` is not proof that our required action/facing
matrix is complete. Requirements must be supplied independently of source availability.

READ: the manifest records metadata and contact-sheet hashes, but `verify_build:172–221`
checks those two files with `hashed=False`. `build_content_sha256:312–329` excludes their
content, deliberately allowing equal semantic content identity across differently numbered
freezes. That distinction is legitimate; byte integrity of every exported evidence artifact
needs a separate envelope.

MEASURED: on a temporary two-frame selection built from the repository's fixture helpers:

| Probe | `verify_build` result |
|---|---|
| Untouched build | Empty problem list |
| Replace sheet metadata with a different JSON object, keep file present | Empty problem list |
| Restore metadata, append bytes to sheet PNG | Sheet-hash mismatch reported |

This falsifies the broad interpretation that the export verifier authenticates every recorded
file hash. It does not claim an exploit or a failed pixel hash implementation. The isolated
probe called `_character`, `_run`, `make_slot`, `freeze`, then `verify_build` from the same
modules as the selected tests; no source fixture was changed. The durable machine result is
[the verification receipt](evidence/ir-bible-sprite-recon-2026-09-07.json).

PROPOSED: maintain a semantic content digest **and** a complete immutable artifact-manifest
digest. Verify every referenced frame, metadata file, rig definition, font/asset dependency,
render, scorecard and review evidence file at the consumption boundary. A digest detects
content change relative to a trusted expected digest; it is not by itself authorship,
authorization or visual acceptance. Runtime receipts provide the separate effect provenance.

Sources: [selection hash](https://github.com/rodriveracom/sprite_h3/blob/9e0567e32f748c4327c9d5f45fe8268146c9c62c/src/sprite_h3/services/slots.py#L301),
[freeze integrity](https://github.com/rodriveracom/sprite_h3/blob/9e0567e32f748c4327c9d5f45fe8268146c9c62c/src/sprite_h3/services/builds.py#L172),
[semantic digest](https://github.com/rodriveracom/sprite_h3/blob/9e0567e32f748c4327c9d5f45fe8268146c9c62c/src/sprite_h3/services/builds.py#L312).

## 5. Nano Banana and our connectors

READ in DuckTyper: `runNanoBananaBlinkCharacterPilotV2.ts:14–15,78–171` uses the
`gemini-3.1-flash-image` model through the Gemini `/interactions` endpoint. It rasterizes a
canonical SVG for image transport, requests JPEG output, saves the returned image and writes
provenance/review artifacts. Its environment guard permits one billed call. This existing
script proves an image-provider pilot path; it does not prove a live ZEO rigging connector.
[Source](https://github.com/rodriveracom/ducktyper/blob/da2c58956aa23992cd98233c4f5e8ce1e179cfb2/packages/cast-art-pipeline/src/scripts/runNanoBananaBlinkCharacterPilotV2.ts#L78).

Google documents Nano Banana as native image generation/editing. Its separate video example
uses a Nano Banana image as the starting frame for Veo. **Inference:** replacing Sprite H3's
I2V backend with our current image call is not a like-for-like backend substitution. Nano
Banana can propose character parts, expressions, facings or key poses; generated temporal
footage requires a video capability, or a deterministic rig can animate admitted parts.
[Image documentation](https://ai.google.dev/gemini-api/docs/image-generation),
[image-to-video example](https://ai.google.dev/gemini-api/docs/veo#image-to-video-generation)
(accessed 2026-09-07).

PROPOSED: expose headless capabilities for image candidates, optional video candidates,
part registration, rig resolution, rendering, evaluation, selection and build freezing. ZEO
Runtime owns execution and effects; connectors own provider translation/authentication;
DuckTyper owns creative records and deterministic materialization. Neither a ComfyUI graph,
a desktop UI, nor Sprite H3's local job database is required as our control plane. Do not put
provider API keys, workflow node IDs or polling logic into authored episode IR.

## 6. Verification receipt and adoption limits

MEASURED on Python 3.13.7: **211 tests passed, two Pillow deprecation warnings, 7.39 seconds**.
The 14 selected unit modules covered snap/packing, selection, review/cycle review, processing,
builds, slots, manifests, network surface, Comfy workflow binding, checked-in workflows,
background handling, canvas preparation and prepare service. This is a bounded offline suite,
not the whole project gate, live generation, generated sprite quality, or a DuckTyper test.
Dependencies came from the source repository's existing `uv.lock` into an isolated ignored
environment outside the source checkout. No source edits, new dependency declarations or live
model calls occurred. The receipt names the precise invocation and limitations.

The checked-in [MIT license](https://github.com/rodriveracom/sprite_h3/blob/9e0567e32f748c4327c9d5f45fe8268146c9c62c/LICENSE)
is the source-code attribution record for any later reuse. No code has been copied into
DuckTyper. Provider/model terms and an engine/asset import decision remain separate future
work; this recon does not select MiniMax, MCS, Spine, Rive, Live2D or a new dependency.
