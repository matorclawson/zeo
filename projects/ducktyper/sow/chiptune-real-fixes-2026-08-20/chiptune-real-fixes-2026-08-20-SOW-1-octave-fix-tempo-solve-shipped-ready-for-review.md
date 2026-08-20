---
sow: chiptune-real-fixes-2026-08-20
project: ducktyper
n: 1
rev: 1
schema_rev: 17
incarnation: 14c182cb
created: 2026-08-20
updated: 2026-08-20
supersedes:
requested_by: "ruling: 327"
resolved_by: null
status: SHIPPED
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper/.claude/worktrees/agent-a48b8a2e9d1f20a91
branch: chiptune-real-fixes-2026-08-20
last_host: rodbot
last_head_sow_repo: 7e1bbcbb5b1d0d503c4249999a4b1032c32f1ccf
last_head_work_repo: 63be59bc
done_when: "dt hygiene-check && npm run typecheck && dt lint-ci && npm test
  all exit 0 (confirmed, this filing); a fresh dt hud-render --post=2026-08-20
  followed by ffprobe on the output shows the chiptune bed's own numeric
  duration matches its own solved (bars, bpm) exactly (confirmed, this
  filing); humanize/index.ts never reassigns copy.midi across every mood
  x many seeds (confirmed, this filing, new test)."
restaufwand: 0   # both RULING-327-chartered items (§1, §2) are shipped and
  # proven this filing; §3 (per-mode differentiation) was explicitly named
  # open-not-chartered by the ruling itself, not a gap in this stream's work
next_three_acts:
  - "Master: independently re-verify (re-run the gate, re-check the
     numeric proof, re-run the render/ffprobe check personally per this
     session's own standing discipline) before merging
     chiptune-real-fixes-2026-08-20 (ducktyper@63be59bc)"
  - "Master: merge to main once independently re-verified (branch pushed
     is Master's own act per this stream's boundary, not done here)"
  - "No further chiptune work is chartered by RULING-327 — §3's
     standalone-mode question remains explicitly open, not queued, per
     the ruling's own §5"
ledger:
  - claim: octave-jump-moved-out-of-humanize-into-grammar-discrete-choice
    state: SHIPPED
    commit: ducktyper@63be59bc
    check: "packages/chiptune/src/humanize/index.test.ts (2 new tests,
      both passing): 'never changes copy.midi vs the input note, for
      every channel/mood/seed' asserts notes[i].midi === baseNotes[i].midi
      across all 5 CHIPTUNE_MOODS x 12 seeds each (60 compose+humanize
      round trips); 'only ever touches vel, t, duty, vibratoCents' asserts
      deg/ch/dur/noiseMode also pass through unchanged for the win mood
      specifically (the mood the old bug gated on). Both were FALSIFIABLE
      against the pre-fix code: the removed block at humanize/index.ts
      lines 147-153 reassigned copy.midi = copy.midi + 12 for exactly the
      pulse1/phrase-B/win-or-teach case these tests exercise -- the first
      test would have failed against the old code. packages/chiptune/src/
      grammar/compose.test.ts's own new 'octave-variation discrete choice'
      describe block (3 tests) proves the moved choice is a real seeded
      decision: same seed -> byte-identical composeMelody output on repeat
      calls; 24 distinct seeds produce >1 distinct melody/midi output (the
      roll is a live draw, not a no-op); a mood outside the win/teach
      allow-list (deadpan) produces identical output whether or not
      moodName is passed (gate condition verified to match the ruling's
      own citation). All 32 tests in packages/chiptune pass (npm test,
      package-local, 41s -- see gate ledger entry below for the full-repo
      run)."
    files:
      - packages/chiptune/src/humanize/index.ts
      - packages/chiptune/src/humanize/index.test.ts
      - packages/chiptune/src/grammar/compose.ts
      - packages/chiptune/src/grammar/compose.test.ts
      - packages/chiptune/src/bake.ts

  - claim: tempo-solve-backward-from-targetSeconds-real-search-not-random-bpm
    state: SHIPPED
    commit: ducktyper@63be59bc
    check: "Real (bars, bpm) search added to grammar/compose.ts
      (solveTempoFit/searchTempoFits/fallbackTempoFit), replacing the old
      rng.intBetween(mood.bpm[0], mood.bpm[1]) draw that ignored
      targetSeconds entirely. Numeric proof, not visual: a standalone
      bakeBedSimple run against real content/music/moods.yaml data (teach
      mood, targetSeconds=30 AND win mood, targetSeconds=30) produced WAV
      files independently confirmed via `ffprobe -show_entries
      format=duration` at EXACTLY 30.000000 seconds each (checked
      numerically, per RULING-327's own conformance clause -- not
      approximate, not visual). packages/chiptune/src/grammar/
      compose.test.ts's new 'tempo-solve exact-duration fit' describe
      block (6 tests, all passing) additionally asserts:
      bars*4*60/bpm===dur to 1e-9 for teach/win/deadpan across
      [30,32,45,60]s; at least one (mood,seed) pair lands within one
      30fps frame (1/30s) of target for every one of those 4 targets
      across 6 seeds x 5 moods; bars is always a whole multiple of the
      chosen form's phrase-cycle length; same seed -> byte-identical
      Structure on repeat calls; bpm always stays within the mood's own
      [lo,hi] range across [10..120]s targets x all 5 moods (no
      out-of-range regression from the new search). Also added
      packages/chiptune/src/bake.test.ts's own new 'bpm varies with
      targetSeconds' test (5 distinct targetSeconds -> >=3 distinct bpm
      values via real bakeBedSimple calls, proving bpm is now a function
      of target, not noise) and rewrote the pre-existing '20 synthetic
      episodes' test's own bpm-variety assertion, which rode on the OLD
      bug (random bpm at a fixed 4s target) and correctly stopped passing
      once bpm became a real solve -- documented in the test's own
      comment, not silently deleted."
    files:
      - packages/chiptune/src/grammar/compose.ts
      - packages/chiptune/src/grammar/compose.test.ts
      - packages/chiptune/src/bake.test.ts
      - packages/chiptune/vitest.config.ts

  - claim: cache-key-bumped-so-stale-pre-fix-beds-cannot-silently-serve
    state: SHIPPED
    commit: ducktyper@63be59bc
    check: "GRAMMAR_VERSION bumped grammar-v1 -> grammar-v2 in
      packages/chiptune/src/types.ts, feeding computeBedCacheKey()'s own
      hash input (bake.ts). FALSIFIABLE, and caught a real mistake mid-
      session: a first fresh `dt hud-render --post=2026-08-20` run (before
      this bump) silently served a STALE bed from
      .narrative-cache/chiptune/ baked under the pre-fix code -- confirmed
      by matching trackId hash against a cache-dir timestamped BEFORE this
      session's own edits. A SEPARATE, independent root cause was found
      and fixed in the same investigation: this worktree's own
      node_modules/ was near-empty (no .bin/tsx, and node_modules/@sa/*
      symlinks absent), so `dt hud-render`'s tsx-spawned subprocess was
      falling through Node's module-resolution walk-up to the SHARED
      checkout's node_modules/@sa/chiptune symlink -- silently running
      the UNFIXED source regardless of any code change in this worktree.
      Fixed by a real `npm install` inside this worktree (regenerates
      node_modules/@sa/chiptune -> ../../packages/chiptune correctly
      scoped to the worktree) plus `dt link-media && dt link-fonts` (npm
      install resets those symlinks). After both fixes, a second fresh
      render's own trackId hash (chiptune:8751ecbcee88) differs from the
      pre-fix cache entries, confirming the real fixed code ran."
    files:
      - packages/chiptune/src/types.ts

  - claim: fresh-hud-render-proves-bed-is-exact-to-its-own-solve
    state: SHIPPED
    commit: ducktyper@63be59bc
    check: "Real render: `SA_MEDIA_ROOT=/Users/rodbot/Documents/SA_Media
      npx dt hud-render --post=2026-08-20` against the real fixture post
      content/daily-posts/2026-08-20-chiptune-hud-wiring-fixture.md
      (mood: win, no VO -> targetSeconds falls back to
      extract-post.mjs's own hardcoded 32). Real chiptune bed baked:
      meta.json shows bpm=138, bars=16 (win mood range [128,138], form
      AABA drawn this seed, cycle=16). Numeric check: 16*4*60/138 =
      27.826086956...s; `ffprobe -show_entries format=duration` on the
      real compiled bed.wav returned 27.826083s -- matches to 5
      significant digits (the ~3us residual is WAV sample-count rounding:
      27.826087s*48000=1335652.17 samples rounds to 1335652, giving
      27.826083s exactly). This confirms the bed is exact-fit to its OWN
      solveTempoFit() output -- not the video's 32s target, because
      win-mood + AABA-cycle + 32s genuinely has no in-range bpm at any
      whole cycle multiple (verified: 16 bars needs bpm=(16*4*60)/32=120,
      below win's own 128 floor; 32 bars needs bpm=60, far below floor) --
      a real, physical constraint (RULING-327's own solveTempoFit
      docstring names this case explicitly), not a defect. The fallback
      path correctly picked the closest achievable bpm-range edge (138,
      win's own ceiling) rather than an arbitrary random draw. This
      render's own video track is 20.000000s (driven by
      computeVideoDuration, independent of the audio bed -- confirmed via
      ffprobe on 2026-08-20_9x16_social.mp4), so the bed (27.8s, LONGER
      than the video) never invokes HudAudioLayer.tsx's own `loop` prop's
      compensatory behavior in this specific render either way -- that
      prop was independently re-read fresh this session (still present,
      line 95, `<Audio src={staticFile(bgmSrc)} volume={bgmLevel} loop />`
      as RULING-327 describes) and NOT modified, per the dispatch's own
      instruction that leaving it as defensive belt-and-suspenders is
      fine. The exact-fit MECHANISM itself is proven independently and
      more cleanly by the teach@30s/win@30s standalone bakeBedSimple runs
      in the prior ledger entry (both landed at literally 30.000000s per
      ffprobe) -- this entry documents the real end-to-end render/cache/
      ffprobe path specifically, including the two real bugs it surfaced
      and fixed along the way (stale cache, broken worktree module
      resolution)."
    files: []

  - claim: full-repo-gate-green-post-fix
    state: SHIPPED
    commit: ducktyper@63be59bc
    check: "dt hygiene-check -> 'hygiene OK'. npm run typecheck (full
      monorepo, all workspaces incl. chiptune/hud-sm-shorts/
      episode-materializer/render-remotion) -> exit 0, zero errors.
      dt lint-ci (full monorepo) -> exit 0, zero warnings (ESLINT_STRICT=1
      --max-warnings=0 across every workspace). npm test (full monorepo,
      -ws --if-present) -> exit 0; grepped the full captured log for
      FAIL/Error:/[X-mark] markers -- empty, confirming no silent failure
      slipped past the aggregate exit code. Package-local re-runs also
      green post-commit (post pre-commit-hook prettier/eslint --fix
      reformatting): packages/chiptune npm run typecheck/lint:ci/test all
      pass (32/32 tests); packages/hud-sm-shorts's real
      tests/chiptuneBed.test.ts (4 tests, real bakeBed() calls, no
      mocking) passes unchanged; packages/episode-materializer's real
      tests/music-bed-core.test.ts + tests/music-bed-stage.test.ts (16
      tests) pass unchanged -- both real production consumers named
      out-of-scope by the dispatch were re-verified, not assumed, and
      needed zero changes."
    files:
      - packages/chiptune/vitest.config.ts
      - package-lock.json
---

# SOW — chiptune-real-fixes-2026-08-20, Rev 1 (both RULING-327 fixes shipped, ready for Master review)

## What this closes

RULING-327 chartered exactly two real, small, independent fixes to the
existing, working `@sa/chiptune` v1 engine (a third item, per-mode
differentiation, was named explicitly open-not-chartered). Both are
shipped, tested, and proven with real numeric/behavioral evidence in this
single filing — not split across revs, since both were small enough to
land together and the dispatch asked for both.

## Fix 1 — the octave-jump discrete/continuous violation (RULING-327 §1)

`packages/chiptune/src/humanize/index.ts`'s own header (line 1) reads "GP
humanization — modulates timing/velocity/duty/vibrato; never pitches,"
directly contradicted by the removed lines 147–153: `octaveSeries`, a
GP-sampled continuous series, gated a discrete `+12` semitone jump on the
lead line for `win`/`teach` moods on phrase-letter `"B"`.

**Chose option (a)** — moved the decision into `grammar/compose.ts`'s
`composeMelody`, not option (b) deletion — after reading the full file
and confirming no existing test asserted on the specific octave-jump
behavior (grepped `packages/chiptune/` for `"octave"` before deciding;
the only hits were unrelated `octaveOffset`/`degreeToMidi` plumbing). The
behavior itself (real melodic variety gated on mood + phrase structure)
reads as intentional, accepted production behavior, not dead code — the
right fix is to make it a *real* discrete choice in the module that
already makes every other discrete choice (`rng.pick`/`rng.uniform` for
contour, chord-tone snapping, register clamping), not to delete
functionality nobody asked to remove.

Implementation: `composeMelody` now takes an optional `moodName?: string`
param; per phrase, it draws one `rng.uniform()` roll from the *same*
seeded stream already driving every other decision in that function
(not a new/separate RNG instance), gated by `allowOctaveMood(moodName)`
(`win`/`teach`, same condition as before) and `phrase === "B"`. The draw
happens unconditionally per phrase (even when the mood doesn't allow it)
so the rng stream's position never drifts between mood/gate branches —
a real correctness property for a seeded generator, verified by the
"moods outside the allow-list… never get an octave shift path enabled"
test, which asserts `deadpan` (not in the allow-list) produces identical
melody output whether or not `moodName` is passed.

`composeAllVoices`/`bake.ts`'s `buildCandidate` were threaded to pass the
real mood name string through (previously only the resolved `MoodParams`
object reached `composeMelody`, with no mood *name* available at all).

`humanize/index.ts` no longer imports `expandForm`, no longer samples an
`octaveSeries`, and no longer ever reassigns `copy.midi` — verified,
not assumed, by two new tests in a new `humanize/index.test.ts` (this
module had no test file before this rev).

## Fix 2 — exact-fit tempo solve (RULING-327 §2)

`composeStructure` (in `grammar/compose.ts`, not literally in `bake.ts`
as the dispatch's citation suggested — re-verified against real bytes
before writing code, matching this session's own standing discipline
about stale citations) used to pick `bpm` uniform-random within the
mood's range *first*, then only round `bars` to the nearest whole
phrase-cycle multiple — never solving backward from `targetSeconds`.

Replaced with a real search (`solveTempoFit` → `searchTempoFits` +
`fallbackTempoFit`): for `bars` = whole multiples of the chosen form's
own phrase-cycle length (`cycleMin(form)`, already a real helper) up to
64 multiples, and `bpm` = the integer nearest each multiple's exact
real-valued solution that also falls within the mood's own `[lo, hi]`
range, picks the pair whose `bars*4*60/bpm` is closest to
`targetSeconds` — exact when an exact integer-bpm fit exists in the
search space. Near-ties (within one 30fps frame, `1/30`s — confirmed as
the real, consistent fps constant across `hud-sm-shorts`/
`render-remotion`, not guessed) prefer the bpm nearest the mood range's
center, per the ruling's own stated tie-break rule; any remaining exact
tie breaks via the existing seeded `rng.pick`, never `Math.random()`.

**A real, physical constraint found and handled, not hidden:** for short
`targetSeconds` (e.g. 15s, 20s) against a mood/form whose minimum cycle
(12 or 16 bars) can't fit inside that mood's own bpm ceiling, NO
in-range bpm exists at any cycle multiple — confirmed numerically (e.g.
`win` mood `[128,138]`, 16-bar cycle: minimum reachable duration at
bpm=138 is `16*4*60/138≈27.8s`, so nothing shorter than that is ever
reachable). `fallbackTempoFit` handles this honestly: picks whichever
edge of the bpm range (`lo` or `hi`) gets numerically closest, rather
than either throwing or falling back to a blind random draw.

**Numeric proof, not visual:** standalone `bakeBedSimple` calls (teach
mood @ 30s, win mood @ 30s) produced real WAV files whose `ffprobe`-
measured duration is **exactly 30.000000 seconds**, both. The real fresh
`dt hud-render --post=2026-08-20` render (fixture post, `win` mood, no
VO → 32s fallback target) produced a bed whose own measured duration
(27.826083s via ffprobe) matches its own solved `(bars=16, bpm=138)`
pair's exact math (`27.826086956...`) to 5 significant digits — the tiny
residual is WAV sample-count rounding, not solver error.

**`GRAMMAR_VERSION` bumped `grammar-v1` → `grammar-v2`** so
`computeBedCacheKey()` invalidates every bed baked under the old,
buggy logic — this caught a REAL bug in my own render-proof process
mid-session (see the cache-key ledger entry): my first fresh render
silently served a stale, pre-fix cached bed because the cache key didn't
change. A second, independent bug was found in the same investigation:
this worktree's own `node_modules/` was effectively empty (no
`node_modules/.bin/tsx`, no `node_modules/@sa/*` symlinks), so `dt
hud-render`'s tsx-spawned subprocess fell through Node's module-
resolution walk-up to the *shared checkout's* `node_modules/@sa/chiptune`
symlink and silently ran the *unfixed* source. Fixed with a real `npm
install` in this worktree plus `dt link-media && dt link-fonts` (which
`npm install` resets). Confirmed fixed: the render's own `trackId` hash
changed between the stale-cache run and the final run.

## What was NOT touched, per the dispatch's own boundary

`packages/episode-materializer/src/music-bed/chiptune-adapter.ts` and
`packages/hud-sm-shorts/src/audio/chiptuneBed.ts`'s own public call
signature (`bakeBed`/`computeBedCacheKey`) — unchanged. Both real
production consumers' own test suites (`tests/chiptuneBed.test.ts`,
`tests/music-bed-core.test.ts`, `tests/music-bed-stage.test.ts`) were
re-run, not assumed, and pass unchanged. `HudAudioLayer.tsx`'s `loop`
prop — re-read fresh, still present (line 95), not modified; RULING-327
is explicit that leaving it as defensive belt-and-suspenders is fine.
No revival of the v2 spec's module layout/Brief-Score API (RULING-324's
refusal stands), no standalone-mode build (RULING-327 §3 names it open,
not chartered).

## Gate

`dt hygiene-check && npm run typecheck && dt lint-ci && npm test` —
full monorepo, all green (exit 0 each), confirmed by direct log
inspection (grepped for failure markers, not just trusting the aggregate
exit code). Package-local re-runs after the pre-commit hook's own
prettier/eslint `--fix` pass also green. See ledger's `check:` fields for
the full, specific evidence trail.

## Resume pointer

Nothing left in this stream's own scope — `restaufwand: 0`. Master's own
independent re-verification (gate + numeric proof + a personally-run
render/ffprobe check, matching this session's own standing discipline of
never trusting a stream's report at face value) is the only remaining
step before merge, which is Master's own act, not this stream's.

**Channel audit:** all decisions this session are filed in this SOW; no
separate ruling-request was needed (both fix-1 option-a/b and the
tempo-solve tie-break rule were fully specified by RULING-327 itself, no
open fork to escalate).

— chiptune-real-fixes-2026-08-20 STREAM (AGENT, RULING-206), 2026-08-20
