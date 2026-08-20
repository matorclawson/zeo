---
sow: covers
project: ducktyper
n: 35
rev: 1
schema_rev: 17
seat: STREAM
created: 2026-08-20
updated: 2026-08-20
supersedes: 34
status: PROGRESS
lifecycle: HANDOVER
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-covers-variant-recency
branch: covers/variant-recency-guard
last_host: rodbot
last_head_work_repo: 5ba843def6e79c5e0a1916d57b8f16a0768f4641
requested_by: "covers-SOW-29's own next_three_acts: a real design call on
  item 1's own residual 901/907/925 characterVariant collapse, closed here
  as a hard selection-time exclusion rather than the fallback-vocabulary-
  expansion alternative that SOW's own restaufwand also named"
resolved_by: null
done_when: |
  A real, selection-time hard exclusion closes the exact reproduced
  901/907 act-teaching repeat (RULING-309 §3 item 1's own "zero repeats
  within 5 consecutive shipped covers" bar), fail-open per the same
  discipline filterToRelevant already uses, proven against the real
  7-episode batch with a clean-manifest before/after pair -- NOT fully
  met: the 901/907 repeat is fixed, but excluding it surfaces a NEW,
  honestly-disclosed 907/910 adjacency (also fail-open, also real,
  documented below rather than forced closed).
restaufwand: 1   # the fallback-pose-vocabulary expansion covers-SOW-29
  # already named as the real long-term fix is STILL open and is what
  # this filing's own after-evidence points back to -- a hard recency
  # exclusion can only ever move a collision to the next-tightest real
  # constraint when the underlying candidate pool per episode is this
  # narrow (1-2 candidates for 5 of 7 real episodes in this batch).
  # Everything else this filing was chartered to do (the exclusion
  # mechanism itself, fail-open discipline, regression tests, real
  # before/after evidence, full gate) is complete.
next_three_acts:
  - "Operator/Master ruling on covers-SOW-29's own still-open design
     call, now sharpened by real evidence: expand the fallback pose
     vocabulary beyond the current 4 profrod poses (act-teaching/
     act-presenting/act-reading/default), OR accept a hard recency
     exclusion's own structural ceiling (it can rearrange which episode
     collides with which, but cannot manufacture a candidate that does
     not exist) as the honest floor of a narrow-vocabulary fallback set"
  - "if fallback-vocabulary expansion is chartered: start from this
     filing's own real evidence (v3-report.json before/after, this SOW's
     own table) plus SOW-29's already-real 901/907/925 tag-convergence
     diagnosis (character-variant-tags.yaml's act-teaching tag set) --
     do not re-derive from scratch"
  - "separately: the recency guard's own 5-window is deliberately tied
     to findVariantRepeatWithinWindow's own default (RULING-309 §3 item
     1's literal bar) -- if that bar's own window size is ever revisited,
     VARIANT_RECENCY_WINDOW (relevance.ts) must move with it, not drift
     independently; the two are named together in relevance.ts's own
     header specifically to prevent that drift"
ledger:
  - claim: hard-variant-recency-exclusion-landed-fail-open
    state: SHIPPED
    commit: "5ba843de (packages/covers/src/coverFrame/gate/relevance.ts,
      index.ts, relevance.test.ts; packages/comic-episodes/scripts/
      render-cover-batch.mjs)"
    check: "Added `excludeRecentVariants` (relevance.ts), a new filter
      stage between filterToRelevant's own output and enumerateCandidates'
      own input: drops any relevant candidate whose characterId:variant
      shipped within the last VARIANT_RECENCY_WINDOW (named constant, =5,
      deliberately the SAME window findVariantRepeatWithinWindow's own
      default checks -- reused, not re-derived, per this dispatch's own
      instruction). Fail-open per the exact same discipline
      filterToRelevant's own header already documents ('never return an
      empty set'): if exclusion would leave nothing, returns the full
      input set unfiltered rather than erroring or inventing a candidate.
      Wired into render-cover-batch.mjs via a new recentCharacterVariants()
      helper that threads BOTH the committed cross-run manifest
      (manifestRecent) and this run's own in-run history (history) --
      the same two sources conditioningSet()/recentPhashes() already
      combine for the DPP's own 8-wide RECENT_WINDOW, confirmed correct
      by direct read before building on it (this dispatch's own
      instruction to re-verify rather than trust the claim)."
    gate: "packages/covers/src full suite: 396/396 green (up from
      covers-SOW-29's own 353 baseline via RULING-316's intervening
      assertCover work). Full monorepo `npm test`: every workspace
      passed, 0 npm errors. `dt hygiene-check`, `npm run typecheck`,
      `dt lint-ci`: clean across all workspaces. Real pre-push hook ran
      on `git push` (full lint-ci + typecheck + test across every
      workspace) and passed."
  - claim: 901-907-repeat-reproduced-then-fixed-real-clean-baseline
    state: CONFIRMED
    commit: N/A (behavioral evidence, real render runs)
    check: "First reproduction attempt was CONTAMINATED by my own prior
      test runs writing to the committed recent-covers-manifest.json
      (WRITE_MANIFEST defaults ON) -- caught via `git status` showing an
      unexpected diff on that file, reset with `git checkout --`, and
      EVERY subsequent comparison run used `--no-manifest-write` to stay
      honest. TRUE clean-baseline pre-fix run (`git stash` to real HEAD,
      blocking `tsx .../render-cover-batch.mjs --only=901,902,907,910,
      917,925,930 --pipeline=v3 --no-manifest-write`, real v3-report.json
      read directly): 901 -> act-teaching (pool=1, only candidate), 907
      -> act-teaching (pool=2, act-teaching+act-reading, the DPP still
      picked act-teaching), 925 -> act-teaching (pool=2) -- matches
      covers-SOW-29's own already-documented 901/907/925 evidence
      exactly. VARIANT REPEAT WITHIN 5-WINDOW fired, exit 1, as expected.
      TRUE clean-baseline post-fix run (`git stash pop`, same command,
      same --no-manifest-write): 901 -> act-teaching (pool=1, fail-open,
      unchanged -- no alternative ever existed), 907 -> act-reading
      (pool reported 1 post-exclusion; act-teaching correctly excluded,
      confirmed via a temporary debug trace added and removed before the
      final commit, showing relevant=[act-teaching,act-reading],
      recent-window contained act-teaching, usable=[act-reading] only).
      901/907 repeat: GONE."
    gate: "Two full 7-episode blocking renders (~10-12 min real wall-
      clock each), real v3-report.json read both times via python3/json,
      GRID.png viewed directly (both before and after), not just JSON."
  - claim: 907-910-new-adjacency-honestly-disclosed-fail-open-not-a-bug
    state: DISCLOSED
    commit: N/A (real finding against the real post-fix render, not
      forced closed)
    check: "The post-fix run's own real v3-report.json shows a NEW
      repeat: 907 -> act-reading, 910 -> act-reading, 1 cover apart
      (VARIANT REPEAT WITHIN 5-WINDOW fired again, exit 1). Traced via
      the same temporary debug trace: 910's own relevant pool from
      filterToRelevant is `[act-reading]` -- SIZE ONE, unrelated to
      anything 907 does -- both before AND after this fix (pool=1 in
      both the pre-fix and post-fix v3-report.json). Excluding it would
      empty 910's own pool entirely, so excludeRecentVariants' own
      fail-open branch is the CORRECT behavior here, not a bug: 910 has
      exactly one real content-relevant candidate and ships it
      regardless of recency. The actual mechanism: fixing 901/907 pushed
      907 from act-teaching to its OWN second-best real candidate
      (act-reading) -- which happens to be 910's ONLY real candidate,
      creating a new adjacency neither episode's own content can avoid
      without a wider fallback vocabulary. 925 similarly still ships
      act-teaching via fail-open (its own real pool is
      [act-teaching,act-reading], BOTH within its own 5-window by the
      time it runs -- confirmed via the same debug trace). This is
      exactly the structural ceiling covers-SOW-29's own restaufwand
      already named (a 4-pose fallback vocabulary is coarse enough that
      real episodes legitimately converge) -- a hard exclusion filter
      can rearrange WHICH collision surfaces but cannot manufacture a
      candidate that does not exist. Not forced closed: reported plainly
      per this dispatch's own explicit instruction."
    gate: "Same real before/after v3-report.json pair (relevantPoolSize
      and usedFallback fields read directly for all 7 episodes), a
      temporary console.log debug trace added to render-cover-batch.mjs
      for exactly two diagnostic runs and removed before the final
      commit (confirmed via `diff` against the committed version --
      zero trace remnants shipped)."
  - claim: 910-917-925-930-otherwise-correct-no-regression
    state: CONFIRMED
    commit: N/A (real render evidence)
    check: "Real post-fix v3-report.json for all 7 episodes: distinct,
      sane archetype/world combinations (silhouette/marble-atmosphere,
      text-hero/boomerang-field, face-hero/orbital-cluster, face-hero/
      marble-atmosphere, face-hero/drift-field), 7/7 meet WCAG AA, 0
      empty-pool skips, 1 rejection event (the same VARIANT REPEAT
      exit-code path, not a render failure). Viewed GRID.png directly at
      full resolution: no panel-clip, void-scene-hero, or chrome
      regressions visible across any of the 7 cells -- RULING-316's own
      already-landed assertCover-class defects do not reappear."
    gate: "Real GRID.png viewed directly (not just JSON), real
      v3-report.json read for all 7 episodes' full shipped record."
  - claim: real-regression-tests-added-both-branches-proven-not-tautological
    state: SHIPPED
    commit: "5ba843de (relevance.test.ts)"
    check: "5 new tests in a new `excludeRecentVariants (hard variant-
      recency guard)` describe block, reusing the SAME real 901/907 tag
      data the existing fallback-tier-band tests already pin (not
      invented synthetic data): (1) excludes a just-shipped variant when
      a real non-empty alternative exists -- 907's own real 2-candidate
      pool, act-teaching excluded, act-reading survives alone, asserting
      BOTH that the survivor is correct AND that the excluded variant is
      actually absent (proves rejection, not just that the function
      runs). (2) fails open when the excluded variant is the ONLY real
      candidate -- 901's own real 1-candidate pool, asserts the excluded
      variant is handed back anyway (proves admission via the same
      check, not merely early-return-on-any-input). (3) does not exclude
      a variant outside the window. (4) passes through unfiltered on an
      empty recent list. (5) honors a caller-supplied window size
      narrower than the default. First draft of test (5) had an
      inverted expectation (caught by running the suite, not assumed
      correct on read) -- fixed before commit."
    gate: "`npx vitest run packages/covers/src/coverFrame/gate/
      relevance.test.ts` -- 38/38 green including the 5 new tests. Full
      packages/covers/src suite -- 396/396 green."
---

# SOW — covers, Rev 35 (hard variant-recency exclusion: 901/907 fixed, new 907/910 adjacency honestly disclosed)

## The problem this dispatch was chartered to close

A fresh `make episode-cover-batch only=901,902,907,910,917,925,930
pipeline=v3` run on current main shipped `profrod:act-teaching` on BOTH
episode 901 and episode 907, only 2 covers apart — violating RULING-309
§3 item 1's own bar (zero characterVariant repeats within any 5
consecutive shipped covers). This was not a new bug: covers-SOW-29
already investigated and honestly disclosed it, tracing the root cause to
real content relevance (character-variant-tags.yaml's own `act-teaching`
tag set legitimately matches both episodes' real text on "coverage") —
not a defect in the relevance filter. The actual gap SOW-29 left open was
downstream: the DPP only soft-cost-penalizes variant recency as one term
in a feature-vector distance; it never HARD-EXCLUDES a variant that just
shipped. `findVariantRepeatWithinWindow` is a pure post-hoc detector with
zero power to reject a candidate or force a re-pick.

## The fix

Added `excludeRecentVariants` (`packages/covers/src/coverFrame/gate/
relevance.ts`), a new filter stage sitting between `filterToRelevant`'s
own output and `enumerateCandidates`'s own input in
`render-cover-batch.mjs`. It drops any relevant candidate whose
`characterId:variant` already shipped within the last
`VARIANT_RECENCY_WINDOW` (a named constant, = 5 — deliberately the SAME
window `findVariantRepeatWithinWindow` itself checks against, reused
rather than re-derived, per this dispatch's own instruction).

Fail-open, never a deadlock: if excluding every recently-shipped variant
would leave the pool empty, the function returns the full input set
unfiltered instead — the exact same discipline `filterToRelevant`'s own
header already documents ("never return an empty set... an empty pool
would force the caller to invent something"). This is not a new pattern
invented for this fix; it is that existing discipline applied one stage
later in the same pipeline.

`render-cover-batch.mjs` threads the recency window through a new
`recentCharacterVariants()` helper, combining BOTH the committed
cross-run manifest (`manifestRecent`) and this run's own in-run history
(`history`) — the same two sources `conditioningSet()`/`recentPhashes()`
already combine for the DPP's own 8-wide window, confirmed correct by
direct read before building on it.

## Real before/after evidence

The first reproduction attempt was contaminated by my own prior test
runs writing to the committed `recent-covers-manifest.json` (the script's
own `WRITE_MANIFEST` defaults on). Caught via `git status`, reset with
`git checkout --`, and every comparison run after that used
`--no-manifest-write` to stay honest. A `git stash`/`stash pop` round
trip produced a TRUE clean-baseline before/after pair against the exact
same real 7-episode batch:

| Episode | Pre-fix pool | Pre-fix ship | Post-fix pool | Post-fix ship |
|---|---|---|---|---|
| 901 | 1 | act-teaching | 1 | act-teaching (fail-open, unchanged) |
| 902 | 2 | act-puzzled | 2 | act-puzzled (unchanged) |
| 907 | 2 | **act-teaching** | 1 (post-exclusion) | **act-reading** |
| 910 | 1 | act-reading | 1 | act-reading (unchanged) |
| 917 | 3 | act-presenting | 1 (post-exclusion) | act-presenting (unchanged) |
| 925 | 2 | act-teaching | 2 (fail-open) | act-teaching (unchanged) |
| 930 | 1 | act-reading | 1 | act-reading (unchanged) |

**The chartered 901/907 repeat is gone.** But the real post-fix run
surfaces a NEW repeat: 907 and 910 now both ship `act-reading`, 1 cover
apart. Traced directly (temporary debug trace, added and removed before
the final commit): 910's own real relevant pool from `filterToRelevant`
is `[act-reading]` — size ONE, in both the pre-fix and post-fix reports,
completely unrelated to what 907 ships. Excluding it would empty 910's
own pool, so `excludeRecentVariants`'s fail-open branch is the CORRECT
behavior, not a bug. The real mechanism: closing the 901/907 collision
pushed 907 to its own second-best real candidate (act-reading) — which
happens to be 910's ONLY real candidate, creating a new adjacency neither
episode's content can avoid without a wider fallback vocabulary. 925
similarly still ships act-teaching via honest fail-open (both its real
candidates were shipped within its own 5-window by the time it runs).

**This is not a failure to force past.** It is exactly the structural
ceiling covers-SOW-29's own restaufwand already named: a hard exclusion
filter can rearrange which collision surfaces when the real
content-relevant candidate pool per episode is this narrow (1-2
candidates for 5 of 7 real episodes in this batch) — it cannot
manufacture a candidate that does not exist. The real long-term fix is
expanding the fallback pose vocabulary beyond the current 4 profrod poses
(act-teaching/act-presenting/act-reading/default), which SOW-29 already
named as a separate, real design call — not something to force in this
dispatch.

910/917/925/930 remain otherwise correct: real, distinct archetype/world
combinations, 7/7 meet WCAG AA, GRID.png viewed directly shows no
panel-clip/void-scene-hero/chrome regressions.

## Regression tests

Five new tests in `relevance.test.ts`, reusing the SAME real 901/907 tag
data the existing fallback-tier-band tests already pin: exclusion firing
with a real alternative present (907's pool), fail-open firing with no
alternative (901's pool), a variant outside the window surviving, an
empty recent-list passing through unfiltered, and a caller-supplied
narrower window. The first draft of the window-size test had an inverted
expectation, caught by actually running the suite rather than assumed
correct on read.

## Gate

`packages/covers/src` full suite: 396/396 green. Full monorepo `npm
test`: every workspace passed, 0 npm errors. `dt hygiene-check`, `npm run
typecheck`, `dt lint-ci`: clean. Real pre-push hook (full lint-ci +
typecheck + test across every workspace) ran on `git push` and passed.

## What's next

Branch pushed (`covers/variant-recency-guard`, RULING-007 clearance). Not
merged — Master's own act. The real open item: covers-SOW-29's own
fallback-pose-vocabulary design call, now sharpened with fresh evidence
that a hard recency exclusion alone cannot fully close a narrow-pool
collision problem — it can only move it.

— ducktyper covers stream (AGENT, RULING-206), 2026-08-20
