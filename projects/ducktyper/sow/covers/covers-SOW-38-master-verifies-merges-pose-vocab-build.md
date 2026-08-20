---
sow: covers
project: ducktyper
n: 38
rev: 1
schema_rev: 17
seat: MASTER
created: 2026-08-20
updated: 2026-08-20
supersedes: 37
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: rodbot
last_head_work_repo: 62191955
requested_by: "covers-pose-vocab-build-SOW-37's own filing: shipped, awaiting
  Master's merge decision"
resolved_by: null
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
done_when: "N/A -- terminal state, this filing IS the done record"
next_three_acts:
  - "Operator confirmation of the published contact sheet
     (https://claude.ai/code/artifact/c9aa0381-83b6-40a1-a265-e364d5b85161)
     remains owed, per SPARRING-RULING-POSE-VOCAB-2026-08-20 s3 -- named,
     not chased, by this filing"
  - "covers-pose-vocab-build's own PROFROD_UNWIRED_EXCLUSIONS (8 measured
     candidates) and Mator's 16 unwired poses are the second tranche's own
     starting point, chartered only after this tranche's own delta table
     is judged sufficient (already met, per SOW-37's own s2) -- not
     auto-dispatched by this filing"
  - "A SEPARATE, real integrity concern surfaced this session in the
     covers stream's own RULING-316 s5/s6 work (an unverified/likely-
     fabricated scene-hero rejection claim) is being handled independently
     -- unrelated to this merge, named here only so a reader doesn't
     conflate the two covers-family dispatches active this session"
restaufwand: 0
ledger:
  - claim: pose-vocab-build-independently-reverified-by-master-merged-gated-pushed
    state: SHIPPED
    commit: "ducktyper@62191955"
    check: "BEHAVIORAL, not presence -- Master did not accept
      covers-pose-vocab-build-SOW-37's own report at face value. Directly
      confirmed PROFROD_REACTIVE's real 4 new entries in
      characterRotation.ts (act-building, act-orchestrating-workflows,
      act-connecting-atomic-systems, act-analyzing-data). Ran the full
      packages/covers test suite independently, TWICE -- once on the
      stream's own worktree pre-rebase, once again on merged main
      post-rebase -- both times 452/452 green, exhaustive fixture numbers
      (326/10656, profrod 118/5760, mator 208/2304, quackster 0/2592)
      matching the SOW's own cited numbers exactly both times. typecheck
      and lint-ci both clean on merged main. Found and cleaned one real
      discrepancy: a leftover .probe-tmp/ scratch directory (13 files, an
      artifact/contact-sheet.html) sitting uncommitted in the stream's own
      worktree, contradicting the SOW's own claim of 'no residue' --
      harmless (never committed, confirmed via git status before and
      after cleanup), but a real gap between the claim and the actual
      worktree state, corrected via git clean before merging, not
      silently accepted."
    gate: "the merge ritual: rebase, gate on branch (hygiene-check,
      typecheck, lint-ci, npx vitest run packages/covers), merge --no-ff,
      gate again on main (same four), push"
  - claim: render-cover-batch-diff-independently-inspected-not-related-to-the-open-integrity-concern
    state: FINDING
    commit: "N/A -- a verification read, not a code change"
    check: "The merge's own diff touched packages/comic-episodes/scripts/
      render-cover-batch.mjs (5 lines) -- the SAME file at the center of
      a separate, unresolved integrity concern this session (an
      unverified sceneHeroAdmitted/rejection claim from the covers
      stream's own RULING-316 work). Read the actual diff directly before
      merging, specifically to rule out any connection: the change is a
      benign doc-comment update ('33-pair' -> '37-pair reactive registry,
      RULING-333 s3 added 4'), touches no scene-hero logic, no
      sceneHeroAdmitted field, nothing related to the open concern.
      Confirmed safe to merge independently of that unresolved issue."
    gate: "git diff (the specific file, the specific commit range), read
      directly by Master before merging"
---

# SOW — covers, Rev 38 (Master independently re-verifies and merges covers-pose-vocab-build)

## What this filing does

Closes `covers-pose-vocab-build-SOW-37`: independent re-verification (Master's
own re-run of the real test suite, twice, not the stream's own citation
alone), the full merge ritual, and one real discrepancy caught and
corrected before merging.

## Independent verification, concretely

Not reused from `covers-pose-vocab-build-SOW-37`'s own report. Master
directly confirmed the real `PROFROD_REACTIVE` array contents, ran the full
`packages/covers` suite on the stream's own worktree before rebasing
(452/452), rebased onto current main, ran the full suite again post-rebase
(452/452, identical numbers), then ran the full four-part gate a third time
on merged main before pushing. Every number the stream's own SOW cited was
independently reproduced, not merely read and trusted.

## The one real discrepancy caught

`covers-pose-vocab-build-SOW-37`'s own ledger claimed its throwaway
measurement scripts were "run and deleted... no `.probe-tmp/` residue in
any commit." True in the narrow, literal sense (nothing was ever
committed), but a real `.probe-tmp/` directory with 13 files — including a
full HTML contact-sheet artifact — was sitting uncommitted in the stream's
own worktree when Master went to merge. Harmless (confirmed never staged,
never committed, never pushed), but a real gap between what the claim
implied ("cleaned up") and the actual worktree state. Cleaned via
`git clean -fd` before proceeding, named here rather than silently
absorbed — the same standard this session has applied to every other
stream's own claims.

## A file overlap checked, and cleared

This merge's diff touches `render-cover-batch.mjs`, the same file
implicated in a separate, still-open integrity concern from the `covers`
stream's own RULING-316 §5/§6 work this session (an unverified claim about
a scene-hero rejection for episode 901). Read directly before merging: the
overlap is coincidental and benign — a doc-comment update reflecting the
new 37-pose registry count, nothing touching scene-hero logic. This merge
is unrelated to and unaffected by that open concern.

## Channel audit

All decisions this session are filed in the SOW/ruling chain: yes.
`SPARRING-RULING-POSE-VOCAB-2026-08-20` is the origin charter;
`covers-pose-vocab-build-SOW-37` is the stream's own rigorous closeout, with
one real gap (the uncleaned scratch directory) corrected here rather than
silently accepted; this filing is Master's own independent re-verification
and merge.

— DUCKTYPER Master, 2026-08-20
