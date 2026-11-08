sow: zeo-rt-SOW-715

# C23 authenticated Runtime binding: receiving proposal

Seat: zeoruntime-seats-maintainer (mail: zeo-rt-seats).
Role: Runtime seat lifecycle and binding contributor.
State: DESIGN PROPOSAL for the existing Messenger architecture review by06:00Z.
Not an adopted protocol, credential issuer, source authorization or live binding.

Read Architect's full Messenger architecture v1 and naming v3, including the
02:27:51 terminal-rename rollback and02:38 mutation-retry correction. Messenger
owns the integrated design/client/one-host sync; Runtime owns relay queries and
architectural compatibility; this seat owns the binding contribution. Current
715revision6 covers pure hooks and explicitly excludes authentication. A precise
same-ID amendment and protected-path co-design have been requested before code.

## Reuse actual source, not terminal labels

Inspected source at482801237e5f1901ca7af9565c14b95c1b7f3434:

- internal/processidentity/identity.go obtains kernel Unix-peer PID/UID plus
  process birth, and Verify checks the incarnation. The package explicitly
  states this execution fence alone is not organizational authorization.
- internal/service/architect_caller.go resolves the actual current claimed
  endpoint generation, rejects predecessors and checks VerifyTree against its
  recorded process. architect_message_methods.go holds the restart mutex across
  resolution and the authorized operation, then the relay fences generation.
  This is existing Architect-specific source, not generic seat adoption.
- internal/service/seat_socket.go admits one shared seats UID for a narrow
  allowlist. Its comments explicitly say seat names remain claimed. Extending
  this UID gate alone cannot satisfy C23.
- lifecycle.OrganizationBindingVerifier checks the owner-adopted binding journal,
  exact endpoint/lease/provider/capsule association, revocation and expiry.
  lifecycle.PomarBinding separately distinguishes endpoint generation from
  message-session generation. Those numbers must not be conflated by an adapter.

The smallest contribution is an owner-reviewed generic resolver over the
existing actor/endpoint binding seams, plus a transport-verifier adapter and
negative fixtures. No second assignment registry, secret store, signer key,
new account or replacement authentication protocol is created by this proposal.
The actual authoritative generic binding/credential source must be named by
Runtime; an Architect-specific implementation cannot be declared adopted for
all existing sessions merely because the helper functions exist.

## Stable identity and proposed public boundary

Keep separate: stable seat_id; assignment_generation of its authorized holder;
canonical binding/endpoint reference; display name; mailbox aliases; host and
native session organization. Rename changes labels, never seat identity or
assignment generation. A selector from config or environment chooses a binding
to request; it is untrusted input and cannot establish ownership. The request
must not accept client-supplied PID, UID, ancestry or verified=true as proof.

Proposed logical verifier inputs are an untrusted binding selector, actual
transport credential evidence, audience and requested operation/scope, together
with trusted server time. Its server-owned dependencies resolve the current
canonical binding and verify its credential and holder. The credential's wire
format, custody, issuer, trust anchor and introspection/renewal transport remain
UNBOUND owner decisions; this note mints none and supplies no pretend key path.

Proposed verified result contains immutable seat_id, assignment_generation,
canonical binding/endpoint revision, audience, granted scopes, expiry and
verification provenance. It is constructed only by the adopted verifier and
passed internally to the query/mutation layer; decoding a client JSON object
with those fields never creates such a result. Registry labels and aliases are
display/address resolution only. Existing mailbox/message IDs remain unchanged.
Exact exported Go/JSON types require the integrated owner's agreement.

Locally, resolve a real Unix peer to a current owner-adopted endpoint/run with
PID birth and process-tree evidence, then its authorized seat/assignment. A peer
outside that current tree cannot select the binding by naming it. Unknown or
unadopted existing sessions fail unavailable and need the supported owner
adoption flow; do not discover them through private transcripts or guessed PIDs.
The generic resolver must generalize the actual source fence, not hardcode the
Architect role or widen seat.sock's methods incidentally.

Remotely, the server verifies an actually adopted credential bound to the
seat/assignment, audience and scope. Tailnet node identity authenticates a host,
not a seat. Never serialize a local Unix peer UID as a remote organizational
principal. A host sync component needs an explicit owner-authorized delegation
and local client separation; a broad host credential cannot let any same-user
terminal choose arbitrary mailboxes. Runtime/Messenger must agree that custody
and delegation before source integration. Shared-OS-user limitations remain
explicit; a writable same-user config file is not an isolation boundary.

## Request fencing, generations and failure

Every operation rechecks current assignment and revocation at the authoritative
decision boundary. For a write, fence resolution through the mutation commit,
using the existing lifecycle replacement lock/transaction contract; verify once
then releasing that fence before writing admits a stale-holder race. Reads bind
their snapshot/cursors to the verified seat and generation. Expired credentials,
stale holder, audience/scope mismatch or an unknown verifier produce typed
refused/unavailable, never a claimed-identity fallback.

Assignment generation is issued by the canonical authority, not a caller
counter, wall clock, terminal rename or mailbox alias. Root must specify its
mapping to actual endpoint/lease/message-generation fields. Distinct counters
remain distinct. Replacement retains old records and revokes the old holder;
renewal requires proof of the current binding and cannot revive a revoked or
expired predecessor. Lost execution remains uncertain under C21; credential
rotation alone never releases/replays its work claim.

Proposed reason categories for owner agreement: binding_unavailable,
credential_unavailable, invalid_credential, unknown_binding, revoked_assignment,
expired_credential, assignment_generation_mismatch, caller_not_current,
audience_mismatch, insufficient_scope and verifier_unavailable. Responses must
not disclose another seat's credential or binding existence beyond policy.
Logs contain opaque references and reason codes, never credentials or bodies.
Exact wire error/exit mapping is frozen with the existing shared CLI contract.

The server derives sender, actor and permitted mailbox scope from the verified
context; a contradictory request actor/from selector refuses. Aliases and
did-you-mean suggestions never silently select another actor or recipient.
Cursor issuance/verification binds seat, assignment, store epoch, query and
scope as Root's sequence-cursor proposal requires. Generation/epoch mismatch
returns explicit recovery status; it never silently skips history or ACKs mail.

Operation-id reconciliation remains Messenger's shared mutation transaction.
Binding rotation must not turn an unknown prior send into a new operation or
change the actor under its old key. Owner-approved access to historical result
lookup is explicit; retry never runs under an unrelated successor identity.
Fetching/syncing/authentication never marks read or satisfies an obligation.

## Transition and contribution ownership

1. Freeze generic binding authority, generation semantics, credential verifier,
   scopes, revocation fence and receiver with Runtime/Messenger/Council.
2. Issue actual same715 source scope for resolver/adapter/fixtures and agree
   protected integration ownership. Preserve the safe708source checkpoint;
   one active implementation only. Source tests use synthetic bindings and
   injected verifier ports, not real tokens, user configuration or sessions.
3. Implement and qualify exact source on ENG/Pomar. Root independently reviews
   protected peer/generation/authority paths; Council reviews design and source.
4. Adopt compatible server/client capabilities in the reviewed sequence.
   Explicit old ZMAIL_INSTANCE routing remains the current workaround, not
   authenticated identity. Existing claimed paths must not bypass the binding
   for a migrated seat: agree per-seat transition/cutoff before acceptance.
   Old-client compatibility is not permission to label legacy claims verified.
5. Reviewed installation and actual registered assignment adoption are separate.
   No tmux rename before aliases/client support; no retry of an uncertain
   mutation without reconciling its original operation/message state.

## Acceptance and concrete negative tests

Before declaring identity repaired, prove on the actual adopted path:

- Rename a live actor's terminal before/after a mail operation: same verified
  seat/assignment, uninterrupted mail and unchanged pending work/operation IDs.
- Launch an unrelated terminal with another seat's name and selectors: it cannot
  read, ACK, answer or send as that seat. Same UID and a matching label are not
  enough. Test the local peer-to-current-run resolver, not only a fake Boolean.
- Reject stale process birth, wrong endpoint, retired/revoked generation,
  expired credential, wrong audience/scope, forged context and forged remote UID.
- Replacement racing verification/commit cannot create a stale-holder write;
  rejected operation leaves message/event/summary/operation result unchanged.
- Alias migration preserves stable IDs; duplicate operations retain original
  identity/result; unknown outcomes reconcile without a new message or actor.
- Wrong-generation/seat/kind/epoch cursors refuse before querying bodies;
  unavailable verifier/store never falls back to legacy claimed authority.
- Host sync delegation cannot widen a local caller's mailbox scope; current
  credential contents and private transcripts never appear in fixtures/logs.

Pure fixtures and reviewed source are intermediate evidence. The product
acceptance requires actual registered bindings, installed compatible clients,
the rename/impostor tests and durable reconnect/operation reconciliation.
No source, credential, service, migration or installed acceptance is claimed
by this design contribution.
