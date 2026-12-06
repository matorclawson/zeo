# Credential lifecycle preparation, doubles only

SOW: zeoapp#294. Architect `ans_9d65dabbf1f1e7ca` authorizes this separate
source stage after PR97's verdict. PR97's exact040d native qualification does
not qualify these changes. No production composition or credential operation
is enabled here; no daemon, CLI credential import, file credential fallback,
signing, entitlement installation or activation is introduced.

This succeeds PR97's save-only first-read baseline in connect-instance-source02.md.
It adds guarded loading and rotation modeling; the baseline's lack of those
methods is superseded here.

Council P3 follow-through: only composition chooses origins. There is no
default destination, public raw-origin initializer or admitted production
composer. The recording composer uses reserved `.invalid` hosts and requires
an explicit test transport; recording tests do not point at production.
Future production composition needs its separate admission/root decision.
The other P3 remains an explicit limit: Swift strings and intermediate Keychain
JSON Data are plaintext copies in memory, without zeroization. Redaction is
not a secure-memory or OS-enforcement claim.

## Guarded loading

`OperatorConnectKeychain.load` runs the same Developer ID/team/App/group/debug
gate as save, before any item lookup. The lookup is confined to the App's own
service/account/data-protection access group, noninteractive and nonsync.
Only a missing exact item returns absence; locked/unverified/corrupt items
refuse. The response must be at most32KiB and have exactly the App schema and
session fields. CLI/future/unknown-field records refuse, including a future
pending-record envelope: an old reader cannot extract credentials from it.

Expired access with an unexpired refresh credential can be loaded for an
explicit decision. Loading performs no network call, refresh, re-pair or
deletion. All automated tests inject the item reader and signing identity;
no real signature inspection or Keychain call occurs in tests.

## Source-only rotating request

Connect source `eb397eeb2a01c8dbc89c76e809263a74e76f7bc5`,
`app/identity/devices.py:290`, preserves device_id and owner/application binding
when refreshing, replacing the old pair. The prepared client sends only
`refresh_token` to `POST /v1/device/token/refresh`, never an application/org
selector or borrowed bearer, and refuses a changed device_id. This is pinned
implementation input, not an adopted application/grant contract or live proof.

`OperatorConnectLifecycle` requires an injected rotation vault with checked
revision/ticket semantics under a shared coordinator lease:

1. Restore ready/unexpired access by a read only; expired access needs an
   explicit refresh decision. Pending/ambiguous state requires owner recovery
   and never returns the old credential to the client.
   Current access and known grant-renewal state cannot trigger rotation.
2. Persist pending against the exact observed revision before any rotating POST.
   Failure to persist sends zero requests.
3. On a valid same-device reply, commit the replacement against the pending
   ticket before any authenticated read.
4. Lost/cancelled/invalid replies or failed replacement commits leave ambiguous
   state. If that write also fails, pending still blocks reuse. No old ready
   state, automatic retry or re-pair is substituted.
   As Connect clarified, timeout, cancellation,5xx and401 after acknowledged
   pending are all ambiguous. Old-token replay is harmless to the server
   (compare-and-delete allows one winner and an old token returns401), but the
   App forbids it to avoid mistaking a late refusal for a known outcome. There
   is no idempotency key or recoverable reply; owner WEB reauthorization is the
   recovery. These are owner source facts, not independent served proof.
5. A later GET refusal does not undo a confirmed credential replacement.
   `grant_expired` still points to owner WEB renewal; refresh does not renew
   application grants. Transient read failure can be read again explicitly.

## Lease lifetime and deliberate local clear

The lifecycle acquires one lease before reloading, and retains it through
pending acknowledgment, the single refresh POST, replacement verification and
the metadata GET. Restore holds the same kind of lease across its GET. A fresh
ready snapshot must still equal the intended session immediately before use.
Every terminal path releases the lease, including cancellation and ambiguity.
A competing model gets busy rather than borrowing a session or blocking the UI.
Every model must share the injected coordinator; two unrelated coordinators do
not establish a process-global fence, and no actor establishes an OS fence.

Clear uses that same lease and remains available Offline. Ready state can be
cleared deliberately; pending/ambiguous state requires the exact displayed
device/ticket confirmation. Cancel leaves it untouched. A verified owned item
with an unsupported value has an unrecognized state, no extracted credential
or invented ticket, and a separate explicit clear confirmation. A stale
unrecognized confirmation cannot delete a newly ready item. Locked/unverified
item reads refuse clear as well as automatic authentication. Expiry never
automatically deletes, upgrades, pairs or refreshes an item.

Clear invalidates the old lease before exact deletion and reports signed out
only after confirmed absence; a delete failure stays unavailable. An already
absent item clears idempotently without a delete. Recovery context is local
presentation state, not serialized, exported or logged. The model explains that
local clear does not end the server grant, revoke a device or resolve an
uncertain rotation; owner WEB recovery/revocation remains separate. The actual
confirmation sheet is not implemented by this model stage.

**The real refresh writer is OFF.** The uncomposed transition coordinator now
implements the leased protocol over injected items. There is no production
items implementation or composer, and `OperatorConnectKeychain` intentionally
does not conform. Tests retain synthetic item state across model recreation,
exercise held POST/GET and cancellation, and use continuation gates to test
reentrancy. This proves model ordering/refusal only, not durable storage,
process-crash persistence, a physical Keychain update, cross-process fencing or
legacy-writer exclusion. The v2 item encoding/schema and receiving remain
separately gated; no v1 upgrade is introduced.

Actual signed operator-Mac loading/enforcement, durable rotation, live Broker,
GUI and organizational authority remain NOT_RUN. The App's default Services
composition is unchanged/unavailable. Source tests and backend shared-account
metadata do not admit Runtime/Architect operations. The studio stays untouched.
