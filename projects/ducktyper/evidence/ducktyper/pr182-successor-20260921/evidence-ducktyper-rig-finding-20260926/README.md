# FINDING: the rig approach we already had (org#730 Amendment 23 R2)

**Side by side:** [`rig-finding-sidebyside.jpg`](rig-finding-sidebyside.jpg) compares the approved rigs (2026-09-10/11) with today's kit v2, in the same poses.

**Stills:**
- Prof Rod, approved motion: [`stills/video-profrod-approved-smooth.jpg`](stills/video-profrod-approved-smooth.jpg)
- Prof Rod, arms-raised stress test: [`stills/video-profrod-stress-raise.jpg`](stills/video-profrod-stress-raise.jpg)
- Prof Rod, shoulder close-ups: [`stills/crop-profrod-approved-2.85s-shoulders.jpg`](stills/crop-profrod-approved-2.85s-shoulders.jpg), [`stills/crop-profrod-stress-raise-6s-shoulders.jpg`](stills/crop-profrod-stress-raise-6s-shoulders.jpg)
- The page where the shoulder mesh was introduced ("One sweater, with the articulation inside it"): [`stills/profrod-shoulder-transition-candidate-v2-fullpage.jpg`](stills/profrod-shoulder-transition-candidate-v2-fullpage.jpg)
- Mator: [`stills/video-mator-smooth.jpg`](stills/video-mator-smooth.jpg), [`stills/crop-mator-2.6s-arms.jpg`](stills/crop-mator-2.6s-arms.jpg)
- Quackster: [`stills/video-quackster-smooth.jpg`](stills/video-quackster-smooth.jpg), [`stills/video-quackster-closeups.jpg`](stills/video-quackster-closeups.jpg)

## 1. The approach: few pieces, with the smoothing done algorithmically at the joins

It is recorded in the org repo's articulated-production SOW chain (SOW-57 → SOW-122, 2026-09-10/11). The chain ends at SOW-122; nothing came after it until today's kits.

| Character | Pieces | How the limbs bend | Where the smoothing happens |
|---|---|---|---|
| **Prof Rod** | **9**: pelvis → torso → head (with neck); torso → whole sleeve → hand, ×2; pelvis → leg, ×2. No elbow, no knee. | By **drawing substitution**. The "presenting" family uses "genuinely bent sleeve drawings and open hands, not distortion of the straight sleeve" (SOW-79). | **A shoulder transition mesh** (SOW-81/82): 11 vertices and 11 triangles per side. "Torso-side vertices follow the torso, distal vertices follow the upper arm, intermediate weights blend both." The weights (armpit .85, upper interior .75, lower interior .4) were fitted by an 891-candidate search that rejects folds. The raglan shoulder stays one continuous sweater even with the arms overhead. Also: tangent-aligned contour curves at the sleeve join and neck (SOW-84/85), and a shared trouser contour and waist strip (SOW-86/87). |
| **Mator** | **11**, all clipped from **one** vector master: torso → upper → fore → hand, torso → thigh → boot. | Rigid mechanical joints. The seams sit on the robot's own bearings, rings and cuffs. | Local ownership cuts and hidden backing at the joints (SOW-105), curved wrist cuffs (SOW-111). |
| **Quackster** | **6** plus a staff: torso (with head), two whole sleeve+hand arms, tail, two feet. | The arms swing at the shoulder, and the loose sleeves hide the joint. | **SVG path warps.** Head tilt uses no neck cut: "rigid above y380, falls smoothly to zero at y480", with curves subdivided before mapping. It is baked into 11 angles × 3 eye states (SOW-119). The sleeve underarms are also warped (`sleeve-warp-v2`). |

The cardboard is one material over the composited, posed figure (SOW-97/98/100), applied to all three.

## 2. Where it lives

- **Construction instruments (org repo, on origin/main):** in `tools/stream-instruments/`:
  - `shoulder-transition-v1/player-v25.mjs` (the approved Prof Rod rig and mesh, pinned in SOW-88 at `bc6b6ff7`);
  - `open-pose-rig-v1/`;
  - `profrod-native-svg-v1/compile-scene-v2.mts`;
  - `mator-wrist-join-v1/rig-mator-v3.mts` (`b24df0f2`);
  - `quackster-expression-v1/{rig-expression-v4,head-warp-v1}.mts` (`caf90293`);
  - `quackster-loose-sleeves-v1/` (`7ae38bdc`).
- **Engine (ducktyper origin/main):** native vector `9d9b7a00`, cardboard `99c2ad48`/`127d8631`, native character `fb4b2b00`.
- **The engine has no deformation in its runtime character format.** `ducktyper-native-character/1` supports rigid parts, drawing swaps and sockets only. So the shoulder mesh survives only as a **baked 8-second clip** (`profrod-native-svg-20260910-v1/compiled-v4`), and Quackster's head warp only as 33 pre-baked drawings.
  - This is exactly why today's kit v1, rebuilt from that clip, could only turn its shoulders ±2–5°.
  - An older mesh-skinning path does exist in the engine (`ducktyper-articulated-production/1` `lbs-mesh` parts and pre-skin morphs, commits `8039fe6f`/`ca65385f`), but it was never used on the cast.

**Latest approved versions** (all private prereleases in rodriveracom/ducktyper; vault paths under `SA_Media/rigging/`):

| Character | What | Release | Vault |
|---|---|---|---|
| Prof Rod | rig, SOW-88: "now profrod is perfect" | `profrod-waist-overlap-2026-09-10-v1` | |
| Prof Rod | native cardboard, SOW-101 | `native-cardboard-layers-2026-09-10-v1` | |
| Mator | SOW-112: "accepts Mator … as perfect" | `mator-wrist-join-2026-09-11-v1` | |
| Quackster | movement, SOW-122: "yes, i approve the movement, we are aiming for smooth movement" | `quackster-expression-2026-09-11-v1` | |

## 3. Why the many-piece rig was abandoned (the record's own words)

The operator's reasons are the agent's paraphrase in the SOWs; the only verbatim operator quotes are in SOW-88 and SOW-122.

- **SOW-58**, on 16-piece kits with elbow and knee buttons: "incoherent construction… No paired protruding ends, narrow toy pegs or gratuitous buttons." SOW-59: "It is not a physical toy fitting."
- **SOW-60:** "The operator explicitly selects whole sleeves for ProfRod with shoulder and wrist articulation… remove elbow nodes from its rig."
- **SOW-77:** "Do not restart independent per-part generation." The rig-preparation recon adds: "Independently generating every limb would recreate the scale, style and cuff mismatches already seen."
- **SOW-81:** "SOW80's front overlap exposes rounded capsules rather than continuous sweater shoulders." That produced the mesh. The operator called the result "a massive improvement" (SOW-84).

**Today's kit v2 repeated each of these.** It has round joint caps, independently generated segments, and off-model scale and colour: 14 of 26 proportion measures were more than 5% off the canonical.

## 4. What the approach lacked when work stopped, and what today can add

**Lacking:**
- **No runtime rig for the mesh shoulders.** New poses need the private player and a re-bake.
- **Narrow approved ranges.** Prof Rod's shoulders reach 12° and wrists 8°. The arms-overhead frame above comes from an unapproved stress test (SOW-82), so the mesh can reach it, but that range was never approved.
- **Held head motion.** Heads switch drawings at 8 Hz; SOW-122 planned a deformation channel instead.
- **No side views or walk,** and no speech integration.
- **Arm poses.** Prof Rod has only the relaxed and presenting sleeve families.

**Today's work that carries over:**
- the 10 expression heads, which are head drawings;
- the pointing hand and the other hand drawings;
- the side-view walk as the motion reference;
- the cardboard world.

**One correction:** kits v1 and v2 used the **pre-SOW-92/94 head** (digest `bc22e3aa…`). The approved chin- and hair-corrected head is `63366545…`. The expression heads were registered to the older head, so they need re-registering or regenerating from the approved one.

## 5. For the operator to pick

- **(A, recommended) Make the approved approach a runtime rig.** Bring the shoulder transition mesh (and Quackster's path warp) into the engine's character format as a deforming part, so any pose renders live instead of a baked clip. Keep the few whole-sleeve pieces, and extend poses by drawing substitution: bent-sleeve and raised-sleeve families, plus hands. Add today's expressions (on the approved head) and side views built the same way.
- **(B) Keep baking.** Author poses in the private players and bake clips or drawings per pose, as before. Nothing new in the engine, but no live posing.
