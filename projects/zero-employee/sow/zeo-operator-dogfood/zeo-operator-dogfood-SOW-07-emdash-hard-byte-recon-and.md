---
sow: zeo-operator-dogfood
n: 7
schema_rev: 17
project: zero-employee
status: FINDING
lifecycle: RECON
created: '2026-09-07'
updated: '2026-09-07'
genre: sow
restaufwand: 4
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/emdash
requested_by: operator directive 2026-09-07
branch: main
issue_first: true
last_head_work_repo: a5a8379518017f5ddf5a79a7c74ca6b4f1203baa
last_host: matormini-01.local
sow_worktree: /private/tmp/org-zep6-emdash-hard-byte-recon-20260907
supersedes: 6
work_worktree: /Users/rodbot/code/rodriveracom/emdash
---

# SOW-07: Emdash hard-byte recon and Operator control frontier

**Created:** 2026-09-07 · **Last-updated:** 2026-09-07 · **Status:** `FINDING`

## Verdict

Emdash demonstrates three operational mechanisms ZEO should adapt: durable internal identities projected into deterministic tmux sessions; a reconciled registry that adopts and continuously observes externally created worktrees; and one compiled Git plan shared by preview and execution. It does not demonstrate ZEO's authority model. Its primary identities are project, task, workspace, conversation, and provider session; GitHub and Git credentials resolve at project level; Git author identity is not bound; arbitrary existing tmux sessions are not adopted; and Archive intentionally kills the actor process.

The finding therefore strengthens, but does not reorder, the accepted dogfood sequence. The merged governed document-change kernel remains first. Its missing native review and browser-authorization surface must close before terminal work. The following increment should then make the runtime own a reconciled seat/actor/workspace/session inventory and let the app open a contextual console from a work item. A generic terminal destination or an Emdash-style task model would be a regression.

## Ground and method

The target was the clean local Emdash checkout at `/Users/rodbot/code/rodriveracom/emdash`, branch `main`, exact head `a5a8379518017f5ddf5a79a7c74ca6b4f1203baa`. The target repo remained read-only. `zeo cold-start` evaluated all ten survey rows and wrote a separate inventory; target-controlled commands were not executed because no approved containment provider was available. Source, tests, local documentation, and the two latest lifecycle commits were inspected directly.

The cold-start inventory's repository-age claim is excluded: its recorded first-commit command was `git log --reverse --format=%aI -1`, which returned the latest date. This is an instrument defect, not Emdash ground.

## What Emdash proves well

### 1. Durable identity drives tmux, not pane position

`makeTmuxSessionName` base64url-encodes an internal session ID beneath the `emdash-` namespace, while `buildTmuxShellLine` performs has-session-or-create followed by attach and configures mouse plus a 100,000-line history (`packages/core/src/services/pty/api/tmux.ts:3-34`). TUI conversations derive that session from project, task, and conversation IDs and separately preserve the provider-native resume handle (`apps/emdash-desktop/src/core/features/conversations/node/tui-conversation-provider.ts:150-175`, `:180-194`).

This avoids ZEO's present error shape in which a prompt expects pane `%205` but is launched in `%10`: the durable object chooses the session endpoint. Pane number remains an observation, not identity or authority.

### 2. Restart recovery is a reconciliation problem

The TUI runtime persists an active intent without the initial prompt, including the current provider session handle and last agent state (`packages/core/src/runtimes/tui-agents/node/runtime/runtime.ts:238-281`). On restart it first enumerates tmux; enumeration failure vetoes the entire reconciliation, an existing deterministic session is resumed, and a missing one is marked `process-lost` rather than silently recreated (`packages/core/src/runtimes/tui-agents/node/runtime/runtime.ts:252-282`; `packages/core/src/services/session-lifecycle/node/session-lifecycle.ts:350-414`). Output source identity survives a replacement process, and detach only releases the UI subscription (`packages/core/src/runtimes/tui-agents/node/runtime/runtime.ts:416-458`, `:543-565`).

The lesson is not merely to run tmux. ZEO needs durable desired state, observed endpoint state, a reconciliation verdict, and a typed repair action. A boot prompt checking inherited environment is too late and too brittle to be the commissioning mechanism.

### 3. Worktrees are a reconciled inventory

Emdash lists every Git worktree from the registered repository, reads Git admin names, relinks moved worktrees, adopts unknown worktrees with `origin: adopted`, marks vanished records, and continuously observes branch, head, dirty state, diff size, divergence, upstream identity, locks, and PR breadcrumbs (`packages/core/src/runtimes/workspace-registry/node/scan/observe-git.ts:53-105`, `:109-154`; `packages/core/src/runtimes/workspace-registry/node/scan/scanner.ts:250-358`). It distinguishes Emdash-created provenance from adopted artifacts, and destructive removal refuses to treat an adopted worktree as an owned artifact (`apps/emdash-desktop/src/core/features/tasks/node/operations/deleteTask.ts:118-153`).

This is the strongest answer to ZEO's branch/worktree deluge: first inventory all resources and attach durable ownership/provenance; do not begin with cleanup heuristics.

### 4. Preview and execution share one Git plan

Task creation resolves base and push remotes once, compiles branch/base/publication/PR setup into one `WorktreeGitPlan`, freezes the conversation workspace path before launch, and passes the same plan into the host registry (`apps/emdash-desktop/src/core/features/tasks/node/operations/createTask.ts:99-123`, `:190-251`, `:282-309`). The renderer describes setup from that exact compiled object, so its preview cannot drift from execution (`apps/emdash-desktop/src/core/primitives/workspaces/api/describe-worktree-git-plan.ts:26-76`). Publication is explicit and establishes upstream; failed publication remains a retryable lifecycle state rather than an invisible local-only branch (`agents/workflows/worktrees.md:5-25`).

For ZEO, a commissioned work packet should bind repository, workspace path, branch, base, push target, owner actor, and publication requirement before launch. `/private/tmp` may be an allocated workspace location, but it must never be an unregistered semantic destination.

### 5. Status is capability-driven

Provider metadata declares resumability, prompt delivery, ACP, hooks, trust, model, and other capabilities. Claude and Codex expose different launch/resume behavior (`packages/plugins/src/agents/impl/claude/index.ts:15-174`; `packages/plugins/src/agents/impl/codex/index.ts:15-165`). TUI status is projected from provider hooks and explicit session state; attention and completion notifications are generated only from mapped events (`apps/emdash-desktop/src/main/core/agent-status/tui-agent-status-bridge.ts:63-135`, `:156-245`; `apps/emdash-desktop/src/core/services/notifications/node/producers/agent-status-mapping.ts:36-58`).

ZEO should likewise show `connected`, `endpoint missing`, `awaiting input`, or `turn ended` only when the adapter establishes that fact. None means commissioned work accepted, seat authority valid, or outcome complete.

### 6. Git credentials are scoped and late-bound

For local sessions Emdash injects an operation/session-scoped loopback credential helper carrying only a port and nonce; raw tokens do not enter environment, argv, or logs. It resets helpers for the selected host and applies the credential layer last (`packages/core/src/primitives/git-credentials/api/env.ts:3-13`, `:24-45`, `:70-135`; `packages/core/src/runtimes/tui-agents/node/runtime/runtime.ts:522-537`). Dangling or host-mismatched GitHub account pins fail closed (`apps/emdash-desktop/src/core/primitives/project-settings/api/effective-settings.ts:292-359`).

This is a useful transport pattern, but the policy key is only `projectId`, and remote hosts deliberately fall back to native credentials (`apps/emdash-desktop/src/core/features/github/api/node/services/git-credentials-service.ts:16-29`, `:102-123`). ZEO needs organization + project + seat + actor/session binding.

## What ZEO must not copy

1. **Task as the root identity.** ZEO seats continue across work items; a work packet may have no checkout; review and Principal oversight are not implementation tasks.
2. **Archive kills execution.** Emdash Archive marks the task archived and tears down tmux plus the agent process while retaining the worktree and resume ID (`apps/emdash-desktop/src/core/features/tasks/node/operations/archiveTask.ts:12-50`). ZEO must keep close view, detach console, archive work, stop actor, and retire seat as separate typed actions.
3. **Project-level account binding.** It cannot express Master and Principal acting through different GitHub identities in the same repository.
4. **Credential identity as author identity.** A production-source search found no binding for `user.name`, `user.email`, `GIT_AUTHOR_*`, or `GIT_COMMITTER_*`. Emdash would not prevent the observed Principal-authentication/Mator-authorship mismatch. ZEO must bind authentication, commit authorship, provider authentication, and organizational authority as four explicit facts.
5. **Managed-session-only discovery.** `decodeTmuxSessionName` has no production consumer beyond export; tmux sessions are generated from Emdash records. There is no demonstrated importer for arbitrary existing tmux panes. ZEO's first adapter must adopt the already-running seat endpoints under an explicit, verified mapping.
6. **Terminal activity as work truth.** Emdash correctly avoids inferring provider attention from output, but its model still stops at task/session state. ZEO outcome acceptance remains a separate receipt.

## Adaptation into the existing ZEO frontier

The protected runtime `main` now includes PR 83 at `e0952647a805a889d24a4dfe0e1666107603657d`; the governed document-change kernel and restart reconstruction are no longer awaiting integration. The remaining gates recorded in dogfood SOW-06 are the native decision surface, runtime-initiated browser authorization, bounded attestation/metrics, and one live meeting-derived GitHub effect (`projects/zero-employee/sow/zeo-operator-dogfood/zeo-operator-dogfood-SOW-06-restart-reconstruction-correction.md`). Those remain first.

After that proof closes, the next runtime slice should add one reconciler-owned topology:

```text
Organization → Project → Seat → ActorSession → ConsoleEndpoint
                         ↘ WorkPacket → WorkspaceBinding → GitPublicationState
```

The app then renders a project/work-item surface with the responsible seat, truthful endpoint status, workspace/branch/publication evidence, and **Show console** as a diagnostic or interaction drill-down. Closing the app or console detaches only. Stop, restart, re-seat, retire, publish, merge, and delete remain distinct freshness-checked actions with receipts.

## Acceptance frontier

The increment is accepted only when all of these hold in one real ZEO development workstream:

- ZEO adopts the existing Principal, Master, and Sparring endpoints from explicit commissioned mappings; no pane title, index, focus, or inherited environment establishes authority.
- Relaunch occurs in the commissioned endpoint with seat-specific provider home, GitHub authentication, SSH identity, Git author and committer identity, repository, and workspace binding; a preflight failure offers a typed repair or relaunch action instead of only a dead-end prompt.
- Every worktree in each registered repository appears with stable ID, path, branch, head, dirty state, upstream/publication state, provenance, owner actor/work packet or `unclaimed`; moved and vanished worktrees reconcile without losing identity.
- A commissioned actor cannot start until its exact registered workspace is resolved and asserted; briefs and SOWs cannot silently land in an unregistered temporary checkout.
- The Operator opens and interacts with live seats in Zeo, closes/reopens the app, and returns to the same running actors and scrollback.
- Close console, detach, archive work, stop actor, retire seat, delete worktree, delete branch, and publish are visibly different operations.
- GitHub API actor, Git transport actor, commit author/committer, provider account, and organizational authority are displayed from separate verified observations and fail closed on mismatch.
- `turn ended`, `needs input`, `actor running`, `commission accepted`, and `outcome accepted` remain distinct states.
- One dogfood ledger records every departure from Zeo, its job and reason; repeated departures become backlog evidence.

## Sequencing recommendation

1. Close the existing native change-review/browser-auth/live-effect proof.
2. Implement runtime workspace inventory and ownership reconciliation before any cleanup automation.
3. Implement commissioned endpoint adoption/relaunch and contextual console attach/detach.
4. Add seat-specific four-plane identity verification and repair, including commit authorship.
5. Dogfood one full development workstream exclusively through Zeo, then repeat one real profrod.ai/media or education packet as second-instance exposure.
6. Only after observed departures justify them, add adjacent diff, SOW, PR/check, artifact-preview, or decision surfaces.

No Emdash code was copied and no Emdash-owned command was executed. This is a product and doctrine finding, not authorization to implement, terminate sessions, clean branches/worktrees, or change provider credentials.

## Resume pointer

Master should sequence this finding behind closure of the current dogfood proof. The first executable successor is a bounded runtime workspace-inventory and commissioned-endpoint-adoption design that consumes existing ZEO seat, actor, work-packet, delivery-session, and receipt objects. It must inspect current app/runtime bytes before opening code scope and must not create a second authority or session registry.

All decisions and ruling requests from this recon are filed in the SOW chain: yes.
