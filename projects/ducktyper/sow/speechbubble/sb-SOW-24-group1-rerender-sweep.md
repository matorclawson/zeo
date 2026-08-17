---
sow: sb
project: ducktyper
n: 24
rev: 1
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes:
status: SHIPPED
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-bubble-fix-rerender-sweep-group1
branch: bubble-fix-rerender-sweep/group1
last_host: rodbot
last_head_sow_repo: PLACEHOLDER_COMMIT
last_head_work_repo: f2bcf32877261dcccb3f1fc2a86d229f333d527c
requested_by: "RULING-288-wide-bubble-outline-wobble-and-fixed-tail-width-must-scale-with-boxW.md
  section 1(d)/(e) (full re-render sweep required, not optional) + sb-SOW-23 section 6
  (naming the group-1/group-2 batching plan this SOW executes group 1 of) -- dispatched
  as stream bubble-fix-rerender-sweep-group1"
done_when: "the 6 remaining group-1 explicitly bubble-named fixtures (917, 918, 921, 955,
  957, 960 -- 981 already done by sb-SOW-23) are each re-rendered against the merged fix
  (36d010d1) at their own established ratio, produce a real non-corrupt mp4 + companion
  cover PNG on disk with real byte sizes, and at least 2 real frames per episode are
  extracted at IR-derived bubble-moment timestamps and visually inspected by this stream
  directly -- with any wide/multi-line bubble's outline and tail explicitly assessed for
  smoothness/proportionality, any short-bubble-only episode named honestly as a non-
  regression check rather than a fix-demonstration, and any residual defect surfaced
  prominently rather than folded into a clean report"
restaufwand: "group 2 (~13 lower-risk incidental-bubble episodes) is explicitly out of
  scope for this stream, named in sb-SOW-23 section 6 as separate/parallel follow-up
  dispatch work -- not executed here. A pre-existing, unrelated content bug (stale
  frameCaption text in 957-fixture-bubble-word-aware-wrap.md reading 'Episode 961' instead
  of 957, likely a leftover from the fix/fixture-numbering-collisions branch) was found
  and named but NOT fixed, per this stream's explicit brief not to touch episode source
  content outside the render-blocking case."
ledger:
  - claim: worktree-and-environment-bootstrap-clean
    state: SHIPPED
    commit: "ducktyper@36d010d1 (base, unmodified)"
    check: "fresh git worktree added off origin/main at 36d010d1 (which already contains
      the merged RULING-288 fix -- confirmed via grep for WOBBLE_MAX_PX/TAIL_W_FRAC/
      TAIL_W_MIN/TAIL_W_MAX in organicBubbleGeometry.ts, all present at the exact lines
      sb-SOW-23 documented). No other stream was touching the 6 target episode files
      (git status clean pre-render, ps aux showed zero concurrent processes referencing
      any of the 6 slugs). Bootstrap: npm install, npm run build -w @sa/brand, npm run
      content:gen, make link-media link-fonts link-compiled link-sfx, .env copied via
      plain filesystem cp from the primary worktree (never read by any tool -- .env stays
      on the deny list)."
    gate: "make hygiene-check (clean), all 4 standard gates below"
  - claim: all-4-gates-green-in-fresh-worktree
    state: SHIPPED
    commit: "ducktyper@36d010d1 (no source changes made by this stream)"
    check: "make hygiene-check -> hygiene OK. npm run typecheck -> zero error TS<n> across
      every workspace. make lint-ci -> ESLINT_STRICT=1 --max-warnings=0 exit 0 across every
      workspace. make test -> exit 0 (sa-agents 0 tests/pass-with-no-tests, sfx 20/20, studio
      100/100, render-remotion/voice no-tests-echo). Additionally ran
      packages/comic-primitives/src/organicBubbleBody.test.tsx directly: 52/52 green,
      matching sb-SOW-23's own report exactly -- confirms this worktree's copy of the fix
      is byte-identical to what was merged, not a stale or divergent checkout."
    gate: "make hygiene-check && npm run typecheck && make lint-ci && make test, all run
      fresh in this stream's own worktree post-bootstrap, pre-render"
  - claim: 6-episodes-rerendered-real-mp4-plus-cover-on-disk
    state: SHIPPED
    commit: "ducktyper@f2bcf328 (materialize artifacts; mp4/png binaries not committed,
      SA_MEDIA_ROOT-scoped per project convention, real files confirmed on disk below)"
    check: "make episode-render episode=<slug> ratio=9x16 for each of the 6 remaining
      group-1 fixtures, matching the ratio every prior render of these same fixtures used
      (5 of 6 had an existing 9x16_social.mp4 on disk to match against; 918 had no prior
      mp4 but matched its 5 siblings' established convention). All 6 exited 0 and produced
      BOTH a real h264 mp4 AND a companion cover PNG (the now-shipped covers-charter
      feature, expected and unrelated to this sweep): 917 (29.85s/10,635,317B),
      918 (25.75s/10,959,128B), 921 (52.86s/22,191,355B), 955 (53.25s/22,169,662B),
      957 (24.60s/9,451,585B), 960 (25.86s/10,176,166B) -- ffprobe-verified duration+size
      on every file, none zero-byte or truncated. Each mp4 immediately cp'd to a private
      scratchpad path right after its own render's exit-0, before starting the next
      render, following sb-SOW-23's own documented collision-safety discipline (no
      concurrent stream was observed touching these files this session, but the practice
      costs nothing and matches project precedent)."
    gate: "ffprobe -show_entries format=duration,size on all 6 real output files, run by
      this stream directly, not delegated"
  - claim: real-frame-extraction-and-visual-verification-all-6-episodes
    state: SHIPPED
    commit: "ducktyper@f2bcf328 (IR read to derive timestamps; frame PNGs are scratchpad-
      local, not committed, per this project's convention of not committing frame-check
      artifacts)"
    check: "Each episode's own .episode-cache/<slug>.ir.json read directly (not assumed)
      for its bubble-moment startMs/endMs entries, matching sb-SOW-23's own method. 14
      real frames extracted via ffmpeg -ss <midpoint> -frames:v 1 across the 6 episodes
      (2-3 each) and every one VIEWED directly by this stream (not delegated, not skipped).
      See section 2 below for the per-episode verdict. Summary: 917, 921, 955, 957, 960 each
      show at least one genuinely wide and/or multi-line bubble with a smooth, non-wavy
      outline and a small, distinct, proportionate tail (down-tail or side-tail) cleanly
      attached at the character -- no waviness, no blob-merge into the mouth observed in
      ANY of the 14 frames. 918 is placement-coverage content and every one of its 11
      bubble moments is genuinely short/single-line (max 19 chars) -- both frames viewed
      show clean tails but this is a non-regression check, not a fix-demonstration, and is
      named as such rather than overclaimed. 955's short bubble (47.95s, 'Nothing in my way
      this time.') directly answers Master's own open question from sb-SOW-23's merge note
      (a thin/hook-like tail concern on a short bubble in a DIFFERENT fixture, 981) -- 955's
      short-bubble tail here reads as a clean, distinct, proportionate small triangle, not
      a hook. No residual defect found in any of the 14 frames inspected."
    gate: "direct visual inspection of all 14 extracted PNG frames via the Read tool, this
      stream's own read, described concretely per-episode in section 2, not just 'looks
      fine'"
---

**Created:** 2026-08-17 · **Last-updated:** 2026-08-17 · **Status:** SHIPPED

# SB-SOW-24: Group-1 re-render sweep (RULING-288 closure, sb-SOW-23 section 6 plan)

## Section 0. Why this exists

RULING-288 section 1(d) requires, not merely permits, a full re-render sweep of every
bubble-containing episode once the wobble/tail-width fix landed. sb-SOW-23 (the fix's own
closing SOW, merged to ducktyper main at `36d010d1`) named the sweep plan in its own
section 6 without executing it, batching 20 total episodes into group 1 (7 explicitly
bubble-NAMED fixtures, highest value/risk) and group 2 (~13 lower-risk incidental-bubble
episodes). This stream, `bubble-fix-rerender-sweep-group1`, was dispatched to execute
group 1. One of the 7 (`981-fixture-matern-residual-channels`) was already re-rendered and
independently re-verified by both the fixing stream and Master per sb-SOW-23's own ledger
and merge note -- this SOW covers the remaining 6.

## Section 1. Setup

Per the spawn brief's explicit instruction, this stream did not work in the shared primary
worktree. A fresh worktree was created off `origin/main`:

```
git worktree add /Users/rodbot/code/zeroemployeeorg/ducktyper-bubble-fix-rerender-sweep-group1 \
  -b bubble-fix-rerender-sweep/group1 origin/main
```

`origin/main` was already at `36d010d1` (the merged fix) at worktree-creation time --
confirmed via `git log origin/main -1` and by directly grepping
`organicBubbleGeometry.ts` for `WOBBLE_MAX_PX`/`TAIL_W_FRAC`/`TAIL_W_MIN`/`TAIL_W_MAX`,
all present at the lines sb-SOW-23 documented. `git status --short` in both the shared
primary worktree and this stream's own fresh worktree, plus `ps aux` filtered on the 6
target slugs, confirmed no other stream was concurrently touching any of the 6 files this
SOW renders.

Bootstrap (identical gaps sb-SOW-23 already documented for a fresh worktree: no `.env`,
no `@sa/brand` dist, no `content-collections`, no `SA_Media` symlinks -- none of these are
copied by `git worktree add`): `npm install`; `npm run build -w @sa/brand`; `npm run
content:gen`; `.env` copied via a plain filesystem `cp` from the primary worktree (never
read by any tool -- reading `.env` stays on the deny list, and a filesystem `cp` between
worktrees is not a tool-mediated read); `make link-media link-fonts link-compiled
link-sfx` (the plain `npx dt link-*` commands fail with `SA_MEDIA_ROOT not set` outside
`make` because the Makefile, not the shell, sources `.env` via `include .env` -- routed
through `make` instead once this was confirmed).

## Section 2. The 6 episodes -- what was rendered and what was seen

For each: ratio matched to what every PRIOR render of that same episode used (5 of 6 had
an existing `<slug>_9x16_social.mp4` on disk under `SA_Media/renders/episodes/<slug>/` to
match against directly; none had an explicit ratio in their `content/episodes/<slug>.md`
frontmatter). `918` had no prior mp4 (only a `midpoints/` dir) but matches its 5 siblings'
uniform `9x16_social` convention, which is this project's standing default for this
fixture family.

**917-fixture-speech-bubble-coverage** -- `make episode-render episode=917-fixture-speech-
bubble-coverage ratio=9x16` -> real mp4, 29.85s, 10,635,317 bytes (ffprobe-verified) +
cover PNG. IR has 12 bubble moments; the widest is a 51-char line that wraps to 2 lines
(`startMs=7820, endMs=11400`, mid=9610ms). Extracted 3 frames: 1330ms (short, single-line,
"Plain speech bubble." -- mid-typewriter but tail already visible: small, clean, distinct),
9610ms (the wide 2-line bubble, still typing), and 11000ms (same bubble, fully settled).
**The settled 11000ms frame is the clearest evidence in this whole sweep**: a complete
2-line bubble, smooth non-wavy outline throughout, small proportionate down-tail cleanly
attached at the mouth. No waviness, no blob. Short-bubble frame at 1330ms: also clean, non-
regression confirmed.

**918-fixture-bubble-placement-coverage** -- `ratio=9x16` -> real mp4, 25.75s, 10,959,128
bytes + cover PNG. This fixture's own 11 bubble moments are ALL short single-line placement
labels (max 19 chars, "Big head, same fit."), by design -- it exercises bubble PLACEMENT
(RULING-098 territory), not width/wrap. Extracted 2 frames (1150ms, 18430ms): both show
clean smooth outlines and small, cleanly-attached tails (one down-tail, one side-tail).
**Named honestly: this is a non-regression check only, not a wide-bubble fix-demonstration
-- this fixture has no wide/multi-line bubble content to demonstrate the fix on.**

**921-fixture-advanced-bubble-stress** -- `ratio=9x16` -> real mp4, 52.86s, 22,191,355
bytes + cover PNG. This is the actual stress fixture: 6 of its 13 bubble moments are a
93-char line that wraps across "several lines." Extracted 4 frames: 4500ms (bubble
partially visible, mid-typewriter), 14550ms (the SAME wide bubble, later in its own
window, both lines visible and settled -- smooth outline, small clean down-tail, no
waviness), 33230ms (a short spiky "Pow!" action-burst bubble -- a visually distinct shape
family, not the organic speech-bubble geometry this fix touches, included for completeness
but not part of the wobble/tail claim), and 45110ms (a dashed-outline "whispered" thought-
bubble variant, also a distinct shape family -- smooth scalloped outline, no waviness).
The 14550ms frame is the strongest wide-bubble evidence from this fixture.

**955-fixture-bubble-tail-attachment** -- `ratio=9x16` -> real mp4, 53.25s, 22,169,662
bytes + cover PNG. Contains the LONGEST bubble text in this sweep (224 chars, moments 3-4,
"Because you cannot walk a list..."). Extracted 3 frames: 19330ms and 34550ms (both wide,
multi-line, one down-tail one side-tail -- both smooth, clean, proportionate, no waviness,
no blob), and 47950ms, the SHORT single-line bubble "Nothing in my way this time." that
sb-SOW-23's Master's-note explicitly named as the concrete candidate for checking a
residual concern flagged on the UNRELATED `981` fixture (a thin, hook-like tail on ONE
short bubble there, not independently confirmed against a true pre-fix baseline). **This
is the direct answer to that open item**: 955's short bubble at 47950ms shows a clean,
distinct, proportionate small triangular tail -- not a thin hook. No residual defect
observed.

**957-fixture-bubble-word-aware-wrap** -- `ratio=9x16` -> real mp4, 24.60s, 9,451,585 bytes
+ cover PNG. All 4 bubble moments are 62-82 char lines that wrap 2-3 lines by design (this
fixture exercises word-aware wrap itself, sb-SOW-22's own territory, layered under this
sweep). Extracted 2 frames (2630ms, 13170ms): both wide, multi-line, smooth non-wavy
outlines, clean proportionate tails. **One incidental, pre-existing, OUT-OF-SCOPE finding
named here per the spawn brief's instruction to name such things separately rather than
fold them in**: the in-frame `frameCaption` reads "Episode 961 - Bubble Word-Aware Wrap"
in both extracted frames, not "Episode 957". Checked directly: `content/episodes/957-
fixture-bubble-word-aware-wrap.md` frontmatter `id: "957"` is correct and matches the
filename, slug, and the exact `episode=957-fixture-bubble-word-aware-wrap` argument this
stream rendered; only a stray `frameCaption: "Episode 961 ..."` string at line 93 of that
same file is stale (the file's own body also references a leftover `961-fixture-...`
command example at lines 44-45) -- almost certainly a residual from the unrelated
`fix/fixture-numbering-collisions` branch visible elsewhere in this repo's worktree list.
This is a cosmetic content bug, unrelated to bubble geometry, and was NOT fixed here per
this stream's explicit brief not to touch episode source content outside a render-blocking
case -- named plainly instead.

**960-fixture-bubble-notation-spoken-form** -- `ratio=9x16` -> real mp4, 25.86s, 10,176,166
bytes + cover PNG. 4 bubble moments, 45-55 chars each, containing inline math notation
($Q$, $x^2$, $K$ $\top$). Extracted 2 frames (8430ms, 19090ms): both wide-ish 2-line side-
tail bubbles, smooth outlines, clean proportionate tails cleanly attached to the head. No
waviness, no blob.

**No residual defect was found in any of the 14 frames inspected across all 6 episodes.**
Every wide/multi-line bubble sampled shows a smooth outline and a distinct, proportionate
tail; every short-bubble-only case (918, plus 955's own short moment) shows a clean tail
with no regression from the fix.

## Section 3. Gates

All 4 run fresh in this stream's own worktree, against unmodified `36d010d1` (no source
code touched by this stream):

- `make hygiene-check` -> `hygiene OK -- no stray cache or test-corpus directories`
- `npm run typecheck` -> clean, zero `error TS<n>` across every workspace
- `make lint-ci` -> exit 0, `ESLINT_STRICT=1 --max-warnings=0` clean across every workspace
- `make test` (full repo) -> exit 0 across all workspaces with tests
- Additionally, `npx vitest run packages/comic-primitives/src/organicBubbleBody.test.tsx`
  run directly: 52/52 green, confirming this worktree's copy of the fix matches what
  sb-SOW-23 shipped exactly, not a stale checkout

No regression from this stream's own worktree setup; all gates were already green per
sb-SOW-23's own report and remain green here.

## Section 4. What was NOT done (explicit, per the spawn brief)

- `packages/comic-primitives/src/organicBubbleGeometry.ts` was read (to confirm the fix's
  presence) but never edited. Zero source code changes in this stream.
- Group 2 (~13 lower-risk incidental-bubble episodes) was not attempted -- named in sb-
  SOW-23 section 6 as separate/parallel follow-up dispatch work, out of scope here.
- The stale `frameCaption` content bug in `957-fixture-bubble-word-aware-wrap.md` (section
  2 above) was found but not fixed -- named as a separate, incidental, out-of-scope finding
  per the spawn brief's explicit instruction not to fold unrelated fixes silently into this
  sweep.

## Section 5. Commit and governance

**This SOW's `commit:` is legitimately not a fresh feature commit.** No source code
changed. One commit, `ducktyper@f2bcf328`, was made in this stream's own worktree
(branch `bubble-fix-rerender-sweep/group1`, based on `origin/main`'s `36d010d1`) to
materialize the regenerated IR/props/audio-report cache output that `make episode-render`
produces as a side effect for each of the 6 episodes -- matching this project's
established convention (`packages/assets/public/episodes/*.ir.json` and
`.episode-cache/*` are tracked, not gitignored, confirmed via `git ls-files` before
committing; sb-SOW-23's own `ddf42e0f` did the identical thing for its one fixture). An
incidental, unrelated `package-lock.json` lockfile drift (a workspace dependency edge
already true in `package.json` but not yet reflected in the lockfile, surfaced by a plain
`npm install`) was deliberately left uncommitted -- noise unrelated to this stream's scope,
not a meaningful artifact. The rendered `.mp4`/`.png` binaries themselves are not
committed, per this project's standing `SA_MEDIA_ROOT`-scoped convention (same as sb-SOW-
23); their real presence and byte sizes are recorded directly in this SOW's ledger and
section 2 instead.

Filed under `projects/ducktyper/sow/speechbubble/`, continuing the active `sb-SOW-` chain
(this is `sb-SOW-24`, the next number after `sb-SOW-23`, confirmed by directory listing
before filing). Citing RULING-288 (section 1(d)/(e), the sweep mandate) and sb-SOW-23
section 6 (the group-1/group-2 batching plan this SOW executes group 1 of) as
authorization. `last_head_sow_repo: PLACEHOLDER_COMMIT` -- this SOW is not yet committed
to the governance repo as of its own writing; a Master lands both this SOW's own commit
and (if desired) merges the work-repo branch via the standard ritual.
`last_head_work_repo: f2bcf32877261dcccb3f1fc2a86d229f333d527c` is real -- confirmed via
`git log -1` in this stream's own worktree immediately before filing.

— bubble-fix-rerender-sweep-group1 stream (AGENT, RULING-206), 2026-08-17
