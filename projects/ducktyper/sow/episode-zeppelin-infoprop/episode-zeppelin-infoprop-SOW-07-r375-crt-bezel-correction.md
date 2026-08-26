---
sow: episode-zeppelin-infoprop
project: ducktyper
n: 7
rev: g
schema_rev: 17
incarnation: 055218e9
resume_cost: 2
created: 2026-08-24
updated: 2026-08-24
supersedes: f
requested_by: "operator visual direction 2026-08-24"
status: PROGRESS
lifecycle: SELF-CORRECTION
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-episode-zeppelin-infoprop-20260824
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-episode-zeppelin-phase2-codex-20260824
branch: stream/episode-zeppelin-phase2-codex-20260824
last_host: matormini-01
last_head_sow_repo: c73f5ea
last_head_work_repo: 52596118
issue_first: true
done_when: "Bitcount registration and bezel-clipped CRT treatment pass comic-episodes typecheck and lint, and real full-frame plus close-up stills exist under SA_Media/tmp"
restaufwand: 3
next_three_acts:
  - "measure the approved SVG's existing teal rounded display bezel from the unmodified art"
  - "register Bitcount Single through the established Remotion FontFace route and constrain the CRT treatment to that bezel"
  - "render one real full-frame and one close-up proof under SA_Media/tmp, then file a resting successor"
ledger:
  - claim: "prior-paper-screen-treatment-is-superseded"
    state: SUPERSEDED
    commit: "ducktyper@52596118"
    check: "operator review identified the broad cream/paper treatment as not an in-universe CRT bezel"
    gate: "operator visual direction"
---

# SOW — Episode 004 zeppelin InfoProp · R375 CRT-bezel correction

## Binding correction

The zeppelin's information text must remain entirely inside the approved
art's existing green/teal rounded screen bezel. It must not read as a paper
sheet, independent card, overlay, or alteration of the external zeppelin
silhouette. The previous `dataRegion` and paper treatment are therefore not
release-ready even though their anchor/collision proof remains valid.

`BitcountSingle-VariableFont_CRSV,ELSH,ELXP,slnt,wght.ttf` from
`SA_Media/source/fonts` is the required face. It will be loaded through the
same `staticFile` + gated `FontFace` route used by the episode's other fonts;
no local-only font path and no vendored copy are permitted. The screen may use
a restrained phosphor/scanline treatment only inside its rounded clip and only
where contrast remains legible.

## Non-goals / invariant boundary

Do not change zeppelin source art or its SHA, fixed-anchor collision geometry,
scene ownership, audio/music, mouth assets, URL policy, or the episode's other
visual systems. No production MP4 belongs to this correction. Its evidence is
one full-frame and one enlarged screen close-up, both under `SA_Media/tmp`,
and must be handed to the release integration stream only after the separate
music and Quackster-mouth streams are ready.

## Acceptance probes

- The measured `dataRegion` is documented against the unmodified genuine-SVG
  SHA and sits within the teal rounded bezel at every displayed frame.
- The text and terminal treatment are clipped to the bezel with conservative
  inset padding; no independent rectangle extends beyond it.
- Bitcount Single is registered before Remotion frame capture rather than
  silently relying on an operating-system fallback.
- A real Episode 004 display frame and a close-up prove readable text, intact
  silhouette, and no collision with the dialogue lane.
