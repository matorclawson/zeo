---
sow: tmux-seat-identity-runtime
n: 31
schema_rev: 17
project: zero-employee
status: DESIGN
lifecycle: DESIGN-MEMO
created: '2026-09-08'
updated: '2026-09-08'
genre: sow
done_when: full gate and restoration tests pass; all assigned workspaces are reserved
  and checked at action boundaries; provider authentication remains independently
  observed
restaufwand: 3
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: Operator complete restoration implementation before elders review
---

# Restore the actual multi-repository seat workflow

Both profile canaries now pass stop, recovery, fresh reservation reuse and Principal
preservation. Log: recovery/20260907-runtime-outage/restoration-lifecycle-live-v3.log.
The guarded workflow implementation and focused tests pass. Actual gh help established
that gh pr review has no commit flag. The wrapper therefore compiles its explicit
commit selector into the documented GitHub REST commit_id field, retaining the bound
repository and profile. Source: https://docs.github.com/en/rest/pulls/reviews.

Ground: runtime cmd/zeo/terminal_tool.go checks only spec.Workspace. Org holds the
.claude/agents/zeo-master.md and zeo-sparring.md definitions; the runtime tree does not.
A Master needs committed governance files in org and Git operations in a work repo.
Decision: PROMOTE assigned workspaces to an explicit bounded collection in v3 specs,
retaining the primary startup workspace and accepting up to eight additional pinned
workspaces. Every key is reserved in the existing activation transaction. Each action
selects its exact assigned repository using kernel cwd and Git registration checks.
No ambient repository discovery, branch switching, or raw worktree allocation is
allowed. Existing v2 single-workspace bytes and defaults keep their meaning.

Restoration is an immutable two-console plan with separate Master/Sparring accounts,
sessions, IDs and workspace sets, exact source/daemon revision and spec digests. It
reuses per-console durable intents on retry, reports partial state, and never kills a
successful seat because another failed. It never replaces the Principal or duplicates
production admission/binding/cutover machinery. Plan preparation is local-only; live
provider authentication is a separate explicit check in the intended environment.

Named Claude agent definitions must be present in the actual launch context. We do
not assume a name resolves from another repository, nor infer provider authentication
from GitHub. Actual provider auth, remote write permissions and approved cutover remain
separate execution facts. Work continues through the full implementation and checks;
no elders request is made at this checkpoint.
