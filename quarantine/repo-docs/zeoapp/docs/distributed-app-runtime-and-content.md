# App, Runtime and content across devices

Operator-adopted council return, 7 October 2026, supersedes the earlier
placement: operational Runtime targets ENG-UK; matormini is for development.
The everyday App runs on the iMac; terminals run on admitted hosts. Org
content must be available remotely and kept locally for fast reading. This records
that target, the existing implementation and the remaining owner interfaces. It
does not move a service, enroll a device or establish connected acceptance.

## Placement and ownership

```mermaid
flowchart LR
    Origins["Remote org repositories and tickets"] --> Catalog["Canonical records and associations\nLedger / source owners"]
    Catalog --> Runtime["Operational Runtime on ENG-UK\nScoped reads, messages, receipts and work"]
    App["Zeo App on iMac\nNative UI, local SQLite, drafts and outbox"] <-->|"Authenticated scoped protocol"| Runtime
    Runtime <-->|"Owner-supported session interface"| Mini["Terminal host: matormini"]
    Runtime <-->|"Owner-supported session interface"| Eng["Terminal host: ENG-UK"]
    Runtime <-->|"Owner-supported session interface"| Other["Other admitted terminal hosts"]
```

The App presents and captures the person's work. Runtime owns operational state,
delivery, decisions and effects. Each terminal remains owned by its host and
actor. Closing the App or losing the network must not terminate Runtime, a
terminal or an actor. Build location and App location are independent: the
authorized native build/test host remains ENG-UK-0006 as zeobuild. This direction
does not migrate that account or identify the iMac as ENG-UK.

GitHub currently provides remote org repositories and ticket/comment source.
Canonical record publication and associations stay with Ledger and source owners;
Runtime supplies the supported operational interface. A Runtime-side projection
can serve those sources without becoming another record authority. Pending records
and prepared SOW packets retain their publication state; import does not promote
them to canonical records. A separately hosted content service is possible later,
but is not required to establish this arrangement.

## Connection already implemented

`OperatorConnection` in `app/Operator/OperatorModels.swift` supports local and SSH
modes. For an App on another Mac, SSH is the existing transport: a dedicated
enrolled device key reaches a server-controlled forced command. It transports
bounded, request-correlated JSON frames, not shell commands. Strict host pins,
the enrolled Runtime server identity and operator identity are checked;
`OperatorGateway` checks hello before sending a non-hello operation. Device
capabilities and organization/project scope determine what is permitted.

The App imports pairing references in Settings. It does not contain Runtime
credentials, borrow an actor's SSH identity, open Runtime's private database, or
use a terminal as its control channel. Host addressing and the enrolled server
identity are different: reaching a machine does not prove a Runtime is paired or
ready. Server epoch changes, expiry and revocation require supported reconciliation
or renewed pairing; a cached successful hello does not grant current authority.

The October 7 development arrangement is **ENG-UK App → ENG-UK loopback gateway →
independent development coordinator**. It is a first-exchange qualification route,
not evidence of iMac → operational Runtime deployment. Its identity files remain on ENG-UK;
they must not be copied to the iMac as a shortcut. Actual operational endpoint,
installed gateway identity, iMac enrollment and host pin need owner readback before
claiming that target route works. No network/account/key configuration changes
are made by this design record.

## Fast local content without a second source of truth

The App should open its last verified local view immediately, search locally, and
refresh in the background. Browsing must not require one network round trip per
row or an entire discussion rendered at once. Original bodies, source links and
source-declared metadata remain available; generated summaries are separately
identified aids linked to the source revision.

The current `OperatorReadingDatabase` is a SQLite-backed `OperatorReadingSource`:
it imports screened saved sources transactionally, namespaces source identities,
checks body hashes, indexes full-text search and returns bounded pages. Replacement
includes edits/deletions and rolls back on invalid data. `OperatorLocalReadingWork`
keeps reading positions, read state and drafts separately. These behaviors are
qualified in the reading trial. **The shipping shell still defaults to stand-in
stores; it does not yet wire this reader to an authenticated remote sync adapter.**
Saved import and Runtime message history are not a complete org synchronization
service.

The next content interface should supply a scoped catalog and bounded source
pages with canonical organization/project/stream IDs, source IDs/revisions, body
digests and publication state. It needs an identifiable initial snapshot and a
supported continuation/reconciliation boundary. A history pagination cursor alone
is not a change feed or a snapshot consistency token. Once the owner returns that
contract, the App can implement it behind `OperatorReadingSource` and retain the
local SQLite projection instead of fetching source from views.

For the first slice, verified complete snapshot replacement is acceptable. Future
incremental synchronization must cover updates, deletion/withdrawal, permission
changes and checkpoint expiry; reconnect with a gap triggers supported resync.
Apply a received generation and its checkpoint in one transaction, then notify
views. Partial downloads leave the last complete generation usable. A failed sync
must preserve drafts and reading positions. Cached source is inspectable according
to the explicit offline/access policy; confirmed revoked scopes must not remain
available through an unrestricted stale index. Scope withdrawal, local retention
and private content policy need explicit owner semantics before live sync.

The UI distinguishes connection from content freshness: for example, "Offline —
saved locally" and a last synchronized time. Online means current authenticated
Runtime access; recipient readiness and content age remain separate facts. An
online gateway is not proof that an Architect has answered, a task was admitted,
a terminal is live or a record is current. Pending sends say queued or reconciling
until the actual Runtime receipt establishes their outcome.

## Human work, messages and terminal sessions

Navigate organization → project → stream using canonical identities. New work
must retain the chosen scope. Unknown historical association is Unassigned;
deliberately company-wide work is different. Neither a matching title nor a
process name supplies an association.

The durable Intake outbox already retains original bytes and operation identity
through interruption. The enrolled organization/project routing change prevents
cross-organization redirection. When a reply is lost, reconcile that same operation
with Runtime rather than issuing a new request that might duplicate delivery.
Local draft persistence is not server delivery, and server storage is not recipient
acknowledgement. Synchronizing private drafts/read position across multiple App
devices is a separate feature; it is not implied by caching remote org content.

A to-do can request a canonical stream through a supported operation and retain
the returned receipt and reverse link. That creation contract is still pending;
existing message/history/wake methods must not masquerade as stream creation.

Each terminal entry needs an owner-returned host identity, stream association,
session identity and incarnation/lifetime. Runtime's current operational binding
and the terminal host's actual owner determine what can be shown. Existing
Development Details has admitted local read-only console support; general
distributed terminal discovery/control is **not** established by it. The owner
contract must define remote discovery, capture/output continuation, replacement,
disconnect, revocation and supported bounded transport. Read-only output comes
first; input and resizing require separate capabilities. An App pane closing does
not release or kill the underlying terminal.

## Delivery order and acceptance

1. Complete the existing real development App post → Runtime durable storage/wake
   → explicit recipient ack → causal answer → Rod disposition → interruption and
   restart with the original operation and no duplicate.
2. Verify actual Search toolbar/Shift-Command-F and normal App close behavior on
   the already qualified App in a currently attended build-host session.
3. Obtain the actual iMac → operational Runtime endpoint/enrollment and demonstrate that
   Runtime and terminal sessions survive client closure and a network interruption.
4. Consume the owner-supported catalog/content contract; wire the shipping local
   reader; show immediate cached opening/search, background refresh, transactional
   update/withdrawal, reconnect recovery and preserved reading/drafts on real org
   data. Record cold/warm timings, bounded memory and scroll behavior rather than
   assuming GPU acceleration solves data or layout stalls.
5. Attach owner-returned active streams and remote terminals, then expand task
   creation and historical mapping. A full historical catalog does not block the
   first real conversation.

RT owns the operational endpoint, scoped enrollment, receipt/status/history and
session bindings. Pomar/host owners own execution and terminal lifetimes. Ledger
and source owners own canonical records/catalog associations. ZEOAPP owns the
native presentation, local projection, synchronization adapter and durable human
outbox. These boundaries are the implementation handoff, not a request for Rod to
inventory credentials, select another executor or manually classify old tickets.

Related implementation contracts: [native client](operator-native-client-v2.md),
[Operator gateway](operator-gateway-v1.md), and
[console geometry](console-geometry-v1.md). Actual first-exchange readiness is
tracked in [ZEOAPP #765](https://github.com/rodriveracom/org-zeroemployeeorg/issues/765).

## Adopted October 7 topology correction

Council765#6044808546 explicitly adopts later RT ruling763#6044370982: one
operational Runtime authority per organization on ENG-UK, development on matormini
or a separate ENG-UK instance, App on iMac. This supersedes the earlier matormini
operational placement and is a target, not a completed migration. Runtime identity
is independent of hostname. ZeoConnect owns shared sign-in/device-runtime registration
and scoped external access; Runtime retains organizational authority. Sign-in,
reachability and permission remain separate. Future authenticated network transport
and resumable synchronization are owner interfaces, not implemented by the current
SSH development route. Each App device has separate enrollment and durable outbox;
private draft/personal-plan synchronization needs an explicit policy before mobile.
Do not synchronize live SQLite/WAL files through a shared remote folder.

The next product milestone is one connected work journey using existing identities:
personal capture → project context → supporting discussion/document → request →
answer → reviewed result → authorized decision. Personal completion never accepts
organizational work. No cloud relay/content service is required before the first
real development exchange.
