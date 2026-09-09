# DuckTyper IR Bible — limited mechanical travel and accepted ProfRod mouth

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** FINDING

Continues and supersedes the current-candidate/acceptance statements in face-construction
v4. The operator now accepts ProfRod's mouth artwork as right and correct. Its movement
can improve; that is not a request to change the accepted shape. Quackster retains its
previous acceptance. Mator's mechanical design is an improvement, but its maximum
opening makes the lower face appear absent. The operator proposed either less travel
or faster movement. This revision chooses less travel with unchanged timing, so the
anatomical issue is addressed even when an open cel is held or inspected while paused.

## Construction and IR contract

Mator remains a 1950s robot: a cream metal shutter retracts behind a fixed aperture
frame and exposes a dark speaker grille. No teeth, tongue, gums or lips. At the native
1024 canvas the closed/half/open translations are now 0/12/24 pixels, replacing 0/28/62.
Rest is closed. The aperture outline and all attachments remain fixed. Its silhouette
comes from native mator-mouth-closed.svg path 104 of 812; the canonical base removes
historic organic smile path 338. Source and output hashes are in the preparation receipt.

Runtime region is `mechanical-shutter`, part role is `mechanical-speaker`, and held
states are `shutter-closed`, `shutter-half`, `shutter-open`. Complete cels contain the
fixed frame, grille and moving panel; these are not three independently animated
runtime parts. The recipe's `travelPolicy` describes their authored construction.
No new product schema or continuous procedural shutter actuator is claimed.

The original speech moment compares equal after normalizing only the half/open
artwork digests and embedded image payloads for their two explicit asset references.
Exposure intervals, state sequence, audio digest, attachments, body geometry, closed
cel and base all remain unchanged. The original 75 frames still run at 12fps. This is
a range correction; it introduces no quick transitions that could hide a defective cel.

The new open cel retains 2,509 fully opaque exact cream-fill pixels versus zero in
the prior maximum and 5,347 in the closed cel, a measured ratio of 46.9%. This is a
paint count, not a jaw-area measurement or aesthetic pass. The new travel audit first
mistakenly compared entire moments including deliberately changed image bytes, then
imposed an unauthored 50% paint threshold. Both assumptions are preserved in historical
v1/v2 instruments; v3 compares only the permitted image differences and reports the
actual fill count. It still requires visible cream fill and more than the prior open cel.

All 75 native frames preserve outside-face pixels and all 14,043 canonical eye/brow
pixels. The 61 opaque fixed-rim samples match. Outer binary silhouettes match at alpha
32 and 128; those finite checks do not claim fractional-alpha or universal geometry
identity. The current limited-opening artwork still requires the operator's verdict.

## Accepted references and the acting boundary

ProfRod uses the accepted lower, wider, heavier closed smile and original open smile.
His native source, exposure sequence and audio are unchanged from mouth-refine-speech-v1.
Original EpisodeComposition video SHA256:
`69845a1ae18c85e2f165327c3054dceee58883de83ecf8a26e85fc2ab19945c4`.
Quackster retains complete beak cels and the accepted faceplate, eyes and timing.
Original EpisodeComposition video SHA256:
`fc383e2c4a516e67ba148ea6d8d3ffdaebacfb42303d9d769552da1cf003a619`.

Small standing tilts consistent with the established paper-cutout direction are a
subsequent acting refinement. The face assembly must inherit its body/head attachment,
while the speech exposure channel remains independent. Body acting must preserve the
accepted mouth artwork and support paused inspection of every speech state. This turn
does not add body tilts, claim full rigging complete, or attribute this specific shutter
solution to Paper Mario without evidence.

## Delivery and bounded proof

Open `shutter-frame-review-v2/review.html` under
`/Users/rodbot/Documents/SA_Media/rigging/dtp3-20260908`.
It embeds the exact shared-IR native PNG states and original WAV, selecting images by
the audio clock. ProfRod and Quackster are marked accepted; only Mator's new travel is
under visual review. This player is distinct from the actual EpisodeComposition video.
The new actual Mator episode renders frames 0–74, preserving the existing first two
cover frames and keeping the full composition duration so its outro does not overlap.

The browser audit checks all nine distinct cast images across 15 state/seek cases,
play/pause, audio-clock selection and one active speaker, plus decoded pixels from
all three compatible MP4s. Chromium passes without page errors or HTTP requests.
No Safari/WebKit result or diagnosis of the prior operator grey-video cause is claimed.

The self-contained playback HTML is about 11.24MB and remains LOCAL ONLY. Elder sharing
uses one flat Markdown file below 1MB with compact imagery, recipes and hashed evidence.
Canonical-host, semantic-reference and live Runtime trust/connection work remain open
from the earlier chain. No provider call or live Runtime effect occurs in this correction.
