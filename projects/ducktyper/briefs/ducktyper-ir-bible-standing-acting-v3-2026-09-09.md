# DuckTyper IR Bible — blinking and standing acting for the accepted cast

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** FINDING

Supersedes standing-acting v2 with padded-tail frame inspection. Retains the final player controls and restored-articulated-state proof. Continues face-construction v5 and paper-performance v3. The operator accepted Mator's
limited mechanical shutter, then authorized blinking and small standing tilts for all
three characters in Principal autonomous mode. ProfRod's mouth and Quackster's beak
retain their earlier acceptance. New movement is implemented and mechanically verified;
its naturalness remains a perceptual judgment, not an automatic PASS.

## Visible behavior

Each character has the original speech sequence plus a 12-second standing loop at 12fps.
The loop is a sequence of rigid poses and holds, with short transitions between unequal
pauses. There is no elastic breathing, squash, stretch, continuously perfect sine sway,
or full-body replacement when a blink fires. All three can remain visibly alive while
one speaks. Conversation playback follows Mator, Quackster, ProfRod on actual audio end.

| Character | Maximum tilt | Blink construction | Standing behavior |
|---|---:|---|---|
| Mator | 0.45 degrees | Canonical optical-lid groups | Heavy, small mechanical settles |
| ProfRod | 0.70 degrees | Canonical lid and eye-wash groups | Slower asymmetric weight shifts |
| Quackster | 0.85 degrees | Canonical lid strokes with corrected bounded wash | Short decisive leans and occasional double blink |

Closed eye exposures last two delivered frames, about167ms. Characters have distinct
blink schedules; the generated keys explicitly list the events. The 144-frame cycle
begins and ends in the same open-eye rest image. Speech timing and all original raster
asset bytes remain identical to the accepted input. Mator retains 0/12/24px shutter
travel, ProfRod retains his lower wider closed smile, and Quackster retains complete
beak cels. Blink and standing motion do not overwrite the speech exposure sequence.

## IR representation and ownership

A `standing-pivot` root is placed at an authored horizontal support coordinate and the
measured bottom silhouette row: Mator[515,950], ProfRod[512,997], Quackster[560,1001].
The existing `body` becomes its child with the inverse bind translation, preserving all
original rest-world registrations. Root rotation and translation use ordinary numeric
tracks. Every eye and speech drawing remains attached to `body`; their resolved image
matrices compare exactly at every delivered frame.

Floor compensation is authored into the translation track for every held pose. For each
angle, the transformed bottom contour is measured and translated vertically so the
lowest silhouette point stays on its original ground row. All presented poses retain
unit scale, zero shear and positive unit determinant. This is a rigid paper silhouette
support policy; it does not claim anatomical foot locking, leg articulation or a
continuous unsampled contact guarantee. The 12fps source uses step-after exposure keys,
so the presented frame is also the held source pose between those keys.

The `construction` region now selects a registered `standing-cel` for pieces that move
together. It contains the existing body/arm pieces and fixed facial backing, composited
in their original order before tilting. One body cel avoids transparent seams from
resampling complementary masks separately. The prior `pieces` state, original drawings,
bones and asset bytes remain available and valid; its fixed facial support is now part
of that same region. This uses the already implemented per-region cel/articulated
switch. It is not a global flattening of the rig or a new whole-character mouth variant.

The independent `eyes` region has open and closed states. Open is a transparent cel;
closed paints only the registered eye layer. The independent speech region is still
`mechanical-shutter` for Mator and `mouth` for the others. Composition presents body,
speech and eyes in that order. Hidden articulated members retain their scene addresses.
The body, speech and eye selections all resolve through the same admitted production.

`standing-life` contains root-angle, floor-translation and blink tracks with explicit
priority20. Existing source arm tracks are zero in these source speech/standing moments;
they are retained rather than reinterpreted as new gestures. Blinks do not race speech
for one region. Numeric source beats use a smoothstep progression sampled into held
poses; the profile contains every angle beat and blink start. No wall-clock randomness
is baked into production. The review's clock only selects precomputed source frames.

## Quackster eye recovery and moving-seam findings

Canonical full-body blink SVGs were read and rasterized first. Mator/ProfRod's actual
blink groups can be reused without importing their historical organic mouth or body
variants. Quackster's old elliptical wash is too large for his new beak construction,
and a sparse image-difference patch leaves pupil remnants. A rectangular patch was also
rejected in local recon because it paints over the beak.

The final Quackster wash uses canonical pupil paths1180/1181, with a two-pixel margin
on both axes. Each affected row samples light facial backing immediately outside that
bounded eye footprint and interpolates its color across the erased pupil. Sample paint
must be light; a dark or colored background refuses. Original canonical lid strokes are
then composited above it. The authoritative closed PNG, wash PNG, lid SVG and construction
receipt are retained. An earlier flat-color SVG is explicitly identified as historical;
it is not falsely claimed to reproduce the final adaptive wash.

Tilted renders exposed seams that the static face review had not shown. Joining only
ProfRod's fixed facial backing removed its rectangle. The final standing cel also avoids
resampling seams at the unchanged arm partitions. This is a second-instance test of the
old partition: rest-image agreement alone did not prove rotated-image continuity.

The initial preservation audit compared straight RGBA with a one-level limit and failed.
The revised audit distinguishes raw channel values from visible premultiplied paint;
transparent/partially transparent RGB cannot be interpreted as opaque paint. Final
neutralized rest comparisons against each accepted speaking state differ by at most
1.428 of255 in premultiplied channels, with exact original asset bytes. The audit's
explicit allowance is2 levels. This is bounded compositing rounding, not byte-identical
full-frame paint. No source mouth artwork was changed to satisfy the test.

## Data flow and machine review

`dtp3-standing-profiles-v2.json` → private authoring build v5 → authored episode moments
→ `admitArticulatedMoment` and `createArticulatedPlayback` → shared resolver/SVG output
→747 native PNG frames and six actual EpisodeComposition videos. The three speech
sequences have75,186,54frames; standing sequences have144each. Original WAVs remain pinned.

The export instrument writes ordinary `production.json` and `assets.json` with relative
pinned PNG files for all six sequences. Exported productions include the speech lowering,
so a separate CLI process resolves the real speech states. `dt rigging inspect` and
`dt rigging render` both pass for all six; the rendered blink/tilt frames hash exactly
like their corresponding episode-playback native PNGs. The result is not confined to
HTML or to the authoring instrument's memory.

The profile and exported IR expose authored beats, eye schedules, pivots, complete state
catalogs, priorities, source/delivery clocks and raster identity. Future optimization
must regenerate coupled angle and floor compensation together and rerun admission,
paint preservation and ground checks. No new numeric patch grant permits changing the
angle while leaving its floor correction stale. No live ZeoRuntime connector execution,
canonical-host validation or automatic aesthetic qualification is claimed here.

## Verification and delivery

- 747 native hashes and747 preview hashes rechecked; nonsequential playback is deterministic.
- All747 resolved eye/face matrices match, are rigid, and use the expected eye/body states.
- The ground rows stay exactly950/997/1001 at the measured alpha threshold in every frame.
- All original asset bindings and original speech metadata/audio remain byte-identical.
- Selecting the retained articulated `pieces` state at rest reproduces every accepted
  speaking-state image exactly, including all RGBA channels.
- Fifteen independent blink/mouth-state controls change zero pixels outside the eye
  allowance and recolor zero detected yellow beak pixels.
- All three idle endpoint images match exactly. Each loop contains real closed-eye frames.
- The official evaluator records318 scoped assertion PASS results; overall qualification
  remains UNKNOWN because production paint qualification is not mechanically awarded.
- Actual EpisodeComposition renders all six sequences. Idle videos may contain an AAC
  stream, which is verified to decode to digital silence. The first render audit wrongly
  assumed a silent composition must omit the audio stream; that assumption was corrected.
- Chromium checks42 visible state/seek cases, shared-SVG DOM identity, play/pause, blink
  inspection, stepping, one active audio, listening motion, loop wrap and conversation
  transitions and reset after pending events settle. No page errors or HTTP requests.
  No Safari/WebKit claim. Inspection seeks slightly inside the chosen held frame because
  browser audio timestamp rounding can otherwise select the preceding boundary frame.
  Inspection and scrubbing also set the resume clock; queued play events cannot restart
  a paused/reset player. Manual frame inspection also owns the displayed frame after
  audio seeking, including padded tail frames beyond the original WAV duration. Native
  audio controls regain clock ownership when directly used.

Operator entrypoint:
`/Users/rodbot/Documents/SA_Media/rigging/dtp3-20260908/standing-review-v7/review.html`.
It embeds the shared renderer's SVG frames with deduplicated PNG definitions and original
audio. Expanding every deduplicated frame reproduces the exact original SVG bytes. The
player computes no pose geometry and uses no video decoder. It is a review surface,
separate from the actual EpisodeComposition outputs. Keep the local player and movies
out of elder attachments; the forwarding artifact remains one flat Markdown below1MB.

Current roots under that media directory: `standing-cast-v5`, `standing-episode-v4`,
`standing-ir-v1`, `standing-review-v7`. Earlier passes remain as rejected/replaced local
recon. The current full program's canonical-host and live Runtime trust/connection
obligations remain open. This delivery implements blinking and standing acting for the
three accepted faces; it does not claim walking, independent head/limb gestures or the
entire broader rigging program complete.
