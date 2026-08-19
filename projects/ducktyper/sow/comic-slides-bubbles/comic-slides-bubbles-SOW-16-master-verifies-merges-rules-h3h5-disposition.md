---
sow: comic-slides-bubbles
project: ducktyper
n: 16
rev: 1
schema_rev: 17
seat: MASTER
created: 2026-08-19
updated: 2026-08-19
supersedes: 15
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: rodbot
last_head_work_repo: 9ea76e5a
requested_by: "comic-slides-bubbles-SOW-15's own next_three_acts: Master
  independently re-verifies and rules on the H3/H4/H5 disposition question"
resolved_by: "ruling: 318"
done_when: "N/A -- terminal state, this filing IS the done record"
next_three_acts:
  - "RULING-307 §2's own 'step 3' (migrating S2/two-speaker comic-slides
     onto solveSlide()'s real candidate search, threading
     otherSpeakers/speakingIndex through solverBridge.ts/PanelCore.tsx)
     remains real, chartered, future work -- per RULING-318, not required
     to consider item 5 closed, but not silently dropped either"
  - "RULING-310 §4's own remaining step 5 (the preference-GP session)
     remains future, unstarted -- step 4 (effect-text folding) is now
     arguably answered by this dispatch's own item 2"
  - "RULING-317's own items 5-6 (variant/expression tag-driving,
     far-lane fade tuning), correctly out of scope for every dispatch so
     far, remain open for a future chartered pass"
restaufwand: 0   # this filing's own scope (independent re-verification,
  # merge, and disposition ruling) is complete. The live-wiring migration
  # named above is real remaining work, tracked separately per RULING-318.
ledger:
  - claim: ruling-317-items-1-4-independently-reverified-by-master
    state: SHIPPED
    commit: ducktyper@9ea76e5a
    check: "BEHAVIORAL, not presence: Master personally re-ran
      `npx dt comic-slides-render --protocol=974-fixture-profrod-one-register-slides
      --format=linkedin-carousel` on the rebased branch (a FRESH render,
      not reused from comic-slides-bubbles-SOW-15's own output) and Read
      S1/S3 directly. S3: 'CHALK!' sits clearly above and to the right of
      Rod's hair with a real visible gap, zero overlap -- confirms item
      2. Rod at normal proportions, directly comparable in size to S1,
      nowhere near the originally-reported 0.74*H giant -- confirms item
      3's own investigation. Zero floating medal prop anywhere in
      frame -- confirms item 4. S1: bubble stays cleanly inside the
      frame with a clear margin, tail reaches cleanly toward Rod --
      confirms item 1's own baked-geometry validation is working as
      rendered, not merely as computed."
    gate: "RULING-317 §6's own acceptance bar: direct visual comparison,
      not a metrics substitute"
  - claim: h3-h5-live-wiring-gap-independently-corroborated
    state: FINDING
    commit: "N/A -- corroborating observation, not a code change"
    check: "BEHAVIORAL: independently grepped
      packages/comic-slides/src/compositions/helpers/solverBridge.ts and
      PanelCore.tsx for 'otherSpeakers'/'speakingIndex' myself -- zero
      hits, confirming comic-slides-bubbles-SOW-15's own claim rather
      than trusting it on its own word. Additionally: Master's own fresh
      S2 render on the rebased branch is BYTE-IDENTICAL in file size
      (1025672 bytes) to every S2 render Master has personally produced
      this entire session, including the very first one on main before
      this dispatch existed -- strong, independent, non-testimonial
      corroboration that S2's render genuinely has not changed and the
      clean result is the pre-existing legacy mechanism's own behavior."
    gate: "grep + file-size comparison across independent render runs"
  - claim: disposition-ruled-ruling-317s-own-conformance-wording-corrected
    state: SHIPPED
    commit: "org@self (RULING-318)"
    check: "RULING-318 filed: item 5's conformance is MET at the
      function-level bar RULING-317 §3 actually specified ('written,'
      not 'live-wired'). A real gap in RULING-317's own conformance
      CLAUSE wording (frontmatter, read on its own, implied a stronger
      live-render bar than §3's prose intended) is named and corrected
      as Master's own drafting error -- not attributed to the stream
      that correctly read it as ambiguous and asked rather than guessed.
      Live-render migration named as real, separate, chartered-forward
      work, not silently required nor silently dropped."
    gate: "RULING-318, self"
  - claim: branch-gated-independently-merged-gated-again-pushed
    state: SHIPPED
    commit: ducktyper@9ea76e5a
    check: "Rebased cleanly onto current main (6 commits, zero
      conflicts, confirming file-disjointness from concurrent covers/
      composition-canvas work). dt hygiene-check + npm run typecheck +
      dt lint-ci + vitest run packages/comic-primitives/src/
      packages/core/tests/ (392/392 green) run directly by Master on
      the branch BEFORE merge. git merge --no-ff (exactly the branch's
      own 6-commit, 13-file diff). Same gate re-run on merged main, all
      green. git push origin main succeeded (8388506b..9ea76e5a),
      pre-push hook's own full re-run also green."
    gate: "the merge ritual: rebase, gate on branch, merge --no-ff, gate
      again on main, push"
---

# SOW — comic-slides-bubbles, Rev 16 (Master independently re-verifies, merges, and rules on the H3/H4/H5 disposition)

## What this filing does

Closes `comic-slides-bubbles-SOW-15`: independent re-verification of
`RULING-317` items 1-4 by fresh render, independent corroboration of
the H3/H4/H5 live-wiring gap the stream itself found and disclosed, the
full merge ritual, and `RULING-318` — the disposition ruling the stream's
own `next_three_acts` explicitly asked for rather than silently assumed
either way.

## On the H3/H4/H5 disposition specifically

`comic-slides-bubbles-SOW-15` did something worth naming plainly: it
found, during its OWN final verification pass — not prompted by an
outside reviewer — that its own real, tested H3/H4/H5 filters do not yet
gate the live two-speaker render path, and it said so rather than
letting a clean `S2` render pass as if it proved otherwise. That is
precisely the discipline this entire session has been built around.
Master's own response is `RULING-318`: item 5's conformance is ruled
MET at the level `RULING-317` §3 actually specified, and — because the
gap between §3's prose and the ruling's own frontmatter conformance
clause was real, not the stream's misreading — that wording gap is
named and corrected as Master's own drafting error, the same discipline
`RULING-315` applied to an earlier citation mistake in this same seat's
own work.

## What remains

`RULING-307` §2's own long-deferred "step 3" (migrating comic-slides'
two-speaker case onto the real solver, closing the live-wiring gap) is
real, valuable, chartered future work — not required by this closeout,
not silently dropped from the record either.

## Channel audit

All decisions this session are filed in the SOW/ruling chain: yes.
`RULING-317` is the origin charter; `comic-slides-bubbles-SOW-15` is the
stream's own honest, thoroughly cross-verified closeout (four independent
gate passes, a self-found gap named rather than hidden); `RULING-318` is
Master's own disposition ruling, filed rather than decided in this SOW's
own prose alone; this filing is the merge closeout citing both.

— DUCKTYPER Master, 2026-08-19
