# SOW — Phase BR: Speech-Bubble Redesign (Organic Balloons) — Rev K · RENDER-SPACE FIX RULED (Z) + RENDER-BASELINE-FIRST + DETERMINISM ANSWER

**Owner:** Phase FX · **Branch:** `feat/54-arxiv` · **Supersedes:** Rev J (immutable).
**Status:** The Rev J escalation is RULED. BR-01's squash bug is fixed as a **standalone correction cut
(Z: one unified true-pixel SVG), built AFTER the operator renders the squash baseline.** BR-02 (A) builds
on the corrected space, after the correction cut is gate-verified. This revision folds master's four
rulings and the determinism answer master required.

---

## 0. LINEAGE (carried from Rev J §0; appended)

A-DRAFT → … → I (BR-01 gate-clean + (A) ruled) → J (render-space bug escalation) →
**K (render-space fix ruled (Z) + render-baseline-first + determinism answer)**. Rev D–J immutable
(content + number).

**Artifacts:** BR-01 (body/wiring/lint-1/lint-2) committed + data-gate-clean. **Next to build:** the BR-01
render-space correction cut (Z), `phase-br-organic-body-viewbox-1`. BR-02 (A) held until that lands.

---

## 0.1 THE GATE-SET LESSON (the finding's real teaching — outranks the fix)

**BR-01 shipped "gate-clean" on three gates that render ZERO pixels.** typecheck, lint:ci, and the 13
goldens are all **data-correctness** gates: they prove the path string is deterministic, encloses, has
3k+1 points. **None renders a pixel.** The squash happens at the SVG-transform layer, AFTER the path
string the goldens check, so it was invisible to every gate that passed. BR-01 passed its gates while
shipping a visibly-broken (0.54× horizontally squashed) body, because **"render is the only verdict" was
not actually in BR-01's gate set** — data-correctness gates were substituted for the pixel verdict and the
result called clean. **Banked, standing doctrine: the render gate is not optional polish — it is THE
verdict, and a cut that changes appearance is not gate-clean until the stills are judged.** Data goldens
prove the geometry is right in data-space and are SILENT on whether it renders right in pixel-space; a
0.54× squash is exactly correct-in-data / wrong-in-pixels. This is why the first ruling is render-first.

---

## 1. THE FOUR RULINGS (master, binding, §7.7)

### Ruling 1 — Run BR-01's render gates NOW, before building the fix (baseline-establishing, not parallel)

Rev J framed the render gates as "parallel, unblocked." **Corrected: they are the gating first step.** The
(Z) fix changes BR-01's committed rendering; its success criterion must be concrete — "the body squashed
to 0.54× now renders at the shape the geometry computes" — which requires a **before** image. Build the fix
first and the after-render is judged against memory; render now and: the squash is visible (independent
confirmation the finding is real, not just arithmetic), there's a before-image, and the fix's success is
concrete. **Operator action: render BR-01 ON-mode now, confirm the squash on the stills (worst on short
text in a wide cap), that's the baseline.** Then FX builds the fix.

### Ruling 2 — Fix = (Z), one unified true-pixel SVG — because it makes shared-points STRUCTURAL

Not "where (A) heads anyway" (FX's weak reasoning). The real reason, against the session's governing
principle (structural beats reconciled, one-source-used-twice beats two-values-verified-to-coincide):
- **(Y) reject** — fixing the div to `width: maxWidth` makes the space uniform by changing LAYOUT (every
  organic bubble always max-width, never shrink-to-content): a visible appearance change (short "Yes."
  floating in a 280px balloon), diverging from the rect's shrink-to-content. Solves a coordinate bug by
  changing user-visible layout — fixing the wrong layer (same error class as fill-only-spline).
- **(X) reject** — true-pixel viewBox but TWO SVGs (spline + separate tail). Fixes the squash, but (A)'s
  shared point is a coordinate in the spline's SVG and a coordinate in the tail's SVG, "the same" only if
  the two coordinate systems are reconciled to align → **continuity-by-alignment at the SVG-boundary
  level**, the tightened criterion's trap one level up.
- **(Z) RULED** — one path, one true-pixel SVG, body+tail as a single contour in a single coordinate
  space. The shared point is one coordinate in one space used twice in one path string — **no second
  coordinate system to disagree with, because no second SVG.** "Renders in two places" is impossible by
  construction, not prevented by alignment. Z is (A)'s principle (one contour, seam impossible) extended
  to the rendering layer (one SVG, two-spaces-disagreeing impossible). X and Z both fix the squash; **only
  Z makes shared-points structural.**

### Ruling 3 — Standalone BR-01 correction cut FIRST, gate-verified; then (A). Do NOT fold into BR-02.

The squash is a BR-01 bug — wrong independent of BR-02 (the body renders squashed even if BR-02 never
happens) — so it's fixed and verified on its own merits: **its own render-gate proving un-squash, its own
flag-OFF byte-identity confirmation, its own determinism re-proof.** Folding it into BR-02 means
squash-fix and tail-unification land together and a wrong still can't be attributed. The flag-OFF gate is
also cleaner standalone: the correction changes ONLY the ON-path spline rendering (viewBox +
content-width estimate), OFF stays byte-identical — a tight, provable boundary. Then (A) builds on a
proven-correct space, so BR-02's render-gate judges only the tail-unification. **One defect, one cut, one
gate — anti-big-bang.** Cut name: `phase-br-organic-body-viewbox-1`.

### Ruling 4 — Content-width deterministic estimate SANCTIONED as a §0-safe third derivation

`estimateContentWidth(text, maxWidth, fontSize)` — the identical shape as `estimateBoxHeight`: a derivation
off the trusted (text, maxWidth, fontSize) pair, deterministic, environment-independent, **NOT a
`getBBox`**. Sanctioned with the height heuristic's three conditions: (a) documented char-width assumption
(a `CHAR_W_RATIO`-class constant), (b) a banked known boundary (wrong on pathological text — a single long
unbroken word — a heuristic bug to tune on stills, NOT an enclosure-proof failure), (c) stills are the
verdict on the three fixtures (short / long-wrapped / multi-line).

**The addition that raises the stakes (master, load-bearing):** because the viewBox now DEPENDS on the
content-width estimate, the estimate is **no longer cosmetic-only** — it determines the coordinate space
the shared points live in. A wrong content-width doesn't just make the body loose (like a wrong height
estimate); **it shifts where the tail-attach points render.** So **the content-width estimate's accuracy
AT THE TAIL-ATTACH EDGE is load-bearing for (A)'s continuity**, not just cosmetic. **Judge the tail-attach
region specifically on the stills**, not just overall body fit — and the short-text case (where the squash
was worst) is where the un-squash is most visible.

---

## 2. DETERMINISM ANSWER (master required this be stated precisely) — (Z-b), property-goldens stay green

Master flagged that Rev J didn't close whether the goldens "stay green by construction" or "re-pin with
fresh proof." The precise answer, verified in-container:

**It is (Z-b): the path COORDINATES change, but the goldens stay green because they assert PROPERTIES, not
literal path strings.**

- **(Z-b), not (Z-a):** for the spline to fill the TRUE rendered box (un-squashed), `boxOrganicPath` must
  be computed for the box it will render into — the **estimated content box** (`estimateContentWidth`,
  `estimateBoxHeight`), NOT the maxWidth cap. So `boxW` changes from maxWidth-cap → estimated-content-width
  → the loop points change → the path `d` string changes. **The seed is UNCHANGED** (still
  `splitSeed(BR_SEED_BASE, normalizeBubbleText(text) + ":" + maxWidth)`), so determinism (same text → same
  path) HOLDS on the new coordinates.
- **The 13 goldens stay green by construction** because every one asserts a PROPERTY, not a literal `d`:
  `pathFor(X) === pathFor(X)` (determinism), `pathFor(X) !== pathFor(Y)` (distinctness), `.toThrow()` (seed
  rule), `estimateLineCount(...) === N` (height). **None pins a literal path string.** Determinism and
  distinctness still hold on the new content-box coordinates → the property-goldens don't re-pin.
- **Fresh determinism proof on the new coordinates:** the correction cut re-runs the 1600-case treatment
  (determinism + enclosure) on the content-box coordinates, so the coordinate change is PROVEN, not
  assumed. The property-goldens stay; a fresh full proof rides along.

So the honest claim: **the fix changes the box the loop fills (maxWidth-cap → estimated content width), so
the path string changes; determinism is re-proven on the new coordinates (1600-case); the 13
property-goldens stay green by construction because they test invariants, not snapshots.** Not
"coordinates unchanged" (false) and not "goldens re-pin" (false — they're property-based); the accurate
statement is the third thing.

---

## 3. THE CORRECTION CUT — `phase-br-organic-body-viewbox-1` (Z), build spec

- **`estimateContentWidth(text, maxWidth, fontSize)`** in `organicBubbleGeometry.ts` (React-free) — a third
  §0-safe derivation; documented `CHAR_W_RATIO`-class assumption; known boundary banked; tail-attach-edge
  accuracy is load-bearing.
- **`OrganicBubbleBody`** renders ONE SVG at true pixel scale: viewBox = the estimated rendered box
  (content width + padding, estimated height + padding), **default `preserveAspectRatio`** (uniform) — no
  `none` stretch. `boxOrganicPath` called with the estimated content box (Z-b).
- **(A) readiness:** this cut establishes the single true-pixel space; (A) then adds the tail into the same
  path/SVG, tail-attach points = spline open-edge as one source used twice (structural, because one space).
  This cut does NOT add the tail — it only fixes the body's render-space (anti-big-bang).
- **Gates (all REAL, Rev I §2 doctrine):** real `tsc` + `eslint` + the test suite (13 property-goldens stay
  green; the 1600-case determinism+enclosure re-proof on content-box coords joins as a committed test);
  **render gate against the squash baseline** (Ruling 1) — body un-squashed, judged on the three fixtures,
  tail-attach region specifically (Ruling 4); **flag-OFF byte-identity** (OFF renders the committed rect/
  tail byte-identical — only ON spline-render changes).

---

## 4. Build order — current

✅ BR-T → ✅ BR-01 (committed, data-gate-clean, **render-space bug → correction cut Z next**) →
**[render baseline NOW] → `phase-br-organic-body-viewbox-1` (Z correction) → BR-02 (A)** → BR-04 → BR-03 →
BR-05. RQ parallel.

---

## 5. Operating protocol & immediate next

Unchanged (§7 FX SOW). **Standing doctrine banked this rev (§0.1): the render gate is THE verdict, in the
gate-set of every appearance-changing cut — data-correctness gates do not substitute for it.** Plus Rev I
§2 (real tsc+eslint+tests pre-ship) and Rev H §7 (immutable revision numbers).

**Immediate next actions, in order:**
1. **Operator (gating, FIRST):** render BR-01 ON-mode now; confirm the squash on the stills (worst on short
   text in a wide cap). **That is the baseline the (Z) fix is judged against.**
2. **FX (after baseline):** build `phase-br-organic-body-viewbox-1` (Z) — `estimateContentWidth`, one
   true-pixel SVG, uniform aspect, `boxOrganicPath` on the content box; real tsc+eslint+tests + the
   1600-case determinism re-proof; ships for the operator to apply + render against the baseline.
3. **Operator:** apply (Z), render, confirm un-squash (tail-attach region specifically), flag-OFF
   byte-identity, commit.
4. **FX (then):** build BR-02 (A) on the corrected single true-pixel space.

**For master, in one line:** ruling folded — render the squash baseline FIRST (the render gate was missing
from BR-01's gate-set, which is the finding's real lesson), then fix via (Z) one unified true-pixel SVG
(the only option that makes shared-points structural, not reconciled), as a standalone correction cut
gate-verified before (A); content-width sanctioned as a §0-safe third derivation with tail-attach-edge
accuracy load-bearing; and the determinism answer is (Z-b) — path coordinates change but the 13
property-goldens stay green by construction (they test invariants, not snapshots), with a fresh 1600-case
proof on the new content-box coordinates.
