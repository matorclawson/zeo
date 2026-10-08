# Prof Rod native character kit v1 (2026-09-26)

`character.json` is Prof Rod as a `ducktyper-native-character/1` kit: one view, `canonical`, facing `front`. It is built only from existing approved geometry: the 26 compiled-v4 part trees are carried over verbatim, and each drawing re-expresses compiled-v4 frame geometry in its own part's coordinates. No new art was drawn and no billed API was called. Qualification is UNKNOWN until the operator reviews it.

## What was built

- **Parts (22), parent-first.**
  - Articulated: `pelvis` (root), `torso`, `head`, `sleeve-r/l`, `hand-r/l`, `leg-r/l`.
  - Paint layers: `*-bk` backings.
  - Joint covers: `waist`, `transition-r/l` (the raglan shoulder), `neck`.
  - Paint order follows compiled-v4's two passes.
- **Drawings (33).** Sleeves, hands, backings and transitions come in `relaxed` and `present` families. The head has a `head-blink` variant.
- **Joints.** The pivots come from `profrod-open-pose-rig-20260910-v1/build-v3/kit.json`. They reproduce every compiled-v4 frame hierarchy with an error of 3e-13.
- **Material.** `cardboardMaterial` is `{depth 12, core #c6ab7c, coreFraction 0.55}`, the same as Mator.
- **Rebuild.** `node tools/build.mjs <dir> && node tools/sheets.mjs <dir>`, with the engine at comic-h5-reading-order (d4640afb), read-only.

**Construction decision.** compiled-v4 builds the shoulders with a deforming mesh, which a rigid kit can't express. The sleeve and its transition therefore rotate together about the neck end of the raglan seam, (535,525) and (719,525). This keeps the neck junction and the outer contour continuous. The torso's under-fill was widened slightly behind the transition; the rest pose is unchanged.

## Verification

- **Schema and player.** Schema parse OK. The player admits all 59 assets, digest-checked.
- **Socket error.** At most 2.5e-13 over 720 samples, against a 1e-8 threshold.
- **Actions.** Every action compiles into a scene the playback admits.
- **Rest identity against compiled-v4 frame 0.** 0 of 1,048,576 pixels over threshold 24, with a mean absolute difference of 0.000027. With cardboard added, 4.0% of pixels differ, from the rim and grain only.

## Joint limits (degrees; positive = clockwise)

| Joint | Clean range |
|---|---|
| neck | -2 … +5 |
| waist | -3 … +3 |
| shoulder-r / l, relaxed | -5 … +4 / -4 … +5 |
| shoulder-r / l, present | -5 … +2 / -2 … +5 |
| wrist-r / l, relaxed | -20 … +30 / -30 … +20 |
| wrist-r / l, present | -10 … +15 / -15 … +10 |
| hip-r / l | -1 … +3 / -3 … +1 |

Each joint was swept alone and inspected at 2.5–3× zoom. Evidence for each sweep is in `limits.json` and `evidence/`.

## Pose library

- **Built as asked:** `rest`, `present`, `point-left` and `point-right` (as an open-palm present), plus a bonus `blink`.
- **Approximated:** `explain`, `shrug`, `lean-in`, `wave`.
- **Not possible as specified:** `think` (hand to chin) and `celebrate` (arms up).

## What the current parts cannot do, and why

- **Raised arms.** The approved shoulder is a raglan transition that compiled-v4 deformed as a mesh; a rigid piece can only follow the sleeve a few degrees. It needs new shoulder art with a round cap that pivots cleanly, or skinning in the engine.
- **Hand to chin.** There is no elbow: each sleeve is one rigid tube.
- **Pointing.** There is no pointing-finger hand drawing.
- **Leg poses and walking.** The hips have about 4° of clean range, because the pelvis and leg outlines are separate rigid contours.
- **Other views.** The kit is front view only.

**Next (operator direction, 2026-09-26):** rig-ready parts for the canonical front. Split the sleeves into upper arm and forearm with round shoulder and elbow caps, add a set of hand drawings, and split each leg into thigh and shin with round hip and knee caps. Then kit v2, with wide joint ranges, the expression heads, and the side view.
