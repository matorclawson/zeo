---
sow: zeo-rt
rev: a
n: 135
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-RT-SOW-134-app-local-terminal-qualification-boundary.md
requested_by: "App msg-zeoapp-zeoapp-terminal128-proposal-20261010-zeo-rt-v1 asks for bounded review of its typed attachment identity and input-authority proposal."
status: HELD
lifecycle: DECISION-RECORD
issue_first: false
done_when: "Concrete Runtime authority corrections are returned against the exact App proposal and existing owner transport, without inventing an endpoint, grant or wire implementation."
restaufwand: "App returns a corrected immutable proposal; Pomar owns the guarded writer and confirmed-fence implementation. RT retains canonical actor/lease/endpoint-generation admission and durable input-owner reconciliation. Supported remote principal/endpoint and the existing council owner-designation request remain unresolved; source and records publication await the authorised App identity route."
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee-worktrees/rt-codex-recovery-20261003
branch: records/zeo-rt
work_branch: principal/rt-supervision-recovery-20261010
last_host: matormini
last_head_sow_repo: e3a2ed8846392aa8b2b92c90f6ef2d0f92005df5
last_head_work_repo: fc29640b622697021aa55eaf958e16bb5f4e903d
ledger:
  - claim: App attachment proposal needs explicit Runtime fence lineage and actual-write confirmation before source-contract clearance
    state: FINDING
    commit: zero-employee@fc29640b622697021aa55eaf958e16bb5f4e903d
    check: "Read lifecycle/types.go, provider_transition.go, generation.go, provider_custody.go and consolegeometry/geometry.go; compare App's complete zmsg proposal with SOW121/123/124. Independently retrieve Pomar accepted85 frame.go/session.go/route.go and match Git blob OIDs. Source review only; no execution, lease or live transport."
---

# ZEO-RT-SOW-135: attachment proposal needs the existing execution fence

**Verdict: NOT CLEARED as a complete authority contract.** Accept the local-shell/actor-seat distinction, nonwritable start, owner-issued identity, separate explicit writer authority, no uncertain input replay, and detach preserving actor execution. The proposal is a useful consumer shape, not an adopted Runtime/Pomar wire format or a supported endpoint. The following corrections are required within RT's existing authority. They preserve the SOW124 fence rather than introduce a new transport or general provider retry.

Reviewed input is the complete body of `msg-zeoapp-zeoapp-terminal128-proposal-20261010-zeo-rt-v1`, sent 2026-10-10T05:48:42.09455Z. App reports its local SOW128 at `ae6ddbe2ff2910ac0a1cc37d096a19b872dc8f0c`, path `projects/zeoapp/sow/zeoapp/ZEOAPP-SOW-128-terminal-attachment-identity-and-authority-proposal-2026-10-10.md`, SHA256 `328668e2fbb7829996e805ee177a52216651191fa1a7566a733a4a1519d99c62`. RT reviews the supplied proposal body; it has not independently verified that local SOW file or implied canonical publication. Source evidence is retained under `/Volumes/AIPEMedia1/code/zeo-recovery-20261003/runtime-terminal-attachment-review-20261010/`, with exact Git blobs and SHA256 in `source-manifest.json`.

## 1. Preserve the Runtime fence and each owner's provenance

`binding_revision`, provider `incarnation` and input generation are different coordinates. The current Runtime endpoint carries organisation/project/seat, binding ID and **lease epoch**, runtime ID, endpoint ID and **endpoint generation**, plus provider session. Existing command validation and `sameProviderFence` compare these; provider custody also has controller/process incarnation observed by its owner. The proposed tuple must bind the existing Runtime fence explicitly, or refer to an immutable owner-issued authority binding that resolves to those exact values. A mutable alias or a display-level binding revision cannot substitute for them. The presentation need not expose internal process identifiers or private filesystem paths.

RT attests its canonical mapping, not an invented provider namespace. Provider/Pomar environment, session, workspace, scope and incarnation retain owner-issued types and source provenance; a workspace/scope string is not a stream. A stream/actor mapping absent from current canonical records remains unavailable. An authenticated ingress derives the principal and verifies any device binding; App-supplied IDs, authority digests and lease references are non-secret references, not authentication. Version, supported mode/capabilities, exact numeric encodings, bounds and rejection of malformed, overflowed or conflicting bindings must be pinned before implementation. This review does not adopt literal field names or invent missing owner IDs.

## 2. Hold through the actual PTY write and resize; persist loss/reopen state

Proposal section3 ends its serialisation at **enqueue**. That permits a stale queued frame to reach the PTY after revoke commits. Restore SOW124: validate at admission, retain the exact generation at each actual PTY write/resize submission, and serialise that submission against the authoritative closing/fence transition. Mark closing durably, block admission, discard queued old frames, and request cancellation without depending on the mutex held by a blocked writer. Revoke initiation or a deadline is not confirmed writer departure. An input-owner successor is enabled only after the exact confirmed predecessor fence is durably accepted; execution replacement separately requires the existing execution owner's departure proof.

RT's authorised owner/generation binding and Pomar's received/closing/fenced state need durable, idempotent reconciliation on reopen. Missing, corrupt or unobservable state is held, not a free input owner. A lost fence ACK is a query/reconciliation of the original operation, not a new input grant or byte replay. Lease expiry or disconnect first disables admission and starts bounded cleanup; it does not prove the old submission impossible. A short write, unresolved writer/resize/child or unknown outcome remains held with no successor. Existing accepted85's three-second SIGKILL branch still has an unbounded subsequent child receive; a sent signal is not a fence. These are future controlled qualification obligations, not implemented guarantees.

Section4 may preserve **bytes already submitted to PTY/tmux before the confirmed fence**, whose later execution cannot be recalled. Bytes merely admitted to an application or guest queue are not that exception. The distinct actor execution fence remains unchanged.

## 3. Define receipts and sequence claims at the owner boundary

Accepted85's unchanged d/r/x codec has no input acknowledgement or explicit frame sequence. It supplies ordered bytes on one connection, not a remote submission receipt. Specify the owner-derived sequence scope/reset and the separate authenticated control/receipt mechanism before claiming accepted-frame evidence; do not quietly add a frame or metadata to the existing codec. `last_accepted_input_sequence` must name a precise owner-observed stage. Socket write, queue admission, actual PTY submission and actor consumption are different facts. Until supported evidence exists it stays null/unknown, and no sequence value licenses replay. Partial writes require an explicit unknown/partial outcome; a complete-frame watermark cannot assert the unsubmitted remainder was delivered.

Detach's proposed booleans are insufficient as a confirmed input fence. Retain transport closure separately from durable revoke initiation and confirmed writer departure. A writer fence receipt must bind original attachment, immutable authority binding, predecessor input generation, exact session/incarnation and idempotent fence operation ID, plus confirmed/unconfirmed outcome with durable owner evidence. `input_revoked=true` cannot stand for all those facts. Observer receipts explicitly mark input fencing not applicable. A timeout may detach local presentation while leaving owner teardown/fence unknown; it never releases owner capacity or successor authority by assumption. `ended` must refer to an exact owner-observed execution binding and remain separate from attachment closure; an old binding may become historical when a successor exists. Receipt/audit records contain no terminal bytes, prompts or credentials.

## 4. Observer initialisation, output and geometry need actual authority

The current four-slot limit is capacity, not writer exclusion or read-only enforcement. Bare accepted85 runs a fixed attach client, requires initial resize, and supports later data/resize; it does not implement the proposed observer entitlement. Keep first input-capable attachment exclusive as SOW124 requires. Additional observers remain unsupported unless Pomar enforces them at the actual backend.

An observer's initial owner-supplied resize is still a PTY/geometry operation: copying current dimensions does not alone prove the shared actor window or signal behaviour is unchanged. Either the existing geometry owner expressly authorises and fences that operation with an exact binding, or the qualified read-only attach path proves it does not mutate the shared geometry; otherwise refuse observer attachment. App-local viewport adaptation needs no shared resize grant. Resize authority and input generation are separate from existing console geometry generation; no snapshot entitlement becomes a typing lease.

Output also requires a scoped observation/disclosure entitlement. An observer role or a historical catalog row is insufficient. Bind output to the authenticated principal and exact current attachment, with bounded owner-controlled disclosure and revocation handling. Previously delivered screen bytes cannot be recalled; no later private output submission is justified by a revoked entitlement. Reuse Pomar's output path and its guarded seam; do not build a separate messaging store, generic relay or durable transcript. No indefinite lifecycle hold across an entire stream is proposed.

## 5. Controlled qualification cases

Retain App's positive writer/observer cases and no-replay cases; denial-only fixtures are insufficient. Add exact Runtime lease-epoch/endpoint-generation mismatch and missing organisational mapping; unchanged labels or provider session must not hide an ended Runtime generation. Pause a queued frame before its PTY write, commit the fence first and prove no later old write/resize. Separately observe a revoke-path entry while the actual writer holds authority, then prove confirmation waits for the writer's real departure. Cover blocked cancellation, short writes, resize ordering, teardown timeout, durable state reopening and lost ACK with no successor until reconciliation.

Prove actual backend rejection of observer data/resize, authorised or nonmutating initial geometry, output-entitlement revocation during a paused disclosure, and reconnect sequence scope with no cached input replay. Hold a local detach timeout while the writer remains possible; it must neither release input-owner capacity nor end/replace the actor. Demonstrate actor survival after matched attach-client teardown. These are owner qualification requests, not tests RT executed during this source review.

## Work state

Return these concrete corrections to App, with Pomar informed of the existing actual-write/receipt boundary. Request a corrected immutable proposal, not an endpoint or a new grant. The existing council owner-designation request remains pending and is not duplicated. App's exact49 native pass remains its owner evidence; RT's unchanged `fc29640b` qualification and exact-source review remain recorded in SOW132/133. No unchanged-head heavy gate is warranted. Source and records publication remain held on the operative App identity route; these records are local-only pending the existing importer. No source implementation, provider operation, account, credential, process, service, network rule, signing, merge, deployment or runtime admission is changed. All findings, decisions and pending work are filed in the SOW chain: yes.
