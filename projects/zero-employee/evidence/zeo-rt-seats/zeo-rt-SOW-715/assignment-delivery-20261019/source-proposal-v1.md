sow: zeo-rt-SOW-715

# Finite assignment delivery contract: Council amendment

Proposal revision 4 addresses Council review of 98c39526ab10d1b7211b64ac764d523205c505d0,
PR 979 (four files). All 14 original vectors were NOT_EXECUTED; replacement vectors
remain unexecuted. No delivery implementation, native client or loaded target
profile is claimed. Architect 16:13 assigns delivery; actual 715 revision 14 source
coverage is received (86508 B/SHA 1269b8421731329e2cdc0fb72fee9eaa641245829fa96f16a8cac1b1c290d371).
Revision 15 adds profiles, sequenced after delivery. Root must adopt exact full
source base, isolated worktree/exclusive paths, port signatures and lock order.
Council agrees the partition, with the conditions below; this is not whole
source adoption or a positive identity grant.

## Source baseline and actual evidence

Approved comparison baseline is 482801237e5f1901ca7af9565c14b95c1b7f3434. The
baseline test worktree /Volumes/ZeoWork/zeo-rt-seats/api708 was at DIFFERENT TREE
7dec0ba2fb740b12f10d5a12173f9b2746539534. It descends from 48280123 and adds only
internal/readboundary/{read.go,read_test.go}, one read-boundary migration note
and its release fragment; internal/lifecycle is byte-identical. The existing
five managed-protocol tests passed at 7dec only. They do not qualify 48280123,
new delivery code, native TUI readiness, assignment ACK or full custody. The
receipt/log remain unchanged evidence of that run; all new vectors are unrun.

Source inspection: seatwake never submits pending input; SeatLauncher READY is
provisioning only. CodexDriver uses initialize/resume and turn/start acceptance;
ClaudeDriver.Start returns after spawn, and Inject may return DispatchedAt with
zero AcceptedAt. Preserve current-run/unique-turn/uncertain-dispatch fences.
Start success, stdin write, fixed sleep or nil error cannot become submitted.

## Authority, outbox and idempotency

Runtime owns canonical business assignments and obligation completion in its
own SQLite. Messenger owns delivery envelopes, recipient authorization and
notice/ACK in its separate SQLite. It has no Runtime stage-attempt table.
No direct cross-service SQL or transaction spanning both stores is permitted.

Runtime commits the assignment revision and its delivery-outbox intent in ONE
Runtime transaction. The immutable correlation tuple is
(assignment_id, revision, payload_digest, target seat_id). The relay retries the
same tuple until its result is reconciled. Messenger must uniquely reserve the
logical slot (assignment_id, revision) and compare ALL tuple fields: identical
replay returns the same message_id; changed digest OR target in that slot
conflicts with zero mutation. Making the digest part of the only uniqueness
constraint would incorrectly allow changed payloads to create another envelope.
A new business revision creates a new envelope; no old ACK satisfies that revision.

Root records the returned message_id on its existing outbox/journal. Lost relay
responses reconcile by the same logical slot, never a new key. Reverse notices
are keyed by message_id and checked against the complete immutable tuple.
Messenger's previous assignment-id-only opKey proposal needs an explicit
revision-aware encoding/adoption; the tuple above is the proposed contract,
not an installed new endpoint, hash algorithm or local shadow table.

Envelope transport is at least once with durable deduplication. Native client
submission is at most once for the consumed original permit. UNKNOWN is a
legitimate terminal outcome for automatic delivery; it never triggers blind
resend, a new assignment or a replacement permit after uncertain dispatch.

## Ports and write-ahead dispatch

Seats owns internal/seatdelivery with NO store writer/database imports. Root
owns canonical binding, journal/CAS, dispatch authority and protected lifecycle
integration. Messenger exposes Accept/RequestWake/ReadDeliveryNotice through its
adopted API; no adapter writes its tables. Its current interface input is:
ReadDeliveryNotice returns accepted/delivered/noticed plus coalesced wake count,
correlated to the accept operation and immutable digest. Root and Messenger
freeze the revision-aware correlation above before connected implementation.

Logical ports remain ResolveDurableAssignment, ResolveCurrentBinding,
ObserveClient, BeginOrReconcileDispatch, SubmitThroughAdapter,
RecordSubmission, ReadDeliveryNotice and ReadWorkCompletion. Names are proposals;
exact types/construction/lock order require Root adoption before implementation.
Verified contexts/permits are owner-constructed, never client JSON or Boolean.
A build/import check must reject database/sql, any SQLite driver and hidden
store writers in seatdelivery. Dependency/import review also checks indirect
imports; a clean direct import list alone does not prove no writer capability.

BeginOrReconcileDispatch compares current revision/target/digest, current native
binding/incarnation and observation sequence/freshness under Root's journal
serialization. It commits DISPATCHING and consumes a single-use permit BEFORE
any external submission. The permit binds the tuple, native incarnation,
observation sequence and expiry. Proposed test-policy bounds: permit TTL 5 s,
readiness deadline 60 s, native acceptance observation 10 s, reconciliation 60 s.
These are positive finite proposal values, not deployed/adopted policy.

No database writer lock is held across a client/network/issuer call. The managed
adapter must have an adopted current-binding/native dispatch fence at the effect
boundary; otherwise return EFFECT_FENCE_UNPROVEN without acting. A changed draft,
busy state, stale observation or incarnation detected before consumption refuses
or queues without effects. After DISPATCHING is consumed, a crash, expiry,
incarnation loss or missing response is reconcile-only, even if the crash may
have preceded the native call. Permit expiry never proves absence or releases
uncertain intent. A duplicate wake cannot allocate another consumed permit.

Persistent UNKNOWN is resolved by Root's Runtime-owned delivery reconciliation
operation (logical ReconcileAssignmentDelivery, exact API pending), using the
original journal and approved native receipt/observation ports, not a required
maintainer conversation. After the proposed 60 s reconciliation window it remains
terminal UNKNOWN with reason/evidence and no automatic effect. Escalation owner
is zeo-rt for an unresolved authority/native-evidence decision. A supported
resolver may append proof/result to the original; it never silently resubmits.
Any separately authorized new revision must first reconcile prior uncertainty.

## Client mode, observation and honest stages

Submission mode is MANAGED_SESSION only, with actual native accepted-input/turn
evidence. TUI mode is observe, queue and typed notify; it emits NO keystrokes or
Enter. A launched TUI holding unsent text returns UNSENT_INPUT_DETECTED or
INPUT_OWNERSHIP_UNPROVEN, never success. A future TUI effect would require a
separately pinned acceptance signal and exact OWN_UNSENT fence proven in fixtures
and owner review. No second managed process may attach to a live TUI conversation.
The local Codex queue CLI discovery is not adopted submission/consumption proof.

Observations distinguish STARTING, READY_IDLE, BUSY, FOREIGN_DRAFT, OWN_UNSENT,
AUTH_REQUIRED, PERMISSION_REQUIRED, INTERACTIVE_PROMPT and UNAVAILABLE. They
bind current native identity and sequence/time; matching text is not ownership.
Timers schedule bounded observations but never declare readiness. BUSY and
foreign drafts queue without interruption or text modification. Auth, permission
and interactive prompts yield separate typed intervention reasons and safe
remedies, without echoing a secret or confirming a prompt.

Each result stage independently has NOT_OBSERVED, OBSERVED or UNKNOWN and its
binding, time and safe evidence reference: session_started, client_ready,
input_submitted, assignment_acknowledged, work_completed. Observed historical
readiness does not permit a later busy/draft submission. A Claude dispatch with
zero AcceptedAt is SUBMISSION_PENDING within the proposed 10 second acceptance
window, then SUBMISSION_UNKNOWN with input_submitted UNKNOWN, never submitted;
an ambiguous Codex dispatch
stays poisoned UNKNOWN and cannot retry. A response lacking native evidence is
not converted into an empty healthy result.

## ACK and completion

Only the intended current authorized recipient may ACK. Under the selected O4
ownership model, Messenger's verifier and operation fence check credential and
registry identity mapping. Runtime-down identity resolution is UNRESOLVED and
owner-held by Root, Messenger and ZEOconnect: no receiving outage contract is
adopted, and no positive ACK authorization during that outage is claimed.
Without that contract/evidence return ACK_AUTHORITY_UNRESOLVED, with no ACK
mutation or native submission; do not assume a cache or mandatory Runtime call.
Architect's 17:20 ruling distinguishes the writers: Runtime's registry alone
writes stable seat IDs, canonical names, roles, aliases and session bindings.
ZEOconnect alone writes CREDENTIAL state (issuance, custody, revocation); its
signed log references registry seat IDs and never defines a seat. The
seatdelivery contribution writes neither registry nor credential state.
Non-recipient, revoked and stale-generation actors return the typed
ACK_UNAUTHORIZED result without notice mutation or new native submission. An ACK binds message_id, assignment_id,
revision, payload_digest and target seat_id. Repeated exact ACK is idempotent;
a changed or superseded tuple is refused and never triggers submission.
Current legacy claimed identity remains labelled claimed; shared_uid_bearer is
permitted only for an actually approved/issued limited pilot. Neither label
claims hostile-seat isolation. Architect selected C23 O4 at 16:55Z, now issued
in 715 revision 16 / Messenger 31 revision 7, clarified by Architect
ans_8e8b5947d5558e11 at 17:20. Immutable records copy in
rodriveracom/org-zeroemployeeorg commit c827238643cab8314cd802fe057061b19366044c,
path projects/zero-employee/evidence/zeo-rt-seats/zeo-rt-SOW-715/identity-inventory-20261019/authority-clarification-1720.md,
Git blob d860b6b1251fe7b8af8e4a6fe7663d23e1bbebc3. Actual issued
715 revision 18 / Messenger 31 revision 8 now incorporate that ruling.
ZEOconnect is the sole CREDENTIAL-state writer
with a signed hash-chained log naming Runtime registry seat IDs. Messenger
verifies a request credential against that log and its mapped identity against
the Runtime registry. Runtime owns identity, not credential issuance/custody.
The earlier blanket statements that Runtime never writes identity, and that
ZEOconnect defines identity, are superseded by this exact distinction. The
Runtime-down requirement remains; the receiving owners must freeze its identity
resolution/availability contract without inventing a second authority or an
unadopted cache. This clarification is not a prerequisite to Track 1's first
deployment, and grants no deployment action.
Exact receiving interfaces, pinned keys, freshness and external high-water/restore
custody remain unadopted; B2/B3, operator pilot acceptance and connected positive
authentication acceptance remain open. Placement is decided; no verified-required
connected ACK acceptance is inferred from this proposal.

ACK without work completion records notice and leaves work pending. Runtime
completion without ACK retains the completed work plus missing notice; it never
resends to obtain an ACK. The intended Runtime-down outcome is an independently
authorized ACK retained for later reconciliation, but the required authoritative
identity-resolution contract is UNRESOLVED. Until frozen and proven, block ACK
with ACK_AUTHORITY_UNRESOLVED rather than infer authorization. The conditional
positive outage fixture explicitly injects an authoritative identity result; it
does not prove that an adopted production path exists. Messenger cannot complete
Runtime work or require a mandatory Runtime identity call to meet availability.
Native acceptance, envelope delivery, ACK and work completion never imply one
another. Claimed transport success is not an authority/ruling/approval grant.

## Vectors, coverage and receiving

conformance-cases-v1.json proposal revision 4 has machine-checkable expected_stages
for each client/vector plus typed result code, native-effect bounds and explicit
fixtures. It covers launched-unsent, delayed/missing readiness, duplicate wake,
busy/draft, separate AUTH/PERMISSION/INTERACTIVE, UNAVAILABLE/stale observation,
ready-to-draft/busy TOCTOU, ownership/incarnation changes, payload/target conflict,
FIFO drain, permit expiry, cross-service commit/relay/response crash, ACK/revision
and completion independence, plus explicit Claude and Codex protocol cases.
The submit-count window starts AFTER the fixture pre-state, with prior effects
excluded, and continues through the final bounded observation/reconciliation
outcome, including duplicate wakes/retries. The per-assignment-revision lifetime
limit also includes prior effects; FIFO may cover distinct assignments. Every
vector is explicitly synthetic fixture only, never a positive authority grant.
Every vector remains executed=false and passed=null. Structural validation is
not behavioral execution; five existing baseline PASS tests do not fill those gaps.

Actual acceptance remains a supported Runtime operation on BOTH actual throwaway
clients: start/resume correct seat, submit once with native proof, seat ACKs exact
envelope through Messenger, no operator attach/Enter, no disturbed live or ENG
Pomar sessions. Full exact-head gates and independent source/Council review,
trusted publication and owner installation precede usable acceptance. Root's
exact source tuple/ports/locks and C23 positive receiving remain explicit owner
inputs. Profiles follow delivery under 715 revision 15; neither is dropped.
