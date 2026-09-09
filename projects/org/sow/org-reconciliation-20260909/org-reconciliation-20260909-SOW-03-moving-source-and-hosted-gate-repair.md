---
sow: org-reconciliation-20260909
n: 3
schema_rev: 17
project: org
status: HELD
lifecycle: HANDOVER
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
done_when: gh pr checks 649 passes and gh pr list shows only 649
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: same-as-sow-repo
requested_by: operator directive 2026-09-09
branch: master/org-reconciliation-20260909
issue_first: true
last_host: Mac-mini.local
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/master-org-reconciliation-20260909
supersedes: 2
work_worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/master-org-reconciliation-20260909
---

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** HELD

# SOW-03: Preserve moving source and repair the hosted gate timeout

PR 649 is published at https://github.com/rodriveracom/org-zeroemployeeorg/pull/649. Before source closure, PR 645 advanced to bf2d3394f605471a253c6c37d1dc7d4ad591d963, adding the current Chapter 3 successor correction and v4 elder direction. It was merged conflict-free; all six current source contributions then matched 384/384 blobs. The gate and push passed at fc307a3499c9edf88313831103aa9e3aea3bfdbb. No source PR has yet been closed.

## Falsified assumption and bounded repair

Hypothesis: repeated full-corpus initialization in the one-path hosted validation loop makes a combined governance PR exceed the runner timeout. Direct evidence: .github/workflows/zeo.yml sets ubuntu-slim, timeout-minutes 15 and invokes zeo --commit-check once per file. GitHub job 102278408989 for source PR 644 ran the governance step from 23:36:33Z to 23:51:20Z; its annotation explicitly states that the job exceeded 15m0s. The current consolidated run also remained in this same step for several minutes. A comparable exact-file batch exceeding the timeout would falsify the proposed sufficient fix. Blind spot: local timing cannot prove hosted single-core timing; hosted CI is the remaining behavioral verdict.

Repair: the existing stable workflow gathers the same nonexempt paths and uses one canonical multi-path validation call when the installed CLI advertises support through help --all. The legacy per-file fallback remains. Append-only deletion/rename rejection, exact-path known-debt exemptions, all-path checking, nonzero propagation, required check name, runner and timeout remain unchanged. No dependencies were added, no check was bypassed, and no source governance document was normalized.

Seven tests execute the actual workflow shell step in disposable Git repositories: all-path and space-containing path preservation, success/failure in both batch and legacy modes, deletion rejection before validation, exact exemptions with an unexempt negative case, and empty selection. The initial fake uv wrapper consumed four arguments instead of five; its observed extra argument was corrected in the v2 test artifact, with v1 retained only in the private session backup. The full gate now passes 100 tests and all configured corpus checks; see evidence/verify-ci-batch-v2.log.

The only deliberate final-tree change to a contributed source file is Makefile's additive registration of these seven tests. Therefore the final source identity claim is 383 unchanged blobs of 384, with Makefile changed for the new regression gate; all original blobs and source heads remain reachable in Git history. The workflow repair and new test file are integration-owned additions. The inherited whitespace exception remains SOURCE_RED, unchanged in source evidence files.

Next: push through the guarded hook, observe the exact hosted batch result, reread all source heads and close only incorporated PRs, then file the final publication receipt. Cleanup and recovery remain as SOW-02 records. The operator retains review and protected-trunk merge authority.

All decisions/ruling-requests this session are filed in the SOW chain: yes.
