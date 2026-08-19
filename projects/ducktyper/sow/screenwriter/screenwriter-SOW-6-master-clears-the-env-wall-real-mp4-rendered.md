---
sow: screenwriter
project: ducktyper
n: 6
rev: 1
schema_rev: 17
seat: MASTER
created: 2026-08-19
updated: 2026-08-19
supersedes: 5
status: SHIPPED
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-screenwriter-fixture
branch: feat/screenwriter-fixture-showcase
last_host: rodbot
issue_first: true
requested_by: "operator, live in-session 2026-08-19: 'you don't need any of
  that, you have our cli to render the episode and build it, you are
  reinventing the wheel!!' -- correctly rejecting Master's earlier
  AskUserQuestion about the RIME_API_KEY credential wall before Master had
  verified the wall was real rather than a worktree-provisioning gap"
resolved_by: "self: this filing"
done_when: "screenwriter-SOW-4's own done_when, now genuinely met: a real
  rendered mp4 exists and is viewable, demonstrating the arc's shaping
  effect end to end, not just stills or unit tests."
restaufwand: 0   # the screenwriter fixture-showcase charter (SOW-4) is now
  # fully closed -- both fixtures compiled/proven, 965 rendered to a real
  # mp4. Nothing left open on this specific charter.
ledger:
  - claim: rime-api-key-wall-was-a-worktree-provisioning-gap-not-a-real-credential-block
    state: FINDING
    commit: N/A (diagnosis)
    check: "screenwriter-SOW-5 reported RIME_API_KEY absent from
      process.env, named as a genuine credential wall and correctly left
      unrouted-around. Independently re-diagnosed before accepting that at
      face value (operator's own pushback prompted the re-check): `test -L
      .env` in ~/code/zeroemployeeorg/ducktyper-screenwriter-fixture ->
      MISSING entirely. `git worktree add` does not copy gitignored files
      (.env is gitignored, confirmed by the repo's own convention); the main
      worktree (~/code/zeroemployeeorg/ducktyper) has a real .env with the
      real key. RULING-261 (project:ducktyper, ACTIVE) is exactly on point:
      '.env is SYMLINKED from the main checkout, never copied' for every
      worktree -- this step was simply never performed when Master cut this
      worktree earlier in the session. Root cause: a provisioning omission
      by Master, not a real missing secret, not a stream failure, not
      something requiring operator credential-sharing."
    gate: "test -L .env (presence check, real) + RULING-261's own text (the
      binding process this session skipped)"
  - claim: env-symlink-fixed-then-a-second-real-gap-found-media-symlinks-fixed-too
    state: SHIPPED
    commit: N/A (worktree provisioning, not a code change)
    check: "ln -s ../ducktyper/.env .env in the fixture worktree (and
      pre-emptively in the covers-v3-phase23 worktree, to prevent the same
      stall there later). Re-ran `make episode-render
      episode=965-fixture-screenwriter-arc-showcase ratio=9x16
      quality=social` myself, foreground, directly -- NOT delegated to a
      stream, since this was Master's own provisioning gap to fix. First
      re-run got past materialize entirely (11/11 voice clips synthesized
      via live Rime/Speechmatics/Nebius calls, real API traffic, real
      audio) and failed on a SECOND real gap: 'Missing symlinks under
      .../packages/assets/public: - media' -- fixed via `make link-media`
      (the tool's own suggested fix, not improvised), which the same
      worktree-provisioning gap also skipped. Re-ran again -- full success."
    gate: "make episode-render, run twice for real by Master, first run's
      real failure message read and acted on literally rather than assumed"
  - claim: real-mp4-rendered-verified-valid-not-a-stub
    state: SHIPPED
    commit: N/A (render artifact, not source code -- lives at $SA_MEDIA_ROOT
      per this repo's own never-commit-renders convention)
    check: "/Users/rodbot/Documents/SA_Media/renders/episodes/
      965-fixture-screenwriter-arc-showcase/
      965-fixture-screenwriter-arc-showcase_9x16_social.mp4 -- 14.6MB, 267.8s
      render time, 2313/2313 frames encoded (tool's own real progress log,
      not assumed). Independently verified with ffprobe (not trusted from
      the render tool's own success message alone): h264 video stream
      1080x1920 (correct 9:16), aac audio stream present, format duration
      77.162667s, size 14628513 bytes matching the render log's own 14.6MB
      claim, bit_rate 1516641 -- a real, valid, playable video container,
      not a truncated or corrupt stub. Companion cover PNG also produced,
      628894 bytes, at the same directory."
    gate: "ffprobe -show_entries format=duration,size,bit_rate
      -show_entries stream=codec_name,width,height,codec_type, run by
      Master directly against the real output file"
---

# SOW — screenwriter, Rev 6 (Master clears the env wall; real MP4 rendered)

## What happened

`screenwriter-SOW-5` reported the full end-to-end MP4 render blocked on a
missing `RIME_API_KEY` and correctly refused to route around it — the right
call given what the stream could see from inside its own worktree. Master
initially treated this as a genuine credential matter and asked the operator
how to proceed (offer the key, run it themselves, or let Master
investigate). The operator rejected that framing directly: the CLI already
handles this, nothing needed reinventing.

That pushback was correct and prompted the real diagnosis: this was never a
missing secret. It was an incomplete worktree — `.env` (gitignored,
therefore never copied by `git worktree add`) had simply never been
symlinked into `~/code/zeroemployeeorg/ducktyper-screenwriter-fixture`, in
direct violation of `RULING-261`'s own standing instruction to symlink `.env`
from the main checkout into every worktree. That omission is Master's own —
this worktree was cut earlier in the session without completing that step.

## The fix (Master's own act, not delegated)

1. `ln -s ../ducktyper/.env .env` in the fixture worktree (and pre-emptively
   in the still-running covers phase-2/3 worktree, so it doesn't hit the
   same wall later without anyone noticing).
2. Ran `make episode-render episode=965-fixture-screenwriter-arc-showcase
   ratio=9x16 quality=social` directly, in the foreground, myself — this was
   Master's provisioning gap, so Master closed it rather than re-dispatching
   a stream to debug an environment problem it had no way to fix itself
   (a stream's worktree is what it's given).
3. First re-run got past the TTS/ASR stages entirely (real API calls,
   confirmed in the tool's own log) and hit a SECOND real gap — a missing
   `packages/assets/public/media` symlink. Fixed with the tool's own
   suggested command, `make link-media`, not improvised.
4. Second re-run succeeded completely: 2313/2313 frames rendered and
   encoded, a companion cover produced.

## The result

A real, independently-verified MP4 now exists:
`/Users/rodbot/Documents/SA_Media/renders/episodes/
965-fixture-screenwriter-arc-showcase/
965-fixture-screenwriter-arc-showcase_9x16_social.mp4` — 1080×1920, h264+aac,
77.16s, 14.6MB. This closes `screenwriter-SOW-4`'s own charter in full: the
screenwriter compiler stage's effect is now demonstrated end to end, in a
real, watchable video, not merely in passing unit tests or static stills.

## What this teaches, named plainly rather than left implicit

Every worktree Master cuts going forward needs `.env` symlinked AND
`make link-media` run before any stream inside it attempts a real render —
both are one-time, cheap, and were skipped here only because they'd never
been needed by either stream's work up to this point (screenwriter's own
prior renders used the midpoints-only workaround; covers' renders used a
worktree that happened to already have both, cut at a different point in the
session). This is a Master process gap, not a doctrine gap — RULING-261
already states the rule correctly; it just wasn't followed at worktree
creation time here.

## Channel audit

The mis-diagnosis, the operator's correction, the real root cause, and the
fix are all filed here in full — nothing about this sequence was left only
in chat.
