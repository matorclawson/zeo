---
sow: cast-svg-animation-architecture
project: ducktyper
n: 3
rev: c
schema_rev: 17
created: 2026-08-24
updated: 2026-08-24
supersedes: 2
requested_by: "RULING-373-cast-svg-animation-cels-and-head-rig-boundary.md"
status: PROGRESS
lifecycle: DESIGN-MEMO
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-cast-svg-animation-architecture-20260823
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-cast-svg-animation-implementation-20260824
branch: stream/cast-svg-animation-implementation-20260824
last_host: matormini-01
last_head_sow_repo: 74c959e8
last_head_work_repo: 618db058
issue_first: true
done_when: "One bounded implementation branch provides all-cast tagged animation resolution, source-backed validation fixtures, one hash-bound ProfRod head-rig contract, and renderer/no-raster tests; any unprovided Mator/Quackster sequence art is explicitly held for operator assets rather than fabricated."
restaufwand: 3
next_three_acts:
  - "Read RULING-373 and current main plus concurrent cast promotion/wrapper retirement deltas"
  - "Implement the generic data contract, action-local resolver, manifest/purity validation, and test fixtures"
  - "Use only real approved art; render proof only if a rig-ready source exists, otherwise file the exact asset checkpoint"
ledger:
  - claim: "RULING-373 receipt and scoped implementation branch established"
    state: SHIPPED
    commit: self
    check: "git -C /private/tmp/ducktyper-cast-svg-animation-implementation-20260824 rev-parse HEAD -> 618db058; git show cb055b17:ruling/RULING-373-cast-svg-animation-cels-and-head-rig-boundary.md identifies q1=A and q2=A."
    gate: "fresh-base and ruling receipt audit"
---

# SOW-03 — RULING-373 receipt and implementation start

This successor receives `RULING-373` (Sparring commit `cb055b17`, PR 40 at
filing time). It adopts q1=A: independently addressable genuine-SVG cel
sequences, no physical atlas; and q2=A: one hash-bound ProfRod head-only pilot
only, with body movement remaining full-SVG cels.

The four corrections are binding implementation work:

1. an action sequence runs on an action-local clock and `once`/hold cannot be
   derived from global composition modulo;
2. a required narrative motion cue with no matching capability is a compile or
   validation failure, never a default-pose fallback;
3. new idle behaviour is descriptor-gated and suppressible; it does not become
   a third unconditional global idle loop; and
4. the live Quackster SVG status is re-measured on the current base instead of
   repeating RULING-373's older wrapper claim.

The implementation may add contract types, pure resolver/validator tests, and
an isolated head-rig renderer only if an exact approved semantic SVG source
exists. The operator has not supplied artwork for Mator greeting-wave or a
Quackster flourish/hover sequence. This stream must not fabricate cels or
spend provider credits: it will build fixtures/contracts and stop at the
operator-asset checkpoint for those named sequences.

No full-body rig, physical atlas, new runtime dependency, raw SVG injection,
or registry mapping of opaque artifacts is in scope.
