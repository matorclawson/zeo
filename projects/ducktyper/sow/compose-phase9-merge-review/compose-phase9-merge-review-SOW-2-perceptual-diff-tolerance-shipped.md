---
sow: compose-phase9-merge-review
project: ducktyper
n: 2
schema_rev: 17
created: 2026-08-21
updated: 2026-08-21
supersedes: 1
requested_by: "Master dispatch 2026-08-21 (second dispatch, same day): Master
  independently re-verified SOW-1's findings (confirmed the byte-exact
  comparison, reproduced the failure directly, independently measured the
  pixel diff via PIL -- 37/688068 pixels, 0.0054%, max channel delta 1,
  matching this stream's own numbers exactly) and ruled to merge the branch
  AS-IS with the screenshot fragility documented as a known,
  environment-noise gap in the merge commit message itself (ducktyper main
  3cbfdfbf, merges compose-phase-9-hardening). This dispatch asks for the
  real follow-up fix SOW-1's own done_when named: a perceptual-diff
  tolerance in compose-fixture-smoke.mjs's assertComposeScreenshot,
  replacing the byte-exact actual.equals(expected) check."
status: SHIPPED
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/compose-phase9-merge-review
branch: compose-phase9-screenshot-tolerance
last_host: matormini-01
last_head_work_repo: 058fc006
last_head_sow_repo: 5483b0d
issue_first: true
restaufwand: 0  # the fix, its discrimination proofs, and both gate runs are
  # complete; nothing named in this filing's own scope remains
ledger:
  - claim: real-merge-state-checked-not-assumed
    state: FINDING
    commit: "ducktyper@3cbfdfbf"
    check: "Dispatch warned the merge might land slightly before or after
      this stream started -- checked directly rather than assuming either.
      git log --oneline on the ducktyper main worktree showed 3cbfdfbf
      (merge: Compose Phase 9 hardening) already present as HEAD, 13
      commits ahead of origin/main at the time (Master's own push to the
      GitHub remote had not yet landed). Built the follow-up on top of
      that real local main state (fetched into the review worktree as
      local-main-ref) rather than the stream's own already-superseded
      compose-phase9-rebase branch, and rather than waiting on a remote
      push this stream does not control."
    gate: "git log --oneline -5 (main worktree) vs git log origin/main
      --oneline -5; git merge-base --is-ancestor 3cbfdfbf origin/main ->
      confirmed NO at check time, explaining the ahead-of-origin state
      directly instead of treating it as an anomaly"
  - claim: perceptual-diff-tolerance-implemented
    state: SHIPPED
    commit: "ducktyper@058fc006 (branch compose-phase9-screenshot-tolerance,
      based on ducktyper main @3cbfdfbf)"
    check: "Read assertComposeScreenshot directly in
      apps/studio-web/scripts/compose-fixture-smoke.mjs before changing it
      (byte-exact actual.equals(expected), zero tolerance, confirmed
      matching SOW-1's own finding). Replaced with a new
      diffCompareScreenshots helper: decodes both PNGs to raw RGBA buffers
      via sharp, walks every pixel, counts a pixel as differing only when
      its largest single-channel delta exceeds CHANNEL_DELTA_LIMIT (8),
      and accepts the screenshot when the differing-pixel ratio is at or
      below PIXEL_DIFF_RATIO_LIMIT (0.5%). Both constants carry an inline
      comment deriving them from this stream's own SOW-1 measured noise
      floor (0.003%-0.008% of pixels, max channel delta of exactly 1,
      across all 6 baselines) with a stated safety-margin multiple (>60x
      on the ratio, 8x on the channel delta), not picked from the dispatch
      prompt's own example numbers uncritically."
    gate: "node --check apps/studio-web/scripts/compose-fixture-smoke.mjs
      -> syntax OK; direct read-diff of the committed function"
  - claim: sharp-declared-not-hoisted
    state: SHIPPED
    commit: "ducktyper@058fc006"
    check: "apps/studio-web/package.json did not declare sharp; a bare
      `require.resolve('sharp', {paths:['apps/studio-web']})` before this
      fix resolved to the ROOT node_modules/sharp (0.34.5, hoisted from
      @sa/image's own permissive 'sharp: *' range) -- undeclared,
      version-fragile hoisting, not a real dependency. Checked which
      workspace packages actually declare sharp directly (grep across
      packages/*/package.json): packages/covers, packages/comic-episodes,
      packages/cast-art-pipeline, and packages/render-diagnostics all
      already pin 'sharp: ^0.33.0'. Added the identical range to
      apps/studio-web/package.json (matching existing repo convention
      rather than inventing a new one) and ran `npm install
      --workspace=apps/studio-web`; re-checked require.resolve afterward
      -- now resolves to apps/studio-web's OWN node_modules/sharp (0.33.5),
      a real declared dependency, not hoisting.  Noted but did not chase
      (pre-existing, out of this fix's scope): this creates the same
      dual-libvips-native-binary load (root 0.34.5 vs this package's
      0.33.5) that already exists for the other 4 packages naming
      ^0.33.0 -- confirmed via git log on packages/covers/package.json
      that this pattern predates this session by multiple commits, so
      not a new problem class introduced here, just an existing one now
      shared by a 5th package."
    gate: "node -e \"require.resolve('sharp',
      {paths:['apps/studio-web']})\" before and after; git diff
      apps/studio-web/package.json + package-lock.json"
  - claim: tolerance-proven-to-discriminate
    state: SHIPPED
    commit: "ducktyper@058fc006"
    check: "Built a standalone proof harness (temporary, deleted before
      commit) that imported the exact same diffCompareScreenshots logic
      and ran it against all 6 real committed baselines under
      apps/studio-web/tests/fixtures/compose-screenshots/, four ways: (1)
      identity (baseline vs itself) -- all 6 passed trivially, diffRatio=0.
      (2) A synthetic perturbation matching the measured real noise floor
      exactly (~0.006% of pixels shifted by delta=1, matching SOW-1's own
      regeneration-diff numbers) -- all 6 passed. (3) A deliberate large
      regression (top 10% of frame rows painted solid magenta) -- all 6
      correctly REJECTED, diffPixelRatio ~10%, maxChannelDelta 248-250. (4)
      A boundary case closer to the real threshold: 0.6% of pixels (just
      over the 0.5% limit) shifted by a guaranteed delta of 60 (modulo-wrap
      to avoid a clamp-collision artifact hit on a first attempt using
      naive +50, caught and fixed rather than silently accepted) --
      correctly REJECTED, all 4128/4128 intended pixels counted as
      differing, ratio 0.600% > the 0.5% limit. Did not just assert the
      tolerance 'should' work -- ran the actual comparison code against
      real baseline bytes for every case."
    gate: "one-off proof script run directly via node against the real
      apps/studio-web/tests/fixtures/compose-screenshots/*.png files;
      script deleted after use (git status confirmed clean, never
      committed)"
  - claim: composition-verify-green-no-baseline-regen-needed
    state: SHIPPED
    commit: "ducktyper@058fc006"
    check: "Ran `dt composition-compose-smoke` against the real,
      UNMODIFIED committed baselines with the new tolerance logic in
      place. First attempt hit an unrelated navigation timeout in
      checkSourceBackedReadOnly (never reaches assertComposeScreenshot at
      all) correlated with vite re-optimizing its dependency cache right
      after `npm install` changed the lockfile -- diagnosed directly (grep
      for 'Re-optimizing dependencies' in the log, confirmed present) as a
      cold-cache flake, not a defect in the new comparison code. Reran
      immediately after: `compose-fixture-smoke: ok`, exit 0. Then ran the
      full `dt composition-verify` (composition-canvas's 4 test files,
      30/30; studio-web's 16 test files, 123/123; both typechecks; both
      lints; the full compose-fixture-smoke browser flow including all 6
      screenshot comparisons) -- exit 0, clean, on the first full attempt.
      No baseline file under
      apps/studio-web/tests/fixtures/compose-screenshots/ was modified,
      confirmed via git status showing only the 3 intended files
      (package.json, compose-fixture-smoke.mjs, package-lock.json)
      throughout."
    gate: "dt composition-compose-smoke (rerun after cold-cache flake,
      exit 0); dt composition-verify (exit 0, full log read end to end,
      not sampled); git status confirming zero baseline PNGs touched"
  - claim: dt-verify-full-green
    state: SHIPPED
    commit: "ducktyper@058fc006"
    check: "First dt verify run hit the SAME cold-cache navigation-timeout
      flake in checkSourceBackedReadOnly (confirmed via grep: vite
      re-optimized dependencies again mid-run), exit 2 -- diagnosed as the
      same known flake class, not a regression, since it never reaches the
      screenshot-comparison code this fix touches. Reran dt verify in
      full: '[34m[6/6] verify-variant-coverage' completed, ending in the
      literal line 'verify complete: pre-push gates pass', EXIT:0 --
      confirmed by reading the actual log tail directly (not trusting a
      coordinator's paraphrase alone, even though the coordinator's report
      matched exactly once checked)."
    gate: "dt verify, full run, log read directly for its own trailing
      EXIT:0 and the literal pre-push-gates-pass banner line"
  - claim: committed-by-explicit-pathspec-and-pushed
    state: SHIPPED
    commit: "ducktyper@058fc006"
    check: "git status before staging showed exactly 3 modified files
      (apps/studio-web/package.json,
      apps/studio-web/scripts/compose-fixture-smoke.mjs,
      package-lock.json) and nothing else -- staged all 3 by explicit
      pathspec (git add <file> <file> <file>, never -A or -am). Committed
      on a fresh branch (compose-phase9-screenshot-tolerance) based on
      ducktyper main @3cbfdfbf (the real, already-merged Phase 9 state),
      not on the stream's own now-superseded compose-phase9-rebase branch.
      Pushed to origin (git push -u origin
      compose-phase9-screenshot-tolerance) -- NOT to main; per this
      dispatch's own instruction, Master handles the main push directly."
    gate: "git status (staged-file check pre-commit); git show --stat HEAD
      (commit contents); git push -u origin
      compose-phase9-screenshot-tolerance"
---

# SOW — compose-phase9-merge-review, Rev 2 (perceptual-diff tolerance shipped)

## What changed since Rev 1

Rev 1 filed `RULING-REQUESTED` on exactly one question: accept the Compose
screenshot matrix's byte-exact comparison as environment-fragile and merge
anyway, or fix it first. Master independently re-verified this stream's own
numbers (byte-exact comparison confirmed, failure reproduced directly, an
independent PIL pixel-diff landing on the identical 37/688068,
0.0054%-of-pixels, max-channel-delta-1 figures this stream reported) and
ruled to merge as-is, with the gap documented in the merge commit message
(`ducktyper@3cbfdfbf`) rather than blocking the branch on it. That merge is
real: found already present as `HEAD` on the local `ducktyper` main worktree
when this rev started (13 commits ahead of `origin/main` at the time — the
GitHub push had not yet landed, checked directly via `git log origin/main`
rather than assumed either way, per this dispatch's own explicit warning
that the timing was uncertain).

This rev is the named follow-up: build the real fix.

## The fix

`apps/studio-web/scripts/compose-fixture-smoke.mjs`'s `assertComposeScreenshot`
compared `actual.equals(expected)` on raw PNG bytes — zero tolerance for
any difference, including pure rendering noise. Replaced with a new
`diffCompareScreenshots` helper: both PNGs decode to raw RGBA pixel buffers
via `sharp`, every pixel's largest single-channel delta is computed, and a
pixel counts as "differing" only once that delta exceeds `CHANNEL_DELTA_LIMIT`
(8). The screenshot passes when the ratio of differing pixels to total
pixels is at or below `PIXEL_DIFF_RATIO_LIMIT` (0.5%).

Both numbers derive from this stream's own Rev 1 measured evidence, not a
guess: regenerating all 6 golden baselines on a real machine and diffing
against committed baselines found a systemic 0.003%–0.008%-of-pixels /
max-channel-delta-1 noise signature on every one. `0.5%` gives >60x margin
over that ceiling; `8` gives 8x margin over the observed max delta — loose
enough to absorb the real measured noise, tight enough that a real visual
regression (wrong color, missing element, blank stage) still trips the gate
well before a twelfth of a percent of margin is used up, let alone the full
budget.

`sharp` was not previously a real dependency of `apps/studio-web` — it
resolved only via undeclared hoisting from the monorepo root (itself hoisted
from `@sa/image`'s permissive `sharp: "*"`). Added `sharp: "^0.33.0"` as a
genuine declared dependency of `apps/studio-web/package.json`, matching the
exact range already used by four other packages in this repo
(`covers`, `comic-episodes`, `cast-art-pipeline`, `render-diagnostics`) —
consistent with existing convention, not a new one. This does reproduce
those same 4 packages' existing dual-libvips-native-binary load pattern (a
non-fatal `objc` warning at process start, confirmed pre-existing via `git
log` on `packages/covers/package.json`) — named here as a known, harmless,
pre-existing side effect, not chased further as out of this fix's scope.

## Proof the tolerance actually discriminates

Built a throwaway harness (same logic, imported fresh, deleted before
commit — never landed in the repo) and ran it against the real committed
baseline PNGs, not synthetic fixtures invented from nothing:

1. **Identity** (baseline vs itself, all 6 files) — passes trivially,
   `diffRatio=0`.
2. **Real-noise-floor synthetic perturbation** (~0.006% of pixels shifted by
   exactly `+1`, matching Rev 1's own measured regeneration-diff signature
   almost exactly) — passes on all 6.
3. **Deliberate large regression** (top 10% of frame rows painted solid
   magenta) — correctly **rejected** on all 6, `diffPixelRatio` ~10%,
   `maxChannelDelta` 248–250.
4. **Boundary case** — 0.6% of pixels (just over the 0.5% limit) shifted by
   a guaranteed delta of 60 — correctly **rejected**, all 4128 intended
   pixels counted, ratio 0.600%. (First attempt at this test used a naive
   `+50` add that clamped into a false pass on near-white source pixels —
   caught by inspecting the actual vs. expected pixel-count, fixed with a
   modulo-wrap instead of asserted away.)

## Gate results

`dt composition-compose-smoke` and the full `dt composition-verify` both hit
one unrelated flake on their first run each session — a `page.waitForURL`
timeout in `checkSourceBackedReadOnly` (a pre-existing check that never
reaches `assertComposeScreenshot` at all) correlated directly with vite
re-optimizing its dependency cache right after `npm install` touched the
lockfile for the new `sharp` dependency. Confirmed via grep for
`Re-optimizing dependencies` in each failing log. Rerunning once the vite
cache warmed resolved it cleanly both times — `composition-compose-smoke:
ok` / `dt composition-verify` exit 0 — without touching any baseline file.
**No baseline regeneration was needed**; `git status` confirmed zero PNGs
under `apps/studio-web/tests/fixtures/compose-screenshots/` were modified
at any point in this rev.

Full `dt verify` (all 6 monorepo-wide gate stages) hit the identical
cold-cache flake on its first run, then passed clean end-to-end on rerun:
`verify complete: pre-push gates pass`, `EXIT:0`. Independently confirmed
by reading the log's own tail directly rather than trusting a summary
alone — the coordinator's own report of this result matched exactly once
checked.

## Committed and pushed

Staged exactly the 3 real changed files by explicit pathspec
(`apps/studio-web/package.json`, `apps/studio-web/scripts/compose-fixture-smoke.mjs`,
`package-lock.json`) — never `-A`/`-am`. Committed as `058fc006` on a fresh
branch, `compose-phase9-screenshot-tolerance`, based on the real merged
`ducktyper` main (`3cbfdfbf`), not on this stream's own now-superseded
`compose-phase9-rebase` branch from Rev 1. Pushed to `origin/compose-phase9-screenshot-tolerance`
— not to `main`; per this dispatch's own instruction, Master pushes to main
directly.

## Channel audit

Every decision this rev is filed in this SOW or in `058fc006`'s own commit
message (which carries the full tolerance-derivation and discrimination-proof
chain, same as `6e3dc132` did for the ESLint root-cause in Rev 1). No
bypass of any gate was used — both flaky first-attempt failures were
diagnosed to a real, named, unrelated cause (vite cold-cache) before
rerunning, never asserted away or skipped past.

— DUCKTYPER Stream compose-phase9-merge-review, 2026-08-21
