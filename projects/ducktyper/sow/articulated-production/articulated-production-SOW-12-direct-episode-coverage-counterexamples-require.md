---
sow: articulated-production
n: 12
schema_rev: 17
project: ducktyper
status: FINDING
lifecycle: RECON
created: '2026-09-08'
updated: '2026-09-08'
genre: sow
restaufwand: 4
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/ducktyper
requested_by: operator directive 2026-09-08
branch: master/dtp3-rigging-20260907
incarnation: principal-ducktyper-dtp3-20260907-codex
issue_first: true
next_three_acts:
- Refuse overlapping articulated moment ownership and a content duration that truncates
  its interval
- Enforce the same timeline checks at compiler, compiled schema and actual composition
  boundaries
- Repeat required verification after the concrete repair and publish one corrected
  candidate
---

# Direct episode coverage counterexamples require refusal

**Created:** 2026-09-08 · **Last-updated:** 2026-09-08 · **Status:** FINDING

Continues SOW 11. The episode integration implementation is committed at
ce88bda51c686eb3111f1968303b80f2708ee175. Full make verify passes. The real Remotion
composition renders the duck and robot, and the default opt-in refusal creates no file.
The 132-frame 1080-square 30fps clip and stills live in
/Users/rodbot/Documents/SA_Media/rigging/dtp3-20260908. The hand-computed duck foot
pixels at (430,749) and (440,760) remain exactly charcoal and orange at frames30/45
during the authored legacy push-in. This supports single camera application, not paint approval.

Adversarial source audit found two gaps in direct compiled-IR consumption. Hypothesis:
per-moment admission cannot prove its sample interval survives first-match moment dispatch
and the episode content duration. Direct evidence is the adjacent JSON: clone the compiled
fixture; extend the first legacy moment end/duration to 2000ms while the duck begins at
1000ms; CompiledEpisodeSchema admits it. Separately set meta.totalDurationMs to1000ms
while the duck ends at3000ms and robot at5000ms; schema admission still passes. The
composition selects moments by first match and derives its outro from totalDurationMs.
Falsifier: either altered object must refuse. Current observations do not. This is an
implementation defect even though the normal compiler supplies sequential timing.
Blind spot: this probe is semantic admission, not a whole-episode painter/occlusion proof.

Decision under operator delegation: add a shared episode timeline admission checking that
articulated intervals are inside declared content, do not overlap any other moment, and
have unambiguous moment ids. Wire it into compiled schema, compiler diagnostics and direct
EpisodeComposition props. Keep the legacy-only episode path unaffected. Add regression
cases and rerun the gate after repair. Do not publish ce88bda5 as the final candidate.

A further explicit boundary added during integration: visible-speaker speech refuses until
articulated speaker anchors and facial timing are bound; hold and voiceOnly remain usable.
This avoids creating a legacy bubble for an unrendered cast member. Richer acting remains
in SOW03's open work. Browser byte verification does not claim image authorship or paint.
The square preview's existing brand footer still labels itself9x16; measured output is
1080x1080. This unrelated preexisting chrome label is recorded, not silently repaired here.

All decisions/ruling-requests this session are filed in the SOW chain: yes.
