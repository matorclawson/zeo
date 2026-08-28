---
sow: hook-scope-boundary
n: 3
schema_rev: 17
project: zero-employee
status: DESIGN
lifecycle: DESIGN-MEMO
created: '2026-08-28'
updated: '2026-08-28'
genre: sow
done_when: Inherited identity full suite passes and stale message defect has installed
  hook evidence
restaufwand: 2
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zeroemployeeorg/zero-employee
requested_by: SOW-02
---

# SOW-03: Correct hook-scope causality and split real remedies

_Successor to `hook-scope-boundary-SOW-01-scope-corpus-commit-enforcement-to.md` and
`hook-scope-boundary-SOW-02-bind-hook-enforcement-to-current.md`._

## Falsified premise

SOW-01 incorrectly connected the Unit 2C work-repository push failure to corpus hook
enforcement. Wiring inspection proves that `.githooks/pre-push` runs the Python suite and
does not invoke `zeo hooks pre-commit`; invoking that command in the work repository fails at
missing-corpus discovery before trailer enforcement. The observed failure arises because
synthetic corpus fixtures in the Python suite inherit the invoking seat environment. The
corpus trailer gate is therefore firing correctly in the fixture; the test harness is not
hermetic.

## Corrected decisions

- Do not implement corpus-root scoping as the cure for the Unit 2C push incident. Existing
  root discovery already prevents the alleged non-corpus trailer misfire.
- Isolate synthetic corpus fixtures from ambient `ZEO_INSTANCE_ID`, `ZEO_SEAT`,
  `ZEO_CONVERSATION`, and session variables. Tests that exercise identity enforcement must
  explicitly provide the required identity.
- Retain the original symptom proof verbatim: an inherited
  `ZEO_INSTANCE_ID=master-zeroemployee-1` full Python test run must pass without globally
  stripping production process identity.
- Retain stale `COMMIT_EDITMSG` as the independently real defect. Reproduce it first through
  the actual installed hook/installer path; only then change its current-message authority.

## Approach

- Add narrow test-fixture environment isolation, never a global production environment scrub.
- Add positive identity-enforcement tests for a synthetic corpus with explicitly injected
  identity and missing/mismatched trailers.
- Build an installed-hook behavioral fixture covering `git commit -m`, stale prior messages,
  amended and merge commits, linked worktrees, missing/substituted/symlinked/non-regular
  message paths, and actual pushed-commit evidence.
- Keep fixture isolation and the stale-message repair in separate reviewable commits or PRs.

## Non-goals

- Do not weaken corpus enforcement or change canonical corpus-root discovery based on the
  falsified work-repository premise.
- Do not alter Python seat launch, relay registration, provisioning, or Go Unit 2C behavior.
- Do not rebase, merge, or change draft PR #30 in this stream.

## Done when

- command: `env ZEO_INSTANCE_ID=master-zeroemployee-1 uv run python -m pytest -q` expect pass
- command: `make verify` expect pass
- inspection: The work-repository pre-push wiring, fixture-isolation boundary, and installed-hook
  stale-message evidence are separately named and tested; no production process is globally
  stripped of identity.
