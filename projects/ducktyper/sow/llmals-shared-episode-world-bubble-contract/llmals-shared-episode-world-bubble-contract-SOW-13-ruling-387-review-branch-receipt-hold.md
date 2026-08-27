---
sow: llmals-shared-episode-world-bubble-contract
n: 13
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
supersedes: llmals-shared-episode-world-bubble-contract-SOW-12-ruling-387-published-session-receipt-hold.md
---

# SOW-13: RULING-387 review-branch receipt hold

## Append-only review identity correction

The rebase onto the current merged org trunk rewrote the session's RULING-387
commit again. The review branch now carries the ruling at `org@14a0d764`,
sourced from Sparring's immutable isolated ruling commit `org@8103809a`.
SOW-11 and SOW-12 remain historical receipts and are not rewritten.

No binding order changes: RULING-383 remains first; accepted Production Engine
v1 follows; SFX catalog repair/quarantine precedes callers; episode/HUD
SurfacePlans author semantic `SfxIntentV1` before a frozen StoryPackageV1;
deterministic `SoundDesignPlanV1` and one shared render bus follow; two
materially different operator-accepted bundle mixes then satisfy six-output
proof before ten-bundle cadence qualification.

The review branch will not be rebased again before its PR is opened. The active
`sfx-catalog-repair` stream remains limited to permitted pre-release catalog
truth and quarantine, and neither closes RULING-383 nor grants caller wiring,
mix acceptance, release, or cadence claims.
