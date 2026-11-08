**Created:** 2026-10-23 · **Last-updated:** 2026-10-23 · **Status:** ACTIVE · **Answers:** ORG-CONSOLIDATION-PLAN-v2-2026-10-23.md §9 · **Amends:** DECISION-operator-2026-10-23-org-consolidation-directive-v1.md

# Operator decisions on the consolidation plan v2 (2026-10-23 at about 13:2xZ)

The Architect recorded the operator's decisions from chat.

| # | Decision |
|---|---|
| D1 | **Approved.** "Operator" means the operator. Use `-ops` and `-editor` for those responsibilities. |
| D2 | **Approved** as distinct responsibilities and authority contexts (records versus merger). This does not require another permanent running agent. |
| D3 | **Approved:** keep the default `zbs` copy and retire the zeo2 copy, after the recovery safeguards below. |
| D4 | **Approved** as distinct responsibilities. Independent review is enforced across the actual author and reviewer, not merely different seat names. |
| D5 | **Approved:** zeofetch becomes dt-fetch. This supersedes the earlier "zeo layer" placement. Preserve existing data formats, pacing state, grants and stable identity. |
| D6 | **Approved:** generated portals. One operator workspace; workloads stay on their appropriate execution hosts. |
| D7 | **Not approved as a bundle.** Each substantive change is resolved with its owners: its existing consumers, the duplication or ownership problem, the intended interface and the migration cost. |
| D8 | dt-creator is **renamed in place** within zeroemployeeorg; an organization transfer is deferred. The public package, import, CLI and schema interfaces are preserved. |
| D9 | dt-ffmpeg absorption is **deferred.** The technical and consumer case comes first. |

**Also from the operator:** "zbs stands for zeobroadcastingstudio and thus it should be dt-broadcastingstudio". The seat is `dt-broadcastingstudio-maintainer`.

## Corrections the operator made

1. **Keep consolidation separate from architectural restructuring.**
   - Fetch and Creator move to DuckTyper, with compatibility checks.
   - No removal of ZeoCore's connectors or merger, and no absorption of a media library into the empty integrations repo, without a case for each.
   - ZeoCore remains a home for reusable capabilities and is not hollowed out by a naming exercise.
2. **The Agenda boundary.** Agenda is not reduced to "reminders only".
   - Agenda owns scheduling intent, recurrence rules, due occurrences, reminders and escalation policy.
   - The Runtime Scheduler owns capacity, placement and execution admission.
   - Runtime owns the execution lifecycle and reports outcomes.
   - Messenger owns message transport.
   - An occurrence can request execution through Runtime without granting itself execution authority.
   - An organizational commitment, a scheduled occurrence and a resource reservation are distinct, and their owners come from the existing contracts.
3. **A reproducible zbs recovery.**
   - Take a consistent snapshot of the shared conversation and the workspace, with the writers paused as needed.
   - Reconcile both branches' decisions, pending obligations, approvals and work; tool-call counts don't settle it.
   - Keep the selected process's context intact.
   - Document how a later restart recovers the intended continuation, and verify the supported recovery method. "Resume the same session id" is not an adequate rollback for an interleaved, forked history.
4. **Qualified storage findings.**
   - Seven seats have demonstrated useful work after the remount; nine remain unverified.
   - Check repository access, the intended worktree, relative-path behaviour and relevant writes where authorized.
   - Preserve uncommitted work before any recovery.
   - Clarify whether "five hours of mail" meant unavailable service, delayed delivery or lost messages, with evidence and recovery status.
   - Storage placement, backup and recovery get their own treatment; isolation alone doesn't solve a shared-storage outage.
5. **Identity is not authentication.**
   - The registry defines identity and desired configuration. Environment variables, tmux names and aliases only select or locate it.
   - Credential issuance and authorization enforcement stay in the owning services.
   - A display-name change is never an authority change.
6. **Pomar migration depends on demonstrated readiness.** Registry and portals are preparation only. For each seat, verify:
   - the agent and resume path;
   - workspace and pending-work preservation;
   - mailbox continuity;
   - credential access;
   - resource admission;
   - recovery.

   The first migration is proved with useful work before expanding.

Keep broad product refactors scoped separately, so they don't delay the single workspace, the consistent vocabulary and reliable seat operation.
