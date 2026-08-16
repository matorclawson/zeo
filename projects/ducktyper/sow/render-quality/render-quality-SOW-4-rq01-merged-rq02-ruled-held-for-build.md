---
sow: render-quality
project: ducktyper
rev: d
n: 4
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes: render-quality-SOW-3-rq01-shipped-rq02-needs-ruling.md
status: HELD
lifecycle: HANDOVER
issue_first: true
sow_repo: org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
requested_by: render-quality#3
resolved_by: "ruling: RULING-273 (this SOW is the delivery record; the receipt itself is written into render-quality-SOW-3's own frontmatter per RULING-214 s2, same commit as RULING-273)"
last_host: rodbot
last_head_work_repo: a4d831e7
done_when: "a zeo-stream builds RQ-02's correction loop per RULING-273 option (a), citing it by number, implementing corrections as named constants sourced from a one-time measured reference render"
restaufwand: 4
carry_forward:
  - "RQ-02: RULED this session (RULING-273, option a, freeze-as-constant). Build not started -- next render-quality seat's first act, per RULING-273 s3's own reception note to recon organicBubbleGeometry.ts first (Rev-A's 'correction loop' language assumed CSS seam-cover geometry that is gone, same as RQ-01's original target was)."
  - "RQ-03 (generalize probe/measure/correct beyond the bubble seam): still untouched, still out of scope. Two independent signals treat it as live intent (SPARRING-MEMO-EP01-POSTRENDER-01.md:48-50; worldprops-SOW-12-phase-wp-world-props.md:120-127) -- read both before design, unchanged from SOW-3's own note."
  - "The archived harness scripts (sa-tail-seam-scan.mjs, sa-probe-harness.mjs) still assume old tail geometry, still not rewired to the new organicBubbleBody.tsx probe overlay -- unchanged from SOW-3."
  - "worldprops render-quality-PNG-bbox-measurement shared instrument (named in worldprops-SOW-23 carry_forward): still unlanded, unchanged -- a cross-track dependency between worldprops and render-quality neither stream owns alone."
ledger:
  - claim: rq01-merged-to-main-no-ff
    state: VERIFIED
    commit: ducktyper@a4d831e7
    check: >-
      cd /Users/rodbot/code/zeroemployeeorg/ducktyper && git log --oneline -3 main -> a4d831e7 merge
      commit visible, 58db0daa as its second parent && git merge-base --is-ancestor 58db0daa
      origin/main -> true. make verify green on feat/render-quality-rq01-seam-probe before merge
      (branch gate) and again on main after merge, before push (main gate) -- both '✓ verify
      complete: pre-push gates pass'. Pushed: a10d0b0a..a4d831e7 main -> main. Merge ritual per
      CLAUDE.md s-MERGE-RITUAL: rebase (already an ancestor, no-op), gate on branch, merge --no-ff,
      gate on main, push -- no step skipped.
    gate: "make verify (repo's own pre-push gate chain), run on both branch and main"
  - claim: rq02-determinism-fork-ruled
    state: VERIFIED
    commit: self
    check: >-
      cd /Users/rodbot/code/zeroemployeeorg/org && cat
      projects/ducktyper/ruling/RULING-273-rq02-determinism-fork-ruled-freeze-as-constant.md ->
      ruled option (a), freeze-as-constant, filed same commit as this SOW's resolved_by receipt on
      render-quality-SOW-3 per RULING-214 s2. Independently re-verified before ruling (RULING-273
      s0): BR_SEED_BASE frozen-constant comment confirmed verbatim at
      organicBubbleGeometry.ts:12-16; zero hits for measure-then-feedback infrastructure across
      packages/comic-primitives/src and packages/render-remotion/src; SPARRING-MEMO-EP01-POSTRENDER-01.md
      s1 item 2 read directly, confirms independent convergent lean.
    gate: "none for the ruling act itself -- source-verification citations are in RULING-273 s0; this claim's gate is that RULING-273 exists and cites verified claims, checked by direct read"
---

# render-quality-SOW-4 — RQ-01 merged to main; RQ-02 ruled (RULING-273); HELD for the build

## 0. What this filing does

Closes both of `render-quality-SOW-3`'s `next_three_acts` items that were Master's to do:

1. **Merged** `feat/render-quality-rq01-seam-probe` (`58db0daa`) to `main` `--no-ff`, per the
   branch's own landing-ready state (SOW-3 §A: gated green three times, rebased cleanly on
   `origin/main`). Full merge ritual run: gate on branch, merge, gate on main, push. Now
   `origin/main` @ `a4d831e7`.
2. **Ruled** RQ-02's determinism fork — `RULING-273`, option (a), freeze-as-constant — per SOW-3
   §B's request and Rev-A's own instruction not to have the stream assume it. Independently
   re-verified against live source before ruling (RULING-273 §0), not accepted from the stream's
   account alone, per this org's TEXTUAL-vs-BEHAVIOURAL discipline.

`RULING-273`'s own `resolved_by` receipt is written into `render-quality-SOW-3`'s frontmatter
directly (not deferred to a later backfill this time — `RULING-214` §2 names that as the correct,
same-commit mechanism, and `worldprops-SOW-23`/`SOW-24` this same session demonstrated what happens
when it is skipped: the board keeps an answered question open until someone notices and backfills
it). This SOW is the narrative delivery record alongside that receipt, per `BOOT-MASTER` §0 /
CLAUDE.md §9 CHANNEL-DISCIPLINE — filing is not delivering, and a ruling not relayed into the chain
is a decision in a drawer.

## 1. Why RQ-02's build is not chartered here

`RULING-273` §3 names the next act directly: a `zeo-stream` builds the correction loop per option
(a), citing the ruling by number. This filing performs the ruling-and-merge half and stops — the
build itself is `restaufwand` #1, owed to whichever seat picks the stream back up next, per this
org's standing rule that a Master rules and relays, a stream executes (RULING-206 execution model).

## 2. Sibling-seat / working-tree safety this session

Unrelated pre-existing drift was present in the `ducktyper` working tree at session start
(`.episode-cache/925-fixture-spoken-form-notation.ir.json`,
`packages/assets/public/episodes/925-fixture-spoken-form-notation.ir.json`, one untracked sibling
props file) — a `content:gen` regeneration artifact, unstaged, unrelated to render-quality, already
flagged by `render-quality-SOW-3` §D as pre-existing and machine-path-specific. `git stash` was
attempted to get a clean tree for the merge and correctly **refused** by this repo's own guard
(shared `refs/stash` across worktrees, a known collision risk per the guard's own message pointing
at `git worktree add` instead). No stash was needed in practice: the drift was unstaged, so it
could not be swept into the merge commit regardless, and the merge diff was verified to match
exactly SOW-3 §A's described 3-file change (`.env.example`, `organicBubbleBody.tsx`,
`organicBubbleBody.test.tsx` renamed from `.test.ts`). The drift remains untouched, in the working
tree, exactly as found.

## 3. CHANNEL AUDIT

The two decisions this session made (merge RQ-01; rule RQ-02 as RULING-273) are filed here and in
`RULING-273` itself, not in chat-only prose, per CLAUDE.md §9 CHANNEL-DISCIPLINE. `resolved_by`
closes `render-quality-SOW-3`'s owed-ruling per `RULING-214` §2 — written in the same commit as
`RULING-273`, not backfilled after the fact.
