# SOW — Phase BR: Speech-Bubble Redesign (Organic Balloons) — Rev G · BR-02 ESCALATION + LINT-GATE DEBT

**Owner:** Phase FX · **Branch:** `feat/54-arxiv` · **Supersedes:** Rev F (immutable).
**Status:** BR-01 **committed** (`5f55efe1` body + wiring; regression net LIVE). **BR-02 construction
HELD** pending a master ruling on a structural finding (§3). One **lint-gate debt** from BR-01 is
recorded with its fix (§2) — it must clear before BR-01 is gate-clean.

Rev G exists because two things surfaced after Rev F shipped, and both belong in the body of knowledge,
not in a side document: (1) the repo's `lint:ci` gate (`--max-warnings=0`) rejects BR-01's files on 6
warnings — a gate I did not run before shipping, same class as the test-wiring miss; (2) the BR-02
recon (CB1–CB5) revealed that "attach the committed tail to the spline" mis-frames the actual geometry
— the tail and the spline are **two disjoint stroked contours in different coordinate spaces**, and
BR-01's own ON-path makes them clash. (2) is the load-bearing reason for this revision and needs a
ruling before a byte of BR-02 moves. The SOW is the escalation vessel because the SOWs are the project
memory; a standalone escalation doc was the wrong form (Rev E's immutability lesson, applied to vessel
choice).

---

## 0. LINEAGE (carried from Rev F §0; appended)

A-DRAFT → B (ratified-pending-census) → C (census-grounded) → D (5 amendments folded, frozen) →
E (reconciliation) → F (BR-01 built & shipped) → **G (BR-02 escalation + BR-01 lint-gate debt)**.
Namespace + letter identify a revision; the letter alone does not. Rev D/E/F remain immutable.

**Artifacts:** `phase-fx-side-tail-aim-1` (committed), `phase-fx-side-seam-depth-1` (committed),
`phase-br-probe-harness-1` (BR-T, committed), `phase-br-organic-body-1` (BR-01 body, **committed
`5f55efe1`-predecessor `7576d00f`**), `phase-br-comic-primitives-test-wiring-1` (**committed
`5f55efe1`** — flips `test` from echo-placeholder to `vitest run`, the regression net is now LIVE),
`SOW-phase-rq-render-quality-probe-Rev-A` (RQ handoff).

---

## 0.1 DETERMINISM CONTRACT (UNCHANGED from Rev D/E/F — now LIVE-test-enforced)

Seed = `createRng(splitSeed(BR_SEED_BASE, normalizeBubbleText(text) + ":" + String(maxWidth)))`.
`splitSeed` = in-repo FNV-1a (pure, no entropy); `BR_SEED_BASE = 0x5b0bb1e` FROZEN; `normalizeBubbleText`
= identity single-site, both hash terms discharged against the real display path (Rev F §0.1). The 13
committed goldens now **execute on every `npm test -w @sa/comic-primitives`** — verified green in the
real repo (`vitest run v3.2.4`, 13 passed), `@sa/dynamics` resolving via the workspace symlink. The
regression net is no longer inert; the wiring fix (`5f55efe1`) activated it.

---

## 1. Where we stand — BR-01 committed, net live, two open items

BR-01 (organic body behind `organicBubble`, OFF default) is **committed and its regression net is
live**. What remains open:
- **(§2) Lint-gate debt** — `npm run lint:ci -w @sa/comic-primitives` fails on 6 warnings
  (`--max-warnings=0`). BR-01's files are committed but not lint-clean. Fix specified below; ships as
  `phase-br-organic-body-lint-1`.
- **(§3) BR-02 structural finding** — escalated; construction held.
- **Render gates (Rev F §4)** still stand as the operator-side verdict on BR-01's *appearance* (organic
  stills, determinism survives Remotion, flag-OFF rendered-output byte-identity). The lint fix and the
  BR-02 ruling do not depend on those gates; they proceed in parallel.

---

## 2. LINT-GATE DEBT (BR-01) — the miss, the fix

**The miss.** The repo runs `lint:ci` with `ESLINT_STRICT=1 … --max-warnings=0`, so warnings are hard
failures. I validated BR-01 with typecheck (exit 0) and the 13-test suite (green) but **did not run
`lint:ci`** — the same shape of error as the test-wiring miss (validated the thing I built, not the
gate the repo enforces). The 6 warnings:

1. **4× `react-refresh/only-export-components`** (`organicBubbleBody.tsx:45,75,93,134`) — the file
   exports both pure functions (`normalizeBubbleText`, `estimateLineCount`, `estimateBoxHeight`,
   `boxOrganicPath`, `BR_SEED_BASE`) **and** a component (`OrganicBubbleBody`). The rule wants
   components isolated from shared functions.
2. **1× `unused-imports/no-unused-vars`** (`organicBubbleBody.test.ts:33`) — a leftover `inPoly`
   enclosure helper; the committed test asserts the **path-string** contract (enclosure was proven
   in-container, not re-asserted in the unit test), so `inPoly` is dead.
3. **1× `sonarjs/no-duplicate-string`** (`organicBubbleBody.test.ts:57`) — a literal repeated 3×.

**The fix (and why it's structurally good, not just lint-appeasement).** Split the module:
- **`organicBubbleGeometry.ts`** (NEW, no React) — `BR_SEED_BASE`, `normalizeBubbleText`,
  `estimateLineCount`, `estimateBoxHeight`, `boxOrganicPath`, `BoxOrganicOptions`. Pure functions only.
- **`organicBubbleBody.tsx`** (component only) — imports from the geometry module, exports just
  `OrganicBubbleBody` + `OrganicBodyProps`.

This kills all 4 react-refresh warnings **by construction** (geometry file exports no component; tsx
exports only a component), and it is the right separation for BR-02: the tail-join math (§3) extends a
**React-free geometry module**, not a file that also renders. The test fix removes `inPoly` and hoists
the repeated literal to a `const`. Ships as **`phase-br-organic-body-lint-1`** (additive refactor; the
geometry is byte-identical — same functions, same file-split only; the 13 goldens must stay green and
`lint:ci` must reach 0 warnings, both verified in-container before ship). **Going forward, `lint:ci` is
a standing pre-ship gate for every FX cut**, alongside typecheck and the test suite — banked as doctrine.

---

## 3. BR-02 — STRUCTURAL FINDING + RULING REQUESTED (the reason for this revision)

The Rev D/E/F acceptance for BR-02 reads "the spline contour provably **covers** the tail-join." The
recon (CB1–CB5) shows that wording presupposes a geometry that does not exist. **The real structure:**

**(a) The committed tail is a separate, absolutely-positioned `<svg>` OUTSIDE the body div.** It hangs
on CSS negative offsets (down/up: `bottom/top: -TAIL_H+3`; side: `left/right: -TAIL_H+3`), in its own
`TAIL_W×TAIL_H` (or swapped `TAIL_H×TAIL_W` side) viewBox. It is **not** drawn in the body's coordinate
space — CSS positions it against the div edges.

**(b) The tail's seam-cover hides a CSS BORDER.** `innerPoints`/`sideInnerPoints` overpaint the div's
`2.5px solid` border at the join with body-fill (the `${-SEAM}` edge-pull), so tail+body read as one
contour. The CB3 comment names that border line as exactly the thing the cover exists to kill.

**(c) BR-01 ON-mode REMOVES the border and draws a STROKED spline instead.** BR-01 strips
`border`/`borderRadius`/`backgroundColor` when `organicBubble` is on; the spline `<path>` is
**stroked** (`stroke`, `strokeWidth 2.5`), a closed loop **inside** the div (`top:0 left:0 100%×100%`).

**The consequence (verified from source, not inferred):** in organic mode the tail's seam-cover has no
border to cover (gone), AND the spline's own stroked contour draws a line exactly along the tail-attach
edge — **recreating the border-line-across-the-tail-root** that `innerPoints` was invented to kill. The
spline (inside the div, box-sized) and the tail (outside the div, on negative offsets) are **two
disjoint stroked shapes meeting at an edge** → a visible join seam. "Spline covers the tail-join" cannot
be proven, because they are not one contour and not one coordinate space. **The acceptance criterion
itself needs reframing**, which is why this is a ruling, not a build decision.

### The three options (each a real tradeoff)

**(A) Unify into one path.** Emit the tail as part of the spline `d`: the closed organic loop OPENS at
the tail-attach edge, runs out along the tail triangle's two sides to the tip, and back — body+tail a
**single stroked contour**, no internal seam.
- **Pro:** the only option that delivers the ComicChat goal — one continuous hand-drawn outline.
- **Con:** most invasive. BR-02 then **renders the tail in-path** in organic mode (tail geometry moves
  into the spline path) rather than attaching to the committed tail SVG. Must honor the tail-aim anchor
  range (`tailAnchorX`/`tailAnchorY` slide the base) as a **proof obligation across the whole range and
  both axes** — a join continuous at the default corner but notching when the tail slides under an
  off-center speaker is continuity-by-luck (the enclosure-lobe-count trap, one level up). Reframes
  acceptance: **"single-contour continuity across the anchor range + both axes, proven by
  construction"** replaces "coverage proof."
- **Boundary:** flag-OFF still renders the committed tail SVG byte-identical; (A) changes **only** the
  ON path. The side-tail program's committed work stays live and untouched in rect mode.

**(B) Spline gap + committed tail unchanged.** The spline path OMITS the segment at the tail-attach edge
(a gap in the loop); the committed tail's two stroked sides visually continue the contour.
- **Pro:** keeps the committed tail exactly as-is (both modes render the same tail SVG).
- **Con:** the spline must know the tail's attach position + width **in the spline's coordinate space**
  (the tail lives in CSS-offset space — a translation), and the gap must track the anchor range. Two
  stroked shapes still meet at the gap edges — sub-pixel alignment or a notch shows. Coverage-by-
  alignment, the enclosure-by-luck trap.

**(C) Fill-only spline + adapted seam-cover.** Drop the spline STROKE (fill-only body); the tail keeps
its stroke; a thin spline-fill overpaint covers the tail-base seam as `innerPoints` did the border.
- **Pro:** least invasive; committed tail untouched; no contour-vs-contour clash (no spline stroke).
- **Con:** a fill-only body loses the hand-drawn **outline** that was much of the organic redesign's
  point (ComicChat balloons have a drawn stroke). Solves the seam by removing the thing that seams —
  likely fails the BR-01 organic-stills intent ("reads hand-drawn around the text").

### FX lean + what is explicitly NOT being decided

**Lean: (A).** It is the only option that delivers a single continuous hand-drawn contour instead of
hiding a seam between two shapes; (B) and (C) read as "spline with a triangle stuck on" / "spline that
gave up its outline." **But (A) is the most invasive and the one most needing a nod**, because it (1)
moves tail rendering into the spline path in organic mode — touching the boundary with the committed
side-tail program (flag-OFF stays byte-identical, so the trespass is bounded to BR's own surface), and
(2) **redefines a ratified acceptance criterion**, which FX must not do unilaterally (§7.7).

**Ruling requested:**
1. Which option (A / B / C), or a fourth master sees.
2. If (A): confirm the acceptance reframe — **"single-contour continuity across the full anchor range,
   both axes, proven by construction"** replaces "coverage proof" for BR-02.
3. If (A): confirm it is in-bounds for FX to render the tail-in-path in organic mode, given flag-OFF
   keeps the committed tail byte-identical — i.e. organic mode is BR's surface and this does not
   trespass the side-tail program's ownership.

Construction is held until the ruling. The recon (CB1–CB5) is captured; FX builds immediately on the
answer, using the §2 geometry-module split so the join math extends a React-free module.

---

## 4. BR-01 render gates (Rev F §4 — carried, still the appearance verdict)

Unchanged and still operator-side: (1) organic stills — body reads hand-drawn (judge the height
heuristic fit FIRST on the multi-line still; loose body = `CHAR_W_RATIO` undercount, a heuristic bug not
an enclosure failure); (2) determinism survives the Remotion render; (3) flag-OFF rendered-output
byte-identity (bundle-hash diff expected-and-ignored, render diff is a fail). These judge BR-01's
*appearance*; §2 (lint) and §3 (BR-02 ruling) proceed in parallel and do not block on them.

---

## 5. Build order — current

✅ BR-T → (BR-P parallel) → ✅ BR-01 (committed; net live; **lint debt §2 open**) → **BR-02 (HELD —
ruling §3)** → BR-04 → BR-03 → BR-05. **RQ** parallel. The lint fix (`phase-br-organic-body-lint-1`)
slots immediately — additive, geometry-byte-identical, clears the gate. BR-02 unblocks on the §3 ruling.

---

## 6. Operating protocol & immediate next

Unchanged (§7 FX SOW): no repo access; tarball installers; render is the only verdict; APPLY ≠ COMMIT;
stage specific files (never `git add -A` — WP `phase-wp-03b` + LS in the tree); revisions immutable once
ratified; escalate cross-program/cross-boundary calls (this revision is one). **New standing doctrine
(banked this rev): `lint:ci` is a pre-ship gate for every FX cut, alongside typecheck + the test
suite** — the BR-01 lint miss is the lesson.

**Immediate next actions:**
- **FX (no ruling needed):** ship `phase-br-organic-body-lint-1` (the §2 split + test cleanup) so BR-01
  reaches `lint:ci` = 0 warnings while keeping the 13 goldens green. This is mechanical and unblocked.
- **Master (ruling needed):** §3 — choose (A)/(B)/(C); if (A), confirm the acceptance reframe and the
  in-bounds question. BR-02 construction resumes on the answer.
- **Operator (parallel, unblocked):** BR-01 render gates §4 when convenient — the appearance verdict.

**For master, in one line:** BR-01 is committed and its regression net is live; it carries a lint-gate
debt with a specified fix (§2); and BR-02 needs a structural ruling (§3) because the tail and the spline
are two disjoint contours, not one — "coverage" mis-frames it, and the fix that delivers the real goal
(A: one unified path) reshapes the ratified acceptance criterion, which FX won't redefine without a nod.
