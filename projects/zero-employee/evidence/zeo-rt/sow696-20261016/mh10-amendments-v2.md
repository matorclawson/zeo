# Sunday product receipt receiver: Council A1–A9 amendments

Created: 2026-10-16 · Last-updated: 2026-10-16 · Status: DESIGN, NOT IMPLEMENTED.
sow: zeo-rt#696 / #695 / parent #692. Supersedes conflicting statements in
design-v1, especially lost ACK, WAL selection and indefinite receiver lifetime.
Architecture ruling: ans_602c32f79bba4b41. Council: zc-rt695-mh10-ae1b-v1.

This stopgap serves ONE Sunday occurrence (2026-10-18) only. A dedicated observer
UID store is a prerequisite before any second occurrence or scheduler. No source
or root install is approved by this document. Product UID455 remains an unallocated
candidate. The root-owned immutable receiver holds no Broker credential, token,
network or approval path and runs as existing metadata owner501 only. Its socket
comes from launchd in the ONE reviewed attended root packet, not a second act.

## Closed schema and protocol freeze proposal — A2, A7, A8

No `typedmetadata` blob or arbitrary string map. The proposed SQL bytes in
product-receipts-v1.sql are the exact separate extension schema to review and hash.
The root policy pins its SHA256; core schema_migrations rows/digests stay untouched.
Three tables only: product_receipt_schema, product_intent and product_receipt.
All are append-only. Unique registration/occurrence/key and event sequence enforce
one occurrence; at most256 receipt events including reserve/attempt/results.

Protocol: four-byte unsigned big-endian payload length, 1..16384 bytes, then one
UTF-8 JSON object and EOF. Reject duplicate object keys at ANY depth, extra keys,
non-finite numbers, trailing data, invalid UTF-8 and unknown schema/operation.
Kernel peer authentication precedes any body byte. A frame timeout is5s; entire
request10s; four handlers; SQLite busy limit3000ms. No shell, exec, SQL or path
argument. All SQL values parameterised. No import of any network client.

Request schema `zeo.product-receipts/v1`; exact common keys: schema, action,
registration_sha256, request_key. action is reserve_intent, append_receipt or
inspect_intent. reserve/inspect have no other keys. append adds ONLY attempt_no,
kind, approval_id, approval_state, kernel_execution_id, remote_id,
submitted_content_digest, provider_content_digest, provider_result_digest,
delivery_state, publication_authorization. All nullable fields must be present;
unknown or omitted keys refuse. kind is attempt, approval_required, confirmed,
ambiguous or refused. Receiver fills timestamp, sequence and all subject fields
from the root policy, never trusts client subject claims.

Digests: lowercase ASCII hex64. request_key: `zc-` plus hex64. Metadata identifiers:
ASCII [A-Za-z0-9._:/-],1..256 bytes; exact byte comparison to protected policy for
all bound subjects. No provider-version/free message/body/error strings. Positive
attempt_no integers1..255, no exponent/fraction syntax. Timestamp receiver-owned
UTC fixed YYYY-MM-DDTHH:MM:SS.nnnnnnnnnZ. Limits are versioned protocol constraints;
an actual Broker identifier outside them is HELD pending reviewed amendment.

Every response/readback carries the exact label:
`SERVICE-REPORTED; tamper-evident against 455 only; NOT against 501; Broker record authoritative`.
The receiver never reports an independent Broker cross-check as completed.

## Deterministic intent and attempts — A3

Intent id = lowercase SHA256 of ASCII `zeo.product-intent/v1\n` followed by the
root registration SHA256, LF, bound request_key, LF. One root policy contains one
occurrence and one key; a changed key/occurrence cannot reuse an existing intent.
reserve commits intent plus sequence1 reserved event atomically. Exact replay
returns the same binding; any mismatch refuses. A reserve ACK alone is insufficient
to dispatch: append an attempt event and receive its durable ACK FIRST.

Attempt events carry only attempt_no; all result fields null. Numbers increase
by one; an exact duplicate is idempotently ACKed. Each actual HTTP attempt appends
the next number under the product process-lifetime session fence. Every attempt
uses the original Broker key and body. Approval continuation and ambiguous replay
use that SAME key, never a new occurrence. Confirmed/refused are terminal for
dispatch; inspection is still allowed. Each result binds an existing attempt.
Confirmed requires remote_id and kernel_execution_id, submitted/provider-result
digests, delivery_state=draft and publication_authorization=not_authorized.
approval_required requires approval_id and approval_state=pending. Approved
continuation is authorised by the owner WEB/Broker, never the receiver's label.

Lost ACK: inspect. No row -> reserve same deterministic id again. Matching row ->
same-key continuation with an ACKed attempt. Unknown/unreadable/conflict -> HELD.
Results are never inferred from EOF, successful process exit or provider_version.
At256 events refuse further append/dispatch; inspect and independent readback
remain available. No time-based takeover or silent rollover.

For hashes use this fixed ordered JSON ARRAY: intent_id, sequence, kind,
attempt_no, observed_at, approval_id, approval_state, kernel_execution_id,
remote_id, submitted_content_digest, provider_content_digest,
provider_result_digest, delivery_state, publication_authorization, priorhash,
provenance. The eventhash column itself is EXCLUDED. Use compact ASCII JSON,
integers decimal and null literal; no object canonicalisation ambiguity.
eventhash = SHA256(`zeo.product-event/v1\n` + that array's bytes). Include priorhash
and sequence; first priorhash is64 zeroes. Duplicate compares complete typed input
and existing row, never only eventhash. This is not integrity against501.

## Independent Broker record and external witness — A1

Compare BOTH directions at approval, confirmation and Sunday readback:
each intent/receipt must map to Broker invocation/approval, and EVERY invocation
by this new device must have an intent. Compare request_key, operation, connection,
device_id, approval id/state, confirmed remote_id and kernel execution id.
The independent reader is Broker owner/ops or the operator's WEB view; NEVER455's
own report. Actual deployed-base readback port and available fields have been
requested from zeoconnect in rt692-broker-independent-crosscheck-a1. Unavailable
independent evidence is HELD, not a successful cross-check.

At these attended boundaries, publish intent id, sequence and chain head outside
501 through the existing remote Messenger/Ledger record and retain its message or
commit id. This is an explicit operator/owner readback step outside the restricted
receiver, not a zmsg subprocess, credential or network path added to it. Earlier
published heads detect retrospective501 rewrites. It does not prove an honest
live501 process. No unprovided witness receipt is filled with a fixture value.
Mismatch -> HELD, no further occurrence, notify Architect; no history rewrite.

## Same DB compatibility and durability — A4, A5

Receiver never sets journal_mode; record the observed mode. Set only per-connection
synchronous=FULL, fullfsync=ON, checkpoint_fullfsync=ON, foreign_keys=ON and
busy_timeout=3000. BEGIN IMMEDIATE; ACK only after successful COMMIT. A failed or
unknown COMMIT causes inspect recovery, not dispatch permission.

Exact old clients: installed zeo0.13.0/source3c94130e040815751ba9b0d261235c905c6d1a90,
survey writer OpenStore plus seat observer read/write openExistingSeatStore at that
same source. Static source confirms migrate checks only schema_migrations rows and
digests (store.go193–239) and returns with no pending core migration; seat opener
does likewise (seat_store.go300–371). Extra extension tables are not enumerated in
these paths. Existing OpenStore DOES request WAL independently (store.go175), so
compatibility must test the ACTUAL current mode and concurrent open: this receiver
cannot undo or obscure that older behaviour. No compatibility execution claimed.

Gates must use isolated synthetic DB with unchanged exact migrations1/2 and the
installed-source old reader/writer, prove open/verify/old append with new extension,
held RESERVED lock bounded busy/refusal then normal progress after release,
concurrent old writes/new intent, and unchanged existing content/schema digest.
Exact installed observer job artifact/source still to be bound if different from
the named front CLI; no assumption that a wrapper's reader is the same binary.

Backup path in old source store.go270–288 is VACUUM INTO with last-three rotation.
It copies the complete SQLite DB, including extension tables. There is no restore
function in the inspected survey package; wider restore paths remain receiving
inventory, not claimed absent globally. Packet uses online SQLite backup; NEVER
raw copies an open WAL DB. Undo preserves extension/history and does not restore
the pre-extension whole DB. Any later whole-DB recovery must reconcile external
chain witnesses and Broker history before re-enabling this occurrence.

## Actual receive and retirement — A6, A9, MH11

Attended readback: dedicated GID has only455 and no nested groups,501 id lacks it;
parent root:GID0750 and socket root:GID0660 without ACL; root-only immutable binary
and policy; launchd activated FD; wrong UID refusal including same claimed seat.
Injection/unit peers are not actual root/service/socket positive proof.

Architect ans_6642bd134e242c2c resolved MH11 sequence: DEPLOYED base, not #150.
zeoconnect must return exact base owner WEB actions with source file:line;
zeoconnect-ops owns named ALLOWED_DEVICES narrow edit/restart, backup/readback/receipt.
It appears explicitly on operator page only if ops has no host route. Live source,
migration, connection id/revision/portal and op allowlist remain owner readback
inputs. No invented application id or hidden second root/operator act.

One root packet waits for these inputs, the corrected caller and this MH10 source/
qualification. Single Sunday occurrence only; receiver retirement and dedicated
observer UID store prerequisite named in readback. Default HOLD, no fallback.
