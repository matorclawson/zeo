---
sow: hook-scope-boundary
n: 1
schema_rev: 17
project: zero-employee
status: DESIGN
lifecycle: DESIGN-MEMO
created: '2026-08-27'
updated: '2026-08-27'
genre: sow
done_when: '`env ZEO_INSTANCE_ID=master-zeroemployee-1 uv run python -m pytest -q
  tests/test_branch_gates.py tests/test_workspace.py` → pass; `make verify` → pass;
  The implementation contains one canonical corpus-scope decision shared by trailer
  and Sparring staging enforcement, with no repository-name allowlist.'
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zeroemployeeorg/zero-employee
requested_by: intake:2026-08-27-scope-commit-trailer-enforcement-to-corpus-repositories
---

# SOW-01: Scope corpus commit enforcement to corpus repositories

_Promoted from intake `intake/2026-08-27-scope-commit-trailer-enforcement-to-corpus-repositories.md` (grounded proposal)._

## Problem

Ambient seat identity causes corpus-only commit-trailer and Sparring staging enforcement to run in non-corpus work repositories, blocking otherwise correct pushes.

## Desired invariant

Corpus filing enforcement runs only after a canonical corpus-root determination. In non-corpus repositories, inherited seat environment cannot impose corpus commit trailers or corpus-only staging restrictions; existing corpus enforcement remains fail-closed.

## Approach

- Introduce one explicit corpus-scope predicate at the hook decision boundary, reusing canonical corpus-root detection rather than repository-name heuristics.
- Apply that predicate to both trailer and Sparring staging enforcement, preserving all existing checks for a real corpus repository.
- Add regressions for inherited Master and Sparring identities in a non-corpus work repository, and positive corpus regressions proving missing/mismatched trailers still refuse.
- Record a stable scope classification in any future governance receipt so scope misfires are diagnosable without exposing environment values or paths.

## Files expected to change

- `src/zero_employee/hooks.py`
- `src/zero_employee/workspace.py`
- `tests/test_branch_gates.py`
- `tests/test_workspace.py`

## Non-goals

- Do not clear, rewrite, or weaken governed seat identity globally.
- Do not change Python seat launch, relay registration, provisioning, or the Go Unit 2C operational-governance boundary.
- Do not add commit trailers to code-repository history merely to satisfy a corpus-only gate.

## Grounded observations

- The trailer predicate reads ZEO_SEAT, ZEO_INSTANCE_ID, and ZEO_CONVERSATION directly from ambient process environment and requires matching commit-message trailers whenever any is set. (`intake/2026-08-27-scope-commit-trailer-enforcement-to-corpus-repositories.md:43-44`)
- The pre-commit hook invokes the trailer and Sparring staging checks whenever a seat or instance environment variable is present, without a corpus-root predicate before that enforcement. (`intake/2026-08-27-scope-commit-trailer-enforcement-to-corpus-repositories.md:45-46`)
- A Unit 2C work-repository push inherited ZEO_INSTANCE_ID=master-zeroemployee-1 and the legacy Python test reproduced the resulting refusal: COMMIT BLOCKED requiring trailers, even though the work-repository commits are not corpus filings. (`intake/2026-08-27-scope-commit-trailer-enforcement-to-corpus-repositories.md:47-49`)

## Interpretations

- The refusal is a scope defect, not evidence that governed code-repository commits should carry corpus commit trailers. Clearing the inherited variable is temporary environment isolation, not the durable remedy.

## Done when

- command: `env ZEO_INSTANCE_ID=master-zeroemployee-1 uv run python -m pytest -q tests/test_branch_gates.py tests/test_workspace.py` expect pass
- command: `make verify` expect pass
- inspection: The implementation contains one canonical corpus-scope decision shared by trailer and Sparring staging enforcement, with no repository-name allowlist.
