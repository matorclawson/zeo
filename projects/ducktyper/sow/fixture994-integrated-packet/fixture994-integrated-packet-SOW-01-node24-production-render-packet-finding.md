---
sow: fixture994-integrated-packet
n: 1
schema_rev: 17
project: ducktyper
status: FINDING
lifecycle: RECON
created: '2026-08-27'
updated: '2026-08-27'
genre: sow
restaufwand: 1
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
requested_by: "operator directive 2026-08-27"
depends_on:
  - "ruling: RULING-383"
branch: stream/fixture994-integrated-packet-20260827
last_head_sow_repo: e0cf95cd
last_head_work_repo: 5233dfd4
issue_first: true
ledger:
  - claim: fixture-994-exact-head-production-packet
    state: SHIPPED
    commit: ducktyper@5233dfd4
    check: "Node v24.19.0 npx dt episode-render --episode=994-fixture-llmals-semantic-composition --ratio=9x16 --quality=social exited 0; ffprobe proves an H.264 1080x1920 MP4 with AAC stereo audio; episode-midpoints emitted all three authored hold frames."
    gate: "RULING-383 artifact packet evidence"
---

# SOW-01: Fixture 994 integrated exact-head packet finding

## Scope and result

This is a bounded, source-unchanged reproduction from
`ducktyper@5233dfd4` only. The fresh child worktree was provisioned through
the documented `make worktree-provision ... skip_create=1` flow under Node
`v24.19.0`; it symlinked the primary `.env`, installed dependencies, and linked
the media vault and fonts.

The public production route completed without a fixture exception:

```text
npx dt episode-render --episode=994-fixture-llmals-semantic-composition --ratio=9x16 --quality=social
```

It created the declared MP4, companion baked cover, and manifest under the
render root. `dt episode-midpoints` separately compiled/materialized the same
fixture and emitted its three authored hold frames.

## Evidence packet

| Evidence | Path / measured result |
| --- | --- |
| Production MP4 | `/Users/rodbot/Documents/SA_Media/renders/episodes/994-fixture-llmals-semantic-composition/20260827150201/994-fixture-llmals-semantic-composition_9x16_social.mp4` |
| Cover / declaration | `.../20260827150201/994-fixture-llmals-semantic-composition_cover.png`; `manifest.json` declares `gitSha: 5233dfd4`, `EpisodeCover`, 2 opening frames at 30fps |
| Decoding | 5,183,419-byte H.264 1080x1920 MP4; 30fps; video duration 14.300s; container duration 14.357333s |
| Audio | AAC stereo, 48kHz, duration 14.357333s; `volumedetect` mean -22.8dB and max -4.5dB |
| Midpoints | `/Users/rodbot/Documents/SA_Media/renders/episodes/994-fixture-llmals-semantic-composition/20260827150345/midpoints/` — semantic-01, semantic-02, semantic-03 PNGs |
| Full-duration sheet | `/Users/rodbot/Documents/SA_Media/tmp/fixture994-integrated-packet-20260827/full-duration-contact-sheet.png` |
| Machine evidence | `/Users/rodbot/Documents/SA_Media/tmp/fixture994-integrated-packet-20260827/{ffprobe.json,audio-volumedetect.log,SHA256SUMS.txt,episode-render.log,midpoints.log}` |

The MP4 SHA-256 is
`c71c51ef1273ccbc576413fa5d27bba5fe000aaf1cd4a9b38cc9f02ab6bb50c6`.
This is mechanical evidence only; it is not an operator visual/audio acceptance.

## RULING-383 boundary

Fixture 994 now has an exact-head candidate packet for operator review. This
does not close RULING-383: the generic repairs must still be reconciled with a
fresh E04 packet and both outputs require operator eyes/ears acceptance. No
Episode 004 render, source repair, caller wiring, PR, or merge was performed in
this stream.

## Operator checkpoint

Operator eyes/ears are requested for the full-duration contact sheet, the three
midpoints, and the decoded MP4. The review question is: does the rendered
fixture remain visually coherent through every semantic beat, with legible
composition and expected audible mix, rather than merely existing as a decoded
file?

All decisions/ruling-requests this session are filed in the SOW chain: yes.
