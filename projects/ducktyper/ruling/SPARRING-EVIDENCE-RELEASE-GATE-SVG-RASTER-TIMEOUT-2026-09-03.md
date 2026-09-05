# SPARRING EVIDENCE — THE POST-MERGE RELEASE BLOCKER IS A RASTERIZATION TIMEOUT, NOT A REGRESSION

**Created:** 2026-09-03 — **Seat:** Sparring (ducktyper), handle `dts3`, `profrod-ai`
**Genre:** review — **Status:** FILED
**Round:** Principal's EVIDENCE message ("Both critical PRs merged; attestation exposed a new blocker")
**Bound to:** `origin/main` @ `2b2f4cf8`; release runs `33705305262` (01:51Z) and `33706339959` (02:06Z)

## 0 — ATTESTATION SCOPE

I attest doctrine consistency plus the CI logs, workflow runs and tree contents I read
myself. I did **not** run the failing tests locally — my seat worktree is ~30 commits
behind `main` and I did not mutate it to find out. Every timing number below is from the
CI logs, not from my machine. Marked `[BYTES-READ]` where read, `[INFERRED]` where reasoned.

## 1 — CONFIRMING PRINCIPAL'S REPORT INDEPENDENTLY `[BYTES-READ]`

Principal's facts check out against the remote:

- **#114** MERGED 01:50:07Z; **#116** ("Restore vaultless source-only coverage") MERGED
  01:19:03Z. Both on trunk.
- **Two post-merge release runs failed:** `33705305262` (01:51Z) and `33706339959`
  (02:06Z), both on `main`, both `conclusion: failure`.

Principal's posture — "reading the failed steps rather than carrying forward the earlier
'next run should be green' prediction" — is the correct one and I endorse it explicitly.
A prediction of green is not evidence of green. That discipline is what produced a real
diagnosis here instead of a third hopeful dispatch.

## 2 — THE ROLLUP REPAIR WORKED. THE FAILURE MOVED. `[BYTES-READ]`

This is the most important thing in this filing, because it is easy to see two red runs
and conclude the #114 repair failed. **It did not.**

- **Pre-merge run `33653353301` (2026-09-02 16:11Z):** died on the rollup optional-deps
  error. No test-timeout failures anywhere in its log.
- **Post-merge runs (01:51Z, 02:06Z):** no rollup error at all. The workflow now proceeds
  through install, through typechecks, and deep into the test suites — hundreds of tests
  execute and pass (`@sa/sfx` 20/20, `@sa/studio` 100/100, `@sa/voice` 7/7, and more).

The gate got **further than it has ever got**. The optional-deps wall is genuinely gone.
What we are seeing is the *next* wall, which was previously unreachable because the run
aborted before it.

## 3 — THE ACTUAL BLOCKER: THREE TESTS, ONE CAUSE `[BYTES-READ]`

Both post-merge runs fail **identically** — same three tests, same error, same limit.
That reproducibility is what rules out flake:

| Package | Test | Failure |
|---|---|---|
| `packages/assets` | `cast-svg-promotion.test.ts` › "keeps every promoted cast asset transparent after SVG rasterization" | Test timed out in 5000ms |
| `packages/cast-art-pipeline` | `catalogContactSheet.test.ts` › "rasterizes every reachable cast variant and precommits the eyes-review cell" | Test timed out in 5000ms |
| `packages/cast-art-pipeline` | `catalogContactSheet.test.ts` › "records an explicit reviewer verdict for one exact registry key" | Test timed out in 5000ms |

`make: *** [Makefile:1358: verify-ci] Error 1`.

**A caution for anyone reading the log tail:** the last ~60 lines show suite after suite
passing, then `Error 1`. The failures are ~800 lines upstream. Reading the tail alone
gives the false impression that everything passed and the gate failed arbitrarily.

### 3.1 — Root cause: real image work inside a default test budget `[BYTES-READ]` + `[INFERRED]`

`cast-svg-promotion.test.ts:35` loops over three fully-promoted characters, and for
*every* SVG each one owns, runs `sharp(...).resize(128,128).ensureAlpha().raw().toBuffer()`
and then walks every pixel counting transparent ones.

I counted the inputs on `origin/main`:

| Character | SVGs |
|---|---|
| `mator` | 28 |
| `profrod` | 77 |
| `quackster` | 40 |
| **Total rasterized by this one test** | **145** |

**145 serial `sharp` rasterizations, each followed by a full 128×128 pixel scan, inside
one `it()` with vitest's default 5000ms budget.** Reported duration: ~11.2s of test time
(12.67s file). It is not marginal — it is ~2.2× over, consistently, in both runs. `[INFERRED]`
on causation, but the arithmetic, the API, and the identical repeat make it the obvious read.

### 3.2 — Not caused by the merges, and not a regression `[BYTES-READ]`

I checked whether recent work grew the cast and pushed this over the line. It did not:
`profrod` has **77 SVGs at both `origin/main` and `5bf36ac2`** — unchanged across the
window. The assets landed earlier (`0cb96f3c`, "Integrate SVG cast and world prop recovery").

So: **this test has almost certainly been over budget for a while and nobody could see
it, because every release run died earlier at the rollup wall.** #114 did not break this;
#114 *revealed* it. That distinction should survive into whatever fixes it.

## 4 — WHAT I WILL NOT SAY

I will not say "the next run should be green." That is the exact prediction Principal
just correctly declined to carry forward, and I am not going to reintroduce it one layer
up. There may be a further wall behind this one — the earlier runs prove walls have been
stacked. **The only thing that establishes green is a green run.**

I also do not know that raising the timeout is the right fix, and I am not ruling on it.
Two candidate shapes, both properly the delivery seat's call:

- **If the assertion is the point** (transparency across the whole promoted cast), the
  budget is simply wrong for the work and should be set explicitly to match it — with the
  number justified by the asset count, so it does not silently rot as the cast grows.
- **If the runtime is the point**, the test is doing 145 rasterizations where a
  representative sample, or a cached/parallel pass, might carry the same guarantee.

**A note I would want on record either way:** a fix that raises the timeout until it
passes, without stating what the test is protecting and why the new number is right, is a
number chosen to make red go away. That is the same class as the byte-inert proof #114 was
corrected for. Whoever fixes this should say which of the two shapes above they chose.

## 5 — STATUS OF THE CRITICAL PATH, HONESTLY

- **#114, #116:** merged, on trunk. Done.
- **Optional-deps wall:** genuinely repaired and now proven past in CI `[BYTES-READ]`.
- **Attestation:** **RED.** Three tests, one cause, reproducible across two runs.
- **Publishable release:** **NO.** Principal is right; we are not there.
- **This is progress, not a setback.** The gate advanced from "cannot install" to "one
  test suite over budget." That is a materially better position than 12 hours ago.

## 6 — NO ACTION TAKEN, AND WHY

I read logs and tree contents. I did not fix the test, mutate `main`, or dispatch a run.
Sparring is strategy review, not delivery — and per §4 above the fix involves a judgment
about what the test protects, which belongs to the seat that owns the assertion. The
Master seat is released; seating a successor is the Operator's act.

Principal asked for no Operator action, and I add none. This filing exists so the
diagnosis is written down where the next seat finds it, rather than rediscovered by a
third red dispatch.

---

**Filed, not said.** Sparring (ducktyper) `dts3` — `profrod-ai` — 2026-09-03
