# Prof Rod native character kit v2 (2026-09-26)

**Kit.** `character.json` (`ducktyper-native-character/1`, 40 assets, 39 drawings).
- **Front view:** 14 parts. Pelvis → torso → head; torso → upper arm → forearm → hand; pelvis → thigh → shin.
- **Hands:** 6 drawings each (relaxed, open, point, fist, thumbs, holding).
- **Head:** 10 drawings (canonical, blink and 8 expressions), selectable per key in any pose.
- **Side view (`profile-right`):** 6 parts.
- **Sources:** the parts are Nano Banana + Recraft SVGs, used verbatim. The canonical head, blink and neck come from kit v1.

**Cardboard (Am. 22 C1).** One `nativeCardboardSheet` over the whole posed figure, with no per-part backings.
- **Bounds:** the kit viewBox. The build refuses any frame that comes within 30 units of it; the closest is 34 units.
- **Material:** rim 5, depth 12, core #c6ab7c × 0.55, one light at (0.55, 1).
- **Rim:** the engine's dilate is even across every pose (`rim-zoom.png`). The only artefact is slightly squared rim ends on thin fingertips.
- **No new smoother was written.**

**Ids (Am. 22 C6.1).** Every asset's ids are prefixed. The build throws `DUPLICATE_ELEMENT_ID` on a clash; all 25 ids are unique.

**Clean ranges (degrees).**

| Joint | Range |
|---|---|
| shoulders | −60…+180 outward and overhead |
| elbows | ±150 |
| wrists | ±30 |
| hips | ±30 |
| knees | 0…90 |
| neck | ±12 |
| waist | ±10 |
| side arms | −75…+60 |
| side legs | ±40 |

**Poses.** rest, blink, present, point-left, point-right, explain, shrug, think (fist to chin), celebrate (arms up), wave, thumbs-up, lean-in, hands-on-hips, walk-in-place.
- **Side:** `walk` (1.2 s cycle) and `walk-across` (a 653-unit root move over 3 s, speed matched to stride).
- **Video:** `walk-across-hud/scene.mp4`.

**Off-model issues, for the operator.**
- **Sweater:** the generated one is a darker, two-tone red with a ribbed hem and cream lettering; the canonical is a flat bright red with near-white lettering.
- **Proportions:** the torso is about 10% larger, and the legs and shoes slimmer.
- **Present pose:** the palms hang downward.
- **Side art:** the side arms have baked fists, with one baked elbow bend. The side legs have no knee, so the walk is stiff-legged. The side head is a different drawing, so the expressions exist only in the front view.

**Verification.**
- Schema and player admission OK, with all 40 asset digests verified.
- Socket error 4.7e-13 over 1,156 samples.
- Every action compiles.

**Rebuild.** `node tools/v2/build2.mjs <dir> && node tools/v2/sheets2.mjs <dir> && node tools/v2/v1resheet.mjs <dir>`
