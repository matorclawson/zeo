# Prof Rod expression heads, re-registered on the APPROVED head (org#730 Amendment 24 G4.2)

**Approved head:** the approved scene's head asset, digest `sha256:63366545…`. It is the post-SOW-92/94 chin- and hair-corrected `head.svg`, sha256 `bf8f5980…`, from `native-cardboard-layers-20260910-v1/review-v1/parts/head.svg`. Kits v1 and v2 had used the older head (`bc22e3aa…`, from pilot-head `959beb8d…`).

## How each head is built

1. **Base.** The approved head's 31 paths, verbatim.
2. **Face features.** The expression drawing's paths (Nano Banana + Recraft; `tmp/expression-set/20260926150005/vectorized`) go on top, shown **only through a mask**. The mask is the approved head's four skin paths, inset by 12 units (in the 2048 frame).
   - Inside the mask, the expression supplies the eyes, brows, glasses, nose and mouth.
   - Everywhere else (hair, outline, ears, chin, neck) is the approved head.
3. **Registration.** Each expression is fitted to the approved head with a scale-and-translate search over the dark hair and outline mask above the chin.
   - The mismatch drops from 22–24% (kit v2's matrix) to 5.7–8.2%.
   - The residual is the expression's own hair curls, and the mask hides it.
4. **Palette.** The expression's fills are snapped to the approved palette (distance under 20 RGB). The open-mouth dark red (114,21,15) has no approved counterpart, so it is kept.

**Blink:** the approved blink overlay, taken from approved clip frame 34.

## Measured (engine native-vector player, approved paper scene, 1024 px, macOS host)

Each expression head was compared with the canonical rest frame. The only change is the head asset.

- **Pixels changed:** 4.2k–6.4k per expression.
- **Location:** all inside x 459–603, y 377–564 (the face). There are 0 changed pixels in the hair, outline, chin or body.
- The per-head numbers are in `report.json`. The native assets (with digests) are in `heads/head-<expr>.native.json`.

## Files

**Sheets:**
- `expression-heads-approved.png` (the one sheet)
- `expression-figures-approved.png` (on the full figure)

**Rebuild:** `node tools/fit.mjs <scratch>`, then `node tools/heads.mjs <scratch> <out>`, then `node tools/measure.mjs <out>`. The engine is read-only, at comic-h5-reading-order d4640afb.

**Qualification: UNKNOWN until the operator reviews.**

## Also in this record

- `before-kit-v2-expression-sheet.png`: the same expressions as kit v2 had them, on the old head, for comparison.
- `kit-v2-RETIRED.md`: the retirement record for kit v2 (Amendment 24 G3.1), also saved in the vault kit directory.
