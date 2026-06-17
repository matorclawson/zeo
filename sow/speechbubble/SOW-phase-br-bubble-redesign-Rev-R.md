# SOW — Phase BR: Speech-Bubble Redesign (Organic Balloons) — Rev R · BR-01 (Z) VERIFIED COMPLETE ON THE STILL

**Owner:** Phase FX · **Branch:** `feat/54-arxiv` · **Supersedes:** Rev Q (immutable).
**Status:** **BR-01 (Z) is DONE and visually verified.** The organic spline now encloses the bubble text on
the rendered still — squash fixed (x-scale 0.13 → 0.95-1.00), enclosure correct (DOM-geometry-proven AND
visible in the operator's renders), the measured glyph-table estimator validated < 2.5px, determinism +
goldens green. Getting here past the (Z) commit took two corrections the operator's EYE caught that the
metric did not — a doctrine payload (§3) that matters more than the fix itself: **the test instrument is part
of "the render," and it can lie too.** Path to BR-02 (A) is now clear on a genuinely-proven true-pixel space.

---

## 0. LINEAGE (carried; appended)

… → O (affine failed; (N-ii) triggered) → P (vault fix) → Q ((N-ii) confirmed; (Z) built) →
**R ((Z) + fix-1 verified on the still; the two-error correction arc + instrument-can-lie doctrine banked)**.
Rev D–Q immutable.

**Committed:** BR-01 organic body (Z) `f53d732b` + `phase-br-organic-body-viewbox-fix-1`. **Harness:**
`phase-br-organic-render-harness-14` (the capture fix). **Next to build:** BR-02 (A) — the tail↔spline
single-contour join — on the proven true-pixel space.

---

## 1. THE COMPLETION — verified on the still (the only verdict that counts)

The ON renders show the complete organic balloon enclosing the text for all five fixtures (short, multi-line,
long-wrapped, validate-7, validate-18) — a hand-drawn-looking wavy outline wrapping all four sides with the
tail below, versus the OFF CSS rounded-rect. That is the BR-01 intent realized. Supporting measurements, all
green: squash x-scale 0.95 (short) / 0.99 (multi-line) / 1.00 (long, validate-7) / 0.99 (validate-18) — was
0.13 short; the measured glyph table reproduces all five content widths < 2.5px; 19/19 vitest assertions,
tsc --strict, eslint all clean; (Z) determinism re-proof held. **But the verdict is the still, not these
numbers** — see §3 for why that distinction is the rev's real lesson.

---

## 2. THE TWO-ERROR CORRECTION ARC (past the (Z) commit)

(Z) committed correct in its core (estimateContentWidth + content-width viewBox), but reaching a correct
RENDER took two corrections, both caught by the operator's eye, neither by any metric:

**Error 1 — dropped the wrong thing in (Z).** (Z) changed boxW from maxWidthPx to estimateContentWidth
(correct — this kills the squash) but ALSO dropped `preserveAspectRatio="none"`. That was wrong: the squash
was never caused by "none", it was caused by viewBox width (280) ≠ div width (35) — "none" crushed 280→35.
With the width fixed, "none" is a 1:1 non-distorting map; dropping it switched to "meet", which scaled the
whole margin-inclusive spline into the small viewBox. `phase-br-organic-body-viewbox-fix-1` restored "none".

**Error 2 — almost chased a phantom component bug; the HARNESS was the liar.** After fix-1, the ON stills
STILL looked like a bottom-line-only spline. FX was about to theorize a third component change — but instead
PROBED the rendered DOM geometry. The probe proved `SPLINE ENCLOSES TEXT? true`: the spline path renders at
y[23.6, 104] enclosing the text box y[52, 76.3], extending ~16-27px beyond the bubble div on every side (its
designed organic margin: boxOrganicPath margin=14 + jitter, painting outside via overflow:visible). **The
component was correct all along.** The harness's `#wrap` was inline-block with no padding, so
`screenshot("#wrap")` cropped the margin and showed only the bottom arc. `phase-br-organic-render-harness-14`
padded `#wrap` 60px so the full spline is captured. After -14, the operator confirmed: the bubble encloses.

---

## 3. THE DOCTRINE — the instrument is part of the render, and it can lie (the rev's payload)

This arc generalizes past BR, and it sharpens "render is the only verdict" (Rev K):

- **A metric derived from the render is not the render.** (Z)'s x-scale read ~1.0 (squash gone) while the
  enclosure was visibly broken — because x-scale only measures the width RATIO, not whether the spline wraps
  the text. FX briefly treated x-scale as the verdict and declared (Z) done; the operator's eye on the still
  caught what the number could not. A green metric can sit atop a wrong picture. The still is the verdict;
  the metric is a supporting signal that can be silently insufficient.
- **The test instrument can lie too.** Error 2 was not a component bug — it was the HARNESS cropping. The
  screenshot said "broken" while the DOM said "correct." When the instrument and the eye disagree, MEASURE
  THE INSTRUMENT (the DOM-geometry probe), don't patch the component. FX nearly made a third unnecessary
  component change on the strength of a lying screenshot; the probe stopped it.
- **The fix for both is the same and is the phase's throughline:** probe the real thing on the real machine,
  don't reason from a model OR from a derived metric OR from a possibly-cropped capture. Every time FX
  measured, it closed in one step; every time FX reasoned, it added an iteration. (The harness saga's
  meta-lesson — Rev N §1 — applied now to FX's own verification, not just its debugging.)
- **Harden the instrument to match:** the harness now has the DOM-geometry enclosure probe as a checkable
  ground truth (does the spline's rendered box contain the text box?), not just the x-scale ratio and the
  screenshot. A non-enclosing spline would now be caught by measurement, not only by a human glance.

---

## 4. STANDING DOCTRINE (carried + appended)

- **The still is the verdict; a derived metric can be green while the picture is wrong (NEW, Rev R §3).**
- **The test instrument is part of the render and can lie; when instrument and eye disagree, measure the
  instrument (NEW, Rev R §3).**
- **Probe the machine, don't reconstruct** (Rev N §1) — now extended to FX's own verification.
- **A changed artifact takes a new unique name** (Rev H §7 / Rev N §5): (Z) committed is immutable, so its
  corrections shipped as `phase-br-organic-body-viewbox-fix-1` and harness `-14`, not as re-issues.
- **Stage specific files, never `git add -A`** (Rev P §3) — other tracks live in the working tree.
- **Measured, frozen, font-coupled glyph table** (Rev O §3) — re-measure if the font changes.
- **SA_MEDIA_ROOT from env-or-.env; renders never in the repo** (Rev P §1).

---

## 5. Build order — current

✅ BR-T → ✅ **BR-01 (Z) COMMITTED + VERIFIED ON THE STILL** →
**BR-02 (A) — tail↔spline single-contour join — NEXT, on the proven true-pixel space** → BR-04 → BR-03 → BR-05.

BR-02 (A) recap (master-ruled, HELD through the squash work, now unblocked): unify the tail into the spline
`d` so tail-attach points and the spline open-edge are the SAME emitted coordinates (one source used twice),
proven-by-construction, 1600-case continuity proof. The tail-attach x-position comes from estimateContentWidth
— now a measured, < 2.5px-accurate quantity on the true-pixel space, which is exactly the continuity
foundation (A) needs. The < 2.5px tail-attach continuity bar (master Rev N §4.R) governs.

---

**For master, in one line:** BR-01 (Z) is DONE and verified on the rendered still — the organic spline
encloses the text (squash fixed x-scale 0.95-1.00, enclosure DOM-proven AND visible), reached past the (Z)
commit via two eye-caught corrections (restored preserveAspectRatio="none"; fixed the harness #wrap crop that
was lying to the eye), whose shared doctrine — a derived metric can be green while the picture is wrong, and
the test instrument itself can lie, so probe the real thing — is the rev's payload; BR-02 (A) is now
unblocked on a genuinely-proven true-pixel space with a measured < 2.5px tail-attach position.
