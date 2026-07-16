# SOW · D1 · Authoring Tooling — Rev 8 (CORRECTION-POINTER — characterization fix for F-a; substance unchanged)

**Created:** 2026-07-09 · **Last-updated:** 2026-07-09 · **Status:** `DONE`
(engineering complete, merge `a7f1cb4d` accepted by Master on the P-b delta. This rev
corrects only the CHARACTERIZATION the durable record carries — F-a is chartered off it —
and supersedes nothing substantive in Rev 7. Append-don't-revert: Rev 7's flawed [4]
citation stays, superseded by this.)

<!--
REVISION HISTORY (§5).
Rev 1–6 as prior. Rev 7 (F-b probe RESULT: merge landed, delta-certified, build-stage
unreachable behind F-a). Rev 8 (this) — TRIGGER: Master accepted the merge and requested
a one-scope correction-pointer so the record F-a is chartered from is byte-accurate. NOT a
new result; a correction of what Rev 7's record SAYS. Verified against the two red-set
artifacts the operator surfaced (premerge-main-redset.txt / postmerge-redset.txt).
-->

## §8.1 CORRECTIONS TO THE DURABLE RECORD (the only content of this rev)

**(a) Foreign-red file attribution — CORRECTED.**
Rev 4 recorded the projectService bulk-eslint red as citing `packages/db` +
`packages/episode-visuals`. The red-set artifacts show it is actually
**`packages/hud-sm-shorts/src/brand/*`** (`descriptor.ts`, `VideoShell.tsx`,
`BrandChrome.tsx`, `formatTokens.ts`) + `tests/brandDescriptorContract.test.ts`. Same rule
family. Rev 4's `db`/`episode-visuals` and this run's `hud-brand` are DIFFERENT file
subsets of the SAME condition → the bulk `eslint .` + projectService run is
**run/cache-dependent in WHICH files it cites, stable in THAT it fires.** That reframes F-a
from "fix these files' types" to "fix projectService/tsconfig `include` coverage so the
bulk run resolves every file to a program deterministically" — an infra fix, not per-file.
**Coordination note (Master-folded):** `hud-sm-shorts/src/brand/*` is SEAM-2's conversion
territory + the queued-R1 format-vocabulary-triplication region. F-a and SEAM-2 touch the
same code; whichever touches those files must know the other is there.

**(b) F-a BASELINE — the 66-signature histogram (data point 1).**
Real `@typescript-eslint` error set, byte-identical pre/post merge, counts included:
- `no-unsafe-member-access` × 40
- `no-unsafe-argument` × 9
- `no-unsafe-assignment` × 7
- `no-unsafe-call` × 5
- `no-unsafe-return` × 4
- `no-unnecessary-type-assertion` × 1
= **66 real error signatures**, all in the hud-brand files above. This is F-a's first data
point; D2-B's merge red-set is the second (same rule family + stable-fires on a different
subset → confirms the bulk-run mechanism, per Master's ruling).

**(c) The [4]-filter-bug — caught and corrected (banked lesson).**
Rev 7's F-b measurement block [4] reported "IDENTICAL: real error set unchanged, 0 vs 0" —
a FALSE GREEN: its `  error  ` spacing filter matched NOTHING, so it compared two empty
sets. Caught because 0-vs-0 did not reconcile with the 66 rule-hits in the adjacent section
(two instruments disagreed → the reassuring one was suspect → re-derived). The CORRECT
proof matches the rule token (`@typescript-eslint/`), strips the count prefix, and diffs the
signature sets: **66 pre, 66 post, identical incl. counts; the only line-level diff is a
non-error npm-script echo (9↔10 wobble).** The F-b verdict (D1 introduced zero real red) is
UNCHANGED — only the evidence backing it is now correct. Rev 7's [4] citation is
superseded, not deleted.

## §8.2 EVERYTHING ELSE IN Rev 7 STANDS
Merge `a7f1cb4d` accepted (P-b delta). Build stage `tsc -b` unverified-not-failed behind
the F-a lint wall (partial coverage: `content:gen` byte-identical + tsx-loads-green).
package-lock.json reverted; main clean for D2-B's rebase. Operator DoD (D1-A cold-authoring
render, D1-B loop-use) and issue #1 unchanged and unblocked.

## §8.3 D1 STATUS: DONE.
Engineering complete, merge landed + honestly measured + record corrected to the bytes.
No further D1 blocks. Handoff clean for F-a (baseline above), D2-B (the second data point),
and SEAM-2 (the collision note).
