# Agenda full-intent schedules

Runtime receives Agenda's complete original reminder intent: its owner, request
and Todo identities, message, first due/expiry window, finite count and elapsed
interval. The original ID is the Agenda `reminder_` hash of owner and request.

`autonomy.PrepareAgendaSchedule` validates and projects this intent without
effects. It derives a stable logical schedule and distinct occurrence keys,
preserves the message and recipient, and preserves each positive window of at
most five minutes. Count is1..366; a recurring interval is300..31536000seconds.
The field limits imply at most365 such maximum intervals; there is no redundant
separate span guard. Expansion adds one
interval at a time rather than overflowing a Go duration representing centuries.
Every resulting timestamp must remain representable before anything is committed.

Replay compares the full normalized semantic intent and original logical owner
principal. Equivalent timezone representations refer to the same instant.
Changed Todo, message, window, recurrence or provenance is a conflict. Process
generation is an authority fence and does not create a new effect-key namespace.
The original logical project is persisted with the owner principal and must
match the protected current grant. Another valid project in the same organization
cannot replay or cancel it; same-project lease renewal preserves its identifiers.
Unscoped historical groups refuse rather than infer a project from today's grant.
The Agenda wire carries no new project field or caller-supplied grant.

`NotificationMutation.AgendaSchedule` uses the existing canonical notification
transaction to commit the full group and occurrence list together. The framed
adapter uses the typed `Store.CommitAgendaSchedule` command under that same
writer lock, without a redundant snapshot read and second aggregate validation.
Worker send/attempt transitions retain expected-revision CAS. A cancellation
also settles every uncommitted later occurrence when an earlier send is still
uncertain. It preserves the original send and counters. Cancel-before-Ensure
persists an original tombstone; replay precedes temporal admission. A genuinely absent fully expired original settles all occurrences MISSED in
one immutable group transaction, using the store clock, with zero attempts,
sends or charges. A single occurrence returns MISSED, a series COMPLETED. This
is the Architect/Council P1 amendment of 2 November; it admits no late send. Tombstones are retained indefinitely by the current store.

The owning authority supplies a context bounded by the earliest caller,
delegation and target-binding expiry. The canonical writer checks that context
after load/validation and after staged-file sync, immediately before publishing.
An expired first publication restores only its own unused initialization marker
under the existing locks; uncertain cleanup remains fenced. A late postcheck
never substitutes for the in-transaction publication guard.

Fresh admission caps the entire retained aggregate at512 notification rows and
64 Agenda groups, including terminal rows and cancel-before-Ensure tombstones.
It also charges the serialized next canonical state, including its LF, plus a
derived growth reserve against4MiB before any marker or state staging. Agenda
and standalone creations use that same writer. The full4096-byte message and
1..366 syntax remain; attainable fresh recurrence depends on complete serialized
intent and future receipt growth, and may be smaller. Original lookup/conflict
and replay precede admission. No existing result, cancellation or recovery is
refused solely because an earlier original exceeds a new creation bound.

The reserve is a typed serialized upper projection: at most4 attempt receipts
and one storage receipt. Each NEW stored prefix occupies at most1024 encoded
JSON bytes INCLUDING quotes. Its receipt_info/storage_receipt_info also records
the complete original UTF-8 byte length, SHA256 and explicit truncated status.
Truncation keeps a valid UTF-8 prefix and is visible in the canonical JSON reader;
the full length/hash, rather than prefix equality, binds result replay/conflicts.
The existing1024-byte inbound reference validation remains, including its text
constraints. This decision changes retained encoded size, not provider authority.
Old complete stored receipts without metadata stay as-is and count their actual
encoded length. A new late result against an old full storage receipt gets its
own bounded prefix/metadata while preserving the old receipt and identity.
The upper projection uses a1022-byte ASCII reference:1024 encoded bytes, a
four-digit length,64hex hash and five-byte false value. Metadata is included;
truncated true is shorter. Exact immutable intent, ids, UTC timestamp
widths, both counter charge lists, counter lifetimes and revision width are
included. This is size arithmetic, never a second writer or publishable state.
MISSED, CANCELLED, REFUSED and fully resolved STORED rows reserve no receipt
growth. STORED rows with older PENDING/UNKNOWN attempts retain their possible
late-result growth; the existing RESULT contract still permits that resolution.
Known storage references are immutable and use their real encoded length.

The rejected flat48KiB reserve and256-byte message proposal was never installed.
A deployment preflight must hold above-profile roots for preservation-safe
recovery; it cannot reset or erase them. The4MiB workload measurement does not
supply an installed production controller or memory ceiling.

Standalone creation shares the row bound. Retention is indefinite and quota
exhaustion refuses new originals; no automatic compaction erases a tombstone.
Existing originals can reopen, replay, cancel and reconcile at or above these
creation limits. The existing100MiB aggregate byte bound also remains. A parent reference
binds grouped occurrences to the complete canonical schedule. Missing parents or
changed occurrence intents refuse. Older strict readers refuse the new aggregate
field; no older binary may rewrite or silently drop a group. Legacy standalone
reminders retain their exact five-minute window; grouped occurrences preserve
Agenda's shorter positive windows up to that same ceiling.

The private framed service adapter holds daemon and canonical owner-binding
fences around effects and disclosure. Its definite admission errors are
`notification.capacity_refused` and
`notification.invalid_params`. `notification.schedule_refused` retains an
already durable, confirmed transport refusal. Durable unresolved or unsettled
states have their own `notification.schedule_unresolved` and
`notification.schedule_unsettled` codes; interrupted/uncertain effects use
`notification.outcome_unknown`. Storage failures are never mislabeled as bad
intent. Agenda must reconcile its original on durable uncertainty.
Any REFUSED occurrence keeps the group in error, including an otherwise terminal
recurrence or a cancellation. Cancellation still atomically settles every later
unattempted occurrence and preserves the original refusal and charges.
For a one-shot, cancellation preserves an already STORED or MISSED outcome;
only genuine cancellation is returned as CANCELLED. This also applies after a
lost reply and leaves the original transport receipt, attempts and charges intact.

No source test or structurally valid principal establishes a production
delegation. The dedicated controller/profile, enforced memory ceiling, due-time
sender and real Agenda decoder integration remain separate adoption work.
Measure retained terminal history at both creation bounds against the shared4s
pump; earlier active-only measurements do not qualify that case.

A series is reported CANCELLED only when an occurrence actually cancelled;
setting the cancellation flag after all rows STORED or MISSED preserves
COMPLETED. A one-shot receipt always follows its real occurrence outcome.

In the empty-store fixture (principal `owner-principal`, owner `owner-seat`,
organization `organization`, project `project`), the old full-reference model
admitted125 daily occurrences with22-byte text,122 with500-byte ASCII text,
107 with4096 ASCII bytes and62 with4096 `<` bytes. The new encoded-prefix model
in the focused native measurement admits366 with22-byte text,366 with500-byte
text,299 with4096 ASCII bytes and100 with4096 `<` bytes.366 is the intent syntax
ceiling; no claim that367 is a byte refusal is made.300/101 respectively are
zero-effect capacity refusals in the latter cases. The one-row maximum receipt
growth witness charges9507 bytes and reaches9489, the18-byte difference being
maximum revision width. These are focused source measurements, not a full gate
or installed production acceptance. All capacities are under1000; the unchanged
512 retained-row/64group policy independently prevents1000 rows. Old125-row
policy is not the finished limit. A separate aggregate fixture using deterministic
`capacity-daily-group-N` request keys and ASCII text admits490 retained future
rows of22-byte text across two daily groups,456 rows of500-byte text across two
groups, or299 rows of4096-byte text in one group. The next491/457/300 totals are
refused through actual canonical commits. This measures aggregate capacity beyond
one group's366 syntax ceiling; it does not raise the512-row policy. These are
explicit fixture measurements, not a
universal count guarantee: metadata, current retained history and possible
receipt growth all consume the same budget.366 remains valid intent syntax;
a new original need not fit. Old originals are neither truncated nor rekeyed.
A first already-expired original may fit more because all its rows settle
MISSED and cannot acquire attempts or receipts. Capacity refusal supplies no
fabricated registration or terminal receipt to Agenda.
