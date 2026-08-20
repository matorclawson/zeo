---
sow: covers
project: ducktyper
n: 36
rev: 1
schema_rev: 17
seat: MASTER
created: 2026-08-20
updated: 2026-08-20
supersedes: 35
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: rodbot
last_head_work_repo: 6f670cb0
requested_by: "operator, live in-session 2026-08-20: 'fix the error with
  pose repetition that you just discovered'"
resolved_by: null
done_when: "N/A -- terminal state, this filing IS the done record"
next_three_acts:
  - "Operator/Master ruling on the fallback-pose-vocabulary expansion --
     covers-SOW-29's own design call, now sharpened twice over (once by
     SOW-29's own original 901/907/925 finding, again by this filing's
     own real 907/910 adjacency evidence). A hard recency exclusion has
     now demonstrably reached its own structural ceiling: it can move a
     collision, not remove one, when an episode's real content-relevant
     pool is 1-2 candidates deep."
  - "RULING-316 §5 (the full preference-GP selection algorithm) and §6
     (composeWorld/scene-hero) remain the largest unaddressed pieces of
     that ruling -- both still explicitly held back pending a fresh
     dispatch decision, unaffected by this filing"
  - "Quackster's F1 collision (covers-palette-SOW-7/8) remains open,
     unrelated to this filing, needs its own charter"
restaufwand: 1   # the fallback-pose-vocabulary design call, real,
  # sharpened, not this filing's own scope to resolve
ledger:
  - claim: variant-recency-fix-independently-reproduced-by-master
    state: SHIPPED
    commit: ducktyper@6f670cb0
    check: "BEHAVIORAL, not presence: Master personally ran a FRESH,
      independent 7-episode render (901/902/907/910/917/925/930,
      --no-manifest-write, real SA_MEDIA_ROOT output) on the rebased
      branch BEFORE merging -- not reused from covers-SOW-35's own
      before/after table. Real console output matched the SOW's own
      claims exactly: 901 unchanged (act-teaching, fail-open, no
      alternative ever existed), 907 fixed (act-reading, no longer
      repeating 901), and the new, honestly-disclosed 907/910
      act-reading adjacency present exactly as described ('VARIANT
      REPEAT WITHIN 5-WINDOW... episode 907... episode 910... 1
      cover(s) apart'). Viewed GRID.png directly: 901 and 907 now read
      as genuinely distinct poses/scenes (chalkboard-teaching vs.
      armchair-reading); 907/910 share a reading pose but differ enough
      in archetype/scale/composition not to visually duplicate the way
      901/907 did before the fix."
    gate: "fresh render via
      packages/comic-episodes/scripts/render-cover-batch.mjs
      --only=901,902,907,910,917,925,930 --pipeline=v3
      --no-manifest-write, run directly by Master, real v3-report.json
      console output and GRID.png both inspected directly"
  - claim: branch-gated-independently-merged-gated-again-pushed
    state: SHIPPED
    commit: ducktyper@6f670cb0
    check: "Rebased cleanly onto current main (single commit, zero
      conflicts). dt hygiene-check + npm run typecheck + dt lint-ci +
      vitest run packages/covers/src/ (437/437 green) run directly by
      Master on the branch BEFORE merge. A stray, unrelated
      recent-covers-manifest.json write-back (a side effect of Master's
      own earlier test runs against the shared vault) was identified
      and discarded before both the rebase and the merge, so it never
      rode along into this commit. git merge --no-ff (exactly the
      branch's own 1-commit, 4-file diff). Same gate re-run on merged
      main: hygiene/typecheck/lint-ci clean, gate/ test suite 147/147
      green. git push origin main succeeded (9fa3593b..6f670cb0),
      pre-push hook's own full re-run also green."
    gate: "the merge ritual: rebase, gate on branch, merge --no-ff, gate
      again on main, push"
---

# SOW — covers, Rev 36 (Master independently re-verifies and merges the variant-recency guard)

## What this filing does

Closes `covers-SOW-35`, dispatched directly in response to the
operator's own request to fix the 901/907 pose repeat this session
surfaced. Independent re-verification (a fresh render, not the stream's
own report) and the full merge ritual.

## Independent verification, concretely

Not reused from `covers-SOW-35`'s own before/after table. Master ran a
completely fresh render of the same 7-episode batch, on the rebased
branch, and the real console output matched the stream's own claims
precisely — including the part that matters most: the stream's honest
disclosure of a NEW adjacency (907/910 both landing on `act-reading`)
reproduced exactly, not just the part where the fix succeeded. This is
the kind of claim worth independently reproducing precisely because it's
inconvenient — a stream that reports its own fix's limitation accurately
deserves that limitation checked as carefully as the success.

Master also looked at the actual `GRID.png` directly: 901 and 907 are now
visibly different compositions, a real, user-visible improvement over
the identical poses seen earlier this session. 907 and 910 share a
reading pose but read as different enough scenes not to visually
duplicate the way the original defect did.

## What this stream got right, worth naming again

Real self-caught contamination (its own earlier test runs writing to the
committed manifest), fixed by re-running clean rather than reporting a
tainted comparison. A design choice (fail-open, reusing an existing
pattern rather than inventing a new one) stated and justified. And, most
importantly, refusing to claim more than the fix actually delivered —
the new adjacency is not swept under a "fixed" headline.

## What remains

The fallback-pose-vocabulary design call `covers-SOW-29` already named
is now sharpened by real, repeated evidence that a recency-only fix has
a structural ceiling. This needs an operator/Master decision, not another
mechanical patch.

## Channel audit

All decisions this session are filed in the SOW/ruling chain: yes.
The operator's own direct request is the trigger; `covers-SOW-35` is the
stream's own honest closeout; this filing is Master's own independent
re-verification and merge.

— DUCKTYPER Master, 2026-08-20
