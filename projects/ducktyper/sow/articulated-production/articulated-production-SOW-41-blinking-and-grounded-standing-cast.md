---
sow: articulated-production
n: 41
schema_rev: 17
project: ducktyper
status: FINDING
lifecycle: HANDOVER
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
done_when: Complete facial construction and the existing rigging program with reviewed
  evidence
restaufwand: 3
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/org-zeroemployeeorg
requested_by: operator directive 2026-09-09 accepted Mator shutter and requested blinking
  plus standing tilts for all three characters in autonomous Principal mode
---

# Blinking and grounded standing acting delivered for the full cast

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** FINDING

Continues SOW40. Operator accepts the smaller Mator shutter as much better and authorizes
blinking plus small standing tilts for all three characters, asking Principal to complete
the work autonomously. Mator, ProfRod and Quackster speaking faces are now accepted;
new movement remains a perceptual candidate. No Master/Sparring invocation or delegation.

Implementation/evidence commit d978d1de on principal/dtp3-blink-standing-20260909, rooted
from fetched main0fb40fb3 after PR652 merged. New PR653 targets main; no review bypass or
merge claimed. Worktree remains principal-dtp3-paper-recon-20260908. Product source remains
DuckTyper85631309e04b3153f971aaefb77149a5d17ebe43. Its existing admitted IR, shared renderer,
CLI and actual EpisodeComposition consume the new authored performance data. No product
source mutation, dependency install, provider request or live Runtime effect.

Each character has original speech and a12second standing loop at12fps. Mator maximum
rotation0.45degrees with small mechanical settles; ProfRod0.70degrees with longer holds;
Quackster0.85degrees with shorter decisive leans. Distinct blink schedules close for two
frames. The full cast can listen visibly while one speaks; conversation follows original
Mator, Quackster, ProfRod audio end events. All original raster bindings, including the
accepted facial cels, and all original speech metadata/audio are byte-identical.

Standing-pivot roots preserve rest registrations and carry bounded rotation plus explicit
floor compensation. Measured ground rows stay exactly950,997,1001 across747frames. Face
and eye matrices are identical and rigid. A registered standing body cel precomposites
co-moving pieces and fixed facial backing to avoid resampling seams. The old articulated
pieces state, bones and original asset bytes remain valid; its rest reconstruction matches
accepted pixels exactly across all used speaking states. Standing-cel rest paint differs
by at most1.428/255 premultiplied compositing rounding, not a full-frame byte-identity claim.
The eyes and speaking region remain separate independently selected cels.

Quackster required a corrected eye wash: canonical pupil paths1180/1181 plus a two-pixel
margin in both axes, interpolating light backing from neighbouring row samples. Original
native lid strokes remain. Sparse difference masks left pupil remnants; rectangles covered
the new beak; flat-color washes left faint outlines; x-only expansion missed top/bottom
antialias support. The final eye footprint avoids recoloring yellow beak pixels across all
five speech states. Mator and ProfRod reuse actual canonical blink groups only, never their
full-body historical variants or historical organic mouth art.

Final current private instruments in tools/stream-instruments:
- dtp3-standing-profiles-v2.json and dtp3-standing-build-v5.mts.
- dtp3-standing-independent-audit-v4.mts; report independent-audit-v2.json in final cast root.
- dtp3-standing-episode-render-v2.mjs and dtp3-standing-export-v1.mts.
- dtp3-standing-review-v4.mts and dtp3-standing-browser-audit-v4.mjs.
- dtp3-standing-packet-v2.py.
Earlier versions and local outputs remain historical; do not run them as current.

MEDIA root /Users/rodbot/Documents/SA_Media/rigging/dtp3-20260908:
standing-cast-v5 contains747 native PNGs and747 previews, episode moments and props.
standing-episode-v4 contains six actual EpisodeComposition MP4s.
standing-ir-v1 contains six ordinary production.json plus pinned assets.json inventories.
standing-review-v7/review.html IS THE OPERATOR ENTRYPOINT. Its embedded SVG frames and
original audio avoid the earlier grey-video decoder path. Expanding the16 deduplicated
image definitions reproduces all747 original shared-renderer SVG strings exactly. The
player computes no pose geometry. Large local HTML/movies are not elder attachments.

Verification: all1494 frame/preview hashes and1672 final output ledger entries checked.
318 official scoped evaluator assertions PASS, overall paint qualification UNKNOWN.
All eye/body states, rigid transforms, stable ground rows,15 blink/mouth mask controls,
unchanged source bindings/audio, arbitrary sample order and equal idle loop endpoints pass.
Six separate dt rigging inspect/render pairs run in subprocesses against exported IR;
blink/tilt pixels match episode playback exactly. Exports include lowered speech tracks.
Chromium42 image/seek cases plus play/pause, one audio, listening motion, blink inspection,
frame stepping, loop wrap, actual ended-event conversation advance and settled reset pass;
zero page errors and HTTP requests. No Safari/WebKit claim. Actual episode covers retain
the existing first two frames; native review has no cover. Idle AAC tracks decode to
all-zero PCM; initial render audit wrongly required absence of an audio stream.

Player repairs found during adversarial inspection: fractional browser audio timestamp
rounding can seek to the preceding frame; seek slightly inside the selected held frame.
Padded source-tail frames can lie after the WAV ends, so manual inspection owns the image
until playback/native audio controls take over. Queued play events cannot restart a
paused/reset player. Initial sparse-video metadata checks are not reused as picture proof.
An initial raw-RGBA one-level preservation check was too strict about compositing; the
final audit explicitly measures premultiplied paint and separately proves exact pixels
when the retained articulated state is selected. No failing audit was silently passed.

Full org make verify passed, /tmp/dtp3-standing-verify-v2.log. Bible standing-acting-v3
records current construction, controls, scopes and optimization coupling. The single flat
elder file ducktyper-elders-standing-acting-v1-2026-09-09.md is662481bytes, SHA256
61ac7e6150d69e6f8039358a8caba290a7204bf5904cf782be81c06d1d416d08. It carries18 embedded
source/evidence records,1JPEG,1672output hashes; bytes verified locally and on GitHub.
Published https://github.com/rodriveracom/org-zeroemployeeorg/issues/612#issuecomment-5595023540
Publication receipt standing-acting-publication-v1-2026-09-09.json is beside the packet.

NEXT: operator judges the combined conversation and standing loops. Current requested
blinking/standing implementation and automated checks are complete. Do not certify
naturalness by green gates alone. No walking or independent limb/head gesture delivery
is inferred from these small root tilts. Existing broader canonical-host, semantic-reference
and live Runtime trust/connection obligations remain open from the earlier chain. Future
optimization must regenerate angle and floor compensation together; no grant permits
editing a root angle while leaving its support correction stale.


DURABILITY REPAIR: main0fb40fb3 contained the reviewed shutter implementation but not
late SOW40/publication receipt commit cae7edf0, pushed after PR652 merged. This was
caught when allocate_n returned40 instead of41. The uncommitted wrong-number draft is
preserved at /tmp/dtp3-standing-sow-wrong-allocation-v1.md. Cherry-picked the exact prior
committed report as c11b71d0, then allocated41 through the authoring API. The prior chain
and publication receipt now travel with PR653; no SOW40 was overwritten or renumbered.
