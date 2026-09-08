**Created:** 2026-09-08 · **Last-updated:** 2026-09-08 · **Status:** FINDING

# Paper Mario evidence and a paper-cutout performance profile for DuckTyper

This is a self-contained research addendum to the DuckTyper IR Bible v4, prepared for the
operator before another elder review. It changes the proposed visual evaluation target;
it does not claim a new runtime capability or production-qualified animation.

## Decision and scope

The operator's target is believable 2D sticker construction. Anatomically seamless,
continuously deforming limbs are not the default success criterion. Adopt deliberate paper
articulation as the next comparison hypothesis: rigid pieces, designed overlap, readable
poses, controlled replacements and purposeful timing. Visible construction is a valid art
direction to test, not a license to pass accidental gaps or broken outlines.

Paper Mario provides evidence for combining component animation with changing drawings.
It does **not** establish that every game uses one rig, that everything is stepped, that
all characters expose their joints, or that a particular low frame rate makes animation
look like paper. The strongest transferable lesson is selective control of representation
and motion. A smoothly rotating stiff paper piece can remain convincing paper.

This recon inspected public source code and first-party interviews. No Nintendo assets,
ROMs or proprietary implementation were imported. No game was rebuilt or played for this
audit; no authored retail animation sequence was extracted or frame-counted. Engine
capability and developer intent are evidence; exact shipped choreography remains unknown.

## What the sources actually establish

### Paper Mario on Nintendo 64: component drawings and timed commands

The community decompilation identifies itself as work in progress and lists target ROM
hashes. It is reverse-engineered source, not an official Nintendo source release; this
audit did not independently verify a matching ROM build.

`SpriteComponent` stores a selected raster and palette, waiting time, position, rotation,
and scale. A sprite owns a component list. The command interpreter supports waiting,
changing or hiding the image, changing palette, position/rotation/scale, jumps and loops.
Drawing consumes the component's selected image and transforms. This supports a hybrid
of replacement drawings and transformed components, rather than requiring one complete
character bitmap for every output frame.

An important limit: the inspected parenting operation adds the parent's component
position. It is not evidence of full skeletal affine inheritance. We should retain our
specified transform semantics, not imitate a vaguely remembered Nintendo bone system.
The interpreter's waits do not establish an artistic exposure rate such as 12 fps.

Sources: [project provenance](https://github.com/pmret/papermario/blob/3fcff7b4c5917d42379da34110349f23207a2288/README.md),
[component structures](https://github.com/pmret/papermario/blob/3fcff7b4c5917d42379da34110349f23207a2288/src/sprite.h#L41-L93),
[drawing](https://github.com/pmret/papermario/blob/3fcff7b4c5917d42379da34110349f23207a2288/src/sprite.c#L433-L470),
[commands and parent position](https://github.com/pmret/papermario/blob/3fcff7b4c5917d42379da34110349f23207a2288/src/sprite.c#L494-L698).

### The Thousand-Year Door: evidence against an all-stepped rule

The independent noclip.website viewer's TTYD animation parser/player provides another
inspectable implementation, not Nintendo's original engine. Its node data includes
translation, rotation, scale and pivots. Playback interpolates vertex updates and node
values, while texture-selection and visibility changes apply at discrete boundaries.
Rendering composes group transforms through a hierarchy. These bytes support a mixture
of continuous motion and discrete visual changes; they do not establish how frequently
each mechanism appears in any particular character's animation.

The viewer's time conversion is not proof of a retail game's drawing exposure rate.
This finding also does not establish the implementation of the Switch remake, Sticker
Star, Color Splash or The Origami King. We do not need a series-wide engine claim to use
the demonstrated hybrid as a design reference.

Sources: [node transforms](https://github.com/magcius/noclip.website/blob/6b16cfda00ef5af3ee2a66d8b928bb0bf700e5b6/src/PaperMarioTTYD/AnimGroup.ts#L734-L797),
[continuous and discrete updates](https://github.com/magcius/noclip.website/blob/6b16cfda00ef5af3ee2a66d8b928bb0bf700e5b6/src/PaperMarioTTYD/AnimGroup.ts#L874-L965),
[hierarchical rendering](https://github.com/magcius/noclip.website/blob/6b16cfda00ef5af3ee2a66d8b928bb0bf700e5b6/src/PaperMarioTTYD/AnimGroup.ts#L967-L993).

### First-party intent: flatness is expressive material

Nintendo's Super Paper Mario interview describes designing the game around switching
between 2D and 3D perspectives. Flatness is a meaningful property of its world and play,
not merely an inferior approximation to a volumetric character.
[Nintendo interview, 30 August 2007](https://www.nintendo.com/en-gb/News/2007/Interview-Super-Paper-Mario-249673.html).

In Nintendo's Paper Jam developer Q&A, the team describes the contrast between solid and
flat characters and the effort needed to express Paper Mario's paper qualities across
settings. Paper Jam is a crossover, not evidence that every main-series game shares an
animation implementation. It supports treating material identity as an explicit design
goal. [Nintendo developer Q&A](https://play.nintendo.com/news-tips/news/mario-luigi-paper-jam-developer-questions-answers/).

The English Iwata Asks Sticker Star pages failed retrieval during this audit. Search
snippets and fan explanations were not promoted into technical findings. No claim here
depends on a guessed internal Nintendo authoring workflow.

## DuckTyper art direction to test

These are our proposals, not claims about Nintendo's exact production recipes.

| Element | Proposed paper behavior | Failure to distinguish from style |
|---|---|---|
| Limbs and accessories | Move complete flat pieces around named pivots; optional visible overlap or hinge construction | A finger fragment left on the torso; a hand detached from its intended joint |
| Piece edges | Choose outer sticker border, internal seam treatment and overlap policy per piece | Inconsistent doubled outlines or background slivers appearing only during motion |
| Faces and hands | Replace selected drawings for blink, mouth, grip or silhouette changes | Stretching one drawing until its identity or anatomy becomes illegible |
| Timing | Hold readable poses; choose brief transitions and settling; preserve pauses for acting | Uniform strobing, random jitter or missed speech and gesture timing |
| Turns | Author discrete facing/pose replacements; consider a separately specified paper-turn effect later | Stretching through a singular scale or mirroring asymmetric design without permission |
| Layering | Deliberate overlap; optional restrained, consistent contact-shadow treatment | Automatic heavy shadows that turn stickers into plastic volume |
| Deformation | Allow a declared bend/fold or squash when it serves the material and gag | Unbounded rubbery skinning applied because the engine supports it |

Make visibly assembled stickers one comparison condition. It needs designed seams and
complete underlying pieces, not simply the current masks with more outlines. Also test
a restrained condition with joints concealed by overlap. Compare both using the same
identity, poses and timing before selecting the cast's shared visual language.

A sprite sheet is storage for part or pose drawings. Its layout alone supplies neither
a rig nor acting. Nano Banana candidates should be requested as registered, complete
parts or named replacement poses with consistent scale, border treatment and overlap
allowance. Keep part extraction, hidden completion, new artwork and rig binding distinct
in provenance. A newly drawn paper edge can be desirable while deliberately differing
from the canonical source; it must not be reported as an exact pixel extraction.

## What the current IR can actually express

Code inspected at DuckTyper commit `24fd0e8721804f32bc55a38464564fecae5cc50a`.
The Bible remains `ducktyper-ir-bible-review-draft-v4-2026-09-07.md`; this addendum does not
silently rewrite it or change its numeric contracts.

| Control | Implemented evidence | Consequence |
|---|---|---|
| Independently attached cutouts | `schema.ts:119`, `resolve.ts:330`, `render.ts:82`: rigid raster binding resolves to a matrix and verified inline image | Existing basis for paper components; actual rigidity still depends on the admitted transforms |
| Held transform poses | `channels.ts:61`: `stepAfter` selects the previous key between keys, the new value at its key | Pose exposure can differ from delivery fps without a new interpolation primitive |
| Smooth transforms | `schema.ts:154`, `channels.ts:72`: linear and cubic-Bezier interpolation | Selective smooth movement is already available |
| Static stacking and visibility | `schema.ts:80`, `resolve.ts:351,410`, `render.ts:56` | Existing part order and visibility are resolved and consumed by rendering |
| Whole-clip cel sampling | `tests/prepared-consumer.test.ts:133`: exact 12-to-30 sample-and-hold behavior | Prepared cel playback exists; it is not a component attachment-swap track |
| Animated part images, visibility and ordering | `TrackSchema` at `schema.ts:167` only admits transform channels | A real implementation gap, despite the broader Bible describing these operations |
| Paper-specific acceptance | Current raster crop evaluation returns UNKNOWN at `evaluate.ts:194` | Existing geometric or hash checks cannot certify the desired paper appearance |

All code paths above are under `packages/rigging/`. Resolve-to-render data flow was read,
not inferred from a type alone. The existing nine-file rigging suite ran on Node24:
90 tests passed. That is implementation regression evidence, not a perceptual verdict.

Bible v4 already requires atomic attachment/order changes at exact stepAfter event times
(around line1124), allows deliberately discontinuous loop styles (line242), and distinguishes
representation capabilities (line129). Complete those contracts when implementing the
controls. Do not present this recon as discovering entirely absent concepts in the Bible.

## Proposed Bible addendum contract: paper performance

Expose authorial intent as reviewable data. The following are conceptual fields for the
next schema proposal, **not accepted JSON keys in today's runtime**:

1. **Material and construction:** piece IDs, rigid/cut/fold policy, pivot and overlap
   relationships, approved internal seams, border treatment, front/back/facing applicability,
   and which pixels are canonical, hidden completion or newly authored artwork.
2. **Drawing selections:** a finite set of hashed images per attachment, registration and
   semantic pose IDs. Exact-time, atomic drawing/visibility/draw-list changes must validate
   the whole resulting state. Refuse missing images, conflicting writes and duplicate order.
3. **Performance style:** held versus interpolated channels, explicit pose exposure times,
   transition policy and approved motion envelope. Do not impose a global low fps or add
   undocumented resampling. Reuse exact rational time and the existing stepAfter semantics.
4. **Material restrictions:** keep full affine inheritance specified. A paper profile can
   constrain effective scale/shear or require a separately specified compensation method;
   it cannot silently reinterpret the bone equations. Turning through zero scale remains
   inadmissible; front/back swaps need their own admitted representation.
5. **Evidence and judgment:** track identity, silhouette, edge completeness, intended overlap,
   anchor/contact behavior, prop grip and pose readability separately. An intentional pose
   discontinuity is judged against the declared transition policy, not a universal smoothness
   score. Freeze the evaluated profile, art and render hashes with the result.

Boundaries to specify before implementation: no replacement keys means the static binding;
a missing referenced image refuses; simultaneous edits are one validated transaction;
empty/repeated exposure states have explicit semantics; loop endpoints follow the declared
pose/contact policy. Preserve required part visibility and narrative timing during holds.
No policy may silently downgrade an existing assertion to improve the score.

Through ZEO Runtime, Codex should inspect the same resolved draw list, selected images,
times and contacts that the renderer consumed. Optimizable leaves can include approved
pose timings, pivot offsets within declared bounds and drawing choices. Material identity,
asset provenance and protected assertions remain constraints. Before/after renders at
delivery size are essential: scalar metrics can narrow candidates but cannot independently
certify a believable sticker character. Record UNKNOWN when evidence is insufficient.

## Reinterpret the three-character experiment without rewriting its receipts

SOW20's six builds and 54 frames remain valid evidence of canonical partition, transforms
and rendering. They did not certify fluid acting or establish that cloth deformation was
necessary. SOW21's next-act emphasis on garment continuity is refined by this operator
direction: first decide whether that boundary should be a visible paper joint.

| Character | Next paper-specific question |
|---|---|
| Mator | Does a designed forearm/hand overlap make the hinge read as intentional construction while preserving the outline? |
| ProfRod | Can a complete sleeve and hand act as readable paper pieces without cloth simulation? Compare exposed seam and concealed overlap. |
| Quackster | Can complete wing/sleeve pieces preserve the layered robe design? Evaluate staff/grip binding separately; it was not animated in the prior comparison. |

Do not relabel all prior seam defects as aesthetic success. Unassigned chips, unexpected
holes and lost grip remain defects unless a specific intentional separation is authored.
Conversely, do not reject a designed joint just because it is visible. All three characters
remain unqualified for production paint and the complete motion envelope.

The next experiment should compare existing extraction, concealed paper overlaps and
visible assembled pieces across all three characters. Separate construction from timing:
first use identical poses/exposures; then compare held and selectively interpolated acting
with the selected construction fixed. Include rest, anticipation, gesture, held apex,
return and a loop boundary at actual delivery size. Proposed exposure counts are experiment
parameters, never claims about Nintendo's frame rates. No provider call is needed until
the required complete-piece inventory and reference registration are explicit.

## Reproducibility and limits

Source bytes were fetched from the two exact commits linked above on 2026-09-08.
The embedded JSON ledger records source URL, byte count and SHA256, plus hashes of the
inspected local runtime files. It lets a reviewer verify the referenced revisions without
bundling Nintendo artwork or copying the decompilation into our product.

This is a research finding and a proposed paper-performance contract. No runtime schema,
production asset, animation qualification or elder approval changed in this recon.
The source viewer was inspected, not executed against a game asset. Deliberately visible
joint construction remains our hypothesis for the next rendered comparison.

### Embedded source ledger

```json
{
  "accessed": "2026-09-08",
  "method": "Static source inspection; no ROM build or gameplay capture",
  "sources": [
    {
      "url": "https://raw.githubusercontent.com/pmret/papermario/3fcff7b4c5917d42379da34110349f23207a2288/README.md",
      "bytes": 2105,
      "sha256": "d44a9a4acfc76af145628a8aa5f5b3aa07989ebc1172a3f88d08757c0088f4cc"
    },
    {
      "url": "https://raw.githubusercontent.com/pmret/papermario/3fcff7b4c5917d42379da34110349f23207a2288/src/sprite.h",
      "bytes": 5435,
      "sha256": "6e5ade78735a77a6e3010f90ae50338af2ec35a197479ac995187720a2356e8d"
    },
    {
      "url": "https://raw.githubusercontent.com/pmret/papermario/3fcff7b4c5917d42379da34110349f23207a2288/src/sprite.c",
      "bytes": 45765,
      "sha256": "745ee7697e8302e6a2074b1827b551789269d7301e211e4fec5398061ceb844f"
    },
    {
      "url": "https://raw.githubusercontent.com/magcius/noclip.website/6b16cfda00ef5af3ee2a66d8b928bb0bf700e5b6/README.md",
      "bytes": 4244,
      "sha256": "4b8a5a1be6dde9847f75350acfe357789f076b2878815dc5a46e6aa5bcf0db7b"
    },
    {
      "url": "https://raw.githubusercontent.com/magcius/noclip.website/6b16cfda00ef5af3ee2a66d8b928bb0bf700e5b6/LICENSE",
      "bytes": 1610,
      "sha256": "5f97160a2f8c09e33a329540c9dbc7333b5ce951c7cca70b28017d2ffdf9602a"
    },
    {
      "url": "https://raw.githubusercontent.com/magcius/noclip.website/6b16cfda00ef5af3ee2a66d8b928bb0bf700e5b6/src/PaperMarioTTYD/AnimGroup.ts",
      "bytes": 49089,
      "sha256": "b1afb69ec7d07b4418a7ef523e997fee38a34a9030c663a77db1e2ad895e09c1"
    },
    {
      "url": "https://raw.githubusercontent.com/rodriveracom/ducktyper/24fd0e8721804f32bc55a38464564fecae5cc50a/packages/rigging/src/schema.ts",
      "bytes": 8924,
      "sha256": "2584dd9e07f68d757c2b503c55b8ce85219841b59310e306cc756d734ad4d9b8"
    },
    {
      "url": "https://raw.githubusercontent.com/rodriveracom/ducktyper/24fd0e8721804f32bc55a38464564fecae5cc50a/packages/rigging/src/channels.ts",
      "bytes": 4886,
      "sha256": "2dea093b4e82e107d2fd51079d0295fdeb3d73fc07852272d653dc594034e4d7"
    },
    {
      "url": "https://raw.githubusercontent.com/rodriveracom/ducktyper/24fd0e8721804f32bc55a38464564fecae5cc50a/packages/rigging/src/resolve.ts",
      "bytes": 13592,
      "sha256": "7d68b32f1dbc174badc77f4b96ebd0be68684e4f8609f589e0592d01c2f22848"
    },
    {
      "url": "https://raw.githubusercontent.com/rodriveracom/ducktyper/24fd0e8721804f32bc55a38464564fecae5cc50a/packages/rigging/src/render.ts",
      "bytes": 3394,
      "sha256": "677acd0b4ef4b89df30b4bf43e31e871bb59e5ebb667a487888abd91eae2a52f"
    },
    {
      "url": "https://raw.githubusercontent.com/rodriveracom/ducktyper/24fd0e8721804f32bc55a38464564fecae5cc50a/packages/rigging/src/evaluate.ts",
      "bytes": 10477,
      "sha256": "603d12dd5b2017afbc0bb60bbcc618b5b3b2265437471ad3f49118dad19fef2d"
    },
    {
      "url": "https://raw.githubusercontent.com/rodriveracom/ducktyper/24fd0e8721804f32bc55a38464564fecae5cc50a/packages/rigging/tests/prepared-consumer.test.ts",
      "bytes": 10430,
      "sha256": "fbf8f246114577a697858a5730200ea32ddda3038c857a1e22ee837b8b01c5eb"
    }
  ]
}
```
