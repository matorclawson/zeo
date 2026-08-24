---
sow: episode-music-release
project: ducktyper
n: 2
rev: b
schema_rev: 17
incarnation: 20260824-episode-music-release
created: 2026-08-24
updated: 2026-08-24
supersedes: a
requested_by: "episode-music-release SOW-01 and operator directive 2026-08-24"
status: HELD
lifecycle: HANDOVER
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-episode-music-release-20260824
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-episode-music-release-20260824
branch: stream/episode-music-release-20260824
last_host: matormini-01
last_head_sow_repo: a7cda3d
last_head_work_repo: 337ae52e
issue_first: true
done_when: "operator ears approve the transition probe: the chiptune carries smoothly into the quiet outro opening, is silent when the stored CTA voice begins, and speech ducking remains intact"
restaufwand: 1
next_three_acts:
  - "Operator listens to the short transition probe and returns approve/change." 
  - "On approval, Master merges this narrowly-scoped branch with the current Episode 004 repair line." 
  - "The Episode 004 stream rerenders the complete MP4, then the zeppelin Phase 2 stream may continue." 
ledger:
  - claim: music-exit-root-cause
    state: VERIFIED
    check: "Materialized 004 IR: exit starts 153120 ms with rampMs 1200 and content ends 154320 ms; loader appends the 120-frame/4000 ms outro after content, so the old plan reached zero at the exact visual cut."
  - claim: outro-voice-safe-release
    state: SHIPPED
    commit: "ducktyper@337ae52e"
    check: "deriveMusicPlan() now extends only a final authored fade ending at content end by OUTRO_VOICE_START_F; for 004 at 30 fps, final segment is 0..155520 ms with fadeOutMs 2400, exactly matching the stored CTA voice start at 155520 ms."
  - claim: focused-gates
    state: VERIFIED
    check: "npm exec vitest -- run packages/comic-episodes/src/timeline/musicPlan.test.ts: 2/2 pass; npm run typecheck --workspace=@sa/comic-episodes: pass; npm run lint:ci --workspace=@sa/comic-episodes: pass."
  - claim: render-probe
    state: READY-FOR-EYES
    check: "4.096 s real Remotion render, frames 4560-4680, at /Users/rodbot/Documents/SA_Media/tmp/episode-music-release-20260824/004-outro-chiptune-transition-probe.mp4; waveform is adjacent as 004-outro-chiptune-transition-waveform.png."
  - claim: full-gate-baseline-blocker
    state: BLOCKED-OUTSIDE-SCOPE
    check: "make verify reached capabilities-check then stopped because the committed capability census differs from regenerated output. No capability files were changed by this stream; this is not bypassed or regenerated here."
---

# SOW 02 — Episode 004 outro chiptune release built; held for ears

## What changed

The accepted Episode 004 materialized IR already authored a 1200 ms music
exit, but that exit completed exactly at `meta.totalDurationMs` (154320 ms).
`calculateEpisodeMetadata()` then appended the visual outro separately. The
result was a chiptune fade before the outro rather than a release into it.

The audio-only repair keeps the same authored exit start (153120 ms), extends
its existing final fade 1200 ms into the quiet start of the outro, and reaches
zero at 155520 ms. `OUTRO_VOICE_START_F` is now the shared timing constant:
the existing stored ProfRod CTA begins at exactly that point. This prevents the
newly extended BGM from competing with CTA speech. The dispatcher still
multiplies the segment envelope by `computeMusicDuckingGain`; no voice,
ducking constant, SFX, provenance, visual, or content route changed.

## Proof and operator checkpoint

The focused plan test proves that only a final already-authored fade is
extended; an unclosed segment never receives an invented fade. Compilation and
strict lint for `@sa/comic-episodes` pass.

Listen to:

`/Users/rodbot/Documents/SA_Media/tmp/episode-music-release-20260824/004-outro-chiptune-transition-probe.mp4`

The 4.096-second probe starts shortly before the old music exit, crosses the
outro cut, and includes the first CTA speech. Its companion waveform is:

`/Users/rodbot/Documents/SA_Media/tmp/episode-music-release-20260824/004-outro-chiptune-transition-waveform.png`

Question for operator ears: **does the chiptune now release naturally through
the outro opening, vanish before the CTA voice, and retain clear voice priority?**

## Scope integrity

No Quackster mouth art, zeppelin/InfoProp code, URLs, CTA content, visual
scenes, music source identity, credit policy, SFX, or global adaptive-ducking
constant was altered. The full gate's unrelated capability-census drift is
recorded above and intentionally not swept into this release repair.

