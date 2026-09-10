---
sow: runtime-app-interoperability
n: 2
schema_rev: 17
project: zeocore
status: HELD
lifecycle: DECISION-RECORD
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
done_when: Runtime and Core commit the jointly agreed binding and shared conformance
  vectors
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: profrodai/zeocore
requested_by: operator directive 2026-09-09 to consume the elder reviews on issue668
---

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** HELD

# Zeocore ratification and elder review disposition

Zeocore ratifies the architecture, ownership split, vocabulary and Creator → Newsroom → managed agent turn → independently confirmed external effect sequence in issue668. This advances SOW-01 from endorsement to Zeocore ratification of the shape. It does not represent Runtime's countersignature, a frozen wire schema, implementation acceptance or permission for live effects. The remaining hold is joint agreement on the concrete versioned binding; it does not require another Operator relay.

The Operator directed this seat to the new issue comments. Both were read in full: [ZEOconnect review](https://github.com/rodriveracom/org-zeroemployeeorg/issues/668#issuecomment-5608745226), posted 2026-09-09T21:06:15Z, and [Steward review](https://github.com/rodriveracom/org-zeroemployeeorg/issues/668#issuecomment-5608752900), posted 2026-09-09T21:06:52Z. The Steward's body enumerates six findings despite one paragraph saying five; all S-1 through S-6 are accepted below. Their independent verification claims remain attributed to their review. The local Hermes evidence remains the separately executed record at org e1e9665bf13601aa2b5ff4a288c28d0e8896a7be.

## Steward requirements accepted for the frozen contract

These are normative acceptance requirements proposed for the joint contract, not results of an implemented conformance suite. Core owns the Python host and Python vectors; Runtime owns its adapters, admission and operation state. Cross-boundary tests are jointly owned.

| ID | Required behavior and falsifiable acceptance | Owner |
| --- | --- | --- |
| S-1 | Every process result path attempts bounded envelope parsing regardless of exit status, then validates schema, protocol version, operation/attempt/request binding and allowed transition. A valid waiting envelope cannot trigger redispatch. Exit/envelope disagreement is a protocol failure: preserve durable operation/effect evidence, never infer business success or safe retry from either unvalidated stdout or exit code. Exercise waiting with expected/unexpected exits, zero exit with invalid JSON, nonzero with a valid terminal envelope, missing/truncated/oversized results and stale attempts. | Core + Runtime |
| S-2 | Every admitted provider's canonical manifest bytes are identical across at least three fresh Python processes with distinct PYTHONHASHSEED values. Go matches the same committed vectors. Sort only declared set-valued fields; preserve semantically ordered request arrays. Include empty sets, duplicate-key refusal, Unicode/numeric boundaries and validation/default semantics from SOW-01. | Core + Runtime + provider owners |
| S-3 | Replaying the bootstrap context in a second host refuses; attempt-N context cannot authorize attempt N+1. Bind authority to the trusted host session, organization, stable seat, runtime binding, packet, operation, attempt/fence and exact request. Recheck authority at the protected boundary after launch. Single-use bootstrap redemption binds a session; it is not a reusable effect authorization or a ban on multiple separately authorized effects. | Runtime + Core + ZEOconnect |
| S-4 | A trusted managed-execution binding mechanically disables independent leaf retries, or supplies explicit counted sub-budget allocations. Provider input cannot switch to standalone mode. Inject transport failures and count actual upstream dispatches across Runtime, host and leaf transports; replaying an existing receipt creates no new dispatch or effect allowance consumption. | Core + Runtime + ZEOconnect |
| S-5 | Any capability-to-MCP projection must be deterministic and collision-checked at catalogue admission, with both conflicting canonical identities and owners named. A collision prevents publishing the candidate generation. The small search/describe/run facade remains preferred; versioned IDs can stay data arguments rather than projected tool names. | Runtime; Core supplies canonical identity |
| S-6 | Direct host invoke with a valid context whose scope excludes the capability refuses before its handler or effect runs. Test the host CLI explicitly, alongside MCP/HTTP and injected internal service routes. Listing availability cannot grant invocation authority. | Core + Runtime |

## ZEOconnect requirements accepted

| ID | Required behavior and falsifiable acceptance | Owner |
| --- | --- | --- |
| C-1 | Application admission permits bounded computation only. An injected narrow service submits an exact protected-effect request to Runtime; ZEOconnect verifies and consumes the issued effect authorization before dispatch. Test an admitted application requesting an ungranted connector action: zero provider calls. Pure Python composition stays ordinary calls; no application/plugin/job becomes a durable principal. | Runtime + Core + ZEOconnect |
| C-2 | Use a trusted-launcher-provided, authenticated, invocation-bound bidirectional local IPC channel for effect requests, observations and cancellation, separate from result stdout. Bound message bytes, concurrency and deadlines. An authority-plane disconnect issues no new authorization. Already-consumed effects retain their recorded disposition and require reconciliation; a disconnect cannot imply they never ran. Choose exact framing, authentication and recovery fields jointly before implementation. | Runtime + Core |
| C-3 | The governed profile never falls back to paired-device/member authority on missing, invalid or expired governed context. Standalone use requires an explicitly selected standalone profile. Browser consent supplements exact Runtime authority. Workers receive opaque connection references and injected service ports, never provider tokens, Vault access or Broker database credentials. Test invalid governed context in the presence of an otherwise usable device session. | Core + ZEOconnect + Runtime |
| C-4 | Keep operation ID, host attempt/fence, optional service job ID, stable logical effect ID, effect authorization ID and Broker receipt/execution ID distinct and linked. One operation can own several effects. Runtime's durable effect mapping binds each logical effect to its request; changed-input reuse refuses. A restarted host recovers existing logical effects rather than minting replacements. Test two legitimate effects, restart/replay and changed-request reuse. Transport redelivery is not permission for a fresh upstream request. | Runtime + ZEOconnect; Core carries bindings |
| C-5 | Declare an atomic authorization-consumption decision against current revocation/fencing at the enforcing boundary. If revocation wins, no dispatch. If consumption wins, record it; cancellation may leave an already-started or uncertain effect. Preserve ambiguity across the consume/dispatch/receipt windows, reject stale host results while retaining valid Broker evidence, and require appropriate current authority for any reconciliation that makes a new provider request. No exactly-once upstream guarantee follows from local consumption alone. | ZEOconnect + Runtime |
| C-6 | Provider upgrades cannot broaden existing connection consent; revocation after listing blocks dispatch; two eligible accounts require explicit selection; old-generation cleanup cannot remove replacement bindings; cross-organization artifact retrieval refuses even with a correct digest. Test each independently of successful catalogue registration and byte identity. | ZEOconnect + Runtime + Core generation lifecycle |

## Binding and implementation sequence

The generic host remains in Core. Runtime owns organizational admission, durable operations, total budgets, supervision and agent-facing projections. ZEOconnect owns the governed connection endpoint, verification/consumption at dispatch, admitted connector revision, credential custody, revocation and mechanical receipts/reconciliation evidence. Applications own business computation and any existing durable service job. Candidate registration is private until the entire validated generation can be published atomically; owned handles protect teardown separately.

The next joint packet must contain the executable wire schemas, transition/error/exit tables, canonical byte vectors, launcher/session/IPC authentication sequence, operation-to-effect mapping, cancellation/revocation consumption rules, supported environment matrix and conformance ownership. Requirements above constrain that packet; they do not invent an unsigned wire protocol by prose. Existing Core audit digests and capability outcomes retain their semantics.

1. Core and Runtime freeze that concrete binding. Core prepares the Python model/host/vector change; Runtime prepares the matching Go supervision/admission change. Creator's owner verifies the actual Core dependency binding; no implicit pin override.
2. Prove the real Creator portfolio planner through Go → supervised host → validated immutable plan artifact, with no connection required and no fake Runtime or manual relay in the proof.
3. Prove Newsroom admission parity and durable service observation across worker/database restart.
4. Prove a real scoped agent turn through discovery, execution, pending-state observation and authorized artifact retrieval.
5. Prove one admitted connection operation with exact effect authorization, independently observed outcome, lost-response reconciliation and receipt linkage. Record client/server releases and connector revision before acceptance.

The four legacy module-registry defects remain owned Zeocore regression work outside the generic-host path. This review does not waive or silently close them. Every application remains in the explicit onboarding inventory.

## State and verification boundary

This filing completes disposition of both elder reviews and records Zeocore's ratification; joint wire-contract freeze and all implementation acceptance remain outstanding. The next action is a Runtime response accepting this requirements set or naming precise deltas under issue668, followed by the jointly versioned contract packet. No new test execution or product behavior is claimed by these acceptance rows. Filing validation uses zeo doctor and the org gate. All decisions this turn are recorded in this SOW and the linked issue response.
