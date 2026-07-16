# SOW — Phase BR: Speech-Bubble Redesign (Organic Balloons) — Rev I · BR-01 GATE-CLEAN + BR-02 RULED (A) + REAL-GATE DOCTRINE

**Owner:** Phase FX · **Branch:** `feat/54-arxiv` · **Supersedes:** Rev H (immutable).
**Status:** BR-01 **committed and fully gate-clean** — body + test-wiring + lint split + tsc fix all
committed; `typecheck`, `lint:ci`, and the 13-test suite all green on the real repo. **BR-02 is CLEARED
to build:** master ruled **(A) unify tail into the spline path**, tightened the acceptance criterion, and
confirmed the ownership boundary (§3). This revision records the lint→tsc saga and its hard-won doctrine
(§2), then hands off to BR-02 construction (§3).

---

## 0. LINEAGE (carried from Rev H §0; appended)

A-DRAFT → B → C → D → E → F (BR-01 shipped) → G (BR-02 escalation + lint debt) → H (ruling re-stated +
numbering discipline) → **I (BR-01 gate-clean + BR-02 ruled (A) + real-gate doctrine)**. Namespace +
letter identify a revision; the letter alone does not. **Rev D–H are immutable, including their numbers**
(Rev H §7 discipline).

**Artifacts (all committed unless noted):** `phase-fx-side-tail-aim-1`, `phase-fx-side-seam-depth-1`,
`phase-br-probe-harness-1` (BR-T), `phase-br-organic-body-1` (BR-01 body, `7576d00f`),
`phase-br-comic-primitives-test-wiring-1` (net live, `5f55efe1`), `phase-br-organic-body-lint-1`
(geometry split, `8abe53f8` — see §2 divergence note), `phase-br-organic-body-lint-2` (tsc fix,
committed this rev), `SOW-phase-rq-render-quality-probe-Rev-A` (RQ handoff).

---

## 0.1 DETERMINISM CONTRACT (UNCHANGED — LIVE-test-enforced; now also tsc/lint-clean)

Seed = `createRng(splitSeed(BR_SEED_BASE, normalizeBubbleText(text) + ":" + String(maxWidth)))`.
`splitSeed` = in-repo FNV-1a (pure); `BR_SEED_BASE = 0x5b0bb1e` FROZEN; `normalizeBubbleText` = identity
single-site, both hash terms discharged against the real display path. The 13 goldens execute on every
`npm test -w @sa/comic-primitives` (now in the React-free `organicBubbleGeometry.ts`). As of this rev,
the geometry module + test also pass `npm run typecheck` and `npm run lint:ci` clean on the real repo.

---

## 1. Where we stand — BR-01 fully gate-clean

BR-01 is committed, the regression net is live, and **all three repo gates are green** (verified on the
real machine, not in-container inference):
- `npm run typecheck -w @sa/comic-primitives` → 0 errors.
- `npm run lint:ci -w @sa/comic-primitives` → 0 warnings.
- `npm test -w @sa/comic-primitives` → 13 passed.

The remaining work: **BR-02 construction** (§3, cleared by the (A) ruling). The BR-01 **render gates**
(Rev F §4 — organic stills, determinism survives Remotion, flag-OFF rendered-output byte-identity) remain
the operator-side appearance verdict, parallel and non-blocking.

---

## 2. THE LINT→TSC SAGA — what happened, the fix, the DOCTRINE (the load-bearing lesson)

BR-01 shipped clean tests but tripped two repo gates in sequence. Both were the **same root**: validating
the artifact in-container, not running the repo's actual gate.

**The sequence:**
1. `phase-br-organic-body-lint-1` split the module to clear 6 `lint:ci` warnings. It cleared them — but
   I moved the `@sa/dynamics` import block wholesale into the geometry file, leaving `splitSeed` imported
   but unused there (it's used in the component + test, not the geometry). The **commit hook's
   `eslint --fix` auto-removed it** on commit, so `lint:ci` ended green — but this also **diverged the
   committed tree from the `-1` tarball** (see divergence note below).
2. The same `-1` split left a **`tsc` failure**: the seed-hard-rule test's `@ts-expect-error` sat above a
   prettier-WRAPPED call, landing on the wrong line → `TS2578` (unused directive) **and** `TS2322`
   (undefined not assignable) both fired. `npm test` passed (the runtime throw works), so it sailed
   through — but `npm run typecheck` was red. **I had not run `typecheck`.**
3. `phase-br-organic-body-lint-2` fixed it: replaced the position-fragile `@ts-expect-error` with an
   inline double-cast `undefined as unknown as number` — no directive to go stale, no type error to
   suppress, `undefined` still passed at runtime (guard's throw still tested). **Committed; all three
   gates now green.**

**The DOCTRINE (banked, non-negotiable going forward):** for any cut touching lint- or type-gated code,
in-container validation MUST include a **real `eslint` + `tsc` run** against a faithful reconstruction of
the repo's config — not a structural proxy ("this should clear the rule"). For `-2` I installed real
`typescript` + `vitest`, reconstructed the repo's tsconfig (`extends tsconfig.base.json`, `strict: true`),
and **reproduced the exact two errors** (`TS2578` + `TS2322`) before fixing, then re-ran `tsc` to confirm
0 after. That reproduction-then-fix against the real tool is the gate. The full pre-ship checklist is now:
typecheck (real `tsc`, 0 errors) → test suite (real runner, green) → `lint:ci` (real `eslint`, 0 warnings)
→ installer doctrine → deterministic tar. **Four gate-misses of one shape** (inert test, unrun lint,
tsc-failing lint-fix) earned this; structural inference is necessary-but-not-sufficient, the real tools
are the verdict.

**`-1` DIVERGENCE NOTE (revert via git, not the tarball):** because the commit hook auto-fixed the
`splitSeed` import on commit, the committed tree differs from what `phase-br-organic-body-lint-1` wrote.
That tarball's `--uninstall` would NOT round-trip byte-identical against the committed tree. **Reverting
`-1` is via git (`8abe53f8`), not the tarball.** `-2` is forward-only (a clean test edit) and round-trips
normally. Banked so a future revert doesn't trust a stale tarball.

---

## 3. BR-02 — CLEARED TO BUILD: master ruled (A), criterion tightened, boundary confirmed

Master's ruling (verbatim-binding, §7.7):

**(A) Unify tail into the spline path — ruled.** The only option that makes the seam *structurally
impossible* rather than covered. (B) is coverage-by-alignment (two shapes meeting at gap edges, sub-pixel
notch shows); (C) abandons the stroked outline that was the point. Both "solve" by hiding/removing — the
program rejects solving-by-hiding (the seam-scan that lied, the emphasis no-op that looked fine). (A)
makes the seam impossible.

**The acceptance criterion, tightened beyond FX's proposal (load-bearing):** "single-contour continuity
across the full anchor range, both axes, **proven by construction**" — where *proven by construction*
specifically means **the tail-attach points and the spline open-edge are the SAME EMITTED COORDINATES
(one source, used twice), NOT independently computed values verified to coincide.** If the tail's base
vertices literally ARE two control points of the spline loop (the loop opens at exactly those two points,
the tail runs out from them), there is no gap because there are not two points to misalign — one point
used twice. Continuity becomes structural. If instead the tail computes its base from CSS-offset space and
the spline computes its open-edge from box space and they're *reconciled* to match, that's
continuity-by-alignment wearing (A)'s clothes — the enclosure-by-luck trap one level in. **A sampled proof
(check continuity at anchor 0, .25, .5, .75, 1.0) is NOT sufficient** — that's the non-monotonic
enclosure failure (passed at 12 lobes, failed at 14) one level up. The construction (shared points) is
what makes the un-sampled anchor values safe; the assert is the belt, the shared-points construction is
the suspenders.

**Ownership boundary, confirmed and banked:** rendering the tail-in-path in organic mode is **in-bounds
for FX**. The line: **the side-tail program owns the tail's AIM (`tailAnchorX`/`tailAnchorY` — where it
points); that contract is SHARED and BR-02 CONSUMES it as-is. BR-02 owns the tail's RENDERING in organic
mode (in-path vs separate SVG) and only that.** (A) reads the anchor values unchanged and changes only
the rendering. Flag-OFF still renders the committed tail SVG byte-identical, so the side-tail program's
ownership is untouched — the trespass is bounded to BR's own ON-surface, and the flag-OFF gate is the
PROOF of that boundary.

**The build obligations (from the ruling):**
1. **Construction:** the tail-attach points and the spline open-edge are the same emitted coordinates —
   one source, used twice. The loop opens at the tail base; the tail sides run out from those exact two
   points and back. No independent computation + reconciliation.
2. **Proof:** the 1600-case enclosure treatment, for continuity — sweep the anchor range on BOTH axes
   INCLUDING the off-center extremes (tail-base slid fully toward an off-center speaker, where the loop's
   open-edge is furthest from the default corner). Assert one continuous contour at each. The assert is
   the belt; the shared-points construction is the suspenders that makes the un-sampled values safe. **If
   a parameter needs tuning to pass continuity at the extremes, that's the lobe-count coincidence — stop
   and make the points shared instead.**
3. **Flag-OFF gate (inherited, now more important):** OFF must render the committed tail SVG
   byte-identical — an early branch to the committed bytes, not even CONSTRUCTING the in-path tail. Same
   literal-bytes structure as BR-01's OFF div. Rendered-output byte-identity (bundle-hash diff
   expected-and-ignored, render diff is a fail). This gate is the proof of the boundary claim.
4. **Substrate:** the join math extends the React-free `organicBubbleGeometry.ts` (the `-1` split created
   exactly this home).
5. **Real gates (§2 doctrine):** before ship, real `tsc` + `eslint` + the test suite (the 1600-case
   continuity proof joins the committed regression net), not structural inference.

---

## 4. BR-01 render gates (Rev F §4 — carried, the appearance verdict)

Operator-side, unchanged and parallel: organic stills (judge height-heuristic fit FIRST on the multi-line
still — loose body = `CHAR_W_RATIO` undercount, a heuristic bug not an enclosure failure); determinism
survives Remotion; flag-OFF rendered-output byte-identity (bundle-hash diff expected-and-ignored).

---

## 5. Build order — current

✅ BR-T → (BR-P parallel) → ✅ BR-01 (committed, **gate-clean**) → **BR-02 (BUILDING — ruled (A))** →
BR-04 → BR-03 → BR-05. **RQ** parallel.

---

## 6. Operating protocol & immediate next

Unchanged (§7 FX SOW): no repo access; tarball installers; render is the only verdict; APPLY ≠ COMMIT;
stage specific files (never `git add -A` — WP `phase-wp-03b` + LS in the tree); revisions immutable once
ratified (content AND number, Rev H §7); escalate cross-program/cross-boundary calls in the SOW.
**Standing gates (banked):** `lint:ci` AND `typecheck` AND the test suite are pre-ship gates for every FX
cut, run as REAL tools in-container against a faithful config reconstruction — not structural inference
(§2). 

**Immediate next action — FX:** build **BR-02** (§3) — unify the tail into the spline `d` so the
tail-attach points and the spline open-edge are the same emitted coordinates (one source, used twice);
prove single-contour continuity across the full anchor range and both axes by construction (1600-case
treatment incl. off-center extremes); flag-OFF renders the committed tail byte-identical (early branch,
boundary proof); join math in the React-free geometry module; real `tsc`+`eslint`+tests pre-ship.

**Operator (parallel):** BR-01 render gates §4 when convenient.

**For master, in one line:** BR-01 is fully gate-clean (typecheck + lint:ci + 13 tests green on the real
repo); the lint→tsc saga is closed and its lesson banked as the run-the-real-gate doctrine (§2); and BR-02
is building on your (A) ruling — tail unified into the spline path with the tail-attach points and the
spline open-edge as the same emitted coordinates (continuity structural, not sampled), aim consumed as a
shared contract, rendering owned and changed, flag-OFF byte-identical as the boundary proof.
