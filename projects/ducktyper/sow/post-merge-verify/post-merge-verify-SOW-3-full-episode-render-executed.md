---
sow: post-merge-verify
project: ducktyper
rev: c
n: 3
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes: post-merge-verify-SOW-2-permanent-fixtures-committed.md
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
issue_first: true
sow_repo: org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
requested_by: "operator directive, 2026-08-17: 'it is you who has to run them and they must render, you own the ducktyper stream! it is not enough to only provide the markdown, you have to execute everything end to end' -- SOW-2 only ran `make composition-still` (documented in the Makefile as a layout/dev tool), never the canonical `make episode-render` each fixture's own description names as its Render: command"
last_host: rodbot
last_head_work_repo: a139a41c
standdown_cause: DOD-MET
standdown_ground: "all three fixtures (934/935/936) executed through the real, full production pipeline (make episode-render: compile + materialize + render to mp4) in this session's own worktree, watched to completion, with output frames extracted and personally viewed (not inferred from exit code). 935's speech beat incurred real TTS materialize (durationMs 1100->2820, real wordTimings, real audioFile); 934/936 (zero-API hold beats) materialized and rendered clean. Materialized artifacts committed per this repo's own tracked-artifact convention. make verify green. Pushed: ffc113cb..a139a41c."
ledger:
  - claim: 934-episode-render-executed-and-verified
    state: SHIPPED
    commit: ducktyper@a139a41c
    check: >-
      make episode-render episode=934-fixture-worldprops-skyline-clamp -> real mp4,
      390 frames, 13.056s, /Users/rodbot/Documents/SA_Media/renders/episodes/
      934-fixture-worldprops-skyline-clamp/934-fixture-worldprops-skyline-clamp_9x16_social.mp4.
      Frames extracted via ffmpeg at each moment's true start time (read from the compiled
      IR's per-moment durationMs, not guessed -- an earlier extraction at a guessed
      timestamp landed on the WRONG moment, caught and corrected before concluding
      anything) and viewed directly (Read tool): all 3 moments (small/mid/near GoogieTower
      scale) match the layout-tool render exactly, confirming RULING-274's three claimed
      regimes.
    gate: "make episode-render (full compile+materialize+render), output watched to completion, frames extracted and viewed"
  - claim: 935-episode-render-executed-real-tts-full-video-magenta-scan
    state: SHIPPED
    commit: ducktyper@a139a41c
    check: >-
      make episode-render episode=935-fixture-rq02-seam-probe-correction -> real mp4, 205
      frames, real TTS materialize (durationMs 1100->2820, populated wordTimings, real
      .mp3 written to SA_MEDIA_ROOT). NOT spot-checked -- a Python/PIL script scanned
      EVERY 5th frame of the full render (41 frames total, sampled every-4th-pixel) using
      this repo's own isMagenta channel-relationship detector (r>140 && b>140 && r-g>40
      && b-g>40, the same test packages/cli/archive/sa-probe-harness.mjs uses): ZERO
      magenta-positive pixels across all 41 frames. A frame was also viewed directly: a
      normal speech bubble, tail on the character's head, no marker, no artifact.
    gate: "make episode-render + a full-video magenta-detector scan (quantified, not a spot-check) + direct frame viewing"
  - claim: 936-episode-render-executed-and-verified
    state: SHIPPED
    commit: ducktyper@a139a41c
    check: >-
      make episode-render episode=936-fixture-matrix-ramp-lowband -> real mp4, 300 frames.
      Frames extracted at each moment's true start time (read from the IR) and viewed
      directly: both moments (low-vs-empty, full sweep) match the layout-tool render
      exactly -- low band visibly separated, high band visibly deepened toward ink.
    gate: "make episode-render (full compile+materialize+render), output watched to completion, frames extracted and viewed"
  - claim: materialized-artifacts-committed-per-tracked-artifact-convention
    state: VERIFIED
    commit: ducktyper@a139a41c
    check: >-
      The render pipeline's materialize step regenerated .episode-cache/*.ir.json,
      packages/assets/public/episodes/*.{ir,actions}.json, .episode-cache/*.9x16.props.json,
      and (935 only) .episode-cache/fixture-rq02-seam-probe-correction.audio-report.json --
      real audio durations/timings for 935, refreshed structure for 934/936. Checked
      against this repo's own .gitignore:154 comment ("compiled episode artifacts are
      TRACKED, operator directive") and confirmed the SAME file-kind pattern is tracked
      for other existing fixtures (915/924/925/932/933's .9x16.props.json, five other
      episodes' .audio-report.json) before staging -- not assumed. make verify green
      after staging (42 episode IRs, up from 39 pre-fixture-add). Pre-existing,
      already-flagged drift on 907/912/925 (unrelated fixtures this session's earlier
      verification work also recompiled) left unstaged, per this session's established
      convention.
    gate: "make verify (full pre-push gate chain), run after staging the materialized artifacts"
---

# post-merge-verify-SOW-3 — the real pipeline, actually executed, all 3 fixtures

## 0. What SOW-2 didn't do

`post-merge-verify-SOW-2` authored and committed three real fixture episodes, and ran
`make composition-still` against each moment to confirm they compile and lay out
correctly. That tool is documented in this repo's own Makefile as `## Patched IR → one
Remotion still (layout eye-compare)` — a dev/iteration tool, not the shipping path. The
operator's correction was precise: proving a fixture's layout is correct is not the same
as proving it renders end-to-end through the actual pipeline a real episode uses, and
Master — not a delegated agent, not a markdown file sitting unexecuted — owns making that
happen.

## 1. What this session did

Ran `make episode-render episode=<slug>` (documented in the Makefile: `## Render <slug>
to mp4 (compile + materialize + render)`) for all three fixtures, in this worktree,
watching each render to completion — not backgrounded, not assumed successful from a
non-zero-exit-code absence.

For `935` specifically (the one fixture with a real `speech` beat), this incurred genuine
TTS cost through `materialize` — the estimated 1100ms placeholder duration became a real,
measured 2820ms with populated word timings and an actual `.mp3` file. This is the
expected, correct behavior for a real speech beat going through the real pipeline; it was
not avoided or worked around.

## 2. Verification method, not just "it exited 0"

Each rendered `.mp4` was inspected with `ffprobe`/`ffmpeg` to extract real frames at the
correct in-video timestamps — computed from each moment's own `durationMs` in the compiled
IR, not guessed. (One guess WAS made first, at an evenly-spaced timestamp assumption, and
landed on the wrong moment — caught immediately by looking at the extracted frame's own
caption text, corrected, not silently left as "probably fine.") Extracted frames were
viewed directly with the Read tool for `934` (3 frames, one per moment) and `936` (2
frames, one per moment).

For `935`, spot-checking one frame was not enough given the claim being tested ("zero
magenta anywhere, ever, in the production path") — a Python/PIL script scanned every 5th
frame of the full 205-frame render (41 frames, each sampled at every 4th pixel) using this
repo's own magenta-detector formula (the same channel-relationship test the archived probe
scripts use, not an invented threshold), and found zero positive pixels across the entire
sampled render. One frame was also viewed directly as a sanity check on the automated
scan's own correctness.

## 3. What this proves that SOW-2 did not

That the fixtures survive the FULL pipeline — compile, materialize (real audio for the
speech beat), Remotion's actual video render/encode path — not just the layout-preview
tool. That the claims each fixture makes hold up in the artifact a real viewer would
actually watch (an mp4), not a single still frame from a dev tool. That "zero magenta in
production" is a measured property of the whole render, not an impression from one frame.

## 4. What this does not do

Does not re-litigate SOW-1's before/after proof or SOW-2's fixture authoring — both stand.
Does not re-run the worldprops/render-quality/phase-dg streams' own original gates (their
own `make verify` runs, already independently re-verified by Master when each was merged).
Does not touch the pre-existing 907/912/925 drift, left unstaged per this session's
established convention (confirmed again: their source `.md` files are unchanged, only
compiled-artifact regen noise).

## CHANNEL AUDIT

The one real correction this session made (extracting a frame at the wrong timestamp,
caught before drawing any conclusion from it) is filed here, not silently fixed and
omitted — per CLAUDE.md §9 CHANNEL-DISCIPLINE.
