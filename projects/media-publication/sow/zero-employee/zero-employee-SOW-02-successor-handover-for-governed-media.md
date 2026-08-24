---
sow: zero-employee
n: 2
schema_rev: 17
project: media-publication
status: DESIGN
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
charter has one filed SOW, one design memo, an open org PR, and an operator-reported
Sparring ruling that is not present in this local checkout yet. A successor must not
infer state from chat or from the stale DuckTyper Sparring relay route.

## Desired invariant

A fresh `master-zeroemployee-1` resumes deterministically, routes review to
`sparring-zeroemployee-1`, reads RULING-377 before implementation, and does not treat
DuckTyper Sparring or a generic `sparring-live-1` registration as the zero-employee
governance seat.

## Current state at handover

- Org repo: `/Users/rodbot/code/zeroemployeeorg/org`
- Active branch: `master/media-publication-execution-20260824`
- Current committed org head before this handover: `608cb2b6f50a4586ef35c7105cdc8addad1fe78f`
- Open org PR: <https://github.com/rodriveracom/org-zeroemployeeorg/pull/49>
- PR #49 exact head before this handover: `608cb2b6f50a4586ef35c7105cdc8addad1fe78f`
- PR #49 checks at that head: `zeo` SUCCESS, `zeo-sow-ruling-gate` SUCCESS
- Known dirty local file: `ruling-index.md`; this was pre-existing generated/index state
  and is not part of the media-publication filing. Do not stage it unless separately
  regenerated and reviewed.
- Zero Employee release baseline: `zero-employee` 0.10.0 is released on PyPI and GitHub.

Filed artifacts in PR #49:

- `projects/media-publication/sow/zero-employee/zero-employee-SOW-1-governed-business-execution-and-acceptance.md`
- `projects/media-publication/design/zero-employee-governed-media-execution-design-2026-08-24.md`

The SOW asks Zero Employee to add a governed external-action request/receipt/evaluation
surface for media production. The design memo recommends a distinct governed execution
family rather than stretching the coding-shaped `ExecutionReceipt` v1.

## Ruling state

The operator reports that the actual zero-employee Sparring minted RULING-377 for this
charter. Local search on this checkout did not find `RULING-377` under `ruling/` or the
media-publication project files. Treat that as missing local ground, not as absence of
the ruling.

Successor requirements:

1. Fetch or receive the bytes of RULING-377.
2. Read RULING-377 before any implementation charter or work_repo changes.
3. Incorporate its constraints into the design/SOW chain or file a successor revision if
   RULING-377 modifies SOW-01.
4. Route review and follow-up to `sparring-zeroemployee-1`, not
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

4. Ask Sparring to provide or point to RULING-377.
5. Update PR #49 or file a successor design revision as RULING-377 requires.
6. Only after RULING-377 is incorporated, proceed to implementation planning in
   `zeroemployeeorg/zero-employee`.

## Done when

A successor reads this SOW, confirms RULING-377 ground, and can resume without relying on
the prior chat transcript or the stale DuckTyper relay path.
