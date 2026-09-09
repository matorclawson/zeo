---
sow: operator-portfolio-provisioning
n: 3
schema_rev: 17
project: zero-employee
status: PROGRESS
lifecycle: DESIGN-MEMO
created: '2026-09-08'
updated: '2026-09-08'
genre: sow
done_when: make verify and gateway subprocess and scoped meeting-to-plan-to-PR recovery
  tests pass; publish versioned runtime handoff for issue641
restaufwand: 4
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: operator directive 2026-09-08 implement runtime counterpart in Judge
  Dredd mode
branch: principal/zeo-runtime/recovery-20260907
issue_first: true
last_head_work_repo: b2c03d5
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-zeo-runtime-recovery-20260907
supersedes: 2
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/principal-zeo-runtime-recovery-20260907
---

# Remote operator implementation in progress

**Created:** 2026-09-08 · **Last-updated:** 2026-09-08 · **Status:** PROGRESS

The Operator explicitly authorized implementation under the Judge Dredd override. This carries SOW02 and the committed issue641 runtime counterpart into code, with R1 and bounded R2/R3 as its stated immediate integration seam. App Principal owns Swift rendering and the client; this work owns the runtime API, durable scheduling and connection to existing meeting/document-change effects. R4 project provisioning and R5 sustained fleet operation remain recorded work, not silently relabeled complete by this seam.

The runtime worktree merged origin/main 77f776f into the existing PR97 branch at b2c03d5 without conflicts. Capacity operations and the reviewed app/console baseline are preserved. Drafts in internal/operator implement device enrollment/revocation, bounded framed stdio, deterministic cross-org planning, revision-bound ratification/corrections, rest policy, durable operation reservation/replay, cursor recovery and server-clock eligibility. Service and CLI adapters connect actual meeting artifacts, operator bindings and content-bound GitHub effects. No lifecycle/debug passthrough or remote supplied acting identity is admitted.

Focused operator race tests pass for windows, DST offsets, holds, rest, deferral/suppression, durable corrections, expiry/revocation, scoped projections, duplicate submissions, simulated post-effect crash and framing. Existing service and meeting tests pass after the initial bridge. Remaining: real-kernel socket sequence, CLI subprocess/restart proof, app contract/fixtures, robustness review and full gate before code commit/push and issue641 delivery. These draft checks do not establish two-Mac product readiness.

Code is in the owned runtime worktree; no brief is in private/tmp. No production actor, credentials, SSH configuration, firewall or real GitHub effect changed by testing. Actual client transport and pairing require app integration. Preserve ambiguous effect state and reconcile before repeat; an opened PR is not accepted work. All decisions are filed here. Finish implementation before requesting elder acceptance.
