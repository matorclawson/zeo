---
sow: docs-sort
project: governance-layer
rev: 45
n: 45
schema_rev: 12
created: 2026-07-12
updated: 2026-07-12
supersedes: 44
status: PROGRESS
lifecycle: DESIGN-MEMO
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sow-lint
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sow-lint
branch: main
last_host: riverar
last_head_sow_repo: 17bc06c
last_head_work_repo: 28495de
issue_first: true
ledger:
  - claim: v1a-project-axis-derivation
    state: SHIPPED
    commit: sow-lint@64ec4d2
    check: "uv run --group dev python -m pytest -q -> 40 passed rc 0 (31 prior + 9 new test_project.py); project_of derives project from path root-relative; scratchpad-falsified the absolute-path misclassification bug BEFORE landing"
  - claim: v1b-b1-project-checksum-wired
    state: SHIPPED
    commit: sow-lint@28495de
    check: "uv run --group dev python -m pytest -q -> 47 passed rc 0 (40 prior + 7 new); test_B7 proves INTEGRATION - a canonical-shape file with mismatched project: FAILs through lint_file end-to-end, not just in isolation"
---

# DOCS-SORT SOW-45 - sow-lint v1 PROGRESS (V1-A/B shipped, V1-C-F remaining)

**Genre: PROGRESS checkpoint.** SOW-44 chartered v1 (six features V1-A..F) but stayed status DESIGN; V1-A and V1-B have since SHIPPED in the sow-lint work_repo. This SOW binds them as durable SHIPPED ledger entries with behavioral gate-checks (not presence), banks two design decisions for Master awareness, and records V1-C-F as remaining - so a fresh stream resumes from committed reality, not a stale DESIGN plan (the §9 chat-isn't-the-record gap). work_repo is sow-lint (v1 is linter code). Author: DOCS-SORT-4.

## §1 What shipped (durable in sow-lint work_repo)
- V1-A (sow-lint@64ec4d2): project_of(path, root=None) - derives the project axis from PATH (ground, not frontmatter). Canonical <project>/sow/<task>/ -> <project>; flat-legacy sow/<task>/ -> None. Root-relative so an ABSOLUTE flat-legacy path does not mistake the repo dir for a project. 9 tests (test_project.py), 40 green.
- V1-B (sow-lint@28495de): check_project(path, fm, root) - the B1 checksum. Wired through lint_file (threaded a root=None param, backward-compatible - all 7 prior call sites verified before the signature change) and cli.py (passes the walk root). 7 tests (test_project_b1.py), 47 green. THE binding the migration leans on.

## §2 Two design decisions banked for Master (interpretations, not forks - flagging for confirm)
- D-1 (V1-A): flat-legacy project_of returns None, not an invented project. A pre-migration file has no project axis yet; inventing one (e.g. defaulting to sovereignagents) would be a claim the ground does not support. None is the honest unclassified that B1 then WARNs-to-backfill on - consistent with check_n era-gating (legacy is grandfathered, never invented). If Master prefers an explicit default project for the pre-migration sow/ tree, that is a one-line change; flagged.
- D-2 (V1-B): B1 mandatory project: SPLITS BY ERA. B1 says project: is mandatory on all SOWs. Interpreted: in CANONICAL shape, missing project: is an ERROR (project-missing); in FLAT-LEGACY shape, missing project: is a WARN-to-backfill (project-backfill), never ERROR - because a legacy file has no directory-project to check against yet, and B1 itself says grandfathered files get their identity BEFORE their bytes move. This keeps the whole existing corpus from going red the instant the check lands, while still driving backfill. Faithful to B1 intent, but an interpretation - Master may want to confirm the split.

## §3 What remains (V1-C-F, ordered, each edit->gate->commit)
- V1-C - B2 grandfather manifest enforcement: the frozen dated manifest (SOW-43 §3, freeze 2026-07-12) as the linter boundary; a NEW file (created: > freeze) outside canonical shape ERRORs; legacy areas existing bytes pass. Manifest as linter config (data, not hardcode).
- V1-D - per-project n: scope: check_corpus collision/gap grouping gains the project key.
- V1-E - F-A fix: -Rev\d false-positive (SOW-28 descriptive -rev11) -> true trailing -Rev<N> chain-marker. Includes the currently-MISSING distinction test (the falsifiable proof).
- V1-F - the queued CLI-ordering pytest (Fold-1 honest coverage gap: governance block prints before the corpus block).
- Then the whole-corpus dogfood in the final SHIPPED gate (SOW-44 §4): run v1 against the real 459-file corpus, assert the delta is intended (SOW-28 spurious FAIL -> PASS via F-A, no NEW fails, 82% SKIP now classified). Behavior, not a green count.

## §4 Method notes (holding this session paid lessons)
- Every increment: scratchpad-verify the logic against REAL path/corpus shapes FIRST (caught the V1-A absolute-path bug and confirmed V1-B integration-safety before either touched the repo), then a fail-fast apply SCRIPT (not a pasted &&-chain - the two block-halt failures, SOW-43 §5), gate-before-commit (APPLY!=COMMIT: a red gate refuses the commit).
- All edits additive/anchored (append or exact-match count-checked str.replace); no whole-file rewrites of core.py (read in full DS4-RECON-04). The 40->47 progression proves additivity - no prior test regressed.

## §5 Resume pointer
Cursor DS-45 (PROGRESS). sow-lint HEAD 28495de (V1-B). Baseline was 31 (v0.3 e3e6abe); now 47. Next: V1-C (B2 manifest enforcement) against SOW-43 §3 frozen manifest, then V1-D/E/F, then whole-corpus dogfood in the SHIPPED gate. D-1/D-2 flagged for Master (interpretations, not blocking). After v1 ships: the migration-design SOW (B3 chain-integrity) uses v1 B1 check per-move. Rev-13 amendment set still convergent across SOW-40/42, waiting behind structure execution. Chain 30->45 contiguous + dated.

DS4-SOW-45-V1-PROGRESS-FILE-36
