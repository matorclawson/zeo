# Emoji meaning, not rendering; one face per emoji (org#730, operator 2026-09-28)

**Qualification: UNKNOWN until the operator reviews.** Every new head and sign here is a candidate. Nothing is self-approved.

## The rule

The operator, 2026-09-28:

> "we must use the emoji that best maps to the situation, and then make sure that the face reflects that emoji as close as possible while looking on character, for example the emoji 😈 has profrod with his face purple but that does not make sense, the horns make sense, perhaps he can also have a devils tail, but why would he have his face purple, is it because it is halloween? or we are trying to express a devilish expression?"

> "we should also make sure that the faces really represent unique expressions, it would be bad if two emojis have profrod have exactly the same face … we want expressiveness of emotions and be able to tell complex stories, so we can't have a facial expression being shared by two emojis."

What this batch applies:

- **Draw the meaning, in character.** The face carries the emoji's meaning through the eyes, the brows and the mouth:
  - Prof Rod: his own features;
  - Mator: his mechanisms (shutters, iris, grille);
  - Quackster: her beak on its one hinge.
- **Signs carry meaning too:** horns, a devil's tail, plewds, tears.
- **Never copy an emoji font's styling.** A skin recolour needs a physical reason in the story: cold, a blush, sickness or a costume. "The glyph is that colour" is not a reason.
- **Expression is independent of pose.** The default resting face stays relaxed and happy (`:-)`).
- **One face per emoji.** Two emoji of a character never share a face.

The rule is recorded in the repo: `docs/rigging/art-bible-v1.md` ("Emoji: meaning, not rendering") and `docs/COMIC_SCRIPTING_GUIDE.md` §9.1b.

## 1. 😈 and 👿 (Prof Rod)

| | Before (emanata-20260926-v1) | After (this batch) |
|---|---|---|
| 😈 smiling face with horns | `happy-grin` + `devil-skin` (purple) + `horns` | **`mischievous-grin`** + `horns` |
| 👿 angry face with horns | `determined` + `devil-skin` (purple) + `horns` | **`scowl`** + `horns` |

- **The purple skin is gone.** Prof Rod has no in-story reason to turn purple.
- **The horns stay.** They carry "devil".
- **The face carries the rest:**
  - 😈 is a grin that is up to something: his own open grin under lowered, inward-angled brows.
  - 👿 is a scowl: heavy lids and a downturned mouth under the same brows.
- **Sheet:** `before-after-devils.png`. It shows the full head plus the 44 px and 22 px floor. The figures are in `figures/`.
- **At the floor (22 px),** the horns still read as two red nubs.

### How the two faces are built (no generation, no billed call)

Both faces are composed from existing drawings. The Nano Banana and Recraft budgets were not used (0 + 0).

- **`mischievous-grin`** takes its face from `canonical` (approved: his grin, eyes, glasses and nose). The forehead band, with the brows, comes from `determined` (approved: lowered, angled brows).
- **`scowl`** takes its face from `disappointed` (candidate: heavy lids and frown). The forehead band comes from the same `determined` brows.
- **The band** (`tools/brows.mjs`) is the approved skin mask, the same one every expression head uses: the four skin paths, inset 12. Three areas are cut out of it:
  - the two lens circles, L (940, 980) and R (1487, 968), each r 224;
  - everything below y 850, the glasses bridge.
  So the base keeps its own glasses, eyes, nose and mouth.
- **Why the seam doesn't show.** Both drawings are registered to the same approved head, so their skin, frames and hair edge coincide. The seam lies on plain skin or on the frames; at 2× it is invisible (`exploration/devil-candidates-big.png`).
- **Asset shape.** Each head is the base head's tree verbatim, plus one appended `defs` (the band mask) and one masked group (the brows drawing). It is a drop-in for the approved head asset (`asset-dea0a5c2…`).
- **Colours.** No colour outside his approved palette is added.

**Options considered** (`exploration/devil-candidates.png`, horns on, no recolour):

- **😈:**
  - A1 canonical grin + brows: **chosen**. It is the most "mischievous" and least manic.
  - A2 happy-grin + brows: manic.
  - A3 excited + brows.
  - A4 laughing + brows: an evil cackle.
  - A5 determined as is: the smirk, which reads stern.
- **👿:**
  - B1 disappointed + brows: **chosen**, the scowl.
  - B2 grimacing + brows: rage.
  - B3 worried + brows: gritted anger. This is the alternative if the operator prefers bared teeth.
  - B4 neutral + brows.
  - B5 confused + brows.

| Head | Digest | sha256 (file) |
|---|---|---|
| `mischievous-grin` | `sha256:010ab3845744f77a390058ec68c8e238328a5859fa483cf4c7554a09b25d0529` | `heads/index.json` |
| `scowl` | `sha256:1b614f10b3d9b113cdb80de83bd29f50772a32f99056ed40552a97a7d4e87d88` | `heads/index.json` |
| 😈 composed (+ horns) | `sha256:cec11dd79633707c2b8402f0cace4a535eadae08ce3b69471be88e10e27ed26f` | `report.heads.json` |
| 👿 composed (+ horns) | `sha256:3d58e6f021695c4abb28bbc7dd30ace43e405b9dd4c92dd767c6fd43b286647c` | `report.heads.json` |

`scripts/import-rig-head-assets.ts --character=profrod` reproduces both composed digests from the repo's assets.

## 2. Audit: recolours and glyph-styling artefacts, every registered head and sign

The audit covers:
- Prof Rod's 22 registry heads: 10 approved (including `blink`, which has no asset) and 12 candidates (including the two new ones). That is 21 head assets.
- His 40 signs before this batch, 39 after.
- Mator's 11 heads.
- Quackster's 45 heads: 33 release drawings plus 12 batch-1 heads.

| Character | Item | Emoji | What it does | Verdict | Why |
|---|---|---|---|---|---|
| Prof Rod | sign `devil-skin` | 😈 👿 | recolours his skin purple | **DROP** (done) | Styling only: the font's devil is purple. The horns and the face carry the meaning. |
| Prof Rod | sign `icicles` | 🥶 | recolours his skin cold-blue; adds frost, icicles and shiver agitrons | KEEP | Cold is a physical, in-story reason. |
| Prof Rod | head `flushed` (blush, 3 colours) | 😳 (and base of 🥵) | red cheeks with a gradient fade | KEEP | A blush is blood in the face, in-story. |
| Prof Rod | head `grimacing` (teeth shade) | 😬 🥶 | grey shadow on clenched teeth | KEEP | Anatomy. |
| Prof Rod | head `happy-grin` (mouth, tongue) | 😁 🤑 | dark mouth interior, tongue red | KEEP | Anatomy. |
| Prof Rod | sign `horns` | 😈 👿 | two red horns in the hair | KEEP | They carry "devil". The red is the devil-costume convention, not his skin. |
| Prof Rod | sign `sunglasses` | 😎 | tints his own lenses dark (swap-lenses) | KEEP | Real dark lenses, in-story. |
| Prof Rod | signs `heart-eyes`, `star-eyes`, `dollar-eyes`, `spiral-eyes` | 😍 🤩 🤑 😵‍💫 | repaint the eyes inside his lenses as symbols | KEEP | Comic symbolia that carry the meaning. Not a skin tint: the lens interior is repainted in his own skin colour. |
| Prof Rod | `plewds`, `plewd-temple`, `plewds-forehead`, `tear`, `tear-streams`, `tears-of-joy`, `drool`, `snot-bubble`, `vomit`, `steam`, `exhale-puff`, `heat-waves`, `zzz` | sweat, tears, 😂 🤤 😪 🤮 😤 😮‍💨 🥵 😴 | drawn substances and symbols (water blue, bile green, heat orange, sleep blue) | KEEP | Physical things or Walker's signs. They colour the sign, not the face. |
| Prof Rod | `hearts`, `kiss-heart`, `grawlix`, `head-burst`, `shake-lines`, `crack-lines`, `melt-drips`, `cloud-puffs` | 🥰 😘 🤬 🤯 🫨 🫫 🫠 😶‍🌫️ | signs of feeling | KEEP | They carry the meaning. Melt drips are drawn in his skin colour. |
| Prof Rod | `dotted-outline` | 🫥 | a vanishing dotted outline | KEEP (flag) | It carries "fading from view". It is the most glyph-like sign, so the operator may want to rule on it. |
| Prof Rod | props: `halo`, `cowboy-hat`, `party-hat`, `party-horn`, `confetti`, `medical-mask`, `thermometer`, `head-bandage`, `zipper-mouth`, `long-nose` | 😇 🤠 🥳 😷 🤒 🤕 🤐 🤥 | worn or held objects | KEEP | Objects, in their own colours. The long nose is his skin colour. |
| Prof Rod | 🤬 (no recolour) | 🤬 | the font draws it red-faced; ours is not | no change | An angry flush could have an in-story reason, but none is drawn. Not added here. |
| Prof Rod | 🥵 (no recolour) | 🥵 | the font draws it red; ours is the blush + plewds + heat waves | no change | The meaning is carried by the face and the signs. |
| Prof Rod | the other 16 heads | | palette = his approved palette (checked by test) | KEEP | No tint. |
| Mator | 10 batch-1 heads | 😊 😉 😆 😐 🙄 😕 😞 😮 😬 | palette snapped to his master. Lids are his teal shutters; 😆's shutters and grille and 😬's iris and grille are 1950s mechanisms. | KEEP | Mechanisms, not glyphs. His `> <` glyph 😆 was already superseded (Advice 31). 😳 was skipped (a robot has no approved blush colour), which fits the rule. |
| Quackster | 12 batch-1 heads | 😊 😉 😐 😏 😕 😞 😮 😃 😄 😁 😆 | palette snapped to her rest drawing. The open beaks add a dark mouth interior and a pink tongue (sampled). | KEEP | Anatomy of an open beak. 😳 was skipped (a blush needs a colour she doesn't have). |
| Quackster | 33 release drawings | 🙂 (default) | the approved release | KEEP | Approved. |

**Result.** One styling-only recolour was found and dropped: `devil-skin`. No glyph-styling artefact was found in any head drawing.

**In the repo:**
- `content/emoji/skin-recolours.json` lists each kept recolour and colour feature with its reason, and the dropped `devil-skin`.
- `packages/comic-primitives/src/expression/emojiMeaning.test.ts` checks, for all three characters, that:
  - a sign recolours the skin only if it is listed, and only for the emoji listed;
  - a dropped recolour stays dropped;
  - no Prof Rod head paints an unlisted colour or loses his skin;
  - 😈 and 👿 resolve to their own faces with `horns`, and with no recolour.

Sheets: `before-after-devils.png` (the drops) and `kept-recolours.png` (🥶 🥵 😳, unchanged).

## 3. Face-uniqueness audit (the operator's second rule)

**Face identity.** An emoji's face is the head drawing it resolves to, compared by asset digest. Signs, accessories and recolours are ignored. A display-size alias draws its alias's face, so it counts as sharing that face. The audit tool is `tools/face-audit.ts`, which uses the repo's `faceSharingGroups`. The numbers are in `face-audit.json`.

| Character | Mapped emoji | Shared-face groups before (origin/main 08047fdc) | After (this branch) | Emoji on a shared face, after | New faces needed |
|---|---|---|---|---|---|
| Prof Rod | 58 | 16 groups (66 emoji entries incl. 10 alias entries; 50 new faces needed) | **16 groups** | **54** | **38** |
| Mator | 10 | 0 | 0 | 0 | 0 |
| Quackster | 12 | 0 | 0 | 0 | 0 |

**What changed from before:**
- **The three display-size aliases were removed** from the registry, because an alias draws another emoji's face. All three were inactive, with thresholds never set:
  - `smiling-eyes` → `slightly-smiling`, which added 😊 🥰 🤤 😴 😇 🥳 to the slightly-smiling face;
  - `winking` → `slightly-smiling`, which added 😉 😘;
  - `grinning-squinting` → `laughing`, which added 😆 🤮.

  The alias mechanism stays in code. A test now fails if any registry declares an alias.
- **😈 and 👿 left** the happy-grin and determined faces.

**Watch items (not violations):**
- **Mator:** his registry maps no two emoji to one drawing. At the 22 px floor, some distinct drawings are near-aliases: canonical/🙂 differ by 4 px, 😐/😞 by 6 px, 🙂/😉 by 7 px. The operator decides at display size.
- **Quackster:** her `slightly-smiling` is unmapped, and it differs from her canonical head by 0 px at 22 px.

**The ratchet.**
- The groups above are committed as `content/emoji/face-sharing.known.json`.
- `emojiFaceSharing.test.ts` fails when:
  - a new shared face appears;
  - an existing group grows;
  - an entry no longer matches today. When a new face lands, shrink its entry.
- So main stays green, and the backlog is visible and only shrinks.

### Proposal (for the operator's approval; no art in this PR)

For each group, one emoji keeps today's face, marked (keeps). Each other emoji gets its own face, described in character.

| Face today | Emoji sharing it | Proposed distinct faces | New |
|---|---|---|---|
| `canonical` | 🙂 😀 😅 😍 🤠 😎 | 🙂 **keeps** (the default resting smile). 😀: a bigger open grin, brows up. 😅: a nervous, stretched grin, brows raised and tilted in relief, eyes a little squeezed, plus plewds. 😍: smitten, with high arched brows, a soft open smile and heart eyes. 🤠: a jaunty grin, one brow cocked, plus the hat. 😎: cool, a relaxed closed-mouth half smile, brows low and easy, plus dark lenses. | 5 |
| `excited` | 😃 🤩 | 😃 keeps. 🤩: awestruck, mouth wide open in a "wow", brows at their highest, plus star eyes. | 1 |
| `happy-grin` | 😁 🤑 | 😁 keeps. 🤑: a greedy, eager grin with the tongue out (the emoji's $ tongue), brows raised, plus $ eyes. | 1 |
| `laughing` | 😄 😂 | 😄 keeps. 😂: head tilted back, eyes squeezed shut, the mouth wider in a belly laugh, plus tears of joy. | 1 |
| `determined` | 😏 😤 🤬 | 😤 keeps: a set jaw and lowered brows, triumph or frustration, plus steam. 😏: a true smirk, a one-sided smile with half-lidded, sly eyes and one brow raised; not stern (the operator found today's 😏 too stern). 🤬: enraged, with V brows, eyes wide and the mouth open shouting, under the grawlix. | 2 |
| `surprised` | 😮 🫨 🤯 | 😮 keeps. 🫨: rattled, eyes wide, mouth a tense zigzag, brows high, plus agitrons. 🤯: mind blown, eyes blank and huge, jaw dropped wider than 😮, plus the burst. | 2 |
| `worried` | 😟 😰 😭 | 😟 keeps. 😰: fear, brows high and tilted, eyes wide, mouth slightly open and down, plus sweat. 😭: wailing, eyes shut tight, mouth wide open bawling, plus streams. | 2 |
| `smiling-eyes` | 😊 🥰 🤤 😴 😇 🥳 | 😊 keeps. 🥰: blissful, a softer smile and a blush, plus hearts. 🤤: dreamy half-lids looking up, mouth slack and open, plus drool. 😴: flat closed lids, a slack small mouth, plus Zs. 😇: serene, innocent raised brows, a gentle closed smile, plus the halo. 🥳: a party grin, happy squint, cheeks puffed on the horn. | 5 |
| `winking` | 😉 😘 | 😉 keeps. 😘: a wink with puckered lips (😗 is unbuilt today), plus the heart. | 1 |
| `grinning-squinting` | 😆 🤮 | 😆 keeps. 🤮: eyes squeezed in disgust, brows knotted, mouth open retching. | 1 |
| `neutral` | 😐 🫫 🫥 😶‍🌫️ 🤐 🤥 😷 | 😐 keeps. 🫫: strained, eyes wide, mouth pressed tight. 🫥: blank, eyes looking away, the mouth faint. 😶‍🌫️: dazed, eyes unfocused, brows lifted in fog. 🤐: a sidelong glance, brows raised ("sealed"). 🤥: shifty side-glance, a nervous half smile, plus the nose. 😷: tired, droopy eyes, brows tilted (unwell), above the mask. | 6 |
| `grimacing` | 😬 🥶 | 😬 keeps. 🥶: chattering teeth, eyes squinting against the cold, brows pinched up, plus the cold skin and icicles. | 1 |
| `confused` | 😕 😵‍💫 😥 | 😕 keeps. 😵‍💫: dizzy, wavy open mouth, head wobble, plus spiral eyes. 😥: sad but relieved, brows tilted up, a small down-turned mouth letting out a breath, plus the temple drop. | 2 |
| `disappointed` | 😞 😮‍💨 😪 😢 😓 🤒 🤕 | 😞 keeps. 😮‍💨: eyes closed, cheeks puffed, lips pursed, exhaling. 😪: sleepy half-closed eyes, mouth a little open. 😢: brows tilted up, a wobbly frown, wet eyes, plus the tear. 😓: downcast, looking down, brows strained, plus forehead drops. 🤒: glassy, tired eyes with fever-flushed cheeks (fever is an in-story recolour reason), holding the thermometer. 🤕: pained, one eye squinting, a grimace, plus the bandage. | 6 |
| `flushed` | 😳 🥵 | 😳 keeps. 🥵: panting with the tongue out, eyes strained, redder skin (heat is an in-story reason), plus heavy sweat and heat. | 1 |
| `slightly-smiling` | 🫠 🥲 | 🫠 keeps: a calm smile while it melts. 🥲: a trembling smile, watery eyes, brows lifted, plus the tear. | 1 |
| **Total** | 54 emoji | | **38 (Prof Rod), 0 (Mator), 0 (Quackster)** |

**Note on eye signs.** Signs that replace the eyes (😍 🤩 🤑 😵‍💫) and dark lenses (😎) already make those faces look different. Under the rule's definition they still share the drawing, so they are counted. The operator may rule that an eye-replacing sign is enough; that would make 5 fewer new faces.

## 4. 976 S3: the emoji for "Caps guard jobs. A breaker guards the rest."

Prof Rod is stating the solution.

**Choice: 😃** (`excited`, approved), replacing 😏 (`determined`), which the operator found too stern.

- **Why 😃.** It is the "here's the answer" face: bright eyes, raised brows and an open grin. It reads confident and pleased, not smug.
- **Other approved heads, and why not:**
  - 😀 is his canonical face, the same as the default that S4 and S6 draw, so it would add no beat.
  - 😁 is S8's happy grin at the fix; keeping it for S8 leaves the payoff its own.
  - 😄 closes his eyes; 🤨 questions; 😮 is surprise; 😟 is worry.
- **S5 and S7** (the breaker opening and refusing) keep 😏. Firmness fits there, and the brief asked only about S3.

**Renders** (macOS, Node 24, `dt comic-slides-render --protocol=976-circuit-breaker --brand=profrod`, one run at a time):
- Before: `$SA_MEDIA_ROOT/renders/comic-slides/976-circuit-breaker/20260928042439/`, at origin/main 08047fdc, clean worktree.
- After: `$SA_MEDIA_ROOT/renders/comic-slides/976-circuit-breaker/20260928044745/`, at `d6b433ee`. Only S3 changed (3,182 px); every other slide is identical to the pixel (`976/diff.json`, `976/README-976.md`).
- Sheet: `976/before-after-S3.png`.

## 5. Devil tail: prototype (not wired)

Sheet: `devil-tail-prototype.png`. It shows all four of his poses, without and with the tail, on the new 😈 head. Renders and SVGs are in `devil-tail/`, and the tool is `tools/tail.ts`.

**How it is drawn.**
- **Shape.** Procedural vector: a tapered body from 40 to 16 units wide along a cubic curve, with a spade tip.
- **Colour.** The horns' costume red, rgb(200,38,32), with his ink outline at 9 units.
- **Layering.** It is drawn first inside the pose body's ink, so every body part occludes its root and it emerges from behind him.
- **Material.** It sits under the figure's one cardboard material, so it gets the same rim.
- **Composer.** It uses the repo's own composer (`composeRigFigure`, and `rigFigureView` with signs).
- **Anchor per pose:**
  - `relaxed`: his hands hang at hip height, so the tail comes out from behind the viewer's-right trouser leg, below the hand, and curls up clear of it.
  - `presenting`, `presenting-alt`, `presenting-wide`: the hip is free, so it comes out from behind the hip, under the sweater hem.

**Status: a design note, left for the operator's yes.** Wiring body signs into the planner is not small or clean enough for this PR. The work would be:

1. **Registry.** A sign declares where it attaches, for example `devil-tail: {status: candidate, on: body}`. Then `"😈": {head: mischievous-grin, signs: [horns, devil-tail]}` resolves the head signs and the body signs separately. The vocabulary's `needs` is unchanged: the tail stays optional.
2. **Per-pose attachment.** Each pose's `<pose>.anchors.json` gets a `bodySigns.tail` record:
   - a root hidden behind the body;
   - an exit and a curve (the four `TAIL` curves in `tools/tail.ts`, measured on these poses);
   - optionally a `flipX` for a mirrored pose.

   A pose without the record refuses the sign: a planning error before render, never a guess.
3. **Composition.** `composeRigFigure(body, head, {bodySigns})` inserts body signs at the start of the ink, behind every part, under the one material. The browser bundle (`RigHeadRegistry.ts`) carries the sign files.
4. **Layout.** The figure's painted box grows to include the tail: `rigFigureView(withSigns)`, plus the anchors' `body`/`tight` boxes unioned with the tail box. The camera frames the tail, and the stage solver keeps props, other characters and balloons clear of it.
5. **Protected-area rules**, all measured per pose, with a test for each:
   - the visible tail keeps at least 24 figure units clear of the hand boxes, so it never reads as held;
   - it stays below the shoulder line and outside the head box and the mouth or balloon-tail zone;
   - it never crosses the chest lettering and never covers the shoes;
   - it stays inside the material sheet with the rim pad, and above the feet line.

   Measured on the prototype: the relaxed spade clears the hand box by about 40 units, and the presenting spades clear it by about 45.
6. **Tests.**
   - Each pose recomposes byte for byte without the tail.
   - With the tail: the clearances and bounds above.
   - A pose without `bodySigns.tail` refuses the sign.

## Files

| File | What |
|---|---|
| `before-after-devils.png` | 😈 👿 before and after (full, 44 px, 22 px) |
| `kept-recolours.png` | 🥶 🥵 😳, kept (unchanged) |
| `devil-tail-prototype.png`, `devil-tail/` | the tail prototype on the four poses |
| `exploration/devil-candidates*.png` | the base-face options for 😈 and 👿 |
| `heads/head-u1f608-mischievous-grin.native.json`, `heads/head-u1f47f-scowl.native.json`, `heads/index.json` | the new head assets (drop-ins, candidates) |
| `report.heads.json` | the composed 😈 👿 (base + horns) digests; they supersede the emanata layer's |
| `face-audit.json` | face-sharing groups before and after, per character |
| `figures/` | the 😈 👿 full renders |
| `976/` | the S3 before/after sheet and the render record |
| `tools/` | `meaning-lib.mjs`, `brows.mjs` (the band composition), `build-heads.ts`, `devil-candidates.mjs`, `sheets.mjs`, `tail.ts`, `tail-sheet.mjs`, `face-audit.ts`, `s3-sheet.mjs`, plus the inspection helpers `facegrid.mjs`, `zoomband.mjs`, `measure-features.mjs` |

**Host.** Every render ran on macOS with Chromium via Playwright. The engine is the native-vector player (`comic-h5-reading-order` worktree, read only; the same one the emanata layer used). The approved paper scene is used at rest frame 0, with the final cardboard look. The tail sheet uses the repo composer on this branch. These are local renders, not the server pipeline.

**Rebuild.** Source `/Volumes/ZeoWork/tmp/ducktyper/env.sh` and put Node 24 first. Then:
- from the repo worktree:
  - `npx tsx <this dir>/tools/build-heads.ts`
  - `npx tsx <this dir>/tools/face-audit.ts`, then `npx prettier --write content/emoji/face-sharing.known.json`
  - `npx tsx <this dir>/tools/tail.ts <this dir>/devil-tail mischievous-grin horns`
- from `tools/`:
  - `node devil-candidates.mjs`
  - `node sheets.mjs`
  - `node tail-sheet.mjs`
  - `node s3-sheet.mjs`

## Gate record (R-41)

- **Command:** `make verify`, run in a clean worktree (`.claude/worktrees/agent-a169a23a7945bf770`) on branch `codex/emoji-meaning-not-rendering`.
- **Head:** `d6b433eebce0ef2d50ddf0da5eb2ab6ce5e8e7d5`, with 0 changed paths before and after the run.
- **Environment:** Node v24.19.0 on macOS.
- **Result:** exit 0, in 305 s (2026-09-28 03:51:59Z → 03:57:04Z).
- **Last lines:** `viz-discovery: audit OK … notation — 7/7 primitives covered.` and `✓ verify complete: pre-push gates pass`.
- **Where it ran:** this is a Mac `make verify`, not the server pipeline. Green means the server pipeline only once CI (linux) has run.
- **Other gates:**
  - typecheck of @sa/comic-primitives and @sa/assets;
  - tests of @sa/comic-primitives (853), @sa/assets (42) and @sa/comic-slides (402);
  - `dt lint-ci` exit 0.
- **The commit** ran its hooks (lint-staged, content-lint).
