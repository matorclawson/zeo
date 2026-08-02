# SOW — Phase BR: Speech-Bubble Redesign (Organic Balloons) — Rev F · BR-01 BUILT & SHIPPED

**Owner:** Phase FX · **Branch:** `feat/54-arxiv` · **Supersedes:** Rev E (immutable).
**Status:** BR-01 **built, validated in-container, shipped** (`phase-br-organic-body-1.tar.gz`,
sha256 `93a98606c6af…`). Awaiting operator APPLY + the three render gates (the verdict). BR-02 next.

Rev F records BR-01's build and the three implementation decisions that refine or extend the ratified
Rev D/E wording — each noted-not-re-litigated per §7.7, each with its proof. The determinism contract
(§0.1) is unchanged and now has a **committed test** enforcing it (`organicBubbleBody.test.ts`, 13
goldens) — the LS-10d pattern: the regression net ships with the code and runs on every `npm test`.

---

## 0. LINEAGE (carried from Rev E §0; appended)

A-DRAFT → B (ratified-pending-census) → C (census-grounded) → D (5 amendments folded, frozen) →
E (reconciliation: BR-T shipped, magenta probe → RQ, BR-02 → geometric) → **F (BR-01 built & shipped)**.
Namespace + letter identify a revision; the letter alone does not (other programs have their own
Rev B/C/…). Rev D/E remain immutable.

**Artifacts shipped:** `phase-fx-side-tail-aim-1` (committed), `phase-fx-side-seam-depth-1` (committed),
`phase-br-probe-harness-1` (BR-T, applied/commit-pending), `SOW-phase-rq-render-quality-probe-Rev-A`
(handoff), **`phase-br-organic-body-1` (BR-01, shipped this rev)**.

---

## 0.1 DETERMINISM CONTRACT (UNCHANGED from Rev E — now test-enforced)

Seed = `createRng(splitSeed(BR_SEED_BASE, normalizeBubbleText(text) + ":" + String(maxWidth)))`.
- `splitSeed` = in-repo FNV-1a (`2166136261 ^ parent`, FNV-prime mixing, `>>> 0`) — pure, no platform
  entropy (verified from source, MB6/LB7). Confirmed via typecheck against the real signature.
- `BR_SEED_BASE = 0x5b0bb1e` — **FROZEN constant**, declared+exported in `organicBubbleBody.tsx`,
  commented `FROZEN — changing this re-seeds every bubble spline; do not edit`. (Master's second
  escalation: this is a determinism constant in the `SEAM`/`TAIL_H` class; the invalid-hex catch
  `0x5BUBB1E`→`0x5B0BB1E` was the value moving, now frozen before the first golden makes it
  load-bearing.)
- `normalizeBubbleText` = identity, single site; canonical form = raw `text` prop (markers included).
  **Discharged against the REAL display path (OB recon):** both hash terms derive from forms the
  display renders — the text term (raw prop, display strips markers for render only, branching from
  the same prop) and the **maxWidth term** (a prop-default constant `280`, never text-derived, so no
  text-fork in the maxWidth term). The committed test wires the contract to the function's behavior:
  whitespace variants are distinct under identity today, and the assertion **flips loud the day a
  normalizer lands** rather than the seed shifting silent.

---

## 1. BR-01 — what shipped

`phase-br-organic-body-1.tar.gz` installs:
- **`organicBubbleBody.tsx`** — the box-organic body: geometry (`boxOrganicPath`), the height
  heuristic (`estimateLineCount`/`estimateBoxHeight`), `normalizeBubbleText`, the frozen
  `BR_SEED_BASE`, and the `OrganicBubbleBody` React layer (an absolutely-positioned SVG spline behind
  the text). Typecheck-verified against the real `@sa/dynamics` signatures.
- **`organicBubbleBody.test.ts`** — 13 committed Vitest goldens (determinism, seed-hard-rule throw,
  normalization contract, height heuristic, full-chain determinism). Green in-container against the
  real primitives. **This is the permanent regression net** — runs on every `npm test -w
  @sa/comic-primitives`.
- **`SpeechBubble.tsx` edits** — `organicBubble?: boolean` prop (OFF default), threaded through
  `SpeechBubbleInner`, conditional body (§3 below).
- **`package.json`** — adds `@sa/dynamics` to a new `dependencies` block (path-map + bundler alias
  already existed; this is the missing manifest line).

**In-container validation (all green):** typecheck (exit 0, real signatures); 13-test suite; installer
doctrine — fresh install, idempotent (no dup log), module/test present, dep added, **uninstall restores
`SpeechBubble.tsx` + `package.json` byte-identical (md5 round-trip)**, re-install stable, self-locating
from deep subdir, **no `.bak` tree pollution** (backups live outside the repo tree); deterministic
tarball (rebuild sha matches).

---

## 2. Geometry — proven by construction (the real risk, cleared)

`boxOrganicPath` is deterministic, enclosure-**proven** (not assumed): it verifies every box corner is
inside the control polygon and pushes outward (deterministic fixed 1.06 scalar, no rng) until it is,
with a post-condition that **throws** rather than return a leaking loop. Validated: **0 enclosure
failures across 1600 cases** (8 aspect ratios × 200 seeds) + the three acceptance fixtures + a
**repair-triggering golden (400×44, repairs fire in 88/1600 cases)** proven byte-identical across 10
runs including the repair output. Two earlier approaches (radius-blob; corner-anchor + resample) failed
the robustness bar (non-monotonic enclosure = enclosure-by-luck); rejected in favor of proof. `fmt`
precision corrected to the real 4-decimal emitter (`bezierToSVGPath`), so goldens are byte-true.

---

## 3. The three refinements recorded (noted, not re-litigated — §7.7)

**(a) Box-organic layer is BR-owned, composing dynamics PRIMITIVES (master-ruled within #3's spirit).**
Rev D/E §3 said "geometry from `createBlob`/`createOrganicLoop`." Recon proved those take a single
scalar radius (circular) and **cannot enclose a rectangle**. So BR composes the determinism-bearing
primitives (`createRng`, `splitSeed`, `createBezierCurve`, `bezierToSVGPath`) with its own per-angle
box-reach sampling — the box→loop adaptation no in-repo shape provides. **The thing #3 protected
(determinism) is fully preserved**; only the box-fitting composition, which had to be written by
someone, is BR-owned. Refinement, not reversal.

**(b) Box height is a SECOND deterministic derivation off (text, maxWidth) — NOT a measurement
(master-ruled).** box-organic wraps an established box; the box needs a height, and the rect body gets
height from CSS auto-flow (a render-time measurement that would breach §0). Instead `estimateBoxHeight`
estimates line-count from the **same normalized text and same maxWidth the seed uses** (a third
consumer of the trusted pair, not a new input), so height tracks the seed by construction. **KNOWN
BOUNDARY (banked):** the spline encloses the **estimated** box; estimation error (a single very long
unbroken word, unusual glyphs) is heuristic-bounded and **judged on stills, not measured**. The
enclosure proof guarantees the spline encloses the box it's handed — it cannot guarantee the estimated
box matches the browser's laid-out box (that's the measurement box-organic deliberately forgoes, the
same reason text-outline-hugging was rejected in Rev C). So future text-poke-out is a **heuristic bug**
(tune `CHAR_W_RATIO` / line-count), **NOT an enclosure-proof failure** — naming the diagnosis now.
`CHAR_W_RATIO = 0.52` is the documented char-width assumption; judge fit on the long-wrapped +
multi-line stills first.

**(c) Flag-OFF structure: conditional-spread + guarded child, passing the RATIFIED gate.** Master
suggested a literal early-branch (`if (!organicBubble) return <committed div>`) for source-byte
identity. I implemented a conditional spread (`...(organicBubble ? {} : {backgroundColor, border,
borderRadius})`) + a flag-guarded spline child. **Proof the ratified gate holds:** with `organicBubble`
OFF, the computed style object is **byte-identical** to the original (proven — same keys, same values,
same order), and the guarded child renders `false` (nothing). Gate 3 is **rendered-output** byte-
identity (Rev D/E §3 BR-01 gate 3), which this satisfies. The source differs (the OFF path gains an
inert conditional), but the **render** is identical. Recorded as a deliberate, proven choice for master
to confirm or correct — not source-verbatim, but rendered-output-verbatim, which is the gate.

---

## 4. The three RENDER GATES (the verdict — operator-side, post-apply)

1. **Organic stills** — body reads hand-drawn around the text on the coverage fixture (short /
   long-wrapped / multi-line). **Judge the height heuristic fit here FIRST** (§3b): a body floating
   loose above a tall multi-line block = line-count undercount → tune `CHAR_W_RATIO`, not the geometry.
2. **Determinism golden** — same text → byte-identical spline (the committed test enforces this at the
   path-string level; the render gate confirms it survives the full Remotion render).
3. **Flag-OFF rendered-output byte-identity** — with `organicBubble` OFF, render byte-identical to the
   committed baseline. **The `@sa/dynamics` dep addition perturbs BUNDLE bytes but NOT render bytes** —
   a bundle-hash diff is **expected and ignored**; a **render** diff is a real failure. (Gate 3 must
   hash the render, not the bundle — Rev D/E amendment #2.)

---

## 5. Build order — current

✅ BR-T (shipped) → (BR-P parallel) → ✅ **BR-01 (shipped, awaiting render gates)** → **BR-02 (next)**
→ BR-04 → BR-03 → BR-05. **RQ** runs fully parallel (decoupled, Rev E §5). **BR-02** attaches the
committed tail to the spline; acceptance is the **geometric coverage proof** (Rev E §3 BR-02), not a
pixel scan.

---

## 6. Operating protocol & immediate next

Unchanged (§7 FX SOW): no repo access; tarball installers; render is the only verdict; APPLY ≠ COMMIT;
stage specific files (never `git add -A` — WP `phase-wp-03b` + LS in the working tree); revisions
immutable once ratified. Installers now ship a **committed test** (LS-10d pattern) so goldens are
permanent, not one-shot.

**Immediate next action — operator:** apply `phase-br-organic-body-1.tar.gz`, run `npm test -w
@sa/comic-primitives` (expect +13 green), then the three render gates §4. Commit with the explicit
paths the installer prints (`organicBubbleBody.tsx`, `organicBubbleBody.test.ts`, `SpeechBubble.tsx`,
`package.json`, `.sa-applied-tarballs.log`) — nothing from WP/LS. **Then BR-02.**

**For master:** §3 records three refinements — (a) box-organic-layer composition [ruled], (b) height-
as-second-derivation + its known boundary [ruled], (c) flag-OFF conditional-spread passing the
rendered-output gate rather than the source-verbatim early-branch [for confirm-or-correct].
