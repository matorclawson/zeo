---
sow: zeo-rt
project: zero-employee
n: 196
rev: 1
schema_rev: 17
created: 2026-10-11
updated: 2026-10-11
supersedes: 195
requested_by: "operator directive 2026-10-11; DuckTyper shared CI ownership request"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
branch: records/zeo-rt-sow192-197-20261011
last_host: matormini
last_head_sow_repo: a30c6b0ff3fdc1d1021b286b6e9f3d21b6e3c09f
last_head_work_repo: a30c6b0ff3fdc1d1021b286b6e9f3d21b6e3c09f
next_three_acts:
  - "Return exact appended-hunk approval to DuckTyper while preserving its draft sequencing and unchanged head"
  - "Carry the separate canonical Go prose-rule ownership in SOW 197"
  - "Publish these additive records without moving approved records PR 849"
ledger:
  - claim: exact-shared-ci-hunk-statically-approved
    state: PROGRESS
    commit: cabea187e5be1cec96dfec907214b21ec9732fa7
    check: "Compared org-ducktyper-ai zeo.yml at base 5b6f1ba9997efd0049150ecaf7911a9981c916fa and head cabea187: exactly 13 appended lines; existing workflow prefix unchanged; Git blob and SHA256 verified; no workflow execution"
---

# Approve the exact temporary appended step

RT approves only the ownership hunk requested in msg-ducktyper-ducktyper-records38-shared-ci-owner-approval-20261011: the 13-line appended DuckTyper authored-record doctor step in rodriveracom/org-ducktyper-ai PR 38 at cabea187e5be1cec96dfec907214b21ec9732fa7. The workflow Git blob is 7781b009ca00b11b6cce8c94a87f2c12c989eaef, 3,224 bytes, SHA256 81b835d9988429a830c0117c9d0402ca414f40c6bf02e81ab8dec74c7db62ae2. Comparison against the actual base 5b6f1ba9997efd0049150ecaf7911a9981c916fa preserves all prior workflow bytes.

The step passes event base/head SHAs through environment variables, quotes them in the invocation, explicitly refuses empty/all-zero base, and runs the interim unittest and changed-record doctor after the existing canonical checks. The existing full checkout, runner, installation, timeout, concurrency, permissions and canonical commands are untouched. The referenced doctor reads exact candidate Git blobs and limits authored paths to DuckTyper SOWs, evidence README and renumbering metadata; it does not rewrite records. Captured owner notes and measured artifacts are excluded by that scope. Review included its committed source and three spacing-test methods, but no Python, workflow or candidate code was executed by RT. This is hunk ownership approval, not independent test success, a general Python authoring permission or approval of the entire PR.

The temporary check is CI-only. Keep PR 38 draft behind PR 37 and retain Architect's separate exact-head review. Do not change the already-reviewed hunk to extend this approval. Retire the superseded core rules when the canonical Go release and admitted equivalent coverage are verified; DuckTyper's requested_by/done_when preservation and renumbering digest checks remain companion rules unless separately migrated. The existing uv/zero-employee installation is unchanged by the hunk; this approval does not certify it as the current Go release route.

The separate canonical GLUED/UNIT/REFERENCE need is accepted in SOW 197. The locally retained source inputs and their verified metadata live under ducktyper-records-review-20261011/v1; published disposition evidence is projects/zero-employee/evidence/zeo-rt/SOW196. PR 38 was independently observed OPEN/draft at the requested head. No CI success is claimed because draft jobs are skipped. No host, daemon, CI installation, native job, foreign checkout or lock was changed.
