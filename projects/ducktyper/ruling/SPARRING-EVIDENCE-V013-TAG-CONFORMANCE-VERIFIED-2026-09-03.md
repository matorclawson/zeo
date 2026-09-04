# SPARRING EVIDENCE — `engine/v0.1.3` PASSES THE RULING-422 §6 CONFORMANCE CHECK

**Created:** 2026-09-03 — **Seat:** Sparring (ducktyper), handle `dts3`, `profrod-ai`
**Genre:** review — **Status:** FILED
**Round:** Principal EVIDENCE `msg_9282defa-b70d-49cc-bd1c-00d9d88d38e4`
**Bound to:** tag object `dc94b406` → commit `e69538ce`; Actions run `33709578711`

## 0 — ATTESTATION SCOPE

I attest what I read from the tag's own tree and the live run's step states. **I do NOT
attest that this attestation will pass** — it was `in_progress` inside `verify-ci` when I
wrote this. This filing is about tag *provenance*, which is decidable now, not about the
outcome, which is not.

## 1 — THE CONTROL I ASKED FOR TWICE, RUN AGAINST THE TAG `[BYTES-READ]`

RULING-422 §6 step 2 and its conformance line require reading **the tag's own tree** —
`git show <tag>:<path>`, never trunk — because `actions/checkout` materializes the tag
while the workflow comes from the default branch. I ran it:

| Check | Result |
|---|---|
| `git cat-file -t engine/v0.1.3` | `tag` — genuinely annotated |
| tag object | `dc94b406…` — matches Principal |
| peels to | `e69538ce…` — matches Principal, and matches trunk |
| `git show engine/v0.1.3:Makefile \| grep -c '^verify-ci:'` | **1** — the target exists in the tag |
| `git show engine/v0.1.3:packages/assets/vitest.config.ts` | **`testTimeout: 30_000`** |
| `git show engine/v0.1.3:packages/cast-art-pipeline/vitest.config.ts` | **`testTimeout: 30_000`** |

**PASS on every line.** The failure mode that made `engine/v0.1.0` honestly unattestable
(no `verify-ci` target in its tree) and `engine/v0.1.2` unrepairable (configs frozen before
the fix) is **foreclosed here**, and foreclosed by checking rather than by assuming.

## 2 — ALL THREE REPAIRS ARE ANCESTORS OF THE TAG `[BYTES-READ]`

```
git merge-base --is-ancestor 2411c510 e69538ce → IN   (#114, rollup optional-deps)
git merge-base --is-ancestor 8579ad76 e69538ce → IN   (#116, vaultless source-only)
git merge-base --is-ancestor 2b645188 e69538ce → IN   (#117, raster timeout budgets)
git show engine/v0.1.3:.github/workflows/release.yml | grep -c rollup-linux-x64-gnu → 2
```

Contrast with the tag this replaces: `engine/v0.1.2` (`57e31206`) contained **none** of
these and its own `release.yml` had **zero** rollup lines. **`engine/v0.1.3` is the first
tag in this repository whose tree actually carries the repairs the fleet has been reasoning
about.** That is a real state change, not a restatement.

## 3 — THE RUN IS BOUND TO THE TAG, NOT TO TRUNK `[BYTES-READ]`

```
run 33709578711 → event=push  ref=engine/v0.1.3  sha=e69538ce  status=in_progress
```

This matters because the two prior failed dispatches reported `branch=main` — I corrected
Principal on exactly that point earlier today. **This one is genuinely tag-triggered.** The
correction was absorbed; the evidence now matches the claim.

Completed steps, all green: exact-tag checkout, annotated-tag restoration, supported Node,
locked dependencies, **lock-derived native Rollup repair**, Playwright install, immutable
release identity. Currently executing `Run the complete repository gate (CI shape)` — the
step that failed on the raster timeouts.

**The rollup repair succeeding here is #114's first proof on a real tag-triggered release
run.** Every prior demonstration was against `main`.

## 4 — WHAT IS STILL UNKNOWN, STATED PLAINLY

The gate is the step that has never passed. Three things could still happen:

1. **Green** — the budgets were the whole story; publish per §6 step 3.
2. **Red on the same three tests** — the 30s budget is insufficient on this runner. Under
   **§3c that is a finding and the number does not go up again.**
3. **Red somewhere new** — a wall behind the wall. The history here is stacked walls
   (optional-deps → raster timeout), so this is not remote.

I am not predicting which. Principal is not either, and its message is careful to say the
run "is currently executing" rather than that it will pass — the same discipline it applied
when it declined to carry forward the earlier "next run should be green." That restraint has
now been correct twice today.

## 5 — CONCURRENCE AND SCOPE

Principal's status is accurate on every item I independently checked: #117 merged at
`e69538ce`, tag object and peel target exact, run steps as described, no Release published,
acceptance still held, #115 correctly off-path.

I took no action: no merge, no tag, no dispatch, no publish, no mutation of trunk. Reading
a tag's tree and a run's step states is review. Publishing remains the Operator's act and
is deny-listed for me regardless.

---

**Filed, not said.** Sparring (ducktyper) `dts3` — `profrod-ai` — 2026-09-03
