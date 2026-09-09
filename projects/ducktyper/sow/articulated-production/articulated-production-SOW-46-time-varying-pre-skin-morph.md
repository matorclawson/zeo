---
sow: articulated-production
n: 46
schema_rev: 17
project: ducktyper
status: DESIGN
lifecycle: DESIGN-MEMO
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
done_when: make verify exits0 and independent mesh coordinates prove morph before
  skinning with exact playback and refusal cases
restaufwand: 3
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/ducktyper
requested_by: operator directive 2026-09-09
---

# Time varying pre-skin morph continuation

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** DESIGN

SOW45 records real external prerequisites but independent original scope remains
implementable. Continue personally under the standing operator directive. No new
Runtime authority or cast approval is needed to implement the agreed mathematical
pre-skin delta d(t) from bible v2 section14.3. Do not confuse this with qualified
cast art or compatible path morphs. This increment addresses dynamic LBS deltas.

Ground: rigging/src/resolve.ts currently reads only constant part.preSkinDeltas;
no time-varying morph field is admitted. The existing source clock, interpolation,
layer priority, bind inverses and shared consumers are the correct insertion points.

Decision: promote morphs to a distinct first-class performance.morphTracks channel.
Each track names an existing mesh part, exact key times and full topology-matched
bind-space point deltas; replace/blend/addDelta have explicit priority, weight and
reference semantics. Rig capability and per-mesh maximum delta domain are required.
Reuse numeric key sampling and the existing mapped performance time. Apply final
resolved delta before LBS, then actor/camera exactly once. Morph-key events use the
same exact projection. Static preSkinDeltas remain the initial delta when layers
are absent. Empty tracks do nothing; duplicate IDs/times, topology errors, missing
mesh/capability/domain, active equal-priority writes, nonfinite arithmetic and
sampled displacement outside domain refuse. No multiplyRatio or post-skin mode.

Independent hand-calculated geometry must distinguish pre-skin from post-skin
application, exact keys/left limits, repeated/held time and out-of-order seeks.
Existing accepted cast has no morph tracks and must remain unchanged. Run full
product gate before committing. File next resting receipt with actual outcome;
SOW45's external prerequisites and original broader scope remain open.
