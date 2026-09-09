---
sow: operator-runtime-restoration
n: 5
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
requested_by: Operator whole operating outcome in Judge Dredd mode
branch: principal/zeo-runtime/operating-recovery-20260909
last_head_work_repo: 93ee9e05551ad3520498ba01fa630ec0be36c325
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-zeo-runtime-recovery-20260907
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/principal-zeo-runtime-recovery-20260907
---

# Live seats and ruleset visibility

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** HANDOVER

Continues SOW-04 under the operator's explicit Judge Dredd commission. Runtime 93ee9e05551ad3520498ba01fa630ec0be36c325 is committed, pushed, and installed as the dedicated operating daemon. Full host make verify and isolated Linux make verify passed. Linux request 0ea6ca1fbba48abd64d45f05dc40a11c89827529f04d9241567ff847ba3aff31 records the latter.

Both generation1 consoles completed real Claude Max model turns and bounded boot checks. Master verified matorclawson numeric261499607; Sparring verified profrod-sparring numeric210677307. Each has an org and a runtime worktree, four allocations reused through rotation. Generation0 failed-auth consoles were retired using product lifecycle commands. Current generation1 IDs are zeoruntime-master-g1 and zeoruntime-sparring-g1, stable sessions zeoruntime-master and zeoruntime-sparring on the runtime-operating-20260909 terminal socket. They are idle awaiting a durable commission. These are verified operator consoles, not ActorEndpoint admission or a claim that autonomous coordination is complete.

Real boot exposed missing legacy relay registration, rejected conventional git -C and log -3 forms, and review bodies needing the assigned org repository while targeting a runtime PR. Pending changes address these with a private project relay registry, stable runtime-derived instance environment, continued duplicate-spawn refusal for faulted managed consoles, guarded directory selection retaining assignment checks, bounded numeric log counts, and committed-body verification across only the explicitly assigned workspaces. Runtime project status now observes clean/dirty/unavailable workspace state and immutable commit timestamps without inferring working or accepted outcomes from terminal activity. Full make verify for this batch passed in /tmp/zeo-operating-gate-07.log before the additional ruleset correction below.

## Ruleset visibility finding and decision

Live GET repos/rodriveracom/zero-employee/rulesets/21196807 using Principal credentials omits bypass_actors and reports current_user_can_bypass never. GitHub's primary contract explicitly says bypass_actors is only returned to callers with write access to the ruleset: https://docs.github.com/en/rest/repos/rules#get-a-repository-ruleset . The existing App probe incorrectly unmarshaled the omitted array as empty and reported READABLE empty. Earlier SOW statements implying a verified globally empty bypass list are unsupported and superseded by this finding. Ruleset protections themselves have not been changed.

Decision under the delegated Principal authority: keep complete-list evidence as the strict default and refuse omitted or null lists. Add an explicit host-installed bypass_evidence_scope delivery_actor for least-privilege App operation. In that scope, require GitHub's current_user_can_bypass to be exactly never, represent any hidden bypass list as UNREADABLE, and bind the scope plus independently readable actor capability into policy and candidate digests. A visible nonempty bypass list still refuses. Never grant administration to the merge App merely to obtain a list. This establishes that the delivering App cannot bypass; it makes no claim about hidden permissions of other actors. Missing, unknown, always, or pull-request-only caller bypass observations refuse. No existing strict policy is silently upgraded to this scope.

This is a live-data diagnosis, not an excuse to relax review or checks. Independent current-head review, provider aggregate approval, exact base, required check publisher identity, durable release consumption and path lease remain required. Mixed publishers allow local Linux App checks alongside the existing hosted native check. Opt-in ZEO_CI_PROVIDER local workflow conditions are being prepared; defaults remain hosted until successful cutover.

All configured Principal, Master, Sparring and profrod-ai accounts lack repository admin rights. Exact ruleset rollback cannot yet be certified because the privileged bypass list is hidden; do not fill that missing field with an invented empty array. Prepare check replacements and require an authenticated administrator to capture the complete preimage before applying any cutover. This is a deployment credential dependency, not a reason to leave implementation unfinished or request another elder review.

Remaining work is still the full SOW-01 outcome: deploy the shared relay and command corrections; give these existing instances durable commissions; exercise independent review and App integration; complete CI retirement, visibility and protected cutover artifacts; preserve and reconcile active worktrees. No new PR or elder review has been requested.
