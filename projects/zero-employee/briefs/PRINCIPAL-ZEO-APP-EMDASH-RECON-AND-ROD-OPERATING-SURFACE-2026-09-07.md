---
project: zero-employee
status: FINDING
created: '2026-09-07'
updated: '2026-09-07'
genre: principal-recon
authority: Operator-requested recon and app product recommendation; no implementation
  release
correlation_id: corr_zeo_app_emdash_recon_20260907
org_ground: 57d2ab15fdccf74e98e8772a6da7415ce52af8fe
reference_ground: a5a8379518017f5ddf5a79a7c74ca6b4f1203baa
runtime_ground: 9d09f026c503bf4e2d1aeb7ab7c91ed65113d1a7
scope: zeo-app; emdash reference; Rod operating surface
---

# Principal zeo-app — Emdash recon and Rod's operating surface

**Created:** 2026-09-07 · **Last-updated:** 2026-09-07 · **Status:** FINDING

**Authority:** Operator-requested source recon and product recommendation. Author role: Principal for zeo-app, assigned in this conversation; no registered instance ID was supplied and none is invented here. This brief releases no implementation or external effect and changes no runtime contract.

**DoD:** Establish which Emdash mechanisms ZEO can adapt, ground the current ZEO gap, and specify a reviewable path to Rod operating development, media and education through the app and runtime.

**Record:** Companion SOW stream `zeo-app-emdash-recon`. This is an app-side addition to `zeo-operator-dogfood#7`, not a replacement for the runtime Principal's finding. Both live under the existing `zero-employee` corpus project.

The product priority is Rod's real operating day. The strongest thing to borrow from Emdash is that software keeps the relationships between work, execution, files, recovery and inspection available to the person. ZEO currently asks actors and Rod to maintain too many of those relationships through instructions and memory. A console earns immediate use; runtime-owned ownership, filing, review and recovery make that use sustainable. Both belong in the product acceptance path.

## 1. Exact ground and limits

| Source | Inspected state |
| --- | --- |
| Emdash checkout | `/Users/rodbot/code/rodriveracom/emdash`, clean `main`, `a5a8379518017f5ddf5a79a7c74ca6b4f1203baa` |
| ZEO runtime and native app | `/Users/rodbot/code/zeroemployeeorg/zero-employee`, clean `main`, `9d09f026c503bf4e2d1aeb7ab7c91ed65113d1a7` |
| Initial org checkout | clean `main`, `c70808534828749b14ec9000212b935b4b20b523` |
| Filing base | `origin/main` resolved to `57d2ab15fdccf74e98e8772a6da7415ce52af8fe` when the isolated filing worktree was created |

Paths prefixed **E/** below are relative to Emdash; **Z/** to zero-employee; **O/** to this org corpus. Line references describe these exact inspected bytes, not a future branch tip. Local file reading and call-path inspection are evidence of implementation, not executed behavioral proof or perceptual acceptance. Emdash was not installed, launched or modified; no target-owned test command ran. No Emdash code was copied.

The `zeo-cold-start` survey evaluated all ten rows: 1, 2, 8, 9 and 10 completed; 3–7 were `CANNOT-COMPLETE`. Its generated record is `projects/emdash-reference/sow/cold-start/EMDASH-REFERENCE-COLD-START-SOW-01-ist-aufnahme-full.md`. This is a reference namespace, not enrollment of Emdash as a business or live seat. Two instrument defects limit that appendix: its first-commit command returns the latest commit, and its `sow_repo` is inferred as `unknown:<worktree basename>`. Neither is adopted as fact. Its failure to discover a `verify` script also does not establish absence of a gate: Emdash's root AGENTS.md names `pnpm run check`, with format/lint/typecheck/test beneath it. The survey's npm-form discoveries are not instructions to substitute npm for pnpm.

Public [tmux documentation](https://emdash.com/docs/tmux-sessions), [account documentation](https://emdash.com/docs/github-accounts) and [provider documentation](https://emdash.com/docs/providers) were retrieved on September 7. They are secondary to this checkout. In particular, the account page says Git authentication is unaffected; the code now has an explicit local Git credential integration, described below. This finding concerns the inspected commit, not a claim about every distributed Emdash release.

## 2. What Emdash does well, and the exact ZEO adaptation

### A. It binds execution to durable work context

`TaskSessionLaunchContextResolver.resolve` reads the task from the database, requires a workspace, rejects a requested workspace mismatch, resolves its identity and project, and retrieves host/configuration before returning launch environment: **E/apps/emdash-desktop/src/core/features/tasks/api/node/task-session-launch-context.ts:56–139**. TUI launch consumes that resolver and supplies cwd, provider session, Git credentials, terminal dimensions and deterministic tmux name: **E/apps/emdash-desktop/src/core/features/conversations/node/tui-conversation-provider.ts:123–176**.

The useful mechanism is pre-launch resolution. ZEO should bind each commissioned actor to an admitted execution workspace and artifact destination before launch, and make the resolved location available without asking the actor to improvise it. A branch name is a readable label; repository identity, Git common directory, workspace identity, owner binding and recorded purpose establish the association.

Emdash's current model is more flexible than “one task, one fresh worktree”: creation supports existing branch and workspace configurations, and task deletion checks for other live tasks sharing the workspace (**E/apps/emdash-desktop/src/core/features/tasks/node/operations/deleteTask.ts:104–119**). ZEO must still retain its continuing seats and work items without checkouts. Shared read access is useful; shared writable Git indexes need separate exclusion.

### B. It makes worktrees an observed inventory

The scanner enumerates registered repositories' worktrees, canonicalizes paths, relinks moved worktrees using Git admin identity, adopts unknown ones with explicit provenance and timestamps, and records vanished entries: **E/packages/core/src/runtimes/workspace-registry/node/scan/scanner.ts:250–342**. Adoption lands in a database-backed store with path collision checks: **E/packages/core/src/runtimes/workspace-registry/node/persistence/record-store.ts:48–127**; runtime wiring and publication are at **E/packages/core/src/runtimes/workspace-registry/node/runtime.ts:407,1538–1548**.

ZEO should continuously reconcile observed resources against its existing authority records. Every resource should be either accounted for or explicitly unclaimed. Discovery must never mint seat authority or deletion permission. Naming conventions aid recognition but cannot replace this reconciliation. A missing directory, moved worktree, stale branch and unreachable host are different observations requiring different remedies.

### C. It shares a concrete Git plan between preview and execution

`WorktreeGitPlan` carries branch, base, publication remote and PR setup; compilation handles fresh branches, existing branches, fork PRs and same-repository PRs: **E/apps/emdash-desktop/src/core/primitives/workspaces/api/compile-worktree-git-plan.ts:11–132**. Task creation compiles it, allocates and freezes the workspace path, and passes those fields into registry creation: **E/apps/emdash-desktop/src/core/features/tasks/node/operations/createTask.ts:99–123,190–251,282–309,463**.

The host creation path inspects, resolves the base, creates/reuses the worktree and verifies its Git registration; failure records the stage and rollback only targets artifacts created by that attempt: **E/packages/core/src/runtimes/workspace-registry/node/create-worktree.ts:37–238,257–274**. Background publication is separate from checkout readiness. ZEO should expose the same resolved packet that execution consumes, including filing and preservation state. A published branch, integrated change and accepted outcome remain distinct.

Do not copy the creator's “stale local base is fine” policy (**same file:132–139**) where ZEO has commissioned an exact base or review head. Resolve and record the actual commit, then refuse a mismatch.

### D. The terminal is a real interaction surface

The inspected data path is concrete:

1. xterm input enters `terminal.onData`, then `sendInput`: **E/apps/emdash-desktop/src/core/features/terminals/browser/pty/use-pty.ts:460–480**.
2. The conversation connector binds a replicated output log to an xterm sink, forwards input after a generation check, and forwards resizes: **E/apps/emdash-desktop/src/core/features/conversations/api/browser/conversation-manager.ts:556–601**.
3. The Wire controller invokes the TUI runtime: **E/apps/emdash-desktop/src/core/features/conversations/node/wire-controller.ts:271–282**.
4. The runtime writes to the real PTY and resizes it; output subscriptions attach/detach the display lifecycle: **E/packages/core/src/runtimes/tui-agents/node/runtime/runtime.ts:399–428**.
5. PTY spawning consumes a tmux shell wrapper: **E/packages/core/src/services/pty/api/local-spawn.ts:259,317**. The wrapper derives `emdash-` plus base64url ID and attaches after checking/creating the session: **E/packages/core/src/services/pty/api/tmux.ts:3–34**.

ZEO should offer a proper terminal component in its native application, carried through a bounded runtime console transport. Do not reconstruct an interactive CLI as a partial chat transcript. Component choice remains an implementation experiment: no package or terminal library is selected by this recon. SwiftUI should not become the owner of shell execution, provider credentials or seat lifetime.

### E. Recovery reconciles intent with the surviving process

The TUI runtime persists launch intent without replaying the initial prompt, preserves the provider-native session handle, and reconciles against tmux. Unexpected enumeration errors veto reconciliation; a missing session suspends as `process-lost`: **E/packages/core/src/runtimes/tui-agents/node/runtime/runtime.ts:238–281**. Expected no-server/missing-executable cases are distinguished from other listing errors by **E/packages/core/src/services/pty/api/tmux.ts:36–63,79–96**.

This is better than blindly launching a replacement on reopen. For ZEO adoption, reconnect must be attach-only: a missing recorded endpoint produces a repair state, never a newly launched actor hidden behind the old seat label. Host reboot recovery is a separate lifecycle operation. A process surviving app closure does not establish uninterrupted execution while the host sleeps.

The supplied opinion correctly leaves arbitrary-pane adoption unproven. The traced Emdash launch path computes names from its own records; it does not import an arbitrary pre-existing seat pane. ZEO must prove that separately, including host, tmux server/socket and process/session incarnation. A pane ID or title alone is insufficient.

### F. Cleanup has visible choices, ownership guards and partial-failure state

The deletion UI separately offers worktree, branch and conversation deletion, warns about dirty/unpushed work and exposes unreachable hosts: **E/apps/emdash-desktop/src/core/features/tasks/browser/delete-task-modal.tsx:46–118,129–225**. Task deletion avoids removing shared workspaces and gates worktree destruction on creation provenance; failure can leave the workspace available for later explicit cleanup: **E/apps/emdash-desktop/src/core/features/tasks/node/operations/deleteTask.ts:104–158**.

However, the host removal command deliberately has no dirty/unpushed refusal. It uses `git worktree remove --force` and optional `git branch -D`, after path safety and a writer lock: **E/packages/core/src/runtimes/workspace-registry/node/delete-worktree.ts:29–100**. Client observations can age between warning and execution. Borrow the visibility, provenance distinction, serialization and retryable result; ZEO's executor must revalidate ownership, active use, preserved bytes and integration evidence before deletion.

Also, Emdash explicitly distinguishes detach from terminate, while archive intentionally destroys running conversations: **E/apps/emdash-desktop/src/core/features/tasks/api/node/task-session-manager.ts:85–114**. It would be inaccurate to say Emdash has no separation of view and process lifetime. The incompatible choice for ZEO is archive-as-stop. Closing a console, archiving a work item, stopping an actor, retiring a seat and deleting a workspace must be independent actions.

### G. Provider capabilities and credentials are explicit, with meaningful limits

Claude and Codex declare different hook capabilities: **E/packages/plugins/src/agents/impl/claude/index.ts:82–86**, **E/packages/plugins/src/agents/impl/codex/index.ts:87–91**. The runtime routes provider events through a canonical hook pipeline into agent state: **E/packages/core/src/runtimes/tui-agents/node/runtime/runtime.ts:118–150**. This is evidence for capability-driven presentation, not evidence that every installed CLI/version produces reliable notifications. Existing adopted processes may lack the hook environment entirely; terminal attachment must not advertise attention support merely because the provider has a plugin.

The Git credential service resolves local session credentials per project, supports none/system/effective-account modes, mints a channel and scopes internal operation credentials with revocation: **E/apps/emdash-desktop/src/core/features/github/api/node/services/git-credentials-service.ts:16–28,91–123**. It is invoked by TUI launch, and terminal environment construction applies credentials last: **E/packages/core/src/services/pty/api/terminal-env.ts:45**. This contradicts the public account page's blanket Git statement. Remote effective-account sessions deliberately retain native behavior. Missing account resolution also returns no helper, allowing native behavior; that is not an adequate ZEO authority refusal.

Adapt the credential-transport pattern only after policy is bound to the acting seat and current binding. Show organizational authority, provider account, GitHub API identity, Git transport identity and commit authorship as distinct facts. An adopted terminal inherits its existing process environment; attaching cannot retrofit a credential binding or revoke credentials that process already holds.

### H. Adjacent tools are contributed surfaces

The tab manifest composes conversation, editor, source control, terminal and browser contributions: **E/apps/emdash-desktop/src/core/manifests/browser/task-tab-contributions.ts:1–13**. That is a useful component-composition reference. It does not establish an ephemeral-software platform or outcome acceptance mechanism.

For ZEO, keep navigation, identity, work meaning, attention and decisions stable. Compose the evidence and controls for the current work: code gets a diff and test receipt; an educational asset gets a source/document preview; media gets a render/listen and publication decision. The runtime supplies artifact references, admitted actions and evidence; the app chooses a legible presentation. Generation must not invent authority or change what an action means.

## 3. ZEO's actual gap

The app entrypoint constructs local meeting services and chooses onboarding or `MeetingWorkspace`: **Z/app/ZEOPlayground/ZEOPlaygroundApp.swift:14–24,34–40,73–84**. Searches across the Swift target found no tmux, terminal, socket or URLSession connection. This is a bounded absence claim about this target, reinforced by its root data path; it is not a claim that the repository has no runtime.

There are existing mechanisms to extend:

- `ActorEndpoint` already carries organization, project, seat, binding, epoch, provider session, worktree and capabilities: **Z/internal/lifecycle/types.go:53–95**. Do not create a competing app seat registry.
- Session registration verifies branch/worktree identity and refuses overlapping scopes or reused writable worktrees: **Z/src/zero_employee/session.py:458–483**. This is machinery, not proof every current actor uses it.
- Safe GC requires session-proven retirement, ancestry and clean state; it refuses remote refs and unaccounted branches: **Z/src/zero_employee/git_session.py:120–135,196–234**. Applying the plan uses non-force removal: **same file:237–257**. Extend its authoritative coverage and freshness, rather than making deletion more permissive.
- SOW placement uses a supplied corpus root plus project/stream: **Z/src/zero_employee/sow_authoring.py:222–280**. Tool-assisted writing is valuable, but a supplied wrong root is still a wrong destination. The actor's current directory cannot be the only source of truth.
- The document review query is wired in the runtime: **Z/internal/service/coordinator.go:561**. The source includes the store material and real socket tests discussed by `zeo-operator-dogfood#6`; this recon did not rerun those tests or accept that work.

The September 7 read-only census found 12 org worktrees/local branches (including this filing worktree), 2 runtime worktrees/local branches, and 16 tmux sessions containing 64 panes on the default server. Counts fluctuate with concurrent work and do not establish orphanhood or seat identity. `zeo git doctor --json` from the initial org checkout returned exit 0 with zero session projections, active refs and retired refs, and no blockers. Its empty ownership input explains why green here cannot certify the live estate. It is not a fleet-wide claim about other branches, roots or registries.

**Diagnosis:** resource-management mechanisms exist, but their coverage and connection to every launch, filing and app interaction are unproven. A falsifier would be a reconciled runtime projection accounting for every observed resource and a live app path consuming it. The blind spot is deployed service/actor enrollment: this recon did not alter or comprehensively audit it. No cleanup is authorized from these counts.

## 4. Product recommendation and the decided-state conflict

Rod-first dogfood is already adopted in **O/projects/zero-employee/briefs/69-principal-rod-first-launch-persona-and-organization-briefing-dogfood-amendment-2026-09-04.md**. Its 80%/three-day threshold is an intermediate promotion gate, not the ceiling of the Operator's present “24/7” objective. Rod's organizations and businesses remain separate authority and credential domains even when one app gives access to them.

The current **`zeo-operator-dogfood#6` lines 59–64** and **`#7` lines 87–127** explicitly sequence the native change-review/browser-authorization/live-effect proof before terminals. The older lifecycle-first handover is therefore not the current detailed frontier. This app brief records the current conflict rather than silently rewriting that chain.

**Principal zeo-app recommendation:** release a bounded attach-only console experiment alongside completion of the existing document-review proof. Retain that proof as the first accepted business-effect vertical. It need not prevent Rod interacting with existing actors sooner. Before any implementation release, the runtime and app Principals should reconcile this exact dependency and let the respective Sparrings test the facts. The Operator's current request authorizes recon; this document does not claim a joint runtime sequencing ruling.

The console should be directly reachable from the project and continuing seat, including a Principal with no active checkout. It can also open beside a work item. Hiding it until a task is created recreates the model mismatch. A full workspace reconciler is required before automated allocation/cleanup; a verified explicit mapping is sufficient for the first attach-only experiment if runtime control and provenance remain honest.

## 5. Proposed increments, ownership and acceptance

| Increment | Runtime responsibility | App responsibility | Observable acceptance |
| --- | --- | --- | --- |
| R0: existing-seat access | Validate an explicit endpoint mapping; attach/input/resize/detach transport; observation provenance; no launch or automatic process stop | Project and seat navigation, full terminal component, reconnect/unknown display, quick switching | Rod uses his existing Claude and Codex seats for a normal working session; reopen returns to the same process/session; close and switching leave actors alive |
| R1: accountable work and artifacts | Reconcile resources; allocate exclusive writer workspaces; bind artifact destinations and publication evidence; expose existing session/GC mechanics | Show owner, work, branch/publication and filing state; open canonical brief/SOW/diff; provide named repair actions | Every new workspace is accounted for; every Principal brief is reopenable from its canonical repo path and recorded commit; unclaimed resources remain visible and preserved |
| R2: decisions and reliable control | Complete document-review authorization/effect path; enforce current binding at controlled effects; production lifecycle/recovery and capability-backed attention | Native decision evidence, review, truthful attention and recovery progress | One real workstream goes from commission through interruption/recovery to independent acceptance without Rod relaying messages or operating GitHub administration |
| R3: business-specific surfaces | Admit scoped media/education/publication capabilities and outcome evidence | Compose relevant previews and decisions around the same stable work/seat foundation | Run a real DuckTyper packet and a real profrod.ai or zeroemployee.org media/education packet; inspect the actual render/document/live result |

These are acceptance stages, not a unilateral reduction of the whole operating-platform objective. R0 does not retire R1–R3 or certify an organization's authority merely by displaying its terminals. Runtime truth and effects keep their existing owners; the app owns interaction and presentation. No second daemon, registry or governance ledger is proposed.

**Artifact filing is part of R1's transaction.** The commissioned packet names reporting repository identity, admitted worktree, project, stream, artifact kind and canonical relative path. The runtime checks containment after canonicalization and symlink resolution, allocates a collision-free name, invokes the existing authoring/lint path, and records digest and commit. Present separate states for written, locally committed, remotely preserved, integrated and delivered. A generated path under `/private/tmp` is not a filing receipt. Temporary scratch may exist but cannot be promoted as a durable brief. Use one integration lane per session; do not create a branch for each brief or ask the model to choose a naming convention anew.

**Resource retirement completes R1.** The executor must recheck exact owner binding, current head, active references, dirt including untracked/ignored valuable files, preservation and required integration immediately before retirement. A local worktree and its branch may retire independently from an actor. Unknown owner, stale source, missing upstream or unique bytes yields a named preservation/repair state. Remote deletion is a distinct authorized operation. A preview must not authorize an arbitrarily changed resource later.

**R0's experiment must cover the difficult terminal cases:** empty roster; duplicate labels; two seats in one tmux session; panes renumbered or moved; different tmux sockets; missing/replaced session; alternate screen; Unicode; long scrollback; multiline/bracketed paste; selection and copy; interactive approvals; interrupt keys; resize; app quit/reopen; runtime restart; host sleep/disconnection. Check process identity before and after, not just that some terminal appears. Do not rename/reparent existing panes as an undisclosed side effect. Unsupported provider/host cases remain explicit.

Terminal input is an action against the attached process and inherits its powers. It is not a governed outcome approval or proof of seat identity. For adoption, show verified mapping separately from credential/authority status; do not grant new privileges. Stale or ambiguous targets must reject input rather than send it to the newly focused pane. Input delivery around reconnect needs defined acknowledgement/no-replay behavior so retries cannot type a command twice. Existing external terminal access remains recovery until the app earns parity.

## 6. Dogfood as product evidence

The destination is all routine organizational operation through ZEO: ZEO's own development, other software projects, DuckTyper, education and media. A first workstream is an admission test for that destination, not a substitute for it. Measure completed useful work with the app available throughout the operating day, including interruption and recovery. “24/7” must distinguish interface availability, host availability and unattended continuity.

Maintain one runtime-owned departure ledger: timestamp, organization/project/work item, attempted job, destination, reason, time lost, repeated occurrence, recovery and resulting backlog reference. Reuse brief 69's categories `MISSING_APP_CAPABILITY`, `INTENTIONALLY_DIAGNOSTIC`, `ORGANIZATIONAL_MODEL_DEFECT`; preserve raw counts and exclusions. The app can offer a quick “I had to leave ZEO” capture, with a daily reconciliation rather than intrusive screen surveillance. Do not infer all off-app activity is failure or hide departures to improve percentages.

Initial promotion should demonstrate one full operating day with working existing-seat consoles, then the existing three-day/80% routine-operation gate, then broader continuous use across development and a real media/education instance. Count manual relays, routine terminal/GitHub visits, unfiled artifacts, unclaimed workspaces, failed reconnects, false attention, unresolved identity mismatches and decision latency. Require zero lost/duplicate console commands and zero console-close-induced actor stops in the acceptance fixtures. Rod supplies perceptual/comprehension verdicts; the agent does not self-grade them.

The first adjacent viewer is justified now by the Operator's stated repeated failure: canonical briefs/SOWs and their preservation state. Diff and review are justified by development dogfood and the already-open document-review proof. Richer generated surfaces should be commissioned from observed jobs, with stable components and runtime-admitted actions. Lucy and David later test clarity and setup; Rod's adoption proves utility for Rod, not usability for everyone.

## 7. Filing, preservation and next review

This recon uses one isolated org worktree for the session at `/Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-zeo-app-emdash-recon-20260907`, branch `principal/zeo-app/emdash-recon-20260907`. It exists to avoid another actor's index, not as a new organizational identity. The only authored durable deliverables are this brief, its SOW and the reference survey. No Emdash/runtime code or live actors were changed. Canonical artifact paths are repository-relative; the worktree location is only execution context.

The final local commit is the preservation boundary for this turn. Remote preservation, delivery to another seat and integration require their own receipts and are not implied. Once the record is independently incorporated and its bytes are preserved, this filing branch/worktree becomes a retirement candidate under the existing ownership checks. It must not be abandoned as unnamed debris or deleted merely because the recon ended.

The next review has one concrete decision: can verified attach-only access proceed alongside the already-commissioned native review proof? All shared-contract proposals remain recommendations until that reconciliation. Behavioral proof of Emdash, terminal component performance and real Rod dogfood remain unperformed; the completed deliverable here is source-grounded recon and a bounded product proposal.
