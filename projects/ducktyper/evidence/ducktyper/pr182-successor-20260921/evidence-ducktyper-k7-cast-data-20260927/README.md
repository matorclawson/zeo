# K7 cast data: heads, hashes, bundle, sweat signs, names, pronouns and cast scale (org#730 Amendment 27)

**Branch:** `codex/k7-cast-data` in the DuckTyper repo, built from `origin/codex/b5-first-real-page` at `997ea490`. It is not pushed and has no PR.
**Items:** K4.1, K3.3, K4.3, K3.5, K3.6, K5, K4.2.
**Host:** everything here was rendered and measured on macOS (the render host). That is not the server pipeline.
**Qualification:** every sheet here is **for the operator's review**. Nothing is self-approved.

## What is here

| File | Item | What it is |
|---|---|---|
| `cast-lineup-v1.png`, `cast-lineup-v1.json` | K4.2 | The lineup sheet: the three characters on one floor line, final cardboard, at the declared ratios, with a Prof Rod head-unit ruler. For the operator's confirmation. |
| `camera-table-v1.md`, `camera-table-v1.json` | K4.2 | The camera table: the widest shot at which each character's own head box still meets the 22.1 px face floor at the narrowest column. |
| `emanata-round3-sweat-before-after.png` | K3.5 | 😥 and 😓 before and after (with 😅 as a reference). A copy of `emanata-20260926-v1/round3/before-after.png`. |
| `emanata-round3-sign-catalogue.png` | K3.5 | The two new signs alone on the head silhouette. |
| `bundle-size.json` | K4.3 | Bundle size before and after. |
| `dropped-pose-svgs/` (+ `SHA256SUMS`) | K3.3 | The 14 baked pose SVGs removed from the repo (Prof Rod 7, Mator 7), byte for byte. Each sha256 is the library's recorded `svgSha256`. |
| `renders.json` | all | The before and after deck renders, compared slide by slide. |
| `k5-uncommitted-hook-blocked.patch` | K5 | The pronoun fixes the pre-commit hook would not commit (see K5). |
| `tools/` | | `lineup.mjs`, `camera_table.py`, `compare_renders.py`: run them against a DuckTyper checkout. |

## K4.1: canonical heads from an approved release are approved

- **Mator.** He now has an emoji registry, `content/definitions/characters/mator/emoji-heads.yaml`, with one head. `canonical` (his torso piece) is `approved`, and its `source` cites release `mator-wrist-join-2026-09-11-v1` (SOW-112). The registry maps no emoji.
- **Quackster.** Her rest drawing `torso-5-open` is `approved`, and its `source` cites release `quackster-expression-2026-09-11-v1` (SOW-119/122). Her other 32 drawings stay `candidate`, and her registry maps no emoji.
- **The registry reader** now takes an optional per-head `source` string.
- **The planner:**
  - Every Mator pose, and Quackster's `rest`, plan with status `approved`.
  - Any authored emoji for either character is still a planning error ("has no head for …").
  - A text cue they cannot draw is still recorded as unmet.
  - Prof Rod is unchanged.
- **Open question:** Quackster's other poses show other tilt drawings of the same open-eyed expression: `tilt-right` shows `torso-0-open`, and `gesture-left` shows `torso-10-open`. Under the strict reading of the ruling ("the canonical head … as that one expression"), only `rest` publishes. Do the tilted open-eye drawings count as the same expression?

## K3.3: hashes, not duplicate baked SVGs

- **All three pose libraries are stored as bodies** (`storage: "body"`). The 14 SVGs are removed from the repo, and each baked entry records `body`, `bodySha256` and the SVG's `svgSha256`.
- **The identity tests** recompose body + the pose's own head and compare the result's sha256 with the recorded one. The loader already refuses a body that does not recompose.
- **Byte identity was checked three ways:**
  1. every removed file's sha256 equalled its `svgSha256`;
  2. `bake-rig-poses.ts --bodies --from=<this dir>/dropped-pose-svgs/<character>` regenerates the committed bodies and library byte for byte;
  3. the deck renders below.
- **What was removed:** `RigPoseRegistry.ts`, `resolveRigPoseAsset` and `registeredRigPoses`. Only tests used them, and the bundle had already tree-shaken the SVGs out.
- **Content-lint Z037** checks for `.body.json` and flags any library that is not stored as bodies.

## K4.3: the bundle's inline sourcemap is dropped

`cover-bundle.js` for `@profrod` is now 8,893,753 bytes. At `997ea490` it was 29,460,349 bytes (8,890,094 of code plus a 20,570,255-byte inline map), so it is 69.8% smaller.
- **The map** is now external, 2,699,766 bytes of mappings only (`sourcesContent: false`). The bundle carries no `sourceMappingURL` comment, and nothing loads the map.
- **Nothing is pruned.**

## K3.5: 😥 and 😓 get their own signs

- **The problem.** In the repo, both emoji drew `plewds`, the flying drops of 😅. The round-1 variants existed only in the vault, and the importer skipped them.
- **Round 3** (`emanata-20260926-v1/round3/`, `tools/round3.mjs`) uses the layer's own method, landmarks and drop shape:
  - `plewd-temple`: 😥, one drop hanging at the temple.
  - `plewds-forehead`: 😓, two drops resting on the forehead.
- **Pixels changed at 22 px** (before → after): 😥 14 → 12, 😓 15 → 16. At the floor both are still a blue speck, like every single-drop sign.
- **In the repo:**
  - vocabulary needs: 😥 → `plewd-temple`, 😓 → `plewds-forehead`;
  - Prof Rod's registry maps them to the new kinds, and both are `candidate`;
  - the two sign assets are imported;
  - the composed-head references are reproduced (40 of 40);
  - a registry test checks that 😅, 😥 and 😓 are three different signs.
- **No deck uses 😥 or 😓,** so no render changes.

## K3.6: Comicana names

- **Terms.** The emanata README and the repo's sign data now use Walker's checked terms: plewds, agitrons, indotherms, grawlixes and squeans. The sources are the README table, the comments in Prof Rod's `emoji-heads.yaml` and the `face+emanata` class text in `faces-v1.json`.
- **Source.** The quotes come from Wikipedia's article on the book, <https://en.wikipedia.org/wiki/The_Lexicon_of_Comicana>.
- **Spirals** are labelled "spirals (Walker term unconfirmed)", and "spurls" is no longer used.
- **Squeans** are reserved for dizzy stars or circles; no such sign exists yet.
- **"Emanata"** in our layer is broader than Walker's own sense ("lines drawn around the head to indicate shock or surprise"). The README and the repo now say so.
- **Unchecked terms.** Briffits, symbolia, solrads, hites, jarns and nittles are marked as not yet checked against the book.

## K5: Quackster is she/her

- **The record.** Release `quackster-expression-2026-09-11-v1` records it in `quackster-v4/character-design.json` (sha256 `1cc019c1…d5df`): `"pronouns": ["she","her"], "authority": "operator 2026-09-11"`. The commit message cites it.
- **What changed.** 43 pronouns in 41 lines across 13 files. The full list is in the report to the elders.
- **Committed:** 10 of those files.
- **Not committed:** three files, because the pre-commit content-lint refuses them for reasons older than this change:
  - `_shared/ensemble-rules.md` and `quackster/memory/README.md` have no frontmatter, so the hook reports CL002 (unknown kind);
  - `episodes/why-meetings.md` fails Z030 (Prof Rod's variant `studying`) at HEAD too.
- **Where those three are now.** Their edits sit in the branch's working tree and in `k5-uncommitted-hook-blocked.patch`. Committing them means either `--no-verify` (the operator's call) or a change to the hook's scope.
- **Left on purpose:**
  - the 923 fixture set (brief, episode, labels, the narrative-author fixture, the authoring ledger), which is a recorded model run frozen byte for byte and pinned by hash;
  - `docs/reviews` dossiers and `guide-sweep-edit-v*.py`, which are records of past edits;
  - generated caches;
  - `content/rigging/standing-cast-v1/profiles.json`, which sits under a manifest pinned by digest.

## K4.2: cast scale, as data (not wired)

- **The data.** `content/rigging/cast-scale.json` gives the heights in Prof Rod head units (1 RHU is his head box, 478 units): Prof Rod 2.24, Quackster 1.89, Mator 1.60. It also gives each character's own head box: 1.0, 0.656 and 0.47.
- **Source and method:**
  1. The source is the approved cast world scene (sha256 `be4a33c9…`). It sets one scale factor per character: 0.57, 0.44 and 0.40.
  2. Each factor is applied to that character's approved rest pose (`quackster-rig-path-20260927-v1/cast-scale-v1.json`).
  3. The result is measured in RHU.
- **The lineup sheet** (`cast-lineup-v1.png`) shows the repo's own composed rest poses, final cardboard, at those scales, on one floor. The painted heights come out at 2.288, 1.935 and 1.632 RHU; they include the cardboard rim.
- **The camera table** (`camera-table-v1.md`):
  - **Alone,** every character reaches a full shot in every panel height.
  - **In a shot shared with Prof Rod and framed on his height,** Mator's face falls below 22.1 px in panels 540 px tall or less (trio, split-h, quad) at 30% headroom. There, his widest shot is medium-long.
  - **The same effect in delivered pixels:** Mator's face needs Prof Rod drawn at least 393 px tall, which is 2.1 times the 185 px that Prof Rod's own face needs.
- **How it would plug in** (not done; waits for the operator's confirmation):
  - The ground plane's character box (`resolveBox` → `charSizePx`, which `figureFraming.ts`, `CharacterAdapter` and the solver all read) would be scaled for each rig character by its declared height relative to Prof Rod. Today every figure is contain-fit into the same box.
  - The camera and the planner read that same box, so the face floor would follow each character's own head box automatically.

## Renders (macOS, one at a time, `@profrod`)

The "before" renders are at `997ea490`, made in the same worktree before any K7 edit. The "after" renders include every K7 commit. The slide-by-slide comparison is in `renders.json`. The seat looked at every after slide; that is not approval.

| Deck | Before | After | Result |
|---|---|---|---|
| 976 | `renders/comic-slides/976-circuit-breaker/20260927041218` | `…/20260927043543` | 8 of 10 slides are byte-identical. S2 and S4 differ by at most 1/255, with 0 pixels over 24, which is Chromium's run-to-run noise. Rig heads are unchanged. |
| 977 | `renders/comic-slides/977-fixture-emoji-heads-slides/20260927041425` | `…/20260927043739` | All 9 slides are byte-identical. The one expected change is in the manifest: Mator (S6, `gesture-left`, `canonical`) is now `approved`, not `candidate`. Quackster (S4, `tilt-right`, `torso-0-open`) stays `candidate`, and Prof Rod's candidate heads and signs still hold the deck. |
| 973 `--legacy-layout` | `renders/comic-slides/973-fixture-backpressure-slides/20260927041617` | `…/20260927043931` | All 6 slides are byte-identical. |

## Gates (macOS)

At `b63042f8`, on macOS:

- **`dt lint-ci`:** exit 0.
- **`dt verify`:** exit 0 ("pre-push gates pass": hygiene, lint:ci, typecheck of all workspaces, tests of all workspaces, content checks, viz audit).

The working tree still held the three uncommitted K5 files when these ran. These results are the Mac's; CI (linux) has not run them.
