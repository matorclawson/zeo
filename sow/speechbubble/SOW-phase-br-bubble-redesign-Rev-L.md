# SOW — Phase BR: Speech-Bubble Redesign (Organic Balloons) — Rev L · REV K RATIFIED + PROOF-BLINDNESS CORRECTION (the §0.1 lesson, one level deeper)

**Owner:** Phase FX · **Branch:** `feat/54-arxiv` · **Supersedes:** Rev K (immutable).
**Status:** Rev K **ratified** (all four rulings + the (Z-b) determinism answer confirmed correct). Master
added one load-bearing correction that Rev K stated implicitly and must hold explicitly: **the property-
goldens and the 1600-case proof guard DETERMINISM, not the CORRECTNESS of `estimateContentWidth` — that is
a pixel verdict only the render gate delivers.** This is the §0.1 gate-set lesson one level deeper, and it
re-sharpens why render-baseline-first is gating. Build order unchanged; the understanding is sharpened
before building.

---

## 0. LINEAGE (carried from Rev K §0; appended)

A-DRAFT → … → J (render-space bug escalation) → K (fix ruled (Z) + render-baseline-first + determinism
answer) → **L (Rev K ratified + proof-blindness correction)**. Rev D–K immutable (content + number).

**Artifacts:** BR-01 committed + data-gate-clean. **Next to build:** `phase-br-organic-body-viewbox-1` (Z
correction), AFTER the operator renders the squash baseline. BR-02 (A) after that.

---

## 0.1 THE PROOF-BLINDNESS CORRECTION (§0.1 lesson, one level deeper — the load-bearing addition)

Rev K's determinism answer (Z-b: path coordinates change, the 13 property-goldens stay green by
construction because they test invariants not snapshots) is **correct**. But it hides something that must
be explicit before building:

**Property-goldens staying green is a STRENGTH for determinism and a BLIND SPOT for correctness.**
`pathFor(X) === pathFor(X)` is true for *any* deterministic function of X — including a buggy one.
`pathFor(X) !== pathFor(Y)` is true for *any* function that distinguishes inputs — including one that
distinguishes them wrongly. Enclosure holds for *whatever box the loop is handed* — including the wrong
box. So **the property-goldens and the fresh 1600-case proof will PASS whether `estimateContentWidth` is
right or wrong.** Verified concretely (in-container): under a deliberately wrong estimator (always returns
`maxWidth/2`, ignoring the text), determinism passes, distinctness passes, enclosure passes — all green,
on a box that's completely wrong.

**This is the §0.1 lesson one level deeper.** §0.1: the data-goldens proved the path correct-in-data and
were silent on pixels (the squash). Now: the property-goldens prove the path deterministic-and-enclosing
and are silent on whether `estimateContentWidth` matches the *actually rendered* content box. **The thing
the goldens structurally cannot catch is exactly the new determinism surface being added.** The general
form, banked as standing doctrine: **every new estimate is a new surface the data-gates cannot see, so the
render verdict is load-bearing for each one — not once.** (BR-01 added the height heuristic; this cut adds
content-width; each is invisible to the property-goldens by construction.)

**Consequence for this cut's gate-reasoning (explicit, so it is not re-conflated):**
- The 1600-case re-proof guards that the new content-box coordinates are **deterministic-and-enclosing**.
- It does **NOT** guard that they are the **RIGHT** coordinates (that `estimateContentWidth` matches the
  rendered box). That is a **pixel verdict, unprovable in data-space — the render gate's job.**
- So **render-baseline-first is gating, not ceremony**, precisely because the estimate's correctness is
  invisible to every data-gate and only the render delivers it.

---

## 1. RENDER BASELINE = CALIBRATION DATA (Rev K Ruling 1, sharpened by master)

Rev K framed the baseline render as "confirm the squash is real so the finding isn't just arithmetic." It
is that **plus** the measurement against which `estimateContentWidth`'s accuracy is judged:

**The observed squash factor IS `contentWidth / maxWidth` made visible.** A body squashed to 0.54×
horizontally on a short line in a 280-cap bubble means the actual content width is ~0.54 × 280 ≈ 151px.
So the baseline render's degree-of-squash on the short fixture is **`estimateContentWidth`'s calibration
target for that fixture** — the first data point on whether the `CHAR_W_RATIO`-class assumption is in the
right ballpark, available *before* the fix ships.

**Operator report needed (not just "yes, squashed"):** the **degree of squash on the short-text fixture**
(the ratio, or enough to estimate it). If FX's `estimateContentWidth` predicts a ratio matching the
observed squash → the char-width assumption is calibrated pre-ship; if they disagree → the assumption is
caught off *before* the fix ships, not after. The short case is the calibration anchor (it's where the
squash was worst, so where the ratio is most legible).

---

## 2. THE CORRECTION CUT — `phase-br-organic-body-viewbox-1` (Z), sharpened build spec

**Deliverables (in the React-free `organicBubbleGeometry.ts` + the component):**

- **`estimateContentWidth(text, maxWidth, fontSize)`** — the sanctioned §0-safe THIRD derivation off
  (text, maxWidth, fontSize): deterministic, environment-independent, NOT a `getBBox`. Documented
  `CHAR_W_RATIO`-class assumption; banked known boundary (wrong on pathological text → a heuristic bug to
  tune on stills, not an enclosure failure); calibrated against the baseline render's short-fixture ratio.

- **`OrganicBubbleBody` renders ONE SVG at true pixel scale** — viewBox = the estimated rendered box
  `(estimateContentWidth + padX) × (estimateBoxHeight + padY)`, **default `preserveAspectRatio`** (uniform,
  no `none` stretch). `boxOrganicPath` called with the estimated **content** box (Z-b — coordinates change;
  seed unchanged).

- **Flag-OFF = LITERAL EARLY-BRANCH (master, structural not behavioral).** `estimateContentWidth` + the
  viewBox change live **entirely inside the ON branch**. Flag-OFF byte-identity holds **because the OFF
  path does not execute the new code at all** — same code path as committed, byte-identical by
  CONSTRUCTION, not by verifying the new code produces identical bytes when off. (Same structural guarantee
  as BR-01's OFF div.)

- **The two estimates are JOINT at the tail-attach corner (master, load-bearing for (A)).** The viewBox is
  `(estimateContentWidth + padX) × (estimateBoxHeight + padY)`; the tail attaches at the **bottom edge**.
  Content-width sets where along the bottom edge the attach points sit **horizontally**; height sets where
  the bottom edge **is vertically**. So the two estimates **jointly** determine the tail-attach point's
  pixel position — and BR-02 (A) will use those bottom-edge coordinates as the **shared open-edge points**,
  so an error in **either** estimate at the bottom edge propagates into (A)'s continuity (the thing the
  whole single-space model exists to guarantee). **Judge the tail-attach region on the stills as a function
  of BOTH estimates; if the attach point is off, diagnose which** (width shifts it horizontally, height
  shifts it vertically) — do not assume it's one.

**Gates (all REAL, Rev I §2 doctrine), and what each does / does NOT cover (Rev L §0.1):**
- Real `tsc` (0 errors) + real `eslint` (0 warnings) + the test suite (13 property-goldens stay green —
  they guard determinism, NOT estimate-correctness).
- **1600-case determinism+enclosure re-proof on the content-box coordinates** — guards the new coordinates
  are deterministic-and-enclosing; **does NOT guard they're the right coordinates.**
- **Render gate against the squash baseline (THE estimate-correctness verdict)** — body un-squashed, judged
  on the three fixtures, **tail-attach region specifically as a joint function of both estimates**; the
  short-fixture ratio matches the calibration target. **This is the only gate that verifies
  `estimateContentWidth` is right.**
- **Flag-OFF byte-identity** — by construction (early-branch), OFF renders committed rect/tail byte-
  identical.

---

## 3. Build order — current

✅ BR-T → ✅ BR-01 (committed, data-gate-clean, **render-space bug → correction cut (Z) next**) →
**[render baseline NOW — gating + calibration] → `phase-br-organic-body-viewbox-1` (Z) → BR-02 (A)** →
BR-04 → BR-03 → BR-05. RQ parallel.

---

## 4. Operating protocol & immediate next

Unchanged (§7 FX SOW). **Standing doctrine (banked, deepened this rev):** the render gate is THE verdict
for any appearance-changing cut (§0.1, Rev K); and **every new estimate is a new surface the data-gates
cannot see — the render verdict is load-bearing for each one, not once** (Rev L §0.1). Plus Rev I §2 (real
tsc+eslint+tests pre-ship) and Rev H §7 (immutable revision numbers).

**Immediate next actions, in order:**
1. **Operator (gating, FIRST):** render BR-01 ON-mode now. Confirm the squash AND **report the degree of
   squash on the short-text fixture** — that ratio is `contentWidth/maxWidth` made visible, the calibration
   target for `estimateContentWidth`. (Not just "yes, squashed" — the ratio.)
2. **FX (after baseline):** build `phase-br-organic-body-viewbox-1` (Z) per §2 — `estimateContentWidth`
   calibrated to the baseline ratio, one true-pixel SVG (uniform aspect), OFF as literal early-branch,
   1600-case determinism re-proof (guards determinism, NOT estimate-correctness), real tsc+eslint+tests.
   Ship for the operator to apply + render against the baseline.
3. **Operator:** apply (Z), render, confirm un-squash (tail-attach region as a joint function of both
   estimates), flag-OFF byte-identity, commit.
4. **FX (then):** build BR-02 (A) on the proven single true-pixel space.

**For master, in one line:** Rev K ratified; the proof-blindness correction is internalized and verified
in-container (the property-goldens + 1600-case proof pass under a deliberately WRONG estimator, so they
guard determinism not estimate-correctness — the §0.1 lesson one level deeper); the baseline render is
therefore gating AND the calibration target for `estimateContentWidth`; building (Z) with OFF as a literal
early-branch and the two estimates treated as joint at the tail-attach corner (because (A) uses those
bottom-edge points as its shared open-edge); render is the only verdict on the estimate's correctness.
