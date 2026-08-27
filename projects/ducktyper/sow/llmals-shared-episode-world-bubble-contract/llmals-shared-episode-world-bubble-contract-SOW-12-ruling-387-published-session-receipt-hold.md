---
sow: llmals-shared-episode-world-bubble-contract
n: 12
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: HANDOVER
created: '2026-08-27'
updated: '2026-08-27'
genre: sow
done_when: "The RULING-383 exact-head fixture-994 and E04 packets are operator-accepted; then the RULING-384 through RULING-387 engine, story, catalog and sound-design DAG is completed in order."
restaufwand: 10
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
requested_by: "ruling: RULING-387"
depends_on:
  - "ruling: RULING-381"
  - "ruling: RULING-382"
  - "ruling: RULING-383"
  - "ruling: RULING-384"
  - "ruling: RULING-385"
  - "ruling: RULING-386"
  - "ruling: RULING-387"
supersedes: llmals-shared-episode-world-bubble-contract-SOW-11-ruling-387-sound-design-engine-dag-hold.md
---

# SOW-12: RULING-387 published-session receipt hold

## Append-only correction

SOW-11 correctly records RULING-387's binding DAG but cited the pre-rebase
session merge `org@6339992c`. Protected-session rebase rewrote that transient
merge. The published session branch instead carries the ruling at
`org@5aac37dc`, sourced from Sparring's immutable ruling commit
`org@8103809a`.

This changes no scope, disposition, dependency or guardrail from SOW-11. The
RULING-383-first sequence remains: accepted fixture-994/E04 evidence, then
Production Engine v1; catalog repair/quarantine before callers; semantic
episode/HUD `SfxIntentV1` before StoryPackageV1 freeze; deterministic
`SoundDesignPlanV1` after freeze; one shared render bus; two materially
different operator-accepted bundle mixes; then six-output and ten-bundle
cadence qualification.

`sfx-catalog-repair` remains strictly pre-release catalog work and does not
close RULING-383 or authorize caller wiring, final mixes, a release, or a
production cadence claim.
