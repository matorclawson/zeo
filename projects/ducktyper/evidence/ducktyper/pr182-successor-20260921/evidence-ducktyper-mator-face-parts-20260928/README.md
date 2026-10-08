# DuckTyper: Mator's face-part library, all 110 face emoji (org#730, 2026-09-28)

These are candidate faces for every one of the 110 face-class emoji in the pinned vocabulary. 100 are new; the other 10 are his registry's existing heads, kept unchanged. **All are candidates; nothing is approved. Qualification: UNKNOWN until the operator reviews.**

**The mechanisms.** Mator is a 1950s atomic-optimist robot, so each expression is a mechanism a 1950s mechanic would build:
- per-lens shutter blades;
- a camera iris (stopped down, a pinhole, a six-blade diaphragm, powered off, coolant welling up for tears);
- a face-plate mouth (grille slots, speaker cones, a ticker-tape tongue, a puckered iris port, an oscilloscope window, a mute hatch);
- a forehead lamp, blush lamps, and a gauge dial between the lenses.

The library has 109 part states in 7 families, and 37 signs taken from the repo's existing emanata, re-anchored to his landmarks and never recoloured.

**How they were built:**
- **Head:** his approved torso piece verbatim (`sha256:0e7339eb…`) plus one masked face group.
- **Generation:** none (0 Nano Banana, 0 Recraft calls). Everything is procedural vector in his own master palette.
- **Composer:** the repo's own (`loadRigPoseBody` + `composeHeadTree` + `composeRigFigure`), under one cardboard material.
- **Rendered on:** macOS, headless Chromium, each SVG as its own `<img>`. A local render, not the server pipeline.

**Measured:**
- **Outside the face region:** 0 px changed, on all 100 heads and in both render paths.
- **Palette:** every part colour is one of his master drawing's own fills. The whole-face palette distance is at most +0.47 above the canonical head's, well inside the band.
- **Distinctness** (the complete face, signs included, at 44 px; near-duplicate threshold ≤ 59):
  - Every pair involving a new face is at least 60.
  - The only two pairs under the threshold are between existing batch-1 heads: 😐/😞 at 38 and 🙂/😮 at 44.

**Review flags:**
- **Line mouths.** Several mouths are a single curved line on the face plate (😇, ☺️, 😟, 🫤). That comes close to a human mouth drawn on a robot. The mechanism version would be an oscilloscope-trace window.
- **The 22 px face floor.** Mator's faces are tiny there: 😆 and 😝 render identically, and two other pairs differ by 5 px or less. Framing Mator larger, or a Mator-specific floor, is worth deciding.
- **Pending the eye-replacing-sign ruling:** 😍 😵 😵‍💫 🤑 🤩, which are built as lens displays.
- **Gestures not drawn (rig work):** 🤣 🙃 🤗 🤭 🫢 🫣 🤫 🤔 🫡 🙂‍↔️ 🙂‍↕️ 🤧 😱. Each has its own face.
- **🤖 for Mator is simply himself.** This is a proposal only; nothing is built for it.
- 🤮 and 🤬 are marked "rare: comic relief only", per the operator's ruling.

## Sheets (final, cardboard; each cell labelled with its code point and CLDR name)

- ![batch 1](batch-1-sheet.jpg)
- ![batch 2](batch-2-sheet.jpg)
- ![batch 3](batch-3-sheet.jpg)
- ![batch 4](batch-4-sheet.jpg)
- ![eye parts (raw parts)](part-library-eyes.jpg)
- ![plate parts (raw parts)](part-library-plate.jpg)
- ![sign catalogue](sign-catalogue.jpg)
- ![existing heads legibility](existing-legibility-22-33-44.jpg)

## Originals

The originals are in `$SA_MEDIA_ROOT/rigging/mator-face-parts-20260928/`:
- README with the recipe table;
- `recipes.json` and `pairs.json`;
- `report.json` and `report.heads.json`;
- `heads/` with `index.json`, plus `parts/`, `signs/` and `tools/`.

Their sha256:

```
6cd37e4be9f38838fc5e22ba4ee08240f3ffc6856256f942e142eb33e0581291  batch-1-sheet.png
32c3c129f2a9692c3fe0aec6ceb6a3cc0e9aada71f81a201f6c25feba11aa9fb  batch-2-sheet.png
cb0aa2a27d36fbba5f0be3e5289e0a02a045658d6cd79d5827c6b50826ac75a2  batch-3-sheet.png
40cf716832d6bef0dea1172456d9367827e68e5707316e3c6de8ace24cf3b4af  batch-4-sheet.png
01c594e1b0fffb7ece839701ba826462e9a56f971f7ed2a768798cd796fa3758  part-library-eyes.png
6c1391a9c54c3ecb3c4a31d705b594e74934a7611a329e288b984c8baa6bea93  part-library-plate.png
4562559b93ddb89ed121d0a26438e1fe1eff3bbaa248f3879870352500f62d1e  sign-catalogue.png
e528b8b6f389f4f4f7f18c7d0c97851f2345d77fb490feafcc1c8933aa1b9000  existing-legibility-22-33-44.png
23dd160374b3db1578bb171a3d217841542a38eccb3968609cb89e23def62e31  recipes.json
047740af4712ea29e7d7476f72cc266d7fdf0a42641514d53ab248de0a16fdf7  heads/index.json
```
