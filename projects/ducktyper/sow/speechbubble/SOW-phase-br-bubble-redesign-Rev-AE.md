# SOW — Phase BR — Rev AE · (V-b) TAIL-JOIN BUILT + STRUCTURALLY VERIFIED; render-verdict pending

**Owner:** Phase FX (BR track) · **Worktree:** `~/repos/profrodai/sovereignagents/sovereignagents-br/`
**Branch:** `feat/br-bubble-redesign` (permanent isolated worktree — cannot flip) · **Supersedes:** Rev AD (immutable).
**Status:** (V-b) the tail-join — the organic DOWN tail joined into the spline `d` as ONE contour on the (V-a)
smooth body — is **BUILT, structurally verified in-container, and SHIPPED** as `phase-br-tailjoin-1.tar.gz`
(sha256 `a563cb8d3b366a36135f2d6a66f9442a7f62039d0453071f0eb0010eede9319e`). Master's binding (V-b) rulings are
all incorporated. The geometry was prototyped → rasterized (resvg) → swept (3696 cases) → then **the actual
production TypeScript was transpiled and re-swept** so the verdict is the shipped code's output, not a
prototype's. **The remaining gate is the RENDER** (the only verdict): apply, render the three ON fixtures, and
confirm the tail joins as one contour with no −3px seam on a still-smooth body. Then gated-commit.

---

## 0. LINEAGE
… → AC (handoff — (V-a) built) → AD ((V-a) committed `f5397b8b` + render-verified smooth; delivery-incident +
SHA-gate banked; (V-b) recon-next) → **AE ((V-b) built + structurally verified + shipped; render-verdict
pending)**. Rev D–AD immutable.

---

## 1. MASTER'S (V-b) RULINGS — all incorporated (binding)

1. **boxW-space clamp — MOVED (correctness, not preference).** The spline's bottom edge is `boxW`
   (=estimateContentWidth) wide; the div is inline-block with maxWidth as a CAP. A maxWidth-space attach-x
   floats the tail off short bubbles ("Yes."=35px). `resolveDownTail` does `clamp(inset, boxW−inset, requested)`
   in boxW space.
2. **The boxW-space-clamped center enters the seed (Fork 2).** Seed key =
   `normalizeBubbleText(text):maxWidth:edgeStyle[:clampedCenter]`. The 4th term is appended **only when a tail
   renders**, so no-tail / suppressed / rect keep the committed 3-term key and stay byte-identical to (V-a).
   Sibling golden: same box, different tailAttachX → different `d`.
3. **The degenerate narrow case is the load-bearing boundary.** When the clamp range degenerates, the center
   defaults to `boxW/2` (still seeded), the base **shrinks proportionally** (`effW = min(TAIL_W, boxW·0.6,
   boxW−2·inset)`), and **suppresses** below a floor (`effW < 8`). The sweep includes the narrowest fixture
   (~35px): base `[7.5,27.5]` fits `[0,35]`, 3k+1 holds, contour stays single.
4. **Suppress BOTH the CSS tail `<svg>` AND `...tail.margin`** for organic-down (else phantom layout space).
   Done in SpeechBubble, scoped to `organicBubble && tailDirection.startsWith("down")`.
5. **The seam-cover inner polygon is ABSENT** for the organic tail (it's inside the suppressed `<svg>`); the
   in-`d` tail has no border-crossing to hide. Its absence is the proof the contour is single.
6. **3k+1 asserted at construction on the tailed path** (incl. degenerate) BEFORE the sweep — plus closed and
   the enclosure post-condition. `createBezierCurve` independently re-validates 3k+1.

## 2. THE CONSTRUCTION (what got built, and why it's single-source)

The tail is injected on the **anchor ring**, AFTER the body enclosure-repair. The bottom anchor nearest the
clamped center is REPLACED by three tagged vertices — `shoulderR (xR,yE)`, `tip (tipX, yE+TAIL_H)`,
`shoulderL (xL,yE)`. The control-point emitter reads the tags:
- **body→body**: Catmull (the (V-a) body, untouched).
- **body→shoulderR / shoulderL→body**: Catmull on the body side, **horizontal damped handle** on the shoulder
  side (a flat shelf — kills the overshoot hook the Catmull lookahead would otherwise pull toward the tip).
- **shoulderR→tip, tip→shoulderL**: **straight** (handles on the line) → a SHARP tip (linejoin round softens it
  the same hair the committed tail had).

The two shoulders are the **single source**: emitted once, read by both the body curve INTO them and the tail
sides OUT of them. There is no second computation, so the committed −3px seam is **unmeasurable** — the
load-bearing acceptance. 3k+1 holds for ANY anchor count because replacing one vertex with three keeps the
count an integer (`3·N+1`).

**The one nuance master's invariant didn't anticipate, resolved (open note for master):** removing the bottom
anchor on a SPARSE (low-k) ring can un-enclose the adjacent corner. The no-tail body never escapes; the removal
does (e.g. near-square 120×97, k=8, tail near a corner). Fix: a **re-enclosure reflow** that scales only the
BODY anchors by 1.06 and re-rides the tail on the rescaled bottom edge **at constant size** (TAIL_W/TAIL_H
fixed) until enclosed — so the tail is **never scaled by 1.06** (honoring "tail not scaled"), only repositioned.
Max 4 reflow passes observed; reflow never triggers for no-tail (preserving (V-a) byte-identity). If master
prefers the stricter "no post-injection geometry change at all," the alternative is a denser bottom ring near
the tail — flagged, not built; the reflow is the lighter touch and renders clean.

**Default tip:** `tipFrac=0.3` (a gentle directional lean), `lean` from `tailDirection` ("down-right"→right).
The un-aimed tail defaults to **centered** (`tailAnchorX ?? boxW/2`) — matches master's degenerate-centering and
reads as obviously-single-contour for the first render verdict. Both are one-line tunes (tunable to the
committed hard down-left corner via `tipFrac=0` + a left default) if master wants the committed folded-paper
look back.

**Scoped limitation (within Fork 1 down-first):** the in-contour tail handles DOWN only. Organic with an
up/side `tailDirection` renders the body tailless here AND keeps its committed CSS side/up tail (the suppression
is scoped to organic-down) — no regression; up/side organic tails are (V-d/V-e). The fixtures are down-left, so
they get the in-contour tail.

## 3. VERIFICATION (structural — the render is still the verdict)

- **Prototype → rasterize → eye:** each fixture (narrow "Yes.", near-square, validate-18, extreme-wide both
  leans, tall, and the corner-tail reflow case) rendered to PNG via `@resvg/resvg-js` and inspected: smooth
  body, sharp tip, smooth shoulders with natural pinch-in, NO notch, NO overshoot hook, NO detached spike.
- **3696-case sweep** (widths ×7, heights ×6, attach-x ×11, seeds ×8, both leans): **0 structural fails, 0
  base-hang-off, 0 single-source violations** (always exactly one shoulderR + one shoulderL), max 4 reflow
  passes.
- **No-tail body proven BYTE-IDENTICAL to (V-a):** anchor-repair with the enclosure test on the Catmull hull
  commutes with the committed control-point repair (the 1.06 scale about centre is linear, Catmull is linear),
  verified byte-for-byte across 6 fixtures × 6 seeds. Already-render-verified bodies are untouched.
- **Degenerate ladder:** base shrinks 20→18→15→12→9.6, suppresses below ~13px; all 3k+1 + enclosed.
- **Production TS re-verified:** the shipped `organicBubbleGeometry.ts` was transpiled (esbuild, `@sa/dynamics`
  shimmed) and re-swept — 3696 built, **0 asserts thrown** (3k+1/closed/enclosure all hold in the shipped
  code), single contour everywhere, no-tail path intact. The verdict is the shipped code, not the prototype.
- **Both edit scripts self-tested** against reconstructed recon fragments (parse-clean output); the **installer
  gate proven fail-closed** (`--selftest-gate`); **full apply→idempotent-noop→uninstall** exercised in a
  throwaway repo.

## 4. THE CUT — `phase-br-tailjoin-1.tar.gz` (sha256 `a563cb8d…9319e`)

4 files: `organicBubbleGeometry.ts` (full replace — tail option + `resolveDownTail` + `TAIL_W/TAIL_H/
CORNER_INSET`; no-tail path byte-identical), `organicBubbleBody.tsx` (full replace — tail props, boxW-space
resolve, clamped center into the seed, pass-through), `SpeechBubble.tsx` (4 surgical edits — pass
tailAnchorX/tailDirection; suppress CSS tail svg + margin for organic-down), `organicBubbleBody.test.ts`
(surgical — tailAttachX sibling golden + single-contour / 3k+1 / degenerate-narrow / suppress / tailless-differs).

Installer (hardened, same pattern + the Rev AD delivery fixes): branch-gated apply & `--commit`;
apply-before-commit; exact staged-set gate; `--selftest-gate`; `--uninstall`; **SHA self-check** on the
extracted geometry; **FULL end-state idempotency** (all-4-marker, refuses a PARTIAL/polluted state with a
reset-and-reapply instruction — the masked-polluted-state lesson).

## 5. APPLY → VERIFY → RENDER → COMMIT (SHA-gated)

```bash
cd ~/repos/profrodai/sovereignagents/sovereignagents-br
# 0) SHA gate — extract ONLY if the bytes match (the Rev AD delivery fix)
WANT="a563cb8d3b366a36135f2d6a66f9442a7f62039d0453071f0eb0010eede9319e"
GOT=$(shasum -a 256 ~/Downloads/phase-br-tailjoin-1.tar.gz | cut -d' ' -f1)
if [ "$GOT" = "$WANT" ]; then
  rm -rf ~/Downloads/phase-br-tailjoin-1
  tar xzf ~/Downloads/phase-br-tailjoin-1.tar.gz -C ~/Downloads
  # 1) ensure a clean (V-a) base for the 4 files, scrub stale backups (reset-to-clean)
  git checkout -- packages/comic-primitives/src/organicBubbleGeometry.ts \
                  packages/comic-primitives/src/organicBubbleBody.tsx \
                  packages/comic-primitives/src/SpeechBubble.tsx \
                  packages/comic-primitives/src/organicBubbleBody.test.ts
  rm -f packages/comic-primitives/src/*.sa-bak-phase-br-tailjoin-1
  # 2) apply (branch-gated; backups; not committed)
  bash ~/Downloads/phase-br-tailjoin-1/install.sh
else
  echo "SHA MISMATCH got=$GOT want=$WANT — re-download, do NOT extract."
fi
```
Then VERIFY (the gate checks branch+staged-set, NOT type-correctness — run tsc first):
```bash
npx tsc -p packages/comic-primitives --noEmit
npx eslint packages/comic-primitives/src/{organicBubbleGeometry.ts,organicBubbleBody.tsx,SpeechBubble.tsx,organicBubbleBody.test.ts}
npx vitest run packages/comic-primitives/src/organicBubbleBody.test.ts
SA_MEDIA_ROOT=/Users/riverar/Documents/SA_Media \
  npx tsx --tsconfig scripts/_harness_support/harness.tsconfig.json scripts/render-organic-baseline.mjs
```
**GET THE RENDER VERDICT** (attach `organic-short-ON.png`, `organic-multi-line-ON.png`,
`organic-validate-18-ON.png`): the tail joins as ONE contour with NO −3px seam, the body stays smooth, no
phantom gap below the bubble. Structural gates are necessary, not the verdict. Then:
```bash
bash ~/Downloads/phase-br-tailjoin-1/install.sh --commit   # aborts unless on the BR branch w/ exactly the 4 staged AND all-4 end-state
```

## 6. BUILD ORDER — current
✅ (V-0) shadow [`c6523971`] → ✅ (V-a) edgeStyle smooth body [`f5397b8b`, render-verified] →
**(V-b) tail-join [BUILT + structurally verified, shipped `a563cb8d`, RENDER-VERDICT PENDING]** →
(V-c) spiky-shout + tailless option → (V-d) variable-length tail (+ up/side organic tails) → (V-e) cloud-thought
+ stacked-oval tail. Then the deferred continuity sweep on the finalized tail.

---

**For master, in one line:** (V-b) the tail-join is BUILT and structurally verified — the organic DOWN tail is
part of the spline `d` as one contour (single-source shoulders read by both the body resume and the tail sides;
sharp tip via direct straight handles; horizontal damped shoulders kill the overshoot hook), built on the (V-a)
smooth body with the no-tail path byte-identical; your rulings are all in (boxW-space clamp MOVED and its
clamped center SEEDED only-when-a-tail-renders, degenerate-narrow shrinks-then-suppresses and is in the sweep,
the CSS tail svg AND its margin suppressed for organic-down, no seam-cover, 3k+1 asserted on the tailed path);
verified by prototype→resvg-raster→3696-case sweep→**then re-swept on the transpiled production TypeScript**
(0 asserts thrown, single contour everywhere), the installer gate proven fail-closed and a full
apply/idempotent/uninstall exercised; shipped as `phase-br-tailjoin-1.tar.gz` sha `a563cb8d…9319e` with a
SHA-gated apply block. **Two open notes:** (1) a sparse-ring removal can un-enclose a corner, fixed by a reflow
that scales only the BODY anchors and rides the tail at constant size — the tail is never scaled by 1.06; (2) I
defaulted the un-aimed tip to centered (`tipFrac=0.3`, `tailAnchorX ?? boxW/2`) for an obviously-single-contour
first verdict — one-line tunable to the committed hard down-left corner. The render is the verdict; everything
else is necessary but not sufficient.
