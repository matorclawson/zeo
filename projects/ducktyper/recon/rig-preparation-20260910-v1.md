# ProfRod: prepare the drawing for movement
**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** FINDING

The next production approach should begin with an open construction pose and complete overlapping layers. The original canonical image remains the identity reference. A newly generated pose is a candidate until approved; it cannot approve its own resemblance.

The operator's latest verdict supersedes SOW76's pending-review state: the previous animation is partially better, but moving contours still look cropped or chopped. Its 48 checks did not establish perceptual success.

## What the sources establish

**Spine, the game-animation asset workflow.** Its official art-preparation guide recommends drawing concealed portions, rounded overlapping joint ends, relatively straight bendable assets, and separate layers for independently moving elements. Outlined limbs require deliberate continuation of their lines through intersections. These are authored-image requirements, not consequences of better fitting. A diagonal assembled pose and efficient atlas packing are separate concerns: extracted assets can be stored upright with an inverse placement transform. [Esoteric Software, March 2025](https://us.esotericsoftware.com/blog/How-to-cut-your-assets-for-animation)

**Live2D, moving a finished illustration.** Its official tutorial explicitly connects missing hidden artwork with disconnected movement. It recommends completing concealed regions while preparing the illustration, including extra neck surface behind the face, and permits preparing layers during drawing. Its general arm example separates upper arm, forearm and hand. ProfRod's approved whole-sleeve preference is our narrower paper-animation design, not a requirement from this tutorial. [Live2D illustration processing](https://docs.live2d.com/en/cubism-editor-tutorials/psd/)

**Unity, 3D humanoid rigging.** Unity requires a proper T-pose for its humanoid Avatar setup. This is a skeleton mapping/retargeting contract. It does not establish that a flat outlined sticker should be painted with horizontal arms. A complete 3D model already contains surfaces that a single 2D illustration omits. [Unity humanoid configuration](https://docs.unity3d.com/Manual/ConfiguringtheAvatar.html)

**Paper Mario TTYD, implementation rather than imitation.** The local noclip checkout is pinned to `6b16cfda00ef5af3ee2a66d8b928bb0bf700e5b6`. In `src/PaperMarioTTYD/AnimGroup.ts`, vertex positions/normals update at lines874–893. Texture-index and visibility changes apply after a keyframe is reached at lines895–914. Node channels use deltas and Hermite interpolation at lines916–933; the scene walks a parent/child transform hierarchy at lines967–995. Line1000 advances animation time in 60-unit seconds. This supports a mixed vocabulary of deformation, transformation and stepped appearance changes. It does not prove that every Paper Mario action is sampled at six poses per second, or reveal the original artists' bind poses. This finding concerns TTYD's decoded animation path, not every entry in the series. [Pinned implementation](https://github.com/magcius/noclip.website/blob/6b16cfda00ef5af3ee2a66d8b928bb0bf700e5b6/src/PaperMarioTTYD/AnimGroup.ts#L874)

## Which pose to choose

These are project recommendations inferred from those requirements and our observed failures, rather than a universal ranking published by a vendor.

| Source pose / asset form | Useful property | Main cost | Decision for this cast |
| --- | --- | --- | --- |
| Arms against torso | Familiar compact standing silhouette | Hides torso sides and inner sleeves; cutting cannot recover concealed paint | Keep for identity and final idle comparison |
| Relaxed A-pose | Separates arm silhouettes while staying near ordinary standing gestures | Shoulder attachments still overlap; they must be completed | Use for the assembled construction reference |
| Horizontal T-pose | Clear limb separation; useful for specified 3D rigging contracts | Larger shoulder rotation to reach arms-down; sleeve silhouette may need replacement | Optional calibration pose, not default sticker art |
| Bent elbows, crossed arms, hands on hips | Strong acting pose | Self-occlusion and baked-in bends make reuse harder | Use as independently authored performance targets |
| Three-quarter or foreshortened pose | Establishes a directional view | A single plane cannot rotate into missing side/back art | Author a separate view family when needed |
| Complete parts in separate layers | Each part can expose its own finished surface | Requires hidden-surface authoring and validated assembly | Actual production source; complements the A-pose |

For ProfRod, start around **35 degrees from the downward vertical** for each arm; the useful requirement is a visible gap, not an exact angle. Keep shoulders level, torso upright, the original head-to-body ratio, hands wholly clear of the sweater and waist, a visible neck, the entire sweater hem, and separated feet. Sleeves should be straight enough to rotate without a baked-in elbow gesture. This is near the intent of the operator's 4.38-second example, with more separation.

## Style and layer contract

For the paper option, retain the bold outline and compact body. Use one whole sleeve per side, plus a separate hand, as the operator requested. Conceal the attachment inside a completed shoulder shape; do not add mechanical pins. The sweater torso must contain the chest and sides without duplicating sleeve silhouettes. The neck, waistband, hips, inner legs and cuffs need paint extending behind their occluders.

For the natural option, the same completed artwork can supply meshes and smooth motion. Mesh deformation has a limited useful range for thick outlines, lettering and faces: it must not stretch “Rod” or turn sleeves into rubber. Strongly bent arms, turns and changes of hand silhouette need additional drawings. A layer-order change must be deliberate; wrist ownership must not flip because a sorter changes its answer.

An exploded sheet is a useful inventory, but should be derived from one coherent construction master. Independently generating every limb would recreate the scale, style and cuff mismatches already seen. An assembled PNG also does not contain two complete overlapping shoulder surfaces; opening the arms reduces the missing area rather than eliminating it.

## Prototype and direct observations

The study includes the untouched original, the previous movie at4.38 seconds, and two built-in image-generation candidates. Candidate1 opens the arms but lengthens the trouser region and contains a painted checkerboard. PNG inspection confirms it has three channels and no alpha. It is retained as a failed intermediate.

Candidate2 explicitly asks for shorter trousers and a plain white backdrop. It shows open underarm gaps and hands clear of the hips. It is an opaque illustration reference, not a transparent sprite or a layered parts kit. The face, line work and cloth have been regenerated; exact canonical pixel preservation is not claimed. The original remains unchanged. Both complete prompts are in `prompts-v1.json`.

Candidate2 is sufficient to make the proposed pose concrete for review. Its shoulder reconstruction, hidden surfaces and motion behavior remain unproven. No new animation or source video was generated from it in this study.

## How to evaluate the next kit without repeating the failure

1. Preserve an immutable approved identity reference and record any approved construction pose separately. Compare face, hair, lettering and proportional landmarks in corresponding coordinates. Whole-image pixel error between different poses is not a meaningful identity score.
2. Retain source-to-layer mappings and label newly authored hidden regions. Round-trip the assembled layers against the construction reference. That proves extraction/assembly consistency, not that the generated character is faithful.
3. Inspect shoulder, cuff, neck and hem contours over the complete intended motion interval. Positive alpha overlap alone is insufficient: the last candidate had connected pixels and still looked chopped.
4. Use independently authored held-out performance targets at arms-down, open-arm and gesture extremes; include transitions and both wrist directions. Calibrate pivots against those poses. Do not use the rig's own output as the expected answer.
5. Apply the issue672 separation of image-fit status, rig status and next action. A good static fit with bad motion calls for asset revision or representation change, not a lower acceptance threshold. Store the failing frame, affected region and proposed correction.
6. Begin with ProfRod, the strongest failure case. Transfer the construction rules to Quackster's glove/cuff geometry and Mator's mechanical joints only after this approach survives motion. Their individual proportions remain character-specific.

The current deliverable is research plus an authored pose candidate. Production rig acceptance remains open. This records an upstream change in asset preparation; it does not claim the old rig's motion defect has already been fixed.
