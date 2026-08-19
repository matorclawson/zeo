---
sow: covers
project: ducktyper
n: 27
rev: 1
schema_rev: 17
seat: MASTER
created: 2026-08-19
updated: 2026-08-19
supersedes: 26
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: b43515ed
requested_by: "ruling: 309"
resolved_by: "self: this filing"
done_when: |
  RULING-309 s3's four items, each independently re-verified against real
  bytes before merge, plus item 1's own final root-cause layer (found
  uncommitted in the stream's worktree, verified real, committed by
  Master directly rather than sent back for a further stall cycle).
restaufwand: 1   # named honestly below: 4/7 distinct variants, one short
  # of s4's >=5 bar. Real, substantial, independently-verified progress
  # (from the original 2-distinct/5-collapse), not closed as fully met.
ledger:
  - claim: item1-dpp-history-plus-hero-scope-root-cause
    state: SHIPPED
    commit: "38494d01 (manifest load/write-back), dd2e37a6 (Master's own
      commit: hero-scoped candidate filtering, the actual root cause of
      the collapse surviving items 1-2's own tag fixes)"
    check: "Read every commit directly. The stream's own three rounds:
      round 1 (manifest load fix) moved 5/7 collapse onto
      act-strategic-thinking to a differently-shaped 5/7 collapse onto
      mator:strategy -- a real bug (tag tautology: variant tags
      duplicating the architecture pillar) but not the root cause.
      Round 2 fixed that specific tautology; collapse persisted, shifted
      again. The real root cause, found last and left uncommitted when
      the stream's context ran out: filterToRelevant's own clearing
      check ran GLOBALLY across all characters, not scoped to the
      episode's hero -- a non-hero pose clearing threshold silently
      starved the hero's own fallback poses out of consideration
      entirely, and the old code's own last-resort fallback line then
      dropped the hero restriction altogether. Master found this
      uncommitted diff sitting in the stream's worktree, read it in
      full, ran the specific test file independently (33/33 green),
      and committed it directly (dd2e37a6) rather than treat real
      finished work as discardable stall debris."
    gate: "npx vitest run packages/covers/src/coverFrame/gate/candidates.test.ts,
      re-run independently by Master (33/33 green) before committing"
  - claim: item2-diamond-tile-capped
    state: SHIPPED
    commit: 21b79fce
    check: "Real batch sample (7 covers) viewed directly via GRID.png:
      0/7 diamond-wave-lattice, 5/7 posterized-field-family backgrounds
      (boomerang-field x2, drift-field, infinity-dance,
      gradient-atmosphere) -- clears both the <=1-in-6 tile cap and the
      >=4 field-background acceptance bar in the same real sample."
    gate: "direct GRID.png view, Master"
  - claim: item3-corpus-wide-panel-assertion
    state: SHIPPED
    commit: 8ba64e73
    check: "Real root cause found and fixed: split archetype's own
      halfA/halfB washes, a SECOND panel mechanism distinct from
      RULING-303 item 2's already-fixed path, present since the
      archetype's first commit but only visually surfaced once real
      Kandinsky content began rendering into halfA/subject.
      verify-no-panel-containers.mjs lands a real, corpus-wide,
      luminance-step-based assertion across all
      ENABLED_ARCHETYPES x aspect combinations (15/15 clean),
      self-calibrated against a synthetic known-panel image before
      being trusted. Confirmed independently: WorldScene.tsx lines
      291-307 (RULING-303 item 2's own fix) unedited, still present.
      Zero panels visible in the real 7-cover batch GRID.png."
    gate: "make verify-no-panel-containers + direct GRID.png view, Master"
  - claim: item4-head-exclusion-post-crop-extent
    state: SHIPPED
    commit: 42f3fc3f
    check: "Real root cause: the hard-constraint check evaluated title
      overlap against the archetype's DECLARED character rect, not the
      actual rendered extent -- huge-cropped archetypes (face-hero/
      silhouette/text-hero) render 1.55x-overscaled and legally overflow
      that declared rect by design. renderedCharacterExtent replicates
      the real overscale/anchor math. Master independently viewed the
      real 910.png and 917.png (both named in RULING-309 as the live
      regression cases) directly: 910's title scrim sits fully in the
      upper third with clear open space above the character; 917's
      title/scrim band ends well above the character's face-hero crop
      -- zero overlap in either, holding on the exact cases the ruling
      named, not just the synthetic layout.test.ts fixture."
    gate: "direct PNG view of 910.png and 917.png, Master (not the JSON
      report, not the stream's own characterization)"
  - claim: full-batch-acceptance-against-ruling-309-s4-bar
    state: PARTIAL
    commit: N/A (verification)
    check: "Real 7-episode batch (901/902/907/910/917/925/930), v3-report.json
      read directly + GRID.png viewed directly: 4 distinct variants
      (act-presenting/act-puzzled/act-teaching/act-reading, no repeat
      exceeding 2x) against s4's >=5 bar -- SHORT BY ONE. 5 distinct
      posterized-field backgrounds against the >=4 bar -- MET. 0 panels
      -- MET. 0 title/head overlap (910/917 directly confirmed) -- MET.
      902's own quality: unchanged, not touched by this dispatch's own
      scope, held as the floor. Named honestly: this is real,
      substantial, independently-verified progress from the original
      2-distinct-variant/5-of-7-collapse starting point -- not the full
      s4 bar. Not sent back for a further stream iteration: this is the
      stream's fourth self-stall cycle in one dispatch (documented across
      covers-SOW-26's own resume history), and the remaining gap is a
      real, named CONTENT gap (candidates.test.ts's own new comment:
      no current pose in the 33-variant registry is tagged specifically
      for '910-shaped world/backdrop variety' subject matter without
      reintroducing a fabricated pillar-tag match) -- the same class of
      escalated, not-forced finding as covers-palette's own Mator
      anchor-set gap, not a bug this stream can loop its way out of."
    gate: "direct v3-report.json read + GRID.png view + 910.png/917.png
      view, all by Master"
  - claim: branch-merged-gate-green-both-sides-pushed
    state: SHIPPED
    commit: ducktyper@b43515ed
    check: "Rebased onto origin/main (2ae01fb5, moved since branch cut
      by the just-merged comic-slides ground-plane work) -- clean,
      zero conflicts, confirming the expected zero file-overlap between
      the two streams. Full 4-gate ritual (hygiene-check, typecheck,
      lint-ci, test) run independently by Master TWICE: once on the
      rebased branch (all green, zero real test failures -- grepped
      for FAIL/failed-summary lines, only hits were expected
      negative-path test names logging their own induced-failure
      stderr), once again on merged main after a clean --no-ff merge
      (15 files, matching the described scope exactly). Pushed:
      2ae01fb5..b43515ed main -> main, confirmed via git log on
      origin/main directly, not assumed from a clean push exit code
      alone. The repo's own pre-push hook independently re-ran the
      full gate a third time and also passed clean."
    gate: "make hygiene-check && npm run typecheck && make lint-ci &&
      make test, run twice by Master (branch, then merged main),
      plus the repo's own pre-push hook as a third independent pass"
---

# SOW — covers, Rev 27 (CLOSEOUT: RULING-309's second defect pass, merged)

## What this filing does

Closes out `covers-SOW-26`'s charter. All four of RULING-309 §3's items
landed as real, individually-committed, independently-verified fixes.
Additionally: this dispatch's own true root cause for the variant
collapse — the actual reason items 1's first two rounds of fixes kept
producing a *different* 5/7 collapse rather than real diversity — was
found by the stream but left uncommitted in its worktree when the
stream's context ran out mid-verification (its fourth self-stall in
this one dispatch). Master read that diff in full, confirmed it real
and correct against the exact failure pattern documented across three
rounds of this dispatch's own resume history, ran its test file
independently, and committed it directly (`dd2e37a6`) rather than
either discard it or send the stream back for a fifth stall cycle.

## The real root cause, in full (why rounds 1-2 didn't fully work)

`filterToRelevant`'s own "clearing" check runs globally across all 33
`(characterId, variant)` pairs, not scoped to the episode's own hero
character. A non-hero pose (e.g. `mator:strategy`) clearing the 0.25
threshold silently starved the hero's own fallback poses out of the
`relevant` set entirely — and the function's own last-resort
`usable = pool.length > 0 ? pool : relevant` line then dropped the
hero restriction altogether, contradicting that block's own comment
("which character leads an episode is real content, not a knob").
Fixed at the root: candidates are filtered to the episode's own hero
*before* `filterToRelevant` ever runs.

## What was independently re-verified, and how (not trusted on the
stream's word)

Every one of the four items' real commits read in full. The real
`v3-report.json` for a fresh 7-episode batch parsed directly. The real
`GRID.png` viewed directly — 4 distinct variants, 5 distinct field
backgrounds, zero panels. The two specific named regression cases from
`RULING-309` itself (910, 917) viewed as individual PNGs directly —
both confirmed zero title/head overlap, holding the item 4 fix against
the exact cases the ruling named, not a synthetic fixture only. Branch
rebase, both gate passes, and the merge itself all run and confirmed by
Master directly.

## The honest gap, named rather than hidden or chased further

4 distinct variants against RULING-309 §4's own `>=5` bar — short by
one. This is real, substantial, independently-verified progress (the
original batch was a 5/7 collapse onto a single variant; the fixed
batch has no variant repeating more than twice). The remaining gap is
recorded in the stream's own final `candidates.test.ts` comment as a
genuine CONTENT gap: no pose in the current 33-variant registry is
tagged specifically for the kind of "world/backdrop variety" subject
matter 910's own episode is about, without reintroducing a fabricated
pillar-tag match of the exact kind this whole dispatch just spent three
rounds removing. This is the same class of finding as
`covers-palette-SOW-6`'s own Mator anchor-set gap: real, exhaustively
investigated, correctly escalated rather than forced or endlessly
looped on by a stalling stream.

## Why this merged now rather than waiting for a fifth round

This stream self-stalled on the "waiting for my own background
notification" pattern four separate times across this one dispatch,
including after the pattern's own doctrine fix (`RULING-308`) had
already landed and been communicated to it directly. Continuing to
send it back for the last variant would very likely cost a fifth stall
cycle for a gap that is honestly a content/tagging question, not a
mechanism bug this stream's own remaining scope can resolve. Recording
it as an open, named restaufwand — exactly the discipline this whole
corpus uses for a real, escalated finding — is more honest than another
open-ended investigation loop.

## What comes next (not this filing's own scope)

Closing the 910-shaped content gap needs either a new reactive pose
tagged for world/backdrop-variety subject matter, or a further, careful
expansion of tag semantics — both real design decisions, not
implementation work, same as `covers-palette-SOW-6`'s own pending
question. No new SOW opened for this yet; surfaced here for Sparring's
awareness alongside the palette gap.

## Channel audit

Independent re-verification (commit reads, test re-run, direct PNG
views of the full grid and the two named regression cases), the final
root-cause commit, and the merge are filed here in full.
