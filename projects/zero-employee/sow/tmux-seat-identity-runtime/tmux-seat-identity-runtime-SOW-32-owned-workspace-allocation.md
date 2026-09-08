---
sow: tmux-seat-identity-runtime
n: 32
schema_rev: 17
project: zero-employee
status: DESIGN
lifecycle: DESIGN-MEMO
created: '2026-09-08'
updated: '2026-09-08'
genre: sow
done_when: allocation tests prove durable intent before git mutations, deterministic
  names, collision refusal, crash reconciliation and preservation of unowned workspaces;
  full gate passes
restaufwand: 2
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: Operator complete restoration implementation and eliminate tenuous worktree
  ownership
---

# Runtime-owned workspace allocation

Ground: no maintained runtime worktree allocator exists; the guarded Git command
surface deliberately refuses raw worktree add and arbitrary branch switching.
The Operator explicitly identified inconsistent actor/worktree naming and orphaned
local work as a failure. Explicit multi-workspace launch mappings solve action
containment but do not yet solve creation provenance.

Decision: add an Operator-invoked prepare/allocate path with a private immutable
allocation plan binding intended seat and launch ID, profile digest, source checkout
identity, exact base SHA, new target parent/path and deterministic branch. Persist
intent before Git worktree/branch creation. A per-allocation lock serializes retries.
Reconcile partial branch/path creation by verifying actual repository registration,
branch, base and directory identity. Existing unplanned paths/branches refuse.
Changed input bytes refuse. Never force checkout, remove a worktree/branch, or infer
actor or effect authority from the allocation. A completed receipt records provenance;
later actor edits do not invalidate the original allocation fact.

This is maintained runtime functionality, not a shell bootstrap or global Git config
change. Successful allocations feed prepare-console and the explicit workspace map.
Local cleanup remains a separate evidence-driven operation after accepted merge and
actor retirement; restoration never destroys unknown local work. Implementation and
its crash/replay tests continue before any elders request.
