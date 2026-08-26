---
sow: prop-variation-grammar
project: ducktyper
rev: f
n: 6
schema_rev: 17
created: 2026-08-24
updated: 2026-08-24
supersedes: e
requested_by: "operator direction: 3D orbital behavior after identity approval"
status: PROGRESS
lifecycle: DESIGN-MEMO
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-world-prop-registry-integration-20260824
branch: stream/world-prop-registry-integration-20260824
last_host: matormini-01
last_head_sow_repo: 0659568
last_head_work_repo: 95f6fb54
issue_first: true
done_when: "A new deterministic pseudo-3D Orbit/OrbitalProp SHA has bounds/replay/depth-order tests and a five-phase visual proof, then is re-submitted to Sparring"
restaufwand: 2
next_three_acts:
  - "Add bounded near/far scale, opacity and z-index from the existing orbit phase only."
  - "Prove deterministic replay and near/far ordering; render a five-phase depth contact sheet."
  - "File held successor and submit exact new SHA/evidence to Sparring."
ledger:
  - claim: 3d-depth-contract-is-bounded-and-deterministic
    state: VERIFIED
    check: "design/2026-08-24-sputnik-pseudo-3d-orbit-depth.md fixes far/near limits and derives depth from the existing ellipse angle only"
    gate: "design review"
---

# SOW-06 — Sputnik pseudo-3D depth and Sparring request

**Created:** 2026-08-24 · **Last-updated:** 2026-08-24 · **Status:** PROGRESS

Operator accepts the converted Sputnik identities but requires orbital depth. This successor adds
only deterministic pseudo-3D rendering: near/far scale, opacity and stacking come from the existing
bounded ellipse phase. It explicitly does not create a 3D simulation, second trajectory, random
variation, scene edit or new provider call.

The new implementation SHA requires a new Sparring ruling even though the asset identity was
previously approved.
