# Runtime work ledger

The ledger writes attributed, immutable SOW records to an existing organization
record checkout. Git remains authoritative; SQLite indexes are disposable. Nine
private-socket write methods are implemented: `ledger.open`, `ledger.transition`,
`ledger.claim`, `ledger.bind`, `ledger.find`, `ledger.close`, `ledger.say`, and
`ledger.ask`, and `ledger.rule`. Other ledger kinds
and mirrors remain unfinished.

## Protected startup configuration

`zeo daemon run` accepts `--work-ledger-stores` and
`--work-ledger-stores-sha256`. The first names a private, owned, canonical file;
the second pins its exact bytes with lowercase SHA-256 hex. These flags are
refused on install/start/stop/status and are not copied into a service plist.
Neither a socket caller nor a provider command can configure a checkout.

The document is a closed JSON object with schema `zeo.work-ledger-stores/v1`
and a `stores` array of one to 32 entries. Each entry contains:

| Field | Meaning |
| --- | --- |
| `organization` | Canonical organization identifier |
| `record_repository` | Exact GitHub `owner/repository` identity |
| `root` | Existing absolute canonical record checkout |
| `ref` | Existing configured `refs/heads/...` branch, also checked against HEAD |
| `git.path` | Absolute canonical executable path |
| `git.sha256` | Lowercase SHA-256 of that executable |

The same organization or repository cannot occur twice. Roots cannot overlap.
All entries must validate before the runtime installs the mapping. The loader
checks each checkout's origin, HEAD/ref and Git directory through the isolated
local Git interface. It never creates a checkout or ledger, fetches, commits,
issues a work grant, or starts a provider. No mapping is installed by default.

Executable ownership, permissions, path and hash are checked before each Git
command, including tree streaming. A later binary change refuses the operation.
The existing Git environment disables hooks, external filters, signing, ambient
credentials/identity, transports and lazy fetching. The runtime UID and platform
libraries remain trusted; these checks are not hostile same-UID containment or
an atomic kernel executable measurement.

## Write admission and recovery

A request selects an endpoint and a work session. The peer identity comes from
the kernel, not from JSON. Its process must be the retained managed provider
incarnation or a currently verified descendant. The runtime then fences the
canonical active endpoint, claimed run, exact binding/provider session, admitted
work packet and held work ownership. Lane scope and verb must match the packet's
explicit ledger grant. Operator-seat writers are refused.

The runtime supplies attribution, repositories, revision, predecessor, sequence
and record time. Fixed commands transform the current validated SOW rather than
accepting a replacement snapshot. Existing SOW schema 17 and corpus validation
remain in use. A claim's check text is attributed data, not proof of execution.

The guarded writer rechecks process custody and binding/endpoint leases after
checkout contention and history validation, before intent/recovery writes. A
complete durable intent is the operation admission point. Later expiry or
interruption never discards that intent. An exact retry needs current admission
and reconciles the same record/commit; a changed request conflicts. Cross-binding
administrative recovery policy remains to be implemented.

## Messages and mixed history

`ledger.say` accepts a body, sorted unique recipient seat IDs, optional same-lane
reply reference and scoped source references. The canonical project must declare
each recipient; operator recipients are refused. Declaration does not establish
current provider occupancy. A message is stored data, not provider injection or
GitHub publication. Source locators convey no authority.

Messages have a closed frontmatter schema and content-addressed `EVENT` filenames.
This is an explicit runtime extension; existing SOW records still use schema 17
and SOW/corpus validation. All records share one sequence and predecessor chain.
SOW revisions also retain a separate predecessor when a message intervenes. A
transition transforms the latest SOW, never the message body. Legacy serialized
SOW records remain unchanged when no message intervenes.

Message append, retained-intent recovery and fresh-clone operation replay resolve source/reply references in
committed configured-repository content under the checkout lock. Historical reads
also validate the complete histories of referenced lanes at the same Git snapshot,
including references in records outside the requested page. An iterative traversal
uses a disposable disk index for nodes and edges and visits each lane once. Missing
or foreign targets, same-lane forward references and targets dated after their
source refuse the whole operation. The in-memory frontier is capped at 256 lanes;
exceeding this resource budget refuses without returning a truncated result. The
index is still rebuilt for each operation; reusable indexes remain unfinished.

## Ruling requests and answers

`ledger.ask` appends a `ruling-request` SOW revision with status
`RULING-REQUESTED` and an `OPEN` entry in the existing `open_questions` shape.
The caller supplies a question ID, question, reason and evidence references;
the runtime fixes `requested_from` to `architect`. IDs cannot be reused within
the retained question list. The request follows the same canonical session and
packet admission, exact replay and SOW lineage rules as other writes. SHIPPED and
CLOSEOUT commands refuse while questions remain open; HANDOVER preserves them.
This records an obligation, not proof of Architect delivery or an answer. Automatic
delivery to the Architect remains unfinished. The socket fixture separately tests request replay/refusal and an
offline clone retaining the unresolved question through handover.

An organization-scoped Architect work packet can retain an exact ruling grant:
one request record (complete lane and content digest) and question ID. Ordinary
project grants remain project-scoped. The separate admission callback checks the
v2 organization topology, Architect identity, exact session/binding/provider and
held work ownership before exposing the canonical grant to a writer. Operator
and project-seat grants refuse. `ledger.rule` takes endpoint/session/operation IDs,
the exact request reference, question ID, and a closed command containing title and
body. The locator selects the retained grant; it cannot create one. The route uses
the separate Architect admission callback and holds the same peer and endpoint
checks through the guarded writer. Ordinary project write grants cannot answer.
Reads admitted through this grant retain it in the durable disclosure audit and
allow the usual audited cross-lane reads within the same record repository.

An answer and its linked SOW closure form one two-record transaction. The writer
checks the original OPEN question against the latest SOW, preserving other
questions, claims, status and prose. It allocates a number from committed ruling
owners and renumbering tombstones, without fetching or scanning working files.
The organization band is 200–999; exhaustion refuses the write. A canonical v2
intent retains both records, the original command/session/grant and parent commit.
One deterministic Git commit and ref update install both records. Exact recovery
finishes partial file materialization, retains a two-record receipt, and clears
only the matching active intent. The existing single-record format is unchanged.

Both records have explicit transaction membership and distinct derived operation
IDs. Historical reads require adjacent complete membership, matching attribution,
request hash and timestamp, the exact SOW transformation, and one introducing Git
commit. A page-one read refuses malformed later members. Fresh-clone operation
replay reconstructs the complete receipt; it cannot acknowledge only one member.
Ruling records use the existing `RULING-NNN-...` corpus path and relationships.
Their decision status is not approval, execution evidence or merge authority.

The storage API `QueryPendingRulings` prepares request discovery for delivery. It
returns at most 128 locators at one verified commit, each bound to the earliest
request that introduced the unchanged OPEN question. Later requests copying a
question do not create a new delivery identity. Resolved questions and terminal
SOWs are excluded; changed original questions or corrupt history refuse the whole
projection. Results are ordered by original request sequence, capped at 512 KiB,
and contain no answer grant. `ledger.rulings` exposes this lane-scoped projection
with the same endpoint/session/scope envelope as other reads and a closed empty
`query` object. It uses canonical reader admission and durable disclosure audit
before returning data. It does not admit an answer packet/session, dispatch a
provider command, or establish automatic Architect delivery.

## Read routing and audit

`ledger.chain` and `ledger.since` return metadata pages using the existing
snapshot cursor. `ledger.document` returns exact document bytes in chunks of
at most 256 KiB; its locator is an exact commit, record digest, offset and limit.
Every query validates the complete lane history at an ancestral snapshot.
Serialized results are limited to 512 KiB, leaving room in the service frame.
Locators do not confer authority. These APIs currently rebuild the disposable
index for every page or chunk, with linear cost in lane history.

Reads require the same managed peer and exact current session custody as writes.
They may cross lanes and projects within the canonical admission's organization
record repository. They cannot select a foreign organization or record repository.
The reader's original lane and the target lane are both retained in a private
disclosure audit under the configured checkout's Git control directory. Audits
contain identity references, timestamp, snapshot, method, exact request/result
hashes and result byte count, without copying raw document bodies.

Authority is rechecked after query work and before the durable audit, then again
before returning the result. Audit failure refuses disclosure. Each read attempt,
including a retransmission, has a distinct audit ID. An audit records an attempted
disclosure; it cannot prove the peer received the response. The result digest
covers the encoded result object, excluding the outer RPC envelope. Audit sidecars
are runtime evidence and are not required for reading an offline Git clone.

## Qualification limits

The isolated Linux fixture loads a pinned private configuration, launches an
actual managed protocol-helper process, writes through Unix sockets and reads
four resulting records, including a message, from a fresh local clone without a
GitHub call. It tests stable retry, undeclared recipients, missing sources, and
refusal of an unrelated same-UID parent and a foreign lane.
It is not a paid provider/model test or a live organization charter. Darwin
cross-compilation does not establish native runtime or window behavior.

Storage fixtures terminate message child processes at intent, Git-ref, working
record and receipt boundaries. They require a competing operation to wait for
exact recovery, retain one commit and stable receipts, then continue the SOW.
A fresh clone without private journals must replay the same message receipt and
refuse a changed body, seat or session. Separate child processes race two messages
and a message against a SOW transition, checking both bodies and revision lineage.
These storage children use trusted fixture admission; canonical session/peer
authorization is tested separately through the managed socket fixture. Process
exit coverage is not power-loss qualification. Imported-message replay also checks
valid, missing and foreign source references without changing Git history.

The internal full-document chain API retains its 4 MiB page limit; socket routes
use metadata and bounded document chunks instead. Reusable indexes, lane/blocked/
ruling/project projections, learnings/mirrors and distillation
remain outstanding. Loading storage configuration alone does not complete either
issue #717 or #719.

Ruling storage fixtures require one commit and stable two-record receipts after
real child-process exits at intent, Git-ref, each materialized record, receipt,
and active-intent clearing. Separate fixtures require offline replay and refusal
of altered commands, sessions, incomplete history and unrelated closure changes.
The managed Architect socket fixture requires answer/replay, exact-target refusal,
project-seat refusal, unrelated-parent refusal and offline answer/closure readback.
These are isolated fixtures, not live provider delivery or native qualification.

## Prepared delivery admission

The trusted organization primitive `AdmitRulingDelivery` prepares an Architect
packet/session for one exact pending request. Its runtime caller must independently
verify the original admitted request and current unchanged OPEN question through
a required guard; a pending-query locator alone is not admission authority.
Canonical organization binding and ownership locks remain held during journal
admission, and the guard is rechecked around retained effects.

An immutable request-derived identity retains the original binding, packet,
session and timestamp before packet/claim/session publication. Complete records
are installed without overwriting retained bytes, read back through private
no-follow descriptors, and synced with their directories. An exact retry recovers
the same identity. A released, handed-over, changed or foreign ownership head is
refused instead of acquiring a new epoch. Changed bindings and malformed retained
intents require separate recovery; this primitive cannot silently migrate them.

Configured delivery sweeps call this primitive before lifecycle command admission.
Interruption and contention fixtures exercise admission recovery and release
fencing; they do not establish native power-loss recovery.

For `ledger.ask`, the service now retains source authorization under the canonical
source binding and ownership locks before calling the append writer. It pins the
exact command digest, question ID, packet and session with a stable timestamp.
An interrupted append can leave an authorization without a committed request;
that record alone never permits delivery. Unknown or unsafe retained authorization
refuses the append callback. Replay preserves the original admission bytes.

`ReadRulingRequestOrigin` separately verifies a completed local append against its
private intent and receipt, exact committed request, introducing commit and parent.
It refuses active/unfinished writes or changed witnesses. A fresh clone remains
readable but cannot manufacture the private runtime witness. Matching that origin
to retained source authorization does not require the source session to remain
open; delivery still requires an unchanged OPEN question and current Architect
admission. Dispatch and readback use the configured lifecycle path described below.

Pinned store entries may also declare up to 32 total project-level
`ruling_sources`, each containing the existing project topology and a private
`binding_root`. Loading validates the complete mapping before installing any
store or source. Duplicate projects, shared/nested journals, overlap with a
record checkout, foreign organization and unsafe roots refuse. The runtime
retains each journal's physical directory identity and checks it on later reads.
No per-lane configuration or live source endpoint is needed.

The source inventory discovers lanes from retained ask authorizations. It reads
at most 4096 authorization records and retains at most 128 distinct scopes per
journal; exceeding either bound returns a capacity error with no partial result
and leaves all obligations intact. Incomplete and resolved requests remain in
this historical inventory. Each actual delivery still requires independently
verified current OPEN history and completed local provenance matched to the
source admission. Corrupt records refuse the complete inventory. This initial
scan is bounded but rebuilt on each call; reusable indexes and retention remain
outstanding. No inventory read itself creates a journal, packet or provider call.
An optional organization store entry's `ruling_target` selects one retained
Architect endpoint by ID. With that target configured, each supervised sweep
selects one project, discovered lane and pending request using disposable fair
cursors. Source provenance and authorization are re-read before destination
admission. The destination must still be the canonical organization Architect.

The exact admitted packet/session determines a stable lifecycle command ID,
instruction and timestamps. No follow-up injection is allowed. A bounded census
of at most 4096 retained lifecycle commands refuses a new command while any
earlier command for that endpoint is unresolved. Exact retries read the original
command. A separate runtime verifier matches the complete command to retained
source and destination evidence before command recording and inside the provider
operation immediately before injection. Missing verification refuses. Readback
of an already dispatched turn remains possible after the question is resolved.
Destination readback requires the original epoch-1 ownership claim; a later
generic session reopening does not revive the old dispatch authority.

Unknown provider outcomes remain held after restart; the sweep cannot reset or
reinject them. Sources without a target continue to support inventory only. No
default source or target is installed. One integration fixture starts with a real
managed source ask and uses a fake destination returning an unknown reply to test
dispatch identity and restart retention. A separate managed-child fixture reads
the dispatched instruction through the production provider driver, uses its
admitted session to read the original request and answer over the socket, and
returns a receipt with the actual provider turn fence. It requires one injection,
one answer/closure pair, exact replay, no subsequent reinjection and an identical
offline clone. These are controlled helper processes, not paid-model judgment or
native operational qualification. Durable per-obligation diagnostics,
broader adversarial recovery and native acceptance remain
required.

Completed-answer provenance has a separate read-only runtime API. It discovers
the unique answer to an exact original request/question in fully validated
committed history, then verifies the private v2 append intent, its canonical
destination session, both receipt members and the introducing commit's parent.
It does not accept a caller-selected operation or receipt. An active append,
missing or changed private evidence, a different session, or a clone without
the local journal refuses. Later lane records do not change the original proof.
The reader never repairs an append, clears an intent, calls a provider or releases
ownership. Its witness is only one input to the finalizer; an
accepted lifecycle receipt and exact retained delivery ownership are also needed.

A trusted organization finalization primitive prepares a stable completion intent
before releasing the original delivery claim. Its runtime callback must prove
both the accepted lifecycle receipt and the completed local answer provenance;
actor assertions or a resolved status are insufficient. Binding and ownership
locks cover repeated verification and durable writes. Exact replay accepts only
the retained original claim or its own complete epoch-2 release, preserving the
first intent's timestamp. Missing private claim bytes, contradictory finalization
receipts, changed proof or binding, foreign releases and later ownership epochs
refuse without overwriting ownership. Storage fixtures cover interrupted writes
and retries; process-death/native qualification remains outstanding.

A supervised completion sweep visits retained delivery intents independently of
the pending-question query. Its directory census is bounded to 4096 selectors
and refuses unsafe names, aliases or overflow without truncation. An intent alone
does not prove complete admission. The sweep requires the exact deterministic
command, an accepted completed receipt, one injection and the unchanged claimed
process incarnation under lifecycle admission/run locks. Historical source
provenance and configured journal authorization are verified separately from
dispatch's still-required OPEN check. Local answer provenance and endpoint
fences are rechecked during finalization under the existing lock order. No live
provider call occurs. Pending, unknown or mismatched outcomes retain ownership.
The controlled managed round trip requires exact epoch-2 release and stable replay
after reopening coordinator configuration, while preserving one command,
injection and answer pair. Durable diagnostic projection and wider adversarial
completion qualification remain separate acceptance work.
