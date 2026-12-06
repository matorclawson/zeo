# Messenger content connector preparation

## Provisional inbox export consumer, October 10

`OperatorMessengerGateway.export` prepares a bounded JSON consumer against
Messenger PR22 source `bc34fbfefe67680acfcf5161506ce09a05b97cf5`. It is not wired
into the shell, and no export API or operator principal is admitted by this code.
That owner candidate is stacked and in review, not installed or served.
The pinned CLI file `bin/zmsg`, which contains the inbox-export/v1 shape block, has SHA256
`b42195fa69b98e19affe6a7534dcbbc63ad379d8ed0270cedeba8a2540c1c48c`;
server source `cmd/zmsgd/main.go` SHA256
`6e5c251a792bc03e1734cfcb6bbe700d8f18620371835cf9a11d20f4a4ed14d8`
returns the existing `{exit, output}` envelope around the JSON content.

The explicit request uses POST `/v1/export`, `format: json`, and a typed mode:
outstanding, all, or since an explicit `(created_at, post_id)` watermark.
There is no caller file path, Markdown fallback, acknowledgement, answer,
automatic retry, token issuance or watermark persistence. Outstanding is a
current unanswered snapshot; since is creation order, not a complete state-change
feed. An empty response returns no new watermark. A future SQLite consumer must
commit its projection and incremental position together, scoped to the actual
principal/source, and must never advance the creation position from outstanding.
Order and since guards pad fractional seconds to nine digits for comparison
only, treating no fraction as nine zeroes, then compare `(time, post_id)`.
For example, `.4Z` precedes `.41Z` even though raw string order reverses them.
Equal instants use the post ID tie-breaker. Stored timestamps, request cursors
and returned watermarks remain verbatim; no floating-point conversion is used.

The client preserves the existing API bound: 256 KiB decoded CLI output and
`6 * 256 KiB + 1024` encoded envelope bytes, including streamed replies. The CLI's
4 MiB export limit does not enlarge zmsgd's 256 KiB combined-output cap. Request
timeout is 210 seconds, covering the owner's separate 180-second export timeout;
cancellation, redirects, compressed replies, offline transitions, HTTP refusal,
CLI refusal and malformed content fail without retry or exposing diagnostic
text. HTTP 413 maps to the bounded limit failure; narrowing is an explicit caller
choice, with no automatic retry or cursor movement. Configured
headers/cookies/credential storage remain disabled.

The parsed snapshot validates declared seat/mode/count, raw-null versus effective
generation1, strict fields/types, duplicate keys, post uniqueness/order, since
position and last-item watermark, declared log states and caller delivery scope.
Missing delivery metadata stays unknown. Body text and optional subject/relation
fields are retained without executing them. Sender attribution stays claimed.
The JSON candidate has no per-item `sender_identity` or body digest field; no
authenticated sender, verified owner body hash or signed metadata is invented.

Independent source inspection returned two content findings to Messenger:
successful JSON was contaminated by stderr contact warnings because the server
combines streams, and Markdown's tab-separated reader shifted fields when a
subject was empty. The pinned successor keeps stdout content clean, preserves
empty base64 fields with a non-whitespace delimiter, adds regression fixtures,
and maps server output overflow to HTTP 413. Those fixes and the pinned source
files were independently inspected, without executing foreign candidate
code. The App still refuses contaminated JSON rather than attempting to remove
private warning text. Native URLProtocol fixtures exercise this preparation;
they are separate from owner execution claims. Static assertion/function counts
do not establish execution. Compilation/native/connected/GUI results must be reported
against their exact source receipts. Owner installation, serving and exact
qualification remain prerequisites to live wiring.

Rod's relayed direction is to interface as the authenticated human operator.
Development `zeoapp` is not that principal. Issuer ownership, isolated key custody,
token/node contract, verification and enrollment are pending the operator/council
decision routed through Architect. No nodes-file change, shared-account key or
Runtime grant reuse follows from this reader. Displaying an operator-produced
artifact elsewhere does not grant live acknowledgement or response authority.

Rod's October9 direction is to use Zeomessenger for conversations and document
delivery, moving the App away from GitHub as its UI/data transport. Ledger retains
canonical records; Messenger carries conversations/dispatches and can serve a
derived record projection; Runtime retains execution/actor/effect authority.

## Recorded mailbox inspection

The initial inspection read `rodriveracom/zeomessenger` main tree
`de6bd6c4e6be8ebe508a78bc614f761c53789aca`. Its README and `cmd/zmsgd` implement
REST `/v1` and MCP `/mcp` on the tailnet. Actual GET `/v1/version` reports serving
build `ab9155517b50c1bf344c3f748513e59f2c24eb29`; GET `/v1/whoami` confirms this
matormini session's `zeoapp`, generation1. These are verified mailbox reads, not
record/catalog synchronization or an iMac deployment.

Current REST reads return `{exit, output}` containing **CLI text**, not typed
catalog/message objects. `GET /v1/messages/{id}` invokes `show`, without an ack.
`POST /v1/ack/{id}` is separate. MCP `zmail_read` acknowledges, so it is unsuitable
for background prefetch. The CLI output is limited to256KiB; an oversized inbox
fails rather than supplying pagination. The inspected source has no record-body
resolver, structured catalog, page cursor or change feed. Dispatch `record_ref`
is a doctrinal requirement whose exact schema belongs to Ledger; the App does not
invent it from a path, message title or mutable URL.

Ledger initially held Messenger pending a dedicated-seat handover. Its earlier
`record_ref/v1` design path was absent from canonical main at that inspection;
subsequent source pins and owner adoption remain distinct. The later inspected
merge `e2a7d090` changed deployment/backup/council files, with unchanged REST source.
These are dated observations, not a fresh served catalog qualification.

Ledger's October9 SOW103 at `47deafc8c0e9e19953626c1354448f1f20480ec5` and its
seat notice assign Messenger server, CLI/client, wake and read-transport work to
`zeomessenger`. Ledger retains canonical records, record_refs, org memory,
Recorder/importer and catalog semantics. Messenger will own the catalog read
transport with Ledger; `messagelog/` stays reserved for Runtime. The seat is
registered; its October9 first return reported no proposed, adopted or served
catalog/body API at that time. Ledger's later ACTIVE Recorder DESIGN-03 pin below
and later DESIGN-05 supply socket-side semantics. The public proxy mapping, exact typed
fixtures and implemented serving are still pending. App does not guess a route,
and no endpoint deployment or connected acceptance follows from handover. App has
sent its first scoped catalog/body request to `zeomessenger`.

Messenger owns HTTP shape, node-bound seat identity/single-scope binding,
page/cursor refusal, response bounds, generation-check surface and server-side
body verification. Ledger defines canonical identity/ref/version, declared
hierarchy/kind/chain/status/unknown handling, generation meaning and authoritative
withdrawal/gap/offline policy. The App will independently verify the exact body
before SQLite installation; server verification does not replace that check.
These ownership boundaries are not an adopted wire schema. Checked node/seat
allowances must exist for the actual App host/principal before a live read, and
same-node seat convention does not establish human iMac custody. The new owner
reports its own node allowance gap to Ledger/operator; App does not edit grants.

A fresh App GET `/v1/version` still reports build
`ab9155517b50c1bf344c3f748513e59f2c24eb29` and binary SHA
`cc1a8b649a2f28bd42307d1e310064a705beb66a71726da035328502ff82ef50`.
Handover source main `288e4d4887b16be243a0bc7131fb89fd781e92da` is a separate
source pin, not evidence that the served build changed. No Messenger service,
deployment or private data store was modified by App.

`OperatorMessengerGateway` prepares only implemented GETs: version, identity,
seats, inbox, message/show and a short bounded watch. It validates the explicit
origin/seat/id, sends exactly `X-Zmail-Instance`, disables cookies/credential
storage/caches/additional headers, refuses redirects and buffers bounded replies.
Plain HTTP is allowed only for the already supplied tailnet origin
`100.123.206.49:7743`; a future owner-supplied HTTPS origin uses normal TLS.
HTTP authorization refusal is distinct from outage and malformed output. No
ack/send/reply, guessed record path, token provisioning or automatic retry exists
in this reader. It is not wired into the shipping shell yet.

The service validates each request's tailnet node and node-to-seat allowance.
Same-node seats currently share that allowance: a successful `zeoapp` read on
matormini is not individual seat isolation or the operator's iMac admission.
Rod's App should use the owner-assigned human principal on his enrolled node;
the App must not substitute this development seat or copy a build host's identity.

## App storage and smooth reads

```mermaid
flowchart LR
    Ledger["Ledger: canonical versions and access"] --> Projection["Messenger: scoped metadata and immutable body projection"]
    Projection --> Sync["App: bounded background synchronizer — contract pending"]
    Sync --> SQLite["Existing SQLite projection + FTS"]
    SQLite --> Hot["Bounded memory cache, coalesced reads"]
    Hot --> Reader["Native reader, bounded visible page"]
    Private["Separate durable human work: drafts, positions, outbox"] --> Reader
```

`OperatorCachedReadingSource` wraps the existing `OperatorReadingSource` and
SQLite implementation. It retains a16MiB encoded-payload hot set/128entries,
coalesces simultaneous identical reads, and bounds unique in-flight work to8.
Cache keys include the complete page/search/filter/anchor request; long keys
are refused. Oversized values are read but not retained. Least-recently-used
eviction affects memory only, never SQLite, an operation, evidence or a draft.
This is an encoded payload budget, not a claim of16MiB total RSS; native resident
memory/renderer measurement remains necessary.

Before exposing a committed new generation, changed source/principal/scope or
confirmed access withdrawal, call `invalidate()`. It clears the hot set and
cancels prior loads; late results are rejected even if the source ignores
cancellation. In-flight accounting retains canceled reads until they actually finish, so repeated
invalidation cannot start unbounded work on an uncancellable source. Payload cost
is encoded once per retained result rather than twice.
Source failures are not cached. Production wiring must use the
owner-defined offline/revocation policy and commit cache invalidation with its
view update. These primitives do not themselves grant stale offline access.

Keep the existing SQLite projection and FTS for local opening/search. Keep
private drafts, reading positions and outcome-unknown submissions in their
existing separate durable stores. Never sync live SQLite/WAL files between
devices, copy a1.5GiB cache per run, or call local persistence a delivery receipt.
Use one compatible projection per source generation, SQLite-supported
checkpointing after writers/readers finish, and reference-aware retirement.

## ACTIVE Recorder read semantics; nothing served yet

Ledger supplied `recorder-intake/v1` DESIGN-03, ACTIVE and agreed on Messenger's
review, at `rodriveracom/org-zeroemployeeorg@3bbc6f997bed5b81a68c0e34e74e2f0eb930d81a`,
`projects/zero-employee/design/recorder-intake-DESIGN-03-submit-and-read-contract.md`,
SHA256 `df6fc676621f6f7bc232ea7a5c3f27b5f323f1c266ec525faae145232a429b8c`.
App independently matched its body digest and Git blob. This is an agreed
Recorder semantic pin. DESIGN-05 incorporates DESIGN-04 and DESIGN-03 and governs
where it differs, at the same repository's
`d1e8415c0267daf13a9b202d15002f0de458fecd`,
`projects/zero-employee/design/recorder-intake-DESIGN-05-read-bytes-rows-and-grant-invalidation.md`,
SHA256 `d8140ef018d973772172db471870d1669778c1c3f0c78471cbb2a09e18bd2857`.
App independently matched that body digest and Git blob too. Neither is an
implemented/served public Messenger API or a claim of canonical-main integration.
Recorder implementation and exact fixtures are still owner work.

The read contract names socket-side `GET /v1/records/<ID>[?rev=N]`,
`/v1/list?org=&project=&kind=&status=&cursor=`, `/v1/search?q=&org=&cursor=` and
`/v1/blobs/<sha256>`. DESIGN-05 pages carry per-org `snapshots` containing
`generation` and `as_of_commit`, a global `grants_generation`, at most 200 items
and `next_cursor`. A cursor binds all those snapshots and the grants generation;
a cursor from an older generation receives `410 Gone`. Discard only the
interrupted listing's staging/cursor and resync without silently skipping or
mixing generations. Private drafts, positions and outcome-unknown operations
remain durable.

Body results carry the whole stored UTF-8 file in `content`, including frontmatter,
plus `content_sha256`, the full `record_ref`, a parsed convenience `frontmatter`
and `withdrawn`. Hash the UTF-8 bytes of the decoded content string, never a
reserialized frontmatter/body, and compare both digest fields. Content is
authoritative over the convenience parse; an old requested revision remains
unchanged with its own reference. Pages declare id/rev/org/project/stream/kind/
title/status/author/author_assurance/updated/withdrawn/full record_ref. Unknown
stream and imported author use `null`; missing status uses `"none"`. A legacy
path is an alias and cannot supply project or stream by guessing.

Superseded, voided or operator-withdrawn records remain listed with
`withdrawn: true`. Every request checks Recorder grants, separately from the
proxy's checked node/seat allowance. `author` and `author_assurance` must be
preserved: `local-asserted` is unproven, not silently upgraded to `whois` or human
custody. Unknown values stay unknown. `watch`/subscriptions are outside v1;
mailbox acknowledgments and timeouts are not catalog authorization or a delta.

The public `zmsgd /v1/record/*` mapping, typed JSON versus existing CLI envelope,
byte bounds, read error status and principal/scope/filter/order cursor binding
must be pinned by Messenger. App will not send/trust proxy-only `X-Zeo-Seat` or
`X-Zeo-Seat-Assurance` as self-created authority. The proxy derives checked
identity and the Recorder owns its local `whois`/`local-asserted` semantics.

DESIGN-05 closes the three semantic questions App returned to Ledger: exact
referenced bytes, typed catalog metadata and grant invalidation/cross-org
snapshots. `grants_generation` rises on every grant change even without a content
change. Re-request every cached page/body/search before showing it as current
when it rises; drop an org's cached data upon its `no-grant` refusal. No grants
means `no-readable-principal`, distinct from an authorized empty page. There is
no offline lease: unreachable data can only be shown marked stale with its
snapshot/grant generations, never as proof of continued authorization. An
unchanged content generation cannot imply a still-valid cached grant.

Exact public wire fixtures and proxy policy still precede verified SQLite body
installation/production cache behavior. The independent read slice does not
wait behind a whole Runtime transaction migration. No endpoint, access grant,
watch-based synchronization or canonical acceptance is invented.

## App consumer requirements — active semantics, fixtures pending

The App sends read transport/API requests to `zeomessenger`, coordinated with
Ledger for record identity, canonical catalog semantics and access policy.
No endpoint names below are invented or enabled. Owner-adopted contract/fixtures/
source pins must precede a network catalog/body adapter.

The Messenger owner accepts the initial fixture cases as a starting set, not
pinned fixtures: empty/final page, cursor refusal, wrong scope/generation, oversized
response and body-digest mismatch. Add a principal with no readable records and
a valid scope whose generation moves mid-page. The draft must specify explicit
refusal/restart behavior so a partial page cannot install a mixed generation;
access refusal must remain distinct from an authorized empty result.

| Read surface | Required information and behavior |
| --- | --- |
| Bootstrap/capabilities | Explicit service/dataset/principal/scope identity, schema version, supported reads and offline/access policy; build hash alone is not a data authority epoch. |
| Catalog | Metadata-first organization→project→stream hierarchy; stable IDs, source-declared kind, chain/status/publication state, title/preview, timestamps, exact canonical reference/version/body digest. Unknown associations stay Unassigned. |
| Catalog pages | Stable snapshot/generation, byte and count bound, opaque continuation bound to caller/scope/query/order; no implicit newest live data mixed into a partly read generation. |
| Record body | Fetch the exact referenced immutable version; original bytes and digest plus canonical provenance. Verify before cache installation. Summaries are separately labeled/derived and cannot replace source. |
| Conversation pages | Stable message/parent identities and revision/provenance; bounded body bytes and contribution count, category metadata and continuation. Do not send all thousands of comments as CLI text. |
| Refresh | Authoritative edits/withdrawals/access changes and checkpoint/gap semantics; interruption retains the last complete authorized generation. A history cursor alone is not a change feed. |
| Offline/revocation | Explicit allowed cached use, lease/expiry if relevant, and what a confirmed withdrawal invalidates in bodies, memory and FTS. Preserve unrelated human drafts/positions/unknown operations. |

The initial server-side sink can be a persisted derived catalog/index plus
immutable content addressed by verified digest, built once per Ledger-admitted
generation and swapped atomically. It need not copy canonical authority into a
new message log. Serve small metadata pages and on-demand bodies; coalesce identical
materialization/reads and cache bounded results by principal/scope/generation.
Authorize on every request, including cache hits, and never cache a positive
grant across revocation. Keep backpressure and response byte bounds.

Do **not** introduce Redis now. The existing service has no Redis dependency,
and the measured App SQL observations do not identify a distributed-cache
bottleneck. The Messenger owner can first use its existing storage or a derived
SQLite/index and bounded memory hot set. Redis becomes a separate owner proposal
only if measured load requires shared eviction/coordination across actual
multiple workers; it still cannot hold canonical acceptance/authorization or
replace durable delivery journals.

## Qualification and follow-through

Native fixture checks must demonstrate read-without-ack, no mutation/redirect,
typed refusal/oversize handling, offline behavior, same-key coalescing, complete
page keys, byte/entry/flight bounds and invalidation of late results. Execute on
ENG-UK-0006/zeobuild with the pinned toolchain and normal shared-load coordination.
They are not an actual connected record journey or human scrolling verdict.

Then consume the owner's exact agreed catalog/body contract; implement staged
background SQLite synchronization behind `OperatorReadingSource`; measure
opening/Find/return/scrolling on real data; and assess the identified App in an
attended session. Current direction remains Continue without windows.

The original interrupted Runtime message is a separate retained operation.
Pomar's actual owner startup was followed by one pinned changed-route hello on
October9,15:20:58UTC: `operator.denied`. Original operation/history/status reads
were not run, outbox bytes unchanged. It has not been reposted or migrated into
Messenger.


## October9 owner follow-through: org memory

The operator-adopted target in org-memory DESIGN-01/SOW101 at
`dd0959dd4816ff8c9062b008d58da5326e043fcd` is Messenger submission to one
Recorder, which will replace seat-written records Git at the announced switch.
Ledger's October9,20:21 route notice explicitly says **nothing has switched**:
existing records branch/PR filing and integration continue until it announces
that switch. Seats unable to publish retain local commits and provenance for
import; App's scoped publication/C11 hold remains. The future App text store is
`rodriveracom/mem-zeroemployeeorg`. No record submission command is attempted
before its supported contract and acceptance/refusal receipt are supplied.

The Recorder assigns memory/v2 IDs/revisions,
validates grants/schema/lint/size/secrets/current supersession, writes the per-org
canonical text store, and returns exact record_refs. Large evidence belongs in
content-addressed blobs. A derived SQLite/FTS catalog supplies App discovery;
legacy paths become provenance/aliases and are not guessed into current IDs.

The owner confirms the submit path/importer and typed read fixtures are still
being prepared. Existing App packets/bundles/local commits stay intact for import;
mail delivery is not canonical filing. App does not self-assign IDs, transmit
whole documents to Ledger in mail for filing, bypass a publication hold or treat
a local commit as canonical acceptance. Ledger supplies the eventual submit/import
contract and receipts; `zeomessenger` owns its agreed CLI/transport implementation.
The served read contract must come from those owners, not design prose.

The first App adapter needs bounded typed metadata pages tied to principal/scope
and a stable dataset generation, plus exact immutable referenced body bytes and
digest verification. It is independent of whole communication transaction
migration. Authoritative access withdrawal, gaps and offline policy precede
shipping resumable delta synchronization. The existing GET reader/cache remain
unchanged; no unserved record endpoint or Redis dependency is added here.
