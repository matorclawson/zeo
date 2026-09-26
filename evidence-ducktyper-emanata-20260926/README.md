# Emanata layer for the DuckTyper cast — Prof Rod first (org#730 Amendment 25 H2.2)

Signs of feeling (sweat, tears, hearts, Zs, grawlixes and the rest) drawn as clean vector in the approved head's style: flat fills, a bold near-black outline, the head's own palette plus a small sign palette (water blue, gold, bile green, heat orange). Each sign is anchored to **head landmarks**, so an emoji like 😅 resolves to an existing head plus a sign.

**Qualification: UNKNOWN until the operator reviews.** Nothing here is self-approved.

## How it is built

- **No raster art.** The signs are procedural or geometric SVG written in code (`tools/emanata-lib.mjs`, `tools/signs.mjs`, `tools/accessories.mjs`). There are no generated images and no billed API calls.
- **Native vector.** Each sign is a tree of native-vector nodes (`g`, `path`, `circle`, `ellipse`, `polygon`, `polyline`, `rect`) that stays inside the engine's allow-list (`packages/rigging/src/native-vector.ts`, read only).
  - The allow-list has no `stroke-dasharray` and no text. So the dotted outline is made of circles, and the grawlix symbols are drawn shapes.
- **Inside the head asset.** The sign nodes are added to the head asset's tree after the head paths, in the head.svg 2048×1804 frame. The sign moves with the head, and the scene's single cardboard material wraps it. Floating signs (zzz, hearts, heat, burst) get the same paper edge.
- **Engine checked.** Every composed head is a drop-in for asset `asset-dea0a5c2…` in the approved paper scene. Each one passes engine admission and digest verification (`createNativeVectorPlayback`), and is rendered from `sample(0).svg`.
  - Engine: `comic-h5-reading-order` worktree, read only. Rest frame 0, final cardboard look.
  - Host: macOS, Chromium via Playwright. This is a local render, not the server pipeline.

## Landmarks (`landmarks.json`, `landmarks-preview.png`)

Landmarks are measured on the approved `head.svg` (sha256 `bf8f5980…`, scene asset `sha256:63366545…`) in its 0 0 2048 1804 frame.

- **Path boxes.** All 31 path bboxes were measured with `getBBox` and are listed in `pathBoxes`.
  - Skin: paths 14, 19, 22, 26 (22 and 26 are the skin inside each lens).
  - Eyes: 23–29. Mouth: 15–17. Brows: 20 and 21.
- **Read by eye.** Landmarks that are not a path box were read off a 100-unit grid render and are marked "read". Jaw-edge points were sampled from skin path 14.
- **Left and right.** L and R are the **viewer's** left and right.
- **Unit.** 1 unit = interocular distance / 514. For Prof Rod the unit is 1.
- **Head shapes.** `landmarks.json` also carries the head geometry some signs need: the silhouette `d`, the lens `d`s, and silhouette samples every 60 units.
- **Scene limit.** In the approved scene, a neck notch clips the head part below the chin curve for x≈762–1401. Signs avoid that area.

| Landmark | x, y | How |
|---|---|---|
| `crown` | 1040, 43 | top of path 0 (outline) bbox y=43.3; x read at the highest outline point |
| `aboveHead` | 1040, -90 | crown − 133 (one brow-height) — origin for floating signs (zzz, burst, heat) |
| `hairline` | 1200, 500 | read: top of forehead skin (path 19 top y=472.5) between the bangs |
| `foreheadCentre` | 1190, 560 | read: centre of the skin band between hairline and brows |
| `glabella` | 1200, 690 | midpoint between brow boxes 20 and 21 |
| `temple.L` | 655, 770 | read: skin between the hair and the left lens |
| `temple.R` | 1610, 700 | read: skin inside the right face edge, above the right lens |
| `brow.L` | 912.3, 666.7 | path 20 bbox |
| `brow.R` | 1476.9, 654.7 | path 21 bbox |
| `eye.L` | 940.9, 964.4 | path 23 (white) bbox; pupil path 25 |
| `eye.R` | 1454.9, 950.6 | path 27 (white) bbox; pupil path 29 |
| `lens.L` | 933.5, 980.4 | path 22 = skin inside the left lens (glasses inner edge) |
| `lens.R` | 1486.8, 966.1 | path 26 = skin inside the right lens |
| `cheek.L` | 740, 1290 | read: skin below the left lens, left of the mouth |
| `cheek.R` | 1545, 1300 | read: skin below the right lens, right of the mouth |
| `noseTip` | 1290, 1250 | read: lowest point of the nose hook (black stroke in path 0) |
| `nostril` | 1215, 1240 | read: inner end of the nose hook |
| `mouth` | 1157, 1434.5 | path 15 (mouth outline) bbox |
| `mouthCorner.L` | 915, 1322 | read: left end of path 15 |
| `mouthCorner.R` | 1405, 1335 | read: right end of path 15 |
| `chin` | 1151, 1700 | skin path 14 lowest boundary sample (1151,1717) less 17 |
| `ear.L` | 470, 1180 | read: left ear bump (skin x≈385–560, y≈1090–1330) |
| `ear.R` | 1740, 900 | read: right ear nub beside the right lens |
| `jaw.L` | 740, 1560 | read: left jaw outline, above the neck notch |
| `jaw.R` | 1480, 1590 | read: right jaw outline |
| `faceCentre` | 1180, 1080 | centre of the skin union (paths 14,19) |
| `jawEdge.L1` | 570, 1365 | skin path 14 boundary sample (598,1349) pushed 32 units out along the normal = outer half of the jaw outline; slope = dy/dx of the boundary |
| `jawEdge.L2` | 683, 1538 | skin sample (707,1516) + 32 along the normal |
| `jawEdge.Lm` | 617, 1455 | skin sample (644,1438) + 32 along the normal (round 2) |
| `jawEdge.Rm` | 1594, 1538 | skin sample (1568,1520) + 32 along the normal (round 2) |
| `jawEdge.R1` | 1638, 1466 | skin sample (1609,1452) + 32 along the normal |
| `jawEdge.R2` | 1522, 1618 | skin sample (1501,1594) + 32 along the normal |

### Sign format (`signs/<kind>.json`)

A sign file has four parts:
- `placements[]`: each placement is `{shape, anchor, offset, rotate | aim, scale, flipX}`. `aim` turns a drop's tip toward another landmark.
- `shapes{}`: native-vector trees in sign units, with the origin at the anchor.
- Two special placements: `headShape` repaints a named head region (for example, it erases an eye inside the lens before heart eyes are drawn). `along` repeats a shape along the silhouette samples.
- `resolved.tree`: the Prof Rod result.

`compose(landmarks, sign)` in `tools/emanata-lib.mjs` does the resolution. Another character supplies its own `landmarks.json` with the same names, its `shapes` and silhouette samples, and a `unit`.

Each sign also has a `signs/<kind>.preview.svg`. `sign-catalogue.png` shows every sign alone on the head silhouette; the catalogue is rasterised by librsvg, not by the engine.

## Signs and their Walker terms

The terms come from Mort Walker's *The Lexicon of Comicana* (1980). The fit column means:
- **exact**: the sign is Walker's coinage.
- **family**: an adaptation of a Walker form.
- **none**: the sign is not in the Lexicon.

The terms were given from knowledge of the book. The text itself was not re-checked in this session. The spurl/squean attribution in particular should be confirmed.

| Sign | Walker term | Fit | Used by |
|---|---|---|---|
| `cloud-puffs` | briffits (as a cloud bank) | family | 😶‍🌫️ |
| `crack-lines` | none (crack lines) | none | 🫫 |
| `dollar-eyes` | symbolia ($) | exact | 🤑 |
| `dotted-outline` | none (vanishing outline) | none | 🫥 |
| `drool` | none (drool) | none | 🤤 |
| `exhale-puff` | briffit + hites | family | 😮‍💨 |
| `grawlix` | grawlix (with jarns, nittles) | exact | 🤬 |
| `head-burst` | solrads + burst (explosion) | family | 🤯 |
| `heart-eyes` | symbolia (hearts as eyes) | family | 😍 |
| `hearts` | symbolia (hearts) | exact | 🥰 |
| `heat-waves` | indotherms | exact | 🥵 |
| `icicles` | none (frost & icicles) + agitrons (shiver) | none | 🥶 |
| `kiss-heart` | symbolia (heart) | family | 😘 |
| `melt-drips` | none (melt drips) | none | 🫠 |
| `plewds` | plewds | exact | 😅😰🥵😓😥 |
| `shake-lines` | agitrons | exact | 🫨 |
| `snot-bubble` | none (snot bubble) | none | 😪 |
| `spiral-eyes` | spurls / squeans family (spiral in the eye) | family | 😵‍💫 |
| `star-eyes` | symbolia (stars as eyes) | family | 🤩 |
| `steam` | briffits (as nose puffs) | family | 😤 |
| `tear-streams` | none (plewd-form streams) | family | 😭 |
| `tear` | none (tear drawn as a plewd-form drop) | family | 🥲😢 |
| `tears-of-joy` | plewds (tear variant, squirting) | family | 😂🤣 |
| `vomit` | none (vomit) | none | 🤮 |
| `zzz` | symbolia (Zs) | exact | 😴 |

Variants: `plewds:single` (one drop hanging on the temple, used by 😥) and `plewds:forehead` (used by 😓).

## Composed emoji heads

The sheet is `composed-emoji-heads.png`, and the legibility sheet is `legibility-22-44px.png`. Each head is an existing head plus its sign.
- Assets: `heads/head-<id>.native.json`. Full renders: `heads/figure-<id>.png`.
- The last column is the sign's footprint at the 22 px floor: pixels whose RGB differs by more than 60 from the same base head without the sign.

| Emoji | Base | Sign | Why this base | px @22 |
|---|---|---|---|---|
| 😅 grinning face with sweat | `canonical` (approved) | plewds | 😀 is the canonical grin; the emoji is exactly the grin plus sweat. | 15 |
| 😂 face with tears of joy | `laughing` (approved) | tears-of-joy | Approved 'laughing' has the closed, upturned eyes and open laugh of 😂; closer than 😆's >< eyes. | 27 |
| 🫠 melting face | `u1f642-slightly-smiling` (candidate) | melt-drips | The melting emoji wears the calm 🙂 smile while it melts. | 26 |
| 🫫 cracking face | `u1f610-neutral` (candidate) | crack-lines | Judgment call (no reference art for the Unicode 18 design): a blank 😐 lets the crack carry the whole meaning and stays distinct from 😬. | 28 |
| 🥰 smiling face with hearts | `u1f60a-smiling-eyes` (candidate) | hearts | 🥰 is 😊 (smiling closed eyes, gentle smile) with hearts around it. | 28 |
| 😍 smiling face with heart-eyes | `canonical` (approved) | heart-eyes | The canonical open grin with the eyes replaced by hearts (lens interior re-painted, glasses kept). | 30 |
| 🤩 star-struck | `excited` (approved) | star-eyes | Approved 'excited' has the wide open grin of 🤩; differs from 😍's base so the two do not alias. | 28 |
| 😘 face blowing a kiss | `u1f609-winking` (candidate) | kiss-heart | 😘 winks while it blows the heart. Gap: no puckered-lips head exists (😗 unbuilt), so the smile stays. | 14 |
| 🥲 smiling face with tear | `u1f642-slightly-smiling` (candidate) | tear | 🥲 is the small smile holding back one tear. | 10 |
| 🤑 money-mouth face | `happy-grin` (approved) | dollar-eyes | Approved 'happy-grin' (big open grin); the $ replaces the eyes. The emoji's $ tongue is not drawn (no tongue head). | 20 |
| 🫥 dotted line face | `u1f610-neutral` (candidate) | dotted-outline | 🫥 is a blank neutral face fading out. | 382 |
| 😶‍🌫️ face in clouds | `u1f610-neutral` (candidate) | cloud-puffs | 😶 (no mouth) is unbuilt; 😐 with the cloud bank over the mouth reads the same. | 130 |
| 😮‍💨 face exhaling | `u1f61e-disappointed` (candidate) | exhale-puff | Heavy-lidded 😞 gives the weary sigh; closed-eye relief (😌) is unbuilt. | 26 |
| 🫨 shaking face | `surprised` (approved) | shake-lines | 🫨 has the wide eyes and open mouth of approved 'surprised'. | 60 |
| 😪 sleepy face | `u1f61e-disappointed` (candidate) | snot-bubble | Half-closed 😞 eyes read drowsy; the bubble says asleep-on-your-feet. | 11 |
| 🤤 drooling face | `u1f60a-smiling-eyes` (candidate) | drool | Blissful closed eyes and smile of 😊 plus drool (the craving read). | 9 |
| 😴 sleeping face | `u1f60a-smiling-eyes` (candidate) | zzz | 😊 is the only calm closed-eye head. Gap: its smile is happier than 😴's slack mouth. | 31 |
| 🤮 face vomiting | `u1f606-grinning-squinting` (candidate) | vomit | 😆's squeezed >< eyes match 🤮; the spout covers the grin. Low priority. | 20 |
| 🥵 hot face | `u1f633-flushed` (candidate) | plewds + heat-waves | 😳 already has the red cheeks; plus sweat and indotherms. | 37 |
| 🥶 cold face | `u1f62c-grimacing` (candidate) | icicles | 😬's clenched teeth read as chattering. | 223 |
| 😵‍💫 face with spiral eyes | `u1f615-confused` (candidate) | spiral-eyes | 😕's wobbly mouth fits the dazed spiral-eyed face. | 23 |
| 🤯 exploding head | `surprised` (approved) | head-burst | 🤯 has the shocked open mouth of 'surprised'. | 70 |
| 😰 anxious face with sweat | `worried` (approved) | plewds | Approved 'worried' (raised brows, clenched mouth) is 😰's face. | 15 |
| 😥 sad but relieved face | `u1f615-confused` (candidate) | plewds (single) | Judgment call: 😕's lifted brow and small frown are the nearest to 😥; one hanging drop at the temple (its Apple placement). | 10 |
| 😢 crying face | `u1f61e-disappointed` (candidate) | tear | 😢 is 😞 with one tear. | 10 |
| 😭 loudly crying face | `worried` (approved) | tear-streams | 'worried' gives the distress that separates 😭 from 😢. Gap: no wailing open-mouth, closed-eye head. | 44 |
| 😓 downcast face with sweat | `u1f61e-disappointed` (candidate) | plewds (forehead) | Downcast 😞 plus a single drop on the forehead. | 12 |
| 😤 face with steam from nose | `determined` (approved) | steam | Approved 'determined' (lowered brows, set jaw) plus nose puffs. | 24 |
| 🤬 face with symbols on mouth | `determined` (approved) | grawlix | Angry brows of 'determined' (😠/😡 unbuilt); the grawlix band covers the mouth as in the emoji. | 28 |

### Legibility

**Method.** The head box is the one used by H4 (336,284,340,300 in the 1024 render). It is scaled to 22 px tall (the floor) and to 44 px. The crop is widened to include floating signs at the same scale. The sheet shows the base head and the composed head side by side at 22 px, enlarged 6×.

**Results.**
- Every sign changes at least 9 pixels at the floor.
- The weakest at the floor are 🤤 drool (9), 🥲, 😢 and 😥 (single drop, 10), 😪 (11) and 😓 (12).
- The small single-drop signs read at 44 px, but at 22 px they are only a speck of blue.
- In round 1, crack lines and melt drips read only faintly at the floor. Round 2 fixed this (see below).

Whether any of these should alias to their base head at the floor is the operator's call. The registry's `aliasBelowPx` is the mechanism for that.

### Emoji that remain unbuildable

**face+emanata: none.** All 29 have a head. Several are approximations, because the ideal base face does not exist yet:

| Emoji | Missing base |
|---|---|
| 😘 | A puckered-lips head (😗 is unbuilt), so the winking smile stays. |
| 😴 | A slack-mouth sleeping head, so 😊's smile stays. |
| 😭 | A wailing open-mouth head with closed eyes, so `worried` is used. |
| 😮‍💨 | A closed-eye relief head (😌 is unbuilt), so 😞 is used. |
| 😶‍🌫️ | 😶, so the cloud hides 😐's mouth. |
| 🤑 | A head with a $ tongue. |

😥 and 🫫 are judgment calls. The base for 🫫 was not checked against a reference design for the new Unicode 18 face.

**Related, not built:** 🤣 (face+gesture: the tears-of-joy sign exists, but the head roll is rig work) and 🤧 (a tissue and a hand-to-nose pose).

## Accessories (second pass, done after the emanata)

The sheet is `composed-accessory-heads.png`, the legibility sheet is `legibility-accessories-22-44px.png`, and the catalogue is `accessory-catalogue.png`. The accessory files are in `accessories/<kind>.json`.

**Built:** halo, horns (used for 😈 and 👿), devil-skin (the purple skin for 😈 and 👿; a recolour, no nodes), sunglasses, zipper-mouth, medical-mask, thermometer, head-bandage, cowboy-hat, party-hat, party-horn, confetti and long-nose. Sunglasses follow the registry's `swap-lenses` rule: Prof Rod's own lenses are tinted, and no second pair is added.

| Emoji | Base | Accessory | Why | px @22 |
|---|---|---|---|---|
| 😇 smiling face with halo | `u1f60a-smiling-eyes` (candidate) | halo | 😇 is 😊 (closed smiling eyes) with a halo. | 32 |
| 🤐 zipper-mouth face | `u1f610-neutral` (candidate) | zipper-mouth | Neutral eyes; the zip replaces the mouth. | 15 |
| 🤥 lying face | `u1f610-neutral` (candidate) | long-nose | 🤥 is a flat-mouthed face with the long nose. Gap: no side-glance head. | 9 |
| 😷 face with medical mask | `u1f610-neutral` (candidate) | medical-mask | Neutral eyes above the mask, as in the emoji. | 73 |
| 🤒 face with thermometer | `u1f61e-disappointed` (candidate) | thermometer | Droopy 😞 reads unwell. | 12 |
| 🤕 face with head-bandage | `u1f61e-disappointed` (candidate) | head-bandage | Hurt, downcast 😞 plus the bandage. | 41 |
| 🤠 cowboy hat face | `canonical` (approved) | cowboy-hat | 🤠 is the grin with a hat. | 41 |
| 🥳 partying face | `u1f60a-smiling-eyes` (candidate) | party-hat + party-horn + confetti | Happy closed eyes of 😊 with hat and blower. Round 2: confetti added. | 76 |
| 😎 smiling face with sunglasses | `canonical` (approved) | sunglasses | The grin with dark lenses. | 42 |
| 😈 smiling face with horns | `happy-grin` (approved) | devil-skin + horns | A wide mischievous grin with horns. Round 2: purple skin added. | 147 |
| 👿 angry face with horns | `determined` (approved) | devil-skin + horns | Angry brows of 'determined' (😠 unbuilt) with horns. Round 2: purple skin added. | 164 |

**Registry change during this batch.** Emoji-registry commit `316817d8` (Am. 26 J3) landed while this batch was in progress. It moved costume items into `face+accessory` and added Prof Rod's glasses rule. The accessories were re-checked against it:
- **Monocle (🧐): refused** by the rule, so it was not built. A draft that put a gold ring over his glasses was withdrawn.
- **Disguise glasses (🥸): refused** by the rule, so it was not built. The draft was withdrawn.
- **Nerd glasses (🤓): nothing to draw.** The rule is `own-glasses`, so 🤓 needs a face-only head, not an accessory.

**Remaining:** only the tissue (🤧 is in the gesture class). Confetti and the purple skin were added in round 2.

## Round 2 (coordinator review fixes)

The before and after sheet is `round2/before-after.png`. The round-1 figures and head assets are kept in `round2/before/`.

**Skin recolour.** A sign or accessory can now carry `headRecolour: {skin, shade}`. The compose step then recolours only these parts of the base head:
- the approved skin paths 14, 19, 22 and 26;
- the chin shade (path 18);
- the skin and shade fills inside the masked face-feature group, which the approved skin mask already confines to the face.

Hair, glasses and outline are untouched. The scene's separate neck part keeps its own skin colour.

| Emoji | What changed | Floor px (before → after) |
|---|---|---|
| 🥶 | The lens icicles read as vampire fangs, so they are gone. Icicles now hang from the jaw outline. The skin is blue (recolour). Two shiver agitrons sit each side, outside the silhouette. The snow cap is kept: it still reads as a white band at 44 px. | 64 → 223 |
| 🫠 | Five bold drips start on the skin and run over the jaw outline, so the face itself melts. Each has a round bulb. A skin cap, kept on the skin, hides each drip's inner edges. | 15 → 26 |
| 🫫 | The crack is now 150→36 units wide (was 104→22). It runs from the hairline between the lenses down to the nose, with bolder branches, plus cracks across both cheeks. | 17 → 28 |
| 😈 | Purple skin (accessory `devil-skin`); horns kept. | 16 → 147 |
| 👿 | Purple skin (accessory `devil-skin`); horns kept. | 16 → 164 |
| 🥳 | Eight bold flat confetti pieces around the head. | 31 → 76 |

Two drafts were rejected on the way to the 🫠 fix:
- A merged drip mass read as hands cupping the face.
- Separate drips hanging below the outline read as thin strands.

The chin itself still cannot sag: the approved scene's neck notch clips everything below the chin curve.

## Rebuild

Everything is read-only against the engine and all inputs. Source `/Volumes/ZeoWork/tmp/ducktyper/env.sh` first, then run these from `tools/` in order:

| Step | Command |
|---|---|
| 1 | `node landmarks.mjs` |
| 2 | `node signs.mjs` |
| 3 | `node accessories.mjs` |
| 4 | `node compose.mjs all` |
| 5 | `node compose.mjs all accessories` |
| 6 | `node report.mjs` |
| 7 | `node beforeafter.mjs` (round 2 sheet) |

Helper scripts for inspection: `zoom.mjs`, `closeup.mjs`, `basegrid.mjs` and `measure-head.mjs`.

All numbers, digests and sha256 values are in `report.json`.
