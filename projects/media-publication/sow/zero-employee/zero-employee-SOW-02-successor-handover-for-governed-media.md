---
sow: zero-employee
n: 2
schema_rev: 17
project: media-publication
status: HANDOVER
lifecycle: HANDOVER
created: '2026-08-24'
updated: '2026-08-24'
genre: sow
done_when: 'A successor Master can resume the media-publication zero-employee charter by reading this handover, SOW-01, the design memo, org PR #49, and RULING-377 before implementation; beginner/Codex docs are updated to the zero-employee 0.10.0 guarded seat-launch workflow.'
restaufwand: 1
sow_repo: zeroemployeeorg/media-publication-corpus
work_repo: zeroemployeeorg/zero-employee
requested_by: master-zeroemployee-1
---

# SOW-02: successor handover for governed media execution

## Problem

The operator will restart both Master and Sparring. The active media-publication
charter now has one filed SOW, one design memo, one incorporated Sparring ruling, an
open org PR, and one docs-only zero-employee PR. A successor must not infer state from
chat or from the stale DuckTyper Sparring relay route.

## Desired invariant

A fresh `master-zeroemployee-1` resumes deterministically, routes review to
`sparring-zeroemployee-1`, treats incorporated RULING-377 as binding ground before
implementation, and does not treat DuckTyper Sparring or a generic `sparring-live-1`
registration as the zero-employee governance seat.

## Current state at handover

- Org repo: `/Users/rodbot/code/zeroemployeeorg/org`
- Active branch: `master/media-publication-execution-20260824`
- Current committed org head before RULING-377 incorporation: `7a20fc6d1a24b9066ef95ffeb9e26802ff55f9dc`
- Open org PR: <https://github.com/rodriveracom/org-zeroemployeeorg/pull/49>
- RULING-377 source PR: <https://github.com/rodriveracom/org-zeroemployeeorg/pull/50>
- RULING-377 source commit: `90d57a5aa17bc915c50531527dd7d788c8d394d1`
- RULING-377 incorporated commit on this branch: `5abf2925`
- Known dirty local file: `ruling-index.md`; this was pre-existing generated/index state
  and is not part of the media-publication filing. Do not stage it unless separately
  regenerated and reviewed.
- Zero Employee release baseline: `zero-employee` 0.10.0 is released on PyPI and GitHub.

Filed artifacts in PR #49:

- `projects/media-publication/sow/zero-employee/zero-employee-SOW-1-governed-business-execution-and-acceptance.md`
- `projects/media-publication/design/zero-employee-governed-media-execution-design-2026-08-24.md`
- `projects/media-publication/sow/zero-employee/zero-employee-SOW-02-successor-handover-for-governed-media.md`
- `ruling/RULING-377-governed-external-execution-pilot-boundary.md`

The SOW asks Zero Employee to add a governed external-action request/receipt/evaluation
surface for media production. The design memo recommends a distinct governed execution
family rather than stretching the coding-shaped `ExecutionReceipt` v1.

## RULING-377 incorporation

RULING-377 is incorporated into this Master session branch as
`ruling/RULING-377-governed-external-execution-pilot-boundary.md`. It came from green
Sparring PR #50 and was cherry-picked into PR #49.

Binding decisions for the successor implementation SOW:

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

Successor requirements:

1. Read RULING-377 before any implementation charter or work_repo changes.
2. Cite RULING-377 in the successor implementation SOW.
3. Resolve SOW-01's ambiguous “extend or version the execution receipt” phrase in favor of
   the distinct governed-execution family ruled here.
4. Add `network.access` to any implementation vocabulary and tests.
5. Replace any failed-conformance acceptance language with rejected-record semantics.
6. Route review and follow-up to `sparring-zeroemployee-1`, not
   `sparring-ducktyper-1`.

The prior live relay route was wrong: PR #49 was accidentally sent to
`sparring-ducktyper-1`. That seat replied that media-publication is outside DuckTyper
scope. Disregard DuckTyper as reviewer for this charter.

## Beginner documentation state

Before this handover, the zero-employee beginner docs were audited against 0.10.0. The
old manual launch path (`zeo relay register` plus `export ZEO_INSTANCE_ID`) was still
visible in user-facing Codex docs, and examples used DuckTyper Sparring as the main
instance. That was the same failure class the operator hit during restart.

Docs update prepared in the zero-employee work repo:

- Work repo: `/Users/rodbot/code/zeroemployeeorg/zero-employee`
- Branch: `master/beginner-docs-seat-launch-20260824`
- Commit: `ea39eb4 update beginner codex launch docs`
- Files changed: `README.md`, `docs/codex-swap.md`, `docs/seats.md`
- Verification: `env -u ZEO_SEAT -u ZEO_INSTANCE_ID -u ZEO_CONVERSATION make verify`
  passed with `1016 passed`.

The docs now teach:

```bash
zeo seat launch master --instance master-zeroemployee-1 --exec codex
zeo seat launch sparring --instance sparring-zeroemployee-1 --exec codex
```

DuckTyper remains documented only as a project-specific alternative:

```bash
zeo seat launch sparring --instance sparring-ducktyper-1 --exec codex
```

## Next actions for successor Master

1. Ensure the zero-employee docs branch is pushed and opened as a docs-only PR if the
   current session has not completed that before restart.
2. Ensure this handover SOW is pushed to org PR #49.
3. Start the real zero-employee Sparring with:

   ```bash
   zeo seat launch sparring --instance sparring-zeroemployee-1 --exec codex
   ```

4. Ensure PR #49 is approved and merged, then proceed to implementation planning in
   `zeroemployeeorg/zero-employee`.

## Done when

A successor reads this SOW plus RULING-377 and can resume without relying on the prior
chat transcript or the stale DuckTyper relay path.
