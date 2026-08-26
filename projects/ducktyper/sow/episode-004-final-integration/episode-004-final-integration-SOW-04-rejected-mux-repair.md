---
sow: episode-004-final-integration
project: ducktyper
n: 4
rev: d
schema_rev: 17
incarnation: 20260824-episode-004-final-integration
created: 2026-08-24
updated: 2026-08-24
supersedes: c
requested_by: "operator directive 2026-08-24"
status: PROGRESS
lifecycle: SELF-CORRECTION
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-episode-004-final-integration-20260824
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-episode-004-final-integration-20260824
branch: stream/episode-004-final-integration-20260824
last_host: matormini-01
last_head_sow_repo: self
last_head_work_repo: a77a2ada
issue_first: true
done_when: "final muxed MP4 proves moving zeppelin, non-occluding bubbles, gradual chiptune tail, and Follow for more plus @profrodai outro, with full contact sheet and operator eyes"
restaufwand: 4
next_three_acts: ["audit rejected mux and three omitted regression commits", "repair GP motion bubble placement audio outro", "full rerender with timestamped visual and audio proofs"]
---

# SOW 04 — Rejected final mux repair

## Hypotheses and falsifiers

1. Zeppelin static pop-in: Phase 2 dispatcher mounts at its settled rectangle
without existing GP/dynamics trajectory. **Falsifier:** frame sequence shows
position/tilt follows the existing dynamics primitive from offscreen through
settle and clear/exit.
2. Bubble occlusion: baked placement treats the speaker’s current rectangle or
future action envelope incorrectly at the cited dialogue windows. **Falsifier:**
final frame strips at 0:16, 0:51, 1:14 and every dialogue hold show speaker art
outside bubble geometry.
3. Abrupt chiptune: source envelope is not represented in final mux, or an
earlier audio segment cuts before the fade. **Falsifier:** mux waveform and a
transition clip show continuous declining BGM power through outro lead-in.
4. Missing handle: outro policy/source is not on final composition path.
**Falsifier:** final outro frame visibly contains both Follow for more and
@profrodai.

Direct evidence is the operator’s final-MP4 rejection; the artifact exists at
`SA_Media/renders/episodes/004-skill-tool-boundaries/20260824150916/` but is not
accepted. Blind spots: stills cannot establish sound continuity or trajectory;
each claim requires the final mux/temporal frame sequence. The three omitted
release-regression commits are audited before any equivalence claim.
