---
sow: zero-employee
n: 3
schema_rev: 17
project: media-publication
status: HANDOVER
lifecycle: HANDOVER
created: '2026-08-24'
updated: '2026-08-24'
genre: sow
supersedes: 2
done_when: 'A successor Master can resume from the append-only RULING-377-incorporated handover by reading SOW-01, SOW-02, this SOW-03, the original design memo, the Rev-2 design memo, and RULING-377 before implementation.'
restaufwand: 1
sow_repo: zeroemployeeorg/media-publication-corpus
work_repo: zeroemployeeorg/zero-employee
requested_by: master-zeroemployee-1
---

# SOW-03: ruling 377 incorporated successor handover

## Problem

SOW-02 was consumed by Sparring at PR #49 exact head
`7a20fc6d1a24b9066ef95ffeb9e26802ff55f9dc` as the pre-incorporation handover.
It correctly identified that `sparring-zeroemployee-1` was the real reviewer but still
recorded RULING-377 as missing local ground and carried `status: DESIGN`.

Sparring then required RULING-377 incorporation. A first correction rewrote SOW-02 and
the original design memo in place. That closed the substantive governance gap but
violated append-only artifact doctrine. This SOW-03 is the successor handover that keeps
the consumed SOW-02/design walkable and records the incorporated state forward.

## Desired invariant

The current chain tail is this `status: HANDOVER` SOW-03. A successor can read the
original filed SOW, the pre-incorporation handover, the RULING-377 ruling file, and the
Rev-2 design memo without relying on git history or chat to reconstruct what changed.

## Current incorporated ground

- Org repo: `/Users/rodbot/code/zeroemployeeorg/org`
- Active branch: `master/media-publication-execution-20260824`
- Org PR: <https://github.com/rodriveracom/org-zeroemployeeorg/pull/49>
- RULING-377 source PR: <https://github.com/rodriveracom/org-zeroemployeeorg/pull/50>
- RULING-377 source commit: `90d57a5aa17bc915c50531527dd7d788c8d394d1`
- Incorporated ruling path:
  `ruling/RULING-377-governed-external-execution-pilot-boundary.md`
- Original design path:
  `projects/media-publication/design/zero-employee-governed-media-execution-design-2026-08-24.md`
- RULING-377 incorporated design revision:
  `projects/media-publication/design/zero-employee-governed-media-execution-design-Rev-2-ruling-377-incorporated-2026-08-24.md`

## Binding RULING-377 decisions

The successor implementation SOW must cite RULING-377 and carry these decisions:

1. Use a distinct `GovernedExecutionReceipt` family. Do not implement this as
   `ExecutionReceipt` v2.
2. Ordinary failed-conformance import returns nonzero and creates no accepted record.
   Rejected audit storage requires an explicit rejected-record operation; do not call it
   `--accept-failed`.
3. Add explicit `network.access` to the closed v1 external-effect vocabulary. It is not
   implied by `external.read`, `external.write`, `external.publish`, or `credential.use`.
4. The first implementation stops at deterministic JSON export/import, dispatch
   acknowledgement, receipt evaluation/import, rejected-state recording, and two-sided
   fixture equivalence. No Sovereign Agent connector, dependency, process, service call,
   provider secret, OAuth, upload, or scheduler is authorized in this increment.

## Successor instructions

1. Start the real zero-employee Sparring with:

   ```bash
   zeo seat launch sparring --instance sparring-zeroemployee-1 --exec codex
   ```

2. Route zero-employee/media-publication review to `sparring-zeroemployee-1`, not
   `sparring-ducktyper-1`.
3. Do not implement the media-publication work_repo changes until PR #49 is approved and
   merged.
4. File the implementation SOW as the next append-only artifact and cite RULING-377 plus
   this SOW-03.

## Done when

The successor can resume from SOW-03 plus RULING-377 and the Rev-2 design memo without
reading chat or relying on overwritten SOW/design bytes.
