# SOW · D1 · Authoring Tooling — Rev 6 (MERGE-READINESS + F-b PROBE PROTOCOL — ruling requested)

**Created:** 2026-07-09 · **Last-updated:** 2026-07-09 · **Status:** `BLOCKED`
(blocked ONLY on a Master ruling: clear the mechanical merge + choose the F-b
certification-measurement protocol below. No engineering remains.)

<!--
REVISION HISTORY (§5).
Rev 1–4 as prior. Rev 5 (closing record: both charters complete, DoD proof, commit
stack, limitations). Rev 6 (this) — TRIGGER: Master is ready to make D1 the first
merge (the F-b probe). Rev 5 RECORDS completion but does not ASK for the merge or
specify how the F-b probe should be MEASURED — that is a decision surface, so it
belongs in a SOW, not chat. This SOW requests that ruling. No new failure; this is
a decision-request increment.
-->

## §M. WHAT IS BEING ASKED (one ruling, two parts)
Master to rule:
1. **Clear D1's mechanical merge** (rebase `feat/d1-authoring-tooling` → `--no-ff` into
   main-holding worktree). Ground-truth of the candidate is in Rev 5 §S + the read
   confirmed on 2026-07-09 (RUN-ID D1-readrev5-v1-4c72): 3 commits present, artifacts
   real, exported schema at `content-collections.ts:396-397`, tree clean.
2. **Choose the F-b certification-measurement protocol** (§P below) — because a bare
   "did verify-full go green" is the WRONG question for this merge and would misread the
   result.

## §P. THE F-b PROBE — measure the DELTA, not pass/fail (recommended protocol)
**Prediction from the bytes (high confidence):** certification WILL red on the pre-existing
projectService bulk-eslint condition. That condition is present on main @ `86ceb474` right
now (Rev 4 §F-b: bare `make verify` on main = `RC=2`, same signature). D1's diff cannot
add to it: the three commits are a docs `.md`, a 9-line schema export in
`content-collections.ts`, and a `.mjs` package with its own node-globals eslint glob —
none touches `packages/db` or `packages/episode-visuals`, where every projectService
`no-unsafe-*` error lives. So "did it go green" = NO, predictably, and that is NOT a D1
defect.

**The right question:** does the POST-merge red set equal the PRE-merge-main red set?
- **EQUAL** → D1 is certified clean-modulo-the-known-foreign-condition. The projectService
  red is confirmed as a whole-repo (F-a) blocker, NOT a per-merge defect, and F-a becomes
  the true gate for EVERY merge this sprint. D1 merges.
- **POST has any red D1 introduced** → that is D1's, and D1 fixes it before the merge
  completes. (Not expected, but this is the honest fail condition.)

**Recommended measurement (D1 will write the block on clearance):**
1. On main-holding worktree pre-merge: `make verify` → capture FULL log →
   enumerate every error signature + cited file (full-log enumeration, §6; NOT a
   marker-grep) → `/tmp/premerge-main-redset.txt`.
2. Rebase + `--no-ff` merge D1.
3. Post-merge: `make verify` → same full enumeration → `/tmp/postmerge-redset.txt`.
4. `diff` the two red sets. EQUAL (modulo the 8-line shift from D1's additions to
   line numbers, which the enumeration normalizes by file+rule not line) → certified.
   Any NET-NEW error citing a D1-touched file → D1's, fix first.
5. `verify-full` (full depth, twice, ZERO pin) remains the real merge bar per §10 —
   the delta-diff is the F-b probe measurement, not a replacement for verify-full.

## §P.2 ALTERNATIVE PROTOCOLS (if Master prefers)
- **P-a (strict):** require verify-full fully GREEN before merge → blocks D1 behind the
  F-a lint-infra fix landing first. Correct if the sprint wants zero-red main invariant,
  but it parks D1 (and the whole D1→D2-B sequence) behind F-a.
- **P-b (delta, recommended above):** merge on red-set-equality, F-a tracked separately.
  Unblocks the sequence now; accepts a known-foreign red on main until F-a lands.
- **P-c:** Master specifies a different bar.

## §C. CONSTRAINTS D1 SURFACES FOR THE RULING (bytes, not opinion)
- **tsx-mandatory runtime:** lint-moments runs under `tsx` (build-step-1: plain node +
  `--experimental-strip-types` both FAIL on `@sa/*` `.ts` exports). If any merge-gate or
  downstream consumer assumes a plain-node CLI, that assumption breaks. Surfaced now.
- **content-collections.ts type-unchecked by any committed gate** (Rev 5 §L.2): `typecheck`
  is `-ws`, no root tsconfig; a pre-existing `TS2769` proves the gap. `verify-full` will
  NOT catch type regressions in the file D1-B added exports to. Master's call whether that
  matters for the bar; D1 proved its own change foreign-clean via stash-compare.
- **eslint.config.mjs cosmetic** (Rev 5 §L.3): the lint-moments node-globals block landed
  between the render-cli comment and its object; parses + lints green; review nit.

## §NEXT
On Master's ruling: D1 writes + runs the chosen F-b measurement block, reports the red-set
diff, and — if EQUAL — the merge completes. On P-a: D1 holds behind F-a. Either way D1 does
NOT self-clear the merge; the ruling is Master's. Issue #1 remains unblocked throughout
(both tools are usable-from-file today; merge timing does not gate #1).
