# Paper Mario animation source reconnaissance

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** FINDING

Charter: articulated-production SOW-54. Operator direction: understand Paper Mario before redrawing ProfRod and Quackster as modular paper parts. Mator's segmentation reads well to the operator; the other two current cutout results do not. This report supersedes any interpretation of the previous delivery as approval of those cutout designs.

## Finding

The source supports a combination of hierarchical transforms, authored pivots, discrete drawing changes, visibility changes, and optional deformation. It does **not** establish a universal low animation frame rate or prove that every Paper Mario character is assembled from independently movable limb stickers. The practical direction for DuckTyper is to author the parts and poses deliberately, then control their exposure timing. Lowering the sample rate of rotations on pieces extracted from a fused illustration is insufficient.

The DIY interchangeable-parts requirement comes from the operator. It is a DuckTyper design objective informed by this reconnaissance, not an asset-authoring pipeline proven to have been used by Nintendo.

## Ground and verification boundary

Source checkout: `/Users/rodbot/code/rodriveracom/noclip.website`, clean `main`, commit `6b16cfda00ef5af3ee2a66d8b928bb0bf700e5b6`. All `N:` references below mean a path under that checkout at this commit. `O:` references mean the private org worktree at `9bff8310d06de8b4dfd942a5281d1ee992ffea1b`. Product profile: DuckTyper `fbc2086f55cc7efe76b067ad34861c4a75099f07`.

Method: read parsers and samplers, trace their callers through scene loading and draw submission, inspect actual DuckTyper moment data, and inventory local noclip data. No noclip source, dependencies, or game assets were modified. No original game render or original character animation asset was evaluated. Source presence and a connected code path are recorded as static evidence, not runtime certification.

The target `data/` contains only `.gitkeep` and `Examples/mandrill.jpg`. There is no `node_modules` directory. Development data resolves to `/data`; production uses `PUBLIC_STORAGE_URL` (`N:src/DataFetcher.ts:11`). This establishes that the examined checkout has no local Paper Mario animation data; it does not establish absence elsewhere on the machine or on the network. Per-character part counts, texture artwork, authored key intervals, and perceived cadence remain unmeasured.

## Four viewers, different evidence

| Viewer | What is connected in this checkout | Limit for this investigation |
| --- | --- | --- |
| The Thousand-Year Door | `Scenes_PaperMarioTTYD.ts:56` creates `AnimGroupDataCache`; event handler `evt.ts:1284` spawns `MOBJ_SaveBlock` and plays `S_1`; `render.ts:628` submits MOBJ instances. | Repository-wide call-site search finds this save-block spawn as the sole external `spawnMOBJ` call. It does not demonstrate a complete animated Mario/NPC population. `evt_npc_glide_position` stops at `evt.ts:1294`. |
| Super Paper Mario | `Scenes_SuperPaperMario.ts:27` loads map geometry/textures; line 54 installs the shared AnimGroup cache; line 55 starts world animations. | Cache installation alone does not instantiate characters. This scene constructor has no MOBJ spawn or event manager setup. Shared parser support, including SPM comments, is stronger evidence than claiming character playback is wired here. |
| Paper Mario 64 | `scenes.ts:325` loads map textures, map shape, and map-event overlay into the model-tree renderer. | `GetNpcAnimation` writes constant zero at `scenes.ts:237`. Smooth/stepped texture panning at lines 242/250 concerns map textures. This is not a usable implementation of N64 limb or character-cel animation. |
| The Origami King | NPC ELF definitions resolve model BFRES and textures at `scenes.ts:339`; configs select animations; `createScene` creates model renderers at line 548 and attaches instances through `patchLevelObjectRenderers`. Renderer invokes skeleton, visibility, and texture animation at `render.ts:272`. | Contains real NPC loading and selected animation paths, with hardcoded configs and documented omissions. It remains a viewer implementation, not the original game engine. |

All four are registered through `src/main.ts` (imports at 26, 27, 35, 117; scene groups at 158, 168, 194, 243).

## TTYD / SPM AnimGroup: how parts move

### Construction and data flow

`N:src/PaperMarioTTYD/AnimGroup.ts` is the central file.

1. `requestAnimGroupDataInternal` at line 1023 fetches an animation group from `<base>/a/<name>`, parses it, and fetches its companion TPL texture archive using `texFilename`.
2. Shape parsing at line 243 builds named geometry and draw batches. These are textured meshes; the implementation does not require every shape to be a rectangular sprite or one anatomical limb.
3. Group parsing at line 393 reads a named hierarchy: first child, next sibling, shape index, visibility index, transform-node index, and scale-compensation flag. A group can have no shape and still parent children.
4. Instance construction at line 838 allocates shapes and mutable animation state. `MOBJ.init` at `N:src/PaperMarioTTYD/render.ts:492` connects the cache result to the instance; `setAnim` and `prepareToRender` connect a requested animation to actual evaluation.
5. `prepareToRenderGroup` at line 967 gates a group by visibility, computes its local matrix, multiplies by the parent matrix, draws its bound shape, and recursively visits children and siblings. An invisible parent suppresses its children. The traversal starts from the last group with the instance's model matrix at line 1004.
6. Shape submission at line 661 binds the selected texture and the resulting model/view matrix, then submits draw calls at line 705.

This is concrete support for a parented paper rig. It is not evidence that the parser automatically discovers joints in a finished illustration.

### Pivots and rigid motion

`computeNodeMatrix` at line 734 reads 24 authored components: translation; scale; two sets of rotations; rotation and scale centers; and rotation and scale pivot offsets. It applies rotation about the supplied center, includes separate scale-center treatment, and optionally compensates for parent scale at line 782. Rotation set 1 receives a factor of two at line 774; that is a format-specific detail, not a DuckTyper tuning value.

Consequences: an attachment needs a stable local coordinate system and pivot. Parent motion naturally carries children. Moving a hand or sleeve without its designed attachment geometry cannot be repaired by interpolation alone. Positive overlap behind the receiving part is a DuckTyper authoring recommendation; no universal overlap amount is encoded in this parser.

### Timing is selected per channel

| Channel | Actual implementation | Implication |
| --- | --- | --- |
| Playback clock | `animTime += deltaTime * 60 / 1000`, line 1000; floating-point times, no global `floor` here. | 60 animation units per second is a timebase, not evidence of 60 distinct drawings or a mandatory 6/12 fps style. |
| Transform node | Signed delta plus tangents, lines 513–522. Ordinary updates use a cubic Hermite expression at lines 926–932. | Smooth transformation is supported. A paper look cannot be attributed to the absence of interpolation. |
| Instant transform | A stored outgoing angle of 90 becomes `Infinity` at line 521; line 920 applies the full delta without blending. | An authored channel can jump. Specifically, the evaluator applies this next-key delta during the active interval, even at interpolation fraction zero; do not silently translate it into an end-of-interval hold convention. |
| Texture identity and UV translation | Updated only when `t >= 1`, lines 895–905; selected texture becomes base index plus animated index at line 688. | Drawing and texture changes are discrete. No crossfade is performed by this path. |
| Visibility | Applied inside the same stepped block, lines 907–912; controls traversal at line 971. | Alternative shapes/groups can appear and disappear at authored boundaries. |
| Vertex position and normal | Delta multiplied by interpolation fraction, lines 874–892; refreshed geometry uploaded at line 981. | Mesh deformation also exists. The format is not exclusively rigid paper pieces. |

At line 937 evaluation resets to the base and reapplies accumulated deltas, then evaluates the enclosing interval. A single-key animation applies directly. Loops use the asset's start/end range; non-looping evaluation clamps to `timeEnd - 0.01`. These details matter for a faithful inspector, but should not be copied into DuckTyper as undocumented endpoint behavior.

A separate world/map animation implementation exists in `N:src/PaperMarioTTYD/world.ts:1089`: `k0.step` holds the old value, otherwise Hermite interpolation runs. `MeshAnimator` samples translation/rotation/scale at line 1103. This has different step semantics from AnimGroup's instant-delta branch. Super Paper Mario's `playAllAnimations` calls into this world path; an animated scenery object must not be mistaken for character-rig evidence.

### Paper surface, depth, and turning

Shapes carry cull mode (`AnimGroup.ts:353`) and use alpha testing, opaque rendering, or alpha blending according to display mode (`:621`). Shape depth is derived from its model matrix (`:667`), with GPU depth state and render layers. Hierarchy traversal alone is not a complete painter's-order contract.

The inspected AnimGroup draw path uses the actual model/view transform (`:680`). It does not apply an automatic camera-facing character billboard or generate a generic sticker outline/shadow. Three-dimensional node rotations can orient geometry, but the exact Mario turn/flip construction is not established without animation assets. Do not claim that a scale-X squash or a specific flip duration was extracted from this repo.

## Origami King: drawing replacement matters too

### A concrete paper-NPC configuration

`N:src/PaperMarioTheOrigamiKing/model_config.ts:15` defines `PERA_SHAPE` as a single named shape, `Pera01_Shape__Mt_Pera`. The shared config at line 36 pairs this whitelist with skeletal animation and texture-pattern animation both named `NML_Stand_1`. It applies to many `P_` models including `P_KNP`, `P_LUG`, and `P_PCH`. The explicitly commented paper-NPC section at line 227 also pairs named stand/talk/walk animations with texture-pattern tracks.

The whitelist is actually applied in `render_data.ts:423`; it is not an unused label. A selected shape may still contain many vertices, multiple skin influences, and detailed texture content. A single shape name does not prove a single rigid quad or tell us which body parts are painted into each texture. It does disprove the assumption that this viewer always needs a separately submitted shape for every visible limb.

### Complete static trace

NPC data ELF → model file resolution (`scenes.ts:339`) → BFRES parse and `loadBFRES` (`:366`) → model config and `OrigamiModelData` (`:74`) → named skeletal/visibility/texture animation selection (`render_data.ts:244`, `:258`, `:315`) → filtered shapes (`:423`) → model renderer instances (`scenes.ts:548`, `:217`) → `runSKA` / `runBVS` / `runTPA` (`render.ts:272`) → shape uniforms and GPU submission (`render.ts:670`). Texture-pattern names also drive loading of required NPC textures at `scenes.ts:388`.

The skeleton uses parented scale/rotation/translation and bind-pose matrices (`render_data.ts:450`, `:466`). The shader accepts rigid and weighted skinning (`shader.ts:153`), including up to four influences in this implementation. Paper-looking characters therefore need not imply rigid geometry everywhere.

### Cadence and implementation limits

- `render.ts:145` uses `FRAME_TIME = 0.03`, giving 30 animation units per second when multiplied by millisecond delta time. Skeletal updates are gated on the integer frame changing (`:353`), but curve evaluation receives the fractional time and uses cubic interpolation (`:493`). This is not a clean universal fixed-step pose sampler.
- Bone visibility looks up authored integer-frame entries (`:365`). Texture patterns replace a mapped texture when an authored frame is encountered (`:381`), with an explicit first-frame fallback. Neither is a texture crossfade.
- These lookups use the current integer frame; the inspected code does not replay every crossed visibility/texture event. Frame skips are a viewer caveat, not an intentional paper-motion recipe to copy.
- NPC placement currently comments out authored rotation (`scenes.ts:224`), and conditional NPC rotation is a TODO (`:497`). This is poor evidence for reconstructing original-game turning behavior.
- `patchAltTextures` fixes a selected level model's texture state to frame zero and disables that model's texture animation (`scenes.ts:429`). Its caller is the alternate-level-texture branch (`:528`), described there as desert day/night variants. This is **not** a global disabling of NPC animation.
- Config and TODO comments acknowledge animation-selection, shape, bbox, and skeleton limitations (`scenes.ts:470`). No viewer quirk is being certified here as Nintendo's intended animation.

## Why the present DuckTyper study needs a different construction pass

`O:tools/stream-instruments/dtp4-limb-style-build-v7.mts:35` selects exactly two parts attached to `proximal` and `wrist`. Lines 38–54 transfer existing pixels or duplicate opaque overlap pixels; they do not draw missing anatomy or complete clothing surfaces. Line 57 adds paper appearance only to those limb drawings.

The gesture envelope is smoothstep (`:18`). In the cutout variant only its input samples are held in pairs (`:59`); at the profile's 12 fps this gives a nominal six limb samples per second. Both variants use `stepAfter` tracks (`:65`), so even the natural study is a sampled smooth envelope, not a claim of continuously evaluated natural motion. The original `standing-life` performance is explicitly retained at line 67.

Actual speech-source JSON was inspected at `/Users/rodbot/Documents/SA_Media/rigging/dtp3-20260908/standing-cast-v5/<character>/speech/moment.json`:

| Character | Standing angle keys | Adjacent angle changes | Adjacent floor-compensation changes |
| --- | ---: | ---: | ---: |
| ProfRod | 187 | 63 | 63 |
| Quackster | 55 | 15 | 14 |
| Mator | 76 | 33 | 32 |

All use `stepAfter`, 48,000 ticks/second, and 4,000 ticks between keys: a 12 fps grid. Not every key changes. The paired-limb exposure rule does not govern these body tracks. This is a concrete mechanism for a difference in body/limb cadence, not proof that it alone caused the operator's visual rejection. The other directly established issue is that the source-piece operation preserves pixels rather than authoring independently complete parts. The perceptual verdict remains the operator's: ProfRod and Quackster are not good enough.

## Construction and motion direction for the next study

These are DuckTyper design recommendations, not claims about unseen Paper Mario assets.

### Author a parts kit before a performance

For each character, deliver an exploded sticker sheet and an assembled neutral pose. Every movable piece must remain a complete drawable shape when isolated. Record part ID, side, compatible parent/socket, pivot in source pixels, canvas registration, drawing variants, stacking order, and the overlap area intended to remain hidden. Swapping a drawing must not shift its attachment point. Interchangeability means compatible variants at declared sockets, not that every arbitrary character's limb fits every other body.

For **ProfRod**, draw a coherent torso/coat body, separate sleeve or arm pieces with completed attachment ends, and alternate hands. Draw the head/neck connection and any clothing cover pieces deliberately so a shoulder turn does not expose a cut from the original flattened illustration. Use a complete bent-arm replacement where rotating a straight cutout would destroy the sleeve silhouette.

For **Quackster**, resolve the hood/head/torso boundary before moving the arm. The hood must remain owned by its intended piece through every pose, and the wing/arm attachment must read as intentional. Author complete alternative wing/hand gestures and feet where articulated. The exact anatomical grouping is chosen from the character's approved design, then judged in the exploded and assembled views.

For **Mator**, retain the operator-accepted mechanical segmentation as the reference for clear boundaries. Add compatible pose drawings as needed; do not impose human elbow anatomy on its mechanism.

A DIY sticker treatment can use visible borders and slight overlap depth, but a border around an arbitrary crop is not a completed part. Border width and which seams remain visible are artwork decisions; outlining every facial subpart separately can break the assembled character's readability.

### Choreograph held poses across channels

Represent each gesture as authored poses with durations and explicit transition choices: hold, instant replacement, or a brief interpolated move. Coordinate torso, head, proximal limb, wrist/wing, feet, and drawing-state changes; do not leave the body on an unrelated smooth sway beneath held limbs. Keep facial drawing switches discrete and timed to the performance. Preserve the audio clock independently of visual exposure timing.

Use rigid transforms for pieces intended to read as paper. Prefer alternate drawings for large bends and silhouette changes. Reserve mesh bending for deliberately designed folds or a separately evaluated natural-motion variant. Keep natural movement and cutout movement as explicit alternatives over compatible artwork and the same performance intent, as already requested by the operator.

Do not set a project-wide 6 fps rule from this source audit. Vary authored hold lengths and short transition lengths in controlled comparisons; label them study parameters. They are not measured Paper Mario values.

### Review and mechanical acceptance

1. Exploded and assembled stills: every movable piece has a complete contour; sockets and intended overlaps are inspectable.
2. Isolated shoulder, wrist/wing, head, and foot movements: no holes, duplicated outlines, wrong ownership, clipped attachment, or unintentional order changes at the extremes.
3. Replacement poses: identical socket registration for compatible drawings; no pop caused by mismatched canvases.
4. Exposure ledger: body/limb pose holds and deliberate exceptions are visible by channel; audio duration and speech timing remain intact.
5. Boundary behavior: first pose, final rest, loop wrap, single pose, hidden parent, missing drawing, and crossed events have explicit behavior. Missing required artwork fails clearly rather than silently disappearing. Seek and sequential playback must resolve the same state; do not copy the viewer's skipped-event limitation.
6. Operator renders: exploded kit, assembled rest, held pose sequence, and natural/cutout comparison at normal speed. Mechanical checks cannot declare the paper feel accepted.

Next production artifact: original ProfRod and Quackster parts sheets and a controlled pose study, with Mator as the clear-joint comparison. This recon does not yet approve new artwork or commit a new shared rig schema.

## Reproducibility

The adjacent `paper-mario-animation-recon-evidence-v1-2026-09-09.json` pins inspected source files and the three actual DuckTyper moment inputs by SHA-256. The noclip checkout was clean at entry and after inspection. No target build or game render was run; source-level conclusions above are bounded accordingly. General source-reading errors (a shell glob and a misplaced relative search) were corrected using explicit paths and bounded output; neither was counted as evidence of missing implementation.
