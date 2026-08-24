---
sow: episode-music-release
project: ducktyper
n: 1
rev: a
schema_rev: 17
incarnation: 20260824-episode-music-release
created: 2026-08-24
updated: 2026-08-24
requested_by: "operator directive 2026-08-24 after approving Episode 004 baseline"
status: PROGRESS
lifecycle: DESIGN-MEMO
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-episode-music-release-20260824
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-episode-music-release-20260824
branch: stream/episode-music-release-20260824
last_host: matormini-01
last_head_sow_repo: 70cd3e1c
last_head_work_repo: 89436570
issue_first: true
done_when: "Episode 004's chiptune remains audible through the established outro transition and falls smoothly to silence without changing speech ducking, URLs, CTA, mouth art, zeppelin, or other episode content; source/IR evidence plus a short rendered transition and operator ears are supplied"
restaufwand: 3
next_three_acts:
  - "Trace the accepted Episode 004 IR music exit, segment envelope, and outro boundary against current source."
  - "Add a narrowly-scoped natural tail-fade policy that composes with shared speech ducking."
  - "Run focused gates and render an inspectable outro-transition probe for operator ears."
ledger:
  - claim: accepted-episode-baseline
    state: ACCEPTED
    check: "operator report 2026-08-24: Episode 004 now has the chiptune and the correct outro; only the chiptune's abrupt ending remains in this stream's scope"
---

# SOW 01 — Episode 004 chiptune release into outro

## Charter

The operator accepted the corrected Episode 004 baseline but found the chiptune
ends abruptly when the outro begins. This stream owns only a slow, perceptually
natural music release at that boundary. It must preserve the shared adaptive
music-ducking behavior: dialogue still takes priority over BGM and the music
tail must be the authored segment envelope multiplied by—not substituted for—
the speech ducking gain.

## Grounded predecessor and boundary

`adaptive-music-ducking-SOW-02-shared-contract-implemented.md` is the direct
predecessor for this seam. It established that episodes derive speaking windows
from compiled voice events and multiply an authored music envelope by the
shared 120 ms attack / 400 ms release / -7 dB ducking gain. Its explicit
operator-ear question remains applicable to this boundary.

The current Episode 004 baseline is operator-accepted except for this abrupt
tail. The stream must not change Quackster mouth art or lip-sync selection,
zeppelin/InfoProp placement, URLs, CTA copy, visual content, source-credit
policy, music source selection, SFX, or global ducking constants. Any issue in
those areas is reported to its owning stream instead of bundled into this fix.

## Hypothesis and falsifier

Hypothesis: the IR music `exit` either occurs at the outro cut or carries an
insufficient `rampMs`, so `deriveMusicPlan()` produces a segment whose final
envelope reaches zero too quickly. The renderer already composes its segment
envelope with the shared ducking gain; a scoped tail extension/policy at the
Episode 004 outro boundary should remove the audible hard stop.

Direct evidence to collect before modifying source: compiled Episode 004 music
events, `deriveMusicPlan()` output, outro start frame/time, and the rendered
audio waveform around that cut. The hypothesis is falsified if the IR already
contains a long exit ramp and the waveform still makes a discontinuous drop;
then the defect is in path resolution, sequence duration, or muxing rather than
the plan.

## Acceptance proof

1. A focused unit test proves the tail envelope reaches exactly zero only after
   its intended multi-second release and still multiplies the speech-duck gain.
2. A materialized Episode 004 IR/plan receipt names the exit time, release
   duration, outro boundary, and resolved BGM file.
3. A short render containing the pre-outro and outro boundary has an audio
   probe/waveform (or equivalent sampled envelope) showing a continuous decline
   rather than a one-frame hard cut.
4. Operator ears approve the short probe before this change is used for the
   next full Episode 004 delivery.

## Must not

- Do not duck voice, narration, SFX, or ambience with this release envelope.
- Do not introduce a second global music-duck implementation or alter the
  shared envelope constants.
- Do not add, remove, or rewrite music credits/provenance.
- Do not touch any non-audio Episode 004 implementation files.
