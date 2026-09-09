---
sow: org-reconciliation-20260909
n: 5
schema_rev: 17
project: org
status: HELD
lifecycle: HANDOVER
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
done_when: gh pr checks 649 passes and gh pr list --state open contains only 649
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: same-as-sow-repo
requested_by: operator directive 2026-09-09
branch: master/org-reconciliation-20260909
issue_first: true
last_host: Mac-mini.local
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/master-org-reconciliation-20260909
supersedes: 4
work_worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/master-org-reconciliation-20260909
---

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** HELD

# SOW-05: Sharded gate and final facial evidence boundary

This revision supersedes SOW-04's hosted execution topology, retaining its cleanup, recovery and source closure protocol. The published CLI performs full corpus initialization for every legacy check. The standard-runner serial job 102292792924 started only 27 file checks in roughly ten minutes, confirming that runner capacity alone was insufficient. Its completed log is preserved in the private reconciliation backup as standard-serial-job.log. No validation rule is waived.

The final workflow divides the same selected nonexempt file list into four disjoint shards by deterministic index modulo four. Each shard uses ubuntu-latest with the unchanged 15-minute limit, canonical batch validation when available, and four legacy workers otherwise. A separate job retains the required check name zeo and depends on the complete governance matrix; its actual shell accepts only needs.governance.result == success. Failure, cancellation and skipped validation all fail that required result. The required result has a two-minute budget for its one comparison. Each source governance file is checked exactly once across the shards; all checks retain real corpus paths and root context.

The v4 regression suite executes the actual workflow scripts. It proves disjoint/exhaustive shard coverage for both batch and legacy paths, path spaces, all prior negative cases, and required-check failure for failed, cancelled or skipped dependencies. The configured gate passes 106 tests plus the corpus gates; see evidence/verify-shards-v1.log. The full gate is repeated after this filing and the newly inherited source update. Earlier test versions remain historical; Makefile selects v4.

PR 643 advanced to 5813afccf648696ae3f789003723df1074c171a6, publishing the previously observed untracked facial commissioning work and operator-review handover. That head is now merged without conflict. The six current source heads are bound in evidence/prs-cutoff-v5.json. Exact source comparison now covers 476 paths, 475 identical blobs; only Makefile has the integration-owned test registration change. All source commits and original blobs remain in ancestry. Source perceptual verdicts remain the operator's; aggregation grants no new acceptance.

PR 649 remains the single intended delivery endpoint. Apply SOW-04's exact-head hosted verification and closure protocol, then verify the only open PR is 649. Native source-PR closure events and supersession comments are the execution receipts. The stream rests HELD for operator review and protected-trunk merge. Cleanup remains nine inactive worktrees and eleven local branches retired with verified backups; six active source workspaces remain preserved.

All decisions/ruling-requests this session are filed in the SOW chain: yes.
