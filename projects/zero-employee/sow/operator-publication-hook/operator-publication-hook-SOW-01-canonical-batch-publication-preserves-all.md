---
sow: operator-publication-hook
n: 1
schema_rev: 17
project: zero-employee
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
restaufwand: 0
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: same-as-sow_repo
requested_by: operator directive 2026-09-08 complete implementation and preserve all
  work; publication failure during issue641 handoff
ledger:
- claim: canonical-batch-pre-push-preserves-all-file-checks
  state: SHIPPED
  commit: 281e2fc9a3cbf00e5ee8a454dfdb7914502e5129
  check: make verify passed 92 tests and all corpus gates; bash .githooks/pre-push
    returned 130 passed, zero failed, zero cannot-grade. Tests preserve every path
    in a single canonical invocation and refuse validator error and governed deletion.
    Full source and logs are in evidence/issue641-runtime-implementation-20260908/CORPUS-PUBLICATION-HOOK-REPAIR-v1.md.
  gate: make verify
branch: principal/zeo-runtime/recovery-20260907
issue_first: true
last_head_sow_repo: 281e2fc9a3cbf00e5ee8a454dfdb7914502e5129
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-zeo-runtime-recovery-20260907
work_worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-zeo-runtime-recovery-20260907
---

# Batch the existing canonical publication checks

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** SHIPPED

This bounded corpus repair removes a publication obstruction encountered while delivering the completed issue641 runtime implementation. The prior .githooks/pre-push started one CLI process per changed SOW. GitHub closed the connection during the long check sequence; the exact server-side cause is not established. The owned push and its validator descendants were stopped after checking their process ancestry and working directory. No production actor or unrelated process was signaled.

The hypothesis was that repeated corpus-index construction caused avoidable publication delay. Direct evidence: the hook's per-file loop and the existing runtime CLI multi-target implementation, which builds indexes once while preserving per-target semantics. The falsifier is a batch that omits paths, changes refusal behavior or still repeats the expensive scan. The tests and actual 130-file batch falsify those failure cases; they do not establish the SSH server's internal timeout reason.

Use the existing canonical --commit-check PATH [PATH ...] capability. The fixed Git hook path now delegates to tools/hooks/pre-push-batch-v1.sh; the full implementation is newly versioned and all previous brief-number/destructive-history guards remain. This is an explicit adapter-only reduction of the fixed entry point, not lost script logic. Activation now refuses a missing implementation. The same repo and all the same candidate paths are checked, including names with spaces. Any validator failure still blocks publication.

The first corpus run caught the existing real-hook test fixture copying only the fixed entry point. The fixture now includes its versioned implementation; its actual local Git-push collision rejection test remains unchanged in substance. Final make verify passed 92 tests and every configured corpus gate. The real batch reported 130 passed, zero failed, zero cannot-grade. Full source, logs and the exact implementation commit are in projects/zero-employee/evidence/issue641-runtime-implementation-20260908/CORPUS-PUBLICATION-HOOK-REPAIR-v1.md.

This work changes only the private corpus hook, installer and tests. Runtime PR99 remains at 56781273028b375dda54dcd83111fd6478b8dc1e, with green remote CI. Retry publication under the repaired hook and verify the remote SHA before claiming delivery. All decisions and findings are filed here; no check bypass was used.
