---
sow: comic-slides-bubbles
project: ducktyper
n: 24
rev: 1
schema_rev: 17
seat: MASTER
created: 2026-08-20
updated: 2026-08-20
supersedes: 23
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: rodbot
last_head_work_repo: 1e0f2e57
requested_by: "comic-slides-bubbles-SOW-23's own filing: item 2 shipped,
  stopped at a clean checkpoint before item 3"
resolved_by: null
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
done_when: "N/A -- terminal state, this filing IS the done record for
  items 1-2. Items 3-4 remain, unchanged by this filing."
next_three_acts:
  - "Resume the chain for item 3 (bakeBubble union, pass2-on-baked-
     polygons, stale-layout hash gate) -- the stream itself correctly
     stopped rather than start this load-bearing solver work without
     budget to finish it responsibly. S3's tail-over-mouth defect is
     visibly confirmed again in this merge's own fresh render, a real,
     current regression fixture in hand for whoever resumes."
  - "Then item 4 (one-hand chrome ink), per RULING-332's own binding
     order, unchanged"
  - "Known, honestly-disclosed gaps from item 2, carried forward: covers'
     own wrapLines/fitTitleFontSize not yet migrated to metricsFor();
     packages/image/src/covers/typography.ts's Resvg-path system-font
     default is outside item 2's own gate scope (different rendering
     technology) -- named by the stream, not chased by this filing"
restaufwand: 0
ledger:
  - claim: items-1-2-independently-reverified-by-master-merged-gated-pushed
    state: SHIPPED
    commit: "ducktyper@1e0f2e57"
    check: "BEHAVIORAL, not presence -- Master fetched and inspected both
      commits (d60bca9c item 1, 9c740692 item 2) directly before merging.
      Ran the full packages/comic-primitives + packages/comic-slides
      suite independently, TWICE -- once on the stream's own worktree
      pre-rebase (339/339 green, matching the stream's own 308->320
      delta claim), once again on merged main post-rebase (same count).
      Ran 2 of the stream's own 7 gate scripts directly
      (verify-no-system-font.mjs, verify-no-ellipsis-truncation.mjs),
      both PASSED for real against the real repo state, not merely
      claimed. Confirmed all 7 gate scripts exist on disk. Full
      four-part gate (hygiene-check, typecheck, lint-ci, test) clean
      both pre- and post-rebase."
    gate: "the merge ritual: rebase, gate on branch, merge --no-ff, gate
      again on main, push -- each step run directly by Master"
  - claim: dpp-relocation-cross-checked-against-the-concurrent-covers-stream
    state: FINDING
    commit: "N/A -- a cross-stream compatibility check, not a code change"
    check: "This merge relocates the generic DPP core from
      packages/covers/src/coverFrame/gate/dpp.ts to
      packages/dynamics/src/dpp.ts (a real, load-bearing refactor, not
      cosmetic) at the exact same time a SEPARATE, concurrent stream
      (covers, RULING-316 s5/s6) was building NEW code
      (selectCover.ts) that imports from covers' own local dpp.ts.
      Checked directly before merging either: confirmed
      packages/covers/src/coverFrame/gate/dpp.ts, post-relocation, still
      re-exports rankByConditionalGain (now sourced from @sa/dynamics)
      while keeping toDppItem local (covers-specific) -- the exact shape
      selectCover.ts's own import (`from './dpp.js'`) needs. Confirmed
      by direct grep of both files, and re-confirmed behaviorally when
      the covers/RULING-316 merge landed afterward with a clean gate."
    gate: "direct grep of both dpp.ts files' own export surfaces,
      performed by Master before either merge; re-confirmed by the
      clean gate on the subsequent covers merge"
---

# SOW — comic-slides-bubbles, Rev 24 (Master independently re-verifies and merges items 1-2)

## What this filing does

Closes `comic-slides-bubbles-SOW-23` for items 1 and 2 of `RULING-332`:
independent re-verification (Master's own fresh test runs and gate-script
executions, not the stream's own citation alone), the full merge ritual,
and a direct cross-check against a concurrent stream's own live work that
shared a dependency surface.

## Independent verification, concretely

Not reused from `comic-slides-bubbles-SOW-22`/`-23`'s own citations. Master
fetched both real commits directly, ran the full relevant test suite twice
(pre-rebase on the stream's own worktree, post-rebase on merged main — same
count both times), and executed two of the stream's own seven gate scripts
directly rather than trust their existence alone — both passed against the
real repo state.

## A cross-stream dependency, checked before either merge landed

This merge's own item 2 work relocates the DPP algorithm's generic core
out of `packages/covers` into `packages/dynamics` — a real refactor, not a
cosmetic move, and one that happened concurrently with a separate stream
(`covers`, building `RULING-316 §5/§6`) writing brand-new code
(`selectCover.ts`) that depends on the pre-relocation shape. Checked
directly, before merging either branch: the post-relocation `dpp.ts` in
`packages/covers` re-exports exactly what `selectCover.ts`'s own import
needs. This was re-confirmed behaviorally moments later when the `covers`
merge landed cleanly on top of this one with a fully green gate — not
merely inferred from the diff.

## What this stream got right, worth naming

A real, mid-implementation bug (Prof Rod's bubble text genuinely rendering
in the archival serif instead of the brand sans) was found by rendering
before assuming, root-caused to a single shared `fonts.display` read
across every call site, and fixed with a real, additive schema field
rather than a workaround. Truncation was deleted at three real sites,
including one the stream only found by attempting the actual render (a
hardcoded font-family literal in a CTA path nobody had traced before). The
stream correctly stopped at this clean checkpoint rather than begin item 3
— a comparably large, architecturally risky item touching the load-bearing
bubble solver — without enough remaining budget to finish it responsibly
and prove it behaviorally, per this corpus's own SHIPPED-must-prove-
behavior rule.

## What remains

Items 3 (`bakeBubble` union, pass2-on-baked-polygons, `stale-layout` hash
gate) and 4 (one-hand chrome ink) remain, per `RULING-332`'s own binding
order, unaffected by this merge. S3's tail-over-mouth defect remains
visibly present — item 3's own target, not a regression from this work.

## Channel audit

All decisions this session are filed in the SOW/ruling chain: yes.
`RULING-332` is the origin charter (Sparring's dispatch, relayed by the
operator, filed by Master); `comic-slides-bubbles-SOW-22`/`-23` are the
stream's own rigorous, self-correcting closeouts; this filing is Master's
own independent re-verification and merge.

— DUCKTYPER Master, 2026-08-20
