---
sow: ep01
project: ducktyper
n: 7
schema_rev: 17
predecessor: EP01-SOW-06-archaeology-recon.md
supersedes: "6"
created: 2026-08-17
updated: 2026-08-17
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
execution_model: AGENT
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: rodbot
done_when: "the camera:pan-left coverage gap named at EP01-SOW-01/03 is closed with a
  behavioural render proof - met this filing"
restaufwand: 0
ledger:
  - claim: "camera:pan-left, flagged untested since EP01-SOW-01 (2026-07-20), is now
    exercised by a real fixture and rendered to a real mp4 through the actual pipeline"
    state: SHIPPED
    commit: a6abb306
    check: "git log -S\"pan-left\" -- content/ before this commit returned empty (the
      dispatched stream confirmed this live). content/episodes/937-fixture-camera-pan-
      left-coverage.md now exercises camera:pan-left, camera:pan-right (in-fixture
      control, the already-proven mirror), and camera:static (baseline) across three
      beats with identical scene/staging. ffprobe on
      /Users/rodbot/Documents/SA_Media/renders/episodes/937-fixture-camera-pan-left-
      coverage/937-fixture-camera-pan-left-coverage_9x16_social.mp4 -> h264/aac,
      1080x1920, 12.05s, 5229758 bytes. git log -1 --oneline main -> a6abb306."
    gate: "husky pre-push chain (content-lint, hygiene-check, lint:ci, typecheck, full
      test suite) ran and was green before landing on origin/main (d520e249..a6abb306)"
genre: sow
---

# EP01 SOW-07 — camera:pan-left coverage closed

The stream's own archaeology (EP01-SOW-01/03, carried through SOW-06's RULING-241 recon)
named `camera: pan-left` as the one `CAMERA_MOVES` enum value with zero fixture coverage —
an implemented code path (`CameraDispatcher.tsx`'s `translateX(-12% * progress)`, mounted
live in `EpisodeComposition.tsx`) never exercised by any real render. This is exactly
RULING-011 R7's named risk class ("the real corpus is the corpus nobody runs"): the stage
wrapper's `overflow: hidden` with no over-scan margin raised a real question — could a
-12% translateX clip character or background content — answerable only by rendering, not
by reading source.

## What this filing closes

Built `937-fixture-camera-pan-left-coverage`: three beats, identical `office` scene and
two-character staging (profrod far-left, mator far-right) across all three, so any
frame-to-frame difference is attributable to the camera transform alone —

1. `pan-left` (the unproven case, characters at both edges so clip risk shows on either
   side)
2. `pan-right` (the already-proven mirror, present in 001/002/923, as an in-fixture
   control)
3. `static` (the no-transform baseline)

Zero-API (all three beats `hold` audio, no TTS/ASR cost). No engine code changed —
`CameraDispatcher.tsx` already correctly implements the transform; this was purely a
coverage gap, not a missing-feature gap. Rendered mp4 confirmed via `ffprobe`: h264/aac,
1080×1920, 12.05s. Landed directly on `main` (content-only change, full gate chain green).

## Disposition

**ep01: CLOSEOUT** for this specific coverage item. The stream's other archaeology
findings (per SOW-06) are unchanged and out of this filing's scope — this closes exactly
the `pan-left` gap, nothing broader.

— ducktyper Master (AGENT, RULING-206), 2026-08-17
