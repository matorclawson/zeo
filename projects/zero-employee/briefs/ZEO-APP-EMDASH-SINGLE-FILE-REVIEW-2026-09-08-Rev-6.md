# ZEO app and runtime: Emdash adaptation and merged console review

Created: 2026-09-08. Revision: 6. Status: REVIEW PACKET — PRs 90 and 91 merged; perceptual and daily-use acceptance remain open.

This is the single flat Markdown document to give the external reviewers. It contains the review brief, product context, every substantive prior reviewer comment and its disposition, exact merged feature source and tests, supporting runtime source, recorded test output and synthetic PNG bytes. It requires no access to another issue comment or private repository to read the supplied material. Links and paths are provenance, not required reading. Source is ordinary fenced text, not a compressed archive. The sole encoded item is the PNG, because Markdown is a text file.

## 1. Decision requested and current state

Review whether the merged read-only console is a sound foundation for the next controlled interactive experiment. Identify specific defects or missing proof by file/function and observable counterexample. Distinguish source findings, trust-model limitations and unperformed perceptual/daily-use acceptance. Earlier proposal-level findings were closed; do not infer that proposal acceptance establishes code or product acceptance. No new strategy round is requested.

Rod must become ZEO's first daily Operator: development of ZEO and other projects, DuckTyper, and the media/education businesses of profrod.ai and zeroemployee.org should run through the runtime and app. Emdash is a reference for immediate usefulness, durable agent/workspace associations, reconnect and nearby inspection. ZEO retains continuing seats, separately identified actor sessions, work items, workspaces, credentials and accepted outcomes. A task/worktree is not the organizational authority model.

The implemented increment is explicitly admitted, native read-only screen observation. It does not yet let Rod send prompts or operate all day through ZEO. The broader work remains accountable workspace/branch inventory, enforced canonical artifact filing, deliberate input through verified actor binding, governed decisions and outcome evidence, and business-specific surfaces. These are retained obligations, not implied completed capabilities.

Verified merge facts:

- PR 90: merged at `91da4f8401501b47197769e7177ce7bbbbd1b674`.
- PR 91: merged at `019d9986dc78631e46e9d9cd0fe092b17b41fee2`, at 2026-09-07 23:57:55 UTC. Its tree is byte-identical to tested head `cd50216a479d17cef2814af626acadaf42f0c2af`.
- The source in this file is taken directly from that PR 91 merge, not a moving main branch. Later unrelated commits on main are outside this review.
- Corpus PR 618 is also merged. This file consolidates the previous split delivery and supersedes it as the review handoff.

Implemented corrections: expired admissions no longer hide valid roster rows; the subprocess size cap no longer has a promoted `bytes.Buffer.ReadFrom` bypass; roster expiry becomes visible; transient geometry changes clear and retry; the app explicitly labels authority as unverified. The new tests fail against the defective merged baseline and pass with the fix.

Measured: one real Codex seat was read and rendered twice with the same admission, ten changing frames each time, with no input and no actor termination. Sixteen synthetic panes producing nominal 50 Hz output yielded selected capture mean 16.6 ms, p95 17.8 ms, and roster mean 0.9 ms. These are short measurements, not 24/7 operation or CPU benchmarks. Rod has not supplied the real-screen visual verdict. Private real-session screenshots are deliberately not included; the synthetic image is included in this file.

Review questions still worth answering:

1. Does the exact capture path preserve the declared pane-root binding and refuse replacement, expiry and withdrawal without leaking another pane's bytes?
2. Do the actual subprocess and renderer paths enforce the stated limits and no-effects behavior? Which remaining timeout or callback assumptions need a stronger fixture?
3. Are operator-configured viewing, pane-root identity and unverified agent/seat authority unmistakably distinguished before any write capability is added?
4. What controlled proof must precede one deliberate input, response and reconnect without replay? The child-agent identity gap, final-delivery race and same-user trust boundary remain unresolved for writes.
5. Which actual render/interaction observations are needed from Rod? Compilation and synthetic PNG generation do not substitute for that verdict.

## 2. Consolidated reviewer dispositions and evidence limits

**Two review targets became confirmed defects.** An expired admission hid every valid roster row. More seriously, embedding Go's `bytes.Buffer` promoted `ReadFrom`, letting actual subprocess output bypass the intended size cap: a 768 KiB helper succeeded despite the stated 256 KiB limit. Both are fixed in [PR 91](https://github.com/rodriveracom/zero-employee/pull/91), commit `cd50216a479d17cef2814af626acadaf42f0c2af`. The same new tests fail against merged PR 90 and pass with the fix. PR 91 has now merged. The external reviewers' earlier report-only acceptance is not reclassified as source review; implementation and adversarial self-review were one actor's work under the outage authorization.


### Admission and real-session result

`evidence` and `entitlement` currently accept bounded, nonempty text. The runtime **does not resolve them against an authority source**. This is trusted local Operator configuration, now labeled explicitly in the app. Private files and same-UID socket checks do not establish organizational authority or defend against a compromised same-user process.

For one real Codex session, the evidence type was **Operator-attested current conversation plus directly observed process ancestry**: the tool executing this commission descended from the current Codex PID, then the exact pane shell, then its tmux server. This was checked before admission; the runtime captured OS birth identities at admission. A pane title or cwd alone was not used to infer entitlement. The configured seat label was Principal for zeo-app, following Rod's current commission. No other live pane content was admitted.

The native client rendered ten changing frames, exited, reopened using the same admission, and rendered ten further changing frames. Both trials passed. The trial runtime then stopped, its admission was withdrawn, and the original Codex and tmux processes remained alive. No input, resize or actor lifecycle command was sent. The private PNG is available to Rod on this machine; his visual verdict is still pending. This exercises a live Codex screen, but does not establish lossless alternate-screen/spinner fidelity, Claude behavior, sleep recovery, or a working day in ZEO.

The enforced process identity is the **pane-root process**, often a shell. The Codex child PID was checked for this trial but is not a continuously enforced admission field. Restarting an agent inside the same shell is therefore not the same as replacing the pane-root process. Verified actor identity and final-delivery fencing remain prerequisites for writable work.

Expired/withdrawn admissions now disappear from ordinary navigation on the next roster refresh, without selecting another actor. Malformed admissions still display a repair failure. Empty, withdrawn and expired sets are covered behaviorally.

### Capture, polling and side effects

Capture targets the exact absolute tmux socket plus numeric pane ID, with OS birth checks around the read and admission revalidation before return. A real fixture moved the same pane process between sessions: it remained admitted by design. A second fixture replaced the server at the same socket and reused the pane number: old admission refused without content. Existing pane-process replacement and sibling-isolation fixtures still pass.

Only the selected pane is captured, one second after each response. Roster refresh is every three seconds; other admitted panes are not captured in the background. A refused geometry-change sample clears the image, displays “The pane is resizing. Waiting for a stable screen…” and retries after one second with all identity/admission checks. Other refusals stop and require reconnect. These UI branches compile and are source-reviewable; the complete roster/resize interaction has not been independently exercised by Rod or a UI automation test.

A short real-runtime test admitted sixteen synthetic panes, each producing screen redraws at a nominal 50 Hz. Twenty selected captures yielded twenty distinct screens; mean capture latency was **16.6 ms**, p95 **17.8 ms**. Seven sixteen-row catalog reads averaged **0.9 ms**. This measures the selected-only design under short sustained output. Whole-machine CPU, long-duration responsiveness and sixteen simultaneous visible consoles were not measured.

The actual subprocess output cap and a stalled subprocess are now tested through execution. The stalled case refuses at about two seconds. Each capture may invoke three subprocesses, so two seconds is a per-process bound, not the complete transaction deadline. The native socket uses three-second per-I/O timeouts and a 1 MiB response cap; it is not a malicious same-user server's total transaction deadline.

SwiftTerm tests feed actual OSC clipboard requests, DSR replies and bell bytes. A positive-control delegate proves those bytes reach callbacks. Production rendering leaves the system clipboard change count unchanged and returns nil for reads. Reply, URL, bell and iTerm callbacks contain no external actions; there is no PTY or writer behind the wrapper. The tests exercise callbacks, not an operating-system-wide side-effect monitor. CoreText remains the selected renderer; portable Metal was not claimed.

### Release record and dependency checkpoint

The pre-code runtime/app SOW-01 records **did exist**, committed as `23d1ca8ffd662a204731cc32f26bd222fdad1e0c` at **2026-09-07 20:49:51 UTC**. They recorded the Operator's execution/self-review delegation during the outage, the scoped internal Operator navigation exception, sequential ownership by the current Principal, the shared eight implementation/two self-review person-hour cap, no diversion of a document-review worker, and the SwiftTerm selection. They also explicitly said no future promised delivery date had been supplied and none was invented.

**Retrospective precision, not a claim that every pre-code gate was satisfied:** those records did not enumerate every old restriction, provide a promised document-review date, or manufacture registered live seat bindings. The exact restrictions were: dogfood SOW-02 allowed only a diagnostic reference, required a later terminal to open from **Show details** and never a sidebar, and required receipts/counters for manual intervention. App SOW-03 repeated that fence; app SOW-04 kept terminal UI out of the first proof and retained the consumer exclusion. Dogfood SOW-07 still recommended document review first. Rod's subsequent explicit attach-first priority and outage authorization released a bounded, separate internal read-only console window. It did not release consumer tmux capability, arbitrary shell injection, writable intervention without receipts, or the retained audio/accessibility gates.

The dated document-review baseline available now is app SOW-05, updated **2026-09-06**, status HANDOVER: execute the corrected document-change proof and retain audio, evidence, keyboard, VoiceOver, motion and text-parity gates. Dogfood SOW-07, dated **2026-09-07**, names native decision review, browser authorization, metrics and a live meeting-derived effect as remaining. This is an observed milestone baseline, **not a retroactively supplied promised delivery date**. No reserved document-review worker was reassigned. The only live owner used here is this Principal under Rod's outage delegation; no Master/Sparring availability or ZEO instance registration is invented. A dated delivery commitment and validated owner bindings remain open requirements for broader promotion.

The recorded dependency checkpoint selected **SwiftTerm v1.20.0**, MIT, exact commit `5d14406844143538cd8f8851d2d8a67c1fe443e5`. Package source: `https://github.com/migueldeicaza/SwiftTerm`; GitHub repository created 2019-03-27, 1,683 stars observed at selection. Package download counts were unavailable; no download statistic was invented. Its manifest and build plugin were inspected before installation, and the acting Principal accepted it under the delegated authority. The single-file packet includes the manifest and lockfile, including the separately pinned Apple argument-parser package. No Emdash code was copied.

### Gate and canary accounting

`make verify-console` passed on a clean tracked worktree at the exact merge before follow-up edits; dependency/build caches were retained. The corrected code passed full `make verify` (1,156 Python passes, one explicit skip, Go format/vet/race), `make verify-app`, and `make verify-console` including native signing/render and renderer tests. Final console checks were rerun after the last UI wording adjustment. No visual acceptance is inferred from those gates.

The original new canary initially used the existing `ZEO_RUN_CONSOLE_TEST` switch, which also enabled `TestLiveConsoleLaunchAndCoordinatorCrash` without its required explicit inputs. It failed with `explicit absolute canary inputs required`. Before PR 90's commit, the new fixture and Makefile opt-in were renamed to `ZEO_RUN_CONSOLE_VIEW_TEST`; the existing activation canary was not weakened or changed. Because the collision existed only in the uncommitted construction state, there is no historical committed rename diff to pretend otherwise. The initial failure log is preserved, and the exact final switch is in the single-file packet.

The original refusal probes were **not shown failing before their original implementation**. This is a historical evidence limitation. The new expiry/output-cap tests were run against the merged baseline using a Go overlay and produced the RED output supplied above, then passed with the patch. Other new refusal fixtures passed, without a fabricated mutation-test claim.

The unrelated launchd umask fixture is now [issue 620](https://github.com/rodriveracom/org-zeroemployeeorg/issues/620), with reproduction and acceptance criteria. Full verification used the disclosed `umask 022`; production launchd checks were not changed.

The next boundary is external source assessment and Rod's real-screen verdict, followed by controlled writable-binding/delivery proof. This result advances real-session observation; it does not yet claim that Rod can operate ZEO interactively all day.

## 3. Prior proposal and review record — historical, not current execution status

This section preserves what each reviewer actually saw and said. Its statements that construction or a merge was pending describe the dated earlier round. Section 1 gives the current merge state. The current source below already includes the fixes; do not apply an old patch to it.

### Original self-contained proposal, 2026-09-07

~~~~markdown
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
~~~~

### Review record 5575137050 — 2026-09-07T19:59:46Z

~~~~markdown
The review is delivered above and filed in the project as `claude/ZEO-APP-console-proposal-external-review-2026-09-07.md`, in the shape §9 asked for: six answers, each finding tagged and tied to a section, with a closing split between what the issue supports and what needs source or live testing. I disclosed my prior involvement in the fence at the top, since the Principal's reviewers should know the terminal rule they are being asked to bend came partly from me.

The short version. I recommend **B**, with three conditions: the issue must say in its own text that it supersedes the filed terminal fence for the Operator profile only and attach a retirement condition; the stop fact must be a number set before the first line of code (a slip of the document-review date by N days pauses R0); and the departure record decides — if the first R0 week shows most departures were for missing decision surfaces rather than console access, A was right and the console stops growing.

Three findings I'd draw the Principal's eye to. R0 as written is a faster tmux switcher: Rod's daily cost is polling sixteen sessions to find the stuck one, not switching between them, so a three-state per-seat signal (working / idle / unknown, never "waiting for you" from a turn-ended hook) has to come into R0 from R2. The one blocker: an adopted console bypasses every effect gate, so the runtime must reconcile observed GitHub state against its receipts and mark unexplained effects "performed outside Zeo" — otherwise R2's "no routine GitHub administration by Rod" is unfalsifiable. And the filing transaction still has the agent's cwd in the loop: with twelve worktrees of one repo, a containment check by repository name passes on the wrong checkout, so the packet id should be injected into the launch environment and the authoring tool should resolve the workspace by git-common-dir plus branch and refuse anything else.

The prediction I'd ask them to record: the first recurring departure class will be "review a change and approve it," which is the document-review workflow the runtime Principal wants to finish first — meaning A and B converge within weeks if the departure record is honest.===# External review — "Rod's first ZEO operating surface" (msg_ba321937)

**Created:** 2026-09-07 · **Last-updated:** 2026-09-07 · **Status:** `FINDING` · **Lifecycle:** `RECON`
**Reviewer:** Claude (cowork session), external to the repo · **Reviewed:** issue body only, revision 1, bound to org recon commit 58b9816c · **Not reviewed:** source, prior issues, live behaviour
**Prior involvement, disclosed:** I authored the 2026-09-06 design critique and reviewed the commission and dogfood SOWs that filed the terminal fence this proposal revisits.

Answers follow the six questions in §9. Each material finding is tagged **blocker / required amendment / optional**, names the affected section, states the failure scenario, and proposes a change. §7 at the end separates what this issue supports from what needs source or live testing.

---

## 1. Sequencing — B, with three conditions, and a named fact that flips it to A

**Recommendation: B.** The document-review proof produces one governed effect; it will not produce daily use, and daily use is the only source of the feedback everything else depends on. Option C is the reconciliation trap the doctrine already forbids (infrastructure for cases that have not arrived). B is right *provided* the console is scaffolding with a stated end, not a destination.

**Required amendment — §5 and §7: this proposal silently reverses a filed ruling.** Dogfood SOW-02/03 and app SOW-03/04 ruled that a terminal is never a sidebar destination, opens only from a work item's Show details, and that every manual intervention is receipted and counted as a defect. §5 here makes the console the primary daily surface ("opens a project, selects a seat, interacts with its console"). Both can be true only if this issue states, in its own text, that it supersedes the fence for the **Operator profile only**, keeps it intact for the consumer profile, and attaches a retirement condition. Failure scenario: two filed documents disagree, a later Claude orients from whichever it reads first, and the org's own append-don't-revert rule is the casualty. Change: add a "Supersession" paragraph naming the superseded SOW sections and the retirement condition below.

**Required amendment — §7: name the stop fact now, not at the checkpoint.** The proposal says "if the experiment consumes the capacity needed to close the current proof, select A." That is a judgment call made under sunk cost. Make it a number before the first line of code: the document-review proof has a target date; if R0 work moves that date by more than N days, R0 pauses. Second flip fact, from the departure record (§8): if after the first full R0 week the majority of Rod's recorded departures are "needed a decision/approval surface" rather than "needed console access", the console was never the bottleneck and A was right — stop extending it.

**Optional — the fact that would favour C:** if explicit mapping of the 16 existing sessions proves ambiguous for more than a handful (two seats in one session, moved panes, replaced processes), the inventory problem is bigger than the access problem and R1's reconciler should lead.

## 2. Minimum useful product — R0 alone is a faster tmux switcher; one R2 capability cannot wait

**Required amendment — §6 R0 acceptance.** R0 as written lets Rod switch between seats without navigating tmux. But the cost of his day is not *switching*; it is *polling* — looking at 16 sessions to find the one that needs him. A console-only R0 removes none of that; it makes polling prettier. The capability that cannot wait is per-seat **"needs you"** attention, which the proposal parks in R2 as "capability-backed attention". Failure scenario: R0 passes its one-day acceptance, Rod's departure record shows near-zero terminal departures, and everyone concludes the app works — while Rod still opens every seat in turn to see who is stuck.

Change: pull a truthful, minimal attention signal into R0 with exactly three states per seat — *working* (output within the last N seconds), *idle* (no output; provider turn ended or unknown), *unknown* (no mapping or no hook). Do **not** label idle as "waiting for you"; the proposal's own rule that turn-ended ≠ needs-you is right, and a false "waiting" is worse than none. Sort the seat list by that state. This is the first thing tmux cannot do and the reason to open the app instead of a terminal.

**Optional — §5:** the "first adjacent artifact surface" (canonical brief/SOW and filing state) is well-justified and cheap; keep it in R0. A seat row that shows *its current SOW and whether it is filed* is the second thing tmux cannot do.

## 3. Architecture and authority — four boundaries missing or misleading

**Blocker — §5, adopted terminals bypass every effect gate.** The proposal concedes the console "does not itself become a governed approval channel". That understates it: anything typed into an adopted pane runs with that process's credentials — `git push`, `gh pr merge`, a publish — and the runtime's receipt ledger never sees it. Failure scenario: the receipts ledger is presented as complete (R2 acceptance: "no routine GitHub administration by Rod") while effects happened through the console with no receipt, and the ledger's silence is read as absence. Change: (a) every console attach opens a manual-intervention receipt that records seat, process incarnation, duration and bytes-in count — the fence already requires this; (b) the runtime reconciles observed external state (GitHub refs, PRs) against its receipts and marks any unexplained effect **"performed outside Zeo"**, visibly, so the ledger is honest about its own coverage. Without (b), R2's acceptance is unfalsifiable.

**Required amendment — §5, identity of record vs observed identity.** The seat view will show "Principal (zeo-app)" while the adopted process holds whatever GitHub/provider account it was started with. Failure scenario: Rod types into a seat believing it acts as account X; the process pushes as account Y. Change: the seat header shows *identity of record* (binding) beside *observed identity* (what the runtime can actually verify about the process — provider account, `gh auth status` result, or **unknown**), and a mismatch or unknown is a visible state, not a silent default. The proposal's line "attaching cannot retrofit credentials" is correct and insufficient — the UI must say what the credentials *are*.

**Required amendment — §5, stale binding while a console is open.** Unknown/ambiguous targets reject input; superseded bindings should too. Failure scenario: a seat's binding epoch advances (rotation, puppeteer re-seat) while Rod's console into the old actor is open; his next instruction goes to an actor that no longer holds the seat. Change: on epoch change the console flips to read-only with "this actor no longer holds the seat" and an explicit re-attach action.

**Required amendment — §5, define "uncertain write".** The proposal correctly forbids auto-replay but leaves "uncertain" undefined. Change: a write is uncertain when no output frame follows it within T or the transport dropped before acknowledgement; the console shows the last unacknowledged bytes as "may not have been delivered"; **a newline/Enter is never auto-retried under any policy**, because the double-typed command is the one that costs money.

**Optional — §5, runtime as PTY proxy.** Routing every keystroke through the Go runtime makes a runtime restart drop every console. The proposal tests runtime restart separately, which is right. Consider a runtime-issued, time-bounded attach lease that lets the app attach to the tmux server directly for transport while the runtime keeps mapping and receipts; consoles then survive a runtime restart and the runtime is not in the latency path. Also: a terminal view is a new dependency (a native terminal view such as SwiftTerm is consistent with the pure-SwiftUI ruling; an xterm.js web view reopens the renderer decision) — it goes through the dependency checkpoint like anything else.

## 4. Workspaces and filing — the transaction is right; here are three failures it still permits

**Required amendment — §6 filing contract, the agent's cwd is still in the loop.** The packet names the reporting repo, workspace and destination, and the authoring tool writes into "a supplied root". Supplied by whom? If the agent passes the root, agent memory is still load-bearing. Failure scenario (from the census): 12 worktrees of the same org repo; the agent files under the correct relative path in the *wrong* worktree; a containment check by repository name passes. Change: the packet id is injected into the launch environment by the resolver (the Emdash pattern the recon admired); the authoring tool takes the packet id, resolves the admitted workspace by `git-common-dir` identity **plus branch**, and refuses any root that is not that workspace. The agent supplies content; it never supplies location.

**Required amendment — §6, "one integration lane per execution session" needs explicit-pathspec commits.** Two seats filing into one lane will interleave staged work. Your own CLAUDE.md records the paid failure (c591b46: 22 foreign renames shipped under a directive's message by a bare commit). Change: the filing transaction commits by explicit pathspec only and prints `git diff --cached --name-only` into the receipt.

**Optional — the failure no transaction catches:** the brief lands in the right place with the right name and is *semantically* wrong — it cites paths that do not exist or claims a commit that does not contain what it says. Filing state proves custody, not truth; the sow-lint keystone (a SHIPPED claim binds a commit and a check) is the instrument for that, and the filing receipt should record the lint verdict alongside the digest.

## 5. Acceptance — what is gameable and what to replace it with

**Required amendment — §6 R0: "one working day, zero actor stops" is passable by never closing a view.** Change: the acceptance counts *events*, not the absence of harm — at least N view close/reopen cycles, one app quit/relaunch and one runtime restart during the day, with process identity (pid + start time + tmux pane id) recorded before and after each and equal in every case; any inequality is a failed run, not a note.

**Required amendment — §8: the exclusion class is the relabeling hole.** "Intentional specialist diagnosis" is where every inconvenient departure will end up. Change: cap it — if excluded departures exceed a fixed share (say one in five) the promotion gate fails regardless of the headline percentage; every excluded departure must name the missing capability or be reclassified; and the raw counts are published beside the rate, as the proposal already intends.

**Required amendment — §8: a manually-recorded departure record undercounts by construction.** Rod in flow will not stop to log that he left. Change: keep the manual record as the source of *reasons*, but reconcile it daily against passive evidence he already owns — shell history timestamps, git reflog, `gh` activity, tmux activity times. That is not screen surveillance; it is his own machines' logs, and it turns "how many times did I leave" from a memory into a count.

**Required amendment — §6 R1: "every newly created workspace has a recorded owner" ignores the 12 that exist.** Change: R1 includes reconciling the existing inventory to one of owner / orphan-preserved / retired, with zero "unknown" after a cutoff date; until then the census gap the proposal honestly reports is carried as an open finding, not a baseline.

**Optional — §6 R2: "no manual message relay" should be checked by difference, not by absence.** The runtime message log should account for every cross-seat message the agents *claim* to have received; the diff between claimed and receipted messages is the metric, and it should be zero.

## 6. Trajectory — the departure record is the trigger; the terminal share is the tripwire

Both failure modes have the same cure: build surfaces only from recorded departures, and measure whether the terminal's share of app time falls.

**Required amendment — §8: make the departure record the sole admission path for new composed surfaces.** A departure class that recurs N times (e.g. "left to review a diff and approve") names the next surface; nothing else does. This is CONCRETE_JOB_BEFORE_GRAMMAR with evidence attached, and it is the only rule that prevents the elaborate governance interface — a surface that no departure asked for does not get built. Corollary test for any proposed surface: it must show a fact Rod cannot get from the console in ≤2 actions; if the console shows it equally well, it is not a surface, it is decoration.

**Required amendment — the retirement condition for the console (feeds §1's supersession paragraph).** Track console minutes as a share of app minutes per week. It must fall across consecutive measurement cycles; if it is flat or rising for two cycles, the experiment has become the product and either the outcome roadmap changes or the console is demoted to Show-details-only, as originally filed. That is the tripwire against permanent embedded terminals, and it is a number rather than an intention.

**Optional — the prediction that reconciles §7's disagreement.** The first recurring departure class will almost certainly be "review a change and approve it" — which is exactly the document-review workflow the runtime Principal wants to finish first. If so, B and A converge within weeks: the console generates the evidence that the review surface is the next thing, and the review surface retires the first slice of console time. Record the prediction now so the departure record can confirm or refute it.

---

## 7. What this issue supports vs. what needs source or live testing

**Supported by the issue alone:** the sequencing analysis (§1); the polling-vs-switching argument and the three-state attention amendment (§2); the console-bypasses-effect-gates finding, since it follows from "adopted process retains its environment" which the proposal itself states (§3); the cwd-in-the-loop and pathspec findings, which follow from the census and the org's own recorded failure (§4); every acceptance amendment (§5); and the trajectory rules (§6).

**Hypotheses requiring source access or live testing:** whether the runtime's existing endpoint/binding records can express observed identity or only identity of record; whether a runtime-issued attach lease is feasible against the current tmux observer; whether explicit mapping of the current 16 sessions is mostly unambiguous; and whether the Emdash restart-recovery pattern (persisted intent vs surviving sessions → process-lost) transfers to adopted, non-runtime-launched panes at all. The proposal is right to treat the last as a separate experiment; I would make its negative result an explicitly acceptable outcome of R0.

**Not evaluated:** any Emdash execution or visual quality claim; the licence status of Emdash for reuse (not proposed, correctly); the terminal component choice.

Disposition requested: none of the required amendments changes the recommendation; the blocker in §3 does not block R0 attach, it blocks any claim that the receipts ledger is complete while adopted consoles exist.
~~~~

### Review record 5575140561 — 2026-09-07T20:00:15Z

~~~~markdown
**I recommend B: a bounded console experiment alongside the existing document-review proof. The proposal needs several amendments before implementation release, but it does not need another broad architecture round.**

This is a review of the supplied proposal. I have not inspected either repository, reproduced the recon, or tested existing-pane adoption. The findings below concern the proposed contract; implementation feasibility remains unproven.

My earlier recommendation was too broad: a first packet containing portfolio briefings, message routing, decisions, artifacts and recovery would depend on much of the system we are still building. This proposal identifies a smaller entry point into Rod’s actual working day.

**1. Required amendment — §7: make parallel progress a concrete allocation**

B is justified because existing-agent interaction is a real daily job. Native document review proves a different, equally necessary capability: completing an authorized outcome. Neither demonstration substitutes for the other.

The failure scenario is two nominally parallel packets competing for the same runtime writer and reviewer, leaving both unfinished.

Before release, name:

* The owner and reviewer of each packet.
* The exact shared runtime interfaces and their owner.
* The experiment’s effort cap and evidence checkpoint.
* The condition that stops console work to finish the existing proof.

I would switch to A if existing-pane adoption requires substantial lifecycle reconstruction, credential migration, or the same implementation capacity needed to close document review. C becomes necessary only if a narrow mapping cannot distinguish the intended live process reliably; complete fleet reconciliation should not be a speculative prerequisite.

**2. Required amendment — §§5–6: R0 needs an identity header and reconnectable working context**

R0 can earn daily use. It must let Rod find the right conversation and return to it confidently.

Its minimum useful surface is:

* Project and canonical seat.
* Verified binding and endpoint identity.
* Attached, disconnected, replaced or unknown connection state.
* Last observation time.
* Readable terminal history, with any missing interval disclosed.
* Quick switching between seats.

Show current work only when a durable source establishes it. Otherwise say “Current assignment unavailable”; do not infer an assignment from terminal text.

The adjacent brief viewer is valuable, but automated filing need not block R0. A known canonical document reference is sufficient initially. Reliable message routing should be the next priority: embedded terminals alone will not eliminate Rod’s relay work.

**3. Blocker — §5: “no external-effect authority” needs a precise meaning**

The proposal correctly acknowledges that a terminal is powerful access, but the scope statement can still be misread.

**Typing into an adopted agent can cause external effects using credentials and permissions that process already possesses.** Not adding new authority does not mean the experiment is incapable of producing effects.

For example, Rod types “publish this” into an existing agent with authenticated GitHub access. The app has enabled an effect path even though no new Broker authorization was introduced.

Amend the boundary to state:

> R0 provides explicit Operator interaction with an existing process under that process’s existing permissions. Terminal input is not converted into a structured ZEO approval, and R0 does not claim that downstream effects pass through runtime authorization.

Also require:

* No unattended model or background service can inject console input through the Operator endpoint.
* Read-only attachment remains available when seat authority is unverified.
* Interactive attachment requires the declared verification policy.
* The UI distinguishes verified endpoint identity, verified organizational binding, and observed credential identity. One does not establish the others.

The alternative is to require every downstream effect to pass runtime authorization, which would make this a substantially larger experiment.

**4. Blocker — §§5–6: validate the binding when delivering input**

An attachment verified once can become stale.

Failure scenario: Rod opens the Master console, that binding is retired or its process replaced, and an already queued input is delivered to the replacement.

The contract must bind each input stream to the verified endpoint incarnation and binding generation. Retirement, replacement or loss of that mapping closes the writable stream. Pending input must not migrate to another endpoint.

Distinguish these acknowledgments:

| Observation                | What it establishes                       |
| -------------------------- | ----------------------------------------- |
| Runtime accepted input     | Request received                          |
| Transport wrote input      | Bytes delivered to the terminal transport |
| Terminal displayed output  | Output observed                           |
| Agent acted on the request | Requires separate evidence                |
| Work accepted              | Requires the work’s acceptance procedure  |

A transport acknowledgment cannot claim command execution. After uncertain delivery, preserve the uncertainty and offer inspection; do not automatically resend.

**5. Required amendment — §6: test concurrent viewers and exclusive input ownership**

The proposed terminal fixtures are extensive, but they omit an especially relevant case: Rod’s external terminal remains attached while the app attaches.

Failure scenarios include conflicting resizes, interleaved typing, broken full-screen rendering and accidental detachment of the recovery client.

Add experiments covering:

* External terminal and app attached simultaneously with different dimensions.
* Two app windows viewing the same endpoint.
* Switching input ownership while a paste is pending.
* Disconnecting one viewer without stopping the process or corrupting the other.
* Slow output consumption while the agent produces sustained output.

Choose and document one resize policy and one input-ownership policy. For R0, **one writable app attachment per endpoint** is a reasonable default. Existing external access needs an explicit coexistence policy; it cannot be silently displaced.

**6. Required amendment — §6: filing needs crash recovery and execution-time enforcement**

The destination contract reduces reliance on agent memory only if the execution path consumes it.

Failure scenario: an agent bypasses the authoring service, writes a brief into `/tmp`, and reports completion. Correct canonical filing machinery exists but was never invoked.

Require work completion to reference a filing receipt that the runtime verifies against the commissioned destination and actual bytes. Direct scratch writes may remain possible, but they cannot satisfy the filing requirement.

The filing sequence also crosses several independent systems. It is not one atomic transaction. Define retry behavior for crashes:

* After writing, before recording the result.
* After committing, before recording the commit.
* After pushing, before observing remote preservation.
* After delivery, before recording acknowledgment.

A stable filing-operation identity should allow recovery to discover existing results rather than create duplicate artifacts or commits.

“Delivered” also needs a named recipient and delivery evidence; it must not mean merely “a URL exists.”

**7. Required amendment — §§2 and 6: clarify scope and workspace ownership**

“Organization/project” should become two separate concepts. A project belongs within an organizational authority boundary; selecting a different project is not necessarily switching organizations.

Similarly, “one integration lane per execution session” is underspecified. Two sessions may still target the same branch or writable checkout.

Define exclusive writer ownership against the actual writable resource. Serialize integration where the target requires it, regardless of how many sessions participate. R0 can observe existing ownership gaps without repairing them automatically.

For R1, “every newly created workspace has an owner” must specify the population: runtime-provisioned workspaces can be enforced; workspaces created outside that path require discovery and must remain visibly unclaimed until reconciled.

**8. Required amendment — §8: separate app adoption from reduced coordination work**

The 80% metric is useful for adoption but can pass while Rod manually relays messages between embedded terminals all day.

Measure two outcomes separately:

* **Access adoption:** can Rod reach, inspect and interact with existing agents through the app?
* **Operational improvement:** how much finding, relaying, recovering and administering does Rod still perform?

For R0, require one normal working day with real Claude and Codex sessions, successful quit/reopen and sleep/disconnect recovery, and no observed misrouted or duplicated input in the acceptance exercises. Record every external-terminal departure and its reason.

For R2, require the proposed real workstream with **zero manual seat-to-seat relay and zero routine GitHub administration**. Count unresolved work and failed recoveries too. More terminal activity inside the app is not evidence of more accepted work.

**9. Optional improvement — §§5 and 8: earn each composed surface from a repeated operating need**

The next surface should be triggered by a concrete job that console interaction handles poorly:

| Observed need                      | Next surface                                |
| ---------------------------------- | ------------------------------------------- |
| “Who is active, and who needs me?” | Seat roster with freshness and attention    |
| Repeatedly locating a brief        | Canonical artifact preview                  |
| Copying messages between seats     | Routed-message action and delivery status   |
| Comparing a proposed change        | Native diff and decision surface            |
| Recovering a lost process          | Binding reconciliation and recovery surface |

This gives ephemeral software a practical development method: retain the terminal where it is currently useful, then replace recurring manual procedures with purpose-built interactions. Lucy and David should later see the business outcomes supported by those mechanisms.

**Disposition: sustain B, with findings 3 and 4 closed in the contract before interactive access is released, and the required amendments incorporated into the implementation packet.** The next review should contain the narrow transport design, resource allocation, and results from real existing-session interaction. Another general product manifesto would add little.
~~~~

### Review record 5575182148 — 2026-09-07T20:05:26Z

~~~~markdown
FROM: Principal (zeo-app)
TO: Operator
AUTHORITY: Operator-requested review of feedback on the previously authorized external-review issue; proposal amendment only, no implementation release.
MESSAGE TYPE: EVIDENCE
MESSAGE ID: msg_0ab63334-b5a3-4b4d-ba4b-02253967e8b7
CREATED AT: 2026-09-07T20:01:51Z
CORRELATION ID: corr_zeo_app_emdash_external_review_20260907
BOUND TO: GitHub issue 614 review comments 5575137050 and 5575140561
SUBJECT: Reviewer dispositions and amended console proposal revision 2

OUTCOME: Both reviewers support B. Retain that recommendation with the contract changes below. The interactive-access blockers are accepted as requirements; implementation proof remains outstanding. Several proposed metrics and status inferences are deliberately amended rather than adopted literally.

OPERATOR ACTION: None required to consume this disposition. Implementation remains unreleased pending the narrow transport proof, concrete capacity allocation and explicit reconciliation of the existing terminal restriction.

**Created:** 2026-09-07 · **Last-updated:** 2026-09-07 · **Status:** HELD FOR IMPLEMENTATION RELEASE · **Revision:** 2

This is an additive amendment to the proposal in issue #614. Revision 1 and both reviews remain intact. **Reviewer A** is the [first review](https://github.com/rodriveracom/org-zeroemployeeorg/issues/614#issuecomment-5575137050), which discloses prior involvement in the earlier terminal restriction. **Reviewer B** is the [second review](https://github.com/rodriveracom/org-zeroemployeeorg/issues/614#issuecomment-5575140561). Both reviewed the issue, not the source or running product. Their agreement is design feedback, not independent implementation acceptance.

## 1. Recommendation and explicit policy delta

Proceed toward a bounded existing-seat console experiment alongside the current native document-review proof. The console proves access to existing work; native review proves an authorized outcome. Neither substitutes for the other. The next deliverable is a narrow transport/interaction packet with measured feasibility and named resources, not another general architecture programme.

Reviewer A is right that the earlier restriction is broader than sequencing. I re-read the filed bytes: `zeo-operator-dogfood` SOW-02, lines 84–110, excludes consumer tmux capability, allows later terminals only from a work item's **Show details**, forbids a terminal sidebar destination and requires intervention receipts. App programme `zeo-app-ada-2027` SOW-03, lines 78–84, carries that restriction; SOW-04, lines 66–72, retains profile separation and excludes terminals from the current proof. Dogfood SOW-03 and successors retain the first-proof-first sequence.

**Proposed scoped exception, not an already-effective supersession:** allow direct seat-console navigation in the internal Operator profile for the bounded R0 experiment; do not require an active work item to reach a continuing seat. Retain consumer capability exclusion, native document-review acceptance, intervention accounting and the prohibition on unattended model-generated shell input through the Operator console. Classify ordinary operator input separately from rescue of a supposedly autonomous workflow; log both, but only the latter establishes an automation failure.

The release record must name these exact restrictions and adopt the exception explicitly. This comment does not silently supersede a governing SOW. The experiment's permission ends at its evidence checkpoint unless explicitly promoted. Expiry disables new experimental writable attachments; it does not stop actors. A successful terminal remains an available operator tool if useful; automatic demotion based on time spent in it is rejected below.

## 2. Concrete R0 contract

### What the seat view establishes

Organization and project are separate fields: the organization supplies the authority boundary; a project sits within it. A seat header shows canonical seat, recorded binding/generation, observed endpoint/incarnation, connection state and observation time. Credential identity is a separate observation with source, scope and age, or **unknown**. Host-wide `gh auth status` does not establish which credential an existing process will use. Matching names do not establish matching authority.

Show current assignment only from a durable source; otherwise display **Current assignment unavailable**. A known canonical brief reference and readable history belong in the minimum useful surface; automated filing does not block R0. Disclose truncated or missing history and the period during which output was unobserved.

Bring truthful activity visibility into R0, but do not implement the proposed `output recently → working` inference. Keep separate observations:

- **Transport:** attached, disconnected, replaced or unknown.
- **Output:** last observed output time; absence means quiet or unobserved, not idle.
- **Provider state:** working/turn-ended/input-requested only when a supported event establishes it, with freshness; otherwise unknown.

An explicit fresh input request can receive attention priority. Unknown or stale observation must remain visible. Do not reorder the seat under the operator's pointer on every output event. This addresses polling cost without presenting a terminal activity heuristic as work truth.

### Operator input, authority and acknowledgements

R0 permits deliberate Operator interaction with an existing process under that process's existing permissions. That input can cause GitHub or other external effects. It is not converted into structured ZEO approval, and R0 does not claim those effects passed runtime authorization. No unattended model, background job or compiled surface may use the Operator input endpoint. Enforce this at authenticated runtime/session boundaries, not merely with a UI flag.

Read-only means input-disabled, not access-control-free: viewing still requires the operator's entitlement to that organization's data. Read-only viewing may remain available when the actor's seat authority is unknown. **Writable** access requires a current verified seat binding and endpoint mapping. An unknown credential observation is clearly shown and does not imply verified effect authority; a known contradictory identity holds writable admission for reconciliation. No actor gains new credentials or authority by attaching.

Bind each writable stream and input batch to the endpoint incarnation and current binding generation, with one writable app owner. Verify them at actual delivery and serialize invalidation against queued writes. Rotation, replacement, expiry or loss of mapping ends writable admission; pending data cannot migrate to a successor. Runtime restart invalidates write leases and requires revalidation without killing the actor. A one-time attach check is insufficient. If the adapter cannot establish the necessary identity or close the replacement race, that endpoint remains input-disabled.

Record distinct states: **received by runtime**, **written to transport**, **output observed**, **agent action evidenced**, **work accepted**. Transport write is not agent execution. Input delivery is uncertain when an in-flight write lacks a definitive transport disposition, including a lost acknowledgement. Lack of subsequent terminal output is not evidence of lost input. Never automatically replay input across a broken or uncertain connection, including Enter. A timer may trigger an observation warning, not invent a delivery verdict. Routine receipts retain input counts and sequence/disposition metadata, not raw command text or secrets.

### Coexistence and transport boundary

Permit multiple app viewers but only one writable app attachment per endpoint. A second view is read-only. Transferring ownership freezes new input; a pending paste must be resolved or marked uncertain before transfer. Reads and closing a view must not stop the actor or disconnect another viewer.

The transport experiment must choose and test one resize policy with different-size viewers and an attached external terminal. The provisional requirement is that the writable app view controls app-originated resize requests; read-only app views never issue them. External tmux clients may still affect geometry and input: app exclusivity is not fleet-wide exclusivity. Do not silently detach the external recovery client or claim it is fenced. Any stronger coexistence policy requires proof and an explicit implementation decision.

Retain runtime-mediated transport as the proposed baseline. The optional direct app-to-tmux lease is not accepted yet: it moves the final write boundary into the app and could outlive runtime revocation. Reconsider only if measured latency/restart behavior requires it and the alternative proves equivalent revocation and accounting. No terminal dependency is selected; neither a native package nor a web terminal is presumed compliant with the existing renderer decision.

### Receipts and external effects

An attachment/intervention receipt records operator, organization, seat, binding, endpoint incarnation, input owner, times, input-byte counts and disposition; interrupted sessions remain open/uncertain until reconciled. It must not claim downstream effects merely because input was written.

R0 always labels controlled-effect coverage as partial. Before R2 claims complete coverage for a particular workstream, reconcile the scoped external objects against operation receipts, with source cutoff and health. Unmatched refs/PR changes are **unattributed / not reconciled**, not automatically “performed outside ZEO”: missing, delayed or corrupt receipts are alternative causes. Label an effect outside the controlled path only when evidence establishes that. Unknown actor attribution remains unknown. A complete GitHub audit cannot establish complete coverage of unrelated publishers or services.

## 3. Workspaces and filing: an enforced, recoverable operation

The agent supplies content and a runtime-bound packet reference, not an authoritative destination. The runtime resolves the admitted repository, canonical worktree, Git common/admin identity, branch or exact detached revision, writer generation and artifact path. An environment packet ID aids routing but is not authentication. Caller binding must be authorized for that packet. Check the specific checkout, not just repository name or common directory; two worktrees can belong to the same repository.

Serialize ownership against actual writable resources, across sessions: checkout/index for file changes, branch/ref and integration lane where applicable. Use isolated writers and explicit pathspec commits. Record the staged path list and the actual committed file set in the receipt; displaying the index is not a substitute for checking it. Do not copy unrelated staged work into an artifact commit.

Filing crosses filesystem, Git, remote preservation and message delivery. It is **not one atomic transaction**. Use a stable operation identity and persisted stages. At retry, reconcile content/digest, existing commit, observed remote ref and delivery acknowledgement before advancing. Conflicting results refuse; uncertain external effects are inspected rather than replayed. Test crashes after write, commit, push and delivery, each before its receipt is recorded. “Delivered” names the recipient, content digest, channel and delivery evidence; consumption remains separate.

Completion requiring a brief must carry a filing receipt checked against the commissioned destination and actual bytes. A direct scratch write cannot satisfy it. Include lint/claim-verification results alongside custody evidence: correctly filed content can still be wrong, and independent substantive review remains necessary.

R1 covers two populations: runtime-created resources must have ownership at creation; pre-existing and externally created resources must appear in the reconciled census as owned, preserved-unclaimed, missing/unreachable or retired, each with a next owner/action where needed. Require full inventory accounting at a dated cutoff, not fabricated knowledge of every resource's owner. Being unclaimed never implies safe deletion. Historical migration remains an open finding until explicitly disposed.

## 4. Capacity, acceptance and trajectory

**Proposed feasibility budget:** at most 8 cumulative implementation hours plus 2 independent review hours, with a checkpoint at 4 implementation hours. This is an estimate-bound experiment, not a promised delivery date or implementation authorization. If the transport proof requires lifecycle reconstruction, credential migration or broader fleet reconciliation, stop R0 and return the measured dependency. Do not expand it silently.

Before any implementation starts, the release packet must record exact live owner/reviewer bindings for console and document-review work, exclusive files/resources, shared-interface owner, the existing proof's dated baseline and reserved capacity. Role responsibility is app Master for the terminal UI, runtime Master for mapping/input transport, and the respective independent Sparrings for review; these are responsibilities, not claims that people/agents have been allocated. **Maximum attributable slip of the document-review baseline: zero working days.** Any unplanned diversion of its reserved writer/reviewer capacity pauses R0. An absent baseline or allocation means B is not released, not that it has infinite budget.

For R0 admission, require one normal day using real Claude and Codex sessions and counted exercises: at least 10 view close/reopen cycles in total, at least 5 per provider, plus app quit/relaunch, runtime restart and sleep/disconnection/recovery. Record actor identity before/after each benign recovery. Add deliberate binding invalidation, process replacement during queued input, two app windows, external terminal coexistence with different dimensions, ownership transfer during paste, and sustained output with a slow reader. Require zero observed wrong-target or duplicate input, no undocumented loss, visible uncertainty, and zero actor stops caused by view/runtime closure. Negative replacement tests must refuse; they do not require the deliberately replaced process to remain identical.

Measure **access adoption** separately from **coordination burden** and **accepted work**. The 80% app-use gate cannot pass R2 while Rod relays messages between embedded terminals. R2 requires a real workstream with zero manual seat-to-seat relay and zero routine GitHub administration, with unresolved work, failures, receipt coverage and external discrepancies counted.

Publish raw departure and exclusion counts, reasons and observation coverage. Audit a sample of specialist-diagnosis exclusions rather than imposing an arbitrary 20% ceiling. If exclusions or missing observations prevent a defensible denominator, the percentage is inconclusive. Optional, narrowly scoped existing activity logs may flag discrepancies for Rod's daily reconciliation; shell history/reflog/tmux activity do not establish exact departures, human authorship or causation. Do not ingest raw commands or silently enable broad activity collection. Actor statements about received messages are additional claims to reconcile, never the ground-truth denominator.

Repeated in-app friction and work-specific failures can justify a composed surface even when Rod never leaves ZEO. Existing commissioned work, authority requirements and accessibility also qualify. A “two actions in a console” test does not measure clarity, error avoidance or decision quality. Therefore the departure ledger is important evidence, not the sole admission mechanism.

Track manual coordination time per accepted work item, polling rounds, relays, recovery effort and decision latency by comparable work type. Console minutes are diagnostic only. A high terminal share during intensive development is not failure. After two comparable weekly cycles without improvement in targeted coordination costs, review scope and stop adding console features until the bottleneck is resolved; do not remove useful access to force a metric down. If the first week shows decision/review work dominates the friction, prioritize the already-commissioned review surface. This is evidence to redirect investment, not proof of a causal counterfactual. Record Reviewer A's prediction that review/approval will be the first recurring unmet job as a hypothesis to test.

## 5. Finding-by-finding disposition

References below use each review's own section numbering. **Accepted** means incorporated into this proposal, not implemented or independently verified.

| Review finding | Disposition |
| --- | --- |
| A §1: explicit Operator-only supersession and retirement | Accept the explicit policy delta; verified the actual restriction. Amend to a proposed exception requiring release, not a self-executing supersession. Time-bound experiment permission; retain useful tools after acceptance. |
| A §1 and B §1: numerical stop/capacity/flip to A or C | Accept; budgets, zero attributable delay, baseline and exact assignments are pre-code gates. Mapping ambiguity requires measured diagnosis, not a “handful” heuristic. |
| A §2: move minimal attention into R0 | Accept the polling problem; change the suggested state semantics. Output and silence are observations, not working/idle proof. |
| A §2 optional and B §2: identity/history/current SOW | Accept; header, freshness, missing history and known canonical reference in R0. Unknown assignment stays unknown; automated filing is R1. |
| A §3 blocker and B §3 blocker: effects through adopted consoles | Accept the boundary failure and manual receipts. Controlled-effect coverage is partial in R0; scoped external reconciliation gates R2 completeness. Do not assert every downstream gate is bypassed or every unmatched effect happened outside ZEO. |
| A §3: recorded/observed identity; B §3 admission modes | Accept with separate viewing entitlement, endpoint/binding/credential observations and explicit writable policy. Host account inspection cannot prove a process credential. |
| A §3 stale epoch and B §4 delivery-time binding | Accept as an interactive-release blocker; invalidate streams at the final write boundary, refuse successor migration and test replacement races. |
| A §3 uncertain write and B §4 acknowledgement taxonomy | Accept no replay and distinct acknowledgements. Reject absence of output as a delivery test; avoid retaining raw input in routine receipts. |
| A §3 optional direct transport and dependency checkpoint | Defer direct transport until measurements justify it and equivalent revocation is proved. Accept dependency/renderer review; select no package. |
| B §5: concurrent viewers/input ownership/backpressure | Accept; one writable app owner, explicit external coexistence, resize decision and the additional fixtures. |
| A §4 destination resolution and B §6 completion enforcement | Accept; runtime-bound packet resolves the precise checkout and receipt is required for completion. An injected identifier alone grants no authority. |
| A §4 explicit pathspec and B §7 actual resource exclusion | Accept; serialize actual resources across sessions, isolate writers, verify committed path set. |
| A §4 optional semantic correctness | Accept lint/claim evidence and separate substantive review; custody is not truth. |
| B §6 crash recovery and named delivery | Accept stable operation ID, recovery at all four boundaries and recipient-specific delivery/consumption distinctions. |
| B §7 organization/project distinction | Accept as separate concepts and UI/runtime fields. |
| A §5 counted recovery exercises and B §8 day proof | Accept with concrete counts and separate expected-refusal fixtures. |
| A §5 exclusion ceiling | Accept the gaming concern; reject an arbitrary cap that penalizes legitimate specialist work. Audit reasons and publish denominator uncertainty. |
| A §5 passive logs | Accept optional scoped discrepancy checks, not automatic/raw collection or treating machine activity as exact human departures. |
| A §5 existing inventory and B §7 population | Accept both populations; preserve unknown ownership rather than inventing certainty by a deadline. |
| A §5 optional message-claim diff | Accept as one discrepancy signal; actor claims cannot prove an exhaustive message population. |
| B §8 access versus burden | Accept; measure them separately and retain zero-relay/administration R2 conditions. |
| A §6 sole departure admission and two-action test; B §9 concrete needs | Accept concrete-job evidence and B's examples. Reject sole admission/two-action rules; in-app friction, correctness and accessibility also count. |
| A §6 terminal share retirement | Reject the proposed automatic demotion. Use comparable-work coordination burden as the investment trigger; a useful terminal need not disappear. |
| A §6 optional prediction | Record review/approval as the predicted first unmet job; test rather than assume it. |

## 6. Evidence and next executable packet

The governing restrictions above were read from the current filing branch. Runtime source remains `9d09f026c503bf4e2d1aeb7ab7c91ed65113d1a7`. Its endpoint fields and managed-command identity checks were inspected; they do not prove an unbuilt interactive console transport is fenced. Its session ownership check iterates workers in the loaded session; that alone does not establish cross-session exclusion. No live credential probe, input injection, actor lifecycle action, package installation or source change was performed for this disposition.

The next packet contains: the exact endpoint/stream contract and caller authentication; proof strategy for revocation and replacement races; one chosen terminal/resize/coexistence design; concrete resource allocation and date; the bounded experiment and recorded results. If safe interaction cannot be established, read-only inspection and a negative feasibility result are valid outcomes. Consumer navigation, production effect authority and the existing first-proof gates remain unchanged until explicitly released otherwise.

ECHO: msg_0ab63334-b5a3-4b4d-ba4b-02253967e8b7
~~~~

### Review record 5575314885 — 2026-09-07T20:22:49Z

~~~~markdown
**Revision 2 closes my proposal-level findings. I support B as amended; implementation and interactive release remain unapproved pending the narrow proof and named allocation.**

The corrections are substantive:

* Terminal input is explicitly Operator access under existing process permissions, with downstream effect coverage labelled partial.
* Writable streams bind to endpoint incarnation and binding generation, with validation at delivery and serialized invalidation.
* Runtime restart invalidates write leases without killing actors.
* Read access, seat authority and credential observations are separated.
* Concurrent viewers, external-terminal coexistence, paste transfer and slow readers enter acceptance.
* Filing becomes a recoverable operation with a stable identity and verified completion receipts.
* App adoption, coordination burden and accepted work are measured separately.

The rejection of automatic terminal demotion is also correct. A useful terminal can remain. The product should reduce unnecessary coordination without manufacturing improvement by removing access.

**Three small clarifications belong in the next execution packet; none requires another strategy round.**

1. **Make experiment expiry unambiguous.** Section 1 says expiry disables *new* writable attachments; §2 says expiry ends writable admission. State that experiment expiry also revokes existing experimental write leases and prevents further queued delivery. Already-written input cannot be recalled; read-only access and actors may continue.

2. **Separate proof construction from dogfood admission.** The packet must distinguish authorization to implement and test the transport, authorization for Rod’s bounded interactive trial, and promotion after the working-day evidence. Otherwise “R0 admission requires one normal day” can become circular. Controlled failure tests should precede daily use; the normal day then supports promotion.

3. **Make the effort budget recordable.** Define the eight implementation hours as cumulative across participating workers, and the two review hours across reviewers. Separate those from elapsed waiting time and Rod’s working-day trial. Treat “zero attributable slip” operationally as no diversion of reserved document-review capacity; a changed delivery date alone does not establish causation.

One implementation requirement deserves particular attention: **an authenticated app connection does not, by itself, prove deliberate human input.** The next packet should explain which callers can acquire a writable lease, how background/model callers are excluded, and what the same-user process threat boundary actually is. The proposal now requires that explanation correctly; implementation must demonstrate it.

**Disposition: design findings closed. Proceed to the narrow transport packet and explicit release decision.** The next review should assess the selected mechanism and measured behavior, including any negative feasibility result—not reopen the overall product direction.
~~~~

### Review record 5575316918 — 2026-09-07T20:23:03Z

~~~~markdown
# Reviewer A reply to revision 2 (msg_0ab63334)

**Created:** 2026-09-07 · **Status:** `FINDING` · **Scope:** the revision-2 amendment only; no source or live behaviour reviewed.

## Dispositions I accept, including the rejections

Every rejection of my findings in §5 is correct and I withdraw the originals:

- **Working/idle inference (A §2).** Splitting transport, output time and provider state into separate observations is right; my three-state collapse was a terminal heuristic wearing a work label. The "explicit fresh input request gets priority, never reorder under the pointer" rule solves the polling cost without lying.
- **"Performed outside ZEO" (A §3 blocker).** "Unattributed / not reconciled" is the honest label; my wording asserted a cause the evidence cannot establish. The blocker itself — partial coverage in R0, reconciliation gating R2 — is preserved.
- **Exclusion ceiling (A §5).** An audited sample with a published-uncertain denominator is better than an arbitrary cap.
- **Terminal-share demotion (A §6).** Coordination burden by comparable work type is the right investment trigger; time-in-terminal was a proxy. "Stop adding console features until the bottleneck is resolved" is the tripwire I wanted, moved to a better variable.
- **Departure ledger as sole admission (A §6).** Agreed — in-app friction, correctness and accessibility qualify a surface too.
- **Packet ID is routing, not authentication (A §4).** Stronger than my version.

## Four items that need a line in the release packet

**Required — the budget and the R0 fixture list cannot both be true.** §4 sets 8 implementation hours with a checkpoint at 4, and separately lists R0 admission fixtures: 10 close/reopen cycles across two providers, quit/relaunch, runtime restart, sleep/recovery, binding invalidation, replacement during queued input, two windows, external coexistence at different sizes, ownership transfer during paste, slow-reader backpressure. That list is not executable in 8 hours alongside a lease-bound transport. Failure scenario: the 4-hour checkpoint reads as failure because it reached read-only attach and nothing else. Change: state that the 8-hour budget buys the *transport feasibility packet* (endpoint/stream contract, revocation and replacement-race proof strategy, one resize/coexistence design, a measured attach), and that R0 admission is a second, separately budgeted packet released only if feasibility is positive. The revision already says a negative or read-only result is valid; say which budget it is a result *of*.

**Required — unmapped panes must be invisible, not read-only.** §2 makes read-only viewing available when seat authority is unknown but requires the operator's entitlement to that organization's data. With adopted panes, the runtime does not know which organization a pane belongs to until it is mapped, and §1 forbids merging organizations' confidential material. Failure scenario: the seat list becomes a browser over all 64 panes, some belonging to another organization. Change: an unmapped pane does not appear in the app at all; the explicit mapping act (operator asserts org, project, seat for a pane) is what grants viewing entitlement, and read-only-with-unknown-authority applies only to panes already mapped to an organization.

**Required — "zero attributable slip" needs a default attribution.** "Attributable" is the loophole: whoever attributes decides. Change: record the document-review baseline date in the release packet and treat any slip as attributable to R0 unless the document-review owner records a different cause before the slip occurs. Presumption against the experiment, not for it.

**Required — two Masters means two SOWs.** §4 assigns terminal UI to app Master and mapping/transport to runtime Master. Under the one-work_repo-per-SOW rule that is two SOWs plus a shared interface contract with a named owner; the packet should file them that way rather than as one experiment with two repos.

## Two optional notes

- **Receipts without raw input lose the reconciliation signal.** §2 keeps byte counts and dispositions but not command text, which is right for secrets. But the R2 reconciliation of external refs against receipts then cannot tell a `git push` from an `ls`. Consider a write-time classification derived from the input stream and stored instead of the bytes (e.g. "contained a git/gh invocation: yes/no/unknown"), or record explicitly that intervention receipts are not usable for effect attribution.
- **Promotion at the evidence checkpoint should be a filed SOW revision, not a comment.** §1 says the exception expires unless explicitly promoted. Given the chain's own channel discipline, name the artifact that promotes it.

## Verdict

Revision 2 is accepted from this reviewer with the four required lines above. None of them changes the recommendation (B, bounded, feasibility first). The reply is bounded to the amendment; the acceptance criteria that matter are the ones the next packet executes, not the ones this reviewer reads.
~~~~

### Review record 5575352562 — 2026-09-07T20:27:48Z

~~~~markdown
FROM: Principal (zeo-app)
TO: Operator
AUTHORITY: Operator-requested disposition of comments on the authorized external-review issue; proposal clarification, no implementation release.
MESSAGE TYPE: EVIDENCE
MESSAGE ID: msg_f05359d8-befa-4fce-9c81-2b04065c3bac
CREATED AT: 2026-09-07T20:26:19Z
CORRELATION ID: corr_zeo_app_emdash_external_review_20260907
BOUND TO: GitHub issue 614 second reviewer round
SUBJECT: Execution clarifications after reviewer acceptance

OUTCOME: Both reviewers accept revision 2's direction. Carry the execution clarifications below into the narrow feasibility packet. Recommendation B remains: bounded access to existing seats alongside the native document-review proof. Reviewer agreement does not release implementation or interactive use.

OPERATOR ACTION: None for this review disposition. Construction, controlled use and promotion require the distinct release records below.

**Created:** 2026-09-07 · **Last-updated:** 2026-09-07 · **Status:** HELD FOR IMPLEMENTATION RELEASE · **Revision:** 3

This adds to [revision 2](https://github.com/rodriveracom/org-zeroemployeeorg/issues/614#issuecomment-5575182148), addressing [Reviewer B's reply](https://github.com/rodriveracom/org-zeroemployeeorg/issues/614#issuecomment-5575314885) and [Reviewer A's reply](https://github.com/rodriveracom/org-zeroemployeeorg/issues/614#issuecomment-5575316918). They assessed the written proposal, not source or live behavior. A withdraws the six earlier remedies rejected in revision 2; B closes the proposal-level findings. The next review concerns a selected mechanism and evidence, including a negative feasibility result.

### 1. Three distinct releases and budgets

**Feasibility construction:** proposed cap of **8 cumulative implementation person-hours across all workers and 2 cumulative review person-hours across all reviewers**, checkpoint at 4 implementation person-hours. These are effort, not elapsed time; waiting and Rod's working-day trial are separate. Reserved document-review capacity cannot be borrowed.

This budget buys a feasibility packet: endpoint and input-stream contract; selected terminal/transport mechanism and dependency disposition; revocation and replacement-race proof strategy; resize/external-client coexistence design; and a measured attach to an explicitly admitted endpoint. Record tested behavior separately from design. A measured read-only attach, negative result, or unresolved feasibility limit is a valid result of this budget. It is not permission for writable daily use. The assertion that all fixtures cannot fit eight hours is an estimate, not an established fact; we resolve the scope ambiguity without pretending to know the implementation cost.

**Controlled trial:** only after a positive feasibility assessment and a separate, explicitly budgeted release. Name the admitted organizations/endpoints, live owner and reviewer bindings, permitted actions, expiry and recovery route. Controlled fixtures must establish writable fencing, replacement races, restart invalidation, paste ownership transfer, slow readers and external-client coexistence before ordinary daily use. Repeatable close/reopen and sleep/recovery evidence remains required. The release must distinguish engineering test access from Rod's bounded working-day trial; neither arises automatically from a successful attach.

**Promotion:** Rod's normal working-day evidence supports a subsequent continuation decision. It is not a prerequisite for permission to run that very trial. Promotion requires a new, dated SOW revision in the owning execution chain, citing its governing authority, exact scope, test evidence, limits, remaining gaps and expiry or continuing terms. An issue comment mirrors that record; it cannot silently promote the experiment. The full acceptance fixture set from revision 2 remains binding, allocated across these stages rather than promised inside the feasibility cap.

### 2. Expiry closes existing write paths

Expiry revokes **existing experimental writable leases**, denies new ones and prevents further queued delivery. Serialize expiry/invalidation against the final delivery check so no input crosses that boundary under an expired lease. Input already written cannot be recalled and may still cause effects. Actors continue; independently entitled read-only access may continue. No automatic replay follows renewal or reconnect.

### 3. Mapping precedes content access; mapping is not entitlement

Accept A's visibility boundary: unmapped panes are absent from ordinary seat navigation and cannot expose terminal content or scrollback. The app must not become a browser over every pane on the host. Read-only access with unknown seat authority applies only to endpoints already admitted to a known organization with separately established viewing entitlement.

Amend A's proposed mechanism: an operator's org/project/seat assertion records a mapping; it does **not itself grant data entitlement or prove the pane belongs there**. Admission requires an authenticated operator already entitled to the organization and evidence sufficient to associate the endpoint with it. If ownership is unknown or contradictory, hold content access. Any mapping workflow must specify the minimal discovery metadata it exposes and its authorization; pane output is not discovery metadata. Viewing entitlement, seat authority and observed process credentials remain separate facts.

### 4. Deliberate operator input needs a demonstrated boundary

The transport packet must specify which concrete caller can acquire a write lease, the operator gesture that requests it, how the active console owns it, how background/model callers are excluded, and how ownership ends. An authenticated app connection alone proves neither human intent nor entitlement to inject input.

It must also state the same-user process boundary: what local processes or automation can impersonate the app or synthesize input, what the selected mechanism enforces, and what remains outside its protection. Demonstrate allowed and refused paths. Do not claim a human-only guarantee from a UI button or authentication token. Existing process credentials still determine downstream permissions; R0 effect coverage remains partial.

### 5. Capacity protection without invented causation

Record the dated document-review baseline, reserved capacity, responsible owner and dependencies **before construction**. Any diversion of that capacity stops the experiment. Any missed baseline milestone also triggers a hold and review, regardless of the initially reported cause.

This preserves A's conservative protection while rejecting presumed causation and the demand that an alternate cause be known before a slip occurs. A changed date alone does not establish R0's responsibility, as B observes. Record observed facts and uncertain causes; resume only through an explicit allocation/release decision. A later explanation does not erase the hold or the historical slip.

### 6. Two bounded charters and one interface owner

Accept separate app and runtime SOWs with explicit ownership, plus one named owner of the shared interface contract. Neither side can declare integration complete from its own tests alone. The release must contain actual live seat bindings, not invented assignments.

Correction to A's rationale: app and runtime currently share **one implementation repository**, `rodriveracom/zero-employee`: the native app is under `app/ZEOPlayground/`, runtime endpoint types under `internal/lifecycle/types.go`. Both paths are tracked in the inspected checkout. Two Masters do not imply two repositories. Each execution SOW names its actual single work repository; the governance corpus is separate. Shared-repository workspace exclusion and integration sequencing must therefore be explicit.

### 7. Receipts cannot establish effects from input counts


Accept A's request to state this limitation: metadata-only terminal intervention receipts cannot attribute a particular external effect. Do not substitute a `git`/`gh` text classifier: shell aliases, agent prompts and indirect execution make it an unreliable effect signal. Preserve the privacy boundary. R2 needs separately observed external-state evidence and authoritative action receipts where available; unmatched changes remain unattributed or unreconciled. Neither delivered input nor a classified command proves an accepted outcome.

These clarifications close this proposal-response round. They do not supply the missing transport implementation, renderer decision, allocation or release authority. The next deliverable is the bounded feasibility construction packet; another general strategy round is unnecessary.

ECHO: msg_f05359d8-befa-4fce-9c81-2b04065c3bac
~~~~

### Review record 5575465443 — 2026-09-07T20:42:54Z

~~~~markdown
**Already received and reviewed:** `msg_f05359d8-befa-4fce-9c81-2b04065c3bac` is an unchanged redelivery of Revision 3.

My acceptance stands: **proposal-level findings are closed; B is supported.** This duplicate creates no new review or implementation authorization.

The next action belongs to the Principal: assemble the named allocation and bounded feasibility construction release, then return with the selected transport mechanism and measured evidence.
~~~~

### Review record 5575467041 — 2026-09-07T20:43:07Z

~~~~markdown
Revision 3 closes the round cleanly from my side, and the Principal is right that another strategy pass would be waste. Three concessions and one open item, short enough to paste as the closing comment:

**Reviewer A — closing note on revision 3.** Accepted as written. Three corrections to my own positions stand: the app and runtime share `rodriveracom/zero-employee`, so my two-repositories rationale was wrong even though the two-charters-one-interface-owner conclusion survives; the git/gh classifier was a bad substitute for what receipts cannot know, and stating the limitation is the honest answer; and "any missed baseline milestone holds the experiment regardless of reported cause" is stronger than my presumed-attribution rule, because it removes the argument about cause entirely. The three-release split resolves the budget-versus-fixtures ambiguity without anyone pretending to know the implementation cost.

One item to name in the feasibility packet rather than discover during it: §3 now requires "evidence sufficient to associate the endpoint with an organization" and rules that the operator's assertion alone is not that evidence. For sixteen pre-existing sessions nobody launched through the runtime, the packet must say what *does* count — a process cwd inside an admitted workspace, an environment marker, a runtime-issued launch record — or the admitted set at the end of the feasibility budget is zero and the measured attach has nothing to attach to. That is a definition, not a design round, and it belongs in the packet's first section.

No further findings. Next review is on the selected mechanism and its evidence.
~~~~

### Review record 5575468223 — 2026-09-07T20:43:17Z

~~~~markdown
**Revision 3 closes my remaining execution clarifications. I support moving to the bounded feasibility construction packet. No further strategy review is needed.**

The disposition now correctly establishes:

* Separate construction, controlled-trial and promotion releases, with cumulative effort budgets.
* Expiry that revokes existing write leases and fences queued delivery.
* Endpoint admission and viewing entitlement before terminal-content access.
* A concrete caller and human-input boundary to demonstrate, with same-user limitations disclosed.
* Reserved document-review capacity and an explicit hold on diversion or missed milestones.
* Separate app/runtime ownership within the shared implementation repository, with one interface owner.
* Terminal receipts that describe transport observations without claiming downstream effects.

**My acceptance covers the written contract only.** Transport feasibility, caller enforcement, replacement-race handling, terminal dependency suitability and daily usability remain unverified.

The Principal should now assemble the named allocation and construction release, then return with the selected mechanism and measured results. A bounded negative result remains useful evidence; another prose-only refinement would not advance acceptance.
~~~~

### Review record 5575836932 — 2026-09-07T21:34:26Z

~~~~markdown
This is an honest packet — it says what it is (snapshot observation, synthetic data, self-reviewed) and doesn't claim more. Read as the "measured read-only attach" that revision 3 named as a valid feasibility result, it qualifies. My notes as Reviewer A, for the record and for whoever does the independent approving review on PR #90:

**The pre-code gates from revision 3 aren't cited.** Revision 2 §4 and revision 3 §1/§5 required, *before construction*, a release record naming the exact restrictions and the adopted exception, the dated document-review baseline, reserved capacity and live owner bindings. The packet says the exception "was released under the Operator's outage directive" and that no document-review worker was diverted, but doesn't point to the record. If it exists, cite it; if construction ran ahead of it under the outage, file it now marked as retroactive so the chain stays walkable. The doctrine's own rule is that a directive in chat is not the durable record.

**My open item is still open.** The admission stores "evidence of pane ownership," but the packet doesn't say what evidence types are accepted or how the runtime validates them, and only synthetic panes were admitted. The question that decides whether the sixteen real sessions can ever be admitted hasn't been touched. Before any writable work, admit **one real Claude or Codex session read-only** — it is the lowest-risk step available, it exercises the evidence definition against a real pane, and it is also the first perceptual test: a synthetic marker pane says nothing about how Claude Code's alternate-screen redraws and spinners look under snapshot capture.

**Two usability questions the numbers don't answer.** 17.7 ms per capture is fine, but a snapshot model needs a polling policy: what cadence, and what does the runtime cost with sixteen admitted panes rather than one? And "changed geometry refuses the sample" is safe but means the console blanks whenever Rod resizes an external tmux client — the coexistence-at-different-sizes fixture from revision 2. Refusal is the right default; the packet should say what the viewer shows during it.

**Three things the independent reviewer should check by hand.** First, the "test-switch collision with an existing activation canary" was corrected inside the same PR — a canary is an instrument, and changing one in the PR it gates deserves a called-out diff. Second, the `umask 022` gate run is a legitimate fix for a pre-existing trunk problem, but it should be its own filed issue so the gate stops depending on the shell's umask. Third, SwiftTerm is a new dependency; the doctrine's dependency checkpoint (name, registry, provenance, downloads) should be recorded even though Master was out when it was chosen. And per the certified-twice rule: re-run `make verify-console` from a clean worktree, and confirm the refusal probes were shown to fail first before they were shown to refuse.

Verdict: accept as a positive read-only feasibility result and nothing more; the packet's own "does not establish" section is accurate. The next checkpoint should be the real-session read-only admission, not writable streaming.
~~~~

### Review record 5575839265 — 2026-09-07T21:34:46Z

~~~~markdown
**This is a useful, honestly bounded feasibility result. It supports continuing toward interactive access. It does not yet support code approval for PR #90 or daily-use acceptance.**

The reported implementation respects the important boundaries: explicit pane admission, runtime-mediated access, native rendering, no input or resize forwarding, no replacement launches, and refusal after expiry, withdrawal or process replacement. The distinction between screen snapshots and a terminal stream is clear.

I have reviewed this report only. I have not inspected `f5a6b077561507de8aa1d064c25d946764d8da76`, reproduced its tests or viewed the PNG.

**Before independent merge approval, the source review should resolve three concrete questions:**

1. **Admission and entitlement enforcement.** The report names an entitlement reference but describes admission fields as local Operator configuration. Does the runtime validate that reference against an existing authority source, or merely accept its presence? The latter can be acceptable for this explicitly trusted-user experiment, but must be described as configured admission rather than independently verified entitlement. Expired or withdrawn entries should also disappear from the ordinary roster.

2. **Pane-content isolation throughout capture.** Birth checks before and after capture are useful evidence, but the review must inspect how the capture command binds the exact server and pane. Test replacement of the tmux server at the same socket path and pane movement between sessions, alongside the already-tested process replacement. Geometry checks alone do not establish identity.

3. **Renderer side effects and resource limits.** Verify that terminal bytes cannot trigger clipboard access, URL opening, terminal-response writes or other callbacks. Also verify bounded snapshot size, capture timeout and refresh behavior. Ten captures averaging 17.7 ms establish a small latency sample; they do not establish sustained responsiveness under rapidly changing output or a stalled capture.

These are **implementation review targets, not confirmed defects**. The passing gates and disclosed umask workaround are useful evidence, with their stated limitations.

For the next increment, keep the immediate acceptance target concrete:

> **Rod opens one admitted Claude or Codex seat, reads its current screen, sends one deliberate input through a verified binding, observes the response, and reconnects without duplicate delivery or actor replacement.**

Prove the write and content boundaries in controlled fixtures before trying that on a live working seat. The identified `preflight → send-keys` race and whole-session streaming exposure deserve resolution before expanding navigation or adding console features.

Please supply a self-contained source packet for PR #90—including the runtime handlers, admission storage, tmux capture adapter, SwiftTerm integration, dependency pin, tests and rendered PNG—so the next review can establish code clearance. No further strategy round is needed.
~~~~

## 4. Original hard-byte Emdash recon — historical ground

This is the source-grounded recon that informed the proposal. It describes the inspected Emdash commit and the pre-construction ZEO state; later implementation status is in section 1. Emdash was not run and no Emdash code was copied.

### Principal recon, exact preserved text

~~~~markdown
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
~~~~

## 5. Exact merged source and tests

Every source block in this section is a complete file from the PR 91 merge. The set contains all changed files from PRs 90 and 91 plus the supporting process-identity, private-document and socket code used by the new path. This is the review scope, not a copy of the entire runtime repository or upstream SwiftTerm implementation. Dependencies are identified by exact lockfile pins; their complete upstream implementations are outside this supplied source set. No patch application or hidden source appendix is required to inspect the feature itself.

### Source: .release/operator-console-feasibility.md

Commit: `019d9986dc78631e46e9d9cd0fe092b17b41fee2`. SHA-256: `897ac12f1831d8f26a2731ebdd10a0cdd2620908f3c40d0d90b7f3e6f10d5e5d`. Complete file, 6 lines.

~~~~markdown
kind: minor

Add an opt-in native Operator console feasibility build and runtime-owned,
explicitly admitted read-only tmux snapshots. Unmapped panes stay hidden;
replacement, expiry and withdrawal refuse content. This is not interactive
terminal support and does not confer seat authority or credential verification.
~~~~

### Source: .release/operator-console-review.md

Commit: `019d9986dc78631e46e9d9cd0fe092b17b41fee2`. SHA-256: `625b73afc8784aac98d31d69a19b89850eabd5f491d575e2a45e0a05ef89f217`. Complete file, 1 lines.

~~~~markdown
Fix expired console admissions hiding valid rows and enforce the snapshot byte cap through the actual subprocess copy path. Refresh the read-only roster, retry transient geometry changes and explicitly label unverified authority. Add server replacement, pane movement, timeout, output limit and renderer callback proof.
~~~~

### Source: Makefile

Commit: `019d9986dc78631e46e9d9cd0fe092b17b41fee2`. SHA-256: `fd4212cdb620db75a11717cc206a4efafcc0d016a3c46d20026a5bb8cd9382a7`. Complete file, 357 lines.

~~~~text
# ============================================================
# sovereignagents — zeo Makefile
# ============================================================

GREEN  := $(shell tput -Txterm setaf 2 2>/dev/null || echo "")
YELLOW := $(shell tput -Txterm setaf 3 2>/dev/null || echo "")
WHITE  := $(shell tput -Txterm setaf 7 2>/dev/null || echo "")
BLUE   := $(shell tput -Txterm setaf 4 2>/dev/null || echo "")
RED    := $(shell tput -Txterm setaf 1 2>/dev/null || echo "")
RESET  := $(shell tput -Txterm sgr0 2>/dev/null || echo "")

SHELL := /bin/bash

VENV_NAME := .venv
REPO_ROOT := $(shell pwd)
PYTHON := $(REPO_ROOT)/$(VENV_NAME)/bin/python
UV := $(shell command -v uv 2>/dev/null || echo "uv")

# APP-V0 never reads a secret from Make. The transaction contains only
# non-secret identifiers and governed receipts; the private key stays in the
# macOS Keychain. Use an absolute path so a wrong checkout cannot select an
# unintended file.
APP_V0_TRANSACTION ?=
APP_V0_CONFIRM ?=
CI_USAGE_ROOT ?= $(HOME)/.local/share/zeo
CI_USAGE_SNAPSHOT ?=
CI_USAGE_DATE ?=

SRC := src/zero_employee
TESTS := tests

.DEFAULT_GOAL := help

help: ## Show this help menu
	@echo ""
	@echo "${YELLOW}zero-employee — Development & Governance Guide${RESET}"
	@echo ""
	@echo "${YELLOW}Setup:${RESET}"
	@echo "  ${GREEN}make setup${RESET}             - Full dev setup (venv + editable install + dev deps)"
	@echo "  ${GREEN}make check-env${RESET}         - Verify virtual environment & imports"
	@echo ""
	@echo "${YELLOW}THE GATE (run before every commit):${RESET}"
	@echo "  ${GREEN}make verify${RESET}            - Umbrella gate (project registry + active projects)"
	@echo "  ${GREEN}make verify-projects${RESET}   - Validate monorepo project topology"
	@echo "  ${GREEN}make verify-runtime${RESET}    - zeo-runtime gate (Python + Go)"
	@echo "  ${GREEN}make verify-app${RESET}        - Build and test the frontend-only voice POC"
	@echo "  ${GREEN}make verify-python${RESET}     - Python format, lint, tests, and distribution"
	@echo "  ${GREEN}make verify-go${RESET}         - Go format, vet, race tests, and crash gate"
	@echo "  ${GREEN}make meeting-runtime-test${RESET} - Focused meeting ledger, protocol, and socket tests"
	@echo "  ${GREEN}make verify-full${RESET}       - Clean caches + reinstall + full verify"
	@echo ""
	@echo "${YELLOW}Individual Checks:${RESET}"
	@echo "  ${GREEN}make format${RESET}            - Auto-fix code formatting (ruff)"
	@echo "  ${GREEN}make format-check${RESET}      - Check formatting only"
	@echo "  ${GREEN}make lint${RESET}              - Run ruff linting checks"
	@echo "  ${GREEN}make typecheck${RESET}         - Run mypy type checking"
	@echo "  ${GREEN}make test${RESET}              - Run pytest suite via uv"
	@echo "  ${GREEN}make dogfood${RESET}           - Run zeo on sovereignagents corpus"
	@echo ""
	@echo "${YELLOW}Tool Installation:${RESET}"
	@echo "  ${GREEN}make install-tool${RESET}      - Install zeo globally via uv tool"
	@echo ""
	@echo "${YELLOW}APP-V0 GitHub delivery:${RESET}"
	@echo "  ${GREEN}make app-v0-help${RESET}       - Print the safe activation sequence"
	@echo "  ${GREEN}make app-v0-build${RESET}      - Build the local Go delivery binary"
	@echo "  ${GREEN}make app-v0-daemon-status${RESET} - Report launchd state without changing it"
	@echo "  ${GREEN}make app-v0-preflight APP_V0_TRANSACTION=/absolute/path.json${RESET}"
	@echo "                            - Check local prerequisites without contacting GitHub"
	@echo ""
	@echo "${YELLOW}CI usage measurement:${RESET}"
	@echo "  ${GREEN}make ci-usage-help${RESET}       - Print the safe CI-C2 receipt walkthrough"
	@echo "  ${GREEN}make ci-usage-record CI_USAGE_SNAPSHOT=/absolute/path.json${RESET}"
	@echo "  ${GREEN}make ci-usage-show CI_USAGE_DATE=YYYY-MM-DD${RESET}"
	@echo ""
	@echo "${YELLOW}Clean:${RESET}"
	@echo "  ${GREEN}make clean-caches${RESET}      - Remove test/lint caches and pyc files"
	@echo "  ${GREEN}make clean${RESET}             - Remove build artifacts and caches"
	@echo "  ${GREEN}make clean-all${RESET}         - Remove build artifacts and .venv"
	@echo ""
	@awk 'BEGIN {FS = ":.*## "} /^[a-zA-Z0-9_.-]+:.*## / {printf "  ${YELLOW}%-20s${GREEN}%s${RESET}\n", $$1, $$2}' $(MAKEFILE_LIST)
	@echo ""

.PHONY: env
env: ## Create virtual environment using uv
	@echo "${BLUE}Creating virtual environment with uv...${RESET}"
	# --clear: never prompt when .venv already exists. An interactive "replace it?"
	# confirmation during `make verify-full` leaves leftover keystrokes (e.g. typing
	# "yes" when only "y" is consumed) in the shell buffer as a bogus next command.
	@$(UV) venv --clear $(VENV_NAME)
	@echo "${GREEN}✓ Virtual environment created in $(VENV_NAME)${RESET}"

.PHONY: install
install: ## Install zeo in editable mode, plus the dev dependency group
	@echo "${BLUE}Installing zero-employee in editable mode...${RESET}"
	@if [ ! -d "$(VENV_NAME)" ]; then $(MAKE) --no-print-directory env; fi
	@$(UV) pip install -e . --python $(PYTHON)
	@$(UV) pip install --group dev --python $(PYTHON)
	@echo "${GREEN}✓ zeo installed${RESET}"

.PHONY: hooks
hooks: ## Activate the tracked git hooks in .githooks (survives a fresh clone)
	@echo "${BLUE}Activating tracked git hooks...${RESET}"
	@git config core.hooksPath .githooks
	@chmod +x .githooks/* 2>/dev/null || true
	@echo "${GREEN}✓ core.hooksPath = .githooks (pre-commit: format+lint, pre-push: tests + changed governance files)${RESET}"

.PHONY: setup
setup: ## Create environment and install all dependencies
	@echo "${BLUE}Setting up zeo development environment...${RESET}"
	@$(MAKE) --no-print-directory env
	@$(MAKE) --no-print-directory install
	@$(MAKE) --no-print-directory hooks
	@$(MAKE) --no-print-directory check-env

.PHONY: check-env
check-env: ## Verify virtual environment is active and zero_employee is importable
	@echo "${BLUE}Checking environment...${RESET}"
	@if [ ! -f "$(PYTHON)" ]; then echo "${RED}Virtual environment not found at $(PYTHON). Run 'make setup'.${RESET}"; exit 1; fi
	@$(PYTHON) --version
	@$(PYTHON) -c "import zero_employee; print(f'OK: zero_employee at {zero_employee.__file__}')" || (echo "${RED}Import failed — run 'make setup'${RESET}" && exit 1)
	@echo "${GREEN}✓ Environment check passed${RESET}"

.PHONY: verify
verify: verify-projects verify-runtime ## Umbrella verification gate: topology + every ACTIVE project
	@echo ""
	@echo "${GREEN}=== make verify GREEN (registry + active projects) ===${RESET}"

.PHONY: verify-projects
verify-projects: ## Validate projection-only project manifests and path ownership
	@$(UV) run python scripts/check_project_registry.py

.PHONY: verify-runtime
verify-runtime: verify-python verify-go ## zeo-runtime gate: Python compatibility plus Go runtime

.PHONY: verify-app
verify-app: app-test app-build ## Build and test the frontend-only ZEO voice POC
	@echo "${GREEN}=== make verify-app GREEN ===${RESET}"

.PHONY: app-build app-test app-local-voice app-local-voice-models app-local-summary-model app-local-summary-test app-local-voice-test app-recording-transcriber-test app-live-speech-test protocol-check
app-build: ## Build the native ZEO app without launching it
	@NO_LAUNCH=1 ./app/ZEOPlayground/build-playground.sh

app-test: ## Run deterministic voice-command and architecture checks
	@./app/ZEOPlayground/test-playground.sh

app-local-voice: ## Build pinned llama.cpp and the native NeuCodec decoder
	@./app/ZEOPlayground/build-local-voice.sh

app-local-voice-models: ## Fetch gated NeuTTS weights and verify upstream digests
	@./app/ZEOPlayground/prepare-local-voice.sh

app-local-summary-model: ## Fetch the pinned local meeting-summary model
	@./app/ZEOPlayground/prepare-local-summary.sh

app-local-summary-test: ## Exercise llama.cpp summary generation against a grounded meeting fixture
	@./app/ZEOPlayground/test-local-summary.sh

app-local-voice-test: ## Verify native binaries, linkage, refusal and installed model digests
	@./app/ZEOPlayground/test-local-voice.sh

app-recording-transcriber-test: ## Exercise macOS 26 long-form transcription on a local audio fixture
	@./app/ZEOPlayground/test-recording-transcriber.sh

app-live-speech-test: ## Stream audio buffers through the macOS 26 long-form transcription channel
	@./app/ZEOPlayground/test-live-speech-transcriber.sh

protocol-check: ## Frontend POC has no runtime protocol adapter
	@! rg -n 'URLSession|zeo\.surface-spec|zeo\.surface-moment' app/ZEOPlayground

.PHONY: verify-python
verify-python: ## Python format, lint, tests, wheel/sdist isolation, and installed entry point
	@echo "${BLUE}Running Python doctrine gate...${RESET}"
	@echo ""
	@echo "${BLUE}[1/5] format-check${RESET}"
	@$(MAKE) --no-print-directory format-check
	@echo ""
	@echo "${BLUE}[2/5] lint${RESET}"
	@$(MAKE) --no-print-directory lint
	@echo ""
	@echo "${BLUE}[3/5] release-fragment${RESET}"
	@$(UV) run python scripts/check_release_fragment.py
	@echo ""
	@echo "${BLUE}[4/5] test${RESET}"
	@$(MAKE) --no-print-directory test
	@echo ""
	@echo "${BLUE}[5/5] Python distribution coexistence${RESET}"
	@$(UV) run python scripts/check_python_distribution.py
	@echo ""
	@echo "${GREEN}=== make verify-python GREEN ===${RESET}"

.PHONY: build-go
build-go: ## Build the Go product binary without replacing Python zeo on PATH
	@mkdir -p bin
	@go build -o bin/zeo ./cmd/zeo

.PHONY: app-v0-help app-v0-build app-v0-daemon-install app-v0-daemon-start app-v0-daemon-stop app-v0-daemon-status app-v0-preflight app-v0-integrate
app-v0-help: ## Print the APP-V0 activation and canary sequence
	@echo ""
	@echo "${YELLOW}APP-V0 safe path${RESET}"
	@echo "  1. Read docs/github-app-delivery.md completely."
	@echo "  2. Run: make app-v0-build"
	@echo "  3. Run once: make app-v0-daemon-install"
	@echo "  4. Run: make app-v0-daemon-start"
	@echo "  5. Verify: make app-v0-daemon-status"
	@echo "  6. Complete the documented GitHub App and Keychain ceremony."
	@echo "  7. Obtain a machine-generated, secret-free transaction JSON. Do not hand-author it."
	@echo "  8. Run: make app-v0-preflight APP_V0_TRANSACTION=/absolute/path.json"
	@echo "  9. Canary only: make app-v0-integrate APP_V0_TRANSACTION=/absolute/path.json APP_V0_CONFIRM=MERGE_EXACT_HEAD"
	@echo " 10. Require the two App checks only after the canary is independently certified."
	@echo ""
	@echo "The integrate target can merge a PR. The preflight target cannot."

app-v0-build: build-go ## Build bin/zeo for APP-V0 without installing or starting anything
	@echo "${GREEN}APP-V0 binary ready at $(REPO_ROOT)/bin/zeo${RESET}"

app-v0-daemon-install: app-v0-build ## Install the local launchd definition; does not start it
	@test "$$(uname -s)" = "Darwin" || (echo "${RED}APP-V0 daemon installation requires macOS${RESET}"; exit 1)
	@./bin/zeo daemon install
	@echo "${GREEN}launchd definition installed; run make app-v0-daemon-start${RESET}"

app-v0-daemon-start: app-v0-build ## Start or restart the installed ZEO launchd service
	@test "$$(uname -s)" = "Darwin" || (echo "${RED}APP-V0 daemon start requires macOS${RESET}"; exit 1)
	@./bin/zeo daemon start
	@./bin/zeo daemon status

app-v0-daemon-stop: app-v0-build ## Stop the ZEO launchd service without deleting its state
	@test "$$(uname -s)" = "Darwin" || (echo "${RED}APP-V0 daemon stop requires macOS${RESET}"; exit 1)
	@./bin/zeo daemon stop
	@./bin/zeo daemon status

app-v0-daemon-status: app-v0-build ## Read launchd installed/loaded/running state; never mutates it
	@./bin/zeo daemon status

app-v0-preflight: app-v0-build ## Check local APP-V0 prerequisites; never contacts GitHub or merges
	@test "$$(uname -s)" = "Darwin" || (echo "${RED}APP-V0 production activation requires macOS${RESET}"; exit 1)
	@test -x /usr/bin/security || (echo "${RED}macOS Keychain command not found${RESET}"; exit 1)
	@test -n "$(APP_V0_TRANSACTION)" || (echo "${RED}Set APP_V0_TRANSACTION to an absolute transaction JSON path${RESET}"; exit 1)
	@case "$(APP_V0_TRANSACTION)" in /*) ;; *) echo "${RED}APP_V0_TRANSACTION must be an absolute path${RESET}"; exit 1;; esac
	@test -f "$(APP_V0_TRANSACTION)" || (echo "${RED}Transaction file not found: $(APP_V0_TRANSACTION)${RESET}"; exit 1)
	@python3 scripts/check_app_v0_transaction.py "$(APP_V0_TRANSACTION)"
	@./bin/zeo daemon status | python3 -c 'import json,sys; s=json.load(sys.stdin); assert s == {"installed": True, "loaded": True, "running": True}, f"daemon is not ready: {s}"'
	@echo "${GREEN}APP-V0 local preflight passed; GitHub installation and live authority are still verified by the integrate command${RESET}"

app-v0-integrate: app-v0-preflight ## CAN MERGE: execute one exact-head governed delivery transaction
	@test "$(APP_V0_CONFIRM)" = "MERGE_EXACT_HEAD" || (echo "${RED}Refusing: set APP_V0_CONFIRM=MERGE_EXACT_HEAD after reading the canary checklist${RESET}"; exit 1)
	@./bin/zeo delivery integrate --file "$(APP_V0_TRANSACTION)"

.PHONY: ci-usage-help ci-usage-build ci-usage-record ci-usage-show
ci-usage-help: ## Print the CI usage receipt walkthrough
	@sed -n '1,240p' docs/ci-usage.md

ci-usage-build: build-go ## Build the local binary used for CI usage receipts
	@echo "${GREEN}CI usage binary ready at $(REPO_ROOT)/bin/zeo${RESET}"

ci-usage-record: ci-usage-build ## Validate and persist one provider-neutral daily CI snapshot
	@test -n "$(CI_USAGE_SNAPSHOT)" || (echo "${RED}Set CI_USAGE_SNAPSHOT to a JSON file${RESET}"; exit 1)
	@./bin/zeo ci usage record --runtime-root "$(CI_USAGE_ROOT)" --file "$(CI_USAGE_SNAPSHOT)"

ci-usage-show: ci-usage-build ## Show persisted CI usage receipts for one UTC day
	@test -n "$(CI_USAGE_DATE)" || (echo "${RED}Set CI_USAGE_DATE to YYYY-MM-DD${RESET}"; exit 1)
	@./bin/zeo ci usage show --runtime-root "$(CI_USAGE_ROOT)" --date "$(CI_USAGE_DATE)"

.PHONY: verify-go meeting-runtime-test
meeting-runtime-test: ## Verify meeting protocol, ledger, authority, replay, and Unix-socket API
	@go test -count=1 ./internal/meetings ./internal/service

verify-go: ## Go format, vet, race tests, and portable Unit 1 crash gate
	@echo "${BLUE}Running Go Unit 1 gate...${RESET}"
	@test -z "$$(gofmt -l cmd contracts internal)" || (echo "${RED}Go files require gofmt${RESET}"; gofmt -l cmd contracts internal; exit 1)
	@go vet ./...
	@go test -count=1 -race ./...
	@echo "${GREEN}=== make verify-go GREEN ===${RESET}"

.PHONY: go-unit1-gate
go-unit1-gate: verify-go ## Portable Unit 1 gate

.PHONY: go-unit1-gate-macos
go-unit1-gate-macos: build-go ## Real macOS launchd, UDS, permission, restart, and fencing gate
	@test "$$(uname -s)" = "Darwin" || (echo "${RED}go-unit1-gate-macos requires macOS${RESET}"; exit 1)
	@ZEO_RUN_LAUNCHD_TEST=1 ZEO_TEST_BINARY="$(REPO_ROOT)/bin/zeo" go test -count=1 -v ./internal/service/launchd -run TestRealLaunchdSmoke
	@echo "${GREEN}=== make go-unit1-gate-macos GREEN ===${RESET}"

.PHONY: verify-full
verify-full: ## Full gate: clean caches + fresh install + verify
	@echo "${BLUE}Running FULL verification (fresh install)...${RESET}"
	@$(MAKE) --no-print-directory clean-caches
	@$(MAKE) --no-print-directory setup
	@$(MAKE) --no-print-directory verify
	@echo ""
	@echo "${GREEN}=== make verify-full GREEN ===${RESET}"

.PHONY: format
format: ## Format code with ruff
	@echo "${BLUE}Formatting code with ruff...${RESET}"
	@if $(UV) run ruff --version >/dev/null 2>&1; then $(UV) run ruff format $(SRC) $(TESTS); $(UV) run ruff check --fix $(SRC) $(TESTS); else echo "${YELLOW}ruff not found, skipping format${RESET}"; fi

.PHONY: format-check
format-check: ## Check formatting only
	@echo "${BLUE}Checking formatting with ruff...${RESET}"
	@if $(UV) run ruff --version >/dev/null 2>&1; then $(UV) run ruff format --check $(SRC) $(TESTS); else echo "${YELLOW}ruff not found, skipping format-check${RESET}"; fi

.PHONY: lint
lint: ## Run ruff linter
	@echo "${BLUE}Running ruff linter...${RESET}"
	@if $(UV) run ruff --version >/dev/null 2>&1; then $(UV) run ruff check $(SRC) $(TESTS); else echo "${YELLOW}ruff not found, skipping lint${RESET}"; fi

.PHONY: typecheck
typecheck: ## Run mypy strict type checking
	@echo "${BLUE}Running mypy...${RESET}"
	@if $(UV) run mypy --version >/dev/null 2>&1; then $(UV) run mypy $(SRC); else echo "${YELLOW}mypy not found, skipping typecheck${RESET}"; fi

.PHONY: test
test: ## Run test suite via uv pytest
	@echo "${BLUE}Running pytest suite via uv...${RESET}"
	@$(UV) run pytest -q

.PHONY: dogfood
dogfood: ## Run zeo against sovereignagents sows repo
	@echo "${BLUE}Dogfooding zeo...${RESET}"
	@if [ -d "../sovereignagents-sows" ]; then $(UV) run zeo ../sovereignagents-sows; elif [ -d "../org" ]; then $(UV) run zeo ../org; else echo "${YELLOW}No target corpus found at ../sovereignagents-sows or ../org${RESET}"; fi

.PHONY: check-base-fresh
check-base-fresh: ## branch-gates (RULING-324): fail if HEAD's merge-base with origin/main is behind main's tip
	@$(UV) run zeo check-base-fresh .

.PHONY: install-tool
install-tool: ## Install zeo CLI globally via uv tool
	@echo "${BLUE}Installing zero-employee as global uv tool...${RESET}"
	@$(UV) tool install --force .
	@echo "${GREEN}✓ zeo installed as global uv tool${RESET}"

.PHONY: clean-caches
clean-caches: ## Clear test, lint, and Python bytecode caches
	@echo "${BLUE}Clearing caches...${RESET}"
	@rm -rf .coverage .mypy_cache .pytest_cache .ruff_cache
	@find . -type d -name "__pycache__" -not -path "./$(VENV_NAME)/*" -exec rm -rf {} + 2>/dev/null || true
	@find . -type f -name "*.pyc" -not -path "./$(VENV_NAME)/*" -delete 2>/dev/null || true
	@echo "${GREEN}✓ Caches cleared${RESET}"

.PHONY: clean
clean: clean-caches ## Remove build artifacts and caches
	@echo "${BLUE}Cleaning build artifacts...${RESET}"
	@rm -rf build/ dist/ *.egg-info src/*.egg-info
	@echo "${GREEN}✓ Clean complete${RESET}"

.PHONY: clean-all
clean-all: clean ## Remove build artifacts and virtual environment
	@echo "${BLUE}Removing virtual environment...${RESET}"
	@rm -rf $(VENV_NAME)
	@echo "${GREEN}✓ Clean all complete${RESET}"

.PHONY: verify-console
verify-console: ## Opt-in native Operator console feasibility and isolated real tmux proof
	@ZEO_RUN_CONSOLE_VIEW_TEST=1 go test -race -count=1 ./internal/consoleview ./internal/service
	@./app/ZEOPlayground/build-operator-console-v2.sh
	@swift test --package-path app/ConsoleRenderer -c release --disable-automatic-resolution
	@./app/ZEOPlayground/test-operator-console-v1.sh
~~~~

### Source: app/ConsoleRenderer/.gitignore

Commit: `019d9986dc78631e46e9d9cd0fe092b17b41fee2`. SHA-256: `acc718146d21aae829cba1761475e05de39d73209d83af2ab8487a74843cead0`. Complete file, 2 lines.

~~~~text
.build/
.swiftpm/
~~~~

### Source: app/ConsoleRenderer/Package.resolved

Commit: `019d9986dc78631e46e9d9cd0fe092b17b41fee2`. SHA-256: `c40c6de624e82a8c3ba97618836cd35de2b601678728230849a5ef446686cec3`. Complete file, 23 lines.

~~~~json
{
  "originHash" : "5256afbeb8b3b17d5f0f5161676a55c548e37779a84454a30c0144dbc2d0ed12",
  "pins" : [
    {
      "identity" : "swift-argument-parser",
      "kind" : "remoteSourceControl",
      "location" : "https://github.com/apple/swift-argument-parser",
      "state" : {
        "revision" : "6a52f3251125d74daf04fcbd5e6f08a75d074382",
        "version" : "1.8.2"
      }
    },
    {
      "identity" : "swiftterm",
      "kind" : "remoteSourceControl",
      "location" : "https://github.com/migueldeicaza/SwiftTerm.git",
      "state" : {
        "revision" : "5d14406844143538cd8f8851d2d8a67c1fe443e5"
      }
    }
  ],
  "version" : 3
}
~~~~

### Source: app/ConsoleRenderer/Package.swift

Commit: `019d9986dc78631e46e9d9cd0fe092b17b41fee2`. SHA-256: `a504d447598d71ac84a04bd1983cffe1782527bbf6dc8f5ee4092ce73d75e6bf`. Complete file, 18 lines.

~~~~swift
// swift-tools-version:6.0
import PackageDescription

let package = Package(
    name: "ZEOConsoleRenderer",
    platforms: [.macOS(.v14)],
    products: [.library(name: "ZEOConsoleRenderer", type: .dynamic, targets: ["ZEOConsoleRenderer"])],
    dependencies: [
        .package(url: "https://github.com/migueldeicaza/SwiftTerm.git",
                 revision: "5d14406844143538cd8f8851d2d8a67c1fe443e5")
    ],
    targets: [.target(name: "ZEOConsoleRenderer", dependencies: [
        .product(name: "SwiftTerm", package: "SwiftTerm")
    ]), .testTarget(name: "ConsoleRendererTests", dependencies: ["ZEOConsoleRenderer",
        .product(name: "SwiftTerm", package: "SwiftTerm")
    ])],
    swiftLanguageModes: [.v5]
)
~~~~

### Source: app/ConsoleRenderer/Sources/ZEOConsoleRenderer/ConsoleScreen.swift

Commit: `019d9986dc78631e46e9d9cd0fe092b17b41fee2`. SHA-256: `a7b24ef4174aeb33fb295ffdf7c3778cd0b3a715d2b3c5052731be3ea7415c0b`. Complete file, 52 lines.

~~~~swift
import AppKit
import SwiftTerm

/// Render snapshots only. All terminal-originated effects and input are denied.
public final class ConsoleScreen: NSView, TerminalViewDelegate {
    private let terminal = TerminalView(frame: .zero, font: .monospacedSystemFont(ofSize: 13, weight: .regular))
    private var lastScreen = Data()
    private var lastColumns = 0
    private var lastRows = 0

    public override init(frame: NSRect) {
        super.init(frame: frame)
        terminal.terminalDelegate = self
        addSubview(terminal)
    }
    required init?(coder: NSCoder) { nil }

    public override func layout() {
        super.layout()
        terminal.frame = bounds
        if lastColumns > 0, lastRows > 0 {
            terminal.getTerminal().resize(cols: lastColumns, rows: lastRows)
        }
    }

    public func display(screen: Data, columns: Int, rows: Int, cursorX: Int, cursorY: Int) {
        guard screen != lastScreen || columns != lastColumns || rows != lastRows else { return }
        lastScreen = screen
        lastColumns = columns
        lastRows = rows
        terminal.getTerminal().resize(cols: columns, rows: rows)
        // Reset local state: snapshots are observations, not a lossless stream.
        // Do not accumulate repeated snapshots as fictitious scrollback.
        let reset = Array("\u{1b}c\u{1b}[?25l".utf8)
        terminal.feed(byteArray: reset[...])
        // tmux returns LF-separated rows, whereas a terminal LF preserves column.
        let normalized = Array(String(decoding: screen.last == 10 ? Data(screen.dropLast()) : screen, as: UTF8.self).replacingOccurrences(of: "\n", with: "\r\n").utf8)
        terminal.feed(byteArray: normalized[...])
    }

    public func sizeChanged(source: TerminalView, newCols: Int, newRows: Int) {}
    public func setTerminalTitle(source: TerminalView, title: String) {}
    public func hostCurrentDirectoryUpdate(source: TerminalView, directory: String?) {}
    public func send(source: TerminalView, data: ArraySlice<UInt8>) {}
    public func scrolled(source: TerminalView, position: Double) {}
    public func requestOpenLink(source: TerminalView, link: String, params: [String: String]) {}
    public func bell(source: TerminalView) {}
    public func clipboardCopy(source: TerminalView, content: Data) {}
    public func clipboardRead(source: TerminalView) -> Data? { nil }
    public func iTermContent(source: TerminalView, content: ArraySlice<UInt8>) {}
    public func rangeChanged(source: TerminalView, startY: Int, endY: Int) {}
}
~~~~

### Source: app/ConsoleRenderer/Tests/ConsoleRendererTests/EffectsTests.swift

Commit: `019d9986dc78631e46e9d9cd0fe092b17b41fee2`. SHA-256: `d18255d1869b9664163ad74dc042a5527bb482990c7d7f327fcb139b5d0baeb5`. Complete file, 47 lines.

~~~~swift
import AppKit
import XCTest
import SwiftTerm
import ZEOConsoleRenderer

@MainActor
final class EffectsTests: XCTestCase {
    func testHostileBytesReachCallbacksButCannotChangeClipboard() {
        _ = NSApplication.shared
        let bytes = Array("\u{1b}]52;c;Y2FuYXJ5\u{7}\u{1b}]52;c;?\u{7}\u{1b}[6n\u{7}".utf8)
        let probe = EffectProbe()
        let terminal = TerminalView(frame: NSRect(x: 0, y: 0, width: 800, height: 400))
        terminal.terminalDelegate = probe
        terminal.feed(byteArray: bytes[...])
        XCTAssertGreaterThan(probe.copies, 0, "fixture must exercise OSC clipboard callback")
        XCTAssertGreaterThan(probe.sends, 0, "fixture must exercise terminal reply callback")
        XCTAssertGreaterThan(probe.bells, 0, "fixture must exercise bell callback")
        let board = NSPasteboard.general
        let before = board.changeCount
        let screen = ConsoleScreen(frame: terminal.frame)
        screen.display(screen: Data(bytes), columns: 80, rows: 24, cursorX: 0, cursorY: 0)
        XCTAssertEqual(board.changeCount, before)
        XCTAssertNil(screen.clipboardRead(source: terminal))
        // Exercise delegated interaction callbacks as well as terminal bytes.
        screen.send(source: terminal, data: bytes[...])
        screen.requestOpenLink(source: terminal, link: "https://example.invalid/console-canary", params: [:])
        screen.iTermContent(source: terminal, content: bytes[...])
        XCTAssertEqual(board.changeCount, before)
    }
}

private final class EffectProbe: TerminalViewDelegate {
    var copies = 0
    var sends = 0
    var bells = 0
    func sizeChanged(source: TerminalView, newCols: Int, newRows: Int) {}
    func setTerminalTitle(source: TerminalView, title: String) {}
    func hostCurrentDirectoryUpdate(source: TerminalView, directory: String?) {}
    func send(source: TerminalView, data: ArraySlice<UInt8>) { sends += 1 }
    func scrolled(source: TerminalView, position: Double) {}
    func requestOpenLink(source: TerminalView, link: String, params: [String: String]) {}
    func bell(source: TerminalView) { bells += 1 }
    func clipboardCopy(source: TerminalView, content: Data) { copies += 1 }
    func clipboardRead(source: TerminalView) -> Data? { nil }
    func iTermContent(source: TerminalView, content: ArraySlice<UInt8>) {}
    func rangeChanged(source: TerminalView, startY: Int, endY: Int) {}
}
~~~~

### Source: app/ZEOPlayground/OperatorConsole.swift

Commit: `019d9986dc78631e46e9d9cd0fe092b17b41fee2`. SHA-256: `6a8b20e21b80379e7f37a1f67a7aaafdf44972014b811d52709fe1d096f13600`. Complete file, 263 lines.

~~~~swift
#if ZEO_OPERATOR_CONSOLE
import SwiftUI
import AppKit
import Darwin
import ZEOConsoleRenderer

struct ConsoleSeat: Decodable, Identifiable, Sendable {
    let id: String
    let organization: String
    let project: String
    let seat: String
    let expires_at: String
    let access: String
}

struct ConsoleSnapshot: Decodable, Sendable {
    let id: String
    let observed_at: String
    let columns: Int
    let rows: Int
    let cursor_x: Int
    let cursor_y: Int
    let screen: Data
}

enum ConsoleSocket {
    struct Failure: Error, LocalizedError {
        let message: String
        var code: String = ""
        var errorDescription: String? { message }
    }

    /// A local Unix socket only. The selected runtime is in the same-user trust
    /// domain. This does not authenticate a human or grant organizational access.
    static func call<T: Decodable & Sendable>(_ socketPath: String, method: String,
                                              id: String? = nil) throws -> T {
        let fd = Darwin.socket(AF_UNIX, SOCK_STREAM, 0)
        guard fd >= 0 else { throw Failure(message: "Cannot open the runtime connection.") }
        defer { Darwin.close(fd) }
        var timeout = timeval(tv_sec: 3, tv_usec: 0)
        var one: Int32 = 1
        setsockopt(fd, SOL_SOCKET, SO_RCVTIMEO, &timeout, socklen_t(MemoryLayout.size(ofValue: timeout)))
        setsockopt(fd, SOL_SOCKET, SO_SNDTIMEO, &timeout, socklen_t(MemoryLayout.size(ofValue: timeout)))
        setsockopt(fd, SOL_SOCKET, SO_NOSIGPIPE, &one, socklen_t(MemoryLayout.size(ofValue: one)))
        var address = sockaddr_un()
        address.sun_family = sa_family_t(AF_UNIX)
        address.sun_len = UInt8(MemoryLayout<sockaddr_un>.size)
        let path = Array(socketPath.utf8) + [0]
        guard path.count <= MemoryLayout.size(ofValue: address.sun_path) else {
            throw Failure(message: "The runtime socket path is too long.")
        }
        withUnsafeMutableBytes(of: &address.sun_path) { $0.copyBytes(from: path) }
        let connected = withUnsafePointer(to: &address) {
            $0.withMemoryRebound(to: sockaddr.self, capacity: 1) {
                Darwin.connect(fd, $0, socklen_t(MemoryLayout<sockaddr_un>.size))
            }
        }
        guard connected == 0 else { throw Failure(message: "Runtime unavailable. Reconnect when it is running.") }
        var uid: uid_t = 0
        var gid: gid_t = 0
        guard getpeereid(fd, &uid, &gid) == 0, uid == getuid() else {
            throw Failure(message: "Runtime belongs to a different local user.")
        }
        let requestID = UUID().uuidString
        let params: [String: String] = id.map { ["id": $0] } ?? [:]
        let body = try JSONSerialization.data(withJSONObject: [
            "api_version": 1, "request_id": requestID, "method": method, "params": params
        ])
        var length = UInt32(body.count).bigEndian
        var packet = withUnsafeBytes(of: &length) { Data($0) }
        packet.append(body)
        try packet.withUnsafeBytes { raw in
            var offset = 0
            while offset < raw.count {
                let written = Darwin.write(fd, raw.baseAddress!.advanced(by: offset), raw.count - offset)
                if written < 0 && errno == EINTR { continue }
                guard written > 0 else { throw Failure(message: "Runtime connection interrupted.") }
                offset += written
            }
        }
        func read(_ count: Int) throws -> Data {
            var bytes = [UInt8](repeating: 0, count: count)
            try bytes.withUnsafeMutableBytes { raw in
                var offset = 0
                while offset < count {
                    let received = Darwin.read(fd, raw.baseAddress!.advanced(by: offset), count - offset)
                    if received < 0 && errno == EINTR { continue }
                    guard received > 0 else { throw Failure(message: "Runtime connection interrupted.") }
                    offset += received
                }
            }
            return Data(bytes)
        }
        let header = try read(4)
        let size = header.reduce(0) { ($0 << 8) | Int($1) }
        guard size > 0 && size <= 1 << 20 else { throw Failure(message: "Runtime response exceeded its limit.") }
        let data = try read(size)
        guard let envelope = try JSONSerialization.jsonObject(with: data) as? [String: Any],
              envelope["api_version"] as? Int == 1, envelope["request_id"] as? String == requestID else {
            throw Failure(message: "Runtime response did not match this request.")
        }
        if let error = envelope["error"] as? [String: String] {
            let detail = error["message"] ?? ""
            let explanation: String
            switch detail {
            case "console.endpoint_changed": explanation = "The admitted process changed. Its replacement is not admitted to this view."
            case "console.admission_expired": explanation = "This console's viewing permission has expired."
            case "console.admission_changed", "console.admission_unavailable": explanation = "This console's admission was withdrawn or changed."
            case "console.geometry_changed": explanation = "The pane is resizing. Waiting for a stable screen…"
            case "console.unsafe_store", "console.invalid_admission": explanation = "The runtime console configuration needs repair."
            default: explanation = "This console is unavailable. Check its admission and reconnect."
            }
            throw Failure(message: explanation, code: detail)
        }
        guard let result = envelope["result"] else { throw Failure(message: "Runtime response is incomplete.") }
        return try JSONDecoder().decode(T.self, from: JSONSerialization.data(withJSONObject: result))
    }
}

@MainActor
struct OperatorConsoleWindow: View {
    @AppStorage("operatorConsoleRuntimeRoot") private var root = ""
    @State private var seats: [ConsoleSeat] = []
    @State private var selected: String?
    @State private var snapshot: ConsoleSnapshot?
    @State private var message = "Choose an explicitly configured runtime folder."
    @State private var revision = UUID()
    @State private var paused = false

    private var socketPath: String { root + "/service/zeo.sock" }

    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Text("Operator consoles").font(.headline)
                Text("Read-only feasibility").foregroundStyle(.secondary)
                Spacer()
                Button("Choose Runtime…", action: chooseRuntime)
                Button("Reconnect") { revision = UUID() }
            }.padding()
            HSplitView {
                List(seats, selection: $selected) { seat in
                    VStack(alignment: .leading) {
                        Text(seat.seat).font(.headline)
                        Text("\(seat.organization) / \(seat.project)").font(.caption)
                        Text(String(seat.id.suffix(8))).font(.caption2).foregroundStyle(.secondary)
                    }.tag(seat.id)
                }.frame(minWidth: 210, idealWidth: 240)
                VStack(alignment: .leading) {
                    if let snapshot {
                        ConsoleScreenView(snapshot: snapshot)
                            .accessibilityLabel("Read-only terminal snapshot")
                        HStack {
                            Text("Observed \(snapshot.observed_at) · \(snapshot.columns) × \(snapshot.rows)")
                            Spacer()
                            Toggle("Pause updates to select text", isOn: $paused)
                        }.font(.caption)
                    } else {
                        ContentUnavailableView("No console displayed", systemImage: "terminal",
                                               description: Text(message))
                    }
                }.padding(12).frame(minWidth: 550)
            }
            HStack {
                Text(message)
                Spacer()
                Text("Operator-configured viewing · Input disabled · Authority unverified")
            }.font(.caption).foregroundStyle(.secondary).padding()
        }
        .frame(minWidth: 850, minHeight: 550)
        .task(id: root + revision.uuidString) {
            snapshot = nil; seats = []; selected = nil
            guard !root.isEmpty else { return }
            let socket = socketPath
            while !Task.isCancelled {
                do {
                    let loaded: [ConsoleSeat] = try await Task.detached {
                        try ConsoleSocket.call(socket, method: "console.list")
                    }.value
                    guard !Task.isCancelled else { return }
                    seats = loaded
                    if let id = selected, !seats.contains(where: { $0.id == id }) {
                        snapshot = nil
                        selected = nil
                    }
                    // Do not silently move to another actor when admission ends.
                    if seats.isEmpty { message = "No admitted panes. Unmapped and expired panes are hidden." }
                    else if selected == nil { message = "Select an admitted seat." }
                    try await Task.sleep(for: .seconds(3))
                } catch {
                    guard !Task.isCancelled else { return }
                    seats = []; selected = nil; snapshot = nil
                    message = error.localizedDescription
                    return
                }
            }
        }
        .task(id: (selected ?? "") + root + revision.uuidString) {
            snapshot = nil; paused = false
            guard let id = selected else { return }
            let socket = socketPath
            while !Task.isCancelled {
                do {
                    let observed: ConsoleSnapshot = try await Task.detached {
                        try ConsoleSocket.call(socket, method: "console.snapshot", id: id)
                    }.value
                    guard !Task.isCancelled, selected == id, observed.id == id else { return }
                    guard observed.columns > 0, observed.columns <= 1000, observed.rows > 0,
                          observed.rows <= 500, observed.screen.count <= 256 << 10 else {
                        throw ConsoleSocket.Failure(message: "Console observation exceeded its limits.")
                    }
                    if !paused { snapshot = observed }
                    message = paused ? "Display paused. Admission is still checked." : "Screen snapshots only; closing this window leaves the actor running."
                    try await Task.sleep(for: .seconds(1))
                } catch {
                    guard !Task.isCancelled else { return }
                    snapshot = nil
                    message = error.localizedDescription
                    if let failure = error as? ConsoleSocket.Failure,
                       failure.code == "console.geometry_changed" {
                        // Clear the mismatched frame. Retry only this transient
                        // condition; every retry repeats full admission checks.
                        try? await Task.sleep(for: .seconds(1))
                        continue
                    }
                    return // No silent successor attachment or indefinite stale display.
                }
            }
        }
    }

    private func chooseRuntime() {
        let panel = NSOpenPanel()
        panel.canChooseDirectories = true
        panel.canChooseFiles = false
        panel.allowsMultipleSelection = false
        panel.message = "Choose the runtime folder containing service/zeo.sock and its explicit console admissions."
        if panel.runModal() == .OK, let url = panel.url {
            root = url.resolvingSymlinksInPath().path
            revision = UUID()
        }
    }
}

private struct ConsoleScreenView: NSViewRepresentable {
    let snapshot: ConsoleSnapshot
    func makeNSView(context: Context) -> ConsoleScreen { ConsoleScreen(frame: .zero) }
    func updateNSView(_ view: ConsoleScreen, context: Context) {
        view.display(screen: snapshot.screen, columns: snapshot.columns, rows: snapshot.rows,
                     cursorX: snapshot.cursor_x, cursorY: snapshot.cursor_y)
    }
}

struct OperatorConsoleCommands: Commands {
    @Environment(\.openWindow) private var openWindow
    var body: some Commands {
        CommandMenu("Operator") {
            Button("Open Consoles") { openWindow(id: "operator-consoles") }
                .keyboardShortcut("k", modifiers: [.command, .shift])
        }
    }
}
#endif
~~~~

### Source: app/ZEOPlayground/ZEOPlaygroundApp.swift

Commit: `019d9986dc78631e46e9d9cd0fe092b17b41fee2`. SHA-256: `679f859a297d8292206f8874d3b104305e4805a04845bfe88df474bc56580e42`. Complete file, 94 lines.

~~~~swift
import SwiftUI

// A0-P / BUILD-1 — learning instrumentation, NOT product.
//
// NON-PRECEDENT (refusals 41-43): parses no zeo.surface-spec/v1 or
// zeo.surface-moment/v1 bytes; claims no component-registry conformance;
// uncitable as precedent. No protocol decoder exists in this target.
//
// No network or credential. Voice notes and meeting transcripts persist only
// as ordinary local files under the person's Documents/ZEO folder.

@main
@MainActor
struct ZEOPlaygroundApp: App {
    @StateObject private var meeting: MeetingCapture
    @StateObject private var meetingNotes: MeetingNotesLibrary
    @StateObject private var firstRun: FirstRunStore
    @State private var launchAction: FirstMeetingAction?

    init() {
        let store = MeetingStore()
        _meeting = StateObject(wrappedValue: MeetingCapture(store: store))
        _meetingNotes = StateObject(wrappedValue: MeetingNotesLibrary(meetingStore: store))
        _firstRun = StateObject(wrappedValue: FirstRunStore())
    }

    var body: some Scene {
#if ZEO_OPERATOR_CONSOLE
        Window("Operator consoles", id: "operator-consoles") {
            OperatorConsoleWindow()
        }.defaultSize(width: 1100, height: 720)
#endif
        // VQ-1 §2: the 13-inch MacBook window (1280×800 point size) is the
        // proof surface — the hero sequence must compose there, not merely
        // at whatever size .contentSize happens to shrink-wrap to. The
        // window still resizes freely (minWidth/minHeight keep it usable
        // smaller), but it now OPENS at the actual proof size instead of
        // opening at content-fit and leaving the 1280×800 claim unverified.
        WindowGroup("ZEO", id: "main") {
            ZEOAppRoot(
                firstRun: firstRun,
                meeting: meeting,
                meetingNotes: meetingNotes,
                launchAction: $launchAction
            )
                .frame(minWidth: 620, minHeight: 680)
                .frame(idealWidth: 1280, idealHeight: 800)
        }
        .windowResizability(.contentSize)
        .defaultSize(width: 1280, height: 800)
        .commands {
#if ZEO_OPERATOR_CONSOLE
            OperatorConsoleCommands()
#endif
            CommandMenu("Meeting") {
                Button("Record a Meeting") {
                    NotificationCenter.default.post(name: .zeoRecordMeeting, object: nil)
                }
                .keyboardShortcut("r", modifiers: [.command, .shift])
                Button("Import Recording…") {
                    NotificationCenter.default.post(name: .zeoImportRecording, object: nil)
                }
                .keyboardShortcut("o", modifiers: [.command])
                Divider()
                Button("Speak to Zeo") {
                    NotificationCenter.default.post(name: .zeoSpeak, object: nil)
                }
                .keyboardShortcut("z", modifiers: [.command, .shift])
            }
        }
    }
}

@MainActor
private struct ZEOAppRoot: View {
    @ObservedObject var firstRun: FirstRunStore
    @ObservedObject var meeting: MeetingCapture
    @ObservedObject var meetingNotes: MeetingNotesLibrary
    @Binding var launchAction: FirstMeetingAction?

    var body: some View {
        if firstRun.isComplete {
            MeetingWorkspace(
                capture: meeting,
                library: meetingNotes,
                launchAction: $launchAction
            )
        } else {
            FirstRunView(store: firstRun) { action in
                launchAction = action
            }
        }
    }
}
~~~~

### Source: app/ZEOPlayground/build-operator-console-v1.sh

Commit: `019d9986dc78631e46e9d9cd0fe092b17b41fee2`. SHA-256: `b0d4974ebf34d97d14cf0281e94306da86a40f8248d70a3b8285fbb861f8b718`. Complete file, 30 lines.

~~~~bash
#!/bin/bash
# Console feasibility build. Keeps the ordinary app and its build path intact.
set -euo pipefail
cd "$(dirname "$0")/../.."
NO_LAUNCH=1 ./app/ZEOPlayground/build-playground.sh
swift build --package-path app/ConsoleRenderer -c release --product ZEOConsoleRenderer --disable-automatic-resolution
renderer="$(swift build --package-path app/ConsoleRenderer -c release --show-bin-path)"
operator_app="app/build/ZEOOperator.app"
rm -rf "$operator_app"
cp -R app/build/ZEOPlayground.app "$operator_app"
mkdir -p "$operator_app/Contents/Frameworks" "$operator_app/Contents/Resources/ThirdPartyLicenses"
cp "$renderer/libZEOConsoleRenderer.dylib" "$operator_app/Contents/Frameworks/"
cp -R "$renderer/SwiftTerm_SwiftTerm.bundle" "$operator_app/"
cp app/ConsoleRenderer/.build/checkouts/SwiftTerm/LICENSE "$operator_app/Contents/Resources/ThirdPartyLicenses/SwiftTerm-MIT.txt"
swiftc -O -warnings-as-errors -D ZEO_OPERATOR_CONSOLE \
  -target arm64-apple-macos14.0 \
  -I "$renderer/Modules" -L "$renderer" -lZEOConsoleRenderer \
  -Xlinker -rpath -Xlinker @executable_path/../Frameworks \
  -framework SwiftUI -framework AppKit -framework AVFoundation -framework Speech \
  -framework ScreenCaptureKit -framework CoreMedia -framework CryptoKit \
  -o "$operator_app/Contents/MacOS/ZEOPlayground" \
  app/ZEOPlayground/*.swift app/ZEOPlayground/Experience/*.swift \
  app/ZEOPlayground/Voice/*.swift app/ZEOPlayground/Meeting/*.swift
/usr/libexec/PlistBuddy -c 'Set :CFBundleIdentifier org.zeroemployee.zeo.operator-feasibility' "$operator_app/Contents/Info.plist"
/usr/libexec/PlistBuddy -c 'Set :CFBundleName ZEO Operator' "$operator_app/Contents/Info.plist"
/usr/libexec/PlistBuddy -c 'Set :CFBundleDisplayName ZEO Operator' "$operator_app/Contents/Info.plist"
codesign --force --sign - "$operator_app/Contents/Frameworks/libZEOConsoleRenderer.dylib"
codesign --force --sign - --entitlements app/ZEOPlayground/ZEOPlayground.entitlements "$operator_app"
codesign --verify --deep --strict "$operator_app"
echo "Built: $operator_app — Operator > Open Consoles. Read-only snapshots."
~~~~

### Source: app/ZEOPlayground/build-operator-console-v2.sh

Commit: `019d9986dc78631e46e9d9cd0fe092b17b41fee2`. SHA-256: `1a8efeacedc767fcc9d77e33237f2373b12ef90ff80d25717a06a93ffdb0b0e5`. Complete file, 32 lines.

~~~~bash
#!/bin/bash
# Console feasibility build, v2: resources belong under Contents/Resources.
# Supersedes v1, whose root resource placement failed macOS signing.
# The wrapper uses CoreText; the optional upstream Metal renderer is not enabled.
set -euo pipefail
cd "$(dirname "$0")/../.."
NO_LAUNCH=1 ./app/ZEOPlayground/build-playground.sh
swift build --package-path app/ConsoleRenderer -c release --product ZEOConsoleRenderer --disable-automatic-resolution
renderer="$(swift build --package-path app/ConsoleRenderer -c release --show-bin-path)"
operator_app="app/build/ZEOOperator.app"
rm -rf "$operator_app"
cp -R app/build/ZEOPlayground.app "$operator_app"
mkdir -p "$operator_app/Contents/Frameworks" "$operator_app/Contents/Resources/ThirdPartyLicenses"
cp "$renderer/libZEOConsoleRenderer.dylib" "$operator_app/Contents/Frameworks/"
cp -R "$renderer/SwiftTerm_SwiftTerm.bundle" "$operator_app/Contents/Resources/"
cp app/ConsoleRenderer/.build/checkouts/SwiftTerm/LICENSE "$operator_app/Contents/Resources/ThirdPartyLicenses/SwiftTerm-MIT.txt"
swiftc -O -warnings-as-errors -D ZEO_OPERATOR_CONSOLE \
  -target arm64-apple-macos14.0 \
  -I "$renderer/Modules" -L "$renderer" -lZEOConsoleRenderer \
  -Xlinker -rpath -Xlinker @executable_path/../Frameworks \
  -framework SwiftUI -framework AppKit -framework AVFoundation -framework Speech \
  -framework ScreenCaptureKit -framework CoreMedia -framework CryptoKit \
  -o "$operator_app/Contents/MacOS/ZEOPlayground" \
  app/ZEOPlayground/*.swift app/ZEOPlayground/Experience/*.swift \
  app/ZEOPlayground/Voice/*.swift app/ZEOPlayground/Meeting/*.swift
/usr/libexec/PlistBuddy -c 'Set :CFBundleIdentifier org.zeroemployee.zeo.operator-feasibility' "$operator_app/Contents/Info.plist"
/usr/libexec/PlistBuddy -c 'Set :CFBundleName ZEO Operator' "$operator_app/Contents/Info.plist"
/usr/libexec/PlistBuddy -c 'Set :CFBundleDisplayName ZEO Operator' "$operator_app/Contents/Info.plist"
codesign --force --sign - "$operator_app/Contents/Frameworks/libZEOConsoleRenderer.dylib"
codesign --force --sign - --entitlements app/ZEOPlayground/ZEOPlayground.entitlements "$operator_app"
codesign --verify --deep --strict "$operator_app"
echo "Built: $operator_app — Operator > Open Consoles. Read-only snapshots."
~~~~

### Source: app/ZEOPlayground/test-operator-console-v1.sh

Commit: `019d9986dc78631e46e9d9cd0fe092b17b41fee2`. SHA-256: `7ea0cacd448abdd451b87c5563229da9dedfdfbf83c19f68e276686a5e71cd35`. Complete file, 57 lines.

~~~~bash
#!/bin/bash
# Full native socket/renderer smoke against a disposable, synthetic tmux server.
set -euo pipefail
cd "$(dirname "$0")/../.."
mkdir -p build/console-feasibility
go build -o build/console-feasibility/zeo ./cmd/zeo
renderer="$(swift build --package-path app/ConsoleRenderer -c release --show-bin-path)"
swiftc -parse-as-library -D ZEO_OPERATOR_CONSOLE -warnings-as-errors \
  -target arm64-apple-macos14.0 \
  -I "$renderer/Modules" -L "$renderer" -lZEOConsoleRenderer \
  -Xlinker -rpath -Xlinker "$renderer" \
  -framework SwiftUI -framework AppKit \
  app/ZEOPlayground/OperatorConsole.swift app/ZEOPlaygroundTests/ConsoleSocketSmoke.swift \
  -o build/console-feasibility/native-smoke
python3 - <<'PY'
import datetime, json, os, pathlib, shutil, subprocess, tempfile, time
repo = pathlib.Path.cwd()
binary = repo / 'build/console-feasibility/zeo'
tmux = shutil.which('tmux')
assert tmux, 'tmux required'
with tempfile.TemporaryDirectory(prefix='zeo-view-native-', dir='/tmp') as scratch:
    root = pathlib.Path(scratch).resolve()
    socket = str(root / 'tmux.sock')
    server_identity = None
    runtime = None
    def run(*args):
        return subprocess.check_output([tmux, '-S', socket, '-f', '/dev/null', *args], text=True).strip()
    try:
        pane = run('new-session', '-d', '-s', 'fixture', '-x', '100', '-y', '32', '-P', '-F', '#{pane_id}',
                   '/bin/sh', '-c', "printf '\033[32mADMITTED-CANARY λ\033[0m\\nNative ZEO console feasibility\\nSynthetic data only. Input disabled.\\n'; exec /bin/sleep 120")
        server_identity = run('display-message', '-p', '#{pid}:#{start_time}')
        run('split-window', '-d', '-t', pane, '/bin/sh', '-c', "printf 'UNMAPPED-SECRET\\n'; exec /bin/sleep 120")
        time.sleep(0.1)
        expires = (datetime.datetime.now(datetime.timezone.utc) + datetime.timedelta(minutes=10)).isoformat(timespec='seconds')
        admission = subprocess.check_output([str(binary), 'console-view', 'admit', '--runtime-root', str(root),
            '--tmux', tmux, '--socket', socket, '--pane', pane, '--organization', 'synthetic-org',
            '--project', 'console-feasibility', '--seat', 'Synthetic seat', '--evidence', 'owned fixture',
            '--entitlement', 'owned synthetic data', '--expires', expires], text=True)
        assert json.loads(admission)['pane'] == pane
        with (repo/'build/console-feasibility/runtime.log').open('w') as log:
            runtime = subprocess.Popen([str(binary), 'daemon', 'run', '--runtime-root', str(root)], stdout=log, stderr=log)
            for _ in range(100):
                if (root/'service/zeo.sock').exists(): break
                assert runtime.poll() is None, 'runtime stopped during startup'
                time.sleep(0.05)
            else: raise AssertionError('runtime socket did not appear')
            subprocess.run([str(repo/'build/console-feasibility/native-smoke'), str(root/'service/zeo.sock'),
                            str(repo/'build/console-feasibility/native.png')], check=True, timeout=20)
            runtime.terminate(); runtime.wait(timeout=10); runtime=None
        assert run('display-message', '-p', '-t', pane, '#{pane_dead}') == '0', 'runtime shutdown killed actor'
        print('PASS native transport and runtime shutdown preserve test actor')
    finally:
        if runtime is not None:
            runtime.terminate(); runtime.wait(timeout=10)
        if server_identity is not None and run('display-message', '-p', '#{pid}:#{start_time}') == server_identity:
            run('kill-server')
PY
~~~~

### Source: app/ZEOPlayground/test-real-console-read-v1.sh

Commit: `019d9986dc78631e46e9d9cd0fe092b17b41fee2`. SHA-256: `dafab78c4604d56b3457a22e69ce61d230f11a7f12e6472e5197515c82c843a6`. Complete file, 14 lines.

~~~~bash
#!/bin/bash
# Explicitly selected one-seat read trial; never admit or send input here.
set -euo pipefail
cd "$(dirname "$0")/../.."
[[ $# == 3 ]] || { echo "usage: $0 SOCKET ADMISSION_ID PRIVATE_PNG" >&2; exit 2; }
renderer="$(swift build --package-path app/ConsoleRenderer -c release --show-bin-path)"
swiftc -parse-as-library -D ZEO_OPERATOR_CONSOLE -warnings-as-errors \
  -target arm64-apple-macos14.0 \
  -I "$renderer/Modules" -L "$renderer" -lZEOConsoleRenderer \
  -Xlinker -rpath -Xlinker "$renderer" \
  -framework SwiftUI -framework AppKit -framework CryptoKit \
  app/ZEOPlayground/OperatorConsole.swift app/ZEOPlaygroundTests/ConsoleRealRead.swift \
  -o build/console-feasibility/real-read
build/console-feasibility/real-read "$1" "$2" "$3"
~~~~

### Source: app/ZEOPlaygroundTests/ConsoleRealRead.swift

Commit: `019d9986dc78631e46e9d9cd0fe092b17b41fee2`. SHA-256: `6adca4a21705cc2751d90d81ffbb3378408f54f9ab7f8c68ea8dee961d897803`. Complete file, 42 lines.

~~~~swift
#if ZEO_OPERATOR_CONSOLE
import Foundation
import AppKit
import CryptoKit
import ZEOConsoleRenderer

@main
struct ConsoleRealRead {
    @MainActor
    static func main() throws {
        guard CommandLine.arguments.count == 4 else { fatalError("socket, admission ID and private PNG destination required") }
        let socket = CommandLine.arguments[1], id = CommandLine.arguments[2]
        let rows: [ConsoleSeat] = try ConsoleSocket.call(socket, method: "console.list")
        guard rows.count == 1, rows[0].id == id else { fatalError("trial requires exactly one explicitly selected admission") }
        _ = NSApplication.shared
        let window = NSWindow(contentRect: NSRect(x: 0, y: 0, width: 1400, height: 900),
                              styleMask: [.titled], backing: .buffered, defer: false)
        window.title = "ZEO real-seat read-only trial — authority unverified"
        let view = ConsoleScreen(frame: NSRect(x: 0, y: 0, width: 1400, height: 900))
        window.contentView = view
        window.orderFront(nil)
        view.layoutSubtreeIfNeeded()
        var hashes = Set<String>()
        for _ in 0..<10 {
            let snapshot: ConsoleSnapshot = try ConsoleSocket.call(socket, method: "console.snapshot", id: id)
            guard snapshot.id == id, !snapshot.screen.isEmpty else { fatalError("wrong or empty frame") }
            hashes.insert(SHA256.hash(data: snapshot.screen).map { String(format: "%02x", $0) }.joined())
            view.display(screen: snapshot.screen, columns: snapshot.columns, rows: snapshot.rows,
                         cursorX: snapshot.cursor_x, cursorY: snapshot.cursor_y)
            RunLoop.current.run(until: Date().addingTimeInterval(1))
        }
        guard let bitmap = view.bitmapImageRepForCachingDisplay(in: view.bounds) else { fatalError("no render") }
        view.cacheDisplay(in: view.bounds, to: bitmap)
        guard let png = bitmap.representation(using: .png, properties: [:]) else { fatalError("no PNG") }
        let destination = URL(fileURLWithPath: CommandLine.arguments[3])
        try png.write(to: destination, options: .atomic)
        try FileManager.default.setAttributes([.posixPermissions: 0o600], ofItemAtPath: destination.path)
        window.orderOut(nil)
        print("PASS real admitted seat: 10 native socket/render observations; distinct frames=\(hashes.count); no input; perceptual verdict pending")
    }
}
#endif
~~~~

### Source: app/ZEOPlaygroundTests/ConsoleSocketSmoke.swift

Commit: `019d9986dc78631e46e9d9cd0fe092b17b41fee2`. SHA-256: `58910bab3b459e9ec9f912ffd190d508978afb01da4ce9b77578313b7c77c0c3`. Complete file, 39 lines.

~~~~swift
#if ZEO_OPERATOR_CONSOLE
import Foundation
import AppKit
import ZEOConsoleRenderer

@main
struct ConsoleSocketSmoke {
    @MainActor
    static func main() throws {
        guard CommandLine.arguments.count == 3 else { fatalError("socket and PNG destination required") }
        let socket = CommandLine.arguments[1]
        let rows: [ConsoleSeat] = try ConsoleSocket.call(socket, method: "console.list")
        guard rows.count == 1, let row = rows.first, row.organization == "synthetic-org" else {
            fatalError("native client did not read the runtime-owned admission")
        }
        let snapshot: ConsoleSnapshot = try ConsoleSocket.call(socket, method: "console.snapshot", id: row.id)
        let text = String(decoding: snapshot.screen, as: UTF8.self)
        guard snapshot.id == row.id, text.contains("ADMITTED-CANARY"), text.contains("λ"), !text.contains("UNMAPPED-SECRET") else {
            fatalError("native socket crossed pane scope or lost UTF-8")
        }
        _ = NSApplication.shared
        let window = NSWindow(contentRect: NSRect(x: 0, y: 0, width: 1000, height: 600),
                              styleMask: [.titled], backing: .buffered, defer: false)
        let view = ConsoleScreen(frame: NSRect(x: 0, y: 0, width: 1000, height: 600))
        window.contentView = view
        window.orderFront(nil)
        view.layoutSubtreeIfNeeded()
        view.display(screen: snapshot.screen, columns: snapshot.columns, rows: snapshot.rows,
                     cursorX: snapshot.cursor_x, cursorY: snapshot.cursor_y)
        RunLoop.current.run(until: Date().addingTimeInterval(0.2))
        guard let bitmap = view.bitmapImageRepForCachingDisplay(in: view.bounds) else { fatalError("no render") }
        view.cacheDisplay(in: view.bounds, to: bitmap)
        guard let png = bitmap.representation(using: .png, properties: [:]) else { fatalError("no PNG") }
        try png.write(to: URL(fileURLWithPath: CommandLine.arguments[2]))
        window.orderOut(nil)
        print("PASS native client → runtime Unix socket → admitted tmux pane → SwiftTerm renderer; perceptual verdict pending")
    }
}
#endif
~~~~

### Source: cmd/zeo/console_view.go

Commit: `019d9986dc78631e46e9d9cd0fe092b17b41fee2`. SHA-256: `e1965172ed658a64c79dad6df557db559ce9a6947a1bd245f2d469c776e9d331`. Complete file, 43 lines.

~~~~go
package main

import (
	"context"
	"errors"
	"flag"
	"github.com/zeroemployeeorg/zero-employee/internal/consoleview"
	"time"
)

func consoleViewCommand(args []string) error {
	if len(args) == 0 || args[0] != "admit" {
		return errors.New("usage: zeo console-view admit --runtime-root PATH --tmux PATH --socket PATH --pane %ID --organization ID --project ID --seat LABEL --evidence REFERENCE --entitlement REFERENCE --expires RFC3339")
	}
	f := flag.NewFlagSet("console-view admit", flag.ContinueOnError)
	var a consoleview.Admission
	root := f.String("runtime-root", "", "exact runtime root")
	f.StringVar(&a.Tmux, "tmux", "", "absolute tmux executable")
	f.StringVar(&a.Socket, "socket", "", "exact existing server socket")
	f.StringVar(&a.Pane, "pane", "", "exact existing pane ID")
	f.StringVar(&a.Organization, "organization", "", "admitted organization")
	f.StringVar(&a.Project, "project", "", "admitted project")
	f.StringVar(&a.Seat, "seat", "", "display label; not seat authority")
	f.StringVar(&a.Evidence, "evidence", "", "independent evidence of endpoint organization")
	f.StringVar(&a.Entitlement, "entitlement", "", "existing operator data entitlement reference")
	expires := f.String("expires", "", "expiry RFC3339, at most 24 hours")
	if err := f.Parse(args[1:]); err != nil {
		return err
	}
	if f.NArg() != 0 {
		return errors.New("console.unexpected_arguments")
	}
	var err error
	a.ExpiresAt, err = time.Parse(time.RFC3339, *expires)
	if err != nil {
		return errors.New("console.invalid_expiry")
	}
	a, err = (consoleview.Store{Root: *root}).Admit(context.Background(), a)
	if err != nil {
		return err
	}
	return writeBufferedJSON(a)
}
~~~~

### Source: cmd/zeo/main.go

Commit: `019d9986dc78631e46e9d9cd0fe092b17b41fee2`. SHA-256: `1e3d6d2e7fcd62cfa716fff81183e1d9742786922413ba90b31df7fd5c73f4fe`. Complete file, 668 lines.

~~~~go
package main

import (
	"context"
	"encoding/json"
	"errors"
	"flag"
	"fmt"
	"os"
	"os/signal"
	"path/filepath"
	"strings"
	"syscall"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/domain"
	"github.com/zeroemployeeorg/zero-employee/internal/lifecycle"
	"github.com/zeroemployeeorg/zero-employee/internal/migrate"
	"github.com/zeroemployeeorg/zero-employee/internal/service"
	"github.com/zeroemployeeorg/zero-employee/internal/service/launchd"
)

func main() {
	if err := run(os.Args[1:]); err != nil {
		fmt.Fprintln(os.Stderr, "zeo:", err)
		var commandExit commandExitError
		if errors.As(err, &commandExit) {
			os.Exit(commandExit.code)
		}
		os.Exit(1)
	}
}

func run(args []string) error {
	if tool := filepath.Base(os.Args[0]); tool == "git" || tool == "gh" {
		return terminalTool(tool, args)
	}
	if len(args) == 0 {
		return errors.New("usage: zeo daemon <run|install|start|stop|status>")
	}
	switch args[0] {
	case "daemon":
		return daemon(args[1:])
	case "debug":
		return debug(args[1:])
	case "migrate":
		return migrateCommand(args[1:])
	case "organization":
		return organizationCommand(args[1:])
	case "actor":
		return actorCommand(args[1:])
	case "console-view":
		return consoleViewCommand(args[1:])
	case "terminal":
		return terminalCommand(args[1:])
	case "autonomy":
		return autonomyCommand(args[1:])
	case "capability":
		return capabilityCommand(args[1:])
	case "knowledge":
		return knowledgeCommand(args[1:])
	case "delivery":
		return deliveryCommand(args[1:])
	case "ci":
		return ciCommand(args[1:])
	case "evaluate", "persist-authorization", "prepare-merge", "certify-post-merge":
		return governanceCommand(args)
	case "--version", "version":
		fmt.Println("zeo-go unit2a")
		return nil
	default:
		return fmt.Errorf("unknown command %q", args[0])
	}
}

func actorCommand(args []string) error {
	if len(args) < 2 {
		return errors.New("usage: zeo actor <admission|session|endpoint|control> <prepare|allocate-codex|launch|status|list>")
	}
	switch args[0] + "." + args[1] {
	case "admission.reserve":
		flags := flag.NewFlagSet("actor admission reserve", flag.ContinueOnError)
		root := flags.String("runtime-root", "", "exact organization runtime root")
		path := flags.String("file", "", "absolute secret-free production reservation request")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		if !filepath.IsAbs(*root) || !filepath.IsAbs(*path) {
			return errors.New("actor admission reserve requires absolute --runtime-root and --file")
		}
		request, err := lifecycle.LoadProductionReservationRequest(*path)
		if err != nil {
			return err
		}
		if request.RuntimeRoot != *root {
			return errors.New("actor admission reserve runtime root mismatch")
		}
		return callActor(*root, "lifecycle.admission.reserve", request)
	case "admission.prepare":
		flags := flag.NewFlagSet("actor admission prepare", flag.ContinueOnError)
		root := flags.String("runtime-root", "", "exact organization runtime root")
		path := flags.String("file", "", "absolute secret-free production triad admission plan")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		if !filepath.IsAbs(*root) || !filepath.IsAbs(*path) {
			return errors.New("actor admission prepare requires absolute --runtime-root and --file")
		}
		plan, err := lifecycle.LoadProductionAdmissionPlan(*path)
		if err != nil {
			return err
		}
		if err := plan.VerifyCodexAllocation(); err != nil {
			return err
		}
		if plan.RuntimeRoot != *root {
			return errors.New("actor admission prepare runtime root mismatch")
		}
		if err := plan.VerifyReservation(); err != nil {
			return err
		}
		data, err := json.Marshal(plan)
		if err != nil {
			return err
		}
		fmt.Println(string(data))
		return nil
	case "admission.apply":
		flags := flag.NewFlagSet("actor admission apply", flag.ContinueOnError)
		root := flags.String("runtime-root", "", "exact organization runtime root")
		path := flags.String("file", "", "absolute independently reviewed production triad admission plan")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		if !filepath.IsAbs(*root) || !filepath.IsAbs(*path) {
			return errors.New("actor admission apply requires absolute --runtime-root and --file")
		}
		plan, err := lifecycle.LoadProductionAdmissionPlan(*path)
		if err != nil {
			return err
		}
		if plan.RuntimeRoot != *root {
			return errors.New("actor admission apply runtime root mismatch")
		}
		return callActor(*root, "lifecycle.admission.apply", plan)
	case "session.allocate-codex":
		flags := flag.NewFlagSet("actor session allocate-codex", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		allocationID := flags.String("allocation", "", "exact codexallocation idempotency identity")
		worktree := flags.String("worktree", "", "absolute worktree for the fresh Codex thread")
		approvalPolicy := flags.String("approval-policy", "", "explicit Codex app-server approval policy")
		sandbox := flags.String("sandbox", "", "explicit Codex app-server sandbox mode")
		requestedAtText := flags.String("requested-at", "", "exact RFC3339 allocation intent time")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		if *allocationID == "" || !filepath.IsAbs(*worktree) || *approvalPolicy == "" || *sandbox == "" || *requestedAtText == "" {
			return errors.New("actor session allocate-codex requires --allocation, --requested-at, --approval-policy, --sandbox, and absolute --worktree")
		}
		requestedAt, err := time.Parse(time.RFC3339Nano, *requestedAtText)
		if err != nil {
			return errors.New("actor session allocate-codex --requested-at must be RFC3339")
		}
		intent := lifecycle.CodexAllocationIntent{SchemaVersion: lifecycle.SchemaVersion, AllocationID: *allocationID, Worktree: *worktree, ApprovalPolicy: *approvalPolicy, Sandbox: *sandbox, RequestedAt: requestedAt.UTC()}
		return callActor(*root, "lifecycle.codex.allocate", intent)
	case "endpoint.launch":
		flags := flag.NewFlagSet("actor endpoint launch", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		provider := flags.String("provider", "", "exact provider: claude-code or codex")
		endpointID := flags.String("endpoint", "", "exact endpoint id")
		controllerID := flags.String("controller", "", "exact controller id")
		organizationID := flags.String("organization", "", "organization id")
		projectID := flags.String("project", "", "project id")
		seat := flags.String("seat", "", "stable seat")
		bindingID := flags.String("binding", "", "occupied binding id")
		runtimeID := flags.String("runtime", "", "runtime id recorded by the occupied binding")
		bindingRoot := flags.String("binding-root", "", "absolute Unit 2D-I binding journal root")
		capsuleID := flags.String("capsule", "", "launch-bound identity capsule")
		externalSubject := flags.Int64("external-subject", 0, "numeric external subject recorded by the binding")
		declaredSeats := flags.String("declared-seats", "", "comma-separated governed project seats")
		epoch := flags.Uint64("epoch", 0, "binding lease epoch")
		worktree := flags.String("worktree", "", "absolute actor worktree")
		agent := flags.String("agent", "", "installed Claude agent name")
		sessionID := flags.String("provider-session", "", "exact provider session UUID")
		ownership := flags.Duration("ownership-ttl", 0, "exact controller ownership lease")
		contextWindow := flags.Int64("context-window-tokens", 0, "governed context capacity; required when provider does not report it")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		if *provider == "" || *endpointID == "" || *controllerID == "" || *organizationID == "" || *projectID == "" || *seat == "" || *bindingID == "" || *runtimeID == "" || *bindingRoot == "" || *capsuleID == "" || *externalSubject <= 0 || *declaredSeats == "" || *epoch == 0 || *worktree == "" || *sessionID == "" || *ownership <= 0 {
			return errors.New("actor endpoint launch requires exact organization, project, seat, binding, runtime, binding-root, capsule, external-subject, epoch, and worktree facts")
		}
		if !filepath.IsAbs(*worktree) || !filepath.IsAbs(*bindingRoot) {
			return errors.New("actor endpoint worktree and binding-root must be absolute")
		}
		now := time.Now().UTC()
		endpoint := lifecycle.ActorEndpoint{
			SchemaVersion: lifecycle.SchemaVersion, EndpointID: *endpointID, OrganizationID: *organizationID,
			ProjectID: *projectID, Seat: *seat, BindingID: *bindingID, LeaseEpoch: *epoch, RuntimeID: *runtimeID,
			BindingRoot: *bindingRoot, DeclaredSeats: strings.Split(*declaredSeats, ","), CapsuleID: *capsuleID, ExternalSubjectID: *externalSubject,
			Provider: lifecycle.Provider(*provider), ProviderSessionID: *sessionID, Mode: lifecycle.ModeManagedStdio,
			ControllerID: *controllerID, Generation: 1, Worktree: *worktree, Agent: *agent,
			Capabilities: lifecycle.EndpointCapabilities{InjectIdleTurn: lifecycle.CapabilitySupported, ObserveAcceptance: lifecycle.CapabilitySupported, ObserveConsumption: lifecycle.CapabilitySupported, ObserveContext: lifecycle.CapabilitySupported, SteerActiveTurn: lifecycle.CapabilityUnknown, TerminateSession: lifecycle.CapabilitySupported},
			State:        lifecycle.EndpointActive, RegisteredAt: now, OwnershipExpiresAt: now.Add(*ownership), ContextWindowTokens: *contextWindow,
		}
		return callActor(*root, "lifecycle.endpoint.register", endpoint)
	case "endpoint.list":
		flags := flag.NewFlagSet("actor endpoint list", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		return callActor(*root, "lifecycle.endpoint.list", map[string]any{})
	case "roster.show":
		flags := flag.NewFlagSet("actor roster show", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		return callActor(*root, "lifecycle.roster", map[string]any{})
	case "context.observe":
		flags := flag.NewFlagSet("actor context observe", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		endpoint := flags.String("endpoint", "", "managed endpoint id")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		if *endpoint == "" {
			return errors.New("actor context observe requires --endpoint")
		}
		return callActor(*root, "lifecycle.context.observe", map[string]any{"endpoint_id": *endpoint})
	case "control.issue":
		flags := flag.NewFlagSet("actor control issue", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		endpoint := flags.String("endpoint", "", "managed endpoint id")
		kind := flags.String("kind", string(lifecycle.CommandStatusProbe), "lifecycle command kind")
		authority := flags.String("authority", "", "exact policy or decision reference")
		instruction := flags.String("instruction", "", "bounded instruction")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		if *endpoint == "" || *authority == "" || *instruction == "" {
			return errors.New("actor control issue requires --endpoint --authority and --instruction")
		}
		return callActor(*root, "lifecycle.control.issue", map[string]any{"endpoint_id": *endpoint, "kind": lifecycle.CommandKind(*kind), "authority_ref": *authority, "instruction": *instruction})
	case "control.status":
		flags := flag.NewFlagSet("actor control status", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		commandID := flags.String("command", "", "lifecycle command id")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		if *commandID == "" {
			return errors.New("actor control status requires --command")
		}
		return callActor(*root, "lifecycle.control.status", map[string]any{"command_id": *commandID})
	case "control.list":
		flags := flag.NewFlagSet("actor control list", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		return callActor(*root, "lifecycle.control.list", map[string]any{})
	case "rotation.create":
		flags := flag.NewFlagSet("actor rotation create", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		file := flags.String("file", "", "rotation plan JSON")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		if *file == "" {
			return errors.New("actor rotation create requires --file")
		}
		data, err := os.ReadFile(*file)
		if err != nil {
			return err
		}
		var plan lifecycle.RotationPlan
		if err := json.Unmarshal(data, &plan); err != nil {
			return err
		}
		return callActor(*root, "lifecycle.rotation.create", plan)
	case "rotation.status":
		flags := flag.NewFlagSet("actor rotation status", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		rotation := flags.String("rotation", "", "rotation id")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		if *rotation == "" {
			return errors.New("actor rotation status requires --rotation")
		}
		return callActor(*root, "lifecycle.rotation.status", map[string]any{"rotation_id": *rotation})
	case "rotation.list":
		flags := flag.NewFlagSet("actor rotation list", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		return callActor(*root, "lifecycle.rotation.list", map[string]any{})
	case "supervision.create":
		flags := flag.NewFlagSet("actor supervision create", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		file := flags.String("file", "", "supervision policy JSON")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		if *file == "" {
			return errors.New("actor supervision create requires --file")
		}
		data, err := os.ReadFile(*file)
		if err != nil {
			return err
		}
		var policy lifecycle.SupervisionPolicy
		if err := json.Unmarshal(data, &policy); err != nil {
			return err
		}
		return callActor(*root, "lifecycle.supervision.create", policy)
	case "supervision.status":
		flags := flag.NewFlagSet("actor supervision status", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		policyID := flags.String("policy", "", "supervision policy id")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		if *policyID == "" {
			return errors.New("actor supervision status requires --policy")
		}
		return callActor(*root, "lifecycle.supervision.status", map[string]any{"policy_id": *policyID})
	case "supervision.list":
		flags := flag.NewFlagSet("actor supervision list", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		return callActor(*root, "lifecycle.supervision.list", map[string]any{})
	default:
		return fmt.Errorf("unknown actor command %q", strings.Join(args[:2], " "))
	}
}

func callActor(root, method string, params any) error {
	data, err := json.Marshal(params)
	if err != nil {
		return err
	}
	response, err := service.Call(context.Background(), filepath.Join(root, "service", "zeo.sock"), service.RequestEnvelope{APIVersion: service.APIVersion, RequestID: domain.MustNewID("request"), Method: method, Params: data})
	if err != nil {
		return err
	}
	if response.Error != nil {
		return fmt.Errorf("%s: %s", response.Error.Code, response.Error.Message)
	}
	encoded, err := json.Marshal(response.Result)
	if err != nil {
		return err
	}
	fmt.Println(string(encoded))
	return nil
}

func migrateCommand(args []string) error {
	if len(args) == 0 {
		return errors.New("usage: zeo migrate <inspect|apply|recover|rollback|rebuild-projection|gc>")
	}
	switch args[0] {
	case "inspect":
		flags := flag.NewFlagSet("migrate inspect", flag.ContinueOnError)
		corpus := flags.String("corpus", ".", "Python ZEO corpus root or descendant")
		jsonOut := flags.Bool("json", false, "emit deterministic JSON snapshot")
		if err := flags.Parse(args[1:]); err != nil {
			return err
		}
		if flags.NArg() != 0 {
			return fmt.Errorf("unexpected migrate inspect arguments: %v", flags.Args())
		}
		if !*jsonOut {
			return errors.New("migrate inspect currently requires --json")
		}
		snapshot, err := migrate.Inspect(migrate.Options{CorpusRoot: *corpus})
		if err != nil {
			return err
		}
		data, err := migrate.WriteJSON(snapshot)
		if err != nil {
			return err
		}
		fmt.Print(string(data))
		if migrate.HasBlockingDiagnostics(snapshot) || !snapshot.Readiness.Applicable {
			return fmt.Errorf("migrate inspect readiness %s with %d blocking diagnostic(s)", snapshot.Readiness.Result, snapshot.Readiness.BlockingDiagnostics)
		}
		return nil
	case "apply":
		flags := flag.NewFlagSet("migrate apply", flag.ContinueOnError)
		snapshotPath := flags.String("snapshot", "", "Unit 2A migrate inspect snapshot JSON")
		source := flags.String("source", "", "Python ZEO corpus root to re-inspect before applying")
		target := flags.String("target", "", "isolated Go organization root")
		jsonOut := flags.Bool("json", false, "emit deterministic JSON apply result")
		if err := flags.Parse(args[1:]); err != nil {
			return err
		}
		if flags.NArg() != 0 {
			return fmt.Errorf("unexpected migrate apply arguments: %v", flags.Args())
		}
		if !*jsonOut {
			return errors.New("migrate apply currently requires --json")
		}
		result, err := migrate.Apply(migrate.ApplyOptions{SnapshotPath: *snapshotPath, SourceRoot: *source, TargetRoot: *target})
		if err != nil {
			return err
		}
		data, err := json.MarshalIndent(result, "", "  ")
		if err != nil {
			return err
		}
		fmt.Println(string(data))
		return nil
	case "recover":
		flags := flag.NewFlagSet("migrate recover", flag.ContinueOnError)
		snapshotPath := flags.String("snapshot", "", "Unit 2A migrate inspect snapshot JSON")
		source := flags.String("source", "", "Python ZEO corpus root to re-inspect before recovering")
		target := flags.String("target", "", "isolated Go organization root")
		jsonOut := flags.Bool("json", false, "emit deterministic JSON recovery result")
		if err := flags.Parse(args[1:]); err != nil {
			return err
		}
		if flags.NArg() != 0 {
			return fmt.Errorf("unexpected migrate recover arguments: %v", flags.Args())
		}
		if !*jsonOut {
			return errors.New("migrate recover currently requires --json")
		}
		result, err := migrate.Recover(migrate.ApplyOptions{SnapshotPath: *snapshotPath, SourceRoot: *source, TargetRoot: *target})
		if err != nil {
			return err
		}
		data, err := json.MarshalIndent(result, "", "  ")
		if err != nil {
			return err
		}
		fmt.Println(string(data))
		return nil
	case "rollback":
		flags := flag.NewFlagSet("migrate rollback", flag.ContinueOnError)
		snapshotPath := flags.String("snapshot", "", "Unit 2A migrate inspect snapshot JSON")
		target := flags.String("target", "", "isolated Go organization root")
		jsonOut := flags.Bool("json", false, "emit deterministic JSON rollback result")
		if err := flags.Parse(args[1:]); err != nil {
			return err
		}
		if flags.NArg() != 0 {
			return fmt.Errorf("unexpected migrate rollback arguments: %v", flags.Args())
		}
		if !*jsonOut {
			return errors.New("migrate rollback currently requires --json")
		}
		result, err := migrate.Rollback(migrate.RollbackOptions{SnapshotPath: *snapshotPath, TargetRoot: *target})
		if err != nil {
			return err
		}
		data, err := json.MarshalIndent(result, "", "  ")
		if err != nil {
			return err
		}
		fmt.Println(string(data))
		return nil
	case "rebuild-projection":
		flags := flag.NewFlagSet("migrate rebuild-projection", flag.ContinueOnError)
		target := flags.String("target", "", "isolated Go organization root")
		jsonOut := flags.Bool("json", false, "emit deterministic JSON rebuild result")
		if err := flags.Parse(args[1:]); err != nil {
			return err
		}
		if flags.NArg() != 0 {
			return fmt.Errorf("unexpected migrate rebuild-projection arguments: %v", flags.Args())
		}
		if !*jsonOut {
			return errors.New("migrate rebuild-projection currently requires --json")
		}
		result, err := migrate.RebuildProjection(migrate.RebuildProjectionOptions{TargetRoot: *target})
		if err != nil {
			return err
		}
		data, err := json.MarshalIndent(result, "", "  ")
		if err != nil {
			return err
		}
		fmt.Println(string(data))
		return nil
	case "gc":
		flags := flag.NewFlagSet("migrate gc", flag.ContinueOnError)
		target := flags.String("target", "", "isolated Go organization root")
		jsonOut := flags.Bool("json", false, "emit deterministic JSON GC result")
		if err := flags.Parse(args[1:]); err != nil {
			return err
		}
		if flags.NArg() != 0 {
			return fmt.Errorf("unexpected migrate gc arguments: %v", flags.Args())
		}
		if !*jsonOut {
			return errors.New("migrate gc currently requires --json")
		}
		result, err := migrate.CollectGenerations(migrate.GCOptions{TargetRoot: *target})
		if err != nil {
			return err
		}
		data, err := json.MarshalIndent(result, "", "  ")
		if err != nil {
			return err
		}
		fmt.Println(string(data))
		return nil
	default:
		return fmt.Errorf("unknown migrate command %q", args[0])
	}
}

func daemon(args []string) error {
	if len(args) == 0 {
		return errors.New("usage: zeo daemon <run|install|start|stop|status>")
	}
	action := args[0]
	flags := flag.NewFlagSet("daemon "+action, flag.ContinueOnError)
	root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
	label := flags.String("label", "org.zeroemployee.zeo", "launchd service label")
	plist := flags.String("plist", "", "launchd plist path")
	debugMode := flags.Bool("debug", false, "enable experimental debug RPCs")
	claudePermissionMode := flags.String("claude-permission-mode", "", "explicit Claude Code permission mode for managed endpoints")
	if err := flags.Parse(args[1:]); err != nil {
		return err
	}
	executable, err := os.Executable()
	if err != nil {
		return err
	}
	config := launchd.Config{Label: *label, Executable: executable, RuntimeRoot: *root, PlistPath: *plist, Debug: *debugMode, SearchPath: os.Getenv("PATH"), ClaudePermissionMode: *claudePermissionMode}
	manager := launchd.New(config)
	switch action {
	case "run":
		ctx, cancel := signal.NotifyContext(context.Background(), os.Interrupt, syscall.SIGTERM)
		defer cancel()
		return (&service.Coordinator{RuntimeRoot: *root, Debug: *debugMode, Executable: executable, ClaudePermissionMode: *claudePermissionMode}).Run(ctx)
	case "install":
		return manager.Install()
	case "start":
		return manager.Start(context.Background())
	case "stop":
		return manager.Stop(context.Background())
	case "status":
		status, err := manager.Status(context.Background())
		if err != nil {
			return err
		}
		data, _ := json.Marshal(status)
		fmt.Println(string(data))
		return nil
	default:
		return fmt.Errorf("unknown daemon command %q", action)
	}
}

func debug(args []string) error {
	if len(args) == 0 {
		return errors.New("debug command required")
	}
	switch args[0] {
	case "child-hold":
		flags := flag.NewFlagSet("debug child-hold", flag.ContinueOnError)
		token := flags.String("token", "", "execution token")
		identity := flags.String("identity", "", "identity file")
		if err := flags.Parse(args[1:]); err != nil {
			return err
		}
		if *token == "" || *identity == "" {
			return errors.New("child-hold requires --token and --identity")
		}
		return holdChild(*token, *identity)
	case "seed":
		flags := flag.NewFlagSet("debug seed", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		state := flags.String("state", string(domain.StateRunning), "organizational execution state")
		spawn := flags.Bool("spawn-child", false, "spawn a synthetic child (RUNNING only)")
		if err := flags.Parse(args[1:]); err != nil {
			return err
		}
		params, _ := json.Marshal(map[string]any{"state": *state, "spawn_child": *spawn})
		response, err := service.Call(context.Background(), filepath.Join(*root, "service", "zeo.sock"), service.RequestEnvelope{
			APIVersion: service.APIVersion,
			RequestID:  domain.MustNewID("request"),
			Method:     "debug.seed",
			Params:     params,
		})
		if err != nil {
			return err
		}
		if response.Error != nil {
			return fmt.Errorf("%s: %s", response.Error.Code, response.Error.Message)
		}
		data, _ := json.Marshal(response.Result)
		fmt.Println(string(data))
		return nil
	case "execute":
		flags := flag.NewFlagSet("debug execute", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		mode := flags.String("mode", "complete", "fake runtime mode: complete, fail, or block")
		if err := flags.Parse(args[1:]); err != nil {
			return err
		}
		params, _ := json.Marshal(map[string]any{"mode": *mode})
		response, err := service.Call(context.Background(), filepath.Join(*root, "service", "zeo.sock"), service.RequestEnvelope{
			APIVersion: service.APIVersion,
			RequestID:  domain.MustNewID("request"),
			Method:     "debug.execute",
			Params:     params,
		})
		if err != nil {
			return err
		}
		if response.Error != nil {
			return fmt.Errorf("%s: %s", response.Error.Code, response.Error.Message)
		}
		data, _ := json.Marshal(response.Result)
		fmt.Println(string(data))
		return nil
	default:
		return fmt.Errorf("unknown debug command %q", args[0])
	}
}

func holdChild(token, identityPath string) error {
	if err := os.MkdirAll(filepath.Dir(identityPath), 0o700); err != nil {
		return err
	}
	file, err := os.OpenFile(identityPath, os.O_CREATE|os.O_EXCL|os.O_WRONLY, 0o600)
	if err != nil {
		return err
	}
	data, _ := json.Marshal(map[string]any{
		"schema_version": 1,
		"token":          token,
		"pid":            os.Getpid(),
		"started_at":     time.Now().UTC(),
	})
	if _, err := file.Write(append(data, '\n')); err != nil {
		file.Close()
		return err
	}
	if err := file.Sync(); err != nil {
		file.Close()
		return err
	}
	if err := file.Close(); err != nil {
		return err
	}
	ctx, cancel := signal.NotifyContext(context.Background(), syscall.SIGTERM, syscall.SIGINT)
	defer cancel()
	<-ctx.Done()
	return nil
}

func defaultRuntimeRoot() string {
	home, err := os.UserHomeDir()
	if err != nil {
		home = os.TempDir()
	}
	return filepath.Join(home, "Library", "Application Support", "Zero Employee", "orgs", "org_local000000000000")
}
~~~~

### Source: docs/operator-console-feasibility.md

Commit: `019d9986dc78631e46e9d9cd0fe092b17b41fee2`. SHA-256: `ccfa58b05d66cf95d9acf1a12fd3f40ae3fcd6a8eb4a0f0ded7f38edd2fe8353`. Complete file, 129 lines.

~~~~markdown
# Operator console feasibility — 2026-09-07

This is the read-only result of issue 614's bounded feasibility commission.
It is a native app connected to the real runtime and a precisely admitted tmux
pane. It is **not** an interactive console or a release for Rod's daily use.

## Run and inspect

On an Apple Silicon Mac with the repository's existing Go/Swift toolchains and
tmux available:

```sh
make verify-console
```

The first Swift dependency resolution requires network access. The checked-in
`app/ConsoleRenderer/Package.resolved` locks the graph; builds disable automatic
resolution. SwiftTerm is pinned to v1.20.0 commit
`5d14406844143538cd8f8851d2d8a67c1fe443e5`, MIT. The target has no runtime package
dependency; its upstream CLI dependency, Apple's swift-argument-parser, resolves
to 1.8.2 and is not linked into this renderer. The upstream build plugin generates
Git build metadata. The exact upstream license is copied into the app.

The gate creates only disposable synthetic tmux sessions on explicit private
sockets. It does not contact providers, read ambient terminal contents, restart
your installed runtime, or install the app. It produces:

- `app/build/ZEOOperator.app`, independently identified and signed for local use.
- `build/console-feasibility/native.png`, rendered from the native socket client.
- A stdout receipt for the complete client → runtime → tmux → renderer path.

The normal app build remains separate. Open the experimental app, then
**Operator → Open Consoles** (Command-Shift-K). Select a runtime folder that
contains `service/zeo.sock`. An empty runtime shows no panes. Admissions live
in that runtime's `console-view/`, not in app preferences; preferences contain
only the selected runtime folder.

Only an operator who already has the relevant data entitlement may admit a
known endpoint. First establish the pane's organization from independent
evidence; its title or working directory alone is insufficient. Then use the
built Go binary with `console-view admit`. It requires the exact runtime root,
absolute tmux executable and socket, pane ID, organization, project, seat label,
organization evidence reference, entitlement reference and RFC3339 expiry
within 24 hours. Run without arguments for the complete flag list. No global
pane inventory is exposed through this app/API. The CLI captures server and
pane-process kernel identities; it does not ask the operator to author them.

Admissions are immutable identities. Removing the exact admission JSON revokes
viewing at the next request; expiry does likewise. Re-admission gets a new ID.
An expired or corrupt catalog fails closed with an explicit diagnostic. No
view operation deletes an admission, tmux session, branch, worktree or actor.

## Contract and measured limits

`console.list` returns only configured admission metadata, with access explicitly
`READ_ONLY_SNAPSHOT`. `console.snapshot` takes one opaque admission ID and returns
the screen bytes, observed geometry and capture time. The runtime validates
admission expiry and kernel process births before capture, then repeats identity,
geometry and admission checks before returning bytes. A pane respawn under the
same pane ID refuses the old admission. Moving/renaming a pane does not grant a
successor process the old identity. This does not identify a coding agent that
restarts beneath a continuing shell; no seat authority is claimed.

Capture is `tmux -N -S <socket> capture-pane -p -e -N -t <pane>`. No terminal
client is attached and no server is auto-started. It preserves the source pane
geometry, external client's focus and the actor's lifetime. Screen capture is
bounded at 256 KiB, with two-second subprocess timeouts. A slow viewer has no
subscription backlog and cannot block a provider's output stream. Snapshots are
not atomic transcripts: the screen can evolve during observation. Geometry
changes refuse that sample. The UI stops on an unavailable endpoint and clears
its content; reconnect is explicit. Canceled requests cannot display the prior
seat under the new selection. Pause retains a dated display for selection while
continuing to check entitlement/identity; failure clears it.

The native renderer is SwiftTerm's AppKit TerminalView using the default CoreText
path. Optional Metal rendering is not enabled; the wrapper does not expose it.
SwiftPM's optional shader resource is packaged under Resources, but its generated
lookup is not a supported portable Metal setup. The signed v2 build supersedes
v1, which failed because it placed that bundle at the app root.

There is no local child process, terminal input delegate, OSC clipboard access,
URL opening or resizing of the source. Selection/copy is local UI behavior.
Snapshots do not provide lossless streaming, historical scrollback, provider
state, working/idle inference, attention notifications or effect attribution.
They must not be described as a full terminal. Native layout and readability
still require Rod's perceptual verdict.

## Threat boundary

The existing runtime Unix socket admits the same OS user. The native client also
checks the server's local UID. Admissions are private operator-controlled files;
all processes acting as that user are within this feasibility build's trust
domain. This is **not** protection against a compromised same-user process,
nor proof of human intent, authenticated organization membership or verified
credential custody. Evidence/entitlement strings are references supplied by the
already-entitled operator, not cryptographic proof. Deploying to a shared or
hostile local user account is not admitted by this feasibility result.

There is deliberately no write capability: input, resize, launch, stop and
lease methods refuse. Consequently there are no experimental writable leases,
queued input or input receipts to mistake for authorized effects. Existing actor
permissions are neither changed nor certified.

## Next-stage disposition

Native rendering plus pane-scoped observation is feasible. Writable daily use
is **not demonstrated** and is not enabled by this packet. This is the explicitly
allowed read-only outcome of the feasibility budget, not a finding that
interactive attachment is impossible.

The next bounded construction must establish:

1. An organization-admitted actor binding distinct from a pane label, including
   how an unmanaged inherited shell can qualify and how its changes invalidate it.
2. A streaming bootstrap preserving terminal state without a whole-session
   content subscription. tmux control mode's default stream covers every pane in
   the session; its `no-output` flag suppresses all of them. A per-pane output
   design must handle new siblings and replacement without disclosure.
3. A final-delivery fence serialized with binding invalidation and expiry,
   including queued paste and replacement. A preflight process check followed
   by an unrelated `send-keys` command does not establish this property.
4. Native caller admission that excludes background/model callers, explicit
   treatment of same-user automation, one writable app owner, and an honest
   external-client coexistence/resize policy.

Only after those mechanisms pass the controlled fixtures does an interactive
trial make sense. A working-day trial and permanent promotion are separate
evidence stages. No test here establishes Claude/Codex interaction, sleep
recovery, accepted business outcomes or 24/7 availability.
~~~~

### Source: docs/operator-console-review-20260907.md

Commit: `019d9986dc78631e46e9d9cd0fe092b17b41fee2`. SHA-256: `e1c0f6cd509793e32c7af648b915ce6fd940d70e5c424973c4a7024566837824`. Complete file, 15 lines.

~~~~markdown
# Operator console postmerge review

Created: 2026-09-07. Status: implementation review. Supersedes no historical evidence; supplements operator-console-feasibility.md and merged PR 90.

Admission is trusted local operator configuration. Evidence and entitlement are nonempty bounded text, not typed or resolved authority references. This read-only experiment establishes process continuity using OS birth identities, not seat authority, GitHub identity or protection against another process running as the same user. Only explicit admissions appear; expiry and withdrawal remove ordinary rows within the next three-second roster refresh. Selection is never transferred to another row automatically. Malformed files still report repair required.

Only the selected pane is captured, once per second after completion. No background capture occurs for other admitted rows. A roster refresh reads admission files every three seconds. Changed geometry clears the old image, says the pane is resizing, and retries after one second with full identity/admission checks. Other refusals clear the image and require reconnection. These UI branches require Rod's perceptual verdict.

Capture uses an exact absolute socket and numeric pane ID. Moving the same pane process between tmux sessions preserves admission; session/window names are not its authority boundary. A server replacement at the same socket, even reusing the pane number, refuses. Pane-root process replacement also refuses. Same-user admission-file mutation is outside this experiment's security boundary.

The 256 KiB subprocess cap now wraps a private bytes.Buffer rather than embedding it. Embedding promoted ReadFrom, which allowed os/exec's io.Copy fast path to bypass Write; a real subprocess emitting 768 KiB demonstrated the defect. New tests fail against merged PR 90 and pass with this fix. The two-second subprocess timeout is separately exercised with a stalled helper. Each capture uses up to three subprocesses; this is not an end-to-end two-second deadline. The native socket has three-second per-I/O timeouts, not a total transaction deadline against a malicious same-user server.

SwiftTerm callback tests use real OSC 52, DSR and bell bytes and a positive-control delegate. Production rendering leaves clipboard changeCount unchanged and returns nil for clipboard reads. Reply, link, bell and iTerm delegates have no external action implementations. The test exercises these callbacks; it does not instrument the whole operating system to prove absence of every possible side effect. No PTY, process-terminal or input writer exists in this wrapper.

The real read harness requires exactly one already-configured admission ID, renders ten snapshots and writes a private PNG. It never admits arbitrary panes, sends input or terminates actors. This proof and synthetic tests do not establish lossless streaming, spinner fidelity, deliberate input, sleep recovery or daily-use acceptance.
~~~~

### Source: internal/consoleview/review_test.go

Commit: `019d9986dc78631e46e9d9cd0fe092b17b41fee2`. SHA-256: `10bc6a2ae8d46b9558bf1d6e78df022d140527025dc1ad0e16b7eae8140c9edb`. Complete file, 173 lines.

~~~~go
package consoleview

import (
	"context"
	"encoding/json"
	"os"
	"os/exec"
	"path/filepath"
	"strings"
	"testing"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
)

func TestRosterOmitsExpiredButRetainsValidAdmissions(t *testing.T) {
	root, err := filepath.EvalSymlinks(t.TempDir())
	if err != nil {
		t.Fatal(err)
	}
	s := Store{Root: root}
	if err := os.Mkdir(s.dir(), 0o700); err != nil {
		t.Fatal(err)
	}
	a := Admission{ID: "view_00000000000000000000000000000001", Organization: "fixture", Project: "fixture", Seat: "one", Evidence: "operator attestation", Entitlement: "configured, not verified", Tmux: "/usr/bin/unused", Socket: "/unused", Pane: "%1", Server: processidentity.Identity{PID: 1}, Process: processidentity.Identity{PID: 2}, ExpiresAt: time.Now().Add(time.Hour)}
	write := func(a Admission) {
		t.Helper()
		data, _ := json.Marshal(a)
		if err := os.WriteFile(filepath.Join(s.dir(), a.ID+".json"), data, 0o600); err != nil {
			t.Fatal(err)
		}
	}
	write(a)
	expired := a
	expired.ID = "view_00000000000000000000000000000002"
	expired.ExpiresAt = time.Now().Add(-time.Minute)
	write(expired)
	rows, err := s.List()
	if err != nil || len(rows) != 1 || rows[0].ID != a.ID {
		t.Fatalf("expired entry poisoned live roster: rows=%v err=%v", rows, err)
	}
	if _, err := s.Load(expired.ID); err == nil {
		t.Fatal("expiry no longer refuses content")
	}
	if err := os.Remove(filepath.Join(s.dir(), a.ID+".json")); err != nil {
		t.Fatal(err)
	}
	rows, err = s.List()
	if err != nil || len(rows) != 0 {
		t.Fatalf("withdrawal not removed: %v %v", rows, err)
	}
	if err := os.WriteFile(filepath.Join(s.dir(), a.ID+".json"), []byte("broken"), 0o600); err != nil {
		t.Fatal(err)
	}
	if _, err := s.List(); err == nil {
		t.Fatal("corruption silently hidden")
	}
}

func TestCaptureProcessOutputAndTimeoutBounds(t *testing.T) {
	// The test binary itself acts as the admitted executable; no provider or
	// provider runs. A shell wrapper execs the helper; both cases must refuse promptly.
	if os.Getenv("ZEO_VIEW_HELPER") != "" {
		t.Fatal("helper environment must not leak into tests")
	}
	exe, err := os.Executable()
	if err != nil {
		t.Fatal(err)
	}
	for _, mode := range []string{"oversize", "stall"} {
		t.Run(mode, func(t *testing.T) {
			ctx, cancel := context.WithTimeout(context.Background(), 3*time.Second)
			defer cancel()
			start := time.Now()
			// A short, private executable wrapper selects a test-only helper.
			wrapper := filepath.Join(t.TempDir(), "helper")
			body := "#!/bin/sh\nexec " + shellQuote(exe) + " -test.run=TestConsoleCommandHelper -- " + mode + "\n"
			if err := os.WriteFile(wrapper, []byte(body), 0o700); err != nil {
				t.Fatal(err)
			}
			data, err := command(ctx, Admission{Tmux: wrapper, Socket: "/unused"}, "unused")
			if err == nil || len(data) != 0 || time.Since(start) > 2800*time.Millisecond {
				t.Fatalf("limit failed: bytes=%d err=%v elapsed=%v", len(data), err, time.Since(start))
			}
		})
	}
}

func TestConsoleCommandHelper(t *testing.T) {
	args := os.Args
	if len(args) < 2 {
		return
	}
	switch args[len(args)-1] {
	case "oversize":
		_, _ = os.Stdout.Write([]byte(strings.Repeat("x", MaxSnapshot*3)))
		os.Exit(0)
	case "stall":
		time.Sleep(10 * time.Second)
		os.Exit(0)
	}
}

func shellQuote(value string) string { return "'" + strings.ReplaceAll(value, "'", "'\\''") + "'" }

func TestLiveServerReplacementAndPaneMovement(t *testing.T) {
	if os.Getenv("ZEO_RUN_CONSOLE_VIEW_TEST") != "1" {
		t.Skip("isolated real tmux test")
	}
	tmux, err := exec.LookPath("tmux")
	if err != nil {
		t.Fatal(err)
	}
	tmp, err := os.MkdirTemp("/tmp", "zeo-view-review-")
	if err != nil {
		t.Fatal(err)
	}
	root, err := filepath.EvalSymlinks(tmp)
	if err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { os.RemoveAll(root) })
	socket := filepath.Join(root, "test.sock")
	ctx, cancel := context.WithTimeout(context.Background(), 30*time.Second)
	defer cancel()
	run := func(args ...string) string {
		t.Helper()
		data, err := exec.CommandContext(ctx, tmux, append([]string{"-S", socket, "-f", "/dev/null"}, args...)...).CombinedOutput()
		if err != nil {
			t.Fatalf("tmux fixture: %v %s", err, data)
		}
		return strings.TrimSpace(string(data))
	}
	identity := ""
	t.Cleanup(func() {
		data, err := exec.Command(tmux, "-S", socket, "display-message", "-p", "#{pid}:#{start_time}").Output()
		if err == nil && strings.TrimSpace(string(data)) == identity {
			_ = exec.Command(tmux, "-S", socket, "kill-server").Run()
		}
	})
	start := func() string {
		pane := run("new-session", "-d", "-s", "one", "-P", "-F", "#{pane_id}", "/bin/sleep", "120")
		identity = run("display-message", "-p", "#{pid}:#{start_time}")
		time.Sleep(50 * time.Millisecond)
		return pane
	}
	pane := start()
	s := Store{Root: root}
	a, err := s.Admit(ctx, Admission{Organization: "fixture", Project: "fixture", Seat: "one", Evidence: "test-owned", Entitlement: "test-owned", Tmux: tmux, Socket: socket, Pane: pane, ExpiresAt: time.Now().Add(time.Hour)})
	if err != nil {
		t.Fatal(err)
	}
	run("new-session", "-d", "-s", "two", "/bin/sleep", "120")
	run("move-pane", "-d", "-s", pane, "-t", "two:")
	if _, err := s.Capture(ctx, a.ID); err != nil {
		t.Fatalf("same process moved to another session: %v", err)
	}
	// A new server can allocate the same pane number on the same socket path.
	run("kill-server")
	for i := 0; i < 100; i++ {
		if _, err := os.Stat(socket); os.IsNotExist(err) {
			break
		}
		time.Sleep(10 * time.Millisecond)
	}
	replacement := start()
	if replacement != pane {
		t.Fatalf("fixture did not reuse pane ID: %s vs %s", replacement, pane)
	}
	if frame, err := s.Capture(ctx, a.ID); err == nil || len(frame.Screen) != 0 {
		t.Fatal("replacement server inherited admission")
	}
}
~~~~

### Source: internal/consoleview/view.go

Commit: `019d9986dc78631e46e9d9cd0fe092b17b41fee2`. SHA-256: `44a72948008cb47c02cb5678f6b6fa584bd951dd2a3488f1a361611ce72c6dfe`. Complete file, 283 lines.

~~~~go
// Package consoleview exposes explicitly admitted, read-only tmux snapshots.
// It never launches actors, sends input, changes geometry, or attaches a tmux
// client. Admissions are local Operator configuration, not seat authority.
package consoleview

import (
	"bytes"
	"context"
	"crypto/rand"
	"encoding/hex"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"os"
	"os/exec"
	"path/filepath"
	"regexp"
	"sort"
	"strconv"
	"strings"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
)

const MaxSnapshot = 256 << 10

var errExpired = errors.New("console.admission_expired")
var errWithdrawn = errors.New("console.admission_unavailable")

var idPattern = regexp.MustCompile(`^view_[0-9a-f]{32}$`)
var panePattern = regexp.MustCompile(`^%[0-9]+$`)

type Admission struct {
	ID           string                   `json:"id"`
	Organization string                   `json:"organization"`
	Project      string                   `json:"project"`
	Seat         string                   `json:"seat"`
	Evidence     string                   `json:"evidence"`
	Entitlement  string                   `json:"entitlement"`
	Tmux         string                   `json:"tmux"`
	Socket       string                   `json:"socket"`
	Pane         string                   `json:"pane"`
	Server       processidentity.Identity `json:"server"`
	Process      processidentity.Identity `json:"process"`
	ExpiresAt    time.Time                `json:"expires_at"`
}

type Row struct {
	ID           string    `json:"id"`
	Organization string    `json:"organization"`
	Project      string    `json:"project"`
	Seat         string    `json:"seat"`
	ExpiresAt    time.Time `json:"expires_at"`
	Access       string    `json:"access"`
}

type Snapshot struct {
	ID         string    `json:"id"`
	ObservedAt time.Time `json:"observed_at"`
	Columns    int       `json:"columns"`
	Rows       int       `json:"rows"`
	CursorX    int       `json:"cursor_x"`
	CursorY    int       `json:"cursor_y"`
	Screen     []byte    `json:"screen"`
}

type Store struct{ Root string }

func (s Store) dir() string { return filepath.Join(s.Root, "console-view") }

func (a Admission) validate() error {
	if !idPattern.MatchString(a.ID) || !panePattern.MatchString(a.Pane) || !filepath.IsAbs(a.Socket) || !filepath.IsAbs(a.Tmux) || a.ExpiresAt.IsZero() || a.Server.PID < 1 || a.Process.PID < 1 {
		return errors.New("console.invalid_admission")
	}
	for _, value := range []string{a.Organization, a.Project, a.Seat, a.Evidence, a.Entitlement} {
		if strings.TrimSpace(value) == "" || len(value) > 1024 || strings.ContainsAny(value, "\x00\r\n") {
			return errors.New("console.invalid_admission")
		}
	}
	return nil
}

// Admit captures kernel process births before writing an immutable mapping.
// The caller must already have independently established data entitlement.
func (s Store) Admit(ctx context.Context, a Admission) (Admission, error) {
	if !filepath.IsAbs(s.Root) || !a.ExpiresAt.After(time.Now()) || a.ExpiresAt.After(time.Now().Add(24*time.Hour)) {
		return Admission{}, errors.New("console.invalid_expiry_or_root")
	}
	canonicalRoot, err := filepath.EvalSymlinks(s.Root)
	if err != nil || canonicalRoot != s.Root {
		return Admission{}, errors.New("console.canonical_existing_root_required")
	}
	key := make([]byte, 16)
	if _, err := rand.Read(key); err != nil {
		return Admission{}, err
	}
	a.ID = "view_" + hex.EncodeToString(key)
	if !filepath.IsAbs(a.Tmux) || !filepath.IsAbs(a.Socket) || !panePattern.MatchString(a.Pane) {
		return Admission{}, errors.New("console.invalid_target")
	}
	current, err := inspect(ctx, a)
	if err != nil {
		return Admission{}, err
	}
	a.Server, a.Process = current.server, current.process
	if err := a.validate(); err != nil {
		return Admission{}, err
	}
	if err := os.MkdirAll(s.dir(), 0o700); err != nil {
		return Admission{}, err
	}
	if err := privateDir(s.dir()); err != nil {
		return Admission{}, err
	}
	data, err := json.Marshal(a)
	if err != nil {
		return Admission{}, err
	}
	file, err := os.OpenFile(filepath.Join(s.dir(), a.ID+".json"), os.O_WRONLY|os.O_CREATE|os.O_EXCL, 0o600)
	if err != nil {
		return Admission{}, err
	}
	_, writeErr := file.Write(data)
	syncErr := file.Sync()
	closeErr := file.Close()
	return a, errors.Join(writeErr, syncErr, closeErr)
}

func privateDir(path string) error {
	info, err := os.Lstat(path)
	if err != nil || !info.IsDir() || info.Mode().Perm()&0o077 != 0 {
		return errors.New("console.unsafe_store")
	}
	return nil
}

func (s Store) Load(id string) (Admission, error) {
	if !idPattern.MatchString(id) {
		return Admission{}, errors.New("console.invalid_id")
	}
	if err := privateDir(s.dir()); err != nil {
		return Admission{}, err
	}
	data, err := seatprofile.ReadPrivateDocument(filepath.Join(s.dir(), id+".json"))
	if err != nil {
		if _, statErr := os.Lstat(filepath.Join(s.dir(), id+".json")); errors.Is(statErr, os.ErrNotExist) {
			return Admission{}, errWithdrawn
		}
		return Admission{}, errors.New("console.admission_unavailable")
	}
	var a Admission
	d := json.NewDecoder(bytes.NewReader(data))
	d.DisallowUnknownFields()
	if d.Decode(&a) != nil || d.Decode(new(any)) != io.EOF || a.ID != id || a.validate() != nil {
		return Admission{}, errors.New("console.invalid_admission")
	}
	if !time.Now().Before(a.ExpiresAt) {
		return Admission{}, errExpired
	}
	return a, nil
}

func (s Store) List() ([]Row, error) {
	rows := []Row{}
	entries, err := os.ReadDir(s.dir())
	if errors.Is(err, os.ErrNotExist) {
		return rows, nil
	}
	if err != nil || privateDir(s.dir()) != nil {
		return nil, errors.New("console.unsafe_store")
	}
	for _, entry := range entries {
		if !strings.HasSuffix(entry.Name(), ".json") {
			continue
		}
		a, err := s.Load(strings.TrimSuffix(entry.Name(), ".json"))
		if errors.Is(err, errExpired) || errors.Is(err, errWithdrawn) {
			continue // No content or ordinary roster entry after expiry/withdrawal.
		}
		if err != nil {
			return nil, err // Malformed admissions remain an explicit repair state.
		}
		rows = append(rows, Row{a.ID, a.Organization, a.Project, a.Seat, a.ExpiresAt, "READ_ONLY_SNAPSHOT"})
	}
	sort.Slice(rows, func(i, j int) bool { return rows[i].ID < rows[j].ID })
	return rows, nil
}

type observation struct {
	server, process processidentity.Identity
	columns, rows   int
	x, y            int
}

func inspect(ctx context.Context, a Admission) (observation, error) {
	data, err := command(ctx, a, "display-message", "-p", "-t", a.Pane, "#{pid}|#{pane_id}|#{pane_pid}|#{pane_dead}|#{pane_width}|#{pane_height}|#{cursor_x}|#{cursor_y}")
	if err != nil {
		return observation{}, err
	}
	fields := strings.Split(strings.TrimSpace(string(data)), "|")
	if len(fields) != 8 || fields[1] != a.Pane || fields[3] != "0" {
		return observation{}, errors.New("console.pane_unavailable")
	}
	values := make([]int, 8)
	for _, i := range []int{0, 2, 4, 5, 6, 7} {
		values[i], err = strconv.Atoi(fields[i])
		if err != nil || values[i] < 0 {
			return observation{}, errors.New("console.geometry_invalid")
		}
	}
	if values[4] < 1 || values[5] < 1 || values[4] > 1000 || values[5] > 500 || values[6] >= values[4] || values[7] >= values[5] {
		return observation{}, errors.New("console.geometry_invalid")
	}
	server, err := processidentity.Observe(values[0])
	if err != nil {
		return observation{}, errors.New("console.server_unavailable")
	}
	process, err := processidentity.Observe(values[2])
	if err != nil || server.UID != uint32(os.Getuid()) || process.UID != server.UID {
		return observation{}, errors.New("console.process_unavailable")
	}
	return observation{server, process, values[4], values[5], values[6], values[7]}, nil
}

func (s Store) Capture(ctx context.Context, id string) (Snapshot, error) {
	a, err := s.Load(id)
	if err != nil {
		return Snapshot{}, err
	}
	before, err := inspect(ctx, a)
	if err != nil || before.server != a.Server || before.process != a.Process {
		return Snapshot{}, errors.New("console.endpoint_changed")
	}
	// Screen only: no global pane enumeration, no user buffer, and no control-mode
	// subscription to sibling panes. -e retains SGR, not arbitrary OSC content.
	data, err := command(ctx, a, "capture-pane", "-p", "-e", "-N", "-t", a.Pane)
	if err != nil {
		return Snapshot{}, err
	}
	after, err := inspect(ctx, a)
	if err != nil || after.server != a.Server || after.process != a.Process {
		return Snapshot{}, errors.New("console.endpoint_changed")
	}
	if after.columns != before.columns || after.rows != before.rows {
		return Snapshot{}, errors.New("console.geometry_changed")
	}
	// Revalidate withdrawal/expiry after subprocess work, before returning content.
	confirmed, err := s.Load(id)
	if err != nil || confirmed != a {
		return Snapshot{}, errors.New("console.admission_changed")
	}
	return Snapshot{id, time.Now().UTC(), after.columns, after.rows, after.x, after.y, data}, nil
}

// Do not embed bytes.Buffer: its promoted ReadFrom bypasses Write in io.Copy.
type limitedBuffer struct{ buffer bytes.Buffer }

func (b *limitedBuffer) Len() int      { return b.buffer.Len() }
func (b *limitedBuffer) Bytes() []byte { return b.buffer.Bytes() }

func (b *limitedBuffer) Write(p []byte) (int, error) {
	if b.Len()+len(p) > MaxSnapshot {
		return 0, errors.New("console.output_limit")
	}
	return b.buffer.Write(p)
}

func command(ctx context.Context, a Admission, args ...string) ([]byte, error) {
	ctx, cancel := context.WithTimeout(ctx, 2*time.Second)
	defer cancel()
	cmd := exec.CommandContext(ctx, a.Tmux, append([]string{"-N", "-S", a.Socket}, args...)...)
	cmd.Env = []string{"PATH=/usr/bin:/bin", "LC_ALL=C.UTF-8"}
	var output limitedBuffer
	cmd.Stdout = &output
	// Never reflect raw process errors or pane content through diagnostics.
	if err := cmd.Run(); err != nil {
		return nil, fmt.Errorf("console.capture_unavailable")
	}
	return output.Bytes(), nil
}
~~~~

### Source: internal/consoleview/view_test.go

Commit: `019d9986dc78631e46e9d9cd0fe092b17b41fee2`. SHA-256: `1e827dce1c55075de7d5d44be06919bbe600c4ef7f9a1770a80aef6090c3cd29`. Complete file, 136 lines.

~~~~go
package consoleview

import (
	"context"
	"encoding/json"
	"os"
	"os/exec"
	"path/filepath"
	"strings"
	"testing"
	"time"
)

func TestEmptyAndUnknownAreClosed(t *testing.T) {
	s := Store{Root: t.TempDir()}
	rows, err := s.List()
	if err != nil || rows == nil || len(rows) != 0 {
		t.Fatalf("empty roster: %v %v", rows, err)
	}
	for _, id := range []string{"", "../../secret", "view_00000000000000000000000000000000"} {
		if _, err := s.Capture(context.Background(), id); err == nil {
			t.Fatal("unmapped capture admitted")
		}
	}
	var output limitedBuffer
	if _, err := output.Write(make([]byte, MaxSnapshot+1)); err == nil || output.Len() != 0 {
		t.Fatal("unbounded output")
	}
}

func TestLivePaneSnapshots(t *testing.T) {
	if os.Getenv("ZEO_RUN_CONSOLE_VIEW_TEST") != "1" {
		t.Skip("isolated real tmux fixture requires ZEO_RUN_CONSOLE_VIEW_TEST=1")
	}
	tmux, err := exec.LookPath("tmux")
	if err != nil {
		t.Fatal(err)
	}
	short, err := os.MkdirTemp("/tmp", "zeo-view-")
	if err != nil {
		t.Fatal(err)
	}
	root, err := filepath.EvalSymlinks(short)
	if err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { os.RemoveAll(root) })
	ctx, cancel := context.WithTimeout(context.Background(), 30*time.Second)
	defer cancel()
	socket := filepath.Join(root, "fixture.sock")
	run := func(args ...string) string {
		t.Helper()
		data, err := exec.CommandContext(ctx, tmux, append([]string{"-S", socket, "-f", "/dev/null"}, args...)...).CombinedOutput()
		if err != nil {
			t.Fatalf("fixture tmux: %v %s", err, data)
		}
		return strings.TrimSpace(string(data))
	}
	// Only test-owned processes on a dedicated server. No provider invocation.
	pane := run("new-session", "-d", "-s", "fixture", "-x", "90", "-y", "30", "-P", "-F", "#{pane_id}", "/bin/sh", "-c", "printf '\033[32mADMITTED-CANARY λ\033[0m\\n'; exec /bin/sleep 120")
	server := run("display-message", "-p", "#{pid}:#{start_time}")
	t.Cleanup(func() {
		current, err := exec.Command(tmux, "-S", socket, "display-message", "-p", "#{pid}:#{start_time}").Output()
		if err == nil && strings.TrimSpace(string(current)) == server {
			_ = exec.Command(tmux, "-S", socket, "kill-server").Run()
		}
	})
	run("split-window", "-d", "-t", pane, "/bin/sh", "-c", "printf 'UNMAPPED-SECRET\\n'; exec /bin/sleep 120")
	time.Sleep(100 * time.Millisecond)
	s := Store{Root: root}
	a, err := s.Admit(ctx, Admission{Organization: "synthetic-org", Project: "synthetic-project", Seat: "fixture-seat", Evidence: "test-created pane", Entitlement: "test-owned data", Tmux: tmux, Socket: socket, Pane: pane, ExpiresAt: time.Now().UTC().Add(time.Hour)})
	if err != nil {
		t.Fatal(err)
	}
	rows, err := s.List()
	if err != nil || len(rows) != 1 {
		t.Fatalf("roster: %v %v", rows, err)
	}
	start := time.Now()
	for i := 0; i < 10; i++ {
		// A new Store models disconnect/reopen and runtime reconstruction: only
		// immutable admission survives. There is no attachment or write lease.
		snapshot, err := (Store{Root: root}).Capture(ctx, a.ID)
		if err != nil {
			t.Fatal(err)
		}
		if !strings.Contains(string(snapshot.Screen), "ADMITTED-CANARY") || strings.Contains(string(snapshot.Screen), "UNMAPPED-SECRET") {
			t.Fatal("pane scope violated")
		}
		if snapshot.Columns != 90 || snapshot.Rows < 1 || snapshot.ID != a.ID {
			t.Fatal("incorrect snapshot identity/geometry")
		}
	}
	t.Logf("10 fresh captures: %s; mean %s", time.Since(start), time.Since(start)/10)
	if clients := run("list-clients", "-F", "#{client_name}"); clients != "" {
		t.Fatal("snapshot created an attached client")
	}
	if err := processStillSame(a, ctx); err != nil {
		t.Fatal(err)
	}
	// Same pane ID, replacement process: old admission must not show successor.
	run("respawn-pane", "-k", "-t", pane, "/bin/sleep", "120")
	if _, err := s.Capture(ctx, a.ID); err == nil {
		t.Fatal("replacement inherited old view")
	}
	// Revocation and expiry stop content delivery without terminating actors.
	path := filepath.Join(s.dir(), a.ID+".json")
	a.ExpiresAt = time.Now().Add(-time.Second)
	data, _ := json.Marshal(a)
	if err := os.WriteFile(path, data, 0o600); err != nil {
		t.Fatal(err)
	}
	if _, err := s.Load(a.ID); err == nil {
		t.Fatal("expired admission loaded")
	}
	if err := os.Remove(path); err != nil {
		t.Fatal(err)
	}
	if _, err := s.Capture(ctx, a.ID); err == nil {
		t.Fatal("withdrawn admission captured")
	}
	if run("display-message", "-p", "-t", pane, "#{pane_dead}") != "0" {
		t.Fatal("view close stopped fixture")
	}
}

func processStillSame(a Admission, ctx context.Context) error {
	o, err := inspect(ctx, a)
	if err != nil {
		return err
	}
	if o.server != a.Server || o.process != a.Process {
		return os.ErrInvalid
	}
	return nil
}
~~~~

### Source: internal/service/console_view.go

Commit: `019d9986dc78631e46e9d9cd0fe092b17b41fee2`. SHA-256: `f1fc4ce738b5d14344ce26332a745c4e2bcceb7dd19b0d5bacb50e5df2331ee7`. Complete file, 35 lines.

~~~~go
package service

import (
	"context"
	"github.com/zeroemployeeorg/zero-employee/internal/consoleview"
)

func (c *Coordinator) handleConsoleView(ctx context.Context, request RequestEnvelope) ResponseEnvelope {
	var params struct {
		ID string `json:"id"`
	}
	if err := strictTerminalRequest(request.Params, &params); err != nil {
		return responseError("console.invalid_request", err)
	}
	s := consoleview.Store{Root: c.RuntimeRoot}
	switch request.Method {
	case "console.list":
		if params.ID != "" {
			return ResponseEnvelope{Error: &ErrorEnvelope{Code: "console.invalid_request", Message: "An ID is not accepted for list."}}
		}
		rows, err := s.List()
		if err != nil {
			return responseError("console.unavailable", err)
		}
		return ResponseEnvelope{Result: rows}
	case "console.snapshot":
		snapshot, err := s.Capture(ctx, params.ID)
		if err != nil {
			return responseError("console.unavailable", err)
		}
		return ResponseEnvelope{Result: snapshot}
	default:
		return ResponseEnvelope{Error: &ErrorEnvelope{Code: "console.read_only", Message: "Only admitted read-only snapshots are available."}}
	}
}
~~~~

### Source: internal/service/console_view_test.go

Commit: `019d9986dc78631e46e9d9cd0fe092b17b41fee2`. SHA-256: `a1bc2b068d70a7120ca4ca54eff885654a1901b15d43b8ebbcb7bf1f9d3d657c`. Complete file, 54 lines.

~~~~go
package service

import (
	"context"
	"encoding/json"
	"os"
	"testing"
	"time"
)

func TestConsoleSocketHasNoWriteCapability(t *testing.T) {
	root, err := os.MkdirTemp("/tmp", "zeo-console-api-")
	if err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { _ = os.RemoveAll(root) })
	c := &Coordinator{RuntimeRoot: root}
	s := NewAPIServer(root, c.handle)
	if err := s.Listen(); err != nil {
		t.Fatal(err)
	}
	ctx, cancel := context.WithCancel(context.Background())
	done := make(chan error, 1)
	go func() { done <- s.Serve(ctx) }()
	t.Cleanup(func() { cancel(); s.Close(); <-done })
	call := func(method, params string) ResponseEnvelope {
		t.Helper()
		bounded, stop := context.WithTimeout(ctx, time.Second)
		defer stop()
		r, err := Call(bounded, s.SocketPath(), RequestEnvelope{APIVersion: 1, RequestID: "test", Method: method, Params: json.RawMessage(params)})
		if err != nil {
			t.Fatal(err)
		}
		return r
	}
	r := call("console.list", "{}")
	if r.Error != nil {
		t.Fatal(r.Error)
	}
	data, _ := json.Marshal(r.Result)
	if string(data) != "[]" {
		t.Fatalf("empty roster must be real empty array: %s", data)
	}
	for _, method := range []string{"console.input", "console.resize", "console.launch", "console.lease", "console.stop"} {
		if r := call(method, "{}"); r.Error == nil || r.Error.Code != "console.read_only" {
			t.Fatalf("effect route admitted: %s %+v", method, r)
		}
	}
	for _, params := range []string{`{"id":"../../secret"}`, `{"id":"view_00000000000000000000000000000000"}`, `{"command":"echo bad"}`} {
		if r := call("console.snapshot", params); r.Error == nil {
			t.Fatal("invalid snapshot admitted")
		}
	}
}
~~~~

### Source: internal/service/coordinator.go

Commit: `019d9986dc78631e46e9d9cd0fe092b17b41fee2`. SHA-256: `162d6faf2d4608ed00abb1774023b35d77ec1e7142937ee0f10f7cd2e448b617`. Complete file, 1382 lines.

~~~~go
package service

import (
	"bytes"
	"context"
	"encoding/json"
	"errors"
	"fmt"
	"log/slog"
	"os"
	"path/filepath"
	"strings"
	"sync"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/autonomy"
	"github.com/zeroemployeeorg/zero-employee/internal/buildidentity"
	"github.com/zeroemployeeorg/zero-employee/internal/capabilities"
	"github.com/zeroemployeeorg/zero-employee/internal/contextledger"
	"github.com/zeroemployeeorg/zero-employee/internal/delivery"
	"github.com/zeroemployeeorg/zero-employee/internal/domain"
	"github.com/zeroemployeeorg/zero-employee/internal/lifecycle"
	"github.com/zeroemployeeorg/zero-employee/internal/meetings"
	"github.com/zeroemployeeorg/zero-employee/internal/memory"
	"github.com/zeroemployeeorg/zero-employee/internal/providers"
	"github.com/zeroemployeeorg/zero-employee/internal/providers/fake"
	"github.com/zeroemployeeorg/zero-employee/internal/reconcile"
	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
	"github.com/zeroemployeeorg/zero-employee/internal/store"
)

type Coordinator struct {
	RuntimeRoot            string
	Debug                  bool
	Executable             string
	Logger                 *slog.Logger
	RuntimeFactory         func(fake.Mode) providers.IntelligenceRuntime
	LifecycleTick          time.Duration
	ClaudePermissionMode   string
	BuildIdentitySource    buildidentity.Source
	DocumentChangeProvider delivery.DocumentChangeProvider

	store                   *store.Store
	fence                   *Fence
	api                     *APIServer
	lifecycle               *lifecycle.Controller
	rotation                *lifecycle.RotationController
	supervision             *lifecycle.Supervisor
	autonomy                *autonomy.Engine
	autonomyQueue           *reconcile.Queue
	capabilities            *capabilities.Store
	contexts                *contextledger.Store
	memories                *memory.Store
	meetings                *meetings.Store
	claude                  *lifecycle.ClaudeDriver
	codex                   *lifecycle.CodexDriver
	controllerInstanceID    string
	projectionMu            sync.Mutex
	allocationMu            sync.Mutex
	admissionMu             sync.Mutex
	terminalNonceMu         sync.Mutex
	terminalNonces          map[string]string
	terminalProofs          map[string]seatprofile.Verification
	endpointStarter         func(context.Context, lifecycle.ActorEndpoint) error
	afterAdmissionStep      func(string) error
	beforeAdmissionTerminal func(string) error
	afterCodexAllocate      func(lifecycle.CodexAllocationIntent) error
	afterReservationCommit  func()
}

func (c *Coordinator) Run(ctx context.Context) error {
	if c.Logger == nil {
		c.Logger = slog.New(slog.NewJSONHandler(os.Stderr, nil))
	}
	if c.Executable == "" {
		executable, err := os.Executable()
		if err != nil {
			return err
		}
		c.Executable = executable
	}
	if c.RuntimeFactory == nil {
		c.RuntimeFactory = func(mode fake.Mode) providers.IntelligenceRuntime {
			runtime := fake.New(mode)
			runtime.Events = []providers.Event{{Kind: "fake.started", Payload: json.RawMessage(`{"source":"fake"}`)}}
			return runtime
		}
	}
	recordStore, err := store.New(c.RuntimeRoot)
	if err != nil {
		return err
	}
	c.store = recordStore
	fence, err := AcquireFence(c.RuntimeRoot)
	if err != nil {
		return err
	}
	c.fence = fence
	c.controllerInstanceID = fence.IncarnationID()
	defer fence.Close()
	lifecycleStore, err := lifecycle.NewStore(c.RuntimeRoot)
	if err != nil {
		return err
	}
	c.claude = lifecycle.NewClaudeDriver("claude")
	c.claude.PermissionMode = c.ClaudePermissionMode
	c.codex = lifecycle.NewCodexDriver("codex")
	c.lifecycle = &lifecycle.Controller{Store: lifecycleStore, Drivers: map[lifecycle.Provider]lifecycle.Driver{lifecycle.ProviderClaude: c.claude, lifecycle.ProviderCodex: c.codex}, Bindings: lifecycle.OrganizationBindingVerifier{}, Handovers: lifecycle.GitHandoverVerifier{}, ControllerInstanceID: c.controllerInstanceID}
	c.rotation = &lifecycle.RotationController{Store: lifecycleStore, Control: c.lifecycle, Provisioner: c, Cutover: lifecycle.OrganizationCutover{}, Stopper: c}
	c.supervision = &lifecycle.Supervisor{Store: lifecycleStore, Control: c.lifecycle, Rotation: c.rotation}
	autonomyStore, err := autonomy.NewStore(c.RuntimeRoot)
	if err != nil {
		return err
	}
	c.capabilities = capabilities.NewStore(c.RuntimeRoot)
	c.meetings, err = meetings.NewStore(c.RuntimeRoot, c.capabilities)
	if err != nil {
		return err
	}
	c.contexts, err = contextledger.NewStore(c.RuntimeRoot)
	if err != nil {
		return err
	}
	c.memories, err = memory.NewStore(c.RuntimeRoot)
	if err != nil {
		return err
	}
	c.autonomy = &autonomy.Engine{Store: autonomyStore, Observers: map[string]autonomy.Observer{}, Dispatcher: autonomyDispatcher{lifecycle: c.lifecycle, capabilities: c.capabilities}, Now: func() time.Time { return time.Now().UTC() }}
	c.autonomyQueue, err = reconcile.New(4, time.Second, time.Minute, func(ctx context.Context, key string) error { return c.autonomy.Reconcile(ctx, key) })
	if err != nil {
		return err
	}
	defer c.autonomyQueue.Close()
	if err := c.restoreLifecycleEndpoints(ctx); err != nil {
		return err
	}
	if c.LifecycleTick <= 0 {
		c.LifecycleTick = time.Second
	}
	if err := c.store.CleanupReservations(); err != nil {
		return err
	}
	if err := c.Recover(); err != nil {
		return err
	}
	c.api = NewAPIServer(c.RuntimeRoot, c.handle)
	if err := c.api.Listen(); err != nil {
		return err
	}
	defer c.api.Close()
	defer func() { c.claude.CloseAll(); c.codex.CloseAll(); c.releaseOwnedEndpointRuns() }()
	go c.runLifecycleSupervisor(ctx)
	c.Logger.Info("coordinator ready", "socket", c.api.SocketPath())
	return c.api.Serve(ctx)
}

func (c *Coordinator) Recover() error {
	ids, err := c.store.ExecutionIDs()
	if err != nil {
		return err
	}
	processes := ProcessManager{Executable: c.Executable, Store: c.store}
	for _, id := range ids {
		quarantined, err := c.store.Quarantined(id)
		if err != nil {
			return fmt.Errorf("inspect quarantine for %s: %w", id, err)
		}
		if quarantined {
			continue
		}
		_, requestBytes, err := c.store.LoadRequest(id)
		if err != nil {
			if quarantineErr := c.store.Quarantine(id, "immutable request is corrupt", "request.json"); quarantineErr != nil {
				return errors.Join(fmt.Errorf("load request %s: %w", id, err), fmt.Errorf("quarantine request %s: %w", id, quarantineErr))
			}
			continue
		}
		receiptPath := filepath.Join(c.store.ExecutionDir(id), "receipt.json")
		if _, err := os.Stat(receiptPath); err == nil {
			if _, err := c.store.LoadAndValidateReceipt(id, requestBytes); err != nil {
				if quarantineErr := c.store.Quarantine(id, "existing receipt conflicts with immutable execution", "request.json", "receipt.json"); quarantineErr != nil {
					return errors.Join(fmt.Errorf("validate receipt %s: %w", id, err), fmt.Errorf("quarantine receipt %s: %w", id, quarantineErr))
				}
			}
			// A valid receipt is immutable terminal truth.
			continue
		} else if !errors.Is(err, os.ErrNotExist) {
			return fmt.Errorf("stat receipt for %s: %w", id, err)
		}
		state, err := c.store.CurrentState(id)
		if err != nil {
			if quarantineErr := c.store.Quarantine(id, "state event journal is corrupt", "request.json"); quarantineErr != nil {
				return errors.Join(fmt.Errorf("load events %s: %w", id, err), fmt.Errorf("quarantine events %s: %w", id, quarantineErr))
			}
			continue
		}
		if state == domain.StateQuarantined {
			if quarantineErr := c.store.Quarantine(id, "quarantined journal state was missing its reason record", "request.json"); quarantineErr != nil {
				return fmt.Errorf("restore quarantine reason for %s: %w", id, quarantineErr)
			}
			continue
		}
		if state.Terminal() {
			if quarantineErr := c.store.Quarantine(id, "terminal execution is missing its immutable receipt", "request.json"); quarantineErr != nil {
				return fmt.Errorf("quarantine receiptless terminal execution %s: %w", id, quarantineErr)
			}
			continue
		}
		processIdentity, processErr := c.store.LoadProcess(id)
		reason := "nonterminal execution cannot be resumed by Unit 1"
		if processErr == nil {
			owned, err := processes.ExactOwner(processIdentity)
			if err != nil {
				return err
			}
			if owned {
				if err := processes.TerminateOwned(processIdentity); err != nil {
					return err
				}
				reason += "; provably owned child terminated"
			} else {
				reason += "; child ownership unprovable and process was not signaled"
			}
		} else if !errors.Is(processErr, os.ErrNotExist) {
			if quarantineErr := c.store.Quarantine(id, "persisted process identity is corrupt", "request.json", "process.json"); quarantineErr != nil {
				return errors.Join(fmt.Errorf("load process identity %s: %w", id, processErr), fmt.Errorf("quarantine process identity %s: %w", id, quarantineErr))
			}
			continue
		}
		if err := c.store.Quarantine(id, reason, "request.json", "process.json"); err != nil {
			return err
		}
		if err := c.store.ReplaceState(id, domain.StateQuarantined); err != nil {
			return fmt.Errorf("project quarantined state for %s: %w", id, err)
		}
	}
	_, err = c.repairIndex()
	return err
}

func (c *Coordinator) handle(ctx context.Context, request RequestEnvelope) ResponseEnvelope {
	if strings.HasPrefix(request.Method, "console.") {
		return c.handleConsoleView(ctx, request)
	}
	if strings.HasPrefix(request.Method, "terminal.") {
		return c.handleTerminal(ctx, request)
	}
	switch request.Method {
	case "status":
		identity := c.servingBuildIdentity()
		return ResponseEnvelope{Result: map[string]any{"ready": true, "debug": c.Debug, "runtime_release_sha": identity.Revision, "build_identity_available": identity.Available, "build_identity_modified": identity.Modified}}
	case "repair.index":
		rows, err := c.repairIndex()
		if err != nil {
			return responseError("repair_failed", err)
		}
		return ResponseEnvelope{Result: map[string]any{"executions": len(rows)}}
	case "lifecycle.endpoint.register":
		var endpoint lifecycle.ActorEndpoint
		if err := json.Unmarshal(request.Params, &endpoint); err != nil {
			return responseError("invalid_params", err)
		}
		if err := c.admitAndStartLifecycleEndpoint(ctx, endpoint); err != nil {
			return responseError("endpoint_launch_failed", err)
		}
		return ResponseEnvelope{Result: endpoint}
	case "lifecycle.admission.reserve":
		request, err := lifecycle.DecodeProductionReservationRequest(bytes.NewReader(request.Params))
		if err != nil {
			return responseError("invalid_params", err)
		}
		if request.RuntimeRoot != c.RuntimeRoot {
			return responseError("production_reservation_failed", errors.New("lifecycle.production_reservation_runtime_root_mismatch"))
		}
		receipt, err := c.lifecycle.Store.ReserveProductionAdmission(request, c.servingBuildIdentity())
		if err != nil {
			return responseError("production_reservation_failed", err)
		}
		if c.afterReservationCommit != nil {
			c.afterReservationCommit()
		}
		return ResponseEnvelope{Result: receipt}
	case "lifecycle.codex.allocate":
		intent, err := lifecycle.DecodeCodexAllocationIntent(request.Params)
		if err != nil {
			return responseError("invalid_params", err)
		}
		status, err := c.allocateCodexSession(ctx, intent)
		if err != nil {
			return responseError("codex_allocation_failed", err)
		}
		return ResponseEnvelope{Result: status}
	case "lifecycle.admission.apply":
		plan, err := lifecycle.DecodeProductionAdmissionPlan(bytes.NewReader(request.Params))
		if err != nil {
			return responseError("invalid_params", err)
		}
		endpoints, err := c.applyProductionAdmission(ctx, plan)
		if err != nil {
			return responseError("production_admission_failed", err)
		}
		return ResponseEnvelope{Result: endpoints}
	case "lifecycle.endpoint.list":
		endpoints, err := c.lifecycle.Store.Endpoints()
		if err != nil {
			return responseError("endpoint_list_failed", err)
		}
		return ResponseEnvelope{Result: endpoints}
	case "lifecycle.roster":
		roster, err := c.lifecycle.Roster()
		if err != nil {
			return responseError("roster_failed", err)
		}
		return ResponseEnvelope{Result: roster}
	case "lifecycle.context.observe":
		var params struct {
			EndpointID string `json:"endpoint_id"`
		}
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		observation, err := c.lifecycle.ObserveContext(ctx, params.EndpointID)
		if err != nil {
			return responseError("context_observation_failed", err)
		}
		return ResponseEnvelope{Result: observation}
	case "lifecycle.control.issue":
		var params struct {
			EndpointID   string                `json:"endpoint_id"`
			Kind         lifecycle.CommandKind `json:"kind"`
			AuthorityRef string                `json:"authority_ref"`
			Instruction  string                `json:"instruction"`
		}
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		endpoint, err := c.lifecycle.Store.Endpoint(params.EndpointID)
		if err != nil {
			return responseError("endpoint_not_found", err)
		}
		command := lifecycle.NewCommand(endpoint, params.Kind, params.AuthorityRef, params.Instruction, time.Now().UTC())
		status, err := c.lifecycle.Issue(command)
		if err != nil {
			return responseError("control_refused", err)
		}
		return ResponseEnvelope{Result: status}
	case "lifecycle.control.status":
		var params struct {
			CommandID string `json:"command_id"`
		}
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		status, err := c.lifecycle.Status(params.CommandID)
		if err != nil {
			return responseError("control_not_found", err)
		}
		return ResponseEnvelope{Result: status}
	case "lifecycle.control.list":
		statuses, err := c.lifecycle.List()
		if err != nil {
			return responseError("lifecycle_list_failed", err)
		}
		return ResponseEnvelope{Result: statuses}
	case "lifecycle.rotation.create":
		var plan lifecycle.RotationPlan
		if err := json.Unmarshal(request.Params, &plan); err != nil {
			return responseError("invalid_params", err)
		}
		status, err := c.rotation.Create(plan)
		if err != nil {
			return responseError("rotation_refused", err)
		}
		return ResponseEnvelope{Result: status}
	case "lifecycle.rotation.status":
		var params struct {
			RotationID string `json:"rotation_id"`
		}
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		status, err := c.rotation.Status(params.RotationID)
		if err != nil {
			return responseError("rotation_not_found", err)
		}
		return ResponseEnvelope{Result: status}
	case "lifecycle.rotation.list":
		statuses, err := c.rotation.List()
		if err != nil {
			return responseError("rotation_list_failed", err)
		}
		return ResponseEnvelope{Result: statuses}
	case "lifecycle.supervision.create":
		var policy lifecycle.SupervisionPolicy
		if err := json.Unmarshal(request.Params, &policy); err != nil {
			return responseError("invalid_params", err)
		}
		status, err := c.supervision.Create(policy)
		if err != nil {
			return responseError("supervision_refused", err)
		}
		return ResponseEnvelope{Result: status}
	case "lifecycle.supervision.status":
		var params struct {
			PolicyID string `json:"policy_id"`
		}
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		status, err := c.supervision.Status(params.PolicyID)
		if err != nil {
			return responseError("supervision_not_found", err)
		}
		return ResponseEnvelope{Result: status}
	case "lifecycle.supervision.list":
		statuses, err := c.supervision.List()
		if err != nil {
			return responseError("supervision_list_failed", err)
		}
		return ResponseEnvelope{Result: statuses}
	case "autonomy.loop.create":
		var loop autonomy.OutcomeLoop
		if err := json.Unmarshal(request.Params, &loop); err != nil {
			return responseError("invalid_params", err)
		}
		if err := c.autonomy.Store.PutLoop(loop); err != nil {
			return responseError("autonomy_loop_refused", err)
		}
		return ResponseEnvelope{Result: loop}
	case "autonomy.loop.list":
		loops, err := c.autonomy.Store.Loops()
		if err != nil {
			return responseError("autonomy_list_failed", err)
		}
		return ResponseEnvelope{Result: loops}
	case "autonomy.loop.status":
		var params struct {
			LoopID string `json:"loop_id"`
		}
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		loop, err := c.autonomy.Store.Loop(params.LoopID)
		if err != nil {
			return responseError("autonomy_loop_not_found", err)
		}
		occurrences, err := c.autonomy.Store.Occurrences(params.LoopID)
		if err != nil {
			return responseError("autonomy_status_failed", err)
		}
		return ResponseEnvelope{Result: map[string]any{"loop": loop, "occurrences": occurrences}}
	case "autonomy.tick":
		if err := c.autonomy.Tick(ctx); err != nil {
			return responseError("autonomy_tick_failed", err)
		}
		return ResponseEnvelope{Result: map[string]any{"reconciled": true}}
	case "autonomy.attention.list":
		items, err := c.autonomy.Store.Attention()
		if err != nil {
			return responseError("attention_list_failed", err)
		}
		return ResponseEnvelope{Result: items}
	case "capability.lease.create":
		var lease capabilities.Lease
		if err := json.Unmarshal(request.Params, &lease); err != nil {
			return responseError("invalid_params", err)
		}
		if err := c.capabilities.Put(lease); err != nil {
			return responseError("capability_lease_refused", err)
		}
		return ResponseEnvelope{Result: lease}
	case "capability.lease.revoke":
		var params struct {
			LeaseID string `json:"lease_id"`
		}
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		if err := c.capabilities.Revoke(params.LeaseID); err != nil {
			return responseError("capability_revoke_failed", err)
		}
		return ResponseEnvelope{Result: map[string]any{"revoked": true}}
	case "meeting.artifact.admit":
		var params meetings.AdmitTranscriptRequest
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		artifact, err := c.meetings.AdmitTranscript(params)
		if err != nil {
			return responseError("meeting_artifact_refused", err)
		}
		return ResponseEnvelope{Result: artifact}
	case "meeting.snapshot":
		var params meetings.SnapshotRequest
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		snapshot, err := c.meetings.Snapshot(params)
		if err != nil {
			return responseError("meeting_snapshot_failed", err)
		}
		return ResponseEnvelope{Result: snapshot}
	case "meeting.interpretation.admit":
		var params meetings.MeetingInterpretation
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		interpretation, err := c.meetings.AdmitInterpretation(params)
		if err != nil {
			return responseError("meeting_interpretation_refused", err)
		}
		return ResponseEnvelope{Result: interpretation}
	case "meeting.action.decide":
		var params meetings.DecideActionRequest
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		decision, err := c.meetings.Decide(params)
		if err != nil {
			return responseError("meeting_action_decision_refused", err)
		}
		return ResponseEnvelope{Result: decision}
	case "meeting.capability.authorize":
		var params meetings.InvocationAuthorization
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		authorization, err := c.meetings.AuthorizeInvocation(params)
		if err != nil {
			return responseError("meeting_capability_refused", err)
		}
		return ResponseEnvelope{Result: authorization}
	case "meeting.capability.receipt.admit":
		var params meetings.InvocationReceipt
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		if err := c.meetings.RecordInvocationReceipt(params); err != nil {
			return responseError("meeting_capability_receipt_refused", err)
		}
		return ResponseEnvelope{Result: params}
	case "meeting.capability.reconcile":
		var params meetings.InvocationReconciliation
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		if err := c.meetings.ReconcileInvocation(params); err != nil {
			return responseError("meeting_capability_reconciliation_refused", err)
		}
		return ResponseEnvelope{Result: params}
	case "meeting.action.release":
		var params meetings.ReleaseActionRequest
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		packet, receipt, err := c.meetings.ReleaseAction(params)
		if err != nil {
			return responseError("meeting_action_release_refused", err)
		}
		return ResponseEnvelope{Result: map[string]any{"packet": packet, "receipt": receipt}}
	case "meeting.document-change.propose":
		var params meetings.ProposeDocumentChangeRequest
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		proposal, err := c.meetings.ProposeDocumentChange(params)
		if err != nil {
			return responseError("meeting_document_change_refused", err)
		}
		return ResponseEnvelope{Result: proposal}
	case "meeting.document-change.get":
		var params meetings.GetDocumentChangeRequest
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		material, err := c.meetings.GetDocumentChange(params)
		if err != nil {
			return responseError("meeting_document_change_not_available", err)
		}
		return ResponseEnvelope{Result: material}
	case "meeting.document-change.authorize":
		var params meetings.ReviewDocumentChangeRequest
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		result, err := c.meetings.AuthorizeDocumentChangeReview(params)
		if err != nil {
			return responseError("meeting_document_change_authorization_refused", err)
		}
		return ResponseEnvelope{Result: result}
	case "meeting.document-change.submit":
		var params delivery.DocumentChangeRequest
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		status, err := c.submitDocumentChange(ctx, params)
		if err != nil {
			return responseError("meeting_document_change_submission_failed", err)
		}
		return ResponseEnvelope{Result: status}
	case "knowledge.source.append":
		var source contextledger.SourceMessage
		if err := json.Unmarshal(request.Params, &source); err != nil {
			return responseError("invalid_params", err)
		}
		if err := c.contexts.AddSource(source); err != nil {
			return responseError("context_source_refused", err)
		}
		return ResponseEnvelope{Result: source}
	case "knowledge.summary.admit":
		var summary contextledger.Summary
		if err := json.Unmarshal(request.Params, &summary); err != nil {
			return responseError("invalid_params", err)
		}
		if err := c.contexts.AdmitSummary(summary); err != nil {
			return responseError("context_summary_refused", err)
		}
		return ResponseEnvelope{Result: summary}
	case "knowledge.context.manifest":
		var params struct {
			OrganizationID string `json:"organization_id"`
			ProjectID      string `json:"project_id"`
			SessionID      string `json:"session_id"`
		}
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		manifest, err := c.contexts.Manifest(params.OrganizationID, params.ProjectID, params.SessionID)
		if err != nil {
			return responseError("context_manifest_failed", err)
		}
		return ResponseEnvelope{Result: manifest}
	case "knowledge.memory.put":
		var item memory.Item
		if err := json.Unmarshal(request.Params, &item); err != nil {
			return responseError("invalid_params", err)
		}
		if err := c.memories.Put(item); err != nil {
			return responseError("memory_put_refused", err)
		}
		return ResponseEnvelope{Result: item}
	case "knowledge.memory.search":
		var params struct {
			OrganizationID string `json:"organization_id"`
			ProjectID      string `json:"project_id"`
			AccessScope    string `json:"access_scope"`
			Query          string `json:"query"`
			Limit          int    `json:"limit"`
		}
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		items, err := c.memories.Items(params.OrganizationID, params.ProjectID, params.AccessScope)
		if err != nil {
			return responseError("memory_load_failed", err)
		}
		index := memory.Index{Items: items}
		result, err := index.Search(ctx, params.OrganizationID, params.ProjectID, params.AccessScope, params.Query, params.Limit)
		if err != nil {
			return responseError("memory_search_failed", err)
		}
		return ResponseEnvelope{Result: result}
	case "debug.seed":
		if !c.Debug {
			return responseError("debug_disabled", errors.New("coordinator was not started with --debug"))
		}
		var params struct {
			State      domain.ExecutionState `json:"state"`
			SpawnChild bool                  `json:"spawn_child"`
		}
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		id, err := c.seed(params.State, params.SpawnChild)
		if err != nil {
			return responseError("seed_failed", err)
		}
		return ResponseEnvelope{Result: map[string]any{"execution_id": id}}
	case "debug.execute":
		if !c.Debug {
			return responseError("debug_disabled", errors.New("coordinator was not started with --debug"))
		}
		var params struct {
			Mode fake.Mode `json:"mode"`
		}
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		id, err := c.execute(ctx, params.Mode)
		if err != nil {
			return responseError("execute_failed", err)
		}
		return ResponseEnvelope{Result: map[string]any{"execution_id": id}}
	default:
		return responseError("method_not_found", fmt.Errorf("unknown method %q", request.Method))
	}
}

func (c *Coordinator) servingBuildIdentity() buildidentity.Identity {
	source := c.BuildIdentitySource
	if source == nil {
		source = buildidentity.ExecutableSource{}
	}
	return source.Current()
}

func (c *Coordinator) startLifecycleEndpoint(ctx context.Context, endpoint lifecycle.ActorEndpoint) error {
	run, err := c.lifecycle.Store.ClaimEndpointRun(endpoint, c.controllerInstanceID)
	if err != nil {
		return err
	}
	endpoint.ControllerInstanceID = run.ControllerInstanceID
	endpoint.ProcessIncarnation = run.ProcessIncarnation
	var startErr error
	if c.endpointStarter != nil {
		startErr = c.endpointStarter(ctx, endpoint)
	} else {
		switch endpoint.Provider {
		case lifecycle.ProviderClaude:
			startErr = c.claude.Start(ctx, endpoint)
		case lifecycle.ProviderCodex:
			startErr = c.codex.Start(ctx, endpoint)
		default:
			startErr = errors.New("lifecycle provider unsupported")
		}
	}
	if startErr != nil {
		_ = c.lifecycle.Store.ReleaseEndpointRun(endpoint.EndpointID, run.ControllerInstanceID, run.ProcessIncarnation)
	}
	return startErr
}

func (c *Coordinator) applyProductionAdmission(ctx context.Context, plan lifecycle.ProductionAdmissionPlan) ([]lifecycle.ActorEndpoint, error) {
	c.admissionMu.Lock()
	defer c.admissionMu.Unlock()
	if c.lifecycle == nil || c.lifecycle.Store == nil || c.lifecycle.Bindings == nil {
		return nil, errors.New("lifecycle.production_admission_unavailable")
	}
	serving := c.servingBuildIdentity()
	if err := serving.Validate(); err != nil {
		return nil, fmt.Errorf("lifecycle.production_admission_serving_build_invalid: %w", err)
	}
	if plan.RuntimeReleaseSHA != serving.Revision {
		return nil, errors.New("lifecycle.production_admission_runtime_release_mismatch")
	}
	if plan.RuntimeRoot != c.RuntimeRoot {
		return nil, errors.New("lifecycle.production_admission_runtime_root_mismatch")
	}
	if plan.ClaudePermissionMode != c.ClaudePermissionMode {
		return nil, errors.New("lifecycle.production_admission_claude_permission_mismatch")
	}
	if err := plan.VerifyReservation(); err != nil {
		return nil, err
	}
	if err := plan.VerifyCodexAllocation(); err != nil {
		return nil, err
	}
	endpoints, err := plan.ActorEndpoints(time.Now().UTC())
	if err != nil {
		return nil, err
	}
	recorded, err := c.lifecycle.Store.ProductionAdmissionRecorded(plan)
	if err != nil {
		return nil, err
	}
	storedEndpoints, err := c.lifecycle.Store.Endpoints()
	if err != nil {
		return nil, err
	}
	for _, expected := range endpoints {
		if err := c.lifecycle.Bindings.VerifyBinding(expected); err != nil {
			return nil, err
		}
		for _, stored := range storedEndpoints {
			if stored.OrganizationID == expected.OrganizationID && stored.ProjectID == expected.ProjectID && stored.Seat == expected.Seat && stored.State == lifecycle.EndpointActive && stored.EndpointID != expected.EndpointID {
				return nil, errors.New("lifecycle.production_admission_active_endpoint_conflict")
			}
			if stored.EndpointID != expected.EndpointID {
				continue
			}
			if !recorded {
				return nil, errors.New("lifecycle.production_admission_preexisting_endpoint")
			}
			if !sameProductionEndpointIdentity(stored, expected) {
				return nil, lifecycle.ErrIdentityConflict
			}
			if run, runErr := c.lifecycle.Store.LatestEndpointRun(expected.EndpointID); runErr == nil && (run.EndpointID != expected.EndpointID || run.ControllerID != expected.ControllerID || run.ProviderSessionID != expected.ProviderSessionID) {
				return nil, errors.New("lifecycle.production_admission_run_identity_mismatch")
			}
		}
	}
	if err := c.lifecycle.Store.RecordProductionAdmission(plan); err != nil {
		return nil, err
	}
	if err := c.lifecycle.Store.AppendProductionAdmissionEvent(lifecycle.ProductionAdmissionEvent{SchemaVersion: lifecycle.SchemaVersion, AdmissionID: plan.AdmissionID, State: lifecycle.ProductionAdmissionIntentRecorded, OccurredAt: time.Now().UTC()}); err != nil {
		return nil, err
	}
	result := make([]lifecycle.ActorEndpoint, 0, len(endpoints))
	for _, expected := range endpoints {
		stored, storedErr := c.lifecycle.Store.Endpoint(expected.EndpointID)
		if errors.Is(storedErr, os.ErrNotExist) {
			if err := c.admitAndStartProductionLifecycleEndpoint(ctx, expected); err != nil {
				return nil, err
			}
			if err := c.lifecycle.Store.AppendProductionAdmissionEvent(productionAdmissionStartedEvent(plan.AdmissionID, expected)); err != nil {
				return nil, err
			}
			if c.afterAdmissionStep != nil {
				if err := c.afterAdmissionStep(expected.Seat); err != nil {
					return nil, err
				}
			}
			result = append(result, expected)
			continue
		}
		if storedErr != nil {
			return nil, storedErr
		}
		if run, runErr := c.lifecycle.Store.LatestEndpointRun(stored.EndpointID); runErr == nil && run.State == lifecycle.EndpointRunClaimed && run.ControllerInstanceID == c.controllerInstanceID && run.ControllerID == stored.ControllerID && run.ProviderSessionID == stored.ProviderSessionID {
			if err := c.lifecycle.Store.AppendProductionAdmissionEvent(productionAdmissionStartedEvent(plan.AdmissionID, stored)); err != nil {
				return nil, err
			}
			result = append(result, stored)
			continue
		}
		if stored.State != lifecycle.EndpointActive && stored.State != lifecycle.EndpointDisconnected && stored.State != lifecycle.EndpointProvisional {
			return nil, errors.New("lifecycle.production_admission_endpoint_not_restartable")
		}
		if err := c.startLifecycleEndpoint(ctx, stored); err != nil {
			return nil, err
		}
		if err := c.lifecycle.Store.AppendProductionAdmissionEvent(productionAdmissionStartedEvent(plan.AdmissionID, stored)); err != nil {
			return nil, err
		}
		if c.afterAdmissionStep != nil {
			if err := c.afterAdmissionStep(stored.Seat); err != nil {
				return nil, err
			}
		}
		result = append(result, stored)
	}
	for i := range result {
		from := result[i].State
		if from == lifecycle.EndpointProvisional || from == lifecycle.EndpointDisconnected {
			if err := c.lifecycle.Store.TransitionEndpoint(result[i].EndpointID, from, lifecycle.EndpointActive, "reviewed production triad fully started"); err != nil {
				return nil, err
			}
			result[i].State = lifecycle.EndpointActive
		}
	}
	if c.beforeAdmissionTerminal != nil {
		if err := c.beforeAdmissionTerminal(plan.AdmissionID); err != nil {
			return nil, err
		}
	}
	if err := c.lifecycle.Store.AppendProductionAdmissionEvent(lifecycle.ProductionAdmissionEvent{SchemaVersion: lifecycle.SchemaVersion, AdmissionID: plan.AdmissionID, State: lifecycle.ProductionAdmissionTriadActivated, OccurredAt: time.Now().UTC()}); err != nil {
		return nil, err
	}
	return result, nil
}

func productionAdmissionStartedEvent(admissionID string, endpoint lifecycle.ActorEndpoint) lifecycle.ProductionAdmissionEvent {
	return lifecycle.ProductionAdmissionEvent{SchemaVersion: lifecycle.SchemaVersion, AdmissionID: admissionID, State: lifecycle.ProductionAdmissionProviderStarted, Seat: endpoint.Seat, BindingID: endpoint.BindingID, EndpointID: endpoint.EndpointID, ControllerID: endpoint.ControllerID, ProviderSessionID: endpoint.ProviderSessionID, OccurredAt: time.Now().UTC()}
}

func sameProductionEndpointIdentity(stored, expected lifecycle.ActorEndpoint) bool {
	return stored.SchemaVersion == expected.SchemaVersion && stored.AdmissionID == expected.AdmissionID && stored.EndpointID == expected.EndpointID && stored.OrganizationID == expected.OrganizationID && stored.ProjectID == expected.ProjectID && stored.Seat == expected.Seat && stored.BindingID == expected.BindingID && stored.LeaseEpoch == expected.LeaseEpoch && stored.RuntimeID == expected.RuntimeID && stored.BindingRoot == expected.BindingRoot && strings.Join(stored.DeclaredSeats, ",") == strings.Join(expected.DeclaredSeats, ",") && stored.CapsuleID == expected.CapsuleID && stored.CapsuleRef == expected.CapsuleRef && stored.CapsuleSHA256 == expected.CapsuleSHA256 && stored.ExternalSubjectID == expected.ExternalSubjectID && stored.ExternalSubject == expected.ExternalSubject && stored.Provider == expected.Provider && stored.ProviderSessionID == expected.ProviderSessionID && stored.Mode == expected.Mode && stored.ControllerID == expected.ControllerID && stored.Generation == expected.Generation && stored.Worktree == expected.Worktree && stored.Agent == expected.Agent && stored.Capabilities == expected.Capabilities
}

func (c *Coordinator) allocateCodexSession(ctx context.Context, intent lifecycle.CodexAllocationIntent) (lifecycle.CodexAllocationStatus, error) {
	c.allocationMu.Lock()
	defer c.allocationMu.Unlock()
	if c.lifecycle == nil || c.lifecycle.Store == nil || c.codex == nil {
		return lifecycle.CodexAllocationStatus{}, errors.New("lifecycle.codex_allocator_unavailable")
	}
	status, err := c.lifecycle.Store.CodexAllocationStatus(intent.AllocationID)
	if err == nil {
		if status.Intent != intent {
			return status, lifecycle.ErrIdentityConflict
		}
		if status.Terminal == nil {
			if holdErr := c.lifecycle.Store.HoldCodexAllocation(intent.AllocationID, "prior thread/start outcome is unresolved; blind retry refused", time.Now().UTC()); holdErr != nil {
				return status, holdErr
			}
			return c.lifecycle.Store.CodexAllocationStatus(intent.AllocationID)
		}
		return status, nil
	}
	if !errors.Is(err, os.ErrNotExist) {
		return lifecycle.CodexAllocationStatus{}, err
	}
	if _, err := c.lifecycle.Store.BeginCodexAllocation(intent); err != nil {
		return lifecycle.CodexAllocationStatus{}, err
	}
	providerSessionID, allocationErr := c.codex.Allocate(ctx, intent)
	if allocationErr != nil {
		reason := "provider refused fresh Codex thread allocation before a session id was observed"
		terminal := c.lifecycle.Store.RefuseCodexAllocation
		if lifecycle.IsCodexAllocationAmbiguous(allocationErr) {
			reason = "thread/start outcome is uncertain; blind retry refused and no binding or endpoint may be recorded"
			terminal = c.lifecycle.Store.HoldCodexAllocation
		}
		if err := terminal(intent.AllocationID, reason, time.Now().UTC()); err != nil {
			return lifecycle.CodexAllocationStatus{}, errors.Join(allocationErr, err)
		}
		return c.lifecycle.Store.CodexAllocationStatus(intent.AllocationID)
	}
	if c.afterCodexAllocate != nil {
		if err := c.afterCodexAllocate(intent); err != nil {
			return lifecycle.CodexAllocationStatus{}, err
		}
	}
	if err := c.lifecycle.Store.CompleteCodexAllocation(intent.AllocationID, providerSessionID, time.Now().UTC()); err != nil {
		return lifecycle.CodexAllocationStatus{}, err
	}
	return c.lifecycle.Store.CodexAllocationStatus(intent.AllocationID)
}

func (c *Coordinator) closeLifecycleEndpoint(endpoint lifecycle.ActorEndpoint) error {
	run, runErr := c.lifecycle.Store.LatestEndpointRun(endpoint.EndpointID)
	if runErr == nil {
		endpoint.ControllerInstanceID = run.ControllerInstanceID
		endpoint.ProcessIncarnation = run.ProcessIncarnation
	}
	var err error
	switch endpoint.Provider {
	case lifecycle.ProviderClaude:
		err = c.claude.Close(endpoint.EndpointID)
	case lifecycle.ProviderCodex:
		err = c.codex.Close(endpoint.EndpointID)
	}
	if err != nil {
		return err
	}
	if runErr == nil && run.State == lifecycle.EndpointRunClaimed && run.ControllerInstanceID == c.controllerInstanceID {
		return c.lifecycle.Store.ReleaseEndpointRun(endpoint.EndpointID, run.ControllerInstanceID, run.ProcessIncarnation)
	}
	return nil
}

func (c *Coordinator) Provision(ctx context.Context, endpoint lifecycle.ActorEndpoint) error {
	if endpoint.State != lifecycle.EndpointProvisional {
		return errors.New("lifecycle successor must be provisional")
	}
	return c.admitAndStartLifecycleEndpoint(ctx, endpoint)
}

func (c *Coordinator) Stop(_ context.Context, endpoint lifecycle.ActorEndpoint) error {
	return c.closeLifecycleEndpoint(endpoint)
}

func (c *Coordinator) admitAndStartLifecycleEndpoint(ctx context.Context, endpoint lifecycle.ActorEndpoint) error {
	return c.admitAndStartLifecycleEndpointWithRegistration(ctx, endpoint, false)
}

func (c *Coordinator) admitAndStartProductionLifecycleEndpoint(ctx context.Context, endpoint lifecycle.ActorEndpoint) error {
	return c.admitAndStartLifecycleEndpointWithRegistration(ctx, endpoint, true)
}

func (c *Coordinator) admitAndStartLifecycleEndpointWithRegistration(ctx context.Context, endpoint lifecycle.ActorEndpoint, production bool) error {
	prior, priorErr := c.lifecycle.Store.Endpoint(endpoint.EndpointID)
	var registerErr error
	if production {
		registerErr = c.lifecycle.RegisterProductionEndpoint(endpoint)
	} else {
		registerErr = c.lifecycle.RegisterEndpoint(endpoint)
	}
	if registerErr != nil {
		return registerErr
	}
	if err := c.startLifecycleEndpoint(ctx, endpoint); err != nil {
		if endpoint.State == lifecycle.EndpointActive {
			_ = c.lifecycle.Store.TransitionEndpoint(endpoint.EndpointID, lifecycle.EndpointActive, lifecycle.EndpointDisconnected, "managed provider failed to start")
		} else {
			_ = c.lifecycle.Store.TransitionEndpoint(endpoint.EndpointID, lifecycle.EndpointProvisional, lifecycle.EndpointRetired, "provisional provider failed to start")
		}
		return err
	}
	if priorErr == nil && prior.State == lifecycle.EndpointDisconnected {
		if err := c.lifecycle.Store.TransitionEndpoint(endpoint.EndpointID, lifecycle.EndpointDisconnected, lifecycle.EndpointActive, "managed provider reconnected"); err != nil {
			_ = c.closeLifecycleEndpoint(endpoint)
			return err
		}
	}
	return nil
}

func (c *Coordinator) restoreLifecycleEndpoints(ctx context.Context) error {
	endpoints, err := c.lifecycle.Store.Endpoints()
	if err != nil {
		return err
	}
	for _, endpoint := range endpoints {
		if (endpoint.State != lifecycle.EndpointActive && endpoint.State != lifecycle.EndpointProvisional) || endpoint.OwnershipExpiresAt.Before(time.Now().UTC()) {
			continue
		}
		if required, requirementErr := c.lifecycle.Store.ProductionAdmissionRequired(endpoint); requirementErr != nil {
			return requirementErr
		} else if required {
			if err := c.lifecycle.Store.VerifyProductionEndpointAdmission(endpoint, true); err != nil {
				if c.Logger != nil {
					c.Logger.Error("production admission endpoint restore refused", "endpoint_id", endpoint.EndpointID, "error", err)
				}
				continue
			}
		}
		if endpoint.State == lifecycle.EndpointActive {
			if err := c.lifecycle.Bindings.VerifyBinding(endpoint); err != nil {
				c.Logger.Error("lifecycle endpoint binding restore refused", "endpoint_id", endpoint.EndpointID, "error", err)
				_ = c.lifecycle.Store.TransitionEndpoint(endpoint.EndpointID, lifecycle.EndpointActive, lifecycle.EndpointDisconnected, "binding verification failed before provider restore")
				continue
			}
		}
		switch endpoint.Provider {
		case lifecycle.ProviderClaude:
			hasConversation, evidenceErr := c.lifecycleEndpointHasInjection(endpoint.EndpointID)
			if evidenceErr != nil {
				return evidenceErr
			}
			var restoreErr error
			if hasConversation {
				restoreErr = c.claude.Restore(ctx, endpoint)
			} else {
				// Claude does not persist a --session-id until the first turn.
				// Starting a zero-injection endpoint is safe; attempting --resume
				// would create a decorative process that fails on first control.
				restoreErr = c.claude.Start(ctx, endpoint)
			}
			if restoreErr != nil {
				c.Logger.Error("restore Claude lifecycle endpoint failed", "endpoint_id", endpoint.EndpointID, "error", restoreErr)
				if endpoint.State == lifecycle.EndpointActive {
					_ = c.lifecycle.Store.TransitionEndpoint(endpoint.EndpointID, lifecycle.EndpointActive, lifecycle.EndpointDisconnected, "provider restore failed")
				} else {
					_ = c.lifecycle.Store.TransitionEndpoint(endpoint.EndpointID, lifecycle.EndpointProvisional, lifecycle.EndpointRetired, "provisional provider restore failed")
				}
				continue
			}
		case lifecycle.ProviderCodex:
			if err := c.codex.Start(ctx, endpoint); err != nil {
				c.Logger.Error("restore Codex lifecycle endpoint failed", "endpoint_id", endpoint.EndpointID, "error", err)
				if endpoint.State == lifecycle.EndpointActive {
					_ = c.lifecycle.Store.TransitionEndpoint(endpoint.EndpointID, lifecycle.EndpointActive, lifecycle.EndpointDisconnected, "provider restore failed")
				} else {
					_ = c.lifecycle.Store.TransitionEndpoint(endpoint.EndpointID, lifecycle.EndpointProvisional, lifecycle.EndpointRetired, "provisional provider restore failed")
				}
				continue
			}
		}
	}
	return nil
}

func (c *Coordinator) lifecycleEndpointHasInjection(endpointID string) (bool, error) {
	commands, err := c.lifecycle.List()
	if err != nil {
		return false, err
	}
	for _, command := range commands {
		if command.Command.EndpointID == endpointID && len(command.Injections) > 0 {
			return true, nil
		}
	}
	return false, nil
}

func (c *Coordinator) runLifecycleSupervisor(ctx context.Context) {
	ticker := time.NewTicker(c.LifecycleTick)
	defer ticker.Stop()
	for {
		select {
		case <-ctx.Done():
			return
		case <-ticker.C:
			if err := c.renewOwnedLifecycleEndpoints(time.Now().UTC()); err != nil && c.Logger != nil {
				c.Logger.Error("endpoint ownership renewal failed", "error", err)
			}
			if err := c.lifecycle.Tick(ctx); err != nil && c.Logger != nil {
				c.Logger.Error("lifecycle reconciliation failed", "error", err)
			}
			if err := c.rotation.Tick(ctx); err != nil && c.Logger != nil {
				c.Logger.Error("rotation reconciliation failed", "error", err)
			}
			if err := c.supervision.Tick(ctx); err != nil && c.Logger != nil {
				c.Logger.Error("standing supervision reconciliation failed", "error", err)
			}
			loops, loopErr := c.autonomy.Store.Loops()
			if loopErr != nil && c.Logger != nil {
				c.Logger.Error("outcome-loop census failed", "error", loopErr)
			}
			for _, loop := range loops {
				if loop.Enabled {
					_ = c.autonomyQueue.Add(loop.LoopID)
				}
			}
			c.reconcileOutcomeReceipts()
		}
	}
}

func (c *Coordinator) renewOwnedLifecycleEndpoints(now time.Time) error {
	endpoints, err := c.lifecycle.Store.Endpoints()
	if err != nil {
		return err
	}
	var failures []error
	for _, endpoint := range endpoints {
		if endpoint.State != lifecycle.EndpointActive || endpoint.OwnershipExpiresAt.Sub(now) > lifecycle.EndpointRenewalLeadTime {
			continue
		}
		request := lifecycle.EndpointOwnershipRenewalRequest{SchemaVersion: lifecycle.SchemaVersion, RenewalID: domain.MustNewID("renewal"), EndpointID: endpoint.EndpointID, ControllerID: endpoint.ControllerID, BindingID: endpoint.BindingID, LeaseEpoch: endpoint.LeaseEpoch, Generation: endpoint.Generation, TTLSeconds: int64(lifecycle.DefaultEndpointOwnershipTTL / time.Second), RequestedAt: now}
		if _, err := c.lifecycle.RenewEndpointOwnership(request); err != nil {
			failures = append(failures, fmt.Errorf("%s: %w", endpoint.EndpointID, err))
		}
	}
	return errors.Join(failures...)
}

type autonomyDispatcher struct {
	lifecycle    *lifecycle.Controller
	capabilities *capabilities.Store
}

func (d autonomyDispatcher) Dispatch(_ context.Context, loop autonomy.OutcomeLoop, occurrence autonomy.Occurrence) (string, error) {
	if !loop.Isolation.ReadyAt(time.Now().UTC()) {
		return "", errors.New("autonomy.isolation_not_enforced")
	}
	if err := d.capabilities.Authorize(loop.CapabilityLeaseID, loop.OrganizationID, loop.ProjectID, loop.LoopID, loop.RequiredOperation, loop.RequiredResource); err != nil {
		return "", err
	}
	endpoint, err := d.lifecycle.Store.Endpoint(loop.ExecutorEndpointID)
	if err != nil {
		return "", err
	}
	command := lifecycle.NewCommand(endpoint, lifecycle.CommandOutcomeOccurrence, loop.AuthorityRef, loop.Instruction+"\nOccurrence: "+occurrence.OccurrenceID+"\nIdempotency key: "+occurrence.IdempotencyKey, time.Now().UTC())
	command.CausationRef = occurrence.OccurrenceID
	status, err := d.lifecycle.Issue(command)
	if err != nil {
		return "", err
	}
	return status.Command.CommandID, nil
}

func (c *Coordinator) reconcileOutcomeReceipts() {
	loops, err := c.autonomy.Store.Loops()
	if err != nil {
		return
	}
	for _, loop := range loops {
		occurrences, _ := c.autonomy.Store.Occurrences(loop.LoopID)
		for _, occurrence := range occurrences {
			if occurrence.State != autonomy.OccurrenceDispatched || occurrence.CommandID == "" {
				continue
			}
			status, err := c.lifecycle.Status(occurrence.CommandID)
			if err != nil {
				continue
			}
			if status.State == lifecycle.StateCompleted {
				_ = c.autonomy.Complete(occurrence.OccurrenceID, true, "binding-fenced receipt admitted")
			}
			if status.State == lifecycle.StateHeld || status.State == lifecycle.StateRefused || status.State == lifecycle.StateExpired {
				_ = c.autonomy.Complete(occurrence.OccurrenceID, false, string(status.State))
			}
		}
	}
}

func (c *Coordinator) releaseOwnedEndpointRuns() {
	endpoints, err := c.lifecycle.Store.Endpoints()
	if err != nil {
		return
	}
	for _, endpoint := range endpoints {
		run, err := c.lifecycle.Store.LatestEndpointRun(endpoint.EndpointID)
		if err == nil && run.State == lifecycle.EndpointRunClaimed && run.ControllerInstanceID == c.controllerInstanceID {
			_ = c.lifecycle.Store.ReleaseEndpointRun(endpoint.EndpointID, run.ControllerInstanceID, run.ProcessIncarnation)
		}
	}
}

func responseError(code string, err error) ResponseEnvelope {
	return ResponseEnvelope{Error: &ErrorEnvelope{Code: code, Message: err.Error()}}
}

func (c *Coordinator) seed(target domain.ExecutionState, spawn bool) (domain.ExecutionID, error) {
	executionID := domain.ExecutionID(domain.MustNewID(domain.ExecutionPrefix))
	request := domain.ExecutionRequest{
		SchemaVersion:  1,
		ExecutionID:    executionID,
		OrganizationID: domain.OrganizationID(domain.MustNewID(domain.OrganizationPrefix)),
		TurnID:         domain.TurnID(domain.MustNewID(domain.TurnPrefix)),
		CreatedAt:      time.Now().UTC(),
		Debug:          true,
	}
	if _, err := c.store.CreateRequest(request); err != nil {
		return "", err
	}
	path, err := statePath(target)
	if err != nil {
		return "", err
	}
	var previous domain.ExecutionState
	for _, next := range path {
		if previous != "" {
			if err := domain.ValidateTransition(previous, next); err != nil {
				return "", err
			}
		}
		if err := c.store.AppendEvent(domain.ExecutionEvent{SchemaVersion: 1, ExecutionID: executionID, From: previous, To: next, Reason: "debug fault-injection seed"}); err != nil {
			return "", err
		}
		previous = next
	}
	if err := c.store.ReplaceState(executionID, target); err != nil {
		return "", err
	}
	if spawn {
		if target != domain.StateRunning {
			return "", errors.New("synthetic child may only be spawned for RUNNING")
		}
		manager := ProcessManager{Executable: c.Executable, Store: c.store}
		if _, err := manager.StartSynthetic(executionID); err != nil {
			return "", err
		}
	}
	_, err = c.repairIndex()
	return executionID, err
}

func (c *Coordinator) execute(ctx context.Context, mode fake.Mode) (domain.ExecutionID, error) {
	switch mode {
	case fake.Complete, fake.Fail, fake.Block:
	default:
		return "", fmt.Errorf("unsupported fake runtime mode %q", mode)
	}
	executionID := domain.ExecutionID(domain.MustNewID(domain.ExecutionPrefix))
	payload, _ := json.Marshal(map[string]any{"runtime": "fake", "mode": mode})
	request := domain.ExecutionRequest{
		SchemaVersion:  1,
		ExecutionID:    executionID,
		OrganizationID: domain.OrganizationID(domain.MustNewID(domain.OrganizationPrefix)),
		TurnID:         domain.TurnID(domain.MustNewID(domain.TurnPrefix)),
		CreatedAt:      time.Now().UTC(),
		Debug:          true,
		Payload:        payload,
	}
	requestBytes, err := c.store.CreateRequest(request)
	if err != nil {
		return "", err
	}
	if err := c.appendTransition(executionID, "", domain.StateQueued, "debug execution created"); err != nil {
		return "", err
	}
	if err := c.appendTransition(executionID, domain.StateQueued, domain.StateAdmitted, "debug execution admitted"); err != nil {
		return "", err
	}
	if err := c.appendTransition(executionID, domain.StateAdmitted, domain.StatePreparing, "fake runtime preparing"); err != nil {
		return "", err
	}
	runtime := c.RuntimeFactory(mode)
	if _, err := runtime.Probe(ctx); err != nil {
		if finishErr := c.finishExecution(executionID, requestBytes, domain.StatePreparing, domain.StateFailed, "runtime probe failed: "+err.Error()); finishErr != nil {
			return "", errors.Join(err, finishErr)
		}
		return executionID, nil
	}
	handle, err := runtime.Start(ctx, providers.TurnRequest{
		ExecutionID: executionID,
		TurnID:      request.TurnID,
		Input:       payload,
	}, func(event providers.Event) error {
		data, err := json.Marshal(event)
		if err != nil {
			return err
		}
		return c.store.AppendRuntimeEvent(executionID, data)
	})
	if err != nil {
		if finishErr := c.finishExecution(executionID, requestBytes, domain.StatePreparing, domain.StateFailed, "runtime start failed: "+err.Error()); finishErr != nil {
			return "", errors.Join(err, finishErr)
		}
		return executionID, nil
	}
	if err := c.appendTransition(executionID, domain.StatePreparing, domain.StateRunning, "fake runtime started"); err != nil {
		return "", err
	}
	go func() {
		result, waitErr := runtime.Wait(ctx, handle)
		if ctx.Err() != nil {
			return
		}
		if waitErr != nil {
			if err := c.finishExecution(executionID, requestBytes, domain.StateRunning, domain.StateFailed, "runtime failed: "+waitErr.Error()); err != nil {
				c.Logger.Error("finish failed debug execution", "execution_id", executionID, "error", err)
			}
			return
		}
		if !result.Completed {
			if err := c.finishExecution(executionID, requestBytes, domain.StateRunning, domain.StateFailed, "runtime ended without completion"); err != nil {
				c.Logger.Error("finish incomplete debug execution", "execution_id", executionID, "error", err)
			}
			return
		}
		if err := c.appendTransition(executionID, domain.StateRunning, domain.StateVerifying, "fake result entered verification"); err != nil {
			c.Logger.Error("verify debug execution", "execution_id", executionID, "error", err)
			return
		}
		if err := c.finishExecution(executionID, requestBytes, domain.StateVerifying, domain.StateSucceeded, "fake runtime completed"); err != nil {
			c.Logger.Error("finish completed debug execution", "execution_id", executionID, "error", err)
		}
	}()
	return executionID, nil
}

func (c *Coordinator) appendTransition(id domain.ExecutionID, from, to domain.ExecutionState, reason string) error {
	if err := c.store.AppendEvent(domain.ExecutionEvent{
		SchemaVersion: 1,
		ExecutionID:   id,
		From:          from,
		To:            to,
		Reason:        reason,
	}); err != nil {
		return err
	}
	return c.store.ReplaceState(id, to)
}

func (c *Coordinator) finishExecution(
	id domain.ExecutionID,
	requestBytes []byte,
	from domain.ExecutionState,
	to domain.ExecutionState,
	reason string,
) error {
	c.projectionMu.Lock()
	defer c.projectionMu.Unlock()
	if err := c.appendTransition(id, from, to, reason); err != nil {
		return err
	}
	receipt := domain.ExecutionReceipt{
		SchemaVersion: 1,
		ReceiptID:     domain.ReceiptID(domain.MustNewID(domain.ReceiptPrefix)),
		ExecutionID:   id,
		RequestDigest: domain.Digest(requestBytes),
		State:         to,
		CompletedAt:   time.Now().UTC(),
		Reason:        reason,
	}
	if _, err := c.store.CreateReceipt(receipt, requestBytes); err != nil {
		return err
	}
	_, err := c.store.RepairIndex()
	return err
}

func (c *Coordinator) repairIndex() ([]store.IndexRow, error) {
	c.projectionMu.Lock()
	defer c.projectionMu.Unlock()
	return c.store.RepairIndex()
}

func statePath(target domain.ExecutionState) ([]domain.ExecutionState, error) {
	base := []domain.ExecutionState{domain.StateQueued}
	switch target {
	case domain.StateQueued:
		return base, nil
	case domain.StateAdmitted:
		return append(base, domain.StateAdmitted), nil
	case domain.StatePreparing:
		return append(base, domain.StateAdmitted, domain.StatePreparing), nil
	case domain.StateRunning:
		return append(base, domain.StateAdmitted, domain.StatePreparing, domain.StateRunning), nil
	case domain.StateWaitingApproval:
		return append(base, domain.StateAdmitted, domain.StatePreparing, domain.StateRunning, domain.StateWaitingApproval), nil
	case domain.StateVerifying:
		return append(base, domain.StateAdmitted, domain.StatePreparing, domain.StateRunning, domain.StateVerifying), nil
	case domain.StateCancelling:
		return append(base, domain.StateAdmitted, domain.StatePreparing, domain.StateRunning, domain.StateCancelling), nil
	default:
		return nil, fmt.Errorf("debug seed does not support state %s", target)
	}
}
~~~~

### Source: internal/processidentity/identity.go

Commit: `019d9986dc78631e46e9d9cd0fe092b17b41fee2`. SHA-256: `5b952fb7cfb331855327102eba4082e54af3bcad2483d95d1ec1cc5a25cb810c`. Complete file, 38 lines.

~~~~go
// Package processidentity obtains process birth and peer identity from the kernel.
// A process identity is an execution fence, not organizational authorization.
package processidentity

import (
	"errors"
	"net"
)

type Identity struct {
	PID        int    `json:"pid"`
	UID        uint32 `json:"uid"`
	ParentPID  int    `json:"parent_pid"`
	Birth      string `json:"birth"`
	Executable string `json:"executable"`
}

// Peer observes the kernel-authenticated connecting process, not a PID supplied
// in a request, then checks that the observed process has the socket's owner UID.
func Peer(conn *net.UnixConn) (Identity, error) {
	pid, uid, err := peerCredentials(conn)
	if err != nil {
		return Identity{}, errors.New("processidentity.peer_unavailable")
	}
	identity, err := Observe(pid)
	if err != nil || identity.UID != uid {
		return Identity{}, errors.New("processidentity.peer_changed")
	}
	return identity, nil
}

func Verify(expected Identity) error {
	current, err := Observe(expected.PID)
	if err != nil || current != expected {
		return errors.New("processidentity.incarnation_changed")
	}
	return nil
}
~~~~

### Source: internal/processidentity/identity_darwin.go

Commit: `019d9986dc78631e46e9d9cd0fe092b17b41fee2`. SHA-256: `b89cbd4b78b1312ad5c9d60cc9e2e3b0f3815452b2ba1b5e64f7433e0d50c92a`. Complete file, 75 lines.

~~~~go
//go:build darwin

package processidentity

import (
	"bytes"
	"errors"
	"fmt"
	"net"
	"path/filepath"
	"strings"

	"golang.org/x/sys/unix"
)

func Observe(pid int) (Identity, error) {
	if pid < 1 {
		return Identity{}, errors.New("processidentity.pid_invalid")
	}
	before, err := unix.SysctlKinfoProc("kern.proc.pid", pid)
	if err != nil || before.Proc.P_pid != int32(pid) || before.Proc.P_starttime.Sec <= 0 {
		return Identity{}, errors.New("processidentity.process_unavailable")
	}
	boot, err := unix.Sysctl("kern.bootsessionuuid")
	if err != nil || strings.TrimSpace(boot) == "" {
		return Identity{}, errors.New("processidentity.boot_unavailable")
	}
	// KERN_PROCARGS2 starts with argc, then the kernel executable path. Remaining
	// argv/environment bytes may contain secrets and are never exposed or logged.
	args, err := unix.SysctlRaw("kern.procargs2", pid)
	if err != nil || len(args) < 5 {
		return Identity{}, errors.New("processidentity.executable_unavailable")
	}
	end := bytes.IndexByte(args[4:], 0)
	if end <= 0 {
		return Identity{}, errors.New("processidentity.executable_unavailable")
	}
	path := string(args[4 : 4+end])
	if !filepath.IsAbs(path) {
		return Identity{}, errors.New("processidentity.executable_unavailable")
	}
	after, err := unix.SysctlKinfoProc("kern.proc.pid", pid)
	if err != nil || before.Proc.P_pid != after.Proc.P_pid || before.Proc.P_starttime != after.Proc.P_starttime || before.Eproc.Ucred.Uid != after.Eproc.Ucred.Uid || before.Eproc.Ppid != after.Eproc.Ppid {
		return Identity{}, errors.New("processidentity.process_changed")
	}
	return Identity{PID: pid, UID: before.Eproc.Ucred.Uid, ParentPID: int(before.Eproc.Ppid), Birth: fmt.Sprintf("darwin:%s:%d:%d", boot, before.Proc.P_starttime.Sec, before.Proc.P_starttime.Usec), Executable: path}, nil
}

func peerCredentials(conn *net.UnixConn) (int, uint32, error) {
	if conn == nil {
		return 0, 0, errors.New("processidentity.peer_unavailable")
	}
	raw, err := conn.SyscallConn()
	if err != nil {
		return 0, 0, err
	}
	var pid int
	var uid uint32
	var socketErr error
	err = raw.Control(func(fd uintptr) {
		pid, socketErr = unix.GetsockoptInt(int(fd), unix.SOL_LOCAL, unix.LOCAL_PEERPID)
		if socketErr != nil {
			return
		}
		var credential *unix.Xucred
		credential, socketErr = unix.GetsockoptXucred(int(fd), unix.SOL_LOCAL, unix.LOCAL_PEERCRED)
		if socketErr == nil {
			uid = credential.Uid
		}
	})
	if err != nil {
		return 0, 0, err
	}
	return pid, uid, socketErr
}
~~~~

### Source: internal/processidentity/identity_linux.go

Commit: `019d9986dc78631e46e9d9cd0fe092b17b41fee2`. SHA-256: `a9a2cc944b7c871d0588e0d9930112f15cf0f1c4ceae3dd0e5fdd4a1e1cddefb`. Complete file, 91 lines.

~~~~go
//go:build linux

package processidentity

import (
	"errors"
	"net"
	"os"
	"strconv"
	"strings"
	"syscall"

	"golang.org/x/sys/unix"
)

func Observe(pid int) (Identity, error) {
	if pid < 1 {
		return Identity{}, errors.New("processidentity.pid_invalid")
	}
	root := "/proc/" + strconv.Itoa(pid)
	read := func() (string, int, error) {
		data, err := os.ReadFile(root + "/stat")
		if err != nil {
			return "", 0, errors.New("processidentity.process_unavailable")
		}
		// comm is parenthesized and may itself contain spaces and parentheses.
		end := strings.LastIndexByte(string(data), ')')
		if end < 0 {
			return "", 0, errors.New("processidentity.stat_invalid")
		}
		fields := strings.Fields(string(data[end+1:]))
		if len(fields) < 20 {
			return "", 0, errors.New("processidentity.stat_invalid")
		}
		parent, err := strconv.Atoi(fields[1])
		if err != nil {
			return "", 0, errors.New("processidentity.stat_invalid")
		}
		if _, err := strconv.ParseUint(fields[19], 10, 64); err != nil {
			return "", 0, errors.New("processidentity.stat_invalid")
		}
		return fields[19], parent, nil
	}
	start, parent, err := read()
	if err != nil {
		return Identity{}, err
	}
	boot, err := os.ReadFile("/proc/sys/kernel/random/boot_id")
	if err != nil || strings.TrimSpace(string(boot)) == "" {
		return Identity{}, errors.New("processidentity.boot_unavailable")
	}
	info, err := os.Stat(root)
	if err != nil {
		return Identity{}, errors.New("processidentity.process_unavailable")
	}
	stat, ok := info.Sys().(*syscall.Stat_t)
	if !ok {
		return Identity{}, errors.New("processidentity.owner_unavailable")
	}
	path, err := os.Readlink(root + "/exe")
	if err != nil || strings.HasSuffix(path, " (deleted)") {
		return Identity{}, errors.New("processidentity.executable_unavailable")
	}
	confirmed, confirmedParent, err := read()
	if err != nil || start != confirmed || parent != confirmedParent {
		return Identity{}, errors.New("processidentity.process_changed")
	}
	return Identity{PID: pid, UID: stat.Uid, ParentPID: parent, Birth: "linux:" + strings.TrimSpace(string(boot)) + ":" + start, Executable: path}, nil
}

func peerCredentials(conn *net.UnixConn) (int, uint32, error) {
	if conn == nil {
		return 0, 0, errors.New("processidentity.peer_unavailable")
	}
	raw, err := conn.SyscallConn()
	if err != nil {
		return 0, 0, err
	}
	var credentials *unix.Ucred
	var socketErr error
	err = raw.Control(func(fd uintptr) {
		credentials, socketErr = unix.GetsockoptUcred(int(fd), unix.SOL_SOCKET, unix.SO_PEERCRED)
	})
	if err != nil {
		return 0, 0, err
	}
	if socketErr != nil {
		return 0, 0, socketErr
	}
	return int(credentials.Pid), credentials.Uid, nil
}
~~~~

### Source: internal/processidentity/identity_other.go

Commit: `019d9986dc78631e46e9d9cd0fe092b17b41fee2`. SHA-256: `465e7b40154efa0bab64c3f2c88dccc6e9bb00be3e84a5592b5794619d4290b6`. Complete file, 15 lines.

~~~~go
//go:build !darwin && !linux

package processidentity

import (
	"errors"
	"net"
)

func Observe(int) (Identity, error) {
	return Identity{}, errors.New("processidentity.platform_unsupported")
}
func peerCredentials(*net.UnixConn) (int, uint32, error) {
	return 0, 0, errors.New("processidentity.platform_unsupported")
}
~~~~

### Source: internal/processidentity/identity_test.go

Commit: `019d9986dc78631e46e9d9cd0fe092b17b41fee2`. SHA-256: `f386b4a68c880f2a624925217e15c12ce3fabf537001db742126122cb27a1583`. Complete file, 91 lines.

~~~~go
//go:build darwin || linux

package processidentity

import (
	"net"
	"os"
	"os/exec"
	"path/filepath"
	"testing"
	"time"
)

func TestKernelProcessIdentityAndBirthRefusal(t *testing.T) {
	identity, err := Observe(os.Getpid())
	if err != nil {
		t.Fatal(err)
	}
	if identity.PID != os.Getpid() || identity.UID != uint32(os.Getuid()) || identity.Birth == "" || !filepath.IsAbs(identity.Executable) || identity.ParentPID != os.Getppid() {
		t.Fatalf("incorrect kernel identity: %+v", identity)
	}
	if err := Verify(identity); err != nil {
		t.Fatal(err)
	}
	identity.Birth += "-different"
	if Verify(identity) == nil {
		t.Fatal("changed process birth accepted")
	}
	if _, err := Observe(-1); err == nil {
		t.Fatal("invalid pid accepted")
	}
}

func TestUnixPeerIdentityComesFromConnectingChild(t *testing.T) {
	root, err := os.MkdirTemp("/tmp", "zeo-peer-")
	if err != nil {
		t.Fatal(err)
	}
	defer os.RemoveAll(root)
	socket := filepath.Join(root, "peer.sock")
	listener, err := net.ListenUnix("unix", &net.UnixAddr{Name: socket, Net: "unix"})
	if err != nil {
		t.Fatal(err)
	}
	defer listener.Close()
	if err := listener.SetDeadline(time.Now().Add(10 * time.Second)); err != nil {
		t.Fatal(err)
	}
	child := exec.Command(os.Args[0], "-test.run=^TestProcessPeerChild$")
	child.Env = []string{"ZEO_TEST_PROCESS_PEER=" + socket}
	if err := child.Start(); err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { _ = child.Process.Kill() })
	conn, err := listener.AcceptUnix()
	if err != nil {
		t.Fatal(err)
	}
	identity, err := Peer(conn)
	if err != nil {
		conn.Close()
		t.Fatal(err)
	}
	if identity.PID != child.Process.Pid || identity.PID == os.Getpid() || identity.UID != uint32(os.Getuid()) || identity.ParentPID != os.Getpid() {
		conn.Close()
		t.Fatalf("peer was not connecting child: %+v", identity)
	}
	conn.Close()
	if err := child.Wait(); err != nil {
		t.Fatal(err)
	}
	if Verify(identity) == nil {
		t.Fatal("dead peer still verified")
	}
}

func TestProcessPeerChild(t *testing.T) {
	socket := os.Getenv("ZEO_TEST_PROCESS_PEER")
	if socket == "" {
		return
	}
	conn, err := net.DialUnix("unix", nil, &net.UnixAddr{Name: socket, Net: "unix"})
	if err != nil {
		t.Fatal(err)
	}
	defer conn.Close()
	if err := conn.SetReadDeadline(time.Now().Add(10 * time.Second)); err != nil {
		t.Fatal(err)
	}
	_, _ = conn.Read(make([]byte, 1))
}
~~~~

### Source: internal/seatprofile/profile.go

Commit: `019d9986dc78631e46e9d9cd0fe092b17b41fee2`. SHA-256: `1aa0160cbde4083951717597cbe7a1d2bcd5f87da4a2354d4542d572d6b39b51`. Complete file, 387 lines.

~~~~go
// Package seatprofile verifies host-owned credential references and constructs
// process-local Git identity. Authentication evidence grants no actor authority.
package seatprofile

import (
	"bytes"
	"context"
	"crypto/sha256"
	"encoding/hex"
	"encoding/json"
	"errors"
	"io"
	"os"
	"os/exec"
	"path/filepath"
	"regexp"
	"sort"
	"strconv"
	"strings"
	"syscall"
	"time"
)

const Schema = "zeo.seat-profile/v1"

// ValidatePrivateDirectory is shared by host activation stores. It never creates
// or chmods an existing directory to make a failed ownership check pass.
func ValidatePrivateDirectory(path string) error {
	return validatePath(path, true, true, false)
}

var digestPattern = regexp.MustCompile(`^[0-9a-f]{64}$`)
var namePattern = regexp.MustCompile(`^[a-zA-Z0-9][a-zA-Z0-9_-]{0,63}$`)

// FileReference contains host-local paths only. Never serialize a Profile into
// corpus documents, prompts, verification receipts or diagnostic errors.
type FileReference struct {
	Path   string `json:"path"`
	SHA256 string `json:"sha256"`
}

type Profile struct {
	Schema        string          `json:"schema"`
	ID            string          `json:"id"`
	Seat          string          `json:"seat"`
	Enabled       bool            `json:"enabled"`
	Account       string          `json:"account"`
	AccountID     int64           `json:"account_id"`
	Home          string          `json:"home"`
	GHDirectory   string          `json:"gh_directory"`
	GHFiles       []FileReference `json:"gh_files"`
	GH            FileReference   `json:"gh"`
	Git           FileReference   `json:"git"`
	SSH           FileReference   `json:"ssh"`
	SSHKey        FileReference   `json:"ssh_key"`
	KnownHosts    FileReference   `json:"known_hosts"`
	SSHRemoteHost string          `json:"ssh_remote_host"`
	AuthorName    string          `json:"author_name"`
	AuthorEmail   string          `json:"author_email"`
	MaximumAge    int64           `json:"maximum_age_seconds"`
}

type Loaded struct {
	Profile Profile
	Digest  string
}

// Load returns only bounded error codes, never paths, file contents or subprocess
// output. Digests pin executable and provider-owned configuration bytes at use.
func Load(path string) (Loaded, error) {
	data, err := privateRead(path, true, false)
	if err != nil {
		return Loaded{}, errors.New("seatprofile.manifest_unsafe")
	}
	var p Profile
	decoder := json.NewDecoder(bytes.NewReader(data))
	decoder.DisallowUnknownFields()
	if err := decoder.Decode(&p); err != nil {
		return Loaded{}, errors.New("seatprofile.manifest_invalid")
	}
	if err := decoder.Decode(new(any)); err != io.EOF {
		return Loaded{}, errors.New("seatprofile.manifest_invalid")
	}
	if err := p.Validate(); err != nil {
		return Loaded{}, err
	}
	return Loaded{Profile: p, Digest: digest(data)}, nil
}

func (p Profile) Validate() error {
	if p.Schema != Schema || !namePattern.MatchString(p.ID) || !namePattern.MatchString(p.Seat) {
		return errors.New("seatprofile.identity_invalid")
	}
	if !p.Enabled {
		return errors.New("seatprofile.disabled")
	}
	if !namePattern.MatchString(p.Account) || p.AccountID < 1 || p.MaximumAge < 1 || p.MaximumAge > 300 || !singleLine(p.AuthorName) || !singleLine(p.AuthorEmail) || !strings.Contains(p.AuthorEmail, "@") || !namePattern.MatchString(p.SSHRemoteHost) {
		return errors.New("seatprofile.policy_invalid")
	}
	// The canonical GitHub hostname contains dots; SSHRemoteHost is an optional
	// host alias used in existing Git remotes, not a network destination.
	if err := validatePath(p.Home, true, false, false); err != nil {
		return errors.New("seatprofile.home_unsafe")
	}
	if err := validatePath(p.GHDirectory, true, true, false); err != nil {
		return errors.New("seatprofile.provider_store_unsafe")
	}
	if len(p.GHFiles) != 2 {
		return errors.New("seatprofile.provider_store_unpinned")
	}
	wanted := map[string]bool{"hosts.yml": true, "config.yml": true}
	for _, ref := range p.GHFiles {
		if filepath.Dir(ref.Path) != p.GHDirectory || !wanted[filepath.Base(ref.Path)] {
			return errors.New("seatprofile.provider_store_unpinned")
		}
		delete(wanted, filepath.Base(ref.Path))
		if err := checkReference(ref, true, false); err != nil {
			return errors.New("seatprofile.provider_store_changed")
		}
	}
	for _, ref := range []FileReference{p.GH, p.Git, p.SSH} {
		if err := checkReference(ref, false, true); err != nil {
			return errors.New("seatprofile.executable_changed")
		}
	}
	if err := checkReference(p.SSHKey, true, false); err != nil {
		return errors.New("seatprofile.ssh_key_changed")
	}
	if err := checkReference(p.KnownHosts, false, false); err != nil {
		return errors.New("seatprofile.known_hosts_changed")
	}
	for _, path := range []string{p.SSHKey.Path, p.KnownHosts.Path} {
		// OpenSSH expands tokens and parses option values after argv handling.
		// Refuse paths whose interpretation could differ from the pinned file.
		if strings.ContainsAny(path, "%$\"'\\ \t\r\n") {
			return errors.New("seatprofile.ssh_path_syntax_unsupported")
		}
	}
	return nil
}

func (p Profile) Environment() []string {
	// Deliberately do not copy os.Environ: tokens, askpass, SSH agents, dynamic
	// loaders, shell startup files and GIT_CONFIG_* cannot cross this boundary.
	values := map[string]string{
		"HOME": p.Home, "PATH": "/usr/bin:/bin", "LANG": "en_US.UTF-8",
		"GH_CONFIG_DIR": p.GHDirectory, "GH_HOST": "github.com", "GH_PROMPT_DISABLED": "1",
		"GIT_CONFIG_NOSYSTEM": "1", "GIT_CONFIG_SYSTEM": "/dev/null", "GIT_CONFIG_GLOBAL": "/dev/null",
		"GIT_TERMINAL_PROMPT": "0", "GIT_SSH_VARIANT": "ssh", "GIT_ALLOW_PROTOCOL": "file:https:ssh",
		"GIT_AUTHOR_NAME": p.AuthorName, "GIT_COMMITTER_NAME": p.AuthorName,
		"GIT_AUTHOR_EMAIL": p.AuthorEmail, "GIT_COMMITTER_EMAIL": p.AuthorEmail,
	}
	values["GIT_SSH_COMMAND"] = shellJoin(append([]string{p.SSH.Path}, p.sshOptions()...))
	pairs := [][2]string{
		{"user.name", p.AuthorName}, {"user.email", p.AuthorEmail},
		{"credential.helper", ""}, {"credential.https://github.com.helper", "!" + shellJoin([]string{p.GH.Path, "auth", "git-credential"})},
		{"credential.interactive", "false"}, {"http.extraHeader", ""},
		{"http.followRedirects", "false"}, {"http.sslVerify", "true"},
		{"core.fsmonitor", "false"},
	}
	values["GIT_CONFIG_COUNT"] = strconv.Itoa(len(pairs))
	for n, pair := range pairs {
		values["GIT_CONFIG_KEY_"+strconv.Itoa(n)] = pair[0]
		values["GIT_CONFIG_VALUE_"+strconv.Itoa(n)] = pair[1]
	}
	keys := make([]string, 0, len(values))
	for key := range values {
		keys = append(keys, key)
	}
	sort.Strings(keys)
	env := make([]string, 0, len(keys))
	for _, key := range keys {
		env = append(env, key+"="+values[key])
	}
	return env
}

func (p Profile) sshOptions() []string {
	return []string{"-F", "/dev/null", "-i", p.SSHKey.Path,
		"-o", "HostName=github.com", "-o", "User=git", "-o", "IdentitiesOnly=yes",
		"-o", "IdentityAgent=none", "-o", "BatchMode=yes", "-o", "ConnectTimeout=10",
		"-o", "IgnoreUnknown=UseKeychain", "-o", "UseKeychain=yes",
		"-o", "StrictHostKeyChecking=yes", "-o", "UserKnownHostsFile=" + p.KnownHosts.Path,
		"-o", "GlobalKnownHostsFile=/dev/null"}
}

type Result struct {
	Stdout []byte
	Stderr []byte
	Code   int
}

type Runner interface {
	Run(context.Context, string, []string, []string, string) Result
}

type ExecRunner struct{}

func (ExecRunner) Run(ctx context.Context, path string, args, env []string, cwd string) Result {
	command := exec.CommandContext(ctx, path, args...)
	command.Env, command.Dir = env, cwd
	var stdout, stderr bytes.Buffer
	command.Stdout, command.Stderr = &stdout, &stderr
	err := command.Run()
	code := 0
	if err != nil {
		code = -1
		var exit *exec.ExitError
		if errors.As(err, &exit) {
			code = exit.ExitCode()
		}
	}
	return Result{Stdout: stdout.Bytes(), Stderr: stderr.Bytes(), Code: code}
}

type Verification struct {
	Schema        string    `json:"schema"`
	ProfileID     string    `json:"profile_id"`
	ProfileDigest string    `json:"profile_digest"`
	Seat          string    `json:"seat"`
	Account       string    `json:"account"`
	AccountID     int64     `json:"account_id"`
	ObservedAt    time.Time `json:"observed_at"`
	ExpiresAt     time.Time `json:"expires_at"`
	API           string    `json:"api"`
	SSH           string    `json:"ssh"`
	HTTPS         string    `json:"https"`
	Authorship    string    `json:"authorship"`
	Authority     string    `json:"authority"`
}

func (l Loaded) Verify(ctx context.Context, runner Runner, now time.Time) (Verification, error) {
	p := l.Profile
	if err := p.Validate(); err != nil {
		return Verification{}, err
	}
	if runner == nil || now.IsZero() || !digestPattern.MatchString(l.Digest) {
		return Verification{}, errors.New("seatprofile.verifier_invalid")
	}
	env := p.Environment()
	api := runner.Run(ctx, p.GH.Path, []string{"api", "--hostname", "github.com", "user"}, env, p.Home)
	if api.Code != 0 {
		return Verification{}, errors.New("seatprofile.api_unavailable")
	}
	var user struct {
		Login string `json:"login"`
		ID    int64  `json:"id"`
	}
	if json.Unmarshal(api.Stdout, &user) != nil || user.Login != p.Account || user.ID != p.AccountID {
		return Verification{}, errors.New("seatprofile.api_identity_mismatch")
	}
	ssh := runner.Run(ctx, p.SSH.Path, append(p.sshOptions(), "-T", "git@github.com"), env, p.Home)
	greeting := string(ssh.Stdout) + string(ssh.Stderr)
	if ssh.Code != 1 || !strings.Contains(greeting, "Hi "+p.Account+"! You've successfully authenticated, but GitHub does not provide shell access.") {
		return Verification{}, errors.New("seatprofile.ssh_identity_unverified")
	}
	// Detect configuration/executable changes during the observations too.
	if err := p.Validate(); err != nil {
		return Verification{}, err
	}
	return Verification{
		Schema: "zeo.seat-profile-verification/v1", ProfileID: p.ID, ProfileDigest: l.Digest,
		Seat: p.Seat, Account: user.Login, AccountID: user.ID, ObservedAt: now.UTC(),
		ExpiresAt: now.UTC().Add(time.Duration(p.MaximumAge) * time.Second),
		API:       "AUTHENTICATED", SSH: "AUTHENTICATED", HTTPS: "UNVERIFIED",
		Authorship: "CONFIGURED_UNVERIFIED", Authority: "NONE",
	}, nil
}

func checkReference(ref FileReference, private, executable bool) error {
	if !digestPattern.MatchString(ref.SHA256) {
		return errors.New("seatprofile.digest_invalid")
	}
	if err := validatePath(ref.Path, false, private, executable); err != nil {
		return errors.New("seatprofile.reference_unsafe")
	}
	before, err := os.Lstat(ref.Path)
	if err != nil {
		return errors.New("seatprofile.reference_unavailable")
	}
	file, err := os.Open(ref.Path)
	if err != nil {
		return errors.New("seatprofile.reference_unavailable")
	}
	defer file.Close()
	opened, err := file.Stat()
	if err != nil || !os.SameFile(before, opened) {
		return errors.New("seatprofile.reference_changed")
	}
	hasher := sha256.New()
	n, err := io.Copy(hasher, io.LimitReader(file, 1024*1024*1024+1))
	if err != nil || n > 1024*1024*1024 || hex.EncodeToString(hasher.Sum(nil)) != ref.SHA256 {
		return errors.New("seatprofile.reference_changed")
	}
	after, err := os.Lstat(ref.Path)
	if err != nil || !os.SameFile(before, after) || before.Size() != after.Size() || !before.ModTime().Equal(after.ModTime()) || before.Mode() != after.Mode() {
		return errors.New("seatprofile.reference_changed")
	}
	return nil
}

func ValidateExecutable(ref FileReference) error { return checkReference(ref, false, true) }

// ReadPrivateDocument is for host manifests only. Callers must decode a bounded,
// strict schema and must never log these bytes or a decoder's raw error context.
func ReadPrivateDocument(path string) ([]byte, error) {
	data, err := privateRead(path, true, false)
	if err != nil || len(data) > 1024*1024 {
		return nil, errors.New("seatprofile.document_unavailable")
	}
	return data, nil
}

func privateRead(path string, private, executable bool) ([]byte, error) {
	if err := validatePath(path, false, private, executable); err != nil {
		return nil, err
	}
	before, err := os.Lstat(path)
	if err != nil {
		return nil, errors.New("seatprofile.file_unavailable")
	}
	file, err := os.Open(path)
	if err != nil {
		return nil, errors.New("seatprofile.file_unavailable")
	}
	defer file.Close()
	opened, err := file.Stat()
	if err != nil || !os.SameFile(before, opened) {
		return nil, errors.New("seatprofile.file_changed")
	}
	data, err := io.ReadAll(io.LimitReader(file, 256*1024*1024+1))
	if err != nil || len(data) > 256*1024*1024 {
		return nil, errors.New("seatprofile.file_read_failed")
	}
	after, err := os.Lstat(path)
	if err != nil || !os.SameFile(before, after) || before.Size() != after.Size() || !before.ModTime().Equal(after.ModTime()) {
		return nil, errors.New("seatprofile.file_changed")
	}
	return data, nil
}

func validatePath(path string, directory, private, executable bool) error {
	if !filepath.IsAbs(path) || filepath.Clean(path) != path {
		return errors.New("seatprofile.path_invalid")
	}
	for current := path; ; current = filepath.Dir(current) {
		info, err := os.Lstat(current)
		if err != nil || info.Mode()&os.ModeSymlink != 0 {
			return errors.New("seatprofile.path_unsafe")
		}
		stat, ok := info.Sys().(*syscall.Stat_t)
		if !ok || (stat.Uid != 0 && int(stat.Uid) != os.Getuid()) {
			return errors.New("seatprofile.owner_unsafe")
		}
		if info.Mode().Perm()&0o022 != 0 && !(info.IsDir() && info.Mode()&os.ModeSticky != 0 && stat.Uid == 0) {
			return errors.New("seatprofile.permissions_unsafe")
		}
		if current == path {
			if info.IsDir() != directory || (!directory && !info.Mode().IsRegular()) || (private && (int(stat.Uid) != os.Getuid() || info.Mode().Perm()&0o077 != 0)) || (executable && info.Mode().Perm()&0o111 == 0) {
				return errors.New("seatprofile.file_type_or_mode_unsafe")
			}
		} else if !info.IsDir() {
			return errors.New("seatprofile.ancestor_invalid")
		}
		if current == filepath.Dir(current) {
			break
		}
	}
	return nil
}

func singleLine(value string) bool {
	return value != "" && strings.TrimSpace(value) == value && !strings.ContainsFunc(value, func(r rune) bool { return r < 32 || r == 127 })
}

func digest(data []byte) string {
	value := sha256.Sum256(data)
	return hex.EncodeToString(value[:])
}

func shellJoin(args []string) string {
	quoted := make([]string, len(args))
	for n, arg := range args {
		quoted[n] = "'" + strings.ReplaceAll(arg, "'", "'\\''") + "'"
	}
	return strings.Join(quoted, " ")
}
~~~~

### Source: internal/service/api.go

Commit: `019d9986dc78631e46e9d9cd0fe092b17b41fee2`. SHA-256: `28711b142b574702b358718d3cc2f4edc9eedbb4fd76d0bef3512a5ee32ba769`. Complete file, 228 lines.

~~~~go
package service

import (
	"context"
	"encoding/binary"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"net"
	"os"
	"path/filepath"
	"strings"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
)

const (
	APIVersion   = 1
	MaxFrameSize = 1 << 20
)

type RequestEnvelope struct {
	APIVersion int             `json:"api_version"`
	RequestID  string          `json:"request_id"`
	Method     string          `json:"method"`
	Params     json.RawMessage `json:"params,omitempty"`
}

type ErrorEnvelope struct {
	Code    string `json:"code"`
	Message string `json:"message"`
}

type ResponseEnvelope struct {
	APIVersion int            `json:"api_version"`
	RequestID  string         `json:"request_id"`
	Result     any            `json:"result,omitempty"`
	Error      *ErrorEnvelope `json:"error,omitempty"`
}

type Handler func(context.Context, RequestEnvelope) ResponseEnvelope

type APIServer struct {
	socketPath string
	handler    Handler
	listener   *net.UnixListener
}

func NewAPIServer(runtimeRoot string, handler Handler) *APIServer {
	return &APIServer{socketPath: filepath.Join(runtimeRoot, "service", "zeo.sock"), handler: handler}
}

func (s *APIServer) SocketPath() string { return s.socketPath }

func (s *APIServer) Listen() error {
	if err := os.MkdirAll(filepath.Dir(s.socketPath), 0o700); err != nil {
		return err
	}
	if err := os.Chmod(filepath.Dir(s.socketPath), 0o700); err != nil {
		return err
	}
	// The coordinator fence must already be held, so an existing socket is a
	// stale crash artifact and can be removed safely.
	if err := os.Remove(s.socketPath); err != nil && !errors.Is(err, os.ErrNotExist) {
		return err
	}
	address := &net.UnixAddr{Name: s.socketPath, Net: "unix"}
	listener, err := net.ListenUnix("unix", address)
	if err != nil {
		return err
	}
	if err := os.Chmod(s.socketPath, 0o600); err != nil {
		listener.Close()
		return err
	}
	s.listener = listener
	return nil
}

func (s *APIServer) Serve(ctx context.Context) error {
	if s.listener == nil {
		return errors.New("API server is not listening")
	}
	go func() {
		<-ctx.Done()
		s.listener.Close()
	}()
	for {
		conn, err := s.listener.AcceptUnix()
		if err != nil {
			if ctx.Err() != nil || errors.Is(err, net.ErrClosed) {
				return nil
			}
			return err
		}
		go s.serveConn(ctx, conn)
	}
}

func (s *APIServer) Close() error {
	if s.listener == nil {
		return nil
	}
	err := s.listener.Close()
	_ = os.Remove(s.socketPath)
	return err
}

func (s *APIServer) serveConn(ctx context.Context, conn *net.UnixConn) {
	defer conn.Close()
	if err := verifyPeerOwner(conn); err != nil {
		return
	}
	_ = conn.SetDeadline(time.Now().Add(10 * time.Second))
	payload, err := readFrame(conn)
	if err != nil {
		_ = writeFrame(conn, mustJSON(ResponseEnvelope{APIVersion: APIVersion, Error: &ErrorEnvelope{Code: "invalid_frame", Message: err.Error()}}))
		return
	}
	var request RequestEnvelope
	if err := json.Unmarshal(payload, &request); err != nil {
		_ = writeFrame(conn, mustJSON(ResponseEnvelope{APIVersion: APIVersion, Error: &ErrorEnvelope{Code: "invalid_json", Message: err.Error()}}))
		return
	}
	if request.APIVersion != APIVersion {
		_ = writeFrame(conn, mustJSON(ResponseEnvelope{APIVersion: APIVersion, RequestID: request.RequestID, Error: &ErrorEnvelope{Code: "unsupported_version", Message: "unsupported api_version"}}))
		return
	}
	if strings.HasPrefix(request.Method, "terminal.") {
		peer, err := processidentity.Peer(conn)
		if err != nil {
			_ = writeFrame(conn, mustJSON(ResponseEnvelope{APIVersion: APIVersion, RequestID: request.RequestID, Error: &ErrorEnvelope{Code: "terminal.peer_unavailable", Message: "kernel peer identity unavailable"}}))
			return
		}
		ctx = context.WithValue(ctx, terminalPeerKey{}, peer)
	}
	if strings.HasPrefix(request.Method, "terminal.") {
		budget := 30 * time.Second
		if request.Method == "terminal.activate" {
			budget = TerminalActivationHandlerBudget
		}
		var cancel context.CancelFunc
		ctx, cancel = context.WithTimeout(ctx, budget)
		defer cancel()
	}
	response := s.handler(ctx, request)
	// Request-read time and handler work must not consume the reply write budget.
	_ = conn.SetWriteDeadline(time.Now().Add(10 * time.Second))
	response.APIVersion = APIVersion
	response.RequestID = request.RequestID
	_ = writeFrame(conn, mustJSON(response))
}

func Call(ctx context.Context, socketPath string, request RequestEnvelope) (ResponseEnvelope, error) {
	dialer := net.Dialer{Timeout: 2 * time.Second}
	if request.Method == "terminal.activate" {
		dialer.Timeout = TerminalActivationDialBudget
	}
	raw, err := dialer.DialContext(ctx, "unix", socketPath)
	if err != nil {
		return ResponseEnvelope{}, err
	}
	defer raw.Close()
	conn := raw.(*net.UnixConn)
	if request.Method == "terminal.activate" || request.Method == "terminal.challenge" {
		server, err := processidentity.Peer(conn)
		executable, exeErr := os.Executable()
		if err != nil || exeErr != nil || server.UID != uint32(os.Getuid()) || server.Executable != executable {
			return ResponseEnvelope{}, errors.New("terminal.coordinator_identity_mismatch")
		}
	}
	budget := 10 * time.Second
	if request.Method == "terminal.activate" {
		budget = TerminalActivationCallBudget
	}
	if request.Method == "terminal.launch" {
		budget = 40 * time.Second
	}
	deadline := time.Now().Add(budget)
	if parent, ok := ctx.Deadline(); ok && parent.Before(deadline) {
		deadline = parent
	}
	_ = conn.SetDeadline(deadline)
	if err := writeFrame(conn, mustJSON(request)); err != nil {
		return ResponseEnvelope{}, err
	}
	payload, err := readFrame(conn)
	if err != nil {
		return ResponseEnvelope{}, err
	}
	var response ResponseEnvelope
	err = json.Unmarshal(payload, &response)
	return response, err
}

func readFrame(reader io.Reader) ([]byte, error) {
	var length uint32
	if err := binary.Read(reader, binary.BigEndian, &length); err != nil {
		return nil, err
	}
	if length == 0 || length > MaxFrameSize {
		return nil, fmt.Errorf("frame size %d outside 1..%d", length, MaxFrameSize)
	}
	payload := make([]byte, length)
	_, err := io.ReadFull(reader, payload)
	return payload, err
}

func writeFrame(writer io.Writer, payload []byte) error {
	if len(payload) == 0 || len(payload) > MaxFrameSize {
		return fmt.Errorf("frame size %d outside 1..%d", len(payload), MaxFrameSize)
	}
	if err := binary.Write(writer, binary.BigEndian, uint32(len(payload))); err != nil {
		return err
	}
	_, err := writer.Write(payload)
	return err
}

func mustJSON(value any) []byte {
	data, err := json.Marshal(value)
	if err != nil {
		panic(err)
	}
	return data
}
~~~~

## 6. Test records and reproducibility

These are recorded outputs, not freshly re-executed tests on 2026-09-08. Merge-tree identity establishes that the source is the previously tested head. Source hashes above were recomputed while building this packet. The tests and build scripts are included above. `make verify` used `umask 022` for the separately filed pre-existing launchd fixture issue. Native tests require macOS and the pinned toolchain/dependencies; live tmux fixtures use isolated synthetic servers.

Full gate command: `umask 022 && make verify`. App command: `make verify-app`. Console command: `make verify-console`. The real-session harness is opt-in and was run only after explicit current-session admission; do not point it at arbitrary live panes.

### Evidence: manifest.json

SHA-256: `db4686b2ec4387393450092f87f1844dabe08cf255e86f99e868f95674b38f72`. Complete preserved log; initial failed ad-hoc harness invocations are included beside their successful retries.

~~~~text
{
  "created": "2026-09-07",
  "baseline": "91da4f8401501b47197769e7177ce7bbbbd1b674",
  "implementation": "cd50216a479d17cef2814af626acadaf42f0c2af",
  "files": {
    "clean-merged-recertification.log": "955e916671ee171476aad1fe114b856e3d80f1d422677b3e190cd49e806c0afc",
    "review-red-merged.log": "b162b06ae8abb4ada4b667e43b5bcfa39bc85ad910fc5f53f381eddaa7307c7f",
    "review-fixtures.log": "42d88bbcd996277b9a89f80fac93b13ad3099c9bc64c5db97b9be838548abeea",
    "renderer-effects.log": "76b9588268b831166efe33de12ab2fdfe727577663ccddfe8ff2c70bc482ba1e",
    "review-verify.log": "ab8bfe90a38bf4281e91223987fead7abdeecd7405bbd26e7207dcbbf564857f",
    "review-verify-app.log": "e4ebec48be7ead72e3e83184a74b588a6cb5d660c915a8058d9452853b58b46d",
    "review-final-console.log": "d88b03c9d6895a379d45f32ef00c56eca988c5c1aa397d9b963821ccb957c320",
    "sixteen-pane-load.log": "6780676221b35299ccfe390b266a14539073a304fec5a2290b446f459ce97dc2",
    "sixteen-pane-load-retry.log": "137077c3a6e15d8e6325ab0ea63d87181531d5fa434878a2da0872aa71602af5",
    "real-session-read.log": "24ca87073cc3ef3ff4395987e78b679f0d0faf349d75fccaa9a1ff2ca8629576",
    "real-session-read-retry.log": "9f47fa3787ac6c040a017cade42c6b4c2f25cc28c285ede155a129dfa350edfb",
    "corpus-review-verify.log": "ea292b2018f7a5f6bf876e0f9b684c075e197a80eaa41474870c2cd683898723"
  },
  "privacy": "Live session PNGs remain private under /Users/rodbot/.local/share/zeo/console-read-trial-20260907. Only metadata is included.",
  "limitations": "Self-produced evidence. Perceptual and daily-use verdicts pending. Initial load/read harness errors preserved beside successful retries. The initial roster RED used a noncanonical temp path; review-red-merged.log is the corrected baseline comparison."
}
~~~~

### Evidence: clean-merged-recertification.log

SHA-256: `955e916671ee171476aad1fe114b856e3d80f1d422677b3e190cd49e806c0afc`. Complete preserved log; initial failed ad-hoc harness invocations are included beside their successful retries.

~~~~text
ok  	github.com/zeroemployeeorg/zero-employee/internal/consoleview	1.636s
ok  	github.com/zeroemployeeorg/zero-employee/internal/service	20.421s
Building (Swift 6.3.3)...
Building without gated NeuTTS weights; the app will report voice unavailable.
Building without the local meeting-summary model; the app will offer installation guidance.
build/ZEOPlayground.app: replacing existing signature
build/ZEOPlayground.app: valid on disk
build/ZEOPlayground.app: satisfies its Designated Requirement
Built: build/ZEOPlayground.app
Launch skipped.
[0/3] Write swift-version--58304C5D6DBC2206.txt
[1/2] Linking SwiftTermBuildInfoGenerator-tool
[0/1] Planning build
Building for production...
[0/6] Write sources
[1/6] Write swift-version--58304C5D6DBC2206.txt
[2/5] Linking SwiftTermBuildInfoGenerator-tool
[3/5] Generate SwiftTerm build information
[5/6] Compiling ZEOConsoleRenderer ConsoleScreen.swift
Build of product 'ZEOConsoleRenderer' complete! (1.58s)
app/build/ZEOOperator.app/Contents/Frameworks/libZEOConsoleRenderer.dylib: replacing existing signature
app/build/ZEOOperator.app: replacing existing signature
Built: app/build/ZEOOperator.app — Operator > Open Consoles. Read-only snapshots.
PASS native client → runtime Unix socket → admitted tmux pane → SwiftTerm renderer; perceptual verdict pending
PASS native transport and runtime shutdown preserve test actor
~~~~

### Evidence: review-red-merged.log

SHA-256: `b162b06ae8abb4ada4b667e43b5bcfa39bc85ad910fc5f53f381eddaa7307c7f`. Complete preserved log; initial failed ad-hoc harness invocations are included beside their successful retries.

~~~~text
--- FAIL: TestRosterOmitsExpiredButRetainsValidAdmissions (0.01s)
    review_test.go:40: expired entry poisoned live roster: rows=[] err=console.admission_expired
--- FAIL: TestCaptureProcessOutputAndTimeoutBounds (2.26s)
    --- FAIL: TestCaptureProcessOutputAndTimeoutBounds/oversize (0.24s)
        review_test.go:83: limit failed: bytes=786432 err=<nil> elapsed=244.294041ms
FAIL
FAIL	github.com/zeroemployeeorg/zero-employee/internal/consoleview	2.548s
FAIL
~~~~

### Evidence: review-fixtures.log

SHA-256: `42d88bbcd996277b9a89f80fac93b13ad3099c9bc64c5db97b9be838548abeea`. Complete preserved log; initial failed ad-hoc harness invocations are included beside their successful retries.

~~~~text
=== RUN   TestRosterOmitsExpiredButRetainsValidAdmissions
--- PASS: TestRosterOmitsExpiredButRetainsValidAdmissions (0.01s)
=== RUN   TestCaptureProcessOutputAndTimeoutBounds
=== RUN   TestCaptureProcessOutputAndTimeoutBounds/oversize
=== RUN   TestCaptureProcessOutputAndTimeoutBounds/stall
--- PASS: TestCaptureProcessOutputAndTimeoutBounds (2.25s)
    --- PASS: TestCaptureProcessOutputAndTimeoutBounds/oversize (0.24s)
    --- PASS: TestCaptureProcessOutputAndTimeoutBounds/stall (2.01s)
=== RUN   TestConsoleCommandHelper
--- PASS: TestConsoleCommandHelper (0.00s)
=== RUN   TestLiveServerReplacementAndPaneMovement
--- PASS: TestLiveServerReplacementAndPaneMovement (1.42s)
=== RUN   TestEmptyAndUnknownAreClosed
--- PASS: TestEmptyAndUnknownAreClosed (0.00s)
=== RUN   TestLivePaneSnapshots
    view_test.go:94: 10 fresh captures: 150.864667ms; mean 15.08647ms
--- PASS: TestLivePaneSnapshots (0.33s)
PASS
ok  	github.com/zeroemployeeorg/zero-employee/internal/consoleview	5.363s
~~~~

### Evidence: renderer-effects.log

SHA-256: `76b9588268b831166efe33de12ab2fdfe727577663ccddfe8ff2c70bc482ba1e`. Complete preserved log; initial failed ad-hoc harness invocations are included beside their successful retries.

~~~~text
[0/3] Write swift-version--58304C5D6DBC2206.txt
[2/4] Compiling SwiftTermBuildInfoGenerator BuildInfoGenerator.swift
[2/4] Write Objects.LinkFileList
[3/4] Linking SwiftTermBuildInfoGenerator-tool
[0/1] Planning build
[1/1] Compiling plugin SwiftTermBuildInfoPlugin
[2/2] Compiling plugin GenerateManual
[3/3] Compiling plugin GenerateDoccReference
Building for production...
[3/8] /Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/master-zeo-console-20260907/app/ConsoleRenderer/.build/arm64-apple-macosx/release/ZEOConsoleRendererPackageTests.derived/runner.swift
[4/13] Write sources
[6/14] Write swift-version--58304C5D6DBC2206.txt
[8/15] Compiling SwiftTermBuildInfoGenerator BuildInfoGenerator.swift
[8/15] Write Objects.LinkFileList
[9/15] Linking SwiftTermBuildInfoGenerator-tool
[10/15] Generate SwiftTerm build information
[12/15] Compiling SwiftTerm AppleTerminalView.swift
[13/16] Compiling ZEOConsoleRenderer ConsoleScreen.swift
[13/17] Write Objects.LinkFileList
[14/18] Linking libZEOConsoleRenderer.dylib
[16/18] Compiling ConsoleRendererTests EffectsTests.swift
[17/19] Compiling ZEOConsoleRendererPackageTests runner.swift
[17/19] Write Objects.LinkFileList
[18/19] Linking ZEOConsoleRendererPackageTests
Build complete! (30.09s)
Test Suite 'All tests' started at 2026-09-07 22:53:15.145.
Test Suite 'ZEOConsoleRendererPackageTests.xctest' started at 2026-09-07 22:53:15.146.
Test Suite 'EffectsTests' started at 2026-09-07 22:53:15.146.
Test Case '-[ConsoleRendererTests.EffectsTests testHostileBytesReachCallbacksButCannotChangeClipboard]' started.
Test Case '-[ConsoleRendererTests.EffectsTests testHostileBytesReachCallbacksButCannotChangeClipboard]' passed (0.041 seconds).
Test Suite 'EffectsTests' passed at 2026-09-07 22:53:15.187.
	 Executed 1 test, with 0 failures (0 unexpected) in 0.041 (0.041) seconds
Test Suite 'ZEOConsoleRendererPackageTests.xctest' passed at 2026-09-07 22:53:15.187.
	 Executed 1 test, with 0 failures (0 unexpected) in 0.041 (0.041) seconds
Test Suite 'All tests' passed at 2026-09-07 22:53:15.187.
	 Executed 1 test, with 0 failures (0 unexpected) in 0.041 (0.042) seconds
◇ Test run started.
↳ Testing Library Version: 1902
↳ Target Platform: arm64e-apple-macos14.0
✔ Test run with 0 tests in 0 suites passed after 0.001 seconds.
~~~~

### Evidence: review-verify.log

SHA-256: `ab8bfe90a38bf4281e91223987fead7abdeecd7405bbd26e7207dcbbf564857f`. Complete preserved log; initial failed ad-hoc harness invocations are included beside their successful retries.

~~~~text
project registry valid
  zeo-runtime: ACTIVE (verify-runtime, verify-projects)
  zeo-app: PLANNED (verify-app)
[34mRunning Python doctrine gate...(B[m

[34m[1/5] format-check(B[m
[34mChecking formatting with ruff...(B[m
169 files already formatted

[34m[2/5] lint(B[m
[34mRunning ruff linter...(B[m
All checks passed!

[34m[3/5] release-fragment(B[m
release-fragment: no public-surface paths in the diff

[34m[4/5] test(B[m
[34mRunning pytest suite via uv...(B[m
........................................................................ [  6%]
........................................................................ [ 12%]
........................................................................ [ 18%]
........................................................................ [ 24%]
...s.................................................................... [ 31%]
........................................................................ [ 37%]
........................................................................ [ 43%]
........................................................................ [ 49%]
........................................................................ [ 56%]
........................................................................ [ 62%]
........................................................................ [ 68%]
........................................................................ [ 74%]
........................................................................ [ 80%]
........................................................................ [ 87%]
........................................................................ [ 93%]
........................................................................ [ 99%]
.....                                                                    [100%]
=========================== short test summary info ============================
SKIPPED [1] tests/test_digest_item4.py:187: sibling org repo's tools/hooks/zeo-digest.sh not found - structural tests above still cover the port
1156 passed, 1 skipped in 63.27s (0:01:03)

[34m[5/5] Python distribution coexistence(B[m
Building source distribution...
Building wheel from source distribution...
Successfully built /var/folders/4r/rgcwygr916g968vr2937yx8c0000gn/T/zeo-python-dist-29of3lqs/dist/zero_employee-0.12.0.tar.gz
Successfully built /var/folders/4r/rgcwygr916g968vr2937yx8c0000gn/T/zeo-python-dist-29of3lqs/dist/zero_employee-0.12.0-py3-none-any.whl
Using CPython 3.12.13
Creating virtual environment at: /var/folders/4r/rgcwygr916g968vr2937yx8c0000gn/T/zeo-python-dist-29of3lqs/venv
Activate with: source /var/folders/4r/rgcwygr916g968vr2937yx8c0000gn/T/zeo-python-dist-29of3lqs/venv/bin/activate
Using Python 3.12.13 environment at: /var/folders/4r/rgcwygr916g968vr2937yx8c0000gn/T/zeo-python-dist-29of3lqs/venv
Resolved 21 packages in 94ms
Prepared 1 package in 5ms
Installed 21 packages in 29ms
 + annotated-doc==0.0.5
 + annotated-types==0.8.0
 + certifi==2026.7.22
 + charset-normalizer==3.5.1
 + idna==3.19
 + markdown-it-py==4.2.0
 + mdurl==0.1.2
 + pydantic==2.13.5
 + pydantic-core==2.46.5
 + pygments==2.21.0
 + pyyaml==6.0.3
 + regex==2026.9.3
 + requests==2.34.2
 + rich==15.0.0
 + shellingham==1.5.4
 + tiktoken==0.14.0
 + typer==0.27.2
 + typing-extensions==4.16.0
 + typing-inspection==0.4.4
 + urllib3==2.7.0
 + zero-employee==0.12.0 (from file:///var/folders/4r/rgcwygr916g968vr2937yx8c0000gn/T/zeo-python-dist-29of3lqs/dist/zero_employee-0.12.0-py3-none-any.whl)
0.12.0
python-distribution: wheel/sdist isolated; installed zeo entry point works

[32m=== make verify-python GREEN ===(B[m
[34mRunning Go Unit 1 gate...(B[m
?   	github.com/zeroemployeeorg/zero-employee/build/console-feasibility	[no test files]
ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo	2.882s
ok  	github.com/zeroemployeeorg/zero-employee/contracts	2.143s
ok  	github.com/zeroemployeeorg/zero-employee/internal/autonomy	4.111s
ok  	github.com/zeroemployeeorg/zero-employee/internal/buildidentity	1.274s
ok  	github.com/zeroemployeeorg/zero-employee/internal/capabilities	2.389s
ok  	github.com/zeroemployeeorg/zero-employee/internal/ciusage	2.759s
ok  	github.com/zeroemployeeorg/zero-employee/internal/consoleview	6.516s
ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	3.842s
ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	21.762s
ok  	github.com/zeroemployeeorg/zero-employee/internal/domain	2.154s
ok  	github.com/zeroemployeeorg/zero-employee/internal/governance	25.329s
ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	14.207s
ok  	github.com/zeroemployeeorg/zero-employee/internal/meetings	3.641s
ok  	github.com/zeroemployeeorg/zero-employee/internal/memory	2.655s
ok  	github.com/zeroemployeeorg/zero-employee/internal/migrate	73.687s
ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	3.250s
ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	3.881s
?   	github.com/zeroemployeeorg/zero-employee/internal/providers	[no test files]
ok  	github.com/zeroemployeeorg/zero-employee/internal/providers/fake	2.974s
ok  	github.com/zeroemployeeorg/zero-employee/internal/reconcile	2.634s
ok  	github.com/zeroemployeeorg/zero-employee/internal/seatprofile	15.976s
ok  	github.com/zeroemployeeorg/zero-employee/internal/service	27.704s
ok  	github.com/zeroemployeeorg/zero-employee/internal/service/launchd	2.454s
ok  	github.com/zeroemployeeorg/zero-employee/internal/store	3.236s
ok  	github.com/zeroemployeeorg/zero-employee/internal/terminal	2.430s
ok  	github.com/zeroemployeeorg/zero-employee/internal/terminalactivation	4.767s
[32m=== make verify-go GREEN ===(B[m

[32m=== make verify GREEN (registry + active projects) ===(B[m
~~~~

### Evidence: review-verify-app.log

SHA-256: `e4ebec48be7ead72e3e83184a74b588a6cb5d660c915a8058d9452853b58b46d`. Complete preserved log; initial failed ad-hoc harness invocations are included beside their successful retries.

~~~~text
18 voice command cases passed.
First-run store tests passed.
MeetingStore tests passed.
Recording companion panel tests passed.
ZEO voice POC tests passed.
Building (Swift 6.3.3)...
Building without gated NeuTTS weights; the app will report voice unavailable.
Building without the local meeting-summary model; the app will offer installation guidance.
build/ZEOPlayground.app: replacing existing signature
build/ZEOPlayground.app: valid on disk
build/ZEOPlayground.app: satisfies its Designated Requirement
Built: build/ZEOPlayground.app
Launch skipped.
[32m=== make verify-app GREEN ===(B[m
~~~~

### Evidence: review-final-console.log

SHA-256: `d88b03c9d6895a379d45f32ef00c56eca988c5c1aa397d9b963821ccb957c320`. Complete preserved log; initial failed ad-hoc harness invocations are included beside their successful retries.

~~~~text
ok  	github.com/zeroemployeeorg/zero-employee/internal/consoleview	5.451s
ok  	github.com/zeroemployeeorg/zero-employee/internal/service	20.225s
Building (Swift 6.3.3)...
Building without gated NeuTTS weights; the app will report voice unavailable.
Building without the local meeting-summary model; the app will offer installation guidance.
build/ZEOPlayground.app: replacing existing signature
build/ZEOPlayground.app: valid on disk
build/ZEOPlayground.app: satisfies its Designated Requirement
Built: build/ZEOPlayground.app
Launch skipped.
[0/3] Write swift-version--58304C5D6DBC2206.txt
[2/4] Compiling SwiftTermBuildInfoGenerator BuildInfoGenerator.swift
[2/4] Write Objects.LinkFileList
[3/4] Linking SwiftTermBuildInfoGenerator-tool
[0/1] Planning build
Building for production...
[0/6] Write swift-version--58304C5D6DBC2206.txt
[2/7] Compiling SwiftTermBuildInfoGenerator BuildInfoGenerator.swift
[2/7] Write Objects.LinkFileList
[3/7] Linking SwiftTermBuildInfoGenerator-tool
[4/7] Generate SwiftTerm build information
[6/7] Compiling SwiftTerm AppleTerminalView.swift
[7/9] Compiling ZEOConsoleRenderer ConsoleScreen.swift
[7/9] Write Objects.LinkFileList
[8/9] Linking libZEOConsoleRenderer.dylib
Build of product 'ZEOConsoleRenderer' complete! (26.95s)
app/build/ZEOOperator.app/Contents/Frameworks/libZEOConsoleRenderer.dylib: replacing existing signature
app/build/ZEOOperator.app: replacing existing signature
Built: app/build/ZEOOperator.app — Operator > Open Consoles. Read-only snapshots.
[0/3] Write swift-version--58304C5D6DBC2206.txt
[2/4] Compiling SwiftTermBuildInfoGenerator BuildInfoGenerator.swift
[2/4] Write Objects.LinkFileList
[3/4] Linking SwiftTermBuildInfoGenerator-tool
[0/1] Planning build
[1/1] Compiling plugin SwiftTermBuildInfoPlugin
[2/2] Compiling plugin GenerateManual
[3/3] Compiling plugin GenerateDoccReference
Building for production...
[3/10] Write swift-version--58304C5D6DBC2206.txt
[5/11] Compiling SwiftTermBuildInfoGenerator BuildInfoGenerator.swift
[5/11] Write Objects.LinkFileList
[6/11] Linking SwiftTermBuildInfoGenerator-tool
[7/11] Generate SwiftTerm build information
[9/11] Compiling SwiftTerm AppleTerminalView.swift
[10/13] Compiling ZEOConsoleRenderer ConsoleScreen.swift
[10/13] Write Objects.LinkFileList
[12/14] Compiling ConsoleRendererTests EffectsTests.swift
[12/15] Write Objects.LinkFileList
[13/15] Linking libZEOConsoleRenderer.dylib
[14/15] Linking ZEOConsoleRendererPackageTests
Build complete! (25.69s)
Test Suite 'All tests' started at 2026-09-07 23:01:22.604.
Test Suite 'ZEOConsoleRendererPackageTests.xctest' started at 2026-09-07 23:01:22.605.
Test Suite 'EffectsTests' started at 2026-09-07 23:01:22.605.
Test Case '-[ConsoleRendererTests.EffectsTests testHostileBytesReachCallbacksButCannotChangeClipboard]' started.
Test Case '-[ConsoleRendererTests.EffectsTests testHostileBytesReachCallbacksButCannotChangeClipboard]' passed (0.036 seconds).
Test Suite 'EffectsTests' passed at 2026-09-07 23:01:22.641.
	 Executed 1 test, with 0 failures (0 unexpected) in 0.036 (0.037) seconds
Test Suite 'ZEOConsoleRendererPackageTests.xctest' passed at 2026-09-07 23:01:22.641.
	 Executed 1 test, with 0 failures (0 unexpected) in 0.036 (0.037) seconds
Test Suite 'All tests' passed at 2026-09-07 23:01:22.641.
	 Executed 1 test, with 0 failures (0 unexpected) in 0.036 (0.037) seconds
◇ Test run started.
↳ Testing Library Version: 1902
↳ Target Platform: arm64e-apple-macos14.0
✔ Test run with 0 tests in 0 suites passed after 0.001 seconds.
PASS native client → runtime Unix socket → admitted tmux pane → SwiftTerm renderer; perceptual verdict pending
PASS native transport and runtime shutdown preserve test actor
~~~~

### Evidence: sixteen-pane-load.log

SHA-256: `6780676221b35299ccfe390b266a14539073a304fec5a2290b446f459ce97dc2`. Complete preserved log; initial failed ad-hoc harness invocations are included beside their successful retries.

~~~~text
Traceback (most recent call last):
  File "<stdin>", line 18, in <module>
TypeError: not enough arguments for format string
~~~~

### Evidence: sixteen-pane-load-retry.log

SHA-256: `137077c3a6e15d8e6325ab0ea63d87181531d5fa434878a2da0872aa71602af5`. Complete preserved log; initial failed ad-hoc harness invocations are included beside their successful retries.

~~~~text
{
  "admitted_panes": 16,
  "producers_hz_each": 50,
  "selected_capture_count": 20,
  "distinct_selected_frames": 20,
  "capture_mean_ms": 16.63078314959421,
  "capture_p95_ms": 17.80358299583895,
  "roster_mean_ms": 0.9128334297981512,
  "roster_reads": 7,
  "protocol": "selected-only capture, 1s after response; catalog every 3 iterations; 20 samples; latency not whole-machine CPU or daily load"
}
~~~~

### Evidence: real-session-read.log

SHA-256: `24ca87073cc3ef3ff4395987e78b679f0d0faf349d75fccaa9a1ff2ca8629576`. Complete preserved log; initial failed ad-hoc harness invocations are included beside their successful retries.

~~~~text
Traceback (most recent call last):
  File "<stdin>", line 2, in <module>
  File "/opt/homebrew/Cellar/python@3.14/3.14.6/Frameworks/Python.framework/Versions/3.14/lib/python3.14/pathlib/__init__.py", line 1011, in mkdir
    os.mkdir(self, mode)
    ~~~~~~~~^^^^^^^^^^^^
FileNotFoundError: [Errno 2] No such file or directory: '/Users/rodbot/.local/share/zeo/console-read-trial-20260907'
~~~~

### Evidence: real-session-read-retry.log

SHA-256: `9f47fa3787ac6c040a017cade42c6b4c2f25cc28c285ede155a129dfa350edfb`. Complete preserved log; initial failed ad-hoc harness invocations are included beside their successful retries.

~~~~text
{"evidence_type": "operator-attested current-session process ancestry", "server": {"pid": 4137, "uid": 501, "parent_pid": 1, "birth": "darwin:A730B6C3-5EE9-4EBB-B446-3850E7AFE6E9:1788778930:353290", "executable": "/opt/homebrew/bin/tmux"}, "pane_process": {"pid": 5565, "uid": 501, "parent_pid": 4137, "birth": "darwin:A730B6C3-5EE9-4EBB-B446-3850E7AFE6E9:1788778944:481124", "executable": "/bin/zsh"}, "pane": "%34", "authority_validated": false, "private_root": "/Users/rodbot/.local/share/zeo/console-read-trial-20260907"}
PASS real admitted seat: 10 native socket/render observations; distinct frames=10; no input; perceptual verdict pending
PASS real admitted seat: 10 native socket/render observations; distinct frames=10; no input; perceptual verdict pending
PASS reopening the native read client reused the same admission; two 10-frame trials
PASS trial runtime stopped and admission withdrawn; live Codex and tmux actor remain running
~~~~

### Evidence: corpus-review-verify.log

SHA-256: `ea292b2018f7a5f6bf876e0f9b684c075e197a80eaa41474870c2cd683898723`. Complete preserved log; initial failed ad-hoc harness invocations are included beside their successful retries.

~~~~text
FORMAT: NOT CONFIGURED — this stdlib corpus has no formatter configuration
LINT: NOT CONFIGURED — this stdlib corpus has no linter configuration
TYPECHECK: NOT CONFIGURED — this stdlib corpus has no typechecker configuration
........................................................................ [ 81%]
................                                                         [100%]
88 passed in 2.86s
PASS generated-template
PASS truncated-echo
PASS bad-type
PASS abbrev-sha
PASS commentary-created-at
PASS binding-in-from
PASS supersedes-on-evidence
REFUSED: no-flag-SOW-1.md: no opt-in: zeo_mirror='' (must be literal 'true') — default is stays org/-only
REFUSED: RULING-999-should-never-mirror.md: HARD-BLOCK: genre='ruling' is never eligible for .zeo/ (RULING-321 §2(c)), regardless of any flag
MIRRORED: /private/var/folders/4r/rgcwygr916g968vr2937yx8c0000gn/T/tmpp2lygmws/good-SOW-1.md -> /private/var/folders/4r/rgcwygr916g968vr2937yx8c0000gn/T/tmpp2lygmws/work-repo/.zeo/work-repo/sow/some-stream/good-SOW-1.md  (opted in: zeo_mirror: true, genre not in the never-eligible set)
SELFTEST PASSED: 8/8 cases — opt-in default-deny holds, ruling/charter/intake hard-block holds, walk-up composes
BRIEF-NUMBER-GATE: PASS (6 explicitly reconciled historical collision(s))
COMMIT-CHECK-CORPUS: 0 ruling-number collisions across 374 ruling file(s), 0 SOW n-collisions across 2744 SOW file(s)
doctrine identity: canonical bridges, declared revisions, and cold-start mirrors are consistent
doctor: no changed SOW/ruling markdown
make verify GREEN: every configured corpus gate passed
~~~~

### Original canary-switch collision log

~~~~text
ok  	github.com/zeroemployeeorg/zero-employee/internal/consoleview	1.619s
--- FAIL: TestLiveConsoleLaunchAndCoordinatorCrash (0.00s)
    terminal_live_test.go:33: explicit absolute canary inputs required
FAIL
FAIL	github.com/zeroemployeeorg/zero-employee/internal/service	30.281s
FAIL
make: *** [verify-console] Error 1
~~~~

### Separate umask fixture issue, full reproduction and acceptance

~~~~markdown
The launchd unsafe-permission fixture depends on the shell umask. Under `umask 077`, its `os.Mkdir(path, 0o755)` creates a safe `0700` directory. The test then wrongly expects installation to refuse it. This reproduced on untouched trunk before PR 90 and is unrelated to the new console transport.

Source: `internal/service/launchd/launchd_test.go`, `TestInstallRefusesUnsafeExistingBindingRoot`, subtest `unsafe mode`. The fixture requests 0755 but never asserts or establishes the resulting mode.

Reproduce in the runtime repository:

```sh
(umask 077; go test -count=1 ./internal/service/launchd -run 'TestInstallRefusesUnsafeExistingBindingRoot/unsafe_mode')
(umask 022; go test -count=1 ./internal/service/launchd -run 'TestInstallRefusesUnsafeExistingBindingRoot/unsafe_mode')
```

Observed: the first fails, the second passes. Proposed correction: explicitly chmod only the test-owned fixture to the required unsafe mode, assert it, and leave production checks unchanged. Acceptance: the fixture and full gate pass under both 077 and 022; an unsafe directory still refuses installation.

Filed separately following reviewers on org issue 614. Existing console certification uses umask 022 and discloses that environment; this issue is not a claim that the fixture has been repaired.
~~~~

## 7. Synthetic rendered PNG — exact bytes within this document

This is the original synthetic read-only render, not private actor content. The image has no external download dependency. To view it, save the following base64 block as `native.b64`, then decode with `python3 -c "import base64,pathlib; pathlib.Path('native.png').write_bytes(base64.b64decode(pathlib.Path('native.b64').read_text()))"`. Decoding writes only the PNG. The encoded image is evidence of a generated render, not Rod's perceptual acceptance.

PNG SHA-256: `d783828726cdf87c6846a5df911814b169a81852b683cd4025831a752171e374`.

```base64
iVBORw0KGgoAAAANSUhEUgAAA+gAAAJYCAYAAADxHswlAAAKqGlDQ1BJQ0MgUHJvZmlsZQAASImV
lwdQk9kWx+/3pTdaQpUSehOkE0BK6KFLB1EJSYBQYgwEEbuyuIIriogIKAu4KKDgqhRZK6JYEAEF
LOiCiIq6LhZsqLwPGMLuvnnvzTszd87vOzn3f8+9c+/MCQAUGlsoTIFlAEgVpIuCvVzpkVHRdNwL
QAA4QAKGgMrmpAmZQUF+ALE5/3f70A+gaX/bZFrr33//rybL5aVxAICCEI7jpnFSET6FjHGOUJQO
AOoQEtdenS6c5qsI00RIgQgPTnPCLI9Pc9wMo9EzOaHBbggrAYAns9miBADIOkicnsFJQHTI7gib
Cbh8AcLIN3BKTV3JRRhZFxggOUKEp/UZcX/RSfibZpxEk81OkPDsXmYM785PE6aw1/yfx/G/LTVF
PLeGPjLIiSLv4GmPnNmT5JW+EhbEBQTOMZ87kz/DiWLvsDnmpLlFz3FaSghrjrlsd1+JTkqA3xzH
8z0lOfx0Vugc89I8QuZYtDJYsm68yI05x2zRfA3i5DBJPJHHkuhnJYZGzHEGPzxAUltyiO98jpsk
LhIHS/bCE3i5zq/rKTmH1LS/7J3PksxNTwz1lpwDe75+noA5r5kWKamNy3P3mM8Jk+QL010lawlT
giT5vBQvSTwtI0QyNx25nPNzgyRnmMT2CZpjwATBIBoEgiDATOdlTt9R4LZSuEbET0hMpzORV8aj
swQc04V0CzMLGwCm3+zslXh3d+YtQgr4+VgsDwDzTCQIz8dSuwC4JAWAzLL5mEEVAKQsAC7e5IhF
GbOx6ecEMIAIpAENKAN1oA0MgAmwADbAAbgAD+CDVBkKosBywAGJIBWIwGqwDmwGOSAP7AJ7QQko
B1XgCDgGToBmcAZcBFfADdAN+sADMARGwUswDj6ASQiCcBAFokLKkAakCxlDFhADcoI8ID8oGIqC
YqEESACJoXXQVigPKoBKoAqoBvoVOg1dhK5BPdA9aBgag95CX2AUTIZpsBqsBy+CGTAT9oVD4WVw
ArwKzoKz4Z1wMVwJH4Wb4IvwDbgPHoJfwhMogCKhFFCaKBMUA+WGCkRFo+JRItQGVC6qCFWJqke1
ojpQt1FDqFeoz2gsmoqmo03QDmhvdBiag16F3oDegS5BH0E3odvRt9HD6HH0dwwFo4oxxthjWJhI
TAJmNSYHU4SpxjRiLmP6MKOYD1gsVgGrj7XFemOjsEnYtdgd2APYBuwFbA92BDuBw+GUccY4R1wg
jo1Lx+Xg9uOO4s7jenGjuE94El4Db4H3xEfjBfgt+CJ8Lf4cvhf/DD9JkCHoEuwJgQQuYQ0hn3CI
0Eq4RRglTBJlifpER2IoMYm4mVhMrCdeJg4S35FIJC2SHWkJiU/aRComHSddJQ2TPpPlyEZkN3IM
WUzeST5MvkC+R35HoVD0KC6UaEo6ZSelhnKJ8ojySYoqZSrFkuJKbZQqlWqS6pV6LU2Q1pVmSi+X
zpIukj4pfUv6lQxBRk/GTYYts0GmVOa0zIDMhCxV1lw2UDZVdodsrew12edyODk9OQ85rly2XJXc
JbkRKoqqTXWjcqhbqYeol6mjNCxNn8aiJdHyaMdoXbRxeTl5K/lw+Uz5Uvmz8kMKKAU9BZZCikK+
wgmFfoUvimqKTEWe4nbFesVexY9KC5RclHhKuUoNSn1KX5Tpyh7Kycq7lZuVH6qgVYxUlqisVjmo
clnl1QLaAocFnAW5C04suK8KqxqpBquuVa1S7VSdUFNX81ITqu1Xu6T2Sl1B3UU9Sb1Q/Zz6mAZV
w0mDr1GocV7jBV2ezqSn0Ivp7fRxTVVNb02xZoVml+aklr5WmNYWrQath9pEbYZ2vHahdpv2uI6G
jr/OOp06nfu6BF2GbqLuPt0O3Y96+noRetv0mvWe6yvps/Sz9Ov0Bw0oBs4GqwwqDe4YYg0ZhsmG
Bwy7jWAja6NEo1KjW8awsY0x3/iAcc9CzEK7hYKFlQsHTMgmTJMMkzqTYVMFUz/TLabNpq8X6SyK
XrR7Ucei72bWZilmh8wemMuZ+5hvMW81f2thZMGxKLW4Y0mx9LTcaNli+cbK2IpnddDqrjXV2t96
m3Wb9TcbWxuRTb3NmK2Obaxtme0Ag8YIYuxgXLXD2LnabbQ7Y/fZ3sY+3f6E/Z8OJg7JDrUOzxfr
L+YtPrR4xFHLke1Y4TjkRHeKdfrZachZ05ntXOn82EXbhetS7fKMachMYh5lvnY1cxW5Nrp+dLN3
W+92wR3l7uWe697lIecR5lHi8chTyzPBs85z3Mvaa63XBW+Mt6/3bu8BlhqLw6phjfvY+qz3afcl
+4b4lvg+9jPyE/m1+sP+Pv57/AcDdAMEAc2BIJAVuCfwYZB+0Kqg35ZglwQtKV3yNNg8eF1wRwg1
ZEVIbciHUNfQ/NAHYQZh4rC2cOnwmPCa8I8R7hEFEUORiyLXR96IUoniR7VE46LDo6ujJ5Z6LN27
dDTGOiYnpn+Z/rLMZdeWqyxPWX52hfQK9oqTsZjYiNja2K/sQHYleyKOFVcWN85x4+zjvOS6cAu5
YzxHXgHvWbxjfEH88wTHhD0JY4nOiUWJr/hu/BL+myTvpPKkj8mByYeTp1IiUhpS8amxqacFcoJk
QftK9ZWZK3uExsIc4dAq+1V7V42LfEXVaVDasrSWdBrSHHWKDcQ/iIcznDJKMz6tDl99MlM2U5DZ
ucZozfY1z7I8s35Zi17LWdu2TnPd5nXD65nrKzZAG+I2tG3U3pi9cXST16Yjm4mbkzff3GK2pWDL
+60RW1uz1bI3ZY/84PVDXY5UjihnYJvDtvIf0T/yf+zabrl9//bvudzc63lmeUV5X3dwdlz/yfyn
4p+mdsbv7Mq3yT+4C7tLsKt/t/PuIwWyBVkFI3v89zQV0gtzC9/vXbH3WpFVUfk+4j7xvqFiv+KW
/Tr7d+3/WpJY0lfqWtpQplq2vezjAe6B3oMuB+vL1crzyr/8zP/5boVXRVOlXmVRFbYqo+rpofBD
Hb8wfqmpVqnOq/52WHB46EjwkfYa25qaWtXa/Dq4Tlw3djTmaPcx92Mt9Sb1FQ0KDXnHwXHx8Re/
xv7af8L3RNtJxsn6U7qnyhqpjblNUNOapvHmxOahlqiWntM+p9taHVobfzP97fAZzTOlZ+XP5p8j
nss+N3U+6/zEBeGFVxcTLo60rWh7cCny0p32Je1dl30vX73ieeVSB7Pj/FXHq2eu2V87fZ1xvfmG
zY2mTuvOxpvWNxu7bLqabtneaum2627tWdxzrte59+Jt99tX7rDu3OgL6OvpD+u/OxAzMHSXe/f5
vZR7b+5n3J98sGkQM5j7UOZh0SPVR5W/G/7eMGQzdHbYfbjzccjjByOckZdP0p58Hc1+Snla9Ezj
Wc1zi+dnxjzHul8sfTH6Uvhy8lXOH7J/lL02eH3qT5c/O8cjx0ffiN5Mvd3xTvnd4fdW79smgiYe
fUj9MPkx95PypyOfGZ87vkR8eTa5+ivua/E3w2+t332/D06lTk0J2SL2TCuAQgYcHw/A28MAUKIA
oHYDQFw621PPGDT7P2CGwH/i2b57xpDOpfoCAOGbAAhG/AFkGLggPQjyHYT4UBcAW1pKxlz/O9Or
T5v6E0QwXIsDk0fVboF/2mwf/5e6/+mBRPVv/l94CgaqQFelmwAAADhlWElmTU0AKgAAAAgAAYdp
AAQAAAABAAAAGgAAAAAAAqACAAQAAAABAAAD6KADAAQAAAABAAACWAAAAADgeHYsAABAAElEQVR4
Ae3dCbRddX0v8H1u5gBGkhBAURCtb62m0AKPhMGnWK0JgqIgKKi1PFeLoFTT4gAE6pNBRJTVFbVL
qo1FRARF5jBoW2VKmFS0OAGKpaBokTGS6d73/Z/cfThJ7hlCEgjks1mbvfd/2v//Z++7Vn7nv88+
VWUhQIAAAQIECBAgQIAAAQIECBAgQIAAAQIECBAgQIAAAQIECBAgQIAAAQIECBAgQIAAAQIbhUBj
lV5cuefsqloxqpp90+Wt9CteNq5qTD20edxoDFZDg3dXSx/6QXXATx9tpl2558uqoaFXVEt//41W
2qW7TaxGjzmkqpbfWO17y0+rK2f8aTU0sEurzbLTqG6vZi+8rbp8xsurgYG9VsmrD1ZUi6rG4Iqu
+fsv/HG1YOYr0uDL6mort0PLq30XnVP16v+qlTofXbn79KoamJ1xTK2qwR9Ujy66oDqkWrFKhZH8
zt55s2qriQdXgyuurPa7+dfN8h+tRlcz93h79eiyi6pDbn241cZI9UvmlXseFuOxzXIDg7+r7nvg
W9Xhv3yieXz57q+sRg1sVc1e9I3mcf2/K2ceUA0OPVq9/qZ/q5M6bq/a4wvxe3VVDZ1YzVr4lY7l
ZBAgQIAAAQIECBAgQIDABhMY3Wq5BLLV0NeqxsCY6uydt6r+8vbHm3lDW25ZjWrMT4C4OEH1QPLH
V+MnP1BdMePQlcHf0D7VQOOfq3HPL8H+/Gad0aMOSNr8anD0+3P80wR/r03dY7I/uZlfVQ/m+DPZ
vy1t7101Gp9upg9VWzS3jWpl8F8NHp+8P3TNr6ofJ//InOOtaXO4XrOVJfn/OVXP/jfLdv/fgj0O
TIGv5hyPV42hFTGYWj1vz7+qqhvzgcbw0slv6phtmhaNgbNT8l3N0jNmTkzal6qJjZ1yvDJA71S/
VGgMnZWxLW+evxo1rdp2m8XVldseX82+8TPVqFHbZPxfq67Y4xXV6xde32z/qpm7pew3k35487jn
/5adUVVjHq+GqrOqb/7Z5dWbv/9QzyoKECBAgAABAgQIECBAgMB6FRhotTYw+bXZ3zxB2rhq6oR9
W+n1zooV+1Y33rhZtXzF7gnkH86s7bnV/B3G19kJCFfOspeExsDbnkzP3uxFn8ps+bbJyCxv44rm
/qyFpzTLzF40v5p145bNtarOT9qlreN9F30udbvnt040dHmrXrO9hdu0sspOz/6vUvrJg/OrUQmm
P5mE71cPPP6iavB322UG/ZMJmGdVV87MrPPw0suv0Xhn80mCuvzq2171hxp/m/G9sFq+/EWpuiDX
4MPZNmIZs6GF+ejktFaTQ42PJ+sH1aKFX26ldduZdetPqocf/WDqPF5NmPCObkXlESBAgAABAgQI
ECBAgMCGEXgyQK9GHZgZ128lSLsmj5SXGeM1l49Wg9V+N92Sx7XfnnJbV9ts/aaVhYYy29748+rC
nadlBvb5ScvMcknbyJaO/e/Sz8132yG5OyYU/lLzqYLX37mkWrY4AXD1WB55z2Pv9dLLr/FfVTXq
E3XpNbe96g/XKI/JD634VK7VdtXle8xYmbri73P8iuqqGftXC3Z/Tfb/Ih9I/H1Vxtvvcsh/Lk3R
b2W2/q/6raIcAQIECBAgQIAAAQIECKw/gZUBepklrobeWA0OXpwA7eLs71edP33ld55HOte+N9+c
Mv+doPWPmtlDjTuyvb2aOOHgauK4BPrVXQnYbx2p6gZMm5zgdPfWWr7b3mlZvf+dyjXTR22/MnvZ
v7eK7f/D32c2e4vmI+YlsR+/waE5ccms+x7lSYVVl37qr1Jj1J75ysFg1VhydzN51s03ZPv1fGBw
ajWQDwGGqsv7+u55e5vnT988h/lgpbFbdcXMP27Psk+AAAECBAgQIECAAAECG15gdPMUm894VWZd
p+alYpdUSxtD1djqc9XzNvuL5F3euQuN3yYQ3CpB5/1Zx6Tu/DwKfmjSFqfOv2Z9Y+e6GyRnr6ox
+tutlkcNlYD6gNbxGjvD/V8wY1bGftga2SVhsPH1vKSuzCxX1eOjftvcjvS/fvyWDl2fLw/kcfTG
6dVjy15dTWr7/KOf+o3q6OqqPfeP7x/HOzP3Q5+rXv+9J/u0YulHqoEx+aCkMapaPlS+2752y/M2
f3cqPJHA/85cx/Jd+fIIvYUAAQIECBAgQIAAAQIEniaBlQH6QB6vLsvAwGfyXebhpZnWOUAfGsp3
vBv3J1BM+aEEhcvOrcaMyXezGwPVE0/8VTUuM+lP73JZZrS7BOSrdabV/3zvemjggdVyVx4ODD6W
vDLAqho36gX5//8091f/X79+K5Z8qBo9/ifVpDGrfiDQT/2hoburocYtecJh+5z+53nb+ntX6cbr
b72rumqPyxNgT6jKm+3XZmnO4Dc+kE8k/inB/7LcCEfn8fhjs/b/iPzanE9ZAgQIECBAgAABAgQI
EFhDoATojfz35mwTAA59Z2WJxowEggdkvvdv1qhREsrL0RqNBOgrbk8wV17+1qjecOvvkn5e4vXx
1QHfuy+Pco9YdaNIbO//7JuuS5/KOvJy6W4vrsZmtnvU4OtS4IfNQpfttGU1erPbM9a51b4Lz+7b
b7/v3VNdNfPMeJ3UdrLu/q2fcmtcXu1749l50dzCdOa7sT4gL9DL1xHalqHGEzlqtKX0t7vFzINT
bdtq8eLPV+MnjK0Ghk6pZsx8bVUturq/BpQiQIAAAQIECBAgQIAAgXUVGF0tmFEi6RfkR7x2rvZb
uDIAXTDz23kT+w+q8uj10FD5fnliwoGdEhSOyizunyWYOyGz5rfm99KvSCBeHo1eucxeVB6NXnO5
eObW1ZgVZQZ6cgL/8dUV/3uXBIG/rmbfmhn49bQ0qikZy56t1hqjVmRG/abWcaf+twp02HnDrb/K
zPR38hnEnPwe+ZL8Dvz3Y3NUxpE3qlc39fSrVtyzSssPP3Zq9bwtDm+F0b38q9V+x3z2TdfmUffv
5hqcmHZXDdBXOdFaHAw0jsl1/mp14O0rnyS4co9v5zH3Y6ordvneKo/Rr0WTihIgQIAAAQIECBAg
QIDA2gkMJBB7Q4LtX1T73bgyOC/1912U2eGhXzbzlixZ+ZhzI4+/V3nL+0DjfSn/9WrxE5lhzRzy
UL6zXl5YtvrSSF6jsTJ9fOM91agxtyUonZU2XtXcr8bkkerVlmY7I7RVF+uUnx6k3b3zgrQbWmuj
Wvk0QK/+12132y5f8q6M8570f16+BnBtgvPX5Tv3hzUfJe/lNzj8iPyYpSstDvnPPDbfmNs83ejY
9arfLFiMB580XjF4Smx3zYcD8WxbOvm0FVlj94o99o7dbnnr+z8+mdfs38xqYNyFT6bZI0CAAAEC
BAgQIECAAAECG4vAhTOmVFfs9tKNpTsbtB+f323Mqr9zv0HPpnECBAgQIECAAAECBAgQIECAAAEC
BAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQ
IECAAAECBJ4JgY9//OOzTz/99Pc/E+d2TgLrev890/VdQQIECBAgQIAAAQIEntsCjWOOOWazKVOm
HLxkyZIrP/rRj/66DDfb0RMmTHj70NDQRR/5yEceXl8En/jEJ25t5OfBli9fPu2444777fpqt1s7
GcvYcePGHTZSmYz5kuQ/eNppp70iY31Ze5n0c3nGfk6dduqpp+45evTo16Rcshr/8aEPfejaOu/Z
vs34vzgwMLDr8DjuydjetCHGdMopp/zJmDFj3hfDHdL+8jjOybl+viHONVKbne6/fGh01YoVK846
9thjvzFSvTqtU/1+/TrVr9u3JUCAAAECBAgQIEBg0xYYPWnSpG1GjRo1f+LEiWeH4l3DHBMTPH0p
gfROOe4rQE+Q8srUuewPf/jD5AS9y0diTXuH51wverqC83osOeeZq/VnixyPSrBYxvdggtMjs31r
1kezNpcEkUuy0wzQE8DNyf6nkvbrjLH8HvnHEmwd9+EPf/jjzcLP/v99cXBw8KKM7YCs+2yo4cT7
mrT931nPLr65V36/oc41Urud7r/0ZaeMe9pIddrTOtVPmb78utSv+vn7ae+LfQIECBAgQIAAAQIE
nnsCo9uG9M4ECZ/OrPEP2tL63k2AMyZrCXw7Lscff/ztySzruiyNVB7qt4F8WPBQym5Zly9PDGy1
1ValD7elPz+q0xOkXZ6A+4D6uN7mseYtk/exjO2iW2655eDp06cP5emCErifmBnhf0kbv6nL9rld
q/6P0Gav+r3y12gy1/yGkpgPHV6SzT5lv8uy1u2XtmK1dTbb5IOAt+Z8313f7be117F/63r/darf
r1+n+qXv/fz9tI3RLgECBAgQIECAAAECz0GBVoCeIPS/EiR8ImOcvfo4E+Q+P0HpGcmfnXKPZHvx
nXfeeeJZZ521LHlTk1cCvM1Kvez/OIFeeQ78jvpR6cxAn596u5f8pN+d9NeU/bLk0fGt8uj4ogRu
RybQuaqkDc8m/uuyZcteOXfu3P/KOUaPHz/+jMx0vyXtTEyRazL7+tdJf6SUX5slwflp6cPzMpt5
VD/1Mvu+d8ptnvN+9oILLliRtfR5Xvp8aGaEX5m8C3q1M/yhwLyUe1POnaaGLs7+3HwgcF+pm3Fs
nicYPpv0WTkcSJlr4nFUPB4u+fFclLyvJf2grLsk6erYzE3A1/yAIfXHp/6nU+YNyRuXMgsWL158
ZNIXl/q92i9lui2pv07+6f9tab/5IUmu4Tk5fqKcL/09KGP8Ya/2k9/x/ivtJL/r+Lvdf6V+WdKv
6enXzbGbnn7dnEfej8iTHj8pef3UL+U6Ld3qp+9d/37Spxek3etzPxyRR/CvLufI/bd37stzcg/s
k7+PezqdVzoBAgQIECBAgAABAs8ugYG27s5JcDIrM8avbUtr7iboPiE7r8/6ngQvH8v2/TvuuONB
zcyqeij13p30T5XjEmiX4wQ4/284v2yOT1oJLr+eci9qS6/K4+5JuzcB0l/W6Sn3jqz/U4Lzkpbg
86SSlnL/kO0RSdo1aV+oy/e7zdj2Sf33po/vHeEx+8nJ371eEwS9vLSbstvnvE/ce++919XnWbp0
6c1Je7Tk1WndtlOnTi3fgT8w5z4pdco498h6cl0nY/lS2vvzrMX52Gz3Stlz6/xsty91s70k6+FZ
y3e5P5htc8n1KS/eOzRlDot7CdJflTb/bmVu069X+3XREbfr6p8+FfNjhhsvTyO8u6xPPPHEL0pa
r/Z73H/lQ6Gu488pOt5/w30qHxYcnvWCrEekb9PyAcxldV4/9dvKjrTb7fxd/36GP8R5oP3vI8F5
+ft4SHA+ErU0AgQIECBAgAABAs9egdYMemaUr09Qcn4CgdMzW/3q9iElOD0ux8flZXITkve87N+Y
cvtle15mAMv3za/NTN/YbKv77rvv2nnz5pXvb7eW+kVgmRnfO4FFK71tZ37256Wtiam/LGUOSkB3
Yp2foGm/pF2aWeFvlrQEdF9O2geyWxrr63H3MoudwOZfUv7CzNqen+3qy14Z07fbEv89++WR93FZ
f98+pjLmjPe36VPJ67mk3cPS3wvjcGYpnOD/F6k7o+wffPDBo5I3K+tJ6dc/l7Q4TUydTx599NHj
2s57ToK18oRDmdF9acr/bdkfXpbkuBGzaQ8++OCVZ5xxxkvqjLVov66yxjZtr5N/Pgy5cXgmuMqs
7y2Z+f9++0l6td/t/htup+P4S34f918J0M+L/+mlfHyXZnNersOLk/arfuqXep2WbvX7+ftJu+Xv
45Nz5syZkHdGlL+Pt+S49QFPp/NKJ0CAAAECBAgQIEDg2SXQCtBLtxM8fSgzs+Wx3jLj21q22267
V+SgBC9/kuCgvH19ctZmsJztOi95XP2CBN3zsr4hM/OPpcHNMrv61brhnHPbBFBvS/4bh9PKY+CD
CbonJhh9vC7XbZtH20v/t0iQf1SHcpeN9B30lP1D1iklwK/PVQLnpG2TPpW8fpadU7Y1I56A9Y5U
KmuV77RPyljKI/TX1Q1lxvnaBOjjtt5666lJKy9VK8tNKzfN/5cAf0J9nLrzU/7lWc+ZNm3amASY
F+UDl5zmuJ+tRft1c2ts14f/Go22JfRqv9f91238bafpuhu7G+sCeULihrFjx5agfUrSflWnP1Pb
/H2cl6cEztx22233z71RXmQ4Kde3dT89U/1yXgIECBAgQIAAAQIE1q/AKgF6eWQ2M51nJmAqj1O3
lhx/PsHKDQkU/k9m/BYnACyPWo+4ZJZ91IgZXRLT5mM579dznvKYdgnQmz9/VlfJue9M+nWZiWw9
1l3n9bNN269O/SMzw3xYzvVAP3XqMjn3XQnexibwLU8VXFbSS8CY9iaWvLpcj+3P00b57nhzOfnk
k1+Y2fzpw98pfiztlO9k75b1hlIgTzLslrTEYMt/X47LkvN1fFIgs7zlu+pH5YODOenbK7P/mbRx
arZvydpX+ynXcUlf1sm/Y8PDGb3az9i73n89xt/r9M389KF1fWK363Cl4vq0LiP9/eSefSj38EXp
yKG5jx7J9op8+FI+KLMQIECAAAECBAgQIPAcElglQC/jShB+amaqD28fY4KXEhRskd8T3yaBQgle
Xpf1G+1lEkQ1ZxrzCPyxCeDPzkz1owksmr+rnu91b5nfHB+X4GJS2hqT9G1K3WzLG9CbgWfqz0/e
1dmuSCBdf7+9PsVXsnNCzn19Zvm/l1n+E1JuZgL2neoCnbY5x+Yp+8Xk/zDt3pPHy/esy6Y/dwwH
dyUAntKelwB6RWbUb0q//yMev0idT+b8pf8rUvb4HP/3b37zm6vrtrptU6fMds7NI9PfzTl/lv3P
Zb0v69Xp39K0e23afF+cSiC/Iulzsi5M3uJsey6pPy+F9sr43hqfn2X2t3w/vhlc9tN+fX3SRqfr
85T9e3Z+ZYGu7cev6/3Xbfyl+Xp8se00vlLs7bk+5WV8D+RazM32/nyAcnc/9ev2U3bE9uv8bufP
OTv+/ZQ+5HrOzz15ScotT9/eUdIsBAgQIECAAAECBAg8twQGMltYB8iDZWgJ6MqM69yyn4CgmZfj
EhDvlOO7si2z699JWjOvlCvL8PdsT0sQUr4b/dMEtWXGr7mk3oIc35+D8rK3Hcp+WRO4bD9cpNT/
bvbvTbO/v/XWW1cJfPOhwTlJvzV1L0zw+cts90nA8t66brdtPjD4s+SX72TvnLHe0L6mzWawnm0Z
y97teTn+TtbisTRB74EpktM2zsn4vpr9iXnU+M1nnnlmX4+4p69fTlO3pW4J1BdmfTj1P5Rtc8lM
+Tuzc3/yL805FmR9KOd823B22QwO97GZlPZKf5vXqySk/qmlTpx/lA8vfpayD6b+yc3CK/O7tl9f
n7RRXuD24tWvz7r4t/Whvl9a/a7zerWf8XS9/3qNvx5fztfp/isX95tZTy9ls52S69P6kKhX/To/
9Ub0q/O7nL/r309xygdF38rmd7FYfNddd11e0iwECBAgQIAAAQIECGzCAplhnNTH8BsJateYme+j
Xs8iaXdi1vK97GdkyUztdnk8/UVP9eTle+zpf3nJ3ojL8PgmjpjZR2J5iVhZOxVd1/aH628w/17t
97r/eo2/k0t7eq9ztJfdQPsj/v3EZnLuv9/l6ZTmiwI30Lk1S4AAAQIECBAgQIDAMyjQeAbP7dQE
CPQhkA8NDsnsfHk3xOh8deRPE6w3vzrSR1VFCBAgQIAAAQIECBB4FgkMPIv6qqsENkmBfKXhngz8
xDzevpvgfJO8BQyaAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIEDg
uSmQt8bPzku23v/cHJ1RPdsF3J/P9iuo/wQIECBAgAABAgTWTaD1krj8BvjM/BzUPmluQr7remN+
H/yqdWu6/9oJmq/JOU/P745f03+ttS+Zt2CXn2rbNT/LNe2444777dq30F+NjGf/jOeYjGef/mps
3KXykrIv5ifgdh3u5T35Sbw3PZ09zvn/NJ67tJ8z9+rt6cdt7WnPlv1O98eGuj9zvqvys3Fn5Xfd
vzGS0fq+vp3GN9K5pREgQIAAAQIECBAg8KRA8+fQ8g/0v04A9vkEQQ8m6/Hs/0OChU8nwPz7J4uu
217O8coEx5flN68n50VXy1drbefkTV4tba0Oe7TfbCuB+eEJ7F60IYPzcqIEQ1NjWH5/ve+ln/73
3dj6L/jFvKjsolyjA7Lus/6b795izvnaeB6T+7N5j+T4wex/JrWetgB9fV6fTvfHhro/Y7VTzKZ1
UV6v17fT+LqcXxYBAgQIECBAgAABAhFoBuj5x/v784/4qxM875/geUWC8zOS9778bveJZ5xxxuNr
KVVm5YdWr5NzjMm6xerpT+H4Kbd//PHH357zlbXbMmL73Sqsj7z16LOu3Vlj/Hma4obSaO6Ll2Sz
T9l/Opd8UPSpnO9TOf+52U7IzPmbu5x/jf53Kdt31tNxfZ6p+3Mtr+8G8e37QihIgAABAgQIECBA
4DksUAfoL0yAfkk9s50ZsFMz03zH5ptvPiZB0Qsy/uszg3pEHpG9uljkcfi9k3/OsmXL9pk7d+49
KbMo9b+WIOagrOVR5KuTNzcBx4/S5tQJEyaUAG+zUjf7P075oZS7o/1R6dR/eR6NvS7bXZJ3Veqf
WOqXOmlj9Pjx48/ILOpbkj8xSdfkw4S/Tvoj/bSfds9Pvd1LW2n77pz3NWW/XvJBxGZbbbXVvBy/
KfkpOnRx9ucmMLyvLtNte9JJJ7107Nix/5wyM7P+JOt17eXTx+dn3Gek7dlp+5FsL77zzjtPPOus
s5b10/9u9dvP02k/9TefOHHiZ3PuWSkzkPNfk+t5VAKzh0udbtevU5t1ej/3R112Q2179T/Xf2HG
e1XG/fr04X9lvS33+HvyJEW5Vs3xJ++M3BcXlOPMlr8h99rJOS6/Od7X/VvqdVp63R+97s/0YXyu
36dz/d6Qc4xLXxfk99CPTPrics5sO95fdZ8ynulxujl1p6edmzP+I+rx12U6bdN+x7+/UqfX+Dq1
K50AAQIECBAgQIAAgVUFmr+Dnn+wn5/k9+cf8PMSnOy1dOnShxOcfjH/MH9oOEh9IP/A/8u6aoLz
d+Qf+g+V4Hw4bfscn5T9S7IenvVPxowZ88HhvIeS9+6co8yCVgmUjizHCRD+33B+c5O0D6fM5Vnf
nYSdR48e/aE6P8HJScl/R/L+Idsjkr5r0r4wnN9P+8enXvnw4Otp40V1u/V26tSph2X/wOSflP6V
ce6R9eQ6v9c2wfk3U6a0e1Ta/0q2xaC1JDg/IQclOHxP8j+W7ft33HHHg4YL9Ox/j/rDzXTexOpL
Oe+fZy39ODbbvTLWMhtdL92uX11mxG2f98eIdddjYtf+Z7wvzv37wYz5m1n/LufdNvfXZW3n3z5l
nlcfp+zm2d9h+Ljn9anrddr2uj9Sr+v9metfXmx4aPp+WP5uSpD+qlzTMo7m0s/9kfEdnvWCrEek
nWmrjb9uasRtj7+/qo/xjdiuRAIECBAgQIAAAQIEVhVozqBnNnpO/pF/d/7h/oGs78v+rzKr95HM
IH51uPj8bD85Z86cCZMmTVqWMm/J8eoB7DkJ1j5RyqfuSxMI/G3ZT5Bfvm9+bYL/seX4vvvuu3be
vHlLyn77kvJfSf2Pl7R8SLBDztEKQJK3X44vzaxhCYSrBAxfTtoHstvop/2M4+elXtrdO+2U3VWW
BGSHpb0LU+7MkpEnBH6RcjNWKdThIGW3StmdEjgdnicM/rUUy/h3THvvqKvce++9x2X/uClTpkzI
kwAlELwx59wv2/P66X+3+vU5Om0PPvjgUenLrKwnZca8zPIXh4k5/yePPvrocW3XYsTr16nd1dL7
uT9Wq7LeD3v1/2u5vqeWs2b8j+WafTXbF8fkV9160s/16Va/n/uj1/2Z9pfk+jXy4dG0Bx988Mp8
7eQl7efs5/5I/fMy1tNLvdyfS7M5r5/xl/Kp2/HvL+Ob2uv+L21YCBAgQIAAAQIECBDoLdCcQU8Q
srgE1wkUts0/xstj2j/K9ktJn1yaSAB/Xjajt9122/3HjRv32uxPygut2mdgS7Gbyv+GlxLgTqgP
+twurMslePxF9lv101bp19sSmP+8rMmbk7ShPJo+sa6zjtud0/6NdRt59PeOBNtfqo+7bfM0QdMo
9W+oy7W3VdK22267V2S9IR98/CZjK+X2zNq0L/m9lnWpP3369EmxKjPC19XnyYcJ12Z/3NZbbz21
Tsv2KV+/Pu+PtlNtkN1e/b++Pmvu3eZ+rtOUOm1Dbfu5P3qdO/2cn2t4bu6dc6ZNm/ZwAuwLEhj/
UV2vn/sjdVv3d56Qad6r/Y6/29/f+hhfPQ5bAgQIECBAgAABApu6wECC8KmZ3f5s/tHf/Ad/AvWb
8g/yMpM+NsH4qwpQyjyUzUVZD80/9N+W7RWrvwk95YeS3nPJLPKonoVWK5BA4s60/5l8gDBleN2y
bEd6gd1TaT+n+3nGVb4731xOPvnkF+Y3qV9XH3fbJth7pOSn/q5t5dr3y/feP5+8/0wgW/q9Xfa/
1VZ2ld2R+r829VdpbOXBY/F7Iru71Xl5vHm3pKXry39fp/V7/ery7dt+7o9SPvfZG7Me2F53fe33
0f/WW/Uz/uZ+fe3Sh/JUyLZ1X2KzU72/+nak67N6mfbj+hzd7o/28iPtl3cF5L45KjPlz0/f9i39
yxhOrcv2c3+kTuv+Tt36/my+g6Bup9M2dTv+/a3N+Dbk9e/Ud+kECBAgQIAAAQIEnk0CoxNc/S7B
eQnYvpBHXo/N7GoJ6I4pAU+CikX1YPJ47fzMll2S9OXJbz2+Xef32qZe81HiPOJ9bM53dh5XfzTn
/nWvesP5X8n2hPwD//q8PO57+X77CWlvZoKWViDVrf0E21suWbJkXMYzKX0fk/NuU9rN9jfZJGno
3GznZvzfTZmfZf9zWe/LenXWrkteZHd/+nV36h2b+o+m8KSs72qvlPYfyfEW+cBjm5QtwVEJ/r/R
XqZb//up395W+37GuDTnvDbtvy8O5YOIFcmfk3Vh8povGWsvP9J+7Ze8Ef1KnV73R2ympw8Xl7Lp
z+75IOiWst/Pcsopp2ydfr8gZSdnHZ/+7JLz/brY91N/uMzb04cb0odSZ25M7z/hhBPuKnlJ+7cc
H5Z2r8t+uTf+pqS3L0l/SvdvP/dH7Zsxjugbr3npy14Z81tz//8s3/l+NPut4LrP+6OMv7zM8YGM
pTn+PCVydxljff7sjnj+pHf8++tnfOUc63L9S30LAQIECBAgQIAAgU1BoPmYdf7RXr4vviQBwn8k
+P1B/gFfvh99aIKoEqQ2lwS4Zdb3dym7+K677rp8OLneDCa9NYOe4KHsD9aZZZtgujyaflrOUc71
0zyqXmbkm8tw3Vb5Uj99aB1n5vmclLk1aRcmOPlltvukzHvr+mXbrf18sLAg5yuBWXnZ3A5lv6wJ
TLYvddPWl7O5LX07N9vyqP3D+aCi9ZK6HHdd0ubB6V/5XvdlWf8xhcvYWv1PXvlAYaf0465sT0re
d4bH3Gq3W//7qd9qaISdzHK+M8n3p2+X5vwLsj6UQK88CVEvXa9f7Zd6H8v64tX9SiM97o/yKch9
WX+Z9d5cz2awW5+81zYzvu9JH27LuWdlfVXZz336gbZ6Xfs/XO6K1P101n/LulWu70F1/fRpXtIe
Sbv/nu2nss5PWut+LuW6XZ+6nU7btNf1/qh9U3/E+zPX79S08VDK/Sjj/lm69mCuX+sdEDnudX+V
v6fygrzTy7myndI+/vr8SR/x+vb6+0u9ruMrLunjU77+nVylEyBAgAABAgQIEHhOC2SWa1KC1h1G
GmRmWydnJq/Mtn9ipPy1SCsvdhu9FuVbRVNvYtb270238tp2nnL75efW0n55idtTWopft4q98ofr
dux/n/U7dmHYb319b3+V86Tt9XV/rNLu+jjIfXtf7I4sbeW721M6tdnHvVWqdrw+ndqt09f1+pWX
NJa1bm/1bT/t91Nm9Xbr4+H7p+Pf37q0XZ/DlgABAgQIECBAgMCmLLDmK81H0Mg/vA/JLNmZWUfn
0fTy29D9Ppo+QmuSnmsCG/v9UQL0zOCWt9j/03PN3ngIECBAgAABAgQIEHjuCDQfce81nDwCfk/K
nJggZzfBeS+tTS9/Y78/0r//m3t3waZ3ZYyYAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAEC
BAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQ
IECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECA
AAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAEC
BAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQ
IECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECA
AAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAEC
BAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQ
IECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECA
AAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAEC
BAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQ
IECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECA
AAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAEC
BAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQ
IECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECA
AAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAEC
BAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQ
IECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECA
AAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAEC
BAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQ
IECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECA
AAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAEC
BAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQ
IECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECA
AAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAEC
BAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQ
IECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECA
AAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAEC
BAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQ
IECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECA
AAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAEC
BAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQ
IECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECA
AAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAEC
BAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQ
IECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECA
AAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAEC
BAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQ
IECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECA
AAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAEC
BAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQ
IECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECA
AAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAEC
BAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQ
IECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECA
AAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAEC
BAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQ
IECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECA
AAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAEC
BAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQ
IECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECA
AAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAEC
BAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQ
IECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECA
AAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAEC
BAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQ
IECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECA
AAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAEC
BAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQ
IECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECA
AAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAEC
BAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQ
IECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECA
AAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAEC
BAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQ
IECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECA
AAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAEC
BAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQ
IECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECA
AAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAEC
BAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQ
IECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECA
AAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAEC
BAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQ
IECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECA
AAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAEC
BAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQ
IECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECA
AAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAEC
BAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQ
IECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECA
AAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAEC
BAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQ
IECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECA
AAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAEC
BAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQ
IECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECA
AAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAEC
BAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQ
IECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECA
AAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAEC
BAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQ
IECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECA
AAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAEC
BAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQ
IECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECA
AAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAEC
BAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQ
IECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECA
AAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAEC
BAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQ
IECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECA
AAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAEC
BAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQ
IECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECA
AAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAEC
BAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQ
IECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECA
AAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAEC
BAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQ
IECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECA
AAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAEC
BAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQ
IECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECA
AAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAEC
BAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQ
IECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECA
AAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAEC
BAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQ
IECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECA
AAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAEC
BAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQ
IECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECA
AAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAEC
BAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQ
IECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECA
AAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAEC
BAgQIECAAAECBAgQIECAAAECBAgQIECAWx8jNwAACZ1JREFUAAECBAgQIECAAAECBAgQIECAAAEC
BAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQ
IECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECA
AAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAEC
BAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQ
IECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECA
AAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAEC
BAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQ
IECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECA
AAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAEC
BAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQ
IECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECA
AAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAEC
BAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQ
IECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECA
AAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAEC
BAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQ
IECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECA
AAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAEC
BAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQ
IECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECA
AAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAEC
BAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQ
IECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECA
AAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAEC
BAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQ
IECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECA
AAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAEC
BAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQ
IECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECA
AAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAEC
BAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQ
IECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECA
AAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAEC
BAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQ
IECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECA
AAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAEC
BAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQ
IECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECA
AAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAECBAgQIECAAAEC
BAgQIECAAAECBAgQIECAAAECBAgQ2BQEGhnk0KYwUGMkQIAAAQIECBAgQIAAAQIbs8DAxtw5fSNA
gAABAgQIECBAgAABApuKgAB9U7nSxkmAAAECBAgQIECAAAECG7WAAH2jvjw6R4AAAQIECBAgQIAA
AQKbioAAfVO50sZJgAABAgQIECBAgAABAhu1gAB9o748OkeAAAECBAgQIECAAAECm4qAAH1TudLG
SYAAAQIECBAgQIAAAQIbtYAAfaO+PDpHgAABAgQIECBAgAABApuKwP8HNzd17RZoyyQAAAAASUVO
RK5CYII=
```

## 8. Coverage and handoff

This file includes 33 complete merged source/support files, 11 historical proposal-review comments, the original proposal and hard-byte recon, consolidated dispositions, 13 preserved evidence records, the original canary failure and umask reproduction, and one embedded synthetic PNG. Source code is plaintext; the image is the only base64 content. No real terminal screen was included.

The requested output from reviewers is a concrete finding list tied to this merged source and its stated limits, plus the minimum proof required before controlled live input. The Operator's ultimate 24/7 development and business-operation objective remains open.
