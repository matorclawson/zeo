# Actor terminal attachment: reviewed semantic requirements

Status: proposed integration requirements, not an adopted wire contract or an
available actor connector. This document carries the corrected App proposal
reviewed by Runtime. It adds no endpoint, authentication mechanism, grant,
input-owner implementation, observer backend or actor admission.

The interactive local terminal and bounded `PomarTerminalFrame` codec are already
in merged PR77, source `40207e456c952853a95d24eebbfb69d62b7f99b4`.
Ordinary App-created login-shell PTYs remain independent of the owner work below.
See [the terminal guide](interactive-terminal-v1.md) for their behavior.

## Existing transport and the missing owner seam

The inspected Pomar pin is `85dfabbce7b826a5b1b5a0c103f6b82b635ece75`,
`cmd/pomar/attach.go`, `cmd/pomar-agent-guest/seat.go` and `internal/seatterm/`.
It supplies a separate interactive `mode=seat` profile with fixed guest tmux
session handling. It is not managed provider stdin or an arbitrary shell relay.

For the proposed first integration, the guarded owner must enforce one
input-capable attachment. accepted85 itself permits up to four input-capable
attaches and does not supply that exclusivity. Its initial resize is a geometry
operation; its ordered d/r/x connection supplies neither an input ACK nor an
explicit sequence. It has no owner-supported remote App endpoint/principal
binding. A private socket, shared OS UID or reachable tailnet host does not supply
that authority. Reuse the existing owner transport rather than build a new relay.

Five delivery responsibilities await operator/council owner assignment:

1. Supported remote App ingress and authenticated principal/device binding.
2. Canonical organization/project/stream/actor/session/incarnation and custody.
3. Expiring, revocable exclusive input-owner generation.
4. Guarded input and resize, including actual-write fencing and unknown outcomes.
5. Finite detach/teardown evidence without stopping or reseating the actor.

Ledger reports this as council list item 10; the duties may divide among Runtime,
Pomar and host owners. Ledger holds the list, Messenger packs it, and the operator
or council decides. No owner designation is inferred from that tracking notice.

## Identity and authority lineage

Bind Runtime ID, canonical seat/binding ID and lease epoch, endpoint ID and
endpoint generation, exact provider/session/incarnation and custody, and
canonical organization/project/stream provenance. An immutable owner authority
reference may resolve the complete binding. These are semantic coordinates, not
adopted literal field names. Binding revision, Pomar incarnation and input
generation are distinct; none replaces Runtime lease epoch or endpoint generation.

Ingress derives the authenticated principal and verifies device entitlement.
Client IDs, digests and cached references are not authentication. Pomar's
environment/workspace/scope values remain owner-issued and provenance-bound; a
scope is not a canonical stream. Missing mapping stays unavailable. Owners must
pin the schema, numeric encoding, envelope bounds and routes before implementation.

## Input loss and the actual-write fence

Check the exact current authority at both queue admission and actual PTY
write/resize. Closing blocks admission and discards queued frames from the old
generation. Request cancellation independently of a lock held by a blocked write.
Persist Runtime's authorized binding and Pomar's received/closing/fenced state;
missing, corrupt or unknown reopened state stays held.

A successor input owner waits for the exact confirmed fence to be durably
accepted. Disconnect, expiry and timeout initiate loss handling; they do not prove
writer departure. Bytes actually submitted to the PTY/tmux before the confirmed
fence may still have effects. Queue admission is not that exception. Actor
execution departure is a separate, stronger observation.

## Receipts and uncertain input

Queue admission, actual byte submission and actor consumption are different
events. An owner-derived ordering counter needs a separately adopted,
authenticated control/receipt path, scope and reset. Do not extend d/r/x quietly
or claim an ACK from connection order. Without owner evidence, input position is
unknown. Partial or unknown writes are not retried or replayed into a successor.

Detach evidence binds the original generation, immutable authority and fence
operation, confirmed/unconfirmed fence outcome, actual writer departure and
durable acceptance. Transport closure and revoke initiation are separate.
Observer input fencing is not applicable. A local tab may disappear while owner
detach remains unknown; retain uncertain owner capacity, grant no successor and
do not mark the actor ended. Bind ended observations to the exact execution.
Receipts contain no private terminal bytes or credentials.

## Observation, geometry and disclosure

Observers remain unsupported until enforced by the actual backend. Sending equal
owner-supplied geometry still mutates the PTY: it needs separate authorized,
fenced geometry ownership or qualification of an actually nonmutating read path.
Local viewport changes are independent.

Output requires scoped observation/disclosure entitlement, authenticated principal
and exact attachment, with bounded owner-controlled submissions and revocation.
Do not hold an indefinite lifecycle lock across the output stream. Already
disclosed bytes cannot be recalled. A cached row or an observer label grants no
disclosure authority. Reuse Pomar's owner output/writer path.

## Required owner qualification before connected App work

| Boundary | Required positive and failure observations |
| --- | --- |
| Binding | Valid attach; Runtime lease-epoch and endpoint-generation mismatch with otherwise unchanged labels/session. |
| Queued input | Pause admission, fence first, then prove no old queued PTY write or resize. |
| Actual write | Observe revoke while the write holds authority; cancellation can enter; confirmation waits for actual departure. |
| Persistence | Reopen received/closing/fenced state; corrupt/missing state and lost receipt remain held with no successor. |
| Input | Partial writes, blocked cancellation, ordered resize, sequence reset and unknown input without replay. |
| Observation | Observer input/resize refusal; authorized geometry or actual nonmutation; revoke while output disclosure is paused. |
| Detach | Timeout preserves owner capacity and actor survival; confirmed departure is bound to the original authority. |
| Child lifetime | Finite owned-child teardown and confirmed departure, including timeout/refusal. |

At accepted85, the unconditional child receive after SIGKILL still needs an owner
repair and qualification before claiming bounded teardown confirmation. This
matrix describes requirements; App has not executed these connected proofs.

## Review provenance and remaining limits

App SOW128 remains historical NOT CLEARED. The review cleared bounded semantic
proposal text in SOW130 with the exact additive SOW131 exclusivity correction.
Runtime closure `ans_18d0d88b2974f656` (2026-10-10) asks for no further wording
cycle unless meaning changes. It does not adopt a wire schema, authentication,
endpoint, lease, guarded writer, observer/output implementation or actor admission.

Those App SOWs remain local provenance in the org records lane, not canonical
Recorder acceptance. This source PR publishes the reviewed requirements for
inspection; it does not publish protected historical evidence or lift that hold.
The original unresolved Runtime operation remains immutable and unreplayed.
No account, key, permission, service, network, provider or runtime state changes
follow from this document. Actual App GUI, Metal performance and operator
usability remain separate from source review and native qualification.
