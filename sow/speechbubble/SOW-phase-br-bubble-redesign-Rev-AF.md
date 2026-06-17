# SOW — Phase BR — Rev AF · (V-b) TAIL-JOIN COMMITTED + RENDER-VERIFIED · `7d87d6b9`

**Owner:** Phase FX (BR track) · **Worktree:** `~/repos/profrodai/sovereignagents/sovereignagents-br/`
**Branch:** `feat/br-bubble-redesign` (permanent isolated worktree) · **Supersedes:** Rev AE (immutable).
**Status:** (V-b) the tail-join — the organic DOWN tail is part of the spline `d` as ONE contour on the (V-a)
smooth body — is **COMMITTED `7d87d6b9`** (EXACTLY 4 files, gated) and **render-verified across five fixtures**
(short, multi-line, long-wrapped, validate-7, validate-18). The seam is gone; the body stayed smooth. Two
incidents banked below (a tsc-only bug a render can't see; the delivery double-miss). Next: (V-c).

---

## 0. LINEAGE
… → AD ((V-a) committed `f5397b8b`; SHA-gate + delivery doctrine banked) → AE ((V-b) built + structurally
verified + shipped `phase-br-tailjoin-1`; render-verdict pending) → **AF ((V-b) committed `7d87d6b9` +
render-verified; tsc-fix re-ship `phase-br-tailjoin-2`; two incidents banked)**. Rev D–AE immutable.

## 1. WHAT LANDED (`7d87d6b9`, 4 files, +419/−39)
- `organicBubbleGeometry.ts` — `boxOrganicPath` gains a `tail` option: post-repair injection of
  shoulderR/tip/shoulderL (single-source endpoints read by BOTH the body-edge resume and the tail sides),
  sharp-tip direct straight handles, horizontal damped shoulders (kill the overshoot hook), a body-only
  re-enclosure reflow (tail never scaled), 3k+1/closed/enclosure asserts. + `resolveDownTail` (boxW-space
  clamp + shrink/suppress) + `TAIL_W/TAIL_H/CORNER_INSET`. No-tail/suppressed/rect path **byte-identical** to
  (V-a).
- `organicBubbleBody.tsx` — receives `tailAnchorX`/`tailDirection`, resolves the boxW-space tail, folds the
  CLAMPED center into the seed key **only when a tail renders** (no-tail stays byte-identical), passes
  `tail`+`lean` down.
- `SpeechBubble.tsx` — pass the tail props; suppress the CSS tail `<svg>` AND `...tail.margin` for
  organic-down. Rect + up/side tails untouched.
- `organicBubbleBody.test.ts` — +5 tests (the tailAttachX sibling golden + single-contour / 3k+1 /
  degenerate-narrow / suppress / tailless-differs). 25/25 green.

## 2. RENDER VERDICT — PASS (the only verdict)
All five ON fixtures render the tail as a **single solid filled contour** continuous with the body: no thin
two-stroke CSS triangle, no −3px seam, body still smooth, sharp tip. The committed seam metric is GONE — the
harness's old `tail↔divBottom gap=-3px` is now `gap=nullpx` because the separate CSS tail it probed no longer
exists (see §4). The enclosure GATE still passes on every fixture (text enclosed; the bottom margin grew only
because the spline now extends down through the tail). The un-aimed tail defaults to centered (`tipFrac=0.3`,
`tailAnchorX ?? boxW/2`) and reads clean; tunable to the committed hard down-left in one line if master prefers.

## 3. INCIDENTS BANKED

### 3a. The tsc-only bug a render cannot see (validates apply→tsc→render→commit)
The first re-ship (`phase-br-tailjoin-1`) **rendered perfectly but tsc was RED** — 6 `TS2540` (my reflow mutated
`@sa/dynamics`' `Point`, whose `x/y` are `readonly`). The render was correct because `tsx`/`vitest` **strip
types** — a type error is invisible to the rasterizer. It was caught ONLY by `tsc -p … --noEmit` run before the
gated commit. **Lesson (banked):** the render is necessary, not sufficient; tsc-green is an INDEPENDENT gate and
must run before `--commit` (the gate checks branch+staged-set, not type-correctness — it would have committed
type-broken code). The fix was type-only (immutable re-placement of the tail vertices instead of mutating
readonly props); proven **byte-identical** `d` across all 3696 sweep cases + tsc-clean against a readonly-`Point`
shim, so the already-verified render stood. Re-shipped as `phase-br-tailjoin-2`
(sha `381beca7fdc32b0ac2d4b0538f4141309ea8bb0b6733b862b3678cb843b9e615`).
**FORWARD RULE:** geometry that touches `@sa/dynamics` `Point` must build NEW points, never mutate — `Point` is
readonly. Add this to the BR build checklist.

### 3b. The delivery double-miss (the SHA gate did its job; the operator ordering did not)
Twice, the tarball was **not in `~/Downloads`** when the apply block ran. The SHA gate fired correctly
(`shasum: …No such file or directory` → `SHA MISMATCH got= want=…`) and the `if` block — including the
`git checkout` reset and `install.sh` — was **skipped entirely**, leaving the (V-a) tree untouched. Then
verify+render ran on the UN-APPLIED tree, producing (V-a) pngs (20 tests, `gap=-3px`, thin CSS tail) that were
nearly read as the (V-b) verdict. **Lessons (banked):**
  1. **Confirm the `✅ … APPLIED` line before rendering.** No apply confirmation ⇒ you are rendering the old
     tree. The tells that you're pre-apply: test count is the OLD count (20, not 25); the seam metric still
     reads `-3px`; the image still shows the thin two-stroke tail.
  2. **A fresh tarball name per re-ship** (`-1`→`-2`) dodges the stale-`~/Downloads` trap (the browser saves a
     re-download as `name (1).tar.gz`, leaving the canonical name pointing at old bytes). Re-shipping a
     not-yet-committed fix under the same name is allowed by doctrine, but a unique name is the
     structural-over-behavioral choice when a stale download has already bitten us.
  3. Apply MUST precede verify+render in the command block ordering — never interleave a verify before the
     apply confirmation.

## 4. HARNESS FOLLOW-UP (not blocking — a diagnostic, not the product)
The render harness's **TAIL-ATTACH CORNER** probe measures the separate CSS tail `<svg>` (now suppressed for
organic-down), so it reports `tailTopY=null` / `gap=nullpx`, and the ENCLOSURE bottom-margin grew (~B70 vs B27)
because the spline now extends through the tail. Both are EXPECTED consequences of the tail moving into `d`, NOT
regressions. **Follow-up (small, own cut):** update the probe to locate the in-contour tail (the lowest spline
vertex / the tip) and re-derive the tail↔body-bottom relationship from the spline instead of the missing
`<svg>`, so the diagnostic measures the real continuity again rather than reading null.

## 5. SCOPE STILL OPEN (carried)
In-contour tail handles DOWN only. Organic with an up/side `tailDirection` renders tailless here AND keeps its
committed CSS side/up tail (the suppression is scoped to organic-down) — no regression; up/side organic tails
are (V-d). The reflow scales BODY anchors (never the tail) to re-enclose after a sparse-ring removal — the open
note master may rule on (alternative: a denser bottom ring; flagged, not built).

## 6. BUILD ORDER — current
✅ (V-0) shadow [`c6523971`] → ✅ (V-a) edgeStyle smooth body [`f5397b8b`] →
**✅ (V-b) tail-join [`7d87d6b9`, render-verified ×5]** →
(V-c) spiky-shout edge + tailless option → (V-d) variable-length tail (+ up/side organic tails, + the in-contour
tail-attach harness probe) → (V-e) cloud-thought edge + stacked-oval tail. Then the deferred continuity sweep on
the finalized tail. type→shape map: speech=committed-rect, shout=spiky-spline, thought=cloud.

## 7. NEXT — (V-c) spiky-shout + tailless
Build the "spiky" edgeStyle (sharp alternating radial spikes for shout bubbles) on the same anchor scaffold
(`buildAnchors` already branches on `edgeStyle`; spiky perturbation replaces the smooth harmonics), plus the
**tailless** option (shout/emphatic bubbles that take no tail — `tail: null` already byte-identical, so this is
wiring `tailDirection: "none"` through SpeechBubble + a golden). edgeStyle stays a seed term. Ship the usual:
sandbox-verify (spiky anchors enclose + 3k+1 + the spike count/sharpness reads on stills) → deterministic
tarball + hardened installer (unique name `phase-br-…`, the readonly-Point rule from §3a on the checklist) →
apply → **tsc** → render → gated commit. The render is the verdict.

---

**For master, in one line:** (V-b) the tail-join is COMMITTED `7d87d6b9` and render-verified across five fixtures
— the organic down tail is now part of the spline `d` as one solid contour (single-source shoulders, sharp tip,
boxW-space clamp seeded), built on the (V-a) smooth body with the no-tail path byte-identical; all your (V-b)
rulings shipped. Two incidents banked: a tsc-only readonly-`Point` mutation that rendered perfectly but was red
under tsc (caught by tsc-before-commit; fixed type-only, byte-identical geometry, re-shipped as
`phase-br-tailjoin-2`), and the delivery double-miss where an absent tarball made the SHA gate skip the apply
and the un-applied (V-a) tree was nearly read as the verdict (confirm `✅ APPLIED` before rendering; fresh name
per re-ship). One small non-blocking follow-up: the harness's tail-attach probe reads `null` now that the tail
left the `<svg>` and should be re-pointed at the in-contour tail. Proceeding to (V-c) spiky-shout + tailless.
