Current implemented primitive: commitRecords takes 1..2 fully validated consecutive
records; single-record message/date/tree unchanged. Both blobs enter one private
index and deterministic commit; one CAS, validate every committed blob, then
materialize each. Recovery reuses exact commit and preserves unrelated index.
New tests use two ordinary messages with distinct operation IDs and direct internal
primitive calls. Panic interruption tests control flow, not process death. No new
public batch writer exists; do not describe this as completed ruling support.

Next batch protocol should preserve ordinary operation-ID uniqueness rather than
silently allow duplicated IDs. Candidate design: explicit optional transaction
metadata on both records, with transaction ID/request hash/count/ordinal; record
operation IDs runtime-derived per part, domain-separated hashes. Must prevent
ordinary single append from accepting/acknowledging a transaction member, and
validate complete consecutive membership before history disclosure. Durable v2
intent retains both records and original operation/session/target grant; v2 receipt
binds both digests/paths and one commit. Active.json schema dispatch must fence all
v1 and v2 callers through one slot; unknown schema refuses. Canonical serialized
bytes, exact recovery, old v1 receipt parsing remain strict.

RULING codec must use existing corpus genre/path/relationship shape, an exact
request-reference/question and Architect attribution. Global committed ruling
number allocation and tombstones require same checkout lock, no authoring fetch.
LatestSOW/index queries currently treat every non-message as SOW: replace with
explicit SOW-kind selection before introducing ruling. Lane discovery must include
ruling files without reclassifying legacy unattributed documents. Index SQL has
UNIQUE(operation), global lineage and separate SOW lineage; retain these and add
complete-transaction checks. Query/reference closure and imported replay must
validate all batch members, not just the requested member.
