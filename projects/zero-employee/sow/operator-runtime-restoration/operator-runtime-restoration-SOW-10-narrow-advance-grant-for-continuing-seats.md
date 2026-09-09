---
sow: operator-runtime-restoration
n: 10
schema_rev: 17
project: zero-employee
status: HANDOVER
lifecycle: DESIGN-MEMO
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: Operator complete operating outcome and bounded Master readiness recon
branch: principal/zeo-runtime/operating-recovery-20260909
last_head_work_repo: c0dd4354acb975e72ded1ea6e4135b1df2dd7572
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-zeo-runtime-recovery-20260907
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/principal-zeo-runtime-recovery-20260907
---

# Narrow advance capability for continuing seats

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** HANDOVER

Supersedes only SOW09's proposed integrate-local vocabulary and verb set. The implementation decision is narrowed after actual Master readiness recon: use an advance grant for exactly git merge --no-ff --no-edit FULLSHA and git merge --abort. Rebase, cherry-pick, force push, branch creation, GitHub review and GitHub merge do not follow from advance. Existing integrate behavior remains compatible. New Master projects get propose plus advance; Sparring stays review-only. Runtime-installed generation upgrade remains explicit and only after both prior consoles retire cleanly, preserving allocations and every unrelated plan field. No historical generation/profile is edited in place.

Why: the standing commission explicitly retains one continuing owned workspace/branch per seat and repository to reduce churn. Current Master cannot create a new branch or incorporate a main advance. Its actual org branch9128c4d5 does not contain mainff45545f after PR659. Candidate freshness requires main to be its merge base. An additive merge is sufficient and compatible with the existing non-force assigned-branch push. Broad local integration was unnecessary; rebasing published unaccepted commits could require forbidden force pushes. Merging main into the assigned branch keeps history and ownership intact and never mutates main. A future runtime-driven fresh commission assignment is a distinct alternative, not a reason to proliferate unmanaged trees now.

Master's source-grounded recon: gitGrammars lacks integration verbs; workflow.go:85-106 gates all local integration on integrate while line148 also grants GitHub merge. push_assignment confines push to the assigned branch and emits a fixed non-force refspec. The new capability must reuse those fences. Test actual additive integration and conflict abort on a real fixture, refusal of main push/GitHub merge/rebase/cherry-pick, unchanged default Sparring rights, explicit generation transition and tampered lineage refusal. Prove a real next Master proposal through standing App delivery after rollout.

Runtime PR105 has now also merged through zeo-delivery[bot], mainc0dd4354acb975e72ded1ea6e4135b1df2dd7572. Its final12ad262 exact-head independent review and App delivery are retained; no reopening of that accepted code is claimed. Both main-holding runtime and retained Principal runtime worktrees were verified clean and fast-forwarded to c0dd435. Next implementation uses that accepted base and the same retained Principal branch/worktree. No operator approval/merge relay or elder checkpoint is introduced.
