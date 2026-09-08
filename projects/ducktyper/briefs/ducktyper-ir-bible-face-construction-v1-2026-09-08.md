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
