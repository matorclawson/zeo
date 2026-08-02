# PH1 UPDATE 004 — A4 diagnosed: pad-era code correct, test literals provably stale; re-bless requested

Stream: PH1. Prior docs: UPDATE-001/002/003 (this directory).
Branch: `feat/ph1-platform-hardening`, base `412c61d0`.
Commits: `e5d06ee5` (A1), `216dc8ad` (A2). A3 ruling pending (UPDATE-003 §4).
Filed: 2026-07-06, after blocks 016b–017. NO edits made to either side.

## 1. The mechanism, exact
`retimeEpisode`'s rechain (src/retime/stage.ts) computes a SPOKEN moment's
span as measured voice + BEAT_TAIL_MS (700ms breathing pad, commit 68f3983f
2026-06-12, "phase-fx-beat-tail-pad"). Test fixture: m1 speech measured
800ms → span [0,1500]; m2 hold (authored 300, holds themselves NOT padded)
chains after the padded span → [1500,1800]. The observed [1500,1800] vs
expected [800,1100] delta is exactly +BEAT_TAIL_MS on both ends. Verbatim
failure at tip: expected [1500,1800,300] to equal [800,1100,300].

## 2. Which side is wrong — proven, not inferred
a) THE LITERALS PREDATE THE PAD. git log -L on the failing lines: the
   [800,1100] literals (and the block's ambient=1100, music=900, sfx=[0,800])
   were written at the test file's CREATION (e887fa02, 2026-06-08) and never
   touched since. They encode unpadded chaining (newTotal 800+300=1100).
b) THE PAD COMMIT MISSED EXACTLY THIS BLOCK. 68f3983f's own test diff updates
   the SIBLING it-block in the same file from [800,1100,300] to padded
   values, with the author's comment: "m1 takes the measured 800 + the 700ms
   beat pad = 1500; m2 keeps its hold 300 (holds are authored silence, NOT
   padded)." Same file, same commit, same fixture — intent recorded one
   block above the block that was missed.
c) SP IS EXONERATED. Stage-2 (8418a31a, 2026-06-25) — the only stage.ts
   change after the pad — is a one-keyword diff: `function stableTimeSort` →
   `export function stableTimeSort`. Zero behavior change. The red has
   existed since 2026-06-12, before the dc2ce497 baseline pinned it.
d) The failure at the hold assertion truncates the it-block: the ambient,
   music, and sfx assertions after it NEVER RAN and are equally stale
   (would fail at 1800, 1600, and [0,1500] respectively).

## 3. Re-bless evidence OTHER THAN the test (per the SP stale-test precedent)
- The pad's documented design rationale in stage.ts itself (global pacing
  constant; "Episode duration grows by BEAT_TAIL_MS x spoken-line count";
  holds not padded but chained after padded speech — silence between lines
  is the point).
- The same-commit sibling-block update (§2b): the author's arithmetic for
  THIS fixture under the pad is written in the file.
- 7 of 8 tests in the file pass under pad semantics today, including the
  hold-beat visual-panel test ("keeps its authored span").
- The fx-phase render verification referenced by the 06-12 commits
  ("bubbles+panels extend, audio breathes") — Master can confirm from phase
  records; PH1 has not independently re-rendered.

## 4. Proposed re-bless diff (test file only, one it-block, five literals)
    hold:    [800, 1100, 300]  → [1500, 1800, 300]
    sfx:     [0, 800]          → [0, 1500]   // comment "dMs of m1" stays true
    ambient: endMs 1100        → 1800        // single ambient → newTotal
    music:   startMs 900       → 1600        // (newTotal 1800) - rampMs 200
    voice:   [0, 800] UNCHANGED (unpadded voice-end by speaking-arm design)
Plus a block comment citing the pad commit and this update, so the next
reader sees why the numbers are pad-era: "Pad-era (68f3983f) chaining; block
literals were pre-pad (e887fa02) and missed in the pad commit's test update —
re-blessed per PH1-UPDATE-004."

## 5. Ruling requested
Approve the re-bless per §4. On approval: single test-file commit, full suite
in the package green (8/8), lint:ci + typecheck green, commit message states
the re-bless basis (code proven correct by §3, not by the test itself). If
Master instead reads hold-after-padded-span as the wrong contract, that is a
code change to rechainMoments with a 925 render-verify (+822% drift stress
case) — PH1 stands ready but recommends the re-bless: the pad chaining is
the documented, shipped, render-verified design.

## 6. State + next
Blocks run: 001-017. Two rulings now pending: A3 (UPDATE-003 §4) and A4
(§5 above). Both fixes are single test-file commits, scripted and ready.
After both land: A5/A5.5 (lore retirement — the burn-down record inherits
A2's flake→clock-race reclassification and A4's stale-literal finding — plus
the two no-test-files packages, passWithNoTests vs echo per package nature),
then Part A DoD: platform verify-full green twice (operator/Master surface).
Then Part B.
