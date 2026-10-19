sow: zeo-rt-SOW-715

# C23 binding design v2: registry and verifier receiving contract

Seat: zeoruntime-seats-maintainer (mail: zeo-rt-seats).
State: DESIGN AMENDMENT for the existing integrated Messenger Council review.
Supersedes design-v1.md as the proposed receiving contract; retains its source
observations and unfinished product acceptance. No positive verifier, registry
migration, credential issuance, service installation or source gate is claimed.

## Authority, inputs and ownership

Architect msg-architect-arch-b5-credential-owner-20261019 names ZEOconnect as the
credential issuer/custody/rotation owner and Seats as canonical binding registry
verification owner. This resolves v1's unnamed issuer; it does not approve a new
signing key or issue credentials. Council ans_f648315f9f675dc9 requires B1-B5
amendments below. Root ans_5135ff40624d6938 requires the exact callback, lock
order and shared authority contract before code. ZEOconnect's draft1 at
/Volumes/ZeoWork/zeoconnect/design/seat-binding-20261019/DESIGN-draft-1.md was
read in full; SHA2567a06dfa7dd4a103b4af0349aecd599d23cf071e03d93b1a7ef801bbed9eed1e2.

Actual same715 revision8 source coverage is issued by Ledger at
d230c248e895c3fa137fa11311c5eb6d3a54b230; its exact44966B record hashes
398f3ff7f6b9292eeb6f1756c7250902133163d5b3c2f801b8140fff08308512.
Revision9 at280a53aea36d41aa871dba79bc2a46d506d5e8c4 preserves it and adds
Root-only same-store mailbox source; exact50593B record hashes
2d71b736b1a670db03fd1d9a01a53b6398e790fd11dfb8166f6e08659ca79fe9.
These are coverage receipts, not Council contract adoption or qualification.
Seats is sole bounded resolver/verifier adapter contributor, Root protected
co-designer and architectural receiver, Council independent reviewer. One
source work_repo is rodriveracom/zeoruntime. Root binds the actual approved
base/worktree/branch and integration seam before source starts; no duplicate
registry, mailbox store, signer or Messenger client is authorized here.

## Concrete B1-B5 amendments

B1. Kernel Unix-peer PID/UID, process birth/tree and current-run checks protect
against a renamed or confused terminal and accidental stale holders. They do
not isolate hostile seats sharing an OS account. Such a process may read a
same-user credential, edit scripts, drive tmux, kill or replace another process.
Owner-only0600 files under the common UID do not remove that capability. Real
hostile-seat isolation requires distinct OS users or an adopted container/runner
boundary; no account creation is authorized by this design. A shared-UID pilot
must be labelled as that limited threat model and cannot pass an isolation
claim by merely rejecting a forged terminal label.

B2. ZEOconnect draft1 proposes short-lived signed BEARER assertions, not proof of
possession bound to each request. Whoever obtains a still-valid assertion can
exercise its granted mailbox authority until expiry or current-generation
revocation; audience restriction and signature do not prevent its theft/replay.
Refresh-secret rotation detects reuse only when refresh is attempted. We do not
claim it prevents replay of a copied access assertion. An isolated launcher or
seat account may hold the refresh secret outside all worktrees, arguments,
tmux environments and logs. On the shared Mac user this custody remains readable
by hostile same-UID code. Council must accept that limited pilot model or require
an independently reviewed possession-bound protocol/isolation contribution;
this adapter does not invent either as a fallback.

B3. Every accepted request requires credential assignment_generation EQUAL TO
canonical current assignment_generation for the stable seat_id, not >= and not
comparison with an unrelated endpoint/message counter. Canonical restore must
invalidate pre-restore credentials and cursors using an authority-owned restore
epoch bump or an equivalent reviewed freshness fence that cannot itself roll
back with the restored snapshot. Exact durable custody and encoding of that
restore fence remain Root's freeze decision. Fail closed while its freshness is
unproven; restoring an old database must never resurrect revoked assignments.
A new restore-epoch field is a proposed contract requirement, not an allocated
migration or an assertion field already adopted by ZEOconnect.

B4. Root's authoritative server transaction owns mutation, result/conflict key,
message/event and summary update. Messenger's cursor and operation journal are
local reconciliation caches, never the mutation authority. The operation key is
(verified stable seat_id, op_id). Canonical payload binds verb, resolved stable
recipient IDs, exact subject/body, topic and priority. Rotating credentials,
generation, timestamps and display labels are excluded from that payload.
A currently authorized successor of the SAME stable seat may look up a prior
operation result and replay the identical operation to obtain the prior result.
That does not create a new operation or rewrite its original actor provenance.
Another seat cannot take over the key. A changed payload conflicts; an expired
retained-result window returns typed op_expired without sending again. Retention
and historical-result authorization belong to the integrated server contract;
Council's >=90-day tombstone requirement remains required, not implemented.

B5. ZEOconnect is the named issuer/custody/rotation owner. Seats owns verifying
against the canonical registry through the Root-approved seam; Messenger owns
client presentation, sync and transition. Key publication/kid trust, enrolment,
refresh revocation and registry reassignment must use these owners, not a seat-
created issuer or a second credential registry.

## Proposed registry-facing contract for Messenger v0.7

Stable seat_id survives display and terminal rename. Assignment generation is
server issued on assignment/revocation/reassignment, separate from process run,
endpoint and mailbox session counters. Aliases select an allowed recipient or
binding candidate; they are never credentials or an implicit actor correction.

The logical canonical lookup returns current seat assignment, active/revoked
state, authorized audience/scopes, current binding/run revision and authoritative
restore freshness. This is one existing Runtime authority, not a standalone
Seats database or a cache treated as authoritative. Root and Ledger must bind
its exact table/API and lifecycle; this note allocates no schema or migration
ordinal. A cache cannot turn missing, stale or unavailable authority into an
accepted assertion or a healthy empty mailbox.

ZEOconnect proposes Ed25519 assertions with seat_id, assignment_generation,
kid, iat, exp and audience=messenger, at most15-minute lifetime. Our scoped
recommendation is retain15minutes and online canonical freshness/generation
validation for every operation. Public-key signature verification can be offline;
current registry authorization cannot be inferred from a valid signature alone.
Fail closed if authoritative current generation, revocation or restore freshness
cannot be established. A verifier cache needs an explicitly adopted freshness
and revocation contract before it may authorize requests. No outage fallback to
claimed ZMAIL_INSTANCE or indefinitely valid cached generation is proposed.

Freeze assertion type/issuer, encoding/canonicalization, accepted algorithms,
key trust/kid rotation, clock skew, audience and scope semantics with ZEOconnect,
Root and Messenger. The draft lacks a concrete scope claim and restore-freshness
binding: authorization may derive scope from the canonical assignment, but this
must be explicit. Do not silently add fields to its already proposed wire shape.
Before issuing after reassignment, ZEOconnect must use the registry's actual
current assignment and authorization, not a caller-supplied generation. A
partial generation bump/issuer revoke is recorded and reconciled; no old-holder
refresh or new enrolment may reverse a canonical revocation. Private signing
keys and refresh secrets never pass through this adapter's evidence/logging.

## Verification and transaction fence

Logical flow: resolve untrusted selector -> validate actual transport evidence
and assertion -> consult canonical assignment/freshness -> derive internal
verified context -> execute the authorized operation while its current-holder
fence remains valid. Wire JSON cannot construct that context. Public whoami may
return server-derived stable identity/generation and safe capability metadata,
never credential handles or secrets. Host/Tailscale identity is not a seat.

Local current-run verification reuses actual processidentity.Peer/VerifyTree and
owner binding seams. Remote transport never accepts serialized local UID/PID as
proof. Missing authority, invalid/expired/revoked assertion, wrong generation,
audience/scope or stale process birth returns typed refusal/unavailability with
no downgrade. Logs use reason codes and opaque references; unauthorized lookup
must not disclose another seat's binding existence.

WithVerifiedSeat remains a logical owner-callback proposal, not an adopted
exported Go interface. Root must freeze context construction, cancellation,
lock order and transaction/replacement ordering. Verification must remain fenced
through a write's commit and a read's authorized snapshot. No resolver callback
may retain a database lock while making an issuer/network call. Pure signature
work can precede the transaction; the canonical freshness/current-generation
check is repeated at the authoritative operation boundary. Specific locking and
CAS implementation is Root co-design, not an invented second writer.

Every read, including recipient/thread/topic previews, uses the verified scope.
Server cursors bind seat, assignment, restore/store epoch, query/filter/scope and
committed sequence; page and sync cursors are distinct. Bind integrity by adopted
server-held/MAC mechanism, not caller-encoded fields or a new seat signing key.
Expired or mismatched cursors trigger explicit bounded resync. Resync takes its
watermark BEFORE the snapshot and atomically replaces cached pending state as
well as messages/cursor. Fetching, authenticating or syncing never ACKs mail.

## Transition, tests and receiving decisions

Server-owned per-seat verified-required cutoffs/capabilities prevent an invalid,
missing or stale proof from falling back to the claimed route. Existing routing
continues only for explicitly unadopted legacy seats under a bounded transition;
no legacy result counts as authenticated acceptance. Each-seat sync ACK and
seen state remain distinct. Host sync needs an adopted delegation and local
client separation; a broad host credential cannot choose arbitrary actors.

Before adapter code, freeze four concrete items in the existing review:

1. Root/Ledger: exact canonical lookup and generation/restore-fence authority,
   callback/transaction lock order, protected receiving paths and source tuple.
2. ZEOconnect: exact assertion/trust/custody/enrolment/revocation contract and
   which authority establishes scope and restore freshness. Proposed bearer
   limitation is explicit; no possession claim.
3. Messenger: per-call context integration, server-enforced per-seat legacy
   cutoff, cursor/operation reconciliation and successor result-lookup behavior.
4. Council: scoped acceptance or precise amendment of these B1-B5 deltas and the
   shared-UID bearer pilot limitation. This is the existing integrated review,
   not a request to open a second approval round.

Meaningful negative fixtures must exercise actual adopted authority: expired,
unknown-kid/wrong-audience, stale and future generation (both refuse), rollback
of revoked state, real peer birth/run mismatch, missing authority, forged
context and replacement racing commit. Test current same-seat successor result
lookup and identical replay, cross-seat denial and changed-payload conflict.
Prove wrong-scope previews/cursors refuse before body reads and that sync leaves
ACK/obligations unchanged. Synthetic fixtures must never contain real secrets.
Rename continuity and impostor-selector denial are required on the actual
installed compatible path, with shared-UID limits stated beside results.

Native qualification of unchanged7087dec remains positively NEVER_STARTED;
its actual focused race receipt is separate and does not qualify this design
or a future adapter. Exact source, ENG full gates, independent review, trusted
publication, owner install and actual consumer acceptance remain separate.
The minimum deployed stage3 coordinator/status slice is Root-owned and can
proceed independently; it does not expose this registry or Messenger read API.
