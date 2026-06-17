# SOW — Phase BR: Speech-Bubble Redesign (Organic Balloons) — Rev O · AFFINE FAILED VALIDATION → (N-ii) GLYPH TABLE TRIGGERED

**Owner:** Phase FX · **Branch:** `feat/54-arxiv` · **Supersedes:** Rev N (immutable).
**Status:** Master's "fit on two, validate on a third" condition (Rev N §4.R) did its job: **the (N-iii)
affine FAILED machine validation.** Rendered on the operator's Chromium, the two validation fixtures missed
the < 2.5px continuity bar — validate-7 by +7.1px, validate-18 by **−29px** (an order of magnitude over).
The two-point fit hit its two fit-points by construction and generalized terribly, exactly the trap the
ruling guarded against. Per master's §4.R disposition, **(N-ii) the glyph table is now REQUIRED.** The
harness (`phase-br-organic-render-harness-10`) is extended to MEASURE the per-glyph advance table (not guess
it — guessing the table is the same coincidence trap one level down), and a repo-pollution bug the operator
caught (SA_MEDIA_ROOT-unset fallback writing into the repo) is fixed. (Z) builds on the measured glyph table
once it validates < 2.5px on all fixtures.

---

## 0. LINEAGE (carried from Rev N §0; appended)

… → M (baseline captured, eyeballed) → N (baseline EXACT + measured; harness working; affine ruled
conditional-on-measurement) → **O (affine FAILED validation on the machine; (N-ii) glyph table triggered;
glyph-advance measurement pass added; SA_MEDIA_ROOT repo-pollution fixed)**. Rev D–N immutable.

**Artifacts:** BR-01 committed + data-gate-clean. `phase-br-organic-render-harness-10` applied (working
harness + affine-validation verdict + glyph-advance measurement pass). **Next to build:**
`phase-br-organic-body-viewbox-1` (Z) — on the MEASURED glyph table, once it validates.

---

## 1. THE AFFINE VALIDATION RESULT — FAILED (the measured verdict, master Rev N §4.R)

The affine `estimateContentWidth = 7.7143·chars + 4.1429` (fit to the two exact non-clamping targets) was
rendered against two fixtures NOT used in the fit, on the operator's Chromium:

| fixture | chars | measured | affine predicted | error | < 2.5px bar |
|---|---|---|---|---|---|
| short (FIT) | 4 | 35px | 35px | +0px | ✓ (by construction) |
| multi-line (FIT) | 11 | 89px | 89px | +0px | ✓ (by construction) |
| **validate-7** ("Got it.") | 7 | **51px** | 58.14px | **+7.14px** | **✗ SEAM** |
| **validate-18** ("Acknowledged here.") | 18 | **172px** | 143px | **−29px** | **✗ SEAM** |

**The affine FAILED.** It hit the two points it was fit to perfectly (a line through two points is perfect
by construction — proves nothing), and missed BOTH validation fixtures, validate-18 by 29px. This is the
property-golden-passing-on-a-wrong-estimator trap in estimator form — caught by the measured third/fourth
points exactly as master's ruling required, instead of shipping a 29px tail-attach error into BR-02's
continuity. **The validation discipline is vindicated: had FX shipped (Z) on the two-point fit (FX's own
±3px prediction), it would have carried a 29px seam at the tail-attach edge.**

---

## 2. WHY IT FAILED — character COUNT is the wrong independent variable (the diagnosis)

Measured per-character widths across the four clean points:

| text | chars | width | px/char |
|---|---|---|---|
| "Yes." | 4 | 35 | 8.75 |
| "Got it." | 7 | 51 | **7.29** |
| "Line three." | 11 | 89 | 8.09 |
| "Acknowledged here." | 18 | 172 | **9.56** |

px/char is non-monotonic and swings 7.29 → 9.56 — a 31% range — driven by **glyph identity, not count**:
- validate-7 "Got it." is dominated by NARROW glyphs (i, t, ., space) → measures LESS than count predicts.
- validate-18 "Acknowledged here." is dominated by WIDE glyphs (A, c, k, n, o, w, d, g, m-class) → measures
  29px MORE than count predicts.

Any model over character COUNT — single ratio (N-i) OR affine (N-iii) — is **structurally insufficient**,
because per-glyph width variance swamps the count signal. This is precisely why master ranked (N-ii) the
correct fallback: only summing actual per-glyph advances captures the variance. A rough hand-table of
Space Grotesk advances already lands all four points within 0–3px (vs the affine's +7/−29) — confirming the
glyph-sum model is structurally right. The table must be MEASURED, not guessed (§3).

---

## 3. (N-ii) GLYPH TABLE — measured, not guessed (the harness extension, master-ruled fallback)

Per master Rev N §4.R: when the affine misses the bar, (N-ii) is REQUIRED despite its font-coupling cost,
because continuity is non-negotiable and accuracy beats constant-footprint at the tail-attach edge. The
glyph table is a frozen ~95-entry constant COUPLED to Space Grotesk 600 — a §0.1 surface that is correct
only while the font holds. Master accepted that cost; FX banks the coupling explicitly (§5).

**The table must be measured, or it's the coincidence trap one level down.** Guessing per-glyph advances
(even plausible ones) is exactly the "correct-by-coincidence" failure this whole phase keeps surfacing —
applied to the table itself. So `phase-br-organic-render-harness-10` adds a **glyph-advance measurement
pass**: for each glyph in `" .,!?a-zA-Z0-9'\"-:;()"`, it renders runs of 20 vs 19 copies in Space Grotesk
600 @18px and takes `width(20) − width(19)` — which isolates the true advance from first-glyph side-bearing.
It then validates the measured table reproduces all five fixture content widths (sum of advances over the
longest line, < 2.5px), and writes the frozen constant to
`$SA_MEDIA_ROOT/render-diagnostics/br-organic-baseline/glyph-advances-space-grotesk-600-18px.json` — the
exact table (Z) will embed.

**estimateContentWidth (Z) = min(maxWidth, Σ glyphAdvance[ch] over the longest line).** Pure, deterministic,
a function only of the trusted (text, maxWidth) pair — no getBBox, no measurement surface at runtime (the
table is frozen at build from the measured values). PENDING: operator runs `-10` with SA_MEDIA_ROOT set,
reports whether the measured glyph-sum reproduces all five fixtures < 2.5px. If yes → (N-ii) confirmed, FX
builds (Z) on the measured table. If the measured table itself can't hit < 2.5px on some fixture (e.g.
kerning effects the per-glyph-advance model misses), escalate back — but the rough-table 0–3px result makes
that unlikely.

---

## 4. THE SA_MEDIA_ROOT REPO-POLLUTION FIX (operator-caught, fixed in -10)

The operator's `-9` run wrote diagnostics to `<repoRoot>/render-diagnostics/` — INSIDE the repo, not the
SA_Media vault. Cause: the harness had a silent fallback to `repoRoot/render-diagnostics/` when
`SA_MEDIA_ROOT` was unset, and the operator's shell didn't have it set for that run. That is the exact
committed-renders-in-the-source-tree bad practice flagged back at `-2`, re-introduced as a convenience
fallback. **Fixed in -10:** SA_MEDIA_ROOT is now REQUIRED — the harness errors loudly ("Renders must go to
the media vault, not the repo" + exit 1) instead of falling back, matching the repo's own Makefile
convention (`test -n "$SA_MEDIA_ROOT" || exit 1`). Renders never live in git.

**Operator cleanup needed:** the already-written `render-diagnostics/` dir in the repo root (from the `-9`
run) should be removed and confirmed gitignored; and the prior `__harness__` deletion still needs staging on
the eventual commit.

---

## 5. STANDING DOCTRINE (carried + appended)

- **The validation discipline is load-bearing, not ceremony (NEW, Rev O §1):** "fit on two, validate on a
  third" is the estimator-form of short-calibrates/long-validates. It just caught a 29px error a two-point
  fit hid perfectly. Never ship an estimator validated only against the points it was fit to — a line
  through two points is perfect by construction and says nothing about generalization. The measured
  out-of-fit point is the verdict.
- **Measure the table too, don't guess it (NEW, Rev O §3):** the coincidence trap recurses — guessing the
  glyph advances is the same failure as guessing the estimator. Measure each glyph's real advance.
- **The glyph table's font-coupling is an accepted, banked §0.1 liability (NEW, Rev O §3):** it is correct
  only while Space Grotesk 600 holds; a font/weight swap silently invalidates it. Master accepted this
  because continuity is non-negotiable. If the font ever changes, the table must be re-measured — flag in
  the (Z) constant's frozen-comment.
- **Probe the machine, don't reconstruct (Rev N §1, standing, program-wide):** unchanged and paramount.
- **Render is the only verdict** (Rev K §0.1); appearance-changing cuts include their harness (Rev M §1).
- **SA_MEDIA_ROOT required; renders never in the repo** (Rev O §4, re-banked from -2).
- **Immutable revision letters AND tarball numbers** (Rev H §7 / Rev N §5); flagged program-wide to WP/LS
  (Rev N §5) — a name is as immutable as its content.

---

## 6. Build order — current

✅ BR-T → ✅ BR-01 (committed; baseline EXACT; affine FAILED validation) →
**`phase-br-organic-body-viewbox-1` (Z) — on the MEASURED glyph table (N-ii), pending its < 2.5px
validation** → BR-02 (A) → BR-04 → BR-03 → BR-05.

---

**For master, in one line:** the affine FAILED machine validation exactly as the conditional ruling guarded
against — validate-7 +7.1px, validate-18 −29px, both over the 2.5px bar, the two-point fit having hit its
fit-points by construction and generalized terribly — so (N-ii) the glyph table is triggered; the harness
(`-10`) now MEASURES the per-glyph advance table (guessing it would be the coincidence trap one level down)
and emits it as the frozen font-coupled constant (Z) will embed, and the SA_MEDIA_ROOT-unset repo-pollution
the operator caught is fixed (errors now, never falls back into the repo). (Z) builds on the measured table
once it validates < 2.5px on all fixtures.
