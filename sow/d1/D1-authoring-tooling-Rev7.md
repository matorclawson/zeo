# SOW · D1 · Authoring Tooling — Rev 7 (F-b PROBE RESULT — merge landed, delta-certified; build-stage unreachable behind F-a)

**Created:** 2026-07-09 · **Last-updated:** 2026-07-09 · **Status:** `ACTIVE`
(merge `a7f1cb4d` on main; F-b measured clean; one honest gap — build stage unverified
behind the foreign lint condition — surfaced for Master. Not `DONE` until operator DoD
renders + Master accepts the build-stage caveat.)

<!--
REVISION HISTORY (§5).
Rev 1–5 as prior. Rev 6 (merge-readiness + F-b protocol ruling request). Rev 7 (this)
— TRIGGER: Master ruled P-b; D1 ran the delta-measured merge + verify-full. Records the
F-b RESULT with its artifacts, and surfaces one thing verify-full could NOT prove.
-->

## §R. F-b PROBE RESULT — D1's merge introduced ZERO new red
**Merge:** `a7f1cb4d` on main, `--no-ff`, 7 files / 629 insertions (all D1's: skill,
export, lint-moments package). d1 was atop main (merge-base == `86ceb474`), clean `--no-ff`,
no rebase.

**The delta measurement (Master P-b protocol, full-log enumeration normalized by
file+rule+msg, line-numbers stripped):**
- pre-merge main red set: 78 distinct signatures / 130 error lines (artifact:
  `/tmp/premerge-main-redset.txt`).
- post-merge red set: 78 signatures / 130 error lines (artifact: `/tmp/postmerge-redset.txt`).
- **net-new red citing a D1 file: ZERO.** The only diff is a single npm-script ECHO line
  (`> ESLINT_STRICT=… eslint …`) counted 10× vs 9× between runs — not an error line, the
  known baseline echo-count wobble (Rev 5 §L instability). Error CONTENT byte-identical.
- **VERDICT: D1 certified clean-modulo-the-known-foreign-condition.** The delta is the
  correct reading; absolute `rc=2` would misread it (the delta is why P-b, not P-a).

## §R.2 THE FOREIGN RED — characterized (correcting Rev 4's file attribution)
The pre-existing red is **NOT** `packages/db` / `packages/episode-visuals` as Rev 4
recorded — it is **`packages/hud-sm-shorts/src/brand/*`** (`descriptor.ts`, `VideoShell.tsx`,
`BrandChrome.tsx`, `formatTokens.ts`) + `tests/brandDescriptorContract.test.ts`, same rule
family (`no-unsafe-*`, "type that cannot be resolved") under the bulk `eslint .` +
projectService condition. Rev 4's run and this run hit DIFFERENT file subsets — the
condition is **run/cache-dependent in WHICH files it cites**, stable in THAT it fires. Both
red-set artifacts are on record for chartering F-a against the proven (stable-in-kind,
variable-in-file) cause. **This is the F-b deliverable Master asked for.**

## §R.3 verify-full — zero variance, but the BUILD STAGE IS UNREACHABLE (honest gap)
`make verify-full` run twice: **rc=2 both, 130 error lines both — ZERO variance** (§10 bar).
No D1-file error in either run. BUT: verify-full fails at `[2/6] lint:ci` (the projectService
red), which **halts `verify` before the build stage runs.** So `make build` (`tsc -b` the
project graph) — the one thing verify-full tests that `verify` does not — **was NOT
exercised.**

**What this means, stated without overclaim:**
- D1 is certified to the bar P-b set (delta-clean, zero-variance up to the lint wall).
- The BUILD STAGE is **unverified, not failed** — it is unreachable until F-a unblocks the
  lint stage. I do NOT claim verify-full "passed"; it reached the same foreign wall twice.
- **Partial coverage of the build concern (independent evidence):** D1-B's export was proven
  not to break the content pipeline — `content:gen` regen byte-identical pre/post
  (commit `b9944666`), and `tsx` loads the exported schema green. That is direct evidence the
  export is build-safe for its consumer, though it is NOT the full `tsc -b` project build.

## §R.4 RULING SURFACE FOR MASTER
1. **Accept the merge on the P-b delta** (recommended — it IS the bar P-b set), with the
   build-stage caveat recorded: the full `tsc -b` build cannot be gate-verified until F-a
   lands. OR require the build stage proven first → blocks on F-a (P-a inversion, which P-b
   was chosen to avoid).
2. **F-a is now the true sprint-wide merge gate**, proven by two data points if D2-B's merge
   red-set matches (Master collecting both). D1's two red-set artifacts are the first.
3. **Housekeeping:** verify-full's `clean+install` left `M package-lock.json` in the main
   worktree — a build-artifact side effect, not a D1 change. Recommend the operator
   `git checkout -- package-lock.json` (or confirm it's an intended install refresh) before
   the next stream rebases onto post-D1 main, so it doesn't masquerade as drift.

## §N. WHAT REMAINS
1. **Operator DoD:** D1-A cold-authoring render + D1-B loop-use (unchanged; both tools
   usable-from-file today; issue #1 never blocked).
2. **Master:** accept/rule on §R.4; signal DOCS-SORT's docs-removal window + clear D2-B's
   rebase onto post-D1 main (a7f1cb4d) per the sequence; charter F-a (lint-infra) against the
   two red-set artifacts; §13 retro-fit on Rev1–4; the queued R1 seam-cleanup (the
   format-vocabulary triplication that the hud-brand red now sits IN — newly relevant).
3. **D1 self:** none. Engineering complete, merge landed + measured. Holding.
