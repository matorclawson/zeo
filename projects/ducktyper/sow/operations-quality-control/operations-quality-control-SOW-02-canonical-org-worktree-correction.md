---
sow: operations-quality-control
n: 2
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: SELF-CORRECTION
created: '2026-09-06'
updated: '2026-09-06'
genre: sow
done_when: sow-lint projects/ducktyper/sow/operations-quality-control/operations-quality-control-SOW-02-canonical-org-worktree-correction.md
  exits zero
restaufwand: 3
sow_repo: zeroemployeeorg/org
work_repo: same-as-sow_repo
requested_by: operator directive 2026-09-06
abweichung: DISCOVERED-WORK
branch: principal/dtp2/operations-audience-quality-runtime-20260906
resume_cost: 1
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-dtp2-operations-audience-quality-runtime-20260906
supersedes: 1
work_worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-dtp2-operations-audience-quality-runtime-20260906
---

# SOW-02: Canonical org worktree correction

## Problem

SOW-01 correctly filed the brief at the tracked org path
`projects/ducktyper/briefs/ducktyper-principal-operations-audience-quality-runtime-model-2026-09-06.md`
and opened org PR #541, but it recorded `/private/tmp/...` as its physical
`sow_worktree` and `work_worktree`. The Principal handoff then exposed that temporary
checkout path as though it were the filing location. The Operator forbids that
location for DuckTyper briefs and requires the org's own worktree and PR workflow.

This is a path/provenance correction. It does not retract or rewrite the proposal's
substance, its tracked repository location, or SOW-01's historical bytes.

## Desired invariant

DuckTyper governance filings live at `projects/ducktyper/briefs/` and
`projects/ducktyper/sow/` inside the `zeroemployeeorg/org` repository, are worked from
the org-owned worktree area, and reach the fleet only through a tracked commit and
reviewable pull request. No final handoff names a temporary path as the canonical
artifact location.

## Approach

- Move the existing clean Git worktree without rewriting its branch from
  `/private/tmp/org-dtp2-operations-audience-quality-runtime-20260906` to
  `/Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-dtp2-operations-audience-quality-runtime-20260906`.
- Preserve the canonical tracked brief and SOW paths already present in PR #541.
- File this append-only successor instead of editing the already-pushed SOW-01.
- Push this correction to PR #541 and report repository-relative links in the final
  handoff.

## Done when

`sow-lint projects/ducktyper/sow/operations-quality-control/operations-quality-control-SOW-02-canonical-org-worktree-correction.md`
exits zero; `git worktree list` locates the branch only under
`/Users/rodbot/code/zeroemployeeorg/org-worktrees/`; PR #541 contains the brief and
both SOW revisions under `projects/ducktyper/`.

## Current disposition

The physical worktree move is complete. The proposal remains `HELD` for returning
Master/Sparring review and repository-owned implementation streams; this correction
does not change that execution state.

All decisions and corrections from this session are filed in the SOW chain: yes.
