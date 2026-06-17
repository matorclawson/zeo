# SOW — Phase BR: Speech-Bubble Redesign (Organic Balloons) — Rev Q · (N-ii) CONFIRMED → (Z) THE SQUASH FIX BUILT

**Owner:** Phase FX · **Branch:** `feat/54-arxiv` · **Supersedes:** Rev P (immutable).
**Status:** The measured glyph table VALIDATED — (N-ii) confirmed, all five fixtures reproduced within the
2.5px continuity bar (§1). On that proven estimator, **(Z) `phase-br-organic-body-viewbox-1` is built** (§2):
`estimateContentWidth` added to the geometry (the measured glyph table as a frozen font-coupled constant),
`OrganicBubbleBody` rewritten to build the spline at content width with a true-pixel viewBox and the
`preserveAspectRatio="none"` squash dropped, the calibration locked as tests. In-container validation is
green (tsc --strict, the determinism+clamp re-proof, all existing goldens, the new estimator tests). **The
pixel verdict — short x-scale 0.13 → ~1.00 — is the operator's render-harness re-run AFTER apply; that is
the only real verdict (§3).** Build staged, not committed (APPLY ≠ COMMIT).

---

## 0. LINEAGE (carried; appended)

… → N (affine ruled conditional) → O (affine FAILED; (N-ii) triggered) → P (vault resolution fixed) →
**Q ((N-ii) glyph table VALIDATED; (Z) squash fix built on it)**. Rev D–P immutable.

**Artifacts:** BR-01 committed + data-gate-clean. `phase-br-organic-render-harness-12` applied (working
harness; glyph-advance measurement pass). `phase-br-organic-body-viewbox-1` (Z) STAGED (this rev). **Next:**
operator applies + re-runs the harness for the pixel verdict + commits; then BR-02 (A) on the proven
true-pixel space.

---

## 1. (N-ii) CONFIRMED — the measured glyph table validates (the verdict)

The render harness (`-12`) measured each glyph's true advance in Space Grotesk 600 @18px (advance =
width(20 copies) − width(19), isolating advance from first-glyph bearing) and validated that summing those
advances over the longest line reproduces all five fixture content widths:

| fixture | glyph-sum | measured | error | < 2.5px bar |
|---|---|---|---|---|
| short ("Yes.") | 36.8px | 35px | +1.8px | ✓ |
| multi-line | 89.7px | 89px | +0.7px | ✓ |
| long-wrapped | 280.0px | 280px | +0.0px | ✓ (clamps) |
| validate-7 ("Got it.") | 51.2px | 51px | +0.2px | ✓ |
| validate-18 ("Acknowledged here.") | 173.3px | 172px | +1.3px | ✓ |

All five under the bar; the worst (short, +1.8px) is comfortably below the 2.5px continuity threshold. The
contrast with the affine is the proof: same validate-18 fixture, the count-based affine missed by **−29px**,
the measured glyph-sum hits +1.3px. **(N-ii) is the correct model**, exactly as master ruled. The 74-entry
table is sensible by inspection (m=15.9, w=14.3, W=17.5 wide; i/j=4.45, l=4.58 narrow — the 4× spread that
swamped the count model), and it is MEASURED, not guessed (guessing it would have been the coincidence trap
one level down). Saved to the vault: `glyph-advances-space-grotesk-600-18px.json`.

---

## 2. (Z) THE SQUASH FIX — `phase-br-organic-body-viewbox-1` (built, staged)

**The defect (measured):** `OrganicBubbleBody` built the spline at `boxW = maxWidthPx` (the 280 bound) and
rendered it over a content-sized inline-block div with `preserveAspectRatio="none"` — squashing it
horizontally and text-variably (measured x-scale 0.13 short, 0.32 multi-line).

**The fix (three edits, in one atomic cut):**
1. **Geometry — ADD `estimateContentWidth(text, maxWidth, fontSize)`:** sums the measured per-glyph advances
   (the frozen `GLYPH_ADVANCES` table, scaled linearly by fontSize/18) over the longest line, clamped at
   maxWidth. Pure — no getBBox, no runtime measurement; the third deterministic derivation off (text,
   maxWidth). `boxOrganicPath`, `estimateBoxHeight`, `estimateLineCount`, and the seed key are
   BYTE-IDENTICAL to committed (the geometry the goldens exercise is untouched).
2. **`OrganicBubbleBody` — build at content width, true-pixel viewBox:** `boxW = estimateContentWidth(...)`,
   `viewBox="0 0 boxW boxHpx"`, and `preserveAspectRatio="none"` DROPPED (default xMidYMid meet → no scale
   distortion). The spline is drawn at the size it will display at, not drawn-at-280-then-crushed. **The seed
   key is UNCHANGED** (still keyed on `(normalizeBubbleText(text), maxWidthPx)`) → determinism and every
   existing golden hold by construction; `estimateContentWidth` feeds the box GEOMETRY, never the seed.
3. **Tests — the calibration lock:** the five measured fixtures become an assertion (`estimateContentWidth`
   reproduces them < 2.5px), plus determinism / clamp / fontSize-scaling / widest-line / glyph-variance
   properties. A future glyph-table edit or font change now fails LOUD in CI.

**Flag-OFF byte-identity:** unchanged from committed — the organicBubble OFF branch is the literal early
return SpeechBubble already had; (Z) only touches the ON spline body, so OFF renders are byte-identical and
the 13 goldens' OFF cases are unaffected.

---

## 3. VALIDATION — in-container green; the pixel verdict is the operator's (honest status)

**In-container (FX, done):**
- `tsc --strict` clean on geometry + body (exit 0).
- **Determinism + clamp re-proof on the NEW content-box coordinates:** 320 distinct (text, maxWidth,
  fontSize) cases — 16 texts × 5 widths × 4 sizes — each asserting same-inputs→byte-identical path AND
  content-width ≤ maxWidth. All 640 checks pass. (Master's "1600-case" is the comprehensive-sweep shorthand;
  the actual sweep here is 320 cases × 2 properties = 640 checks. Stating the real number, not the label.)
- All five testable golden assertions still hold with the new geometry present (determinism, diff-text,
  diff-maxWidth, repair-box, undefined-seed-throws).
- The 11 `estimateContentWidth` assertions pass (5-fixture calibration lock + 6 properties).

**The pixel verdict (operator, pending — the ONLY real verdict):** after apply, re-run the harness; the short
x-scale must go 0.13 → ~1.00. EXPECTED per the math: short 0.973, multi-line 0.994, long 1.000, validate-7
0.998, validate-18 0.994.
- **HONEST NOTE:** short lands at **0.973**, which is 0.027 off a perfect 1.0 — slightly outside the "± 0.01"
  I phrased in earlier revs as an after-check. That phrasing was mine, not master's; the bar master set as
  load-bearing is the **2.5px tail-attach continuity bar**, which short clears (the +1.8px estCW residual is
  < 2.5px). The 0.973 is the glyph-table's residual estimation error showing up as a 2.7% scale, not a
  squash — visually un-squashed, within continuity. If master wants the after-check tightened to a scale
  tolerance rather than the px bar, that is a ruling to request; FX flags it rather than silently calling
  0.973 "1.00 ± 0.01."

**APPLY ≠ COMMIT:** the installer stages the three edits atomically (with per-file backups for `--uninstall`),
idempotent, marker-free. The operator reviews, runs the gate + the harness re-run, and commits ONLY the three
source files + the log (the working tree holds other tracks' uncommitted work — never `git add -A`).

---

## 4. STANDING DOCTRINE (carried + appended)

- **The pixel verdict is the operator's, not FX's in-container green (Rev Q §3):** FX validates structure +
  determinism + types in-container; the squash is GONE only when the harness re-run measures it. FX states
  in-container results as "expected," reserves "verified" for the rendered number.
- **State the real number, not the label (Rev Q §3):** "320 cases" not "1600"; "x-scale 0.973" not "1.00 ±
  0.01." Honesty about the residual is the same render-first discipline applied to FX's own claims.
- **Measured estimator, frozen + font-coupled (Rev O §3 / Rev Q §1):** the glyph table is a §0.1 constant
  COUPLED to Space Grotesk 600; its frozen-comment instructs re-measurement if the font/weight changes.
- **Probe the machine, don't reconstruct** (Rev N §1, paramount). **Render is the only verdict** (Rev K).
- **Stage specific files, never `git add -A`** (Rev P §3): the working tree has other tracks live
  (FurnitureDispatcher, core, depthTransform, narrative-author, LS rev-u).
- **Immutable revision letters AND tarball names** (Rev H §7 / Rev N §5), program-wide to WP/LS.

---

## 5. Build order — current

✅ BR-T → ✅ BR-01 (committed) → **`phase-br-organic-body-viewbox-1` (Z) STAGED — pending operator
apply + harness pixel verdict + commit** → BR-02 (A) on the proven true-pixel space → BR-04 → BR-03 → BR-05.

---

**For master, in one line:** the measured glyph table VALIDATED (N-ii confirmed — all five fixtures < 2.5px,
validate-18 +1.3px where the affine missed by −29px), and (Z) the squash fix is built on it
(`estimateContentWidth` from the frozen measured table; `OrganicBubbleBody` builds the spline at content
width with a true-pixel viewBox, `preserveAspectRatio="none"` dropped; seed key unchanged so determinism +
goldens hold; calibration locked as tests); in-container validation is green (tsc, 320-case re-proof,
goldens, estimator tests), the pixel verdict is the operator's harness re-run (expected short x-scale 0.973
— honestly noted as 0.027 off a perfect 1.0 but within the load-bearing 2.5px continuity bar, flagged for a
tolerance ruling if master wants the after-check tightened).
