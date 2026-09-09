---
sow: continuous-capacity-operations
n: 8
schema_rev: 17
project: zero-employee
status: FINDING
lifecycle: SELF-CORRECTION
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: operator directive 2026-09-09 act on elder reviews without implementation
  relay
branch: principal/zeo-runtime/continuous-ops-corrections-20260909
last_head_work_repo: f4f1b7807a10f4b41ee69e72321e3fe1c0814d37
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-zeo-runtime-recovery-20260907
supersedes: 7
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/principal-zeo-runtime-recovery-20260907
---

# Accepted checkpoint and remaining behavioral corrections

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** FINDING

Issue602 comments5594002210 and5594076232 accept the bounded checkpoint f4f1b7807a10f4b41ee69e72321e3fe1c0814d37. There are no new blockers. Elder2 identifies residual C8 telemetry isolation, C9 prepared capacity batch adoption coverage, and C10 held-occurrence and exhaustion-metric coverage. They also identify surviving C5 overflow and C6 foreign-epoch/reset high-water mutants. Operator authorization continues; Principal executes this correction round on the existing PR101 branch. No actor or credential production state changes are authorized by this record.

Decision: retain strict policy enumeration for Create uniqueness; use tolerant active-policy scanning for exact identified Ingest, ObserveProvider and InvalidateEndpoint. Corrupt siblings remain visible HELD diagnostics. This does not relax epoch, provider-session, endpoint or account-invalidated guards. Tests must cover actual capacity Tick to handover receipt to rotation Create, both historical batch layouts, provenance damage, and single adoption after HELD and COMPLETE. Provider receipts and cutover terminal-state fixtures use explicit fakes; no live restoration acceptance is claimed.

New direct evidence: the first focused run failed all four exhaustion recovery cases. Status recovers the first matching exhaustion sample, but later Ingest writes its own newer observation into the absent metric file. Subsequent status loses the original first exhaustion. Hypothesis is that metric persistence ignores preceding durable samples; falsifier is preserving the first timestamp across restart and two later ingestions. The new behavioral test observed the later timestamp and failed. Repair will select the earliest durable matching policy, epoch, window and reset for persistence. The blind spot remains sample retention beyond512 observations; this record does not invent absent actuals.

Implementation and exact-head full gate remain pending. New tests for saturation of64-notice queue, high-water filters and real persisted occurrence aggregation are required. Disabled release/commission authority seams stay disabled. After the full gate and exact-head GitHub checks, file a new single flat downloadable packet in issue602 including source, tests, failures, review text and receipts. Prior packetv2 remains unchanged. This bounded correction does not claim completion of the wider unattended-organization program.
