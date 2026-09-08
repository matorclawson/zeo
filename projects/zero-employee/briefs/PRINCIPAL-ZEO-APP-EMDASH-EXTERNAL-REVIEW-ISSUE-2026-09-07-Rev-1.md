FROM: Principal (zeo-app)
TO: Operator
AUTHORITY: Operator instruction to publish a self-contained proposal for two external reviewers.
MESSAGE TYPE: REQUEST
MESSAGE ID: msg_ba321937-23b7-4077-9f70-1ebd2f211545
CREATED AT: 2026-09-07T18:54:27Z
CORRELATION ID: corr_zeo_app_emdash_external_review_20260907
BOUND TO: org recon commit 58b9816c0717ebd03aa5e954ec64dbbbe6c40048
SUBJECT: External review of Rod first ZEO operating surface proposal

OUTCOME: Review requested on a concrete proposal to make ZEO the place Rod operates his real organizations, starting with existing agent access and extending through accountable work, decisions and accepted outcomes.

OPERATOR ACTION: Share this issue body with the two external reviewers and return their feedback. This repository is private; a link does not grant access. The body is complete and can be copied without attachments or source access.

**Created:** 2026-09-07 · **Last-updated:** 2026-09-07 · **Status:** EXTERNAL REVIEW REQUESTED · **Revision:** 1

## The decision requested

Should we introduce a bounded console for Rod's existing agents alongside completion of the already-commissioned native document-review workflow, or should that workflow remain a prerequisite to any console work?

My recommendation is **bounded parallel progress**, with a clear limit: the console experiment adopts existing sessions and adds no actor creation, rotation, credential changes, automatic cleanup or external-effect authority. It must produce a usable daily interaction surface, while the existing review workflow remains the first proof of an accepted business effect.

Please challenge both this sequencing and the larger design. Nothing in this issue authorizes implementation. Reviewers do not need to inspect private source, previous issues or internal doctrine. All operative context is below. Source observations are reported evidence from a code recon; they are not independently reproducible by reviewers with only this issue.

## 1. The problem and the intended product

ZEO is intended to let one human operate organizations through delegated work, with explicit responsibility, authority, evidence and acceptance. It has two parts:

- **Runtime:** the service that records organizational state, controls agent lifecycles, routes work and messages, and governs effects such as GitHub actions.
- **App:** a native macOS interface through which the person operates that runtime.

Rod is the first real operator. His scope includes developing ZEO and other software projects, controlling DuckTyper, and running the media and educational work of profrod.ai and zeroemployee.org. These activities should be accessible through ZEO without merging their credentials, confidential material or organizational authority.

Today Rod uses the runtime in projects but still spends much of his operating day in terminals, tmux and GitHub. A tmux session keeps terminal programs alive independently of a particular terminal window. Rod manually finds agents, switches between them, relays information, checks identities, discovers stalled work and manages leftovers. Agents inconsistently create and name Git branches and worktrees. A worktree is an additional checkout of a repository: it separates working files but does not isolate credentials, processes or external services. Briefs sometimes appear in temporary directories instead of their intended repositories.

The native app currently offers local meeting capture and notes. The inspected root does not connect to the runtime or display existing agent consoles. That makes sustained app use impractical, so development receives little feedback from real operating work.

The objective is **all routine organizational work through ZEO**, including development of ZEO itself. “24/7” means a dependable place to operate whenever Rod works, with explicit continuity and recovery when he leaves. It does not mean a sleeping or rebooted computer continues executing agents. Occasional specialist debugging may still need an external terminal.

Lucy and David are future, less technical users. They must eventually test clarity and setup. Rod must first test whether the product carries real work. His adoption alone will not prove usability for them.

## 2. The organizational distinctions we must preserve

| Concept | Meaning | Example |
| --- | --- | --- |
| Organization/project | Scope of work and authority | A software project or an educational business |
| Seat | Continuing responsibility | Principal decides scope; Master coordinates execution; Sparring independently reviews facts |
| Actor session | A particular running agent occupying a seat | Today's Claude or Codex session for that Principal |
| Binding | Recorded permission for an actor to occupy a seat, with a current generation/epoch | A replacement actor must not inherit authority merely by using the same display name |
| Work item | Commissioned outcome and acceptance conditions | Implement a feature, prepare a lesson, produce a video |
| Workspace | Files and checkout admitted for execution | An isolated implementation worktree; some work needs no checkout |
| Console | Live interaction with an actor's terminal | A view that can close without stopping the actor |
| Artifact/receipt | Result or durable evidence of an action | Brief, diff, rendered video, review, publication confirmation |

A Principal can span several work items. Several seats can contribute to one commission. A review or business brief need not create a new branch. Separate writers must not share a writable Git index. A continuing seat survives replacement of its actor.

Completing a provider turn is not acceptance of the commissioned outcome. Publishing a branch, merging a change, and independently accepting the result are also different facts.

## 3. What the Emdash recon established

Emdash is a desktop application for operating coding agents. Its emphasis is individual development work, but several implementation mechanisms are directly relevant. The recon traced a clean local checkout at commit `a5a8379518017f5ddf5a79a7c74ca6b4f1203baa`. It read source and selected tests; it did not launch Emdash or run its tests. No execution-quality or visual-quality claim follows from this inspection.

| Observation from source | Why it matters to ZEO | Limit or adaptation |
| --- | --- | --- |
| Before launching a task session, a resolver reads its persisted task, requires the workspace binding, rejects a mismatch, resolves the host and configuration, and supplies the launch environment. | Location becomes a resolved execution fact rather than something an agent invents in a prompt. | Preserve continuing seats and work without checkouts. Emdash itself supports more than one freshly created worktree per-task pattern, including shared workspace references. |
| A scanner enumerates registered repositories' worktrees, adopts unknown ones with provenance, relinks moved worktrees using Git administrative identity, and records vanished ones. | A visible, reconciled inventory can expose the branch/worktree deluge and ownership gaps. | Discovery is not proof of an actor's ownership or permission to delete. |
| A compiled Git plan carries branch, base, publication target and PR setup into both preview and provisioning. | The operator sees the plan execution actually consumes. | ZEO must enforce commissioned exact commit/review heads where required; a convenient stale local base is insufficient. |
| The terminal has a real xterm input/output path through a typed controller to PTY write/resize operations. | Full-screen tools, interactive questions and shortcuts remain usable. | A partial chat reconstruction would need to solve all of these interactions separately. |
| Session names derive deterministically from internal IDs. Restart recovery reconciles persisted intent against surviving tmux sessions; missing sessions become process-lost rather than silently replaced. | Reopening the interface can return to the same execution. | This does not prove adoption of arbitrary pre-existing panes. That is a separate ZEO experiment. |
| Deletion UI separates choices and warns about dirty/unpushed work. Task deletion has guards for shared and adopted workspaces. | Inspection, provenance and cleanup are present in the same workflow. | The host deletion path deliberately uses force removal after client-side confirmation. ZEO must recheck preservation and ownership at execution time. |
| Detach and terminate are distinct; archive intentionally stops running conversations while preserving their workspace. | Emdash already separates some view/process concerns. | Archive-as-stop is unsuitable for ZEO's continuing actors. |
| Provider integrations declare different hooks/capabilities. Local Git credential helpers can use the effective project account. | Provider differences and credential transport deserve explicit contracts. | Project-scoped credentials cannot express different seat identities in one repo; adopted processes retain their existing environments. |
| Conversation, editor, source-control, terminal and browser surfaces are contributed components. | Useful precedent for composing work context around interaction. | It is not evidence of an ephemeral-software platform or organizational outcome acceptance. |

Two corrections to a documentation-only assessment are material: Emdash does have detach/terminate separation, and the inspected source has local Git credential integration even though its public account documentation says connected accounts do not affect Git authentication. The latter is a source/documentation discrepancy at the inspected revision, not a claim about every shipped release. Public background, optional for review: [tmux](https://emdash.com/docs/tmux-sessions), [accounts](https://emdash.com/docs/github-accounts), [providers](https://emdash.com/docs/providers).

The source traces behind these observations were: task database → workspace resolver → launch input; terminal input → connector → controller → PTY; filesystem/Git observation → workspace registry → persisted record; persisted session intent → tmux enumeration → reconnect or process-lost. This is stronger than finding filenames, but remains source inspection rather than live behavioral proof.

## 4. What already exists in ZEO, and what is unproven

The inspected runtime/app source was at commit `9d09f026c503bf4e2d1aeb7ab7c91ed65113d1a7`:

- Endpoint records already contain organization, project, seat, binding, epoch, provider session, worktree and capabilities.
- Session registration already checks branch/worktree identity and rejects overlapping scopes or reused writable worktrees.
- Safe garbage collection already requires recorded retirement, ancestry and clean state, and refuses unknown ownership and remote refs.
- The authoring tool already writes structured work records into a supplied corpus/project/stream. Supplying the wrong root can still send the artifact to the wrong place.
- The runtime already exposes persisted document-change material for review. The existing commission must complete native review, runtime-initiated browser authorization and one real meeting-derived GitHub effect.
- The inspected Swift app root opens local meeting services; no console/runtime connection was found in that target.

A September 7 census found 16 tmux sessions and 64 panes, 12 org worktrees including the recon filing checkout, and 2 runtime worktrees. The Git doctor in the initial org checkout returned zero session projections, zero owned active/retired references and no blockers. **This is a scoped coverage gap, not proof those resources are abandoned.** Counts fluctuate, and other roots or registries may hold records the probe did not see.

Our diagnosis is that existing mechanisms are not yet demonstrated to account for every real launch, filing and app interaction. A reconciled projection covering the live resources and consumed by the app would falsify that diagnosis. Deployed service enrollment was not comprehensively audited. The proposal therefore extends current owners and mechanisms rather than introducing a second registry or daemon.

The recon's documentation checks passed, including 88 corpus tests. Those tests validate the filing environment; they do not validate the proposed product. A mechanical repository survey also had incomplete build/test rows and a faulty first-commit-date probe; those are excluded from the product evidence.

## 5. Proposed experience and boundaries

Rod opens a project, selects a continuing seat, and interacts with its existing console. He can switch seats without navigating tmux. The view names the observed endpoint, relevant work and freshness. A Principal remains reachable when no work item or checkout is active. Closing the app or view detaches; reopening reattaches to the same verified actor.

The first adjacent artifact surface shows the canonical brief/SOW and its filing state. A SOW is ZEO's durable statement of work and findings. This viewer is justified by an already-observed problem, not a speculative feature. Diffs and native review follow the development and document-review workflows already in scope.

The runtime owns endpoint mapping, terminal transport, current binding checks, workspace ownership, artifact custody and effects. The app renders those facts and sends bounded requests. It does not own GitHub/provider secrets, launch agents directly from SwiftUI, or maintain a rival authority ledger.

For the first console experiment, an explicitly verified mapping can be sufficient without a complete fleet workspace reconciler. Mapping must distinguish host, tmux server/socket, session/pane and process incarnation. Identity labels or pane titles are insufficient. Unknown/ambiguous targets reject input. Attaching cannot retrofit an existing process's credentials or establish organizational authority.

Input delivery needs a defined acknowledgement and reconnect policy: automatically retrying an uncertain write may type a command twice. At an ambiguous boundary, disclose uncertainty and require deliberate recovery rather than replay. A console is powerful access to an existing process; it does not itself become a governed approval channel or sandbox.

## 6. Acceptance stages and ownership

These stages describe progressively earned capability. The existing document-review work continues during the proposed initial console experiment; the numbering does not defer it until stage R2.

| Stage | Runtime owns | App owns | Acceptance |
| --- | --- | --- | --- |
| R0 — existing-seat access | Explicit mapping, input/output/resize/detach transport and truthful observation; no provisioning or automatic stop | Project/seat navigation, terminal component, reconnect and quick switching | One normal working day using real Claude and Codex seats; reopening returns to the same processes; closing views causes zero actor stops |
| R1 — accountable work and artifacts | Resource reconciliation, exclusive writer allocation, canonical filing and retirement checks | Ownership/publication/filing visibility, brief/SOW/diff access and repair actions | Every newly created workspace has a recorded owner and purpose; every Principal brief is reopenable by repository path and commit; unclaimed resources remain preserved |
| R2 — decisions and reliable control | Current document-review effect path, binding enforcement, lifecycle recovery and capability-backed attention | Native evidence/decision surfaces and recovery progress | One real development workstream from commission through interruption/recovery to independent acceptance, with no manual message relay or routine GitHub administration by Rod |
| R3 — business surfaces | Separately admitted media/education/publication capabilities | Work-specific previews and controls | A real DuckTyper packet and a real media/education packet, with their actual outputs inspected and accepted |

### Filing and cleanup contracts

A work packet specifies reporting repository, admitted workspace, project, artifact kind and relative destination before execution. The runtime canonicalizes paths, checks symlinks/containment, allocates a unique artifact name, uses the existing authoring/lint machinery, and records digest and commit. It distinguishes **written → locally committed → remotely preserved → integrated → delivered**. A temporary file path is not a filing receipt. Scratch files are allowed but cannot masquerade as durable briefs.

Use one integration lane per execution session and isolated writer workspaces where needed. Do not create a new branch for every brief. The mechanism must make the right destination and naming cheap rather than depending on agents remembering more doctrine.

Before retirement, recheck owner, current head, active references, unique bytes including valuable untracked/ignored files, preservation and required integration. Missing or stale proof produces a specific repair state. View closure, work archiving, actor stop, seat retirement, worktree removal, branch deletion and remote deletion remain separate operations. An earlier preview cannot authorize deletion after the resource changes.

### Required console experiments

Test empty rosters, duplicate labels, two seats sharing a tmux session, different sockets, moved/renumbered panes and missing/replaced processes. Exercise alternate-screen tools, Unicode, long scrollback, multiline/bracketed paste, selection/copy, interactive approvals, interrupt keys and resize. Test app quit/reopen, runtime restart and host sleep/disconnection separately. Compare process identity before and after. Preserve existing terminal access as recovery until parity is earned. No pane renaming/reparenting is an undisclosed side effect.

A missing notification hook must display unsupported/unknown attention capability. Terminal activity, a running process, a provider turn ending, and accepted work must never collapse into one green status. Lost, duplicated or misrouted input is a release blocker in the acceptance fixtures; uncertainty after disconnection must be visible.

## 7. The sequencing disagreement, fairly stated

The runtime Principal's current recommendation keeps **native document review → browser authorization → one live effect** ahead of all terminal work. Its rationale is to prove a complete outcome loop and avoid drifting into a coding-agent terminal product. The proposed app-side parallel experiment changes that dependency and requires explicit reconciliation.

| Option | Strongest case | Principal risk |
| --- | --- | --- |
| A. Finish the existing proof, then add consoles | Protects focus and establishes governed end-to-end value first | Rod remains outside the app during daily coordination; the proof may not make the app useful often enough to create feedback |
| B. Bounded console experiment alongside the existing proof — recommended | Creates daily use sooner and tests a real technical uncertainty without waiting for fleet orchestration | Competes for implementation/review capacity; terminal access may become a permanent substitute for the intended outcome workflow |
| C. Complete resource inventory/identity integration before consoles | Produces stronger context and ownership before interactive access | Broad reconciliation could postpone usability and duplicate mechanisms unnecessarily |

Parallel progress is conditional on genuinely separable scope and available review capacity. This issue gives no delivery estimate because terminal component choice, existing-pane adoption and runtime transport effort have not been measured. The first implementation release should set a resource budget and a stop/review checkpoint. If the experiment consumes the capacity needed to close the current proof, select A rather than indefinitely calling competing work “parallel.”

No terminal library is selected, no Emdash code reuse is approved, and no full editor/browser/provider catalogue is proposed. The experiment ends with behavioral and Rod usability evidence, including a negative result if safe existing-pane interaction proves infeasible under the constraints.

## 8. Measuring dogfood and growing an ephemeral interface platform

Keep a runtime-owned departure record: organization/project/work item, job attempted, where Rod went, reason, time lost, recurrence and resulting backlog reference. Capture it with a quick manual action and daily reconciliation, not screen surveillance. Classify departures as missing app capability, intentional specialist diagnosis, or organizational model defect. Preserve raw counts and exclusions so the metric cannot improve by relabeling failures.

Start with a full working day, then the previously adopted three-day/80% routine-interaction promotion gate, then sustained use across development and media/education. The percentage is an intermediate threshold, not the definition of completion. Measure useful accepted work, manual relays, routine GitHub/terminal visits, unfiled briefs, unclaimed workspaces, reconnect failures, false attention and recovery effort. The end goal remains all routine organizational operations through ZEO.

The ephemeral-software direction means composing an appropriate interface around the current work and person. A code change needs a diff and test evidence; an educational deliverable needs a document/source preview; media needs a render/listen and publication decision. Stable navigation, identity, work status and approval meaning do not change when the composition changes. The runtime supplies admitted facts/actions; the app selects usable components. A generated layout cannot invent permissions or acceptance.

Rod judges perceptual quality and usefulness. Independent reviewers judge implementation evidence. Later Lucy/David testing checks whether people unfamiliar with the system understand what they are seeing and authorizing.

## 9. Questions for each external reviewer

Please review independently and return:

1. **Sequencing:** Choose A, B or C, or propose a concrete alternative. What measurable fact would change your recommendation?
2. **Minimum useful product:** Can R0 earn daily use, or does it need a particular R1/R2 capability from day one? Name the capability and why it cannot wait.
3. **Architecture and authority:** Which boundary is missing or misleading, especially for adopted terminals, credential identity, reconnects and stale actor bindings?
4. **Workspaces and filing:** Does the proposed transaction actually remove reliance on agent memory? Identify a failure it would still permit.
5. **Acceptance:** Which proposed test/metric is weak, gameable or insufficient? Give a stronger observable criterion.
6. **Product trajectory:** How do we prevent both an elaborate unusable governance interface and permanent dependence on embedded terminals? What should trigger the next composed surface?

For each material finding, use **blocker / required amendment / optional improvement**, name the affected section, state the failure scenario, and suggest a specific change or experiment. Separate conclusions supported by this issue from hypotheses that require source access or live testing. Please do not treat the author's source observations as an independent code audit or infer that any proposed capability is already implemented.

Feedback will be reconciled in a new revision with each finding's disposition recorded. There is no requirement that reviewers agree with the recommendation or with each other.

ECHO: msg_ba321937-23b7-4077-9f70-1ebd2f211545
