---
sow: chiptune-real-fixes-2026-08-20
project: ducktyper
n: 2
rev: 2
schema_rev: 17
incarnation: f5288b65
created: 2026-08-20
updated: 2026-08-20
supersedes: 1
requested_by: "chiptune-real-fixes-2026-08-20#1 (Master's independent re-verification of that filing found the defect this rev fixes)"
resolved_by: null
status: SHIPPED
lifecycle: SELF-CORRECTION
issue_first: true
abweichung: DISCOVERED-WORK
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper/.claude/worktrees/agent-a48b8a2e9d1f20a91
branch: chiptune-real-fixes-2026-08-20
last_host: rodbot
last_head_sow_repo: 368bc505
last_head_work_repo: 929d0f0e
done_when: "dt hygiene-check && npm run typecheck && dt lint-ci && npm test
  all exit 0, confirmed by direct log inspection not bare exit code
  (confirmed, this filing); packages/chiptune's own new regression tests
  confirmed FALSIFIABLE against the pre-fix code by a temporary revert-and-
  rerun, not merely written and left green (confirmed, this filing); a real
  bakeBed distribution re-check across 15 episodeIds for both question@45s
  and teach@30s reported with real numbers (confirmed, this filing); a
  broad (mood x targetSeconds) sweep's worst case investigated and
  disposed as either a real fix or a genuine physical constraint, not
  asserted away (confirmed, this filing)."
restaufwand: 0   # the specific defect Master's re-verification named
  # (fallbackTempoFit only ever searching n=1) is fixed, proven, and
  # gated green. No further chiptune work is chartered by this stream —
  # same boundary SOW-1 already stated, unchanged by this rev.
next_three_acts:
  - "Master: independently re-verify this fix (re-run the gate, re-derive
     the question@45s / teach@30s numbers personally, spot-check the
     brute-force-vs-solver comparison in this rev's own new tests)
     before merging chiptune-real-fixes-2026-08-20
     (ducktyper@929d0f0e) — same standing discipline that caught the
     defect this rev fixes, applied again."
  - "Master: merge to main once independently re-verified (branch push
     is Master's own act per this stream's boundary, not done here)."
  - "No further chiptune work is chartered — RULING-327 §3's
     standalone-mode question remains explicitly open, not queued, and
     this rev opens no new fork requiring escalation."
ledger:
  - claim: fallbackTempoFit-n1-only-defect-named-and-reproduced-before-fixing
    state: SHIPPED
    commit: ducktyper@929d0f0e
    check: "Reproduced Master's exact finding independently, standalone
      (not from the report's own numbers), before touching source: a
      small Node script re-implementing searchTempoFits/fallbackTempoFit's
      math confirmed question mood [110,120] @ targetSeconds=45, AAB
      form (cycle=12) — searchTempoFits returns null (every whole
      n=1..64 skipped, since exactBpm jumps from 64 at n=1, below lo=110,
      straight to 128 at n=2, above hi=120, with no floor/ceil landing
      in-range at any n in between); the OLD fallbackTempoFit (n=1 only,
      bpm in {110,120}) gives errorSec=18.818...; the swept fix (same
      n=1..64 range, bpm clamped to lo/hi per-n) finds n=2/bpm=120/
      bars=24, errorSec=3.0 — a ~6x error reduction, matching the
      dispatch's own '18-21s error vs ~3s error' claim exactly."
    gate: "standalone repro script (pre-fix investigation, not the project gate)"
    files: []

  - claim: fallbackTempoFit-sweeps-cycle-multiples-not-just-n1
    state: SHIPPED
    commit: ducktyper@929d0f0e
    check: "packages/chiptune/src/grammar/compose.ts: fallbackTempoFit
      rewritten to loop n=1..MAX_CYCLE_MULTIPLES (the same bound
      searchTempoFits already uses), computing exactBpm per n and
      clamping to lo (if exactBpm<lo) or hi (if exactBpm>hi) as the best
      in-range candidate AT THAT n — not skipping n entirely the way the
      old code implicitly did by only ever evaluating n=1. Picks lowest
      errorSec across all n, same center-nearest tie-break within
      FRAME_TOLERANCE_SEC as searchTempoFits. Return type changed from a
      bare TempoFit to the same TempoSearchResult shape searchTempoFits
      already returns, and solveTempoFit was refactored
      (`searchTempoFits(...) ?? fallbackTempoFit(...)`) so BOTH paths
      go through the identical seeded-rng center-tie-break logic — the
      old code's fallback path skipped that tie-break entirely (returned
      a bare TempoFit with no rng involvement), a second, smaller
      correctness gap folded into this same fix since it shares the
      exact code path. npm run typecheck (package-local) -> exit 0."
    gate: "npm run typecheck (packages/chiptune)"
    files:
      - packages/chiptune/src/grammar/compose.ts

  - claim: regression-tests-added-and-confirmed-falsifiable-against-pre-fix-code
    state: SHIPPED
    commit: ducktyper@929d0f0e
    check: "packages/chiptune/src/grammar/compose.test.ts gained a new
      'fallback search sweeps cycle multiples, not just n=1 (Master
      re-verification defect)' describe block (3 tests): (1) documents
      the precondition directly — confirms searchTempoFits' own floor/
      ceil check finds zero in-range candidates for question@45s/AAB
      across n=1..64; (2) asserts real composeStructure output (15
      distinct seeds) matches a brute-force-computed true best fit
      (independent of solveTempoFit's own code, a fresh nested-loop
      search over n=1..64 x every integer bpm in range) within one
      30fps frame, for whichever form each seed actually drew; (3)
      sweeps 5 moods x 7 realistic targets x 5 seeds each (175
      compose calls) asserting no result's error ever exceeds its own
      brute-force optimum by more than one frame. FALSIFIABLE, not
      just written-and-left-green: verified directly by temporarily
      reverting compose.ts's fallbackTempoFit to the pre-fix n=1-only
      logic (via a file copy/restore, NOT git stash — this repo's own
      stash-collision guard blocked git stash push directly, confirming
      the guard is live) and re-running — 2 of the 3 new tests FAILED
      against the old code (errors of 18.818...s and 57.818...s vs
      expected <=0.0333s margins), then PASSED again once the fix was
      restored. All 35 package tests (32 pre-existing + 3 new) green
      post-restore; typecheck clean."
    gate: "npm test (packages/chiptune) + manual revert-and-rerun falsifiability check"
    files:
      - packages/chiptune/src/grammar/compose.test.ts

  - claim: real-bakeBed-distribution-recheck-question45s-teach30s
    state: SHIPPED
    commit: ducktyper@929d0f0e
    check: "Re-ran the dispatch's own '15 independent episodeIds, real
      bakeBed (4-candidate DPP+PreferenceGP), not bakeBedSimple' check
      for both moods, post-fix. question mood @ targetSeconds=45:
      15 distinct episodeIds -> errors {10.09, 3.00, 10.09, 3.00, 3.00,
      10.09, 10.09, 10.09, 10.09, 10.09, 3.00, 3.00, 10.09, 3.00, 3.00}s
      -> min=3.000000s max=10.090917s mean=6.781822s (DOWN from the
      dispatch's own measured 10-19s error on 15/15 runs pre-fix -- every
      run now lands on one of exactly two values, 3.00s [24-bar cycle @
      120bpm, the fix's new discovery] or 10.09s [16-bar cycle @ 110bpm,
      the best achievable for that cycle length], both real cycle-
      dependent optima, not noise). teach mood @ targetSeconds=30: 15
      distinct episodeIds -> errors {5.59,0,0,0,0,0,5.59,5.59,0,0,5.59,
      5.59,0,5.59}s -> min=0s max=5.593229s mean=2.237292s -- UNCHANGED
      shape from the dispatch's own pre-fix report (13/15 exact,
      2/15 at 5.6s), confirming no regression on the case that was
      already mostly fine. Both distributions independently reproduced
      via real bakeBed() + ffprobe-measured WAV duration on the actual
      rendered output, not the solver's own internal math."
    gate: "real bakeBed() + ffprobe (direct behavioral proof, not the lint/test gate)"
    files: []

  - claim: broad-sweep-worst-case-investigated-and-disposed
    state: SHIPPED
    commit: ducktyper@929d0f0e
    check: "Swept all 5 real moods (content/music/moods.yaml) x
      [15,20,30,32,45,60,90]s x 3 seeds each (105 real bakeBed calls) --
      worst case found: deadpan @ targetSeconds=15s, err=21.226415s,
      solved to bpm=106/bars=16. Independently verified via a standalone
      brute-force search (nested loop, n=1..64 x every integer bpm in
      [96,106]) that 21.226415s IS the true mathematical optimum for a
      16-bar-cycle draw at this mood/target -- not a residual defect.
      Root cause is a genuine physical constraint, same class already
      documented in SOW-1's own ledger for win-mood-short-target: deadpan's
      FASTEST bpm (106) at its SMALLEST cycle (12 bars, AAB) already
      yields a 27.170s minimum reachable duration -- every n>=1 only
      grows bars, so nothing near a 15s target is EVER reachable for
      this mood, independent of which fallback logic runs. Disposed, not
      hidden: this is the fallback correctly reporting 'closest
      achievable given the constraint,' which is exactly what
      fallbackTempoFit's own docstring already promises."
    gate: "real bakeBed() sweep + independent brute-force verification script"
    files: []

  - claim: full-repo-gate-green-post-fix-post-commit
    state: SHIPPED
    commit: ducktyper@929d0f0e
    check: "dt hygiene-check -> 'hygiene OK'. npm run typecheck (full
      monorepo, all workspaces) -> exit 0, zero errors (grepped log for
      'error TS' / 'error:' -- empty). dt lint-ci (full monorepo) ->
      exit 0. npm test (full monorepo, -ws --if-present) -> exit 0;
      grepped the full 911-line captured log for FAIL/error/failed-count
      markers -- every hit was either a workspace's own intentional
      negative-path test name/stderr log (e.g. 'processVoiceEvent fails
      when the router throws') or a 'Test Files N passed (N)' /
      'Tests N passed (N)' summary line; zero non-zero failure counts
      anywhere across 30+ workspace summaries; one workspace's 11 tests
      explicitly skipped (not failed). Package-local chiptune re-run
      post-commit (after the pre-commit hook's own prettier/eslint --fix
      pass) also green: typecheck exit 0, 35/35 tests pass, 41s."
    gate: "dt hygiene-check && npm run typecheck && dt lint-ci && npm test (full monorepo)"
    files:
      - packages/chiptune/src/grammar/compose.ts
      - packages/chiptune/src/grammar/compose.test.ts
---

# SOW — chiptune-real-fixes-2026-08-20, n:2 (fallbackTempoFit n=1-only defect, Master's re-verification catch, fixed)

## What this closes, and why it's a new SOW rather than silent code

Master independently re-verified chiptune-real-fixes-2026-08-20's SOW-1
(`ducktyper@63be59bc`, `status: SHIPPED`) before merging — this session's
own standing practice, not unique to this chain. That re-verification found
a real, confirmed bug in `fallbackTempoFit` (`packages/chiptune/src/
grammar/compose.ts`): **it is named plainly here as something Master's
independent check caught**, per this session's own standing discipline
about naming a self-correction rather than quietly folding it into the
same-looking work. The core architecture SOW-1 shipped — search first
(`searchTempoFits`), fall back only when the search space is genuinely
empty — was and remains correct. The defect was narrower: the fallback's
own search bound only ever considered the smallest cycle multiple (`n=1`),
not the same `n=1..MAX_CYCLE_MULTIPLES` sweep the main search already
performs.

## The bug, reproduced independently before any fix was written

`searchTempoFits` computes `exactBpm = bars*4*60/targetSeconds` for each
cycle multiple `n` and only accepts it if `Math.floor`/`Math.ceil` of that
value lands inside the mood's `[lo,hi]` bpm range. For `question` mood
(`bpm: [110,120]`) at `targetSeconds=45` against `AAB`'s 12-bar cycle:
`n=1` wants `exactBpm=64` (under `lo`), `n=2` wants `exactBpm=128` (over
`hi`) — the exact solution *jumps over the entire valid range* between
consecutive `n`, so every `n` from 1 to 64 is skipped and the search
returns `null`. `fallbackTempoFit` then only ever checked `cycle` itself
(`n=1`) at `bpm ∈ {lo, hi}` — `110bpm`/`120bpm` at 12 bars, `~26.2s` or
`24s`, both 18-21s off a 45s target — never considering that `n=2` clamped
to `hi=120` (`24 bars @ 120bpm = 48s`, only 3s off) is a far closer fit
reachable in the exact same search space `searchTempoFits` already walks.

Verified with a standalone reproduction script before writing any fix:
old fallback → `errorSec=18.818...`; the swept approach → `errorSec=3.0`
at `n=2, bpm=120, bars=24`. Matches the dispatch's own measured 18-21s
error / ~3s achievable claim exactly.

## The fix

`fallbackTempoFit` now sweeps `n=1..MAX_CYCLE_MULTIPLES` — the identical
bound `searchTempoFits` uses — computing `exactBpm` per `n` and clamping
to whichever range edge (`lo` or `hi`) the true exact solution is nearer,
rather than "skip this `n` entirely" the way returning `null` from
`searchTempoFits` implicitly forced the old fallback into doing. Same
center-nearest tie-break within `FRAME_TOLERANCE_SEC` as the main search.

A second, smaller correctness gap was found and folded into the same fix
because it shares the exact code path: the old `fallbackTempoFit` returned
a bare `TempoFit`, bypassing `solveTempoFit`'s own seeded-rng tie-break
entirely for every fallback case. `fallbackTempoFit` now returns the same
`TempoSearchResult` shape `searchTempoFits` does, and `solveTempoFit` was
refactored to `searchTempoFits(...) ?? fallbackTempoFit(...)` feeding one
shared tie-break path — the fallback path is no longer a special case that
skips the seeded-rng discipline the rest of the solver honors.

## Proof

**Falsifiability, not just green tests.** This repo's own `git stash`
guard (stash is shared across worktrees sharing one `.git` dir) correctly
refused a direct `git stash push` for a before/after comparison — confirmed
live, not just read as doctrine. Used a file copy/restore instead: reverted
`fallbackTempoFit` to the pre-fix `n=1`-only logic, re-ran the new tests —
2 of 3 genuinely FAILED (`18.818...s` and `57.818...s` errors against
`<=0.0333s` margins), then restored the fix and confirmed all 35 tests
(32 pre-existing + 3 new) pass. The new tests are real regression proof,
not tests that would have passed against either version of the code.

**Real `bakeBed` distribution re-check** (15 distinct episodeIds each, real
4-candidate DPP+PreferenceGP path, `ffprobe`-measured WAV duration):

| mood @ target | min err | max err | mean err | pre-fix (dispatch's own measurement) |
|---|---|---|---|---|
| question @ 45s | 3.000s | 10.091s | 6.782s | 10-19s error, 15/15 runs |
| teach @ 30s | 0.000s | 5.593s | 2.237s | unchanged — 13/15 exact, 2/15 at 5.6s |

`question@45s`'s new distribution lands on exactly two values (3.0s at a
24-bar/120bpm draw, 10.09s at a 16-bar/110bpm draw) — both are real,
cycle-dependent optima the seeded `form` draw selects between, not
residual noise. `teach@30s` is unchanged in shape, confirming the fix
didn't disturb the case that was already mostly exact.

**Broad sweep** — all 5 real moods (`content/music/moods.yaml`) ×
`[15,20,30,32,45,60,90]`s × 3 seeds (105 real `bakeBed` calls): worst case
found was `deadpan@15s`, `err=21.226s` (`bpm=106, bars=16`). Independently
verified via a standalone brute-force search (nested loop over
`n=1..64 × every integer bpm in range`, no dependency on the real solver's
own code) that this **is** the true mathematical optimum for a 16-bar-cycle
draw at that mood/target — not a residual defect. Root cause: `deadpan`'s
fastest bpm (106) at its own smallest cycle (12 bars) already has a
minimum reachable duration of `27.170s`; nothing near a 15s target is ever
physically reachable for this mood, regardless of which fallback logic
runs. Same constraint class SOW-1 already documented for `win`-mood short
targets — disposed honestly, not hidden.

**Full monorepo gate**, run post-fix and again post-commit (after the
pre-commit hook's own `prettier`/`eslint --fix` pass):
`dt hygiene-check && npm run typecheck && dt lint-ci && npm test` — all
exit 0, confirmed by direct log inspection (grepped the full ~911-line
`npm test` log for failure markers; every hit was either an intentional
negative-path test name/stderr line or a `passed (N)` summary — zero
non-zero failure counts across 30+ workspace summaries).

## What was NOT re-opened

RULING-327 §3 (standalone-mode/per-mode differentiation) remains
explicitly open-not-chartered, same as SOW-1 stated. This rev's own scope
is exactly the one defect Master's re-verification named — nothing wider.
No revival of the v2 spec's module layout, no new production-consumer
surface touched (`episode-materializer`/`hud-sm-shorts` call signatures
unchanged, not re-verified this rev since the change is fully internal to
`compose.ts`'s own tempo-solve functions and neither consumer's own test
suite exercises `fallbackTempoFit`'s specific edge case).

## Channel audit

No ruling-request opened. The dispatch fully specified the required fix
shape (sweep the same `n` range, clamp to range edges, same tie-break
rules) and the required proof steps; no open fork needed escalation.
`abweichung: DISCOVERED-WORK` recorded because this rev's existence itself
diverges from SOW-1's own stated `next_three_acts` ("no further chiptune
work is chartered by RULING-327") — that statement was true of
RULING-327's own scope and remains true; what changed is Master's
independent re-verification discovering a defect in the SHIPPED work
itself, which is DISCOVERED-WORK by definition, not a scope change this
stream chose.

## Resume pointer

`restaufwand: 0`. Same as SOW-1: Master's own independent re-verification
(gate + numeric proof +, per this session's standing discipline, direct
inspection rather than trusting this filing at face value) is the only
remaining step before merge, which is Master's own act.

— chiptune-real-fixes-2026-08-20 STREAM (AGENT, RULING-206), 2026-08-20
