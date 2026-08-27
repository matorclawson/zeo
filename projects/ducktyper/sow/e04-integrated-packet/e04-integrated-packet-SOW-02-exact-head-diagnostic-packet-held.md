---
sow: e04-integrated-packet
n: 2
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: HANDOVER
created: '2026-08-27'
updated: '2026-08-27'
genre: sow
done_when: "Operator eyes/ears reject or accept the E04 diagnostic packet after the generic cast/prop overlap defect is repaired and a fresh exact-head packet is rendered."
restaufwand: 1
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
requested_by: "operator directive 2026-08-27"
depends_on:
  - "ruling: RULING-383"
supersedes: e04-integrated-packet-SOW-01-exact-head-render-running-held.md
branch: stream/e04-integrated-packet-20260827
last_head_sow_repo: 47bc0eed
last_head_work_repo: 5233dfd4
issue_first: true
ledger:
  - claim: e04-exact-head-diagnostic-packet
    state: FINDING
    commit: ducktyper@5233dfd4
    check: "Public Node v24.19.0 episode-render completed; ffprobe decoded H.264 1080x1920 30fps plus AAC stereo 48kHz; 24 hold-frame PNGs completed."
    gate: "RULING-383 artifact packet evidence; not operator acceptance"
---

# SOW-02: E04 exact-head diagnostic packet held

## Mechanical packet

The public source-unchanged route completed from `ducktyper@5233dfd4`:

| Evidence | Path / measured fact |
| --- | --- |
| MP4 | `/Users/rodbot/Documents/SA_Media/renders/episodes/004-skill-tool-boundaries/20260827151752/004-skill-tool-boundaries_9x16_social.mp4` |
| Cover and manifest | Same directory; manifest declares `gitSha: 5233dfd4`, `brand: profrod`, and `EpisodeCover` with two opening frames |
| Decode | 70,420,584-byte H.264 1080x1920, 30fps; AAC stereo 48kHz; container duration 158.378667s |
| Audio instrument | mean -21.0dB, max -1.6dB; raw log at `/Users/rodbot/Documents/SA_Media/tmp/e04-integrated-packet-20260827/audio-volumedetect.log` |
| SHA-256 | `0a5d3e63b03cf894bc9510b6d4942e9f540fca2abf2895b3558c5e92f7da640e` |
| Midpoints | `/Users/rodbot/Documents/SA_Media/renders/episodes/004-skill-tool-boundaries/20260827153113/midpoints/` — 24 authored hold frames |
| Full-duration sheet | `/Users/rodbot/Documents/SA_Media/tmp/e04-integrated-packet-20260827/full-duration-contact-sheet.png` |
| Machine receipts | `/Users/rodbot/Documents/SA_Media/tmp/e04-integrated-packet-20260827/{ffprobe.json,audio-volumedetect.log,SHA256SUMS.txt,manifest.json,contact-sheet.log}` |

## Hold and explicit non-claim

Fixture 994 is operator-rejected for a cast/prop overlap. This E04 packet does
not cure, supersede, or bypass that generic defect. It is diagnostic evidence
only and has not received operator eyes/ears acceptance. No production candidate
or release claim is authorized. The next render must use the generic repair and
be newly inspected for the same overlap class.

