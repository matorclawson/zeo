# SOW — Phase BR: Speech-Bubble Redesign (Organic Balloons) — Rev N · EXACT MEASURED BASELINE + HARNESS SAGA + CALIBRATION ESCALATION

**Owner:** Phase FX · **Branch:** `feat/54-arxiv` · **Supersedes:** Rev M (immutable).
**Status:** The render harness WORKS (after eight iterations, `phase-br-organic-render-harness-8`) and
has captured the BR-01 squash baseline in **exact measured pixels** (§2) — replacing Rev M's
eyeballed-from-PNG numbers with Chromium-measured content-box widths. In calibrating
`estimateContentWidth` against those exact targets, a real finding surfaced: **per-character width is
not constant**, so a single `CHAR_W_RATIO` cannot hit both the short and multi-line targets (§3). That
is a (Z)-core design decision touching BR-02's tail-attach continuity bar — **escalated to master before
(Z) is built** (§4). The harness saga and its meta-lesson are banked (§1, §5).

---

## 0. LINEAGE (carried from Rev M §0; appended)

A-DRAFT → … → K → L → M (baseline captured, eyeballed) → **N (baseline captured, EXACT + measured;
harness working; calibration question escalated)**. Rev D–M immutable.

**Artifacts:** BR-01 committed + data-gate-clean. `phase-br-organic-render-harness-8` applied (the
working render harness). **Next to build:** `phase-br-organic-body-viewbox-1` (Z) — HELD on master's
§4 ruling.

---

## 1. THE RENDER-HARNESS SAGA — eight iterations, each a real machine-surfaced failure (banked)

The harness took 1→8 because each iteration hit an environment fact invisible from FX's build container
and only visible on the operator's machine. The full lineage (every name unique — §5 discipline):

- **-1** .mjs entry + @sa/comic-primitives barrel → barrel drags every primitive + hits @sa/brand exports gate.
- **-2** .ts entry, direct SpeechBubble import, sidecar tsconfig paths, async-IIFE. RAN; measurement returned `undefined` (networkidle raced layout).
- **-3** relocated to scripts/*.mjs (lint-clean Node tier, not comic-primitives/src where no-explicit-any fires + which lacks a playwright dep), $SA_MEDIA_ROOT output (not the source tree — the committed-PNGs bad practice), measurement fixed (waitForSelector + getBoundingClientRect, content-box reported, padding once). FAILED: @sa/brand/fonts exports gate (lost the -2 paths sidecar on relocation).
- **-4** inline register() data-URL resolver for @sa/brand/*. [NAMING VIOLATION: re-shipped as -3 first; corrected to -4 — see §5.]
- **-5** resolver extended to @sa/dynamics.
- **-6** @sa/dynamics → LEAF SHIM (the real index.ts is a deep barrel: export * from koopman/ which pulls ml-matrix + a graph that empties the barrel under raw tsx → all four fns undefined → cascade to undefined components).
- **-7** DROPPED the register() hook entirely — root cause MEASURED via on-machine probe: on the operator's **Node v24.14.1 + tsx 4.22.0**, the data-URL hook SWALLOWS resolution (SpeechBubble.tsx imports as EMPTY exports → every component undefined). FX's Node-22 container never reproduced it. Back to tsx-native tsconfig paths + a leaf-shim FILE for dynamics.
- **-8** fixed the harness selector: the committed SpeechBubble has **no `data-bubble` attribute** (a reconstruction artifact); the bubble is `#wrap > div` and the spline svg is the one with `preserveAspectRatio="none"` (disambiguated from the tail svg). RUNS — captures §2.

**META-LESSON (banked, standing — the most important bank in this rev):** every failure past the first
was an environment fact the build container could not see (Node major version, the deep-barrel + ml-matrix
graph, the missing DOM attribute). Each was solved the instant FX **measured on the operator's machine via
a throwaway probe** instead of reasoning from an in-container reconstruction. Reconstruction is the
arithmetic; the probe on the real machine is the render. **When a fix validated in-container fails on the
machine a second time, the next move is a probe, not another reconstruction.** This is "render is the only
verdict" (Rev K §0.1) turned on FX's own debugging — and it should have been applied at iteration 2, not 7.
Cost: eight iterations for what two probes would have closed.

---

## 2. THE BASELINE — EXACT, MEASURED IN PIXELS (Chromium, content-box, the working -8 harness)

`npx tsx --tsconfig scripts/_harness_support/harness.tsconfig.json scripts/render-organic-baseline.mjs`,
maxWidth=280, fontSize=18, deviceScaleFactor=2:

| fixture | CONTENT-box width | border-box | x-scale (content / 280) | severity |
|---|---|---|---|---|
| short ("Yes.") | **35px** | 67.36px | **0.13** | SEVERE (seismograph) |
| multi-line ("Line one.\n…") | **89px** | 121.31px | **0.32** | moderate |
| long-wrapped (fills cap) | **280px** | 312.00px | **1.00** | none |

These supersede Rev M §2's eyeballed ~36 / ~90 / ~280. **The load-bearing short case is now 35px exact,
not ~36px ±28%** — master's whole reason for sequencing the harness-measurement fix ahead of (Z) (Rev M).
Padding reconciled once (master's units check): border-box − padX(32) = content-box; viewBox formula adds
padX separately. The squash is text-variable exactly as the finding predicted; the short-case 0.13 is ~4×
worse than FX's original 0.54 arithmetic estimate (Rev M's render-first receipt, now confirmed to the pixel).

---

## 3. THE CALIBRATION FINDING — per-character width is NOT constant (new, from the exact data)

Fitting `estimateContentWidth = min(maxWidth, ceil(longestLineChars × fontSize × CHAR_W_RATIO))` to the
exact targets shows **no single CHAR_W_RATIO hits both** non-clamping cases:

| ratio | short (4 ch, meas 35) | multi-line (11 ch, meas 89) |
|---|---|---|
| 0.45  | 33px (−2) | 90px (+1) ✓ |
| 0.486 | 35px (0) ✓ | 97px (+8) |
| 0.52 (current) | 38px (+3) | 103px (+14) |

Short text measures ~8.75 px/char; the longer line ~8.1 px/char. That is real proportional-font behavior:
glyph widths vary by character ("Y/e/s" vs "l/i/."), plus a small fixed component. A linear `chars × ratio`
is structurally an approximation — it cannot be exact for both, because true width depends on WHICH
characters, not just how many. With one ratio, the achievable error on the non-clamping cases is ~±8px.
long-wrapped is robust (clamps to 280 regardless of ratio).

**Why this is load-bearing, not cosmetic (Rev L §2 + master's joint-estimate point):** the viewBox is
`(estimateContentWidth + padX) × (estimateBoxHeight + padY)`; `estimateContentWidth` sets the horizontal
tail-attach position. For BR-02 (A)'s single-contour continuity, the tail-attach points and the spline
open-edge must be the SAME emitted coordinates — and those coordinates are computed from
`estimateContentWidth`. A ±8px error in the estimate is a ±8px error in where the tail attaches. Whether
±8px is within (A)'s continuity bar, or whether the estimator must be better than `chars × ratio`, is the
open question.

---

## 4. ESCALATION TO MASTER — the (Z) estimator design (HELD pending ruling)

This is a cross-cutting design decision touching BR-02's acceptance bar (which master owns), so per §7.7
it is escalated, not decided by FX. The question:

**Given that a single `CHAR_W_RATIO` gives ~±8px error at the tail-attach edge on non-clamping text, what
is the §0.1-safe `estimateContentWidth` for (Z)?** Candidate approaches, each a pure function of the trusted
(text, maxWidth, fontSize) — NONE calls getBBox (that would reintroduce the measurement surface §0.1
forbids):

- **(N-i) single ratio, accept ±8px.** Simplest; one constant shared with estimateBoxHeight. Question for
  master: is ±8px within (A)'s continuity bar at the tail-attach edge?
- **(N-ii) per-character width table.** A frozen glyph-width map (char → em-fraction) summed over the
  longest line. Pure, deterministic, exact to the font — but introduces a ~95-entry frozen table (a new
  §0.1 constant surface) that must track the font (Space Grotesk 600). More accurate, heavier.
- **(N-iii) two-parameter affine, `a × chars + b`.** Fits a slope + fixed intercept (the measured data
  implies a small positive intercept). Cheaper than a table, captures the fixed component; still can't
  capture per-glyph variation, so residual error remains but smaller than single-ratio.

FX's read (for master to accept or override): **(N-iii)** likely lands both non-clamping cases within ±3px
for two frozen constants, without the table's weight or font-coupling — but the choice depends on (A)'s
continuity tolerance, which is master's to set. If master sets a tight tail-attach bar, (N-ii) may be
required; if ±8px is fine, (N-i) is simplest. **FX will not pick unilaterally** — the estimator's
tail-attach accuracy is exactly the load-bearing surface master flagged, and the determinism-constant
footprint (one ratio vs. two params vs. a 95-entry table) is a §0.1 decision.

**Build obligation once ruled:** validate the chosen estimator against the §2 exact targets BEFORE shipping
(Z); the after-fix harness re-run must show short x-scale 0.13 → 1.00 ± 0.01 as a NUMBER (the working -8
harness now delivers that automatically).

---

## 5. NAMING / UNIQUE-ID DISCIPLINE — re-violated and re-banked (Rev H §7 lineage)

During the saga FX twice shipped a CHANGED artifact under an EXISTING name (the resolver-fixed harness
re-issued as -3; then again pressure to keep "the same logical harness" at one number). Operator corrected
both: **"you must use unique names in tarballs! else you will make mistakes with stale files and with the
log!"** The rule — banked at Rev H §7 for SOW revisions, and it ORIGINATED with tarball names — is that the
NAME is as immutable as the CONTENT: two different byte-sets under one ID corrupt the .sa-applied-tarballs.log
(can't tell which was applied) and break installer idempotency (diff-check compares new bytes vs. an old
install). Every harness change took the next integer; each installer supersedes its predecessor (updates the
on-disk file, marks the prior `superseded-by-…` in the log keeping its history, logs itself), and the stale
prior tarball is removed from outputs. Standing, no exceptions, for ALL FX artifacts.

---

## 6. Build order — current

✅ BR-T → ✅ BR-01 (committed; **render baseline captured EXACT §2**) →
**`phase-br-organic-body-viewbox-1` (Z, HELD on §4 master ruling re estimator)** → BR-02 (A) → BR-04 → BR-03 → BR-05.

---

## 7. Standing doctrine (carried + deepened)

- **Render is the only verdict** for any appearance-changing cut (Rev K §0.1); an appearance-changing
  primitive cut must INCLUDE the harness that renders it or it isn't gate-able (Rev M §1).
- **Render is the only verdict on FX's own debugging too** (Rev N §1, NEW): when an in-container fix fails
  on the machine twice, probe the machine — don't reconstruct.
- Every new estimate is a new surface the data-gates can't see; the render verdict is load-bearing for each
  (Rev L §0.1). Per-char-width non-constancy (§3) is a concrete instance.
- Real tsc + eslint + tests pre-ship (Rev I §2). Flag-OFF as literal early-branch (Rev L §2).
- Immutable revision numbers AND immutable tarball names (Rev H §7 / Rev N §5).

**For master, in one line:** the render harness works after eight iterations (the saga's meta-lesson —
probe the machine, don't reconstruct — banked as the rev's most important doctrine), and it captured the
EXACT squash baseline (short 35px / x-scale 0.13, multi-line 89px / 0.32, long 280px / 1.00, replacing the
±28% eyeballed numbers); calibrating estimateContentWidth to those exact targets revealed per-character
width is NOT constant so a single CHAR_W_RATIO gives ~±8px at the tail-attach edge — a (Z)-core,
BR-02-touching, §0.1-constant-footprint decision (single ratio vs. affine vs. glyph table) that FX has
escalated rather than decided, with (Z) held pending the ruling.
