# SOW v3 reconciliation and operator storage amendment

The operator accepted SQLite as the authority after discussing scalability.
This supersedes the SOW's JSONL-authority clause, not its audit/correction duties.
All runtime code remains Go. The original source snapshot is unchanged as the
baseline; implementation proceeds on the local feature branch.

Implemented: serialized transactional writes, full synchronous persistence,
append-only event history, indexed rebuildable projections, stable request IDs,
expected revisions equal to latest event IDs, explicit correct/update/reopen
with reason/provenance/superseded event ID, separate waiting-for and waiting-on-me
lists and overdue counts, UTC deadlines retaining the supplied offset, Sunday
00:00Z boundary, bounded review checklists and local action selection.

Migration is explicit and transactional. Old event bytes are preserved, current
revisions are derived from their event IDs, and failed migration/replay rolls
back without dropping the prior state. Integrity checks cover item, search,
count and capture-identity projections. JSONL export is streamed and atomically
published. It is not an imported authority; trailing JSONL corruption therefore
cannot change the database or invent done work.

Remaining integration gaps (not claimed implemented): the supplied Messenger
interface does not establish pagination/cursor semantics, so capture still
reports incomplete windows rather than claiming the entire backlog. Persisted
source cursors need that contract. Current mail capture stores safe ID/reference
metadata, not the SOW's fuller sender/time/subject metadata. PR capture is a
snapshot reader, not a complete transition stream. The host must schedule reviews
and invoke explicit operator/promise commands; no native transcript scanner,
message sender, new UI, model runtime or daemon is added.

Use the source and schema contract, not a claim of full v3 compliance, for reader
review. No live backlog, actual project inventory, host schedule or deployment
was changed in this delivery.
