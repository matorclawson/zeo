---
sow: covers
project: ducktyper
rev: a
n: 15
schema_rev: 17
incarnation: covers-full-corpus-render-v1
created: 2026-08-18
updated: 2026-08-18
supersedes:
status: SHIPPED
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
last_host: rodbot
last_head_work_repo: 53c0de81a53b3972be6e0bb92d0a8dbd66e1ad19
issue_first: true
requested_by: "Master dispatch, operator's own words 'generate the covers and
  nothing else' — a render-only re-run of the existing, already-merged
  render-cover-batch.mjs (covers-SOW-14/RULING-297 §6 step 7) against the
  FULL real 65-episode corpus on main @53c0de81, no source changes, no
  merge, no ruling."
done_when: "render-cover-batch.mjs run to completion (no --limit) against
  all 65 real packages/assets/public/episodes/*.ir.json files on main
  @53c0de81; GRID.png and rejections.log written to a fresh --out
  directory; real tally reported; working tree confirmed unchanged
  (renders/ is gitignored). MET — see §1 below."
restaufwand: "Unchanged from covers-SOW-14 (not this stream's scope to act
  on, only to reconfirm still open): (1) operator eye-verdict on the real
  grid, still owed — this run adds one more real grid to view, does not
  substitute for that verdict; (2) only 25/65 episodes carry an authored
  cover.displayTitle — accepted-cover yield is still capped by missing
  content, not by the mechanism; (3) FEED_GATE_THRESHOLDS tuning against
  a real rejection log — this run adds a second real rejection-log data
  point (144 events on top of covers-SOW-14's own 201) for whoever tunes
  it next."
---

# covers-SOW-15 — full real-corpus render, no source changes (render-only re-run of covers-SOW-14's batch tool)

## 1 — what happened

Dispatched as a render-only stream: run the already-merged, already-proven
`packages/comic-episodes/scripts/render-cover-batch.mjs` (landed by
covers-SOW-14, RULING-299) against the full real 65-episode corpus on
`main @53c0de81` (confirmed clean, confirmed matching `origin/main` before
starting), with no `--limit`, no source edits, no merge, no ruling.

Two invocation-level issues surfaced and were worked around WITHOUT
touching the script (per explicit instruction not to modify source):

1. **Plain `node` cannot run this script.** It throws
   `ERR_MODULE_NOT_FOUND` resolving a `.ts` import as `.js`
   (`coverBrief.ts` importing `archetypes.js`) — the script's own header
   comment already says "this script runs under tsx, not webpack." Fixed
   by invoking via `node_modules/.bin/tsx` instead of `node`. Not a new
   finding — the header already documented the tsx requirement; this
   stream just followed it correctly on the second attempt.
2. **A relative `--out` path breaks the props round-trip.** The script
   writes `propsPath` relative to the launching process's own cwd
   (repo root, in this run), but `renderCoverStill()` calls
   `execFileSync("npx", ["remotion", "still", ...], { cwd: COMIC_ROOT })`
   — `COMIC_ROOT` being `packages/comic-episodes`, not the repo root — and
   passes the SAME relative `propsPath` string as a CLI arg. Remotion
   resolves that relative path against ITS OWN cwd (`COMIC_ROOT`), not the
   repo root, so the first render attempt fails immediately with "You
   passed --props but it was neither valid JSON nor a file path to a
   valid JSON file." Worked around by passing an ABSOLUTE `--out` path on
   the second attempt; not investigated further or fixed in source — out
   of this stream's explicit scope (render-only, no source changes). Real,
   reproducible, not yet filed as a source-level fix; noting it here so
   the next stream that touches this script doesn't have to rediscover it.

Neither issue produced any partial/broken output under version control —
both failures happened before any file under git tracking was touched;
`renders/` is gitignored so even the discarded partial output from the two
failed attempts left the working tree clean throughout.

The successful run:

```
node_modules/.bin/tsx packages/comic-episodes/scripts/render-cover-batch.mjs \
  --out=/Users/rodbot/code/zeroemployeeorg/ducktyper/renders/covers-full-corpus-v1
```

Wall-clock: ~25 minutes (1499s, measured from process launch to GRID.png's
own mtime).

## 2 — real result

**22/65 accepted, 3/65 exhausted their retry ceiling (15 attempts), 40/65
skipped (no authored `cover.displayTitle`).** 22+3+40=65, reconciles
exactly against the full corpus. 144 rejection/retry events logged
(reconciled independently: 101 real `REJECTED` gate-rejection lines + 40
`SKIPPED` lines + 3 `FAILED`/exhausted lines = 144 — matching the script's
own self-reported count).

This differs from covers-SOW-14's own prior batch result against the same
65-file corpus (20/65 accepted, 5/65 exhausted, 40/65 skipped, 201
rejection events) — both runs hit the same 40/65 skip count (same 25
titled episodes exist in both), but the accepted/exhausted split differs.
Not investigated further (out of this render-only stream's scope): possibly
a code change between covers-SOW-14's run and main @53c0de81, possibly
some other input drift. Flagged here as an observation only, not a claim
about which run is "more correct" — that's for whoever next touches the
gate/archetype code to look into if it matters to them.

Archetype distribution across the 22 accepted: `object-hero`:5,
`text-hero`:4, `split`:5, `scene-hero`:3, `face-hero`:2, `silhouette`:3.
11 distinct hue buckets (20deg), 16 distinct character variants.

**Output** (all gitignored, `renders/` standing exclusion, view directly
from disk):
- Grid: `/Users/rodbot/code/zeroemployeeorg/ducktyper/renders/covers-full-corpus-v1/GRID.png`
  (2,347,800 bytes, stat'd not estimated)
- Rejection log: `/Users/rodbot/code/zeroemployeeorg/ducktyper/renders/covers-full-corpus-v1/rejections.log`
  (31,934 bytes, 144 lines)
- Full directory (individual per-episode/per-attempt PNGs + props JSON for
  audit): `/Users/rodbot/code/zeroemployeeorg/ducktyper/renders/covers-full-corpus-v1/`
  (68 top-level files)

## 3 — confirmed unchanged

`git status --short` on `ducktyper` returned empty before AND after this
run. `HEAD` stayed at `53c0de81a53b3972be6e0bb92d0a8dbd66e1ad19` throughout
(confirmed matching `origin/main` via `git fetch` before starting). No
source file modified, no commit made, no branch/worktree created, no merge
run, no gate suite run (none of `make hygiene-check`, `npm run typecheck`,
`make lint-ci`, `make test` — correctly out of scope, nothing to gate since
nothing under version control changed).

## 4 — channel audit

Two real, reproducible tool-invocation gaps found and reported above (§1)
rather than silently worked around and forgotten: the `tsx`-not-`node`
requirement (already documented in the script's own header, just easy to
miss) and the relative-`--out` cwd mismatch bug (not previously
documented anywhere found). Neither was fixed in source per this stream's
explicit render-only mandate — flagged as restaufwand-adjacent context for
whoever next edits this script, not claimed as this stream's own
restaufwand line (this stream's `done_when` is fully met without fixing
either).

— covers stream (full-corpus-render-v1), AGENT (RULING-206), 2026-08-18
