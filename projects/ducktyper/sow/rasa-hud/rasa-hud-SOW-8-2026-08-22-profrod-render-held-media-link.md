---
sow: rasa-hud
project: ducktyper
n: 8
rev: 2
schema_rev: 17
incarnation: 72dfda42
resume_cost: 2
standdown_cause: GATE-CLOSED
standdown_ground: "The authorized Node 24 retry repaired and passed the Remotion browser gate, but the render cancelled on a 404 for the generated bed because the isolated worktree had no public media symlink. No MP4 or manifest exists, and another render is fenced pending Master authorization."
created: 2026-08-23
updated: 2026-08-23
supersedes: 7
requested_by: "rasa-hud#7#q1-browser-cache-repair-rerender, Master RETRY ruling 2026-08-23"
status: HELD
lifecycle: HANDOVER
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-rasa-hud-sow7-20260823
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-rasa-hud-20260822-profrod
branch: stream/rasa-hud-20260822-profrod-20260823
last_host: rodbot
last_head_sow_repo: c46662fefbb114cb9ac20ba3d560b66a241f3848
last_head_work_repo: 1ce81bdb5d7224a83fc965b7f31752789ec62eb4
issue_first: true
done_when: "test -s $SA_MEDIA_ROOT/renders/hud/2026-08-22/<timestamp>/2026-08-22_9x16_social.mp4 && jq -e '.brand == \"profrod\" and (.command | contains(\"--post=2026-08-22\"))' $SA_MEDIA_ROOT/renders/hud/2026-08-22/<timestamp>/manifest.json; then full-duration contact sheet and targeted opening/body/outro frames receive operator eyes"
restaufwand: 2
ledger:
  - claim: remotion-browser-cache-repaired-under-node24
    state: SHIPPED
    commit: "N/A machine-local ignored cache"
    check: "The incomplete cache was preserved under SA_Media/tmp. `remotion browser ensure` ran with Node v24.19.0; the resulting executable is executable and reports Chrome 149.0.7790.0, VERSION contains 149.0.7790.0, and the transient ZIP is absent."
    gate: "Executable plus VERSION identity gate"
  - claim: required-2026-08-22-profrod-mp4
    state: BLOCKED
    commit: "N/A"
    check: "The one authorized retry selected post 2026-08-22, ToolOfTheDay-916, 9x16 social, and ProfRod under Node v24.19.0, then exited 1 on a Remotion CancelledError for the 404 bed.wav. The timestamp directory was empty and moved under tmp. No MP4, manifest, or perceptual evidence exists."
open_questions:
  - id: q1-link-media-and-one-render
    question: "May the stream run the established idempotent `make link-media`, verify that packages/assets/public/media resolves the already-generated 2026-08-22 bed while the repaired font links resolve all requested faces, and then run exactly one further full 2026-08-22 ProfRod render under Node v24.19.0?"
    status: OPEN
next_three_acts:
  - "Obtain Master's answer to q1; do not run link-media or another render while it remains open."
  - "If authorized, run make link-media, verify the public media link reaches compiled/hud/2026-08-22/bed.wav and the three public font links remain healthy, then run the exact ProfRod 9x16 social no-thumbnail command once under Node v24.19.0."
  - "On success, probe MP4 codec, geometry, duration, audio, and manifest date/brand, create full-duration plus opening/body/outro evidence under SA_Media/tmp, and request operator eyes without self-acceptance; on failure, preserve all residue and fail closed."
---

# SOW — 2026-08-22 ProfRod HUD held on missing public media link

## Outcome first

SOW-07 question 1 was answered RETRY by Master. The incomplete browser cache was
preserved, repaired under the existing Node v24.19.0 runtime, and passed its
executable and VERSION gates. The one authorized second production render then
reached bundling and frame rendering, disproving browser incompleteness as the sole
blocker. It failed closed on a missing served audio path. The required MP4 and
manifest still do not exist, no contact sheet can be generated, and no perceptual
claim is made.

## Cache repair and second render attempt

The incomplete cache from the first attempt is preserved intact at
`SA_Media/tmp/rasa-hud-20260822-profrod/incomplete-remotion-browser-cache-20260823144950`.
Its original healthy ZIP retains SHA-256
`17ef152eba8ffcfebc42e25ab295eb040d8e62455cff7dfcc735b652456d6899`.
`npx remotion browser ensure` then ran with Node v24.19.0. The repaired cache has an
executable Chrome Headless Shell reporting `149.0.7790.0`, a matching `VERSION`
file, and no leftover ZIP.

The exact production command ran once more, under that Node 24 PATH:

```text
npx dt hud-render --post=2026-08-22 --format=9x16 --quality=social --brand=profrod --thumbnail=false
```

It selected the correct date, `ToolOfTheDay-916`, 9x16 social CRF 23, and ProfRod.
Bundling completed far enough for browser tabs to request static assets. The run
then exited 1 with a Remotion `CancelledError`: it could not play
`/public/media/compiled/hud/2026-08-22/bed.wav`, whose browser request returned
404. The complete log is
`SA_Media/tmp/rasa-hud-20260822-profrod/second-render-node24.log`. The empty
production directory `20260823150822` was moved to
`SA_Media/tmp/rasa-hud-20260822-profrod/failed-run-20260823150822`. No further
render was attempted.

## Media falsification diagnosis

**Hypothesis:** the generated bed is healthy, but the isolated worktree was not
provisioned with the machine-local `packages/assets/public/media` symlink that
Remotion needs to serve `bgmSrc`; therefore the browser-facing URL returned 404.

**Direct evidence:** the producer successfully wrote
`SA_Media/compiled/hud/2026-08-22/bed.wav`. It is a 12,960,044-byte RIFF PCM WAV,
16-bit stereo at 48 kHz, with SHA-256
`40a740cf970892e1c4f91c8ae40eec5501bbc0548afe2af47addae16cf699393`.
The staged props name `media/compiled/hud/2026-08-22/bed.wav`. The source comment
at that assignment says Remotion serves `packages/assets/public` and that `media`
is the symlink created by `dt link-media`. That link is absent in this worktree,
and the browser log records the corresponding 404 immediately before the media
playback cancellation.

**What proves the hypothesis wrong:** after an authorized `make link-media`, the
public link resolves this exact WAV but a static-server request for the same URL
still returns 404 or the render still cancels on the same media path.

**Blind spot:** the stream was not authorized to run `make link-media` or another
render after this failure, so browser-level resolution through a repaired link is
not yet observed.

## Font falsification diagnosis and local repair

**Hypothesis:** every font 404 came from the same provisioning omission at the
font seam: the three expected public font links were absent even though the vault
font files were healthy.

**Direct evidence:** the render log records 404s for Fraunces, Source Serif 4, and
Routed Gothic. Before repair, `packages/assets/public/fonts`,
`packages/hud-sm-shorts/public/fonts`, and `packages/image/assets/fonts` were all
absent. The repository calls `link-fonts` idempotent; its implementation only
resolves the existing media root, ensures directories, and creates those three
links, with no network operation. Master authorized running it if those facts held.
`make link-fonts` exited zero and all three links now target
`SA_Media/source/fonts`. Every font named by the failed browser requests exists at
that target.

**What proves the hypothesis wrong:** with the repaired links present and their
target files readable, a later authorized render still returns 404 for the same
font URLs.

**Blind spot:** no rerender was authorized after link repair, so successful browser
loading is not yet observed and visual font correctness remains exclusively for
operator eyes after a full MP4 exists.

## Why the gates passed

The full source gate did not establish render readiness. `make verify` invokes
`doctor`, but `doctor` verifies the vault's font files and hashes, not whether the
worktree's public symlinks exist. HUD render preflight only rejects when both
`bgmSrc` and `voiceoverSrc` are empty; it does not resolve the populated `bgmSrc`
through the public directory before allocating a timestamp and invoking Remotion.
The normal `worktree-provision` path runs both `link-media` and `link-fonts`, but
this recovery worktree was constructed from an exact reconciled commit and then
manually installed, so that machine-local step was missed. This is a production
preflight gap to charter separately after fulfillment; it is not silently fixed in
this content stream.

## Perceptual checkpoint and channel audit

There is still no full MP4, manifest, contact sheet, or targeted frame set.
Operator eyes cannot yet be requested. All failure facts, falsification fields, and
the next ruling request are durable in this successor; SOW-07 remains unchanged.
