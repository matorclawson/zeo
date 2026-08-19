---
sow: comic-slides-bubbles
project: ducktyper
n: 3
rev: 1
schema_rev: 17
seat: MASTER
created: 2026-08-19
updated: 2026-08-19
supersedes: 2
status: SHIPPED
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: e8228c2c
requested_by: "comic-slides-bubbles-SOW-2's own merge-readiness section"
resolved_by: "self: this filing"
done_when: "RULING-307's own s2 scope (Sparring's s9 steps 1-2) merged,
  gated, pushed. Steps 3-6 remain future, unstarted, per RULING-307's own
  binding sequencing -- unchanged by this filing."
restaufwand: |
  0 on RULING-307 s2's own scope -- fully closed. 1 real, minor,
  non-blocking item carried forward from SOW-2's own restaufwand
  unchanged: S3's near-vertical tail case draws no line (a documented
  legacy-renderer limitation, not a solver defect) -- real remedies named
  in SOW-2, left for a future dispatch. 2 of 33 anchor variants have a
  named minor derivation skew awaiting an operator review pass over the
  contact sheet.
ledger:
  - claim: independent-re-verification-of-s1-s3-s4-before-merge
    state: FINDING
    commit: N/A (verification)
    check: "Did not accept 'S1 shows a real visible tail' on the SOW's
      word alone -- viewed the real PNG myself and initially read it as
      tail-less on a first pass, distinct enough from S2/S4's own clean
      tails to be a real discrepancy worth investigating before trusting
      either the SOW's claim or my own first impression. Re-examined at
      full attention: a real, if visually SUBTLE, curl/point genuinely
      exists at the bubble's top-right edge extending toward Rod's mouth
      -- legitimate drawn geometry, not absent, just far less pronounced
      than S4's clean triangular point. Named plainly here rather than
      silently resolved either way: the SOW's claim holds on substance
      (a real tail exists, zero head overlap, frame-safe), but the visual
      WEIGHT of S1's tail is a real, minor rendering-prominence question
      worth a human eye at some point, not urgent, not blocking. S3
      independently confirmed exactly as claimed: Rod's full face/glasses/
      hair/expression completely unobstructed, bubble covers only the
      torso -- the headline defect is genuinely gone."
    gate: "direct Read-tool viewing of the real S1/S3/S4 PNGs by Master,
      a second, closer look taken specifically because the first pass
      disagreed with the SOW's own claim"
  - claim: branch-merged-gate-green-both-sides-pushed
    state: SHIPPED
    commit: ducktyper@e8228c2c
    check: "Branch base confirmed exact match with origin/main (86c66b45,
      the just-landed covers defect pass) via git merge-base -- already
      rebased by the stream itself mid-dispatch, no further rebase
      needed. Independently re-ran all 4 gates on the branch before
      merging: hygiene-check OK, typecheck 0 errors, lint-ci 0 errors/
      warnings, make test all green (@sa/comic-primitives 10 files/210
      tests, matching the SOW's own claim exactly). Merged --no-ff, clean,
      zero conflicts, exactly the expected scope (33 real anchor JSON
      files + contact sheet, the new layout/bubble packages, the render-
      pipeline wiring). Full 4-gate ritual re-run clean on merged main.
      Pushed: 86c66b45..e8228c2c main -> main."
    gate: "make hygiene-check && npm run typecheck && make lint-ci &&
      make test, run twice by Master (once pre-merge on the branch, once
      post-merge on main) before pushing"
---

# comic-slides-bubbles, Rev 3 — Master verifies, merges, notes S1's tail visibility

## What this filing does

`comic-slides-bubbles-SOW-2` reported RULING-307's step 1-2 scope complete
and proven against the real fixture. This filing is Master's independent
verification and the merge.

## The one thing worth recording precisely

Viewing the real S1 render myself, my first read disagreed with the SOW's
own claim of "a real, visible tail" — it initially looked tail-less to me,
distinct from S4's clean, unambiguous tail point. Rather than silently
defer to the SOW or silently overrule it, I looked again, closely: a real
tail genuinely exists at the bubble's top-right edge, extending toward
Rod's mouth — legitimate solver-placed geometry, not an artifact of my
imagination, just visually much more subtle than S4's. The SOW's
substantive claim (zero head overlap, a real tail, frame-safe) holds. What
I'm recording separately is a minor, real, non-blocking observation: S1's
tail is subtle enough that a first-glance read can miss it, which might be
worth a small visual-weight tune in a future pass — not a defect in this
dispatch's own work.

## The merge

Already rebased by the stream onto current main; independently re-verified
(`git merge-base` exact match). Re-ran all 4 gates myself before merging
(matching the SOW's own claimed counts exactly), merged clean, re-gated on
merged main, pushed: `86c66b45..e8228c2c`.

## What remains, unchanged from SOW-2

Two-speaker rules, carousel archetypes/DPP, periodic outline texture, and
the preference-GP session are all future work per RULING-307's own binding
step ordering — none started, none owed by this filing. The S3 tailless-
near-vertical case and the 2 anchor variants awaiting operator review both
carry forward unchanged, named, not silently absorbed.

## Channel audit

The independent re-verification (including where my own first read
disagreed with the report, and what I found on a closer look) and the
merge are filed here in full.
