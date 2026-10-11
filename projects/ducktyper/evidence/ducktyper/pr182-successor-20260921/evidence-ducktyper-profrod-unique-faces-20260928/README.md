# DuckTyper: Prof Rod unique faces, one per emoji (org#730, operator 2026-09-28; Advice 32 method)

The operator's rule: no two emoji may share a face. This batch gives each of the 38 emoji that shared a face with another its own face. It also redraws 👿 as a real angry glare, which gives 39 new heads.

**Status:** every head is a **candidate**; nothing is approved. The vault folder holds the files; nothing is in the ducktyper repo yet.

**Method (Advice 32):**
- Each face is the approved head (`63366545`) plus one brows, one eyes and one mouth part from a face-part library, inside the approved skin.
- **0 px changed outside the face region, on all 39 heads.**
- The library holds 71 parts: 14 brows, 24 eyes and 33 mouths.
- **Composed or generated:**
  - 14 faces use only existing drawings.
  - The other 25 use at least one generated part (Nano Banana edit, then Recraft vectorize, always from the approved head).
  - 11 generated images were rejected, mostly for creases or wrinkles, and one because the pucker drew as a "3" in the emoji font's style. The reasons are in `tools/rejections.json`.
- **Billed:** 29 Nano Banana calls and 17 Recraft images, against a budget of ≤60 each.

**Distinctness:**
- Measured on the complete face (the face plus its signs) at 44 px, which is twice the 22.1 px face floor.
- No pair falls under the near-duplicate threshold (59). The closest pairs are 😀/😃 at 60 and 🥲/😢 at 63.
- With the signs removed, 20 face drawings sit within 33 px of another. The tightest are 🥶/🤕 and 😍/🤩 at 23, and 🫥/😎 at 26. The signs separate them.

**Pending the operator's ruling:** the five faces that rely on signs replacing the eyes (😍 🤩 🤑 😵‍💫 😎). Should an eye-replacing sign count as a distinct face?

**Before these can go into the repo:**
- **A recolour fix.** `recolourHead` recolours only the first face group, which matters for 🥶's cold skin.
- **Colour listings.** Twelve heads need entries in `skin-recolours.json` for the feature colours they paint (mouth interior, tongue, teeth, blush).
- **Registry wiring.** The heads go into the registry and the importer, and then `face-sharing.known.json` shrinks.

**Rendered on:** macOS, native-vector player, approved paper scene. A local render.

## Sheets

- ![batch 1](batch-1-sheet.jpg)
- ![batch 2](batch-2-sheet.jpg)
- ![batch 3](batch-3-sheet.jpg)
- ![batch 4](batch-4-sheet.jpg)
- ![part library](part-library.jpg)
- ![legibility batch 1](batch-1-legibility-22-33-44.jpg)

## Originals

The originals are in `$SA_MEDIA_ROOT/rigging/profrod-unique-faces-20260928/`:
- README with the recipe table;
- `recipes.json`, `parts/` and `heads/index.json`;
- `report.json` and `batch-N-pairs.json`;
- `tools/billing.json` and `tools/rejections.json`.

Their sha256:

```
f90f899433fdad2a6efff7ed86943cf186689748c9573e4fd99938cc265376b9  batch-1-sheet.png
6899ad556471e50fe1fef8e7b621d1859e56820646bc15375e7fd109cb1a1983  batch-2-sheet.png
d6ae944809956c3353ed95b4dc1692abf773f30a1c09e9ca7e86030c1fd6e29f  batch-3-sheet.png
41e19f7af46fce7f948610908fb4c9de2fbc616a2869d76daa62a22eac083b04  batch-4-sheet.png
2112c69337451fdd82a38562007474193c2aa6ea368a57bf2c27ecf6ceb77f4c  part-library.png
e38af3ad50e228c37f8b2f6dd7b5fa6874c4471586af74a499966dcefcb18e9d  batch-1-legibility-22-33-44.png
653a752361cb979ccfc6ba63ba47f4e0ef04464e31cd6f215173c4f5c0bf4c6a  recipes.json
eb4aaf1dbc616c6fda252b72cd846b35a808003fae7ea887b93763aa6872931e  heads/index.json
```
