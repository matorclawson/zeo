---
sow: e04-integrated-packet
n: 1
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: HANDOVER
created: '2026-08-27'
updated: '2026-08-27'
genre: sow
done_when: "A source-unchanged, exact-head E04 MP4, cover, manifest, hold-frame midpoints, full-duration contact sheet, decoded audio checks, and operator eyes/ears verdict exist; the packet must explicitly report any cast/prop overlap."
restaufwand: 1
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
requested_by: "operator directive 2026-08-27"
depends_on:
  - "ruling: RULING-383"
branch: stream/e04-integrated-packet-20260827
last_head_sow_repo: e0cf95cd
last_head_work_repo: 5233dfd4
issue_first: true
ledger:
  - claim: e04-exact-head-diagnostic-render
    state: IN_PROGRESS
    commit: ducktyper@5233dfd4
    check: "Node v24.19.0 public episode-render route passed materialization and audio preflight before beginning the full Remotion encode; no output artifact is claimed until the renderer exits and artifacts are decoded."
    gate: "RULING-383 artifact packet evidence"
---

# SOW-01: E04 exact-head diagnostic render held

## Scope

This stream owns only a source-unchanged reproduction of Episode 004 from
`ducktyper@5233dfd4`, the integrated master head. It makes no source repair,
does not introduce an E04 exception, does not wire SFX callers, and cannot
claim a release candidate.

The child worktree is provisioned with the documented vault/font links and
Node `v24.19.0`. The public route invoked is:

```text
make episode-render episode=004-skill-tool-boundaries ratio=9x16 quality=social brand=profrod
```

Materialization cache-hit all 23 voice events, and render audio preflight
reported 23/23 required voice files and 5/5 optional audio files present. The
full Remotion/ffmpeg encode began under the public route and remains in
progress at this handover; therefore no MP4, cover, manifest, midpoint,
contact-sheet, audio, or perceptual-success assertion is made here.

## RULING-383 and operator boundary

Fixture 994 was operator-rejected for a cast/prop overlap while this E04 encode
was already running. That rejection keeps RULING-383 open. This E04 run is
diagnostic only: any completed evidence must be reviewed for the same class of
overlap and disclosed as a finding, never used to imply acceptance.

The next holder must wait for the current encoder's terminal result, then either
produce the declared evidence packet or record the exact failed stage. Operator
eyes/ears are required for any completed render; no release is authorized.

