---
ruling: "299"
title: "covers-SOW-14 (RULING-297 s6 steps 2/3/4/6/7: archetypes, chrome-at-full-weight,
  character/background rotation, texture, real 20/65 batch, glyph-library retirement)
  merged to main -- operator viewed the real GRID.png directly and approved, mixed but
  net-positive, per RULING-297 s7 items 1-3's own operator-judged acceptance bar"
authority: operator
scope: "project:ducktyper"
status: ACTIVE
supersedes:
requested_by: "projects/ducktyper/sow/master/Master-Handover-2026-08-18-covers-v2-and-open-threads.md (handover doc, no n field)"
created: 2026-08-18
updated: 2026-08-18
landing_commit: ducktyper@53c0de81
binds: [covers]
binds-class: role
conformance: "feat/covers-v2-archetypes-and-batch-v1 (HEAD e260ef44) merged --no-ff to
  ducktyper main via the standard ritual: confirmed already rebased on origin/main
  (7614c918, merge-base --is-ancestor check, no rebase needed) -> gate x4 green on the
  branch worktree (hygiene-check/typecheck/lint-ci/test, all exit 0) -> merge --no-ff
  (53c0de81, clean, no conflicts) -> gate x4 green again on merged main (all exit 0,
  make test's known-flaky postiz-watcher case passed clean both runs) -> pushed
  (7614c918..53c0de81, pre-push hook independently re-ran the full gate suite, exit 0)
  -> archive-tagged (archive/integrated/covers-v2-archetypes-and-batch-v1, confirmed on
  origin via git ls-remote). Operator verdict was taken BEFORE the merge ritual started,
  not after -- RULING-297 s7 items 1-3 are explicitly operator-judged and not
  self-certifiable by any stream or by Master, per the outgoing Master's own handover."
genre: ruling
---

# RULING-299 — covers-SOW-14 merged, operator-approved on the real grid

## 0 — what was ruled

The operator viewed the real rendered grid
(`renders/covers-v2-batch-v2/GRID.png`, 20/65 real episodes through the merged
frame-not-form architecture + feed-distance gate) and approved it: **merge**.
This satisfies RULING-297 §7 item 2 ("have I watched this" — the explicit,
binding acceptance bar, not self-certifiable) and, by extension, items 1 and 3
(the grid test, the deck test), which the same viewing covered.

The verdict was mixed, not unanimous praise, and is recorded as such rather
than rounded up:

- **Real progress confirmed by direct viewing**: full-bleed colour worlds
  (not cream-void), genuine hue variety across the grid, chrome restored to
  full weight, several covers show real scale/staging contrast — e.g. "How
  Memory Actually Works," "Why Your Agent Loops Forever," "Code, Narrated
  Live," "Twelve Sounds, One Beat."
- **Real gaps still visible, named rather than hidden**: roughly a third of
  this 20-cover batch ("Why Attention, Really?", "The Source Card Test,"
  "Where the Audience Leaves," "Sidebars, Done Right," "One Seed, One
  Stream") still show a flat/blurred gradient field with a small character
  adrift in otherwise-empty space — the pre-297 failure mode RULING-297 was
  written to kill, not fully eliminated by this batch.

The operator's choice, given both, was **approve and merge now**, not hold
for a further iteration first. That is the actual ruling this record exists
to bind: covers-SOW-14 is not further-iterate-before-merge; it is
merge-now-iterate-after. Do not re-litigate this by re-running the same grid
past a future stream as if the verdict were still open.

## 1 — what is bound going forward

1. `covers-SOW-14`'s own 6-item restaufwand (subject-authoring coverage
   25/65, `FEED_GATE_THRESHOLDS` tuning against the 201 real rejection
   events now on disk, `MAX_RETRY_ATTEMPTS=15` reasoned-not-swept, the
   pre-existing `@sa/image` sharp version-pin gap, the pre-existing
   lockfile-sync gap already fixed) is the real remaining work. None of it
   blocks anything else.
2. The specific still-visible flat-gradient/floating-character cases named
   above are NOT separately chartered by this ruling. If the operator wants
   them fixed as their own targeted pass, that is a new dispatch against
   these specific cases — do not silently fold it into the restaufwand list
   above as if already scoped.
3. Per `Master-Handover-2026-08-18-covers-v2-and-open-threads.md` §3:
   RULING-291's 3-repo-split sequencing gate required covers to land **and**
   get a real operator eye-verdict before a full episode re-render, then the
   split starts. Both conditions are now met as of this ruling — the split's
   sequencing gate is CLEARED. Starting the split itself is still a separate
   act requiring its own dispatch, not implied by this ruling alone.
4. `profrodai` outro/chrome (`PROFROD-SITE-SOW-4`) was HELD behind this same
   covers-first gate and is also now clear to resume — noted here so it is
   not left stale behind a condition that already closed.

— ducktyper Master (AGENT, RULING-206), 2026-08-18
