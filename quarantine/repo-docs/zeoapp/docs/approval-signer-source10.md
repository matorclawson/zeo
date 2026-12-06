# Injected operator approval signer — source 10

sow: zeoapp#294

This uncomposed source constructs the reviewed typed message, binds it to a
selected public point and locally verifies an injected provider's signature.
Its result says **signed locally**. There is no physical key provider, Keychain
lookup, SecKey call, enrolled key, trust registration, persistence, nonce source,
transport, GUI composition or downstream receipt. Existing Broker custody is
unchanged. The actual signed operator approval and Broker handshake remain unmet.

Basis: merged PR108 `3fbfd85ef16dfa8d0c93fa1186782193ac905be0`, whose tree equals
qualified `8edf38740ccc324d735b93096d834deeeb0cba92`. Core source/test agreement
`ans_096b4ee3b076c2f9` and Council conditional design
`zc-zeoapp294-signer-0332-v1` (`ans_2fac022330e35de6`) govern the shape. Architect
`ans_ece60918622cbc88` directs Council review then Architect; no real key access.

## Binding and operation lifetime

`Operation` captures `OperatorApprovalEnvelope.Input` by value. It accepts no
caller-supplied canonical message. It validates a 65-byte, 0x04-prefixed X9.63
point through CryptoKit, hashes those exact bytes and compares the key ID before
asking the provider to sign. It reconstructs the envelope with the existing
encoder. Its immutable strings are `Sendable`; their grammar/bytes are unchanged.

`KeyHandle` is an injected opaque capability with a single invocation, an exact
domain-prefix and 65,552-byte message cap, and an invalidation callback. A second
operation cannot reuse the same handle to obtain another signature. The handle
and operation consume an attempt before suspension. Cancellation invalidates the
handle even before invocation, and a late signature cannot become a result.
Internal Swift access is a source convention, not an authority boundary against
other code in the same module. Constructing another handle is not prevented by
this in-memory model: the future durable coordinator owns cross-operation replay.

Terminal refusals also invalidate the context when validation fails before any
provider call: an invalid point, mismatched key ID or invalid envelope cannot
leave an unused handle for a later operation. Provider and signature-verification
failures likewise invalidate once while retaining their typed failure. A duplicate
invocation-guard refusal does not own the first invocation and must not cancel
its running context. It is distinguished internally from a provider returning
`alreadyAttempted`, which still cleans up and retains that typed failure.
Cancellation still wins when the duplicate caller itself is
cancelled. This does not make a shared handle a durable operation binding: the
future coordinator must still allocate a fresh handle/context per operation.

Provider DER is parsed by CryptoKit and must equal its canonical DER round trip.
Raw representation must be 64 bytes; mandatory local verification uses the same
validated public key and reconstructed MESSAGE. No manual ASN.1 parser or
signature normalization is added. A provider signing a different message, a
digest handed to a Message API, or a different key must be refused before result
release. Any unknown provider failure becomes unavailable; cancellation,
authentication failure and interaction-not-allowed have distinct outcomes.

Cancellation callbacks may be called from a task cancellation handler and must
be thread safe; the handle delivers invalidation at most once. No UI callback,
queue scheduler, prompt or host admission is created by this source. The future
physical synchronous call must run off the main actor with a fresh cancellable
authentication context and no host-wide prompt lock.

No signature-byte equality is assumed for newly generated ECDSA signatures.
Operation identity remains the domain-prefixed message digest, not signature
bytes. No automatic re-sign or changed nonce is an uncertainty recovery path.
Missing durable bytes leave an old operation unresolved. A fresh human-confirmed
nonce creates a separate operation and does not establish that the old one had
no effect. A future coordinator must reconcile possible prior submission before
allowing duplicate consequences. No such durable integration is implemented here.

## Independent fixtures and checks

The preserved test fixture is
`app/OperatorTests/Fixtures/approval-p256-fixtures-sow294.txt`, 5,744 bytes, SHA256
`2cb292a38650270953b9c1c244ed55d53fbf4964d3ab850da3848b8053017c39`.
Core supplied it in `ans_62ccfb363138dc0b`: OpenSSL 3.6.4, P-256 key made outside
every repository, signatures generated and independently checked by
`openssl dgst -sha256 -sign/-verify`; no private key retained in the packet.
The raw column is Core's fixture-conversion script, not the App's CryptoKit
conversion. The tests compare App conversion to these independent literal bytes.
They construct the payload through the real envelope, verify all seven DER
signatures, and exercise high-S and its low-S twin without normalization.
The `short_r` case has 31 significant bytes plus a DER sign pad (INTEGER length
32); `short_s` has DER INTEGER length31. Additive packet B from Core `ans_014c6dc44a6703f8`, 3,229 bytes, SHA256
`83bbb0e074a05bf24544a119a681b8b7b04fa87159a294b43c4a453231992c2c`,
is preserved beside packet A and tested with its own second synthetic public key,
payload and MESSAGE. Its two signatures cover genuine DER r/s INTEGER length31;
no both-integers-short case is claimed. Original A is unchanged. The two padded-s/high-s rows share
one signature and are not two independent signature generations.

Other checks cover point/key mismatch before invocation, a provider signing
with another key, double hashing, byte tampering, noncanonical/malformed DER,
single-flight/repeated calls, explicit/task cancellation with ignored late
completion, provider failure and exact domain/cap refusal. Ephemeral test keys
exist only in the admitted native test process, never in Keychain. Raw63/raw65
checks are labelled SDK primitive conformance: the App has no raw-input path,
and its raw-output length guard is a structural check, not a fault-injected
provider path. Candidate results and controls must be reported at their actual
head; source static checks are not native qualification.

An added regression distinguishes explicit cancellation from a task already
cancelled before actor entry. The latter must invalidate the untouched handle
and prevent migration to a new operation, despite invoking no signer. The old
2717 source missed that invalidation; its native run is historical proof for its
own head. The correction cancels the handle on every cancellation exit, with the
same idempotent invalidation. A compiled old-source/new-test red control and new
exact-source qualification are required; no earlier full result transfers.

The refusal-cleanup follow-through adds separate targeted preflight regressions
for key mismatch, invalid envelope, short point and off-curve point. The first two
exercise migration into a corrected operation; invalid points exercise context
invalidation and the opaque provider boundary, not an impossible valid-key
migration. Exact old-source/new-test RED runs must compile and fail their named
assertions. Successful provider calls and genuine non-cancelled invocation-guard
reentry remain covered: that guard preserves an already-running invocation. This
is not a guarantee for arbitrary operations sharing a handle. A different operation
that fails pre-sign validation, or any sharer that is cancelled, can invalidate
the shared context and cancel its running owner. The future coordinator must
allocate a fresh handle/context per operation; this source does not isolate
arbitrary sharers from each other.

## Physical integration still pending

Architect `ans_79d9a9239f78f0eb` names Core for envelope/key namespace and Runtime
for custody/access control; actual key and B2/B3 remain the operator's decision,
routed by Architect. Exact field values were requested directly from both
owners. A service key file or code-signing identity is not silently substituted
for HIS Keychain-held approval key.

Council S1–S10 remain binding. Before physical finalization, B1 must pin software
versus enclave eligibility; enrollment ACL; exact tag/accessgroup and signed
App identity; high-S policy. The proposed profile is P-256/SHA256, fixed SecKey
MessageX962SHA256, raw64, X9.63 public point and no normalization/high-S acceptance;
this source supports the candidate without adopting real key admission. The
physical provider must check key type/size/algorithm support, derive the point
from the actual private key's public half, perform an exact-one data-protection
keychain query and honor fresh cancellable OS consent. No inferred ACL readback,
fallback key or algorithm negotiation. Ad-hoc build signing cannot qualify this.

Passing SHA256(MESSAGE) to the Digest API is cryptographically equivalent; the
future fixed Message algorithm is checked statically, not by an impossible
runtime mutant. Passing that digest to the Message API double-hashes and is a
meaningful negative case. B2 independent trust/actor-scope/revocation, B3 actual
consumer/authenticated submit/lookup/current-subject/receipt semantics, and C4
visible escaped/bidi-safe Today display remain separate, unimplemented gates.
