# SOW — Phase BR: Speech-Bubble Redesign (Organic Balloons) — Rev H · BR-02 RULING STILL OPEN + LINT FIX READY + NUMBERING DISCIPLINE BANKED

**Owner:** Phase FX · **Branch:** `feat/54-arxiv` · **Supersedes:** Rev G (immutable).
**Status:** BR-01 **committed** (body `7576d00f`, test-wiring `5f55efe1`; 13-golden regression net LIVE).
**BR-02 construction HELD** — the §3 structural ruling requested in Rev G is still open and is re-stated
here as the live ask. The BR-01 **lint-gate debt** (Rev G §2) is unchanged and its fix is ready to ship.

Rev H is the next sequential revision. It exists for three reasons, in priority order:

1. **The BR-02 ruling (Rev G §3) is still open** — re-stated in §3 below so the live document master reads
   carries the ask in full, not by reference to a superseded rev. This is the load-bearing content.
2. **The lint fix is built and ready** (§2) — `phase-br-organic-body-lint-1`, the geometry-module split
   that clears `lint:ci` to 0 warnings while keeping the 13 goldens green. Ships independent of the ruling.
3. **A process miss is banked (§7): revision numbering is immutable and sequential.** Rev G was handed to
   FX as a *historic* artifact in the lineage; FX wrote new content *onto* it instead of opening the next
   number. That forks the project memory exactly as editing a ratified Rev's body does — the Rev E
   immutability lesson, now extended to the *identifier*: a revision's number is as immutable as its
   content. New work always takes the next sequential id. Rev G is restored verbatim; this is Rev H.

---

## 0. LINEAGE (carried from Rev G §0; appended)

A-DRAFT → B (ratified-pending-census) → C (census-grounded) → D (5 amendments folded, frozen) →
E (reconciliation) → F (BR-01 built & shipped) → G (BR-02 escalation + lint-gate debt) →
**H (ruling re-stated + lint fix ready + numbering discipline banked)**. Namespace + letter identify a
revision; the letter alone does not (other programs have their own Rev B/C/…). **Rev D/E/F/G are
immutable — including their numbers.** A revision id, once issued, is never reused or overwritten.

**Artifacts:** `phase-fx-side-tail-aim-1` (committed), `phase-fx-side-seam-depth-1` (committed),
`phase-br-probe-harness-1` (BR-T, committed), `phase-br-organic-body-1` (BR-01 body, committed
`7576d00f`), `phase-br-comic-primitives-test-wiring-1` (committed `5f55efe1` — regression net LIVE),
`SOW-phase-rq-render-quality-probe-Rev-A` (RQ handoff). **Ready to ship:** `phase-br-organic-body-lint-1`
(§2). **Held pending ruling:** BR-02 (§3).

---

## 0.1 DETERMINISM CONTRACT (UNCHANGED from Rev D/E/F/G — LIVE-test-enforced)

Seed = `createRng(splitSeed(BR_SEED_BASE, normalizeBubbleText(text) + ":" + String(maxWidth)))`.
`splitSeed` = in-repo FNV-1a (pure, no platform entropy); `BR_SEED_BASE = 0x5b0bb1e` **FROZEN**;
`normalizeBubbleText` = identity single-site, both hash terms discharged against the real display path
(Rev F §0.1). The 13 committed goldens **execute on every `npm test -w @sa/comic-primitives`** — verified
green in the real repo (`vitest run v3.2.4`, 13 passed), `@sa/dynamics` resolving via the workspace
symlink. The regression net is live; the wiring fix (`5f55efe1`) activated it.

---

## 1. Where we stand — BR-01 committed, net live, two open items

- **(§2) Lint-gate debt** — `lint:ci -w @sa/comic-primitives` fails on 6 warnings (`--max-warnings=0`).
  Fix built and verified in-container; ships as `phase-br-organic-body-lint-1`. **Mechanical, unblocked,
  no ruling needed.**
- **(§3) BR-02 structural finding** — ruling requested in Rev G, **still open**; re-stated below.
  Construction held.
- **Render gates (Rev F §4)** — operator-side appearance verdict on BR-01; parallel, non-blocking.

---

## 2. LINT-GATE DEBT (BR-01) — fix built, ready to ship

**The miss (carried from Rev G §2, unchanged):** `lint:ci` runs `ESLINT_STRICT=1 eslint . --max-warnings=0`;
BR-01's two files throw 6 warnings; FX validated typecheck + the suite but not `lint:ci` — the same shape
as the test-wiring miss (validating the artifact, not the repo's gate). The 6 warnings:
1. **4× `react-refresh/only-export-components`** (`organicBubbleBody.tsx`) — file exports both pure
   functions AND the `OrganicBubbleBody` component.
2. **1× `unused-imports/no-unused-vars`** (`organicBubbleBody.test.ts:33`) — dead `inPoly` helper.
3. **1× `sonarjs/no-duplicate-string`** (`organicBubbleBody.test.ts:57`) — a literal repeated 3×.

**The fix — built and verified.** Split the module:
- **`organicBubbleGeometry.ts`** (NEW, React-free) — `BR_SEED_BASE`, `normalizeBubbleText`,
  `estimateLineCount`, `estimateBoxHeight`, `boxOrganicPath`, `BoxOrganicOptions`. Pure functions only.
- **`organicBubbleBody.tsx`** (component only) — imports geometry, exports just `OrganicBubbleBody` +
  `OrganicBodyProps`.

Kills the 4 react-refresh warnings **by construction**; the geometry is **byte-identical** (functions
unchanged, file-split only); `SpeechBubble.tsx`'s import updates to the geometry module for
`estimateBoxHeight`; the test drops dead `inPoly` and hoists the repeated literal. This split is **also
the right substrate for BR-02** — the tail-join math (§3) extends a React-free geometry module, not a
file that also renders a component. Ships as `phase-br-organic-body-lint-1`; pre-ship in-container
verification: 13 goldens stay green AND `lint:ci` = 0 warnings.

**Banked doctrine (Rev G, carried):** **`lint:ci` is a standing pre-ship gate for every FX cut.** The
pre-ship checklist: typecheck (exit 0) → test suite (green via the package's real runner) → **`lint:ci`
(0 warnings)** → installer doctrine → deterministic tar. The two misses (inert test, unrun lint) share
one root — validating the artifact, not the repo's gates — and this checklist closes it.

---

## 3. BR-02 — STRUCTURAL FINDING + RULING REQUESTED (re-stated; STILL OPEN)

The Rev D/E/F/G acceptance for BR-02 reads "the spline contour provably **covers** the tail-join." The
recon (CB1–CB5) shows that wording presupposes a geometry that does not exist.

### The real structure (verified from source, not inferred)

**(a) The committed tail is a separate, absolutely-positioned `<svg>` OUTSIDE the body div** — CSS
negative offsets (down/up: `bottom`/`top: -TAIL_H+3`; side: `left`/`right: -TAIL_H+3`), its own
`TAIL_W×TAIL_H` (or swapped side) viewBox; not drawn in the body's coordinate space (CB1/CB2).

**(b) The tail's seam-cover hides a CSS BORDER** — `innerPoints`/`sideInnerPoints` overpaint the div's
`2.5px solid` border at the join with body-fill (the `${-SEAM}` edge-pull); the CB3 comment names that
border line as the thing the cover exists to kill.

**(c) BR-01 ON-mode REMOVES the border and draws a STROKED spline instead** — strips
`border`/`borderRadius`/`backgroundColor` when `organicBubble` is on; the spline `<path>` is **stroked**
(`strokeWidth 2.5`), a closed loop **inside** the div (`top:0 left:0 100%×100%`).

**The consequence:** in organic mode the tail's seam-cover has **no border to cover** (gone), AND the
spline's stroked contour draws a line **exactly along the tail-attach edge** — recreating the
border-line-across-the-tail-root `innerPoints` was built to kill. The spline (inside the div, box-sized)
and the tail (outside the div, on negative offsets) are **two disjoint stroked shapes meeting at an
edge** → a visible join seam. "Spline covers the tail-join" **cannot be proven** — not one contour, not
one coordinate space. **The acceptance criterion itself needs reframing** — a ruling, not an FX build
decision (§7.7).

### The three options (each a real tradeoff)

**(A) Unify into one path.** Emit the tail as part of the spline `d`: the closed loop OPENS at the
tail-attach edge, runs out along the tail's two sides to the tip, and back — body+tail a **single stroked
contour**, no internal seam.
- **Pro:** the only option delivering the ComicChat goal — one continuous hand-drawn outline.
- **Con:** most invasive. BR-02 **renders the tail in-path** in organic mode (tail geometry moves into
  the spline path) rather than attaching to the committed tail SVG. Must honor the anchor range
  (`tailAnchorX`/`tailAnchorY` slide the base) as a **proof obligation across the whole range and both
  axes** — continuity at the default corner but a notch when the tail slides under an off-center speaker
  is continuity-by-luck (the enclosure-lobe-count trap, one level up). Reframes acceptance:
  **"single-contour continuity across the anchor range + both axes, proven by construction"** replaces
  "coverage proof."
- **Boundary:** flag-OFF still renders the committed tail SVG byte-identical; (A) changes **only** the ON
  path; the side-tail program's committed work stays live and untouched in rect mode.

**(B) Spline gap + committed tail unchanged.** The spline path OMITS the segment at the tail-attach edge;
the committed tail's two stroked sides continue the contour.
- **Pro:** committed tail untouched (both modes render the same tail SVG).
- **Con:** the spline must know the tail's attach position + width **in the spline's coordinate space**
  (a translation from CSS-offset space), and the gap must track the anchor range. Two stroked shapes meet
  at the gap edges — sub-pixel alignment or a notch shows. Coverage-by-alignment, the enclosure-by-luck
  trap on the seam.

**(C) Fill-only spline + adapted seam-cover.** Drop the spline STROKE (fill-only body); the tail keeps
its stroke; a thin spline-fill overpaint covers the tail-base seam as `innerPoints` did the border.
- **Pro:** least invasive; committed tail untouched; no contour-vs-contour clash.
- **Con:** a fill-only body loses the hand-drawn **outline** that was much of the redesign's point
  (ComicChat balloons have a drawn stroke). Solves the seam by removing the thing that seams — likely
  fails the BR-01 organic-stills intent ("reads hand-drawn around the text").

### FX lean + what is explicitly NOT being decided

**Lean: (A)** — the only option delivering a single continuous hand-drawn contour; (B) reads as "spline
with a triangle stuck on," (C) as "spline that gave up its outline." **But (A) is most invasive and most
needs a nod**: it (1) moves tail rendering into the spline path in organic mode — touching the boundary
with the committed side-tail program (flag-OFF stays byte-identical, so the trespass is bounded to BR's
own ON-surface), and (2) **redefines a ratified acceptance criterion**, which FX must not do unilaterally
(§7.7). The anchor-range continuity is the real work and the real risk: proven by construction across the
anchor sweep and both axes, the way enclosure was proven for BR-01 — not calibrated to a lucky default.

**Ruling requested (still open):**
1. Which option (A / B / C), or a fourth master sees.
2. If (A): confirm the acceptance reframe — **"single-contour continuity across the full anchor range,
   both axes, proven by construction"** replaces "coverage proof" for BR-02.
3. If (A): confirm it is in-bounds for FX to render the tail-in-path in organic mode, given flag-OFF
   keeps the committed tail byte-identical — i.e. organic mode is BR's surface and this does not trespass
   the side-tail program's ownership.

Construction is held until the ruling. Recon (CB1–CB5) captured; FX builds immediately on the answer,
on the §2 geometry-module split so the join math extends a React-free module.

---

## 4. BR-01 render gates (Rev F §4 — carried, still the appearance verdict)

Operator-side, unchanged: (1) **organic stills** — body reads hand-drawn (judge the height-heuristic fit
FIRST on the multi-line still; a loose body = `CHAR_W_RATIO` undercount, a heuristic bug not an
enclosure-proof failure); (2) **determinism** survives the Remotion render; (3) **flag-OFF
rendered-output byte-identity** (bundle-hash diff expected-and-ignored, render diff is a fail). Parallel
to §2 and §3; non-blocking.

---

## 5. Build order — current

✅ BR-T → (BR-P parallel) → ✅ BR-01 (committed; net live; **lint debt §2 fix ready**) → **BR-02 (HELD —
ruling §3)** → BR-04 → BR-03 → BR-05. **RQ** parallel. `phase-br-organic-body-lint-1` (§2) slots
immediately — additive, geometry-byte-identical, clears the gate, keeps the 13 goldens green. BR-02
unblocks on the §3 ruling.

---

## 6. Operating protocol & immediate next

Unchanged (§7 FX SOW): no repo access; tarball installers; render is the only verdict; APPLY ≠ COMMIT;
stage specific files (never `git add -A` — WP `phase-wp-03b` + LS in the tree); revisions immutable once
ratified; escalate cross-program/cross-boundary calls **in the SOW** (Rev G's vessel lesson). Standing
gate (Rev G): `lint:ci` pre-ship for every FX cut.

**Immediate next actions:**
- **FX (no ruling needed):** ship `phase-br-organic-body-lint-1` — the §2 split + test cleanup; BR-01
  reaches `lint:ci` = 0 while the 13 goldens stay green. Mechanical, unblocked.
- **Master (ruling needed, STILL OPEN):** §3 — choose (A)/(B)/(C) or a fourth; if (A), confirm the
  acceptance reframe and the in-bounds question. BR-02 resumes on the answer.
- **Operator (parallel, unblocked):** BR-01 render gates §4 when convenient — the appearance verdict.

---

## 7. PROCESS NOTE — revision numbering is immutable and sequential (banked)

Rev G was provided to FX as a **historic** artifact already in the lineage. FX wrote new content onto the
Rev G filename instead of opening the next sequential number — forking the project memory the same way
editing a ratified Rev's body would. **The lesson:** a revision's *identifier* is as immutable as its
*content*. The numbering rule, now explicit alongside the unique-installer-id rule:
- Every new SOW revision takes the **next unused sequential letter** in its namespace. Never reuse,
  never overwrite, never renumber an issued revision.
- An existing revision handed to FX (even as input/context) is **read-only** — the same posture as the
  uploaded immutable A-DRAFT→G.
- Rev G is restored verbatim; this work is **Rev H**. The next revision is **Rev I**, and so on.

This is the unique-sequential-id discipline the installers already enforce (names bumped on any change,
never reused) applied to the SOW lineage — the two id systems now obey the same rule.

**For master, in one line:** BR-01 committed and its net is live; the lint fix is built and ready
(§2, unblocked); the **BR-02 structural ruling (§3) is still open** — the tail and the spline are two
disjoint stroked contours, "coverage" mis-frames it, and the fix that delivers the real goal (A: one
unified path) reshapes the ratified acceptance criterion, which FX won't redefine without a nod.
