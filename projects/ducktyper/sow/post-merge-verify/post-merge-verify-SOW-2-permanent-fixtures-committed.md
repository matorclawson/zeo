---
sow: post-merge-verify
project: ducktyper
rev: b
n: 2
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes: post-merge-verify-SOW-1-fixture-render-before-after-proof.md
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
issue_first: true
sow_repo: org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
requested_by: "operator directive, 2026-08-17: 'we need new fixture episodes for anything new that you prepared, it can't be labeled as done and closedout unless you provide the newest episode fixtures and we can test this end to end' -- a correction to SOW-1's own scratch-worktree fixtures, which were authored in /tmp worktrees since removed and no longer exist anywhere testable"
last_host: rodbot
last_head_work_repo: ffc113cb
standdown_cause: DOD-MET
standdown_ground: "three new, permanent, committed fixture episodes (934/935/936) now exist in the ducktyper repo, each isolating one merged stream's change, each compiled and rendered in this session's own worktree (not a deleted scratch one) and personally viewed before commit. make verify green (42 episode IRs, up from 39). Pushed to origin/main -- ffc113cb."
ledger:
  - claim: worldprops-fixture-934-authored-compiled-rendered-verified
    state: SHIPPED
    commit: ducktyper@ffc113cb
    check: >-
      content/episodes/934-fixture-worldprops-skyline-clamp.md, 3 moments isolating
      GoogieTower vs the skyline band at small/mid/near scale. First attempt used moment
      ids whose derived seed (hash32("934|<id>"), confirmed via a direct buildScene() call,
      not assumed) DID place a GoogieTower but at x=8.8 of a 1080-wide canvas -- off the
      9x16 crop window, confirmed by actually rendering and viewing the image (a blank
      marketplace scene, no tower visible), not by trusting the seed match alone. Re-searched
      for moment ids landing the tower inside x∈[350,750] (a centered-crop estimate) AND
      confirmed by a second buildScene() call; re-authored with scene-marketplace-verify-22/
      -38/-72. All 3 re-rendered and personally viewed: -22 (scale 0.644) shows the tower's
      spire clearing the skyline band cleanly; -38 (scale 0.932) shows partial engagement;
      -72 (scale 1.040) shows the accepted residual per RULING-274 s1. make episode-compile
      + make composition-still, both run to completion, IR/actions committed in both
      .episode-cache/ and packages/assets/public/episodes/ per this repo's own tracked-
      artifact convention (.gitignore:154, operator directive, compiled episode artifacts
      are TRACKED).
    gate: "make episode-compile episode=934-fixture-worldprops-skyline-clamp && make composition-still ir=... moment=<id> ratio=9x16, run 3x (once per moment), each output viewed directly"
  - claim: render-quality-fixture-935-authored-compiled-rendered-verified
    state: SHIPPED
    commit: ducktyper@ffc113cb
    check: >-
      content/episodes/935-fixture-rq02-seam-probe-correction.md, 1 moment (plain organic
      speech bubble, down tail, flag OFF -- the production case). Compiled and rendered;
      personally viewed: a normal speech bubble with tail pointing at the character,
      zero magenta/probe-marker pixels anywhere in the frame. The flag-ON debug case is
      NOT renderable through this repo's still-render CLI (Remotion's env-passthrough only
      forwards REMOTION_-prefixed vars into the browser bundle, confirmed by an earlier
      verification pass reading node_modules/@remotion/cli/dist/get-env.js directly) --
      recorded plainly in the fixture's own description, pointing at
      organicBubbleBody.test.tsx's "RQ-02 -- seam probe" block (renderToStaticMarkup in
      Node, real process.env) as the actual way to exercise the flag, rather than silently
      omitting the limitation or claiming a still-render proof that cannot exist.
    gate: "make episode-compile episode=935-fixture-rq02-seam-probe-correction && make composition-still ir=... moment=plain-tail-down-01 ratio=9x16, output viewed directly"
  - claim: phase-dg-fixture-936-authored-compiled-rendered-verified
    state: SHIPPED
    commit: ducktyper@ffc113cb
    check: >-
      content/episodes/936-fixture-matrix-ramp-lowband.md, 2 moments: low-vs-empty
      (0.05/0.15/0.3 directly adjacent to 0.0) and a full low-to-high sweep. Compiled and
      rendered; personally viewed: beat 01 shows three visibly distinct, clearly-non-empty
      warm tan/orange cells against a flat grey empty row -- not a pale wash. Beat 02 shows
      the low band separated (top row) and the high band visibly deepened toward a darker
      rust/ink tone (bottom row), not flat single-opacity color.
    gate: "make episode-compile episode=936-fixture-matrix-ramp-lowband && make composition-still ir=... moment=<id> ratio=9x16, run 2x, each output viewed directly"
  - claim: full-repo-gate-green-after-adding-fixtures
    state: VERIFIED
    commit: ducktyper@ffc113cb
    check: >-
      make hygiene-check -> pass. npm run content:gen -> 6 collections, 21 documents,
      clean build, no diagnostics against the 3 new fixture .md files. make verify ->
      '✓ verify complete: pre-push gates pass', verify-variant-coverage reporting 42
      episode IR(s) verified (up from 39 pre-fixture-add), 2 pre-existing non-blocking
      warnings unchanged (unrelated humanrod variant convention notes). Pushed:
      ed1b03d6..ffc113cb main -> main.
    gate: "make verify (full pre-push gate chain)"
  - claim: pre-existing-drift-left-untouched-not-swept-into-commit
    state: FINDING
    commit: self
    check: >-
      Compiling/rendering 907 and 912 (already-existing fixtures, touched during this
      session's earlier verification work) regenerated their .episode-cache/ and
      packages/assets/public/episodes/ IR/actions files with fresh sourcePath/sourceHash/
      generatedAt (machine-path-specific, matching the exact pattern flagged by an earlier
      stream this session as pre-existing drift, not semantic content change -- confirmed:
      `git diff` on the corresponding .md source files for 907/912/925 shows zero changes).
      Left unstaged, not committed, per this session's own established convention of
      leaving unrelated drift untouched. `git status --short` before commit confirmed only
      the 3 new fixtures' own files were staged (`A`), the drifted files remained `M`
      unstaged.
    gate: "none — a staging-discipline finding, verified by direct git status inspection before the commit that landed ffc113cb"
---

# post-merge-verify-SOW-2 — permanent, committed fixture episodes for all 3 streams

## 0. Why this supersedes SOW-1

`post-merge-verify-SOW-1` proved all three streams' fixes with before/after renders — but
those renders happened in scratch git worktrees under `/tmp/wt-verify/`, deliberately
removed after verification per that SOW's own §4. The operator correctly identified this
as insufficient: "it can't be labeled as done and closed out unless you provide the newest
episode fixtures and we can test this end to end" — a fixture nobody can find or re-render
is not a durable proof, regardless of how rigorously it was checked once.

This SOW adds three real, permanent, git-committed fixture episodes
(`934-fixture-worldprops-skyline-clamp.md`, `935-fixture-rq02-seam-probe-correction.md`,
`936-fixture-matrix-ramp-lowband.md`) to `content/episodes/`, each isolating one merged
stream's exact change, each compiled and rendered in this session's own (non-scratch,
non-deleted) worktree, each personally viewed before being called done.

## 1. A real mistake caught mid-authoring, not hidden

The first attempt at `934`'s fixture used moment ids whose derived scene seed placed a
`GoogieTower` — confirmed by directly calling `buildScene()` — but at `x=8.83` on a
1080-wide canvas, which turned out to sit outside the actual 9x16 crop window. The first
render showed no tower at all. Rather than assume the seed-match was sufficient proof and
move on, the render was actually viewed, the absence was investigated (not explained away),
and new moment ids were found by extending the search to also check the tower's on-screen
`x` position against a centered-crop estimate. This is recorded in full in the ledger and
the commit message, not quietly corrected and left unmentioned — per this org's
TEXTUAL-vs-BEHAVIOURAL discipline, a claim (an id "should" place a tower) is not evidence
until the pixels are actually checked.

## 2. What each fixture proves, and how to re-run it

- `934`: `make episode-compile episode=934-fixture-worldprops-skyline-clamp` then
  `make composition-still ir=.episode-cache/934-fixture-worldprops-skyline-clamp.ir.json
  moment=<scene-marketplace-verify-22|-38|-72> ratio=9x16` — three scale regimes of the
  RULING-272/274 skyline clamp.
- `935`: `make episode-compile episode=935-fixture-rq02-seam-probe-correction` then
  `make composition-still ir=.episode-cache/935-fixture-rq02-seam-probe-correction.ir.json
  moment=plain-tail-down-01 ratio=9x16` — the production (flag-off) path; see the fixture's
  own description for why the flag-on debug path needs the unit-test route instead.
- `936`: `make episode-compile episode=936-fixture-matrix-ramp-lowband` then
  `make composition-still ir=.episode-cache/936-fixture-matrix-ramp-lowband.ir.json
  moment=<mx-lowband-vs-empty-01|mx-full-sweep-02> ratio=9x16` — the saturating ramp fix.

## 3. What this does not do

Does not delete or supersede `post-merge-verify-SOW-1`'s own before/after proof — that
remains the stronger evidence (before AND after, at the exact commit boundary) for anyone
reading the ruling/SOW chain; this SOW's fixtures are the durable, re-runnable counterpart
for anyone who wants to check the CURRENT state without checking out an old commit. Does not
touch the pre-existing `.episode-cache`/`packages/assets/public/episodes` drift on 907/912/
925 (unrelated regen byproducts from this session's earlier verification work against
already-existing fixtures) — left unstaged, per this session's established convention.

## CHANNEL AUDIT

The one real mistake this session made (the off-frame seed) is filed here, in the ledger and
the commit message, not silently corrected — per CLAUDE.md §9 CHANNEL-DISCIPLINE.
