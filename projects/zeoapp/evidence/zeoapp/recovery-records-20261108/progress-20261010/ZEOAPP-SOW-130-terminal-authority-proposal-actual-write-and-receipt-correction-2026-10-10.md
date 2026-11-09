---
sow: "zeoapp"
n: 130
rev: "cv"
supersedes: "cu"
schema_rev: 17
genre: "sow"
project: "zeoapp"
created: "2026-10-10"
updated: "2026-10-10"
requested_by: "Runtime SOW135 review: SOW128 NOT CLEARED, actual-write/lineage/receipts/observer/output corrections"
status: "HELD"
lifecycle: "SELF-CORRECTION"
issue_first: true
sow_repo: "rodriveracom/org-zeroemployeeorg"
sow_worktree: "/Volumes/AIPEMedia1/code/zeoapp-recovery-20261003/workspaces/org-zeoapp"
work_repo: "rodriveracom/zeoapp"
work_worktree: "/Volumes/AIPEMedia1/code/zeoapp-recovery-20261003/workspaces/zeoapp-interactive-terminal-20261010"
branch: "zeoapp/interactive-terminal-2026-10-10"
last_host: "matormini"
last_head_sow_repo: "7c13cf6b4f5d1f564efb5b0de265a28622a3ef10"
last_head_work_repo: "49d7fc70224ca7d6db13766c5374c5c1f2bf2c84"
publication_status: "LOCAL-PROVENANCE-ONLY; canonical governance/publication and Recorder acceptance NOT_RUN"
next_three_acts: ["Return immutable corrected proposal revision2 to Runtime; await owner review and adopted schema/source/ingress/input-fence/receipt/teardown pins before any actor adapter.", "Preserve main App74/75/76 during terminal PR77 source integration, rebind journey hashes and qualify/review exact successor; native49 remains historical.", "Run attended terminal GUI/Metal assessment only with current zeobuild foreground attendance; retain Messenger/SQLite plans."]
ledger: [{"claim": "SOW128 not cleared; immutable revision2 addresses all five Runtime correction groups", "state": "HELD", "commit": "rodriveracom/zeoapp@49d7fc70224ca7d6db13766c5374c5c1f2bf2c84", "check": "Record/source-inspection only; remote authority/ACK/observer/finite teardown not adopted or qualified. Existing exact49 native evidence unchanged."}]
open_questions: [{"id": "zeoapp#130#review", "status": "OPEN", "q": "Runtime review of corrected semantic proposal; literal schema/numeric encodings/bounds/routes/control receipts remain unadopted."}, {"id": "zeoapp#123#actor-contract", "status": "OPEN", "q": "Ingress owner designation pending; actual-write fence/durable loss handling/finite detach and output/observer backend unqualified."}, {"id": "zeoapp#129#integration", "status": "OPEN", "q": "DraftPR77 dirty against a5 main; successor source integration/native qualification/exact-head review pending."}, {"id": "zeoapp#126#GUI", "status": "OPEN", "q": "Fresh attended foreground unavailable; GUI/Metal/usability NOT_RUN."}, {"id": "zeoapp#93#records", "status": "OPEN", "q": "Canonical filing/admission NOT_RUN under unchanged SOW93/C11."}]
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** HELD · **Lifecycle:** SELF-CORRECTION · **Rev:** cv

# Attachment authority proposal revision2: actual-write fences and durable owner evidence

This immutable additions-only correction supersedes SOW128's attachment proposal as the current consumer proposal. SOW128 bytes remain unchanged. Runtime ans_c5924dbe3f46b6fb explicitly did NOT CLEAR SOW128 as a complete authority contract. Accepting its useful separation of local shells and actual actor seats is bounded agreement, not whole-contract adoption. This revision addresses all five correction groups; it is returned for owner review, with no adopted wire schema, endpoint, grant or actor attachment. Runtime's LOCAL ONLY SOW135 commit12296226b2498a78d6b36e1a268497650f9f2086, projects/zero-employee/sow/zeo-rt/ZEO-RT-SOW-135-terminal-attachment-authority-review.md SHA967ef704edca947b8511736ffd6f9b87744fef48ee078a322f88c2aca8256def is owner-reported local provenance, not independently filed or a public record_ref.

## 1. Complete authority lineage; no identifier is authentication

Conceptual types below name required semantic coordinates; they do not adopt their literal field names or numeric representation. OwnerAuthorityRef is an immutable non-secret reference which must resolve through the authenticated owner to the complete immutable binding below. Resolution must distinguish confirmed current state from missing/corrupt/stale/unknown state. A mutable catalog row or client-supplied digest is not such a reference.

```text
AuthorityBinding {
  Runtime: (runtime_id, canonical_seat_id, canonical_binding_id, lease_epoch),
  Endpoint: (endpoint_id, endpoint_generation, authenticated_ingress_binding),
  Organisation: (org_id, project_id, stream_id, actor_id, custody_id),
  Provider: (provider_id, host_id, environment_id, provider_session_id,
             incarnation, workspace_id, scope_id, profile_id, actual_mode),
  Revision: binding_revision,
  Principal: (ingress_derived_principal_id, verified_device_binding),
  Capabilities: exact_scoped_attach_and_disclosure_entitlements
}
WriterAuthority {
  authority_ref: OwnerAuthorityRef,
  attachment_id, input_generation, expiring_revocable_writer_entitlement
}
```

Runtime lease epoch, endpoint generation, binding revision, Pomar incarnation and input generation are separate coordinates. Matching visible labels/provider session does not excuse an epoch/endpoint mismatch. The binding must retain exact current provider/session custody as well as canonical organisation/seat identity. Owner-issued Pomar environment/workspace/scope values carry owner provenance; scope is not a stream. Missing canonical org/project/stream/actor mapping remains unavailable. Optional provider thread/turn/native request/call metadata retains its own operation binding and cannot replace any attachment coordinate.

The ingress authenticates the Operator/client and derives its principal, then verifies device binding and existing scoped entitlement. Client IDs, a reference, a hash, shared UID, tailnet membership, a private socket path and an authenticated provider-status boolean do not perform that authentication. Metadata must not be converted into authority by the App.

Preimplementation gate: owners must publish/adopt a versioned schema/source pin, exact numeric/opaque-ID encoding, canonicalization where needed, per-field/envelope bounds, authenticated routes and capability rules. SOW128's proposed decimal uint64 strings and literal names are not implicitly adopted. Until those pins exist, this remains a semantic consumer proposal and the remote adapter is NOT_IMPLEMENTED/NOT_AVAILABLE. The existing d/r/x codec has no new fields or quiet extension.

## 2. Admission AND actual PTY write/resize share the owner fence

SOW128 section3 erroneously specified enqueue-only serialization. Replace it: Pomar must validate exact authority/current generation at both frame admission and each actual PTY write/resize under the authoritative closing/fence ordering coordinated with Runtime. A frame accepted into a queue has not been submitted to the PTY. Queue admission may precede revoke; that does not permit a subsequent old-generation write. Ordered resize is subject to the same generation/fence as input, not a separate unsafe direct path.

Owner state progression is received → closing → fenced, with failures/timeouts staying held/unknown. Runtime durably retains the authorised complete binding; Pomar durably retains the received binding, closing entry and confirmed fence result. Missing/corrupt/unknown reopened state is held, never free or a new input owner. Entering closing blocks new admission and discards queued old frames. Cancellation must be requestable independently of the authority lock held by a blocked actual write. Owner confirmation waits for matching active writer/resize departure and durable fence acceptance; a flag, cancellation request, signal, timeout, detached tab or closed network socket is insufficient.

Cancellation/teardown operates only through the owning transport's supported attach-client cancellation, not App PID discovery, arbitrary input, provider EOF or actor stop/reseat. Owner implementation must establish a finite qualification bound, with unconfirmed cancellation held on expiry. Do not hold an uninterruptible lifecycle lock across the stream or require cancellation to acquire the blocked writer's lock. The exact supported cancellation and durable-state protocol remain Pomar/Runtime owner design and qualification work, not App implementation.

No successor input owner is admitted until the exact writer fence for the original immutable authority/input generation is durably accepted. Disconnect, lease expiry or timeout initiates loss handling; none confirms the fence or releases owner capacity by itself. Reopening fenced state must verify its exact retained binding/receipt; reconnect cannot mint or automatically renew a replacement generation.

SOW128 section4 is narrowed: only bytes actually submitted to PTY/tmux BEFORE a confirmed fence may still have downstream effects. Bytes merely queued must be discarded and cannot enter the PTY after fence confirmation. The fence does not recall prior actual submissions or prove actor consumption, and actor execution departure is a separate stronger fence required before actor replacement. A terminal writer fence cannot authorize execution replacement or resolve the original Runtime unknown operation.

## 3. Explicit receipt semantics; transport ordering is not an acknowledgment

Accepted85 pomar-terminal/v1 has ordered d/r/x frames but no input ACK or explicit sequence field. The App must not derive a supported owner receipt from socket success, FIFO order or its local counter. If owners add an authenticated control/receipt path separate from unchanged binary framing, they must adopt its source/schema, authenticated scope, counter origin/reset/reconnect rules, bounds and retention before it is used. No such path is supplied or assumed here.

Conceptual SubmissionObservation is bound to original authority reference, attachment, input generation, control/fence operation and owner-defined sequence scope. It distinguishes queue_admitted, actually_submitted, partial_or_unknown and refused. Queue admission is not actual submission; actual submission is not actor consumption. Rename SOW128's ambiguous last_accepted_input_sequence to separate queue_admitted_through and actually_submitted_through, each null/unknown without supported matching owner evidence. Short writes retain known partial progress and unknown remainder; they are never automatically retried. The transport cannot safely promise deduplicated terminal effects from a receipt counter alone. No terminal payload or credentials appear in these observations.

Conceptual DetachReceipt must retain original immutable authority reference/full resolution, attachment identity, ORIGINAL input generation, exact fence operation ID, fence status/owner evidence, transport-close observation and exact writer-departure observation. Distinct fields mean distinct facts: transport closed; revoke requested; writer departure confirmed; durable fence accepted. SOW128's input_revoked=true boolean is insufficient and removed as a release criterion. Observer receipts mark input fencing NOT_APPLICABLE rather than inventing a writer generation. Owner control identity and outcome states must be pinned, not client-minted assertions.

A local tab may disappear while detach remains unknown. The owner keeps capacity/uncertainty and refuses a successor input owner until the matching durable fence is accepted. Retained App status/receipt metadata records the pending outcome without journalling terminal content. Transport EOF never marks the actor ended. Ended presentation requires a matching owner execution observation bound to exact Runtime/seat/epoch/endpoint/provider/session/incarnation/custody identity. A teardown timeout preserves actor execution; it does not stop or reseat it.

## 4. Observer/output authority and initial geometry

Withdraw SOW128's proposed observer initialization using current owner geometry as an apparent workaround. Equal dimensions still perform a PTY/geometry operation. Accepted85's four attachment slots, mandatory first resize and fixed tmux attach do not implement a read-only backend. Its first input-capable attachment remains exclusive; observers are UNSUPPORTED unless Pomar enforces and qualifies an actual read-only path. A local UI flag or absence of a keyboard handler cannot create that backend guarantee.

Initial geometry needs separately authorised, fenced geometry ownership or qualification that an actual read-only attachment does not mutate shared actor geometry. Geometry lease/generation remains separate from Runtime lease epoch/input generation. No observer forwards data or resize, including initial resize, merely because the App calls it observation. Local viewport adaptation is independent. If no qualified observer path exists, show no observer attachment affordance and do not start its tmux client. Reuse the existing owner path when admitted, not a duplicate relay or messaging service.

Output needs its own scoped observation/disclosure entitlement bound to authenticated principal/device, exact authority/attachment and current owner revoke state. An observer label or cached catalog row grants no output. Owners must bound output buffering/submission and revalidate disclosure during each bounded output submission under their revocation ordering, without an indefinite lock across the stream. Paused disclosure followed by revoke must emit no subsequent newly authorised output. Already disclosed/submitted output cannot be recalled. Historical local display stays clearly historical and cannot renew disclosure/input authority on reconnect. Output gap recovery/sequence semantics remain unsupported unless owner-pinned; no automatic durable terminal transcript is introduced.

## 5. Controlled qualification cases, including positive paths

These are owner-reviewed requirements, NOT executed App tests or a qualification claim:

- Matching current authenticated seat/epoch/endpoint/provider/incarnation and valid writer/geometry entitlements: ordered normal input and resize actually reach the dedicated PTY, owner observations distinguish admission/submission, finite detach confirms matching durable fence, and the actor survives. Source presence or tests of framing alone do not prove this path.
- Labels/provider session unchanged, but Runtime lease epoch or endpoint generation differs: refuse attachment/input/resize and do not disclose output under the stale tuple. Missing canonical stream/custody/profile/headless-mode mappings also remain unavailable.
- Pause queued data/resize before pump submission, enter closing and confirm fence first: zero subsequent old-generation actual writes or resize; queues discarded, no successor until durable fence acceptance. Include a valid resumed/new-owner path only after confirmed old fence.
- Pause an actual write while authority is held; observe independent revoke/cancellation entry promptly. Confirmation cannot precede exact old writer departure. Prove cancellation does not await the blocked writer lock; exercise blocked/short writes, ordered resize, child timeout and partial/unknown outcomes without retry.
- Reopen durable received/closing/fenced state and separately missing/corrupt state; unknown state remains held. Lose an ACK/control response and reconnect: recover the original owner evidence in its original scope without replay or automatic successor/capacity release. Prove actual counter/reset/reconnect scope only after its control protocol is adopted.
- Qualify finite post-SIGKILL child handling with owner-owned test children. Accepted85 session.go has an unconditional child receive after SIGKILL; finite drain deadlines do not bound that receive. Until Pomar repairs and qualifies it, writer-departure/teardown confirmation remains unqualified. A confirmed signal alone is not a child departure receipt.
- If observer support is implemented, prove backend data/resize refusal, authorised or actually nonmutating initial geometry and scoped valid output. Pause output disclosure, revoke its entitlement, then resume: no subsequent forbidden disclosure; already delivered bytes are historical. Denial-only tests cannot qualify the valid output path.
- Detach timeout: local tab may close, original owner capacity/uncertainty remains held, no successor input owner, actor survives. Transport EOF does not set ended. A positive matching execution-ended observation may set ended only for its exact original execution identity.

## Current evidence and next work

App independently rechecked retained exact85 session.go (SHA0895a677f193473e9949d22a25cecc9b8bcdbd26278d71995fd13a8bef325411), route.go and frame.go against its prior exact-commit Git-blob manifest. The unbounded receive after SIGKILL is present in the inspected source; no candidate code/owner-private GET/foreign operation was run. Runtime reports its independent inspection of fc29640b lifecycle/geometry and sameProviderFence lineage; that code was not independently requalified by App in this correction. Exact fc is local-only and unavailable through the attempted public source lookup/local original-checkout object read; that read limitation does not invalidate owner evidence or authorize a fallback source. This correction relies on the precise owner review for RT lineage, not invented live authority.

Existing App49 nativePASS/source approval remains unchanged and historical to that source. PR77 remains draft; current maina5e46c3 contains merged App74/75/76 and GitHub reports dirty integration as SOW129 records. Source integration must preserve that existing work and requalify/review the exact successor. Actual terminal GUI/Metal pixels/usability still await current attended zeobuild foreground; continue without windows. No new build or foreground reservation is needed for this record-only correction. Independent Messenger/SQLite plans remain retained; remote actor ingress/canonical binding/writer implementation/receipt schema/observer path are NOT_AVAILABLE or unqualified, with no App adapter launched.

Return this immutable correction to Runtime as the answer to its one review ask, and give Pomar the relevant corrected boundary without a duplicate implementation/owner request. Existing council ingress-owner designation stays pending; no new council request. Original unknown Runtime operation and outbox stay immutable/unreplayed. No source, host/service/account, credentials, foreign process, actor admission, grant, merge, signing or deployment changed. Records/evidence/backups AIPEMedia1; preparation ZeoWork/tmp; own patch/bundle/independent blob restoration verifies preservation. Canonical governance/push/Recorder acceptance NOT_RUN under SOW93/C11, LOCAL-PROVENANCE-ONLY rather than a public record_ref.
