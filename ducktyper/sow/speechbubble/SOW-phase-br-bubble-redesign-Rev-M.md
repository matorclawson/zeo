# SOW — Phase BR: Speech-Bubble Redesign (Organic Balloons) — Rev M · RENDER BASELINE CAPTURED (MEASURED) + HARNESS-GAP DOCTRINE + (Z) CLEARED TO BUILD

**Owner:** Phase FX · **Branch:** `feat/54-arxiv` · **Supersedes:** Rev L (immutable).
**Status:** The BR-01 squash baseline is **captured in pixels** via the render harness
(`phase-br-organic-render-harness-2`). The finding is **confirmed and the squash is SEVERE and
text-variable** — far worse than FX's arithmetic estimate (which is exactly why master ruled
render-baseline-first). The calibration targets for `estimateContentWidth` are now **measured, not
estimated** (§2). The (Z) correction cut is cleared to build against real numbers (§3). A standing
doctrine corollary is banked: an appearance-changing primitive cut must include the harness that renders
it, or it is not gate-able (§1).

---

## 0. LINEAGE (carried from Rev L §0; appended)

A-DRAFT → … → K (fix ruled (Z) + render-baseline-first) → L (Rev K ratified + proof-blindness) →
**M (render baseline captured + harness-gap doctrine + (Z) cleared)**. Rev D–L immutable (content + number).

**Artifacts:** BR-01 (body/wiring/lint-1/lint-2) committed + data-gate-clean.
`phase-br-organic-render-harness-2` applied (the render harness; -1 superseded for import-resolution
failures, see §1). **Next to build:** `phase-br-organic-body-viewbox-1` (Z), against the §2 baseline.

---

## 1. THE RENDER-HARNESS GAP (the finding's deepest lesson — banked as doctrine corollary)

Capturing the baseline required building a render harness, because **BR-01 had no render path at all.**
The recon found: the `organicBubble` flag is **not plumbed through any render path** (`ComicSpeechBubble`
renders `<SpeechBubble>` without forwarding it; `BubbleAdapter` doesn't reference it), and there are **no
bubble fixtures**. So the ON branch was literally unreachable by any existing render command. **That is
the mechanical reason the squash shipped unseen: not a failure to look, but no wiring through which to
look.**

**Doctrine corollary (standing, banked):** "render is the only verdict" (Rev K §0.1) is EMPTY without a
render path. So **an appearance-changing primitive cut must INCLUDE the harness that renders it** — or it
is not gate-able, and therefore not done. BR-01 was declared "gate-clean" on three data-correctness gates
while being impossible to render. The harness (`phase-br-organic-render-harness-2`) is what should have
shipped WITH BR-01; committing it makes it the permanent render gate for every future appearance-changing
comic-primitives cut.

**Harness build notes (banked — environment-specific resolution, invisible to structural reasoning):**
the `-1` harness failed to import on the real machine for reasons only running it surfaced:
`@sa/comic-primitives` barrel drags every primitive + hits `@sa/brand`'s `exports` gate (no `./colors`
subpath); `.mjs` entry broke the `.tsx` transform; top-level `await` forced a cjs-transform error. `-2`
fixes all four: `.ts` entry, direct relative import of `SpeechBubble` (not the barrel), sibling
`harness.tsconfig.json` with the `@sa/*` path map (mirroring the repo's resolution), async-IIFE body. Each
was reproduced + fixed in-container against a faithful module graph — the same real-tools discipline as
Rev I §2.

---

## 2. THE BASELINE — CAPTURED IN PIXELS (measured, not estimated)

The harness rendered the three fixtures ON + OFF at maxWidth=280, fontSize=18 (real SpeechBubble, real
geometry, Chromium). **The OFF rect bubbles render perfectly** (clean rounded rects + committed tail).
**The ON organic bodies are squashed**, text-variably, measured from the rendered pixels:

| fixture | rendered content width | x-scale (contentW / maxWidth) | severity |
|---|---|---|---|
| short ("Yes.") | ~36px | **0.13** | SEVERE — the spline renders as a vertical-zigzag "seismograph", not a balloon |
| multi-line ("Line one.\n…") | ~90px | **0.32** | moderate |
| long-wrapped (fills the cap) | ~280px | **1.00** | none — outline nearly clean (text fills maxWidth) |

**The finding is confirmed in pixels, and the squash is FAR worse than FX's 0.54 arithmetic estimate on
the short case (0.13 actual).** This is the value of render-baseline-first stated concretely: FX's estimate
was off by ~4× on the worst case; the pixels are the truth, the arithmetic was not. The squash is
`contentWidth/maxWidth` made visible — text-variable exactly as predicted (worst on short, none on long).

**Path-data confirmation:** the short fixture's emitted path spans x ≈ -14 → 297 (~311 units wide) in a
280 viewBox, built around cx=140 — the geometry computes a ~311-unit blob that renders into a ~36px
content box → crushed to ~12%. The data-goldens passed on this path (it's deterministic + encloses its
box); the render shows it crushed. §0.1, in pixels.

### CALIBRATION TARGETS for `estimateContentWidth(text, 280, 18)` (the numbers it must reproduce):
- "Yes." (4 chars) → **~36px** → ~9px/char → CHAR_W_RATIO ≈ 0.50 at fontSize 18
- "Line one." (longest line ~9 chars) → **~90px** → ~10px/char → ratio ≈ 0.55
- long-wrapped → **caps at 280** (longest line exceeds the cap)

**The existing `CHAR_W_RATIO = 0.52`** (already in `estimateBoxHeight`) is in the right ballpark for width
too (~0.50–0.55 measured). So `estimateContentWidth` = `min(maxWidth, ceil(longestLineCharCount × fontSize
× CHAR_W_RATIO))` should calibrate close on the first try — judged on the stills, tail-attach region
specifically (Rev L §2).

---

## 3. THE (Z) CORRECTION CUT — cleared to build against the measured baseline

`phase-br-organic-body-viewbox-1` (per Rev L §2, now with measured targets):
- **`estimateContentWidth(text, maxWidth, fontSize)`** in `organicBubbleGeometry.ts` — the sanctioned §0
  third derivation, calibrated to §2 (longest-line chars × fontSize × CHAR_W_RATIO, capped at maxWidth).
  Documented assumption, banked boundary, stills-judged, tail-attach-edge accuracy load-bearing.
- **One true-pixel SVG**, viewBox = `(estimateContentWidth + padX) × (estimateBoxHeight + padY)`, default
  (uniform) preserveAspectRatio — NO `none`. `boxOrganicPath` called with the estimated content box (Z-b:
  coordinates change, seed unchanged, 13 property-goldens stay green, fresh 1600-case proof on new coords;
  the proof guards determinism NOT estimate-correctness — Rev L §0.1).
- **Flag-OFF = literal early-branch** (Rev L §2): new code unreachable when off → byte-identity by
  construction.
- **Gates:** real tsc + eslint + tests (Rev I §2); **re-run the SAME render harness** (Rev M §1) — the
  short fixture's x-scale must go **0.13 → ~1.0** (un-squashed). That before/after on the identical
  instrument is the render verdict on estimate-correctness (the only gate that can deliver it, Rev L §0.1).

**Harness measurement-bug note (non-blocking):** the harness's numeric self-report returned `undefined`
this run (the `page.evaluate` measurement path failed — likely `networkidle` resolving before layout
settled, so `clientWidth` read empty). The IMAGES were ground truth and §2's numbers were measured from
the rendered PNGs directly. A harness `-3` patch (add `waitForSelector('[data-bubble]')` + explicit
`getBoundingClientRect`) will restore the numeric self-report so the after-fix comparison is automatic;
folded alongside (Z), not gating it.

---

## 4. Build order — current

✅ BR-T → ✅ BR-01 (committed; **render baseline captured — squash confirmed §2**) →
**`phase-br-organic-body-viewbox-1` (Z, BUILDING against §2 targets)** → BR-02 (A) → BR-04 → BR-03 → BR-05.
RQ parallel.

---

## 5. Operating protocol & immediate next

Unchanged (§7 FX SOW). **Standing doctrine (deepened this rev §1):** an appearance-changing primitive cut
must include the harness that renders it, or it is not gate-able. Plus: render is the only verdict on
estimate-correctness (Rev L §0.1); every new estimate is a new surface the data-gates can't see; real
tsc+eslint+tests pre-ship (Rev I §2); immutable revision numbers (Rev H §7).

**Immediate next actions:**
1. **FX:** build `phase-br-organic-body-viewbox-1` (Z) against the §2 measured targets (`estimateContentWidth`
   calibrated to ~36px short / ~90px multi-line / cap long; one true-pixel SVG; OFF early-branch; 1600-case
   determinism re-proof; real tsc+eslint+tests) + the harness `-3` measurement fix. Ship for the operator
   to apply + re-render.
2. **Operator:** apply (Z), re-run the harness, confirm the short x-scale → ~1.0 (un-squash), tail-attach
   region judged on the stills, flag-OFF byte-identity, commit.
3. **FX (then):** BR-02 (A) on the proven single true-pixel space.

**For master, in one line:** the render baseline is captured in pixels — the squash is confirmed and SEVERE
(short-text x-scale 0.13, far worse than FX's 0.54 estimate, which is exactly why render-first was ruled),
text-variable as predicted; the calibration targets for estimateContentWidth are now measured (~36/~90/cap),
CHAR_W_RATIO≈0.52 lands close; and the deepest lesson is banked as doctrine — BR-01 shipped squashed because
it had no render path at all, so an appearance-changing primitive cut must include the harness that renders
it. (Z) builds against the measured targets next.
