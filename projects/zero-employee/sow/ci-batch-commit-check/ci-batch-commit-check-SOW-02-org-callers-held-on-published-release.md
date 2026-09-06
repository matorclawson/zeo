---
sow: ci-batch-commit-check
n: 2
schema_rev: 17
project: zero-employee
incarnation: a8bd0581
status: HELD
lifecycle: HANDOVER
created: '2026-09-06'
updated: '2026-09-06'
genre: sow
supersedes: 1
predecessor: ci-batch-commit-check-SOW-01-runtime-batch-ready-for-integration.md
requested_by: "operator directive 2026-09-06"
done_when: "org pre-push and both published-version CI commit-check callers invoke one batch only after the latest published zero-employee release behaviorally accepts two same-corpus paths"
restaufwand: 1
issue_first: true
corpus: zeroemployeeorg
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /private/tmp/org-ci-batch-commit-check
work_repo: same-as-sow_repo
work_worktree: /private/tmp/org-ci-batch-commit-check
branch: stream/ci-batch-commit-check/org-01
last_host: matormini-01.local
last_head_sow_repo: 1a2afc060a8509d288b2e97e7c30c6dc2d0cbfc0
last_head_work_repo: 1a2afc060a8509d288b2e97e7c30c6dc2d0cbfc0
ledger:
  - claim: org-caller-conversion-sequencing-grounded
    state: FINDING
    commit: self
    check: "org .githooks/pre-push and .github/workflows/zeo.yml plus zeo-sow-ruling-gate.yml each invoke --commit-check once per file through an installed or uv-tool-run published zero-employee; runtime PR 79 is open and no published batch-capable release is yet established"
    gate: "published-caller compatibility fence"
---

# CI batch commit check — org caller conversion held

> **Created:** 2026-09-06 · **Last-updated:** 2026-09-06 · **Status:** `HELD`

## Grounded hold

The org pre-push hook and the two org workflow call sites are real batch candidates, but all resolve
an installed or `uv tool run --from zero-employee` published CLI. Switching those callers in the
same step as unmerged runtime PR #79 would make them send multiple paths to a released CLI whose
contract accepts only one. Pinning org gates to a source branch or unmerged commit was explicitly
prohibited by the Principal decision and would invert the trust boundary.

No org caller was modified. This hold is deliberate sequencing, not an implementation failure.

## Exact resume predicate

Resume only when every condition below is true:

1. Runtime PR #79 is integrated through protected runtime main and the integrated commit is known.
2. A production PyPI `zero-employee` release containing that integrated change is published.
3. From a clean isolated tool environment, that exact published version runs
   `zeo --commit-check PATH_A PATH_B` for two valid paths in one canonical corpus, exits 0, prints
   one header, and reports `2 passed`; a mixed-corpus pair exits 2.
4. The org caller branch is rebased onto current protected org main and the three live caller sites
   are re-read before editing.

Then convert `.githooks/pre-push`, `.github/workflows/zeo.yml`, and
`.github/workflows/zeo-sow-ruling-gate.yml` to collect existing files into one safely quoted array
and invoke one batch. Preserve their current range discovery, empty-change behavior, published
package source, failure exit, and the separate corpus-integrity call. Run org `make verify`, the
pre-push path, and hosted checks; file a new append-only SOW revision with the integrated runtime
commit, released version, behavioral clean-environment proof, and before/after measurement.

## Effect fence

This record changes documentation only. It performs no caller, settings, ruleset, provider,
service, registry, admission, supervision, control, or merge effect.

All findings and sequencing decisions from this stream are filed in this chain: yes.
