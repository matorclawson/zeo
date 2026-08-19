---
sow: hud-shorts-v2
project: ducktyper
n: 1
rev: 1
schema_rev: 17
seat: MASTER
created: 2026-08-19
updated: 2026-08-19
supersedes:
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: rodbot
last_head_work_repo: f1967644
requested_by: "ruling: 306"
resolved_by: null
status: HELD
lifecycle: DESIGN-MEMO
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "operator's own explicit instruction, live in-session 2026-08-19:
  document and charter the HUD-shorts-v2 design, do not dispatch execution this
  round. No code exists; no worktree has been cut; no stream has been spawned."
next_three_acts: ["await operator direction to begin", "on resume, FIRST act: re-run
  the same ffmpeg volumedetect + contact-sheet analysis Sparring's own review used
  against the CURRENT real short (not the numbers cited in RULING-306, which Master
  never independently re-checked -- named honestly in that ruling's own CHANNEL
  AUDIT) -- confirm the defects still measure the same way before building fixes
  against possibly-stale numbers", "then RULING-306 s1's own s9 sequencing in order:
  loudness fix first (it's a bug, not a design choice), then the beat-structured
  timeline, then the rest -- same dispatch discipline as covers/covers-palette/
  chiptune this session"]
done_when: "N/A -- this filing's own job is to exist as the charter and hold marker.
  It stays HELD until the operator directs otherwise; RULING-306 s2 names that
  direction as the actual resume condition."
restaufwand: 0
ledger: []
---

# SOW — hud-shorts-v2, Rev 1 (charter, HELD per RULING-306)

## What this filing is

`RULING-306` adopts Sparring's HUD-shorts-v2 design in full (a beat-grid-driven
timeline replacing wall-clock reveal placement, GP-residual motion on the existing
constant frame, Prof Rod voice + word captions, a real measured loudness fix, and a
native 9:16/4:5 dual cut) and charters this stream to eventually build it. Per the
operator's own explicit instruction this round, **no work is authorized.** This SOW
exists so the stream is real, board-visible, and citable between now and resume.

## Scope, once resumed (RULING-306 §1, unabridged)

Fix seven real defects measured against a real reference render, in Sparring's own
severity order: ~12dB-too-quiet audio (a bug, land first), a late hook, a slide-deck
middle third, a static dead-air end card, an under-scaled character, no progress
device, no voice/captions. The fix is a beat-structured timeline (hook at frame 0,
three body beats on musical downbeats, payoff, sting-and-loop close) where every
reveal is placed by beat index, never wall-clock time — enforced by a render-gate
assertion. Motion reuses `@sa/motion`'s existing Matérn-residual machinery entirely
(character position/rotation/scale, a GP camera on the paper layer) — nothing new
invented, only wired. Voice is Prof Rod's own existing `voice.yaml`/Rime path, word
captions from the episode IR's own real `wordTimings`, music ducked under speech.
One IR renders natively to both 9:16 and 4:5 — LinkedIn's feed crops 9:16
destructively, so the 4:5 cut must be a native render, not a crop.

## Why HELD, not DESIGN-and-forgotten

Same shape as `chiptune-SOW-1` (`RULING-305`) — a CHOSEN wait on sequencing per this
corpus's own `HELD` vs `BLOCKED` distinction, `standdown_cause: BLOCKED-EXTERNAL` used
in its literal sense (the operator's own choice to sequence this later). Visible under
PAUSED on `sow-lint --triage`, not DARK, not silently forgotten.

## One honest gap in the design's own grounding, carried forward from RULING-306

`RULING-306`'s own CHANNEL AUDIT names plainly that Master never independently
re-verified Sparring's specific measured numbers from the reference render (the exact
LUFS values, the exact defect timestamps) — Master does not have that video file.
**This SOW's own first resume act must close that gap before building anything**: re-run
the same measurement pass against whatever the current real short is by then, and
confirm the defects still measure the way `RULING-306` describes, rather than building
fixes against numbers that were never independently re-confirmed and may have shifted.

## Real infrastructure findings (from RULING-306, restated here for anyone landing on
this SOW without reading the ruling first)

`packages/hud-sm-shorts` is real and structured, this work extends it. `wordTimings`
genuinely exists in the episode IR schema. `profrod/voice.yaml` genuinely exists with a
real Rime vendor. No existing beat-grid or loudness mechanism was found in
`hud-sm-shorts` — this is genuinely new work. RE-VERIFY all of the above on resume,
same discipline `chiptune-SOW-1` names for its own domain — main will have moved.

## Relationship to the other three streams this session

Zero file-path overlap with `covers`/`covers-palette` (confirmed by design, different
packages entirely). One real, named, non-blocking dependency on `chiptune`
(`RULING-305`): this spec is explicitly buildable against a library-sourced music bed
today, and upgrades automatically to consume a generated bed's own exact beat grid once
`chiptune` lands — stated as an upgrade path in Sparring's own design, not a
prerequisite gating this stream's own start.

— ducktyper Master (AGENT, RULING-206), 2026-08-19
