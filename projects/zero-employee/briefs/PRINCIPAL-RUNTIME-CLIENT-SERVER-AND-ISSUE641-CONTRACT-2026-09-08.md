# Runtime counterpart for issue 641: remote operation and the operator's plan

**Created:** 2026-09-08 · **Last-updated:** 2026-09-08 · **Status:** FINDING / proposed implementation contract

Principal zeo-runtime. Requested by the Operator: zeo-app runs on the client Mac, while zeo-runtime runs on matormini; prepare the runtime side of [issue 641](https://github.com/rodriveracom/org-zeroemployeeorg/issues/641). This is a source-grounded architecture and interface handoff, not a claim that remote connectivity or shift planning is implemented. App Principal owns native experience; runtime Principal owns the durable operations and remote boundary. No other actor's files were edited.

## 1. Correction to the preceding recon

This record supersedes the proposed default navigation and first-release sequencing in sections 4 and 6 of `PRINCIPAL-ZEO-APP-PORTFOLIO-PROVISIONING-RECON-2026-09-08.md`. Its source findings, board collision, provenance rules and app-only operating requirement remain valid.

Issue 641's shift briefing makes Today the operator's proposed and ratified production plan. Portfolio, progress, artifacts and consoles are available for deliberate inspection in the work context; they are not competing default destinations. Rod may leave an expert inspection console open as long as useful. Availability governs unsolicited presentation, not whether Rod can inspect work on demand.

Preserve the commissioned first proof: one real meeting or dictated requirement becomes a reviewed `app/README.md` change and a receipted GitHub PR. It becomes the first real item on a ratified plan. QuackTutorial provisioning and interactive-console acceptance remain required for Rod's terminal independence, but do not displace that proof or expand it into a general calendar product. Today with fabricated demonstration rows does not satisfy the proof.

Source custody: issue641 was read through authenticated GitHub CLI and had no comments at capture. Both linked attachment URLs returned 404 through the web tool and ordinary HTTPS. The app Principal's local copies were found, read in full and preserved by exact bytes under `projects/zero-employee/evidence/issue641-runtime-boundary-20260908/`. They were untracked in that worktree at first inspection; equality with a downloaded GitHub attachment is not established. The issue body independently confirms the central shift/plan/calendar requirements. Its preservation record includes the original body and local-copy digests, without claiming a remote attachment verification.

## 2. Deployment model: one product, a native client and a standing server

One app is the operator's experience. It does not require one process, one machine, or copying the organization onto the client. The recommended model is a native client with local capabilities, connected to a standing runtime service on matormini.

```mermaid
flowchart LR
  C[Client Mac: capture, native surfaces, inspection, private cache]
  G[Authenticated operator gateway]
  R[Matormini: durable work, plans, authority and effects]
  X[Actors, tmux, worktrees and provider credentials]
  C <-->|Versioned commands, projections and events| G
  G <--> R
  R <--> X
```

| Client Mac owns | Runtime host owns |
| --- | --- |
| Recording, local speech/transcription and capture permissions | Admitted transcripts/interpretations and durable work links |
| SwiftUI layout, accessibility, text/voice interactions and draft edits | Plan compilation, authority, decisions, scheduling and effect reconciliation |
| Private last-good cache and resumable draft/upload state | Canonical journals and versioned projections |
| Pairing credential for this client, held in its platform store | Acting-seat/provider/GitHub credentials and host-local runtime bundles |
| Rendering allowed console streams and artifact previews | Actor incarnation, tmux socket/pane, worktree allocation and lifecycle |
| Showing connection/version state and presentation acknowledgements | Global operator calendar constraints, delivery decisions and audit receipts |

Closing or sleeping the client must leave authorized runtime work running. The client is not a scheduler or a second authority owner. Offline capture/drafts may continue locally; approval/submission is not silently executed later against changed work. A cached plan is marked with its last observation and connectivity. A disconnected client cannot promise fresh operational readiness.

Every filesystem reference has a location: client capture source, runtime workspace, or transferable artifact ID. The Mac cannot pass `/Users/...` to matormini and expect the same file. Upload selected transcript/artifact bytes with consent, bounded size, digest and resumable operation identity; the runtime returns an artifact identity and receipt. Keep raw recordings local unless a separate explicit retention/transfer policy authorizes them. Existing meeting admission already takes transcript text, not an arbitrary server-readable client path.

## 3. Current runtime boundary and the remote gap

Source ground is merged `77f776f4801d9d6b530141609a1e80cb9faaea24` and pending PR97 `24dc046489f93c73a528ae8ac5b1fca3ae33e46f`. The merged console Swift bytes are also at app head `785a305`.

- `internal/service/api.go:52–78` opens `<runtime-root>/service/zeo.sock` with mode 0600. `serveConn` accepts one length-prefixed JSON request per connection, uses same-UID verification and closes after responding. There is no remote listener or event subscription in that interface.
- `internal/service/peer_darwin.go:13` checks the kernel peer UID. The merged API also obtains kernel peer identity for console and terminal calls. These observations identify a process on matormini, not a remote human or client device.
- `app/ZEOPlayground/OperatorConsole.swift`, `ConsoleSocket.call`, opens AF_UNIX and checks `getpeereid`. Choosing a local runtime folder cannot reach a service on another Mac.
- Terminal activation binds an exact local child process. Forwarding a request through SSH changes the peer to the bridge process. Do not weaken child admission or pretend the bridge is the actor to make it pass.
- `internal/service/document_change.go:12` already obtains the GitHub App key through the runtime's Keychain and executes/reconciles the bounded PR operation. This custody belongs on matormini.
- `internal/service/coordinator.go` dispatches meeting, document-change, lifecycle and attention methods. Many are privileged host-local operations. Network authentication alone cannot safely make this dispatcher a general remote endpoint.

Add a dedicated operator gateway with an allow-listed, typed API. Device authentication resolves server-side to an enrolled operator principal, allowed organizations/projects and permitted actions; a client-supplied operator ID is never the proof. Revocation is checked on each action and invalidates active subscriptions. Unknown methods, unmapped resources and unsupported capabilities refuse before reading or mutating their target.

Keep the host-local control socket private. Exclude child activation/redemption, debug methods, arbitrary paths/commands, global credential changes and raw lifecycle-control passthrough from the public gateway. Expose high-level requests whose server handler invokes the existing admission and effect machinery under current authority. Read-only calls also require scope checks.

### Transport disposition

For the first Operator deployment, prefer an app-managed authenticated SSH command channel to a dedicated gateway executable, with pinned host identity and an explicitly enrolled device credential. No interactive terminal, shell prompt or manual tunnel is part of Rod's normal experience. Messages travel over stdio using a bounded versioned protocol; SSH connection lifetime does not own actor lifetime.

This is a proposed implementation choice, not installed infrastructure. A raw Unix-socket forward with the operator's unrestricted shell key is not the required gateway. The key must invoke only the gateway and its server-selected device identity. Prohibit arbitrary command selection, PTY, agent/X11 forwarding and extra port forwarding; do not trust environment variables supplied by the client as identity. OpenSSH documents that `ForceCommand` alone does not restrict forwarding, so these controls require separate configuration. [OpenSSH sshd_config](https://man.openbsd.org/sshd_config#ForceCommand).

An HTTPS/TLS gateway with enrolled-device authentication is an alternative deployment adapter for a consumer product. Keep transport behind the same typed client interface; do not make SSH flags or Unix paths part of Today or project models. Same-machine development can use a local adapter, but a local socket fixture is not evidence of the two-Mac product. Current operator entitlements are not proof of App Store sandbox suitability; consumer packaging/transport qualification is a separate concrete deployment decision.

No SSH service, authorized key, firewall rule, network listener or certificate was changed by this recon. Host address selection and first pairing are setup; host identity changes require a visible re-pairing decision rather than silent trust-on-reconnect.

## 4. Shared app/runtime contract to freeze before parallel implementation

The names below describe proposed operations; they are not advertised as existing commands. App should consume typed models with a transport interface; runtime should publish schemas and golden request/response fixtures. One correlated operation should be traceable from the user's action to durable work and the result.

| Contract | Required semantics and current reusable source |
| --- | --- |
| Connection handshake | Server identity/build, protocol version range, operator/device identity, allowed orgs, capabilities, server time and event epoch. Reject incompatible commands while preserving readable cached state |
| Work/progress snapshot | Stable organization/project/work IDs, source and revision, last result, observed activity, remaining acceptance conditions, blocker, next checkpoint and freshness; reuse board logic after fixing project-name joins |
| Meeting intake | Selected bytes/digest, consent/retention and source evidence; acknowledged durable artifact. Reuse `meeting.artifact.admit`, interpretations and action decisions |
| Today plan snapshot | Operator-scoped plan/revision/input digest, proposed/ratified/stale/closed state, ordered decision points, recommendation/consequence, meaningful time range, availability/policy revisions, explicit overflow/holds and next needed window |
| Ratify/correct/defer | Exact plan and decision revisions; distinguish plan ratification from authorizing each external effect. Corrections are durable instructions with scope; retries return the same receipt |
| Work action | Work/decision/proposal ID, viewed revision and evidence digest, action, idempotency key; current server-side authority before an effect; reuse existing content-bound document-change authorization/submission |
| Operation status | Accepted, running, needs input, held, failed, ambiguous/reconciling or terminal receipt; request timeout is not failure or permission to resubmit |
| Change feed | Scoped event cursor, monotonic sequence within a server epoch, source revision and snapshot fallback after cursor expiry. Disconnect does not cancel durable work; actual cancellation is an explicit command |
| Presentation eligibility | Server-produced time/policy eligibility distinct from durable readiness; display acknowledgement and measured engagement do not establish decision or acceptance |
| Inspection/provisioning | Open project or exact admitted console through capabilities; expose host-neutral IDs. Interactive input has its own sequence/acknowledgement and no blind replay |

The existing `request_id` is correlation, not a general durable idempotency key. Add a persisted operation identity scoped to authenticated principal and command; bind it to canonical payload digest. Reusing a key for a different payload must refuse. For an uncertain network result, query the original operation; the effect journal reconciles provider state before any retry. The existing document-change kernel already separates proposal correction from retry and binds reviewed content; preserve it rather than placing a second approval mechanism in Swift.

Remote fixtures must cover dropped reply after commit, repeated payload/key, changed payload under the same key, expired/revoked device, cross-org resource IDs, client clock drift, server restart/event epoch change, bounded buffering/slow clients, disconnected capture, and unsupported protocol/capability. Two clients must not ratify conflicting revisions or duplicate an effect. Do not persist reusable secrets or raw private content in client logs or diagnostic exports.

## 5. Runtime dispositions for the shift-model decisions

These dispositions narrow the runtime implementation and identify remaining product choices without asking Rod to administer a planner.

1. **Durable model.** Add OperatorAvailability, AttentionPolicy, DecisionPoint, OrganizationPlan, OperatorPlan, PlanRatification, PlanCorrection and PresentationReceipt as versioned records. Preserve work identity through capture, execution and review. Plans and projections do not mint authority.
2. **Constraint model.** The drum is the operator's agreed windows; the buffer contains prepared, evidence-complete decisions; the rope bounds additional work that would create human demand beyond capacity. Existing recurring loop triggers and attention TTLs do not implement this model.
3. **Calendar authority.** Define a common availability-input contract supporting declared windows and authorized calendar free/busy. Neither empty calendar space nor missing calendar data grants working availability. No Google access is assumed. Until a calendar source is authorized, consume explicit agreed availability for the first proof. External appointments/rest are constraints and are never moved by plan compilation. Conflicting constraints hold/replan visibly.
4. **One operator across organizations.** Compile per-org ready decision points into one operator allocation using a versioned deterministic policy and stable tie-breaking. Serialize plan revision/ratification across devices. Reserve coherent engagement intervals, not arbitrary fragments; no overlapping human slots. Preserve each organization's data and authority scope.
5. **Attention/rest policy.** Default: ordinary material waits for its window; BRIEFING appears at shift boundaries. Only named allowed classes may cross a window; rest has an empty exception allow-list until the operator explicitly authorizes a named class. A quota forecast is not automatically an emergency. Preparation can continue without presentation. Both server delivery and client notification delivery enforce the current policy; expired eligibility cannot wake the operator later.
6. **Plan projection.** Reuse the current briefing purpose for a typed shift plan where compatible; do not silently extend an old six-kind draft into a new runtime enum. The corpus has surface-language proposals, but the inspected Go runtime has no implemented shift-plan or general SurfaceSpec compiler. App and runtime must align the accepted schema before code claims conformance.
7. **Meeting intake.** Confirm/correct understanding first; schedule the resulting prepared decision automatically. Plan ratification approves attention placement, not every suggested action. Keep Observation → Understanding → Instruction → Authorized effect distinct. Existing corrected first-proof speech/text consequence-confirmation rules still apply.
8. **Summon/corrections.** Local voice produces a draft instruction linked to the displayed work/plan revision. Server persists confirmed corrections and recompiles. “Never ask again” is an explicit scoped policy answer, not a model-inferred permission to execute or suppress a required authorization forever; materially changed scope must surface honestly.
9. **Shutdown.** Persist what continues under authority, what is held, next needed time, policy/revision and unresolved uncertainty. Say “Nothing needs you until…” only when the known plan supports it and its exception policy is explicit. Disconnected/stale scheduling cannot support an unconditional new promise. Missed windows preserve work and record hold/replan, never approval or invisible rollover.
10. **Cadence and first Today.** Rod's daily multi-org windows and David's weekly shift use the same planner and contract. Operator inspection adds capabilities beneath Show details; consumer profile exposes no console. The first Today contains the real meeting-to-README decision, not fixture task rows. Optimize completed useful outcomes within available attention; decision counts remain diagnostic, not a target to inflate.

Determinism requires the exact input revisions, availability/timezone, policy version and explicit evaluation time. Resolve ambiguous/nonexistent daylight-saving times, insufficient time for a coherent review, zero windows, not-ready work, simultaneous deadlines and exhausted capacity explicitly. A pure planner returns scheduled points plus named unallocated reasons. A separate journaled effect applies the plan; polling does not silently rewrite a ratified plan. Changed evidence invalidates affected decisions and names why review is needed again.

## 6. Runtime work packages and the preserved first proof

| Runtime package | App counterpart | Acceptance |
| --- | --- | --- |
| R1: remote gateway and contract | Connection/pairing adapter, error states, private cache | Actual client Mac to matormini authenticated read/action/reconnect; revoked and cross-org requests refuse; no raw control-socket exposure |
| R2: plan and attention kernel | Today briefing/ratification, scoped correction, quiet/shutdown state | Deterministic plan; no overlapping org allocations; rest/window negative tests; stale ratification refuses; durable correction suppresses matching next occurrence |
| R3: first-proof adapter | Capture → understanding → actual change review → Submit for review | Real transcript reaches matormini, reviewed `app/README.md` proposal occupies the agreed window, one authorized PR is read back; a lost response reconciles |
| R4: inspection and project operation | Work details, portfolio discovery, actor/console view | Progress and evidence available on demand; namespaced board joins; QuackTutorial opens through one runtime operation; interactive console qualification remains explicit |
| R5: sustained operation | Account attention, handover, recovery and reporting | Pending PR97 capacity/delivery integration, actor continuation while client closed, stale quota handled, no unauthorized rest interruption |

R1 and the bounded R2/R3 first proof form the immediate common integration seam. It is unnecessary to finish general calendar ingestion or every organization adapter before the first proof. R4/R5 retain the full operator-only-app objective. Existing merged work and PR97 are carried forward, not restarted. App Principal should implement against the versioned contract and explicit missing-capability states; neither fixtures nor a diagram certify live server readiness.

Runtime fixtures: one real Operator day with multiple organizations, one David week with one shift, plus a second Prof Rod editorial artifact reusing the first proof's lifecycle. Acceptance must include app-close runtime continuity, cross-machine artifact transfer, changed proposal rejection, exactly one observed PR after reconnect, no spontaneous surface/focus replacement, and no presentation during rest by default. Real provider login and two-host transport evidence remain required; same-host Unix tests are insufficient.

## 7. Metrics, delivery and remaining evidence

Record plan proposal/ratification timestamps, decision queue age at opening, readiness before a window, operator corrections with reasons, permitted/forbidden interruptions, durable-answer reuse, explicit holds, terminal departures and accepted outcomes. Collect raw per-shift evidence immediately; publish aggregate shift metrics only after ten ratified shifts per issue641. Separate measured engagement from estimates and device connectivity; silence is not completion. Never optimize time in app or decisions per hour at the expense of useful outcomes or rest.

The runtime handoff consists of this flat Markdown contract, preserved source briefs/issue provenance, the earlier source-grounded recon and companion SOW02. It reconciles the required constraint model, production-plan model, first-proof projection, intake, plain-language attention/rest policy, fixture requirements, metric definitions and non-goals. Those are specifications here; executed planner, gateway and first-proof fixtures do not yet exist.

The architecture is client-server with useful local client behavior. It is not a second durable scheduler on the laptop, a shell-key tunnel exposed as an API, a general calendar app, or a persistent chat/dashboard home. The app can present one coherent relationship while matormini continues to own execution. No network service or actor was started and no project or provider secret was copied by this filing.
