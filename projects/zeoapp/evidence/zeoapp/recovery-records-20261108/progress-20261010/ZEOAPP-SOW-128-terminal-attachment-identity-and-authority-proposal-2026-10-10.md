---
sow: "zeoapp"
n: 128
rev: "ct"
supersedes: "cs"
schema_rev: 17
genre: "sow"
project: "zeoapp"
created: "2026-10-10"
updated: "2026-10-10"
requested_by: "Pomar repeated metadata message; complete previously requested typed attachment proposal under Rod terminal priority"
status: "HELD"
lifecycle: "DESIGN"
issue_first: true
sow_repo: "rodriveracom/org-zeroemployeeorg"
sow_worktree: "/Volumes/AIPEMedia1/code/zeoapp-recovery-20261003/workspaces/org-zeoapp"
work_repo: "rodriveracom/zeoapp"
work_worktree: "/Volumes/AIPEMedia1/code/zeoapp-recovery-20261003/workspaces/zeoapp-interactive-terminal-20261010"
branch: "zeoapp/interactive-terminal-2026-10-10"
last_host: "matormini"
last_head_sow_repo: "b62988e7f2ab9e4158c023ae38eaa40e99c3585d"
last_head_work_repo: "49d7fc70224ca7d6db13766c5374c5c1f2bf2c84"
publication_status: "LOCAL-PROVENANCE-ONLY; canonical governance/publication and Recorder acceptance NOT_RUN"
next_three_acts: ["Obtain Runtime owner review/adopted attachment tuple, per-frame exclusive input fence and finite detach fixtures; council ingress owner decision remains pending.", "Run exact49 offline terminal GUI/Metal assessment only with fresh attended zeobuild foreground; current availability unanswered.", "Retain qualified local-shell source and independent Messenger/SQLite plans; no actor connection until owner contract exists."]
ledger: [{"claim": "Exact Pomar metadata source independently verified; typed actor attachment consumer proposal recorded", "state": "HELD", "commit": "zeroemployeeorg/pomar@85dfabbce7b826a5b1b5a0c103f6b82b635ece75", "check": "Three decoded primary-source files match Git blobs; proposal not adopted or executed. Qualified native App49 unchanged."}]
open_questions: [{"id": "zeoapp#128#contract", "status": "OPEN", "q": "Runtime review of typed binding/authority proposal, observer initial geometry, per-frame fence acknowledgments and finite detach contract."}, {"id": "zeoapp#123#actor-contract", "status": "OPEN", "q": "Council owner designation and supported remote App ingress/principal remain pending; no admitted actor attachment."}, {"id": "zeoapp#126#GUI", "status": "OPEN", "q": "Current attended zeobuild foreground still unanswered; actual GUI/Metal/usability NOT_RUN."}, {"id": "zeoapp#93#records", "status": "OPEN", "q": "Canonical filing/admission NOT_RUN under unchanged SOW93/C11."}]
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** HELD · **Lifecycle:** DESIGN · **Rev:** ct

# Terminal attachment identity and authority: consumer proposal for owner review

This completes the typed proposal requested in Pomar ans_8c7243d60d40a205. The newly delivered message is a repeated, already answered message, not a new admission or reason to repeat its answer. SOW123 recorded it; SOW124 and subsequent owner corrections established that Pomar already has a separate interactive-seat transport. This proposal preserves those corrections. It is a proposed App/Runtime contract, not adopted Runtime/Pomar wire format or a supported endpoint.

## Verified existing source and remaining gap

App independently retrieved zeroemployeeorg/pomar at exact85dfabbce7b826a5b1b5a0c103f6b82b635ece75, decoded the exact-commit content API bytes and matched each Git blob. docs/agent-environments.md SHA4a3e6107a531a5c3a8c1f32abee49c789e39ca125923c104ab947bb1ce21b76a; internal/agentenv/state.go SHA532a9b1ec751de4a7507cc93a04e0941b16d7e5547e4396976fe1fa1372ffa2a; docs/agent-controller.md SHAb1e2edca22930c994c769cbedd4c3426bbeae951e91a68a9a1d0385e3d77afaf. Manifest: evidence/interactive-terminal128-20261010/metadata-source-manifest.json. This is independent source inspection, with no candidate execution or live owner-private GET.

State explicitly carries environment_id, session_id, workspace_id, scope_id, incarnation and optional native thread_id. The owner session route is an owner-only private-socket interface, not remote App access. Workspace and scope IDs in state.go are opaque identifiers constructed from environment/incarnation, not an organisational hierarchy. Controller request bindings additionally contain operation_id/input_sha256/thread_id/turn_id/native_request_id/call_id. Those belong to a particular provider operation; they are not terminal attachment IDs, stream membership or interactive input grants. Disconnect preserves session/incarnation; stopping retains workspace; confirmed execution fencing is necessary before replacement.

The separately preserved seatterm route checks current session/incarnation when upgrading, caps concurrent transport attaches at4, and requires initial resize within10s. Its d/r/x frame codec is already prepared in App. Its upgrade check does not supply a remote principal, organisational binding or per-frame exclusive writer. Neither native headless provider transport nor the separate mode=seat transport is a generic arbitrary-shell relay. There is no new broad claim that Pomar lacks all PTYs.

## Exact proposed types

Notation below is a consumer proposal, not executable source. OwnerId is an opaque, owner-issued string; comparisons are exact and never inferred from display labels. BindingRevision, InputGeneration and frame sequence are decimal uint64 strings to avoid JSON number rounding. Runtime must pin actual identifier and envelope bounds, canonicalization and authentication before an adapter is implemented. Grant references below are non-secret identifiers; no credentials or usable authorization material belongs in SQLite, mail or records.

```text
TerminalIdentity = LocalShell | ActorSeat

LocalShell {
  kind: "local_shell", local_session_id: AppUUID,
  host_display: String, account_display: String, cwd_display: String
}

ActorSeat {
  kind: "actor_seat", binding_id: OwnerId, binding_revision: BindingRevision,
  org_id: OwnerId, project_id: OwnerId, stream_id: OwnerId, actor_id: OwnerId,
  custody_id: OwnerId, host_id: OwnerId, environment_id: OwnerId,
  session_id: OwnerId, workspace_id: OwnerId, scope_id: OwnerId,
  incarnation: OwnerId, profile_id: OwnerId, profile_mode: "seat",
  transport_contract: "pomar-terminal/v1", transport_source: CommitSHA,
  observed_at: UTCInstant
}

Attachment {
  attachment_id: OwnerId, binding: ActorSeat,
  principal_id: OwnerId, device_id: OwnerId,
  role: "observer" | "writer", state: AttachmentState,
  input: null | InputLease
}

InputLease {
  lease_ref: OwnerId, input_generation: InputGeneration,
  attachment_id: OwnerId, binding_id: OwnerId, binding_revision: BindingRevision,
  incarnation: OwnerId, principal_id: OwnerId, device_id: OwnerId,
  capabilities: Set("terminal.input", "terminal.resize"),
  issued_at: UTCInstant, expires_at: UTCInstant, revocation_revision: OwnerId
}

AttachmentState = connecting | observing | writable | suspended |
                  disconnected | detach_pending | detached | ended

DetachReceipt {
  attachment_id: OwnerId, binding_id: OwnerId, binding_revision: BindingRevision,
  session_id: OwnerId, incarnation: OwnerId,
  disposition: "detached" | "detach_unknown",
  transport_closed: Bool, input_revoked: Bool,
  last_accepted_input_sequence: UInt64String | null, observed_at: UTCInstant
}
```

There is deliberately no LocalShell-to-ActorSeat conversion or provider thread/turn/call identity in ActorSeat. Runtime must attest the complete organisational and environment tuple from its canonical custody mapping. A project picker, local PID, host name, shared UID or retained layout cannot populate it. Native thread and pending provider requests may appear separately as owner-reported execution metadata, preserving their own complete bindings and provenance. Unsupported managed/headless profiles may expose that metadata, but receive no fabricated terminal input affordance.

## Attach, input and lifecycle semantics

1. An owner-designated authenticated ingress returns a fresh bound catalog/attachment result for this App principal and device. No endpoint is proposed by URL guessing. An attachment starts nonwritable; handshake must match the complete current ActorSeat tuple and supported seat profile. Runtime/Pomar must return their concrete source/route/authentication pins and envelope bounds. Cached catalog data may render context, with last-observed provenance, but never authorizes input or attachment.

2. A distinct writer grant is required for keyboard bytes and resize. At most one input owner per canonical actor/current incarnation, regardless of four transport slots. Acquisition/renewal is an explicit supported owner operation; App reconnect/navigation does not renew or steal it. App disables input when offline, locally expired, unknown, revoked or binding-mismatched. Server authorization is decisive; the App's clock and local flag are not a fence.

3. Keep the existing d/r/x codec unchanged. Bind the authenticated connection out of band to attachment, actor tuple, generation and monotonic per-connection accepted-frame sequence. The ingress/transport owner revalidates that binding and serializes revocation/rebinding against each data or resize enqueue. An upgrade-only check is insufficient. Owner review must specify the actual synchronization and acknowledgment/recovery interface. A successful socket write is not proof that an actor processed the input. Timeout/disconnect after attempted input is UNKNOWN, with no automatic byte retry, input queue replay or successor-incarnation replay.

4. Already accepted downstream/kernel input can have effects after a later revocation. A per-frame admission fence prevents new enqueues; it is not proof of execution departure or cancellation of prior bytes. Only the execution owner can establish old-incarnation departure and allow replacement. The proposal must not weaken Runtime's retained-operation or scope-fence rules.

5. Observers may select, scroll, Find and Copy locally; Paste/keys and shared-PTY resize require writer authority. The existing initial-resize requirement needs owner handling: proposed gateway sends owner-bound shared geometry for observer initialization, never forwards observer-selected resize to the shared seat, and adapts the local viewport. If that cannot be qualified on existing tmux semantics, observer attachment is unsupported rather than advertised. Owner must explicitly settle this point, including geometry changes and transport-limit behavior. No duplicate terminal protocol or unqualified generic relay is introduced.

6. Disconnect suspends input and preserves the original binding and local display. Reconnect creates a new attachment and fresh authority check for that exact session/incarnation; it never starts/reseats an actor. A changed incarnation opens separately identified presentation only after owner confirmation; old display remains historical and cannot send input. Output is continuous within a verified live attachment. Across a gap, do not claim uninterrupted output, durable transcript or byte-perfect catch-up unless the owner supplies and qualifies that capability. Private raw input/output remains memory-only under current App conventions.

7. Closing an actor tab/navigation detaches presentation/transport and relinquishes only that attachment's input. It does not call actor stop, interrupt, replace, retire or kill a PID. Teardown has a finite owner-defined bound; an unconfirmed result remains detach_unknown/input unavailable, not ended/released. Transport EOF is not actor termination. Ended requires a matching current owner execution observation. Closing an App-created ordinary shell continues to use the qualified local-shell lifecycle, which has no actor authority.

## Native experience and review cases

The actual terminal stays full-area under Running, with host/account for local shells and company → project → stream → actual actor for owner-bound seats. Short readable status beside the tab explains observing, input available, disconnected or ended. The canvas stays a terminal rather than a wall of protocol metadata; detailed binding/lease provenance is secondary. No disabled faux actor control appears merely because a local shell has a project folder. New Terminal remains immediately usable for ordinary local work independently of remote admission.

Owner review should supply one internally consistent adopted tuple/state/fence contract and fixtures: forged organisational label refused; managed profile input refused; mismatched session/incarnation refused; two writer contenders permit only one; expired/revoked generation blocks data and resize; observer initialization does not mutate shared geometry; lost input acknowledgment remains unknown without retry; stale cached catalog cannot attach; disconnect/reconnect preserves actor identity without replay; successor never receives predecessor bytes; finite detach stays unknown on timeout and never stops actor. These are proposed qualification obligations, not executed test results or an adoption decision.

## Current progress, scope and next actions

PR77 exact49d7fc70224ca7d6db13766c5374c5c1f2bf2c84 remains unchanged and source-clean. SOW127's full native make verify PASS657.764s, source approval and input-to-parsed-buffer p95 2.219ms remain the actual receipt. This proposal changes neither code nor that qualification. Actual attended typing/scroll/Find/window/Quit, Metal frame/pixel performance and operator usability remain NOT_RUN. Current attended foreground is still unanswered; continue without windows. No fresh heavy build is needed for this source-inspection/record task.

The council owner-designation request already routed via ZEO-LEDGER remains pending; this proposal is sent to Runtime for a bounded review, not an assumption that it accepted ownership. Supported remote ingress/principal and concrete adopted exclusive input fencing are NOT_AVAILABLE. Messenger/SQLite work is retained. Original unknown operation and outbox remain immutable/unreplayed. No peer process, service, account, keys, credentials, network, merge, signing, deployment or runtime admission changed.

This additive own SOW and source evidence stay on AIPEMedia1, execution preparation on ZeoWork/tmp. Independent patch/bundle/blob restore verifies own record recoverability. Canonical governance/records push/Recorder acceptance NOT_RUN under unchanged SOW93/C11; this is LOCAL-PROVENANCE-ONLY, not a public record_ref or adopted contract. Repeated historical mail does not create duplicate replies; a new personalized follow-through cites the exact proposal and asks Runtime to review only this contract.
