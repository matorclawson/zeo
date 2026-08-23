---
sow: rasa-hud
project: ducktyper
n: 9
rev: 2
schema_rev: 17
incarnation: 72dfda42
resume_cost: 1
standdown_cause: HUMAN-CHECKPOINT
standdown_ground: "The full 2026-08-22 ProfRod MP4 and manifest pass mechanical gates and full-duration review evidence exists, but visual pacing, a possible mid-body text-transition artifact, and audio quality require operator eyes and ears."
created: 2026-08-23
updated: 2026-08-23
supersedes: 8
requested_by: "rasa-hud#8#q1-link-media-and-one-render, operator SA_Media link-setup direction and Master render authorization 2026-08-23"
status: HELD
lifecycle: HANDOVER
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-rasa-hud-sow7-20260823
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-rasa-hud-20260822-profrod
branch: stream/rasa-hud-20260822-profrod-20260823
last_host: rodbot
last_head_sow_repo: 8e1e9fe609a16233ffff0a550cd9051441251ae9
last_head_work_repo: 1ce81bdb5d7224a83fc965b7f31752789ec62eb4
issue_first: true
done_when: "Operator watches and accepts the full MP4's ProfRod identity, typography and transitions including the approximately 18-second body transition, outro, and continuous chiptune audio mix."
restaufwand: 1
ledger:
  - claim: required-2026-08-22-profrod-full-mp4
    state: SHIPPED
    commit: "ducktyper@1ce81bdb5d7224a83fc965b7f31752789ec62eb4"
    check: "The production directory contains only MP4 plus manifest. ffprobe reports 34.56 seconds, 1080x1920, 30 fps H.264 video and stereo AAC 48 kHz audio. The manifest records brand profrod, format 9x16, post 2026-08-22 in its command, and gitSha 1ce81bdb. Wrapper gates verified -14.0 LUFS and non-flat cover luma."
    gate: "HUD render self-gates plus independent ffprobe and manifest assertions"
  - claim: operator-perceptual-acceptance
    state: BLOCKED
    commit: "N/A"
    check: "Full-duration contact sheet and opening/body/outro frames were generated and inspected for evidence routing, but no perceptual acceptance claim is made. Operator eyes and ears are required."
open_questions:
  - id: q1-operator-eyes-and-ears
    question: "Does the full MP4 have correct ProfRod identity and fonts, clean readable transitions with no malformed or overprinted text near 18 seconds, a deliberate outro, and continuous appropriately mixed chiptune audio?"
    status: OPEN
next_three_acts:
  - "Operator watches the full MP4 with sound and checks the full-duration contact sheet plus targeted opening/body/outro frames."
  - "If accepted, file a resting closeout that cites the operator verdict; do not infer acceptance from mechanical probes."
  - "If rejected, preserve the exact timestamped render and record the first failing timestamp plus visual or audio symptom before any new production act."
---

# SOW — 2026-08-22 ProfRod full HUD held for operator eyes and ears

## Outcome first

The required full 2026-08-22 ProfRod 9x16 social MP4 now exists. Its media links,
render process, MP4 streams, loudness, cover-frame gate, and manifest all pass
mechanical checks. Full-duration and targeted review evidence is under `SA_Media/tmp`.
This SOW does not accept the perceptual result: operator eyes and ears remain the
verdict.

## Authoritative setup and readiness

The operator directed the stream to use DuckTyper's established SA_Media bridge
commands because Remotion cannot serve fonts, music, compiled media, or other
external assets without them. The live Makefile, CLI definitions, README, and
operator ship guide agree on `dt link-media` followed by `dt link-fonts`.

`make link-media` connected `media`, `anchors`, `compiled`, `music`, `recordings`,
and `sfx`; `make link-fonts` connected fonts into assets, HUD, and image packages.
All nine public symlinks resolve at the SA_Media root or below it. The exact served
path `packages/assets/public/media/compiled/hud/2026-08-22/bed.wav` resolves the
12,960,044-byte PCM WAV with SHA-256
`40a740cf970892e1c4f91c8ae40eec5501bbc0548afe2af47addae16cf699393`.
Fraunces, Source Serif 4, and Routed Gothic resolve through both assets and HUD
public font paths.

Under Node v24.19.0, `make ready` passed and verified all 79 font-manifest hashes.
The broad repository `make preflight` remained red on legacy `public/voice` paths,
an inactive Audio-ML worker, and unrelated Supabase/Resend checks, with a Kit
warning. Master ruled that the documented HUD production prerequisites are
`dt doctor`, `dt link-media`, and `dt link-fonts`; those unrelated service checks do
not falsify local HUD readiness. The red broad-preflight evidence remains captured
at `SA_Media/tmp/rasa-hud-20260822-profrod/preflight-after-link-setup.log` rather
than being silently described as green.

## Full render and production artifacts

Master authorized exactly one further attempt after those HUD prerequisites passed.
The command ran under Node v24.19.0:

```text
npx dt hud-render --post=2026-08-22 --format=9x16 --quality=social --brand=profrod --thumbnail=false
```

It completed 1,035 frames and produced:

- `SA_Media/renders/hud/2026-08-22/20260823151755/2026-08-22_9x16_social.mp4`
- `SA_Media/renders/hud/2026-08-22/20260823151755/manifest.json`

Those are the only two files in the production timestamp directory. The MP4 is
5,231,036 bytes with SHA-256
`80690390ece52b1cd709e58e8456d37058b67291b378fb598c5a1d3e08536c24`.
`ffprobe` reports 34.56 seconds, 1080x1920, 30 fps H.264 video, and stereo AAC audio
at 48 kHz. The render wrapper applied loudness normalization and verified integrated
loudness at -14.0 LUFS, true peak -6.1 dBTP, and cover-frame luma spanning 37 to
255. The manifest records `profrod`, `["9x16"]`, git SHA `1ce81bdb`, and the
2026-08-22 HUD command.

The complete render log is
`SA_Media/tmp/rasa-hud-20260822-profrod/third-render-linked-node24.log`.

## Review evidence and operator checkpoint

The full-duration contact sheet is:

`SA_Media/tmp/rasa-hud-20260822-profrod/review-20260823151755/full-duration-contact-sheet.png`

Six full-resolution frames at 0.50, 3.00, 10.00, 18.00, 26.00, and 33.50 seconds
are under the sibling `targeted/` directory. They cover the opening, body, CTA
transition, and outro. Evidence inspection confirms that the requested files span
those phases and show ProfRod-branded frames; it does not establish taste or motion
quality. In particular, the 18-second still appears to catch a body-text transition
where letterforms may be temporarily overprinted. Only watching the full MP4 can
distinguish an acceptable intentional transition from a perceptual glitch.

Operator questions:

1. Does the cover and every body/outro phase read as ProfRod, with the intended
   fonts rather than fallback typography?
2. Around 18 seconds, does the animated body copy remain clean in motion, or does
   it visibly form malformed/overprinted words?
3. Is the CTA/outro composition and pacing deliberate, with no collision or abrupt
   disappearance?
4. Is the generated chiptune bed continuous and appropriately mixed throughout,
   with no dropout at transitions or the outro?

Until those questions are answered by operator eyes and ears, the render is review
evidence rather than accepted publication output.
