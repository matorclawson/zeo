---
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sow-lint
work_worktree: /Users/riverar/repos/profrodai/sow-lint
branch: main
last_host: riverar
last_head_sow_repo: 653f1e0
last_head_work_repo: 974fce4
sow: docs-sort
project: governance-layer
rev: 17
created: 2026-07-10
updated: 2026-07-10
supersedes: 16
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
issue_first: true
ledger:
  - claim: sow-lint-v0-keystone-check-built-and-proven
    state: SHIPPED
    commit: sow-lint@974fce4
    check: "cd sow-lint && uv run pytest -q → 6 passed; uv run sow-lint <docs-sort> → 6 passed 0 failed 14 skipped, exit 0"
  - claim: v0-catches-the-SEAM-failure-mechanically
    state: SHIPPED
    commit: sow-lint@974fce4
    check: "uv run sow-lint on a SHIPPED-claim-with-empty-check → flags 'EMPTY check (the SEAM failure)', exit 1 (test_empty_check_is_seam_failure)"
  - claim: v0-is-portable-open-source-grade
    state: SHIPPED
    commit: sow-lint@974fce4
    check: "pyproject.toml + uv.lock + pinned .python-version 3.12 + src/ layout + pytest; clone → uv sync → uv run sow-lint <path> on any corpus, zero system-python dependency"
  - claim: sow-lint-pushed-to-remote
    state: BLOCKED
    commit: none
    check: "none — BLOCKED: sow-lint repo has no origin yet; operator creates the remote. Local-only = the SOW-13 durability gap at repo level. Until pushed, v0 lives on one desktop."
---

# DOCS-SORT · SOW-17 · sow-lint v0 SHIPPED — the first executable of the SOW-SYSTEM

The linter exists and works. v0 (keystone check) is built, proven, and committed to its OWN portable repo (Master's ruling). This is the first *executable* of the whole program — everything prior was doctrine and documents; this enforces them mechanically.

## What v0 does (per SOW-16 design, Master-ratified scope)
Reads each SOW's YAML frontmatter (real parser, not grep) and validates the §14 KEYSTONE: every state:SHIPPED ledger entry has a commit AND a non-empty check. Empty check on SHIPPED = the SEAM failure, flagged by name, exit 1. Pre-schema files (no frontmatter) SKIP gracefully (tiering is v1). Space-safe (pathlib), read-only, deterministic.

## The boundary held (what keeps it buildable)
v0 validates a check EXISTS and is well-formed. It does NOT run the check — that is C (the verifier), a separate tool. sow-lint is a FORM validator. Conflating the two is the scope-creep that re-imports SEAM.

## Proven, not asserted (the ledger checks above are the actual proof commands)
6 pytest cases green (good passes; empty-check flagged as SEAM; missing-commit flagged; 'none — reason' passes; no-frontmatter skips; spaced-path works). Live run against the real docs-sort corpus: 6 passed, 14 skipped, exit 0. Built as a real uv/pyproject project with pinned Python — clone-and-run portable.

## HONEST GAP (surfaced, not hidden)
sow-lint has NO REMOTE yet — committed local-only (974fce4, root-commit). That is the SOW-13 durability gap at the repo level: one desktop, one reset from lost. Operator creates the GitHub remote + pushes. Recorded as a BLOCKED ledger claim so it is not silently forgotten.

## STILL MASTER'S GATE (prove-first holds — I did NOT build ahead)
v0 is the cleared scope. NOT built: v1 (tier classification 0/1/2 + enum checks), v2 (repo-qualified-ref check + full 292-file backlog enumeration). Master reviews this v0 result before v1. The HUB-STRUCTURE recon (cross-project corpus refactor) is chartered-and-sequenced AFTER B proves out — B is its verification tool.

## THE THROUGH-LINE (on the record)
The linter is real leverage — every future SOW's completion claim is now mechanically checkable — but it is NOT issue #1. The number moves with S1 → P1, the content only the operator can make. B makes the record trustworthy; it does not ship the product.

## STATE
sow-lint@974fce4 (own repo, local-only pending remote). sows chain at 653f1e0 + this SOW. §15 tripwire: last_head_sow_repo=653f1e0. Cursor DS-17.

DS-SOW17-64
