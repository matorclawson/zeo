**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** FINDING

# Accepted demand adapter design — Rev 1

Bounded design support by vendor_recon for Master integration. This document proposes interfaces and implementation cuts; it does not activate staffing, grant authority, or claim runtime PASS. No tests, builds, source edits or live mutations were performed for this review. Root owns filing and commit; implementation ownership remains with Master.

## Ground and limits

Reviewed production caller baseline: zero-employee `a0276e140b2000fce56f9f4e5765e216848d8567`, in `/Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoapp-repo2`. References below are relative to that product commit unless explicitly qualified. During final filing, this worktree advanced to `e67c105247e7076c20c63c45024277488a4562d7`. Its diff from a027 adds only six files: authoritygate implementation/tests, domain/project_scope implementation/tests and organization/scope_index implementation/tests. Existing caller bytes cited here are unchanged. The new `domain.ProjectScope` at e67c105 `internal/domain/project_scope.go:19` should be reused rather than duplicated. Scope is identity, not authorization.

Governing design: `briefs/ZEO-STAFFING-IDENTITY-AND-ADMISSION-DESIGN-REV-4-2026-09-11.md`: accepted command and one intake authority at lines 58–60; separate staffing commit at 66; gate/revalidation at 70–79; dispatch/effect limits at 99–101; crash/race and migration requirements at 109–111; scope mapping at 122; writer ownership and observational validation at 135–139; actual-effect qualification at 152–156. Read together with `AUTHORITY-WRITER-INVENTORY-REV-1.md` and `ADMISSION-COMMIT-INTERFACES-REV-1.md` in this evidence directory. These are contracts and supporting findings, not evidence that the adapter already exists.

## Real production chain and concrete defects to close

| Boundary | Current source evidence | Required consequence |
| --- | --- | --- |
| Remote operation admission | `internal/service/operator.go:19` decodes the trusted-host GatewayRequest; backend closure at 26 reaches `operator.Store.Handle` at 38. `internal/operator/store.go:340` enters transaction at 346; method classification is at 511. | New methods must be recognized by this classifier, backend routing and service decoding. An exported outcomes helper alone is not a wired adapter. Preserve strict duplicate-key, unknown-field and trailing-value refusal in `operator.Decode` at 542. |
| Capture versus acceptance | `internal/operator/store.go:521` classifies meeting.import as intake; 523 classifies meeting.decide as decide; 531 classifies writing.commit, asset.put and capture.file as intake. `internal/service/operator.go:86` imports; 101 calls AdmitTranscript. `internal/service/operator_writing.go:92` calls writing Commit at 98. | Import, interpretation proposals, ordinary writing edits and captures remain nonexecutable. Accepted demand requires an explicit authorized decision, not any intake-capable operation or a changed source digest. |
| Existing accepted outcome producer | `internal/service/operator.go:111` handles meeting.decide; checks source artifact at 123, binding at 126, derives DecisionID from gateway operation at 130 and calls meetings.Decide at 131. Coordinator constructs outcomes and binds it to meetings at `internal/service/coordinator.go:129,145`. Direct `meeting.action.decide` at 593 calls the same Decide at 598. | Both gateway and direct meeting decision routes must enter the same accepted-intake operation. Existing comments describing outcome admission as unwired are stale. Preserve the direct route's binding/capsule checks; do not silently promote it to operator authority. |
| Crash between acceptance and replay record | `internal/meetings/store.go:215` locks meetings.mu at 216; decision replay checks are at 248–303. Confirmed decisions invoke outcomes.AdmitInterpretationClaim at 346, then publish decision and action index separately at 353 and 356. `internal/outcomes/admission.go:113,139` mint fresh outcome/revision IDs. | A crash after outcome publication but before the decision file can mint another outcome on retry. For amendments it can instead turn a successful change into a stale-predecessor refusal. Outcome, accepted intent and stable decision/command result must have one authoritative publication. |
| Existing amendment and cancellation behavior | `internal/outcomes/admission.go:158` amends a claimed outcome, checks scope at 186 and exact predecessor at 208, then commits at 221. meetings.Decide constructs OPEN at `internal/meetings/store.go:325`. CANCELLED exists at `internal/outcomes/types.go:170` and is validated at `internal/outcomes/store.go:641`; no non-test production cancellation producer was found in internal or cmd. | Preserve explicit existing amendment semantics and add a real classified cancellation route. A CANCELLED enum or raw Commit method is not a wired operator cancellation feature. |
| Later release uses older decision content | `internal/meetings/store.go:557` ReleaseAction locks mu; outcome scope is checked at 644–649, head loaded at 651, and PermitsEffect checked at 661; WorkPacket constructed at 665, AdmitPacket at 674, LinkRelease at 709. | Pin the decision's accepted revision/material intent against the exact current accepted head, not just OPEN versus CANCELLED. Otherwise an amended OPEN head can release the prior action content. This accepted-intent check does not replace existing effect authority. |
| Existing raw writers | `internal/outcomes/store.go:57,123,190` export OpenOutcome, Commit and LinkRelease with no common gate. Commit publishes a predecessor slot at 140 and by-ID projection at 152–155; it does not itself prove that every supplied unused predecessor is the current reachable tip. Propose at 168 is separate. | All accepted-outcome and release writers join the common gate, enforce current chain semantics, and cannot bypass the new custody boundary. A proposed revision remains nonauthoritative. |
| Physical publication | `internal/outcomes/store.go:663` writes directly into the final O_EXCL path, then writes/syncs at 671–674 and syncs the directory at 682. Identical replay in writeJSONIdempotent returns at 706 without a new durability barrier. | Do not copy this publication pattern into the new intake marker: a process death can leave partial final bytes, and a retry after failed directory sync must not assert durability just because bytes match. |

## One shared schema, owned by outcomes

The following names are proposed new exported APIs in `internal/outcomes/accepted_intake.go` and a companion schema file. They are not present in a027. Lifecycle consumes these types rather than defining parallel command or accepted-outcome schemas. Reuse `domain.ProjectScope`, existing Outcome, OutcomeRevision, RevisionState, DateValue, GroundedClaim and provenance types.

```go
type BusinessCommandKey struct {
    OrganizationID string
    CommandID      string
    Revision       uint64
}

type AcceptedIntakeRef struct {
    Key                  BusinessCommandKey
    CommitDigest         string
    OutcomeID            string
    OutcomeRevisionID    string
    MaterialIntentDigest string
}

type AcceptedIntakeSnapshot struct {
    Ref     AcceptedIntakeRef
    Commit  AcceptedIntakeCommit
    Current AcceptedIntakeRef
    State   RevisionState
}

type AcceptedIntakeReader interface {
    LoadAccepted(context.Context, *authoritygate.Guard,
        AcceptedIntakeRef) (AcceptedIntakeSnapshot, error)
}
```

`LoadAccepted` is the admission reader, not the history API. It verifies the immutable commit, scope, exact current command and outcome head, and OPEN state under the reader's configured shared gate. It rejects stale/amended/cancelled references. A successful result has Ref equal to Current. The snapshot contains complete accepted facts for lifecycle to embed in StaffingAdmissionCommit, or retain by immutable verified reference with an enforced retention contract. The client supplies only the pin; lifecycle reloads authority and must not accept a client-supplied snapshot as truth. A separate scoped history/query API may return a historical record and current state without implying eligibility. Current is read from authoritative intake/legacy-chain facts, never a cached head alone.

`BusinessCommand` has these exact semantic fields:

| Field | Type and invariant |
| --- | --- |
| SchemaVersion | Versioned integer; strict supported decoder. |
| Key | BusinessCommandKey. OrganizationID must equal Scope.OrganizationID. Revision starts at 1; no wrap, zero, gaps or normalization of IDs. |
| Scope | domain.ProjectScope. Project stays fixed for a command aggregate; org/domain display labels and physical paths are not substitutes. |
| Kind | Closed BusinessCommandKind enum SUBMIT, AMEND, CANCEL. |
| ExpectedPredecessorDigest | Exact prior AcceptedIntakeCommit digest; empty only for revision 1. |
| OutcomeID | Empty on ordinary SUBMIT; exact existing aggregate thereafter. Legacy adoption is separately authorized below. |
| ExpectedOutcomeRevisionID | Empty on ordinary SUBMIT; exact current authoritative accepted revision for amendment/cancellation/adoption. |
| Sources | Ordered []SourceSnapshot, each with SourceKind, SourceID, SourceRevision and ContentDigest. All required pins are validated against retained source bytes; no arbitrary file path authority. |
| MaterialIntent | Typed AcceptedMaterialIntent, explicitly accepted by the issuer; source edits do not regenerate it implicitly. |
| MaterialIntentDigest | Digest of the canonical typed intent, recomputed by server. It is separate from all source-content digests. |
| Issuer | Neutral IssuerRef with Kind and ID, bound by the host to the actual authenticated caller; client naming another issuer grants nothing. |
| AuthorizationPins | Exact requested acceptance-authority references/revisions, resolved again under the gate; they are claims until verified. |
| CancellationReason | Required for CANCEL, absent otherwise; not a client permission to refund actual or uncertain charges. |

AcceptedMaterialIntent is a versioned struct containing OutcomeSummary GroundedClaim; Constraints, NonGoals and AcceptanceCriteria as ordered []GroundedClaim; Deadline *DateValue; Destinations as typed kind/identity targets; and explicit Confidentiality classification. Empty versus unspecified is preserved. Do not infer an executable deadline from current free-form meeting DeadlineProposal: `internal/meetings/store.go:338` intentionally declines to manufacture its evidence. Destination or confidentiality assertions are accepted intent, not permissions to contact/publish/disclose. Staffing limits, bindings, resources and provider policy belong to their existing owners, not this intent struct. New dimensions require a schema revision instead of free-form unknown fields.

`AcceptedIntakeCommit` contains SchemaVersion, Key, Scope, canonical Command, CommandDigest, PreviousCommitDigest, AcceptedAt, Outcome (complete anchor), Revision (complete accepted revision), MaterialIntent, Sources, AcceptanceAuthority and Result. AcceptanceAuthority contains neutral issuer identity, exact retained acceptance-grant/binding/source-operation references and revisions, plus verification time/provenance. These references describe verified acceptance authority only; never label them effect approval. Result contains the stable AcceptedIntakeRef, result kind ACCEPTED / MATERIAL_UNCHANGED / CANCELLED, and any exact source-decision identity required to reconstruct the meeting result. Result's CommitDigest is supplied by the returned reference/digest envelope rather than embedded in the hashed payload, avoiding a self-referential digest. Hash the versioned canonical payload excluding that computed envelope digest.

The outcomes package must not import operator, meetings or authorization. Existing dependencies already run operator/protocol → meetings → outcomes; authorization also imports operator/outcomes. A neutral `AcceptanceContext` supplied by the trusted service adapter holds the already verified facts. Proposed write API: `AcceptBusinessCommand(ctx, guard, command, acceptanceContext) (AcceptedIntakeSnapshot, error)`. It asserts the configured gate and independently validates pins/current outcome/source facts it owns. The host adapter constructs AcceptanceContext from current locked device/settings and binding state; it is not decoded from remote JSON. An exported raw write API cannot accept forged caller-provided verification flags as authority.

## Identity, replay and publication semantics

1. CommandID identifies one accepted business-demand aggregate across revisions. Revision 1 SUBMIT creates one anchor and first accepted revision. Each subsequent explicit AMEND or CANCEL uses the same CommandID, next command revision, exact predecessor commit digest and exact current outcome revision. Different business requests do not deduplicate by equal text. Org A and org B can use the same CommandID without collision. Path keys use a versioned structured digest, not concatenated unescaped IDs.
2. Compute CommandDigest over the complete canonical semantic request, including source pins, intent, issuer and authorization pins. Exclude transport RequestID, OperationID, retry counters and newly sampled timestamps. Same key plus identical canonical payload returns the same immutable result; same key with any changed payload conflicts. The previously verified committed result remains historical truth, while fresh authorization controls whether the caller may retrieve it. Replaying a historical result does not re-admit cancelled or superseded work.
3. The current operator ledger key is device/OperationID (`internal/operator/store.go:410`), its payload digest is method/params at 419–422, and it records RESERVED before backend at 436–439. Keep this transport identity distinct. New explicit business methods carry BusinessCommandKey in their payload. Legacy gateway meeting.decide can deterministically derive its initial command identity from the scoped retained source action/decision identity; the mapping must be versioned and stable across transport retries. Never infer a legacy amendment's aggregate from text. A claimed old outcome with no mapping requires explicit verified adoption before new-format amendment.
4. An explicit AMEND with unchanged canonical material intent may create the next command commit with MATERIAL_UNCHANGED while retaining the same accepted outcome revision. This records new source lineage without automatically invalidating work accepted against unchanged material intent. The exact current command pin still advances: admission must resolve and use it explicitly. Same-key changed source remains a conflict; the caller needs a new revision. CANCEL always publishes a cancellation transition even if its material fields repeat prior intent.
5. Publish one immutable outcomes-owned AcceptedIntakeCommit containing the complete anchor/revision and result. No separate anchor, outcome-chain slot, decision file or business-command index may be a second writable authority for this transaction. Anchor/head/by-outcome/by-command/by-action indexes are rebuildable projections. Readers must discover committed records even after those indexes are deleted. Existing meeting decision receipts after publication are recoverable projections of this commit, not a second acceptance point.
6. Construct and validate bytes, write a private nonauthoritative temporary file, sync it, atomically publish without overwrite, then sync containing directories, including required newly created ancestors. Verify the physical root and gate identity. Never overwrite a conflicting committed file. An identical record found after a prior publication/sync error requires successful durability reconciliation before reporting durable success. A partial temporary file is not accepted; a partial final record is corruption, never an empty result or permission to mint another outcome.
7. Once the marker exists, interrupted response/index/decision writes recover the same outcome and decision result from it. Before publication, refusal consumes no grant, budget, ownership or staffing capacity. An unknown publication result must remain reconcilable. Existing Handle marks most backend errors COMPLETED (`internal/operator/store.go:482`), reserving RECONCILING for only three methods at 485; accepted methods need typed unknown-result handling and authoritative lookup before retry, not permanently cached failure or a second command identity.
8. Cancellation retains actual and uncertain charge exposure; existing CancellationRecord fields at `internal/outcomes/types.go:155` describe this retained accounting. Intake does not issue refunds or release reservations independently. Lifecycle/accounting interprets the committed cancellation under the same authority gate and its own settlement rules. Dispatch and actual-effect paths recheck current accepted state; successful intake alone is not effect fencing.

## Lock order and actual adapter wiring

The common gate is acquired before every subordinate lock on participating paths. Proposed local order: authoritygate → operator transaction flock when needed → meetings.mu when needed → organization mutation lock when needed → outcome projection/local mutation locks when needed. Pure organization.ValidateEffect at `internal/organization/organization.go:277` reads current binding without persisting an authorization receipt. Recheck expiry and current scope under the gate; do not replace it with a helper that consumes an allowance. `meetings.AuthorizeInvocation` consumes a capability at `internal/meetings/store.go:431` and is unsuitable as an observational intake validator.

The existing operator transaction holds its flock through backend invocation (`internal/operator/store.go:146,160,226,346,449`). Simply adding the common gate inside outcomes.Commit yields an inversion against a new gate → operator path. Therefore add guard-aware selected-operation handling at the real Handle entry before its transaction, then pass the same guard through the service backend and `meetings.DecideGuarded`. The ordinary Handle entry must dispatch selected methods to this path or refuse them; an unused parallel HandleAccepted helper does not fix the existing route.

Do not put a common gate around all operator.Handle calls: its backend also performs provider/change submission and project launch. Long or external effects stay outside this short intake transaction. Method classification must be explicit: `business.submit`, `business.amend`, `business.cancel` are decide-capability mutations; `business.get` is a scoped read; meeting.decide participates in this same short guarded path. Extend `internal/operator/protocol.go` DTOs, `internal/operator/store.go:511` capability classification, read routing at 393 and mutation routing at 445, and `internal/service/operator.go` backend handling. The method names here are the proposed protocol names for implementation review.

Existing public `meetings.Decide` acquires the gate before mu and delegates to a guard-aware implementation; already guarded callers use that implementation without reacquisition. Apply the same pattern to ReleaseAction and its direct coordinator route, then use guarded organization AdmitPacket/LinkRelease operations. Explicitly compare the source decision's accepted revision and material intent to the current accepted head before release. Preserve old APIs' strict authority requirements. Both direct service routes and gateway routes must pass the same custody checks.

Existing public outcomes OpenOutcome, Commit, LinkRelease and AdmitInterpretationClaim must acquire the shared gate or delegate from an asserted guard. Managed outcomes refuse incompatible raw legacy mutation, including a fabricated unused predecessor slot. No nil-gate permissive fallback. Proposed-only writes remain outside accepted authority and cannot reserve staffing.

Operator Configure, Enroll and Revoke (`internal/operator/store.go:247,278,611`) change settings/device scope or revocation used by intake; acquire the common gate before their operator transaction lock. If PutDecision/SupersedeDecision (`306,628`) become sources of accepted authorization, those writers also join. Follow the authorization writer inventory for other contributing grants/bindings. Existing lifecycle admission uses admissionMu then the production-admission.lock flock (`internal/lifecycle/store.go:67,75`); refactor that existing boundary to the same gate rather than recursively acquiring its lock beneath a guarded caller.

Do not call authorization.ResolveOperatorEvent while operator.Handle holds its transaction: `internal/authorization/resolve.go:100` calls operator.Snapshot, which reacquires that flock. It also deliberately returns ErrUnavailableAuthority unconditionally at 121 because operation-level effect approval is not wired. Reusing or weakening it would both risk deadlock and confuse business acceptance with effect permission. Use the already locked authenticated request/device/settings facts and neutral acceptance verification instead. Do not retain guards across callbacks or provider calls, spawn goroutines to outlive the guarded callback, or permit unrelated runtime roots to share a asserted guard.

## Migration and dependency-ordered cuts

1. Agree the neutral outcomes schemas above and reuse the integrated ProjectScope/gate. Inventory every accepted-outcome, binding, device/settings and release writer and exact subordinate lock order. Implement strict new-schema readers and a guarded raw-writer refusal before enabling any new marker writer.
2. Add the single authoritative intake publication, reconstruction and stable replay result. Preserve existing legacy outcome/decision bytes. A verified migration record pins scope mapping revision, exact legacy anchor/head and source decision lineage; transfer writer custody under the gate. Legacy history remains an immutable prefix, while new accepted changes come from intake commits. Do not maintain independently writable legacy and intake heads. Old binaries that ignore custody markers must be excluded before activation; a marker alone cannot fence them.
3. Wire real operator business submit/amend/cancel/get plus both existing meeting decision routes, repair unknown-result replay, and make prior decision/result projections reconstructable. Wire guarded release and raw outcomes writers. Raw capture, imported source and draft interpretations never call the accepted writer automatically.
4. Lifecycle uses `AcceptedIntakeReader.LoadAccepted` under the same gate and pins the returned Ref in StaffingAdmissionRequest. StaffingAdmissionCommit embeds accepted facts or retains the verified immutable record. Add exact current accepted intent at dispatch and the real effect boundary; cancellation/authority writers must share the gate before calling admission production-ready. This remains distinct from issuance, resource settlement and credential custody.

## Open acceptance cases and ownership

These are required proposed cases, not executed tests or PASS statements. Master assigns actual implementation and verification owners. Suggested boundaries: outcomes/meetings owner for intake publication and legacy custody; operator/service owner for real routing and caller authority; lifecycle owner for AcceptedIntakeReader consumption and resource/effect integration; authorization owner for shared contributing-authority writers.

| Case | Required observation |
| --- | --- |
| Actual ingress, not helper-only | A real operator.request crosses classification, strict decoding, scoped authorization, backend and intake publication; lifecycle reloads that same accepted marker. Direct meeting.action.decide follows the same authority boundary. |
| Capture remains nonexecutable | Transcript import, interpretation proposal and ordinary writing/capture edits create no accepted command, packet, reservation or outbox intent. |
| Stable identity | Two organizations reuse one command ID independently; duplicate transport deliveries return one outcome/result; changed same-key source/intent/issuer pins conflict; different commands with identical text remain distinct. |
| Predecessor and material change | Concurrent amendments of one head produce at most one successor. Cross-project claim and stale legacy head refuse. Material-unchanged explicit revision retains accepted outcome content; source edits alone never amend it. |
| Crash recovery | Death before/after file write, sync, publication, decision projection and response cannot duplicate outcome or strand an accepted amendment. Delete all derived indexes and recover exactly the same result. Unknown sync result reconciles before success. |
| Cancellation and resource boundary | Cancellation racing admission in two separate processes has one serial order. Post-cancellation admission/dispatch refuses; historical replay does not grant new work. Actual and uncertain charges remain accounted for. |
| No alternate writer | Public raw Commit/AdmitInterpretationClaim/ReleaseAction and direct coordinator routes cannot bypass custody or gate. A manufactured unused predecessor cannot become current accepted history. |
| No deadlock | Deterministic interleavings exercise common gate versus operator flock, meetings.mu and lifecycle admission lock across separate stores/processes; no recursive guarded wrapper or Snapshot call reenters the operator lock. |
| No authority amplification | Wrong scope, revoked/expired device, stale binding, forged source or authorization digest refuses with durable grants, resources and ownership byte-identical. Effect resolver remains fail-closed. |
| Migration | Old bytes and provenance are preserved; physical project alias/mapping conflicts refuse; supported readers precede writer activation and old writer custody is explicitly ended. |

This design closes the identified intake atomicity and lock-order gaps only when its real callers and every relevant writer are implemented and qualified. It is not evidence that full multi-organization staffing, live cancellation, effect fencing or the operating trial has passed.
