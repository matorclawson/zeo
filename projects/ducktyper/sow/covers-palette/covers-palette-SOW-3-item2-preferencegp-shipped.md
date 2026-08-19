---
sow: covers-palette
project: ducktyper
rev: 3
n: 3
schema_rev: 17
created: 2026-08-19
updated: 2026-08-19
supersedes: 2
incarnation: a0d769a8
status: PROGRESS
lifecycle: DESIGN-MEMO
issue_first: true
requested_by: "ruling: 304"
resolved_by: null
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-covers-palette
branch: feat/covers-palette-preference-gp
last_host: rodbot
last_head_work_repo: fcb5359bb2f5f1d76e4dcb0e6e5e6dfe0d0e5db1
done_when: |
  RULING-304 s2's chartered scope, steps 1-4 of Sparring's own s7 sequencing
  (see covers-palette-SOW-1's own done_when). This rev records item 2
  (PreferenceGP) as SHIPPED. Items 3 (operator UI + preferences log) and 4
  (regression fixtures) remain.
restaufwand: 2   # items 3, 4 remain. FALLING from SOW-2's 3.
next_three_acts:
  - "item 3: apps/preview route for the operator session UI + append-only
    content/palette/preferences.jsonl. Pairwise-only (A/B/skip), skip
    excluded from GP training data per RULING-304 s1."
  - "item 4: the two named regression fixtures against the REAL data at
    $SA_MEDIA_ROOT/renders/covers-v3-phase23-batch-full/v3-report.json --
    902's real dominantHue vs Rod's real profile fails F1+F2; 001's real
    dominantHue vs Mator's real profile passes all filters. Must land
    before any operator session per RULING-304 s2 item 4."
  - "prepare the ready-for-review filing: run the full merge-ritual gate
    (make hygiene-check && npm run typecheck && make lint-ci && make
    test) once, after item 4 lands, rather than per-item"
ledger:
  - claim: preferencegp-kernel-probit-linalg
    state: SHIPPED
    commit: fcb5359b
    check: "cd packages/prefs && npx vitest run -> 36/36 passed (11 kernel.test.ts, 13 probit.test.ts, 7 linalg.test.ts, 5 gp.test.ts). npx tsc --noEmit clean. npx eslint . clean (0 errors, 0 warnings after a cognitive-complexity refactor of cholesky())."
    gate: "package-level: npx vitest run (packages/prefs) + npx tsc --noEmit + npx eslint ."
  - claim: preferencegp-synthetic-recovery-test
    state: SHIPPED
    commit: fcb5359b
    check: "cd packages/prefs && npx vitest run tests/gp.test.ts -> real numbers logged: Pearson r=0.8725, Spearman rho=0.8821 on 36 held-out grid points, fit from 100 pairwise comparisons sampled under the REAL probit likelihood over 25 training points and a smooth two-Gaussian-bump synthetic utility. Both clear RULING-304 s6's >0.8 bar. Deterministic (seeded mulberry32), stable across re-runs (verified 3x)."
    gate: "the specific test file, not the whole package suite"
  - claim: preferencegp-uncertainty-ordering-test
    state: SHIPPED
    commit: fcb5359b
    check: "cd packages/prefs && npx vitest run tests/gp.test.ts -> meanObservedVariance=0.9929 < meanFarVariance=1.0000, verified stable across 3 re-runs (seeded). A second test verifies the SAME ordering survives PreferenceGP.save()/PreferenceGP.load() -- required a real fix (persisting W, the diagonal Hessian magnitudes, not just uMode) after the first save/load draft silently dropped the variance correction on load."
    gate: "the specific test file, not the whole package suite"
---

# SOW — covers-palette, Rev 3 (item 2 of 4 SHIPPED: PreferenceGP)

## What shipped this rev

RULING-304 s2 item 2 in full: a new `@sa/prefs` package implementing the
Chu & Ghahramani (2005) pairwise preference Gaussian process --
`packages/prefs/src/{kernel,probit,linalg,gp}.ts` + `index.ts` barrel.
`fit`/`predict`/`save`/`load` plus `savePath`/`loadPath` file-I/O
wrappers. Commit: `fcb5359b`.

## Module placement decision (RULING-304 s5's own instruction to state
and justify this before writing code)

**Decision: new `@sa/prefs` package, not `@sa/motion`.**

`@sa/motion`'s own package.json description states its scope explicitly:
"Pure animation math -- easing, interpolation, closed-form springs. Zero
React, zero Remotion, zero dependencies." A pairwise-preference Gaussian
process is a genuinely different DOMAIN (statistics / machine learning,
not animation) that happens to share the same dependency-discipline
property (pure TS, zero deps) but not the topical one. This is the same
distinction phase 1 of this whole covers-v3 effort already drew when it
sited `vectorField.ts` in `coverFrame` rather than `@sa/motion` despite
`vectorField.ts` also being pure math with no React/Remotion dependency
-- "zero-dependency" and "belongs in @sa/motion" are not the same test,
and this ruling's own s5 explicitly asks the implementer to check that
before defaulting to @sa/motion's existing zero-dependency reputation.
`@sa/prefs` inherits the same discipline (no React, no brand, no
rendering -- confirmed by its own `package.json`, which has zero runtime
`dependencies`, only `vitest`/`typescript` as devDependencies) without
crowding `@sa/motion`'s own stated scope.

## Real findings this rev

**A real bug caught and fixed before it shipped, not after**: the first
draft of `save()`/`load()` persisted only the Laplace-mode utility vector
(`uMode`), not the diagonal Hessian magnitudes (`W`) computed during
`fit()`. `predict()`'s variance correction depends on `W` (via the
cached Cholesky factor `L`); a loaded model without `W` would silently
fall back to prior variance everywhere, breaking RULING-304 s6's own
uncertainty-ordering guarantee ("variance lower at observed points")
specifically for the persisted-and-reloaded case -- exactly the "same
model + same seed = same palette" case the ruling names as load-bearing.
Fixed by persisting `W` in the saved JSON and reconstructing `L` from it
on load, verified by a dedicated test asserting mean AND variance are
`toBeCloseTo` identical before/after a real `save()`/`load()` round-trip,
and that the variance ordering (observed < far) still holds post-load.

**Scope honesty on the ~200-line estimate**: the four files together are
712 lines (~460 non-comment). This runs over RULING-304's own "~200
lines... a reasonable target, don't over-engineer it larger" estimate.
Recorded plainly rather than either mis-stating the line count or
artificially compressing working, tested code: a from-scratch Newton's-
method Laplace approximation over a pairwise probit likelihood genuinely
needs Cholesky decomposition + solve (`linalg.ts`, ~40 real lines), the
kernel product (`kernel.ts`), the probit gradient/Hessian
(`probit.ts`), and the Newton loop + predictive equations + save/load
(`gp.ts`) -- no extra scope was added beyond what RULING-304 s1/s2 itself
asks for (no ARD length-scales, no hyperparameter marginal-likelihood
optimization, no additional kernel families). If this line count is a
concern, it is a `~200 lines` ESTIMATE proving optimistic against a real
implementation, not scope creep, and is named here rather than left for
a reviewer to discover unstated.

## Gate status

`packages/prefs`: 36/36 tests green, `tsc --noEmit` clean, `eslint .`
clean (0 errors/warnings after a `cholesky()` cognitive-complexity
refactor). Full-repo `make hygiene-check && npm run typecheck && make
lint-ci && make test` still NOT yet run (see SOW-2's own note on this;
deferred to once item 4 lands, per the dispatch's own merge-ritual
instruction).

## File-boundary discipline

Unchanged from SOW-2 -- no file under `coverFrame/gate/`/`archetypes.ts`
touched this rev either; `@sa/prefs` is a wholly new, isolated package
with zero dependency on `@sa/covers` (the reverse relationship is
correct: `@sa/covers` will depend on `@sa/prefs` once the GP is wired in,
which is explicitly OUT of this dispatch's scope -- "swapping the
placeholder score for gp.predict" is named in RULING-304 s2 as NOT
chartered here).

## Resume pointer

Next: item 3, the operator-session UI (`apps/preview` route) + append-
only `content/palette/preferences.jsonl`. Then item 4, the two named
regression fixtures against the real `v3-report.json` data. Both remain
scoped exactly as SOW-1 charters; no scope fork encountered this rev.

## Channel audit

All decisions this session are filed in this SOW; no chat-only
ruling-requests or escalations occurred. The module-placement decision
(the one item RULING-304 s5 explicitly asked to be stated and justified
before writing code) is filed above, not left implicit in code comments
alone.

— covers-palette (AGENT, RULING-206), 2026-08-19
