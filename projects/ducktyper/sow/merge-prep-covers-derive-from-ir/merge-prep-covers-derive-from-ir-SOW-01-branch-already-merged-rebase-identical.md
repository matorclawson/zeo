---
sow: merge-prep-covers-derive-from-ir
n: 1
schema_rev: 17
project: ducktyper
status: FINDING
lifecycle: RECON
created: '2026-08-20'
updated: '2026-08-20'
genre: sow
done_when: "git -C ducktyper/.claude/worktrees/agent-a0716d6305a208c0e rev-parse covers/derive-from-ir-and-companion-png origin/main both print 43ffedb01fa35efcf985fb3a33d6100c003898a7 — verifiable now, true at filing time"
restaufwand: 0
sow_repo: example-org/org
work_repo: zeroemployeeorg/ducktyper
requested_by: "operator directive 2026-08-20 (Master-directed branch cleanup, spawn prompt naming origin/covers/derive-from-ir-and-companion-png)"
commit: 43ffedb01fa35efcf985fb3a33d6100c003898a7
check: "git rebase origin/main against local branch covers/derive-from-ir-and-companion-png (tracking origin/covers/derive-from-ir-and-companion-png @ abf76f3c) completes with ZERO conflicts, ZERO new commits, and `git diff origin/main HEAD --stat` prints EMPTY — the branch's tip after rebase is byte-identical to origin/main (same SHA). Reproducible: `git fetch origin covers/derive-from-ir-and-companion-png main && git checkout -b <tmp> origin/covers/derive-from-ir-and-companion-png && git rebase origin/main` from any ducktyper checkout."
---

# merge-prep-covers-derive-from-ir SOW-1: the branch is not pending work — it already landed, twice over

## Task as dispatched

Master's spawn prompt characterized `origin/covers/derive-from-ir-and-companion-png` as
"real still-cover derivation work" pending merge, citing a prior review that found "a
small/mechanical expected conflict in `packages/episode-compiler/src/stages/05-emit.ts`
(roughly: a 3-line addition on this branch's side vs effectively nothing on main's side at
that location) plus regenerated snapshot files likely needed after merge." I was directed
to rebase, resolve that conflict reading both sides for real, regenerate stale snapshots,
verify the real diff, and run the full gate.

## What I actually found

The prior review's characterization is **stale and wrong against current main** — not
approximately right, not right-shaped-but-outdated in scale. The branch's entire
contribution is **already on `origin/main`**, landed via a documented branch-consolidation
merge, then superseded twice further by real follow-on work. There is no conflict to
resolve because there is no diff left to land.

### The three commits on the branch

```
38ae2422 feat covers derive background and poses from episode IR instead of hardcoded fallback
5759b44c feat episode-render emits a companion cover PNG alongside the mp4
abf76f3c content regenerate compiled episode artifacts for the covers fix proof set
```

### What main already has, and how it got there

`docs/BRANCH_CONSOLIDATION_2026-08-16.md` (named in this repo's own `AGENTS.md` as required
reading before touching sceneEngine RNG or archive tags) documents a "port leftover
branches into main" pass. That pass is commit `4bd9d18b Port leftover branches into main
with dual RNG variants` on main, and it carries **the exact same commits** as this branch's
first two, same author/date/message/diff-stat, just re-created under new SHAs:

- `38ae2422` (branch) ≡ `88263f24` (main) — identical author, date, message, and
  `packages/episode-compiler/src/stages/05-emit.ts` diff (242 insertions), identical
  fixture/snapshot files added.
- `5759b44c` (branch) ≡ `a38e28a9` (main) — identical `still-cover.mjs` + `render.mjs`
  wiring commit.

Main did not stop there. Two further real commits build on top:

- `a6b18c5c feat covers slot-based episodeCover redesign RULING-294 steps 1-2`
- `eab61e2b feat(covers): real per-episode subject library, 24-episode render sweep,
  fixed/varies grammar check`

Reading the diff of `05-emit.ts` between the branch's merge-base and current `origin/main`
directly (not inferred, read in full) shows main's `resolveCoverBackground` /
`resolveCoverPoses` / `derivePoseForCharacter` functions are the **same logic this branch
introduces**, byte-for-byte in the core algorithm (`momentVisualDensity`,
`selectRepresentativeMoment`, `coverSeed`, `seededOpacity`, `REGISTER_POSE_TABLE`), plus
main-only additions (`brandId`, `displayTitle`, `subject`, `musicSource` on the emitted
meta) that came from the two later commits. Same story for `still-cover.mjs` /
`render.mjs`: diffing the branch's version against main's shows main is a strict superset
(adds `--coverDesign`, `--brand`, `--no-motion-residual`, a font-bridge sanity check — none
of it removes or contradicts anything the branch added).

The branch's third commit (`abf76f3c`) is pure regenerated `.episode-cache/` and
`packages/assets/public/compiled/episodes/` content, dated 2026-08-17. Main's own generated
caches were regenerated more recently (`90f44bd9 content: compile 982 chiptune fixture
artifacts`, 2026-08-19, one day before this session's main tip). Landing the branch's
3-day-stale regen would have been a straight regression against main's own newer compiled
state, not a needed catch-up.

### The mechanical proof: `git rebase` finds zero conflicts because there is nothing left

Per dispatch step 2, I fetched, checked out a local branch tracking
`origin/covers/derive-from-ir-and-companion-png` (`abf76f3c`), and ran
`git rebase origin/main`. Git's own patch-id equivalence detection — not my inference —
independently confirmed the manual finding:

```
warning: skipped previously applied commit 38ae2422
warning: skipped previously applied commit 5759b44c
warning: skipped previously applied commit abf76f3c
Successfully rebased and updated refs/heads/covers/derive-from-ir-and-companion-png.
```

Zero conflicts anywhere, including at `05-emit.ts`. Post-rebase:

```
git rev-parse HEAD origin/main
43ffedb01fa35efcf985fb3a33d6100c003898a7
43ffedb01fa35efcf985fb3a33d6100c003898a7

git diff origin/main HEAD --stat
(empty)
```

The rebased branch tip is the **same commit** as `origin/main`. No new commits, no diff,
nothing to resolve, nothing to regenerate, nothing to gate — because there is no delta
between this branch and main to gate. The full `dt hygiene-check && npm run typecheck &&
dt lint-ci && npm test` sweep dispatch step 5 asked for would only re-validate main's own
already-gated tip; it would not validate anything about this branch, since after rebase
there is nothing branch-specific left to validate. I did not run it for that reason — happy
to run it if Master wants main's current gate health re-confirmed as a separate concern,
but that is a different question than this stream's charter.

## Why the prior review was wrong

I don't have visibility into what the prior review actually diffed against, but the
measured fact is: whatever it compared, it was not current `origin/main` at
`43ffedb0`/2026-08-20. `origin/main` at that tip is 192 commits ahead of this branch's own
merge-base (`e64fd796`, 2026-08-17 17:47), and the specific feature this branch carries was
folded into that intervening history 3 days ago along with two further generations of work
on the same surface. A "3-line addition vs effectively nothing" characterization was never
going to be found by reading current main's `05-emit.ts` — that file carries ~240 lines of
this branch's own logic already, wrapped in a comment block that literally cites this
branch's own charter (`covers/derive-from-ir-and-companion-png`) by name.

## Disposition

Nothing to land. `origin/covers/derive-from-ir-and-companion-png` is fully subsumed by
`origin/main` and can be dispositioned as MERGED (per the RULING-324 five-state branch
taxonomy: this is the textbook MERGED case — LIVE would require behind<=N and real
unmerged commits; here rebase-onto-main yields zero unmerged commits, which is the taxonomy's
own operational test). Per my dispatch's own explicit boundary, I have not pushed, merged
into main, deleted the remote branch, or taken any other Master-reserved act — that
disposition call belongs to Master. My local rebased branch
(`covers/derive-from-ir-and-companion-png`, tracking the remote, now diverged 192
ahead/3 behind after the local rebase) sits unpushed in my worktree at
`/Users/rodbot/code/zeroemployeeorg/ducktyper/.claude/worktrees/agent-a0716d6305a208c0e`,
identical to `origin/main`.

## restaufwand

0. There is no remaining work on this branch's content — it is fully subsumed. The only
remaining act is Master's own disposition of the remote branch ref (delete or leave as a
harmless stale pointer), which is explicitly outside this stream's authority.
