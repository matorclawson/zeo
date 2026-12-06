# Occupancy v2 journal view

Runtime715 implements Ledger's accepted schema (`660c3f86`), clarification 1
(`b1335944`) and clarification 2 (`cf97979b`). Architect primary
`ans_1498ec07093ea26d` selects numeric GitHub author ID `261499607`.
Names, handles and login labels are not accepted issuer metadata.

The existing `zeo org-tools registry orgchart` command adds `--json`. JSON
(`occupancy/v2`) and Markdown use the same journal fold and `JournalDigest`
revision. `--from-file` reads captured comment JSON; `--write PATH` writes
only the disposable view through the existing atomic file writer. A failed
provider observation refuses Markdown and emits non-actionable UNKNOWN or
AUTH_REQUIRED with exit 2 in JSON mode. It never guesses vacant identities.
This source addition is not an installed interface until separately qualified
and received.

Every v2 comment contains one complete event line, including a final LF,
with exactly the following key order:

```text
SEAT-ID-ASSIGN: seat_id=<uuid> preferred_label=<label> zmail_instance=<label> authority=<message-id> occupancy_schema=2
SEAT-SUCCESSION: seat_id=<uuid> handle=<handle> supersedes=<cN> expected_revision=<digest> occupancy_schema=2
REGISTRY-ALIAS: handle=<legacy-handle> seat_id=<uuid> supersedes=<cN> occupancy_schema=2
SEAT-LABEL-UPDATE: seat_id=<uuid> preferred_label=<label> zmail_instance=<label> supersedes=<cN> expected_revision=<digest> occupancy_schema=2
```

A line is at most 2048 bytes including LF. No extra, repeated, reordered or
blank key, normalization, control character or missing discriminator is
repaired. UUIDs are canonical lowercase version 4; labels use the accepted
lowercase label grammar. Event references are `c` followed by a positive
comment number without leading zeros. Revisions use the existing
`sha256:<hex>` JournalDigest format. One event per comment is enforced by
parsing the whole body. Foreign-author comments are ignored and reported.
Any journal containing a v2 event requires exact unique numeric comment IDs
on every comment, including ordinary prose. Unknown/duplicate IDs refuse the
fold; no float rounding or label-based fallback is permitted.

Assignment creates an ID and labels with state
`ID_ASSIGNED_NO_INCARNATION`. It creates no handle. First succession must
supersede the assignment event, or a one-time alias must name the existing
legacy handle's actual event and require an existing assignment. A second
first-incarnation event is refused. Later succession supersedes the current
incarnation event atomically; old handles remain in identity history and
cannot be reassigned to a different ID. Label updates supersede the previous
label event (initially the assignment) and keep the current incarnation.
They refuse collisions across current labels. A repeated assignment is
refused. Revision checks include every lower-ID comment, including ignored
or refused observations. They do not omit an inconvenient comment.

Legacy replay retains its old semantics for status and presence. Legacy
comments carrying v2 identity fields are ignored and reported. The new
identity view marks unassigned legacy handles `LEGACY_ID_UNASSIGNED`,
non-actionable; it never synthesizes an ID. Old snapshots, claims or releases
cannot erase or downgrade a v2 identity mapping. Those mappings are separate
from legacy operational-status observations, which still grant no lease.

All identity rows are journal observations and have `actionable: false`.
Parsing and folding never assign an ID, append an issue comment, register a
mailbox, install a service, grant a lease or enable a timer. Messenger owns
registration compatibility. Actual runtime identity admission, host and
storage bindings, service installation and firing/alert acceptance remain
separate. This view must not be passed off as an authenticated effect port.

## Fixed canonical identity resolver

`zeo org-tools registry resolve-seat --seat-id <UUIDv4> --json` reads only
`rodriveracom/org-zeroemployeeorg#182` through the existing paginated Runtime
provider. It refuses label lookup and source/file overrides. Its JSON schema
is `occupancy-resolver/v1`: `chart_id` is
`github:rodriveracom/org-zeroemployeeorg#182`, with `revision`, requested
`seat_id`, `current_incarnation` (handle/event/current), labels and
`observed_at`. The successful state `IDENTITY_BOUND` describes only the
accepted journal identity mapping. It is not process liveness, a lease,
Messenger registration, a caller credential or a timer activation grant.
`actionable` remains false for effects.

An unknown ID, an assignment without an incarnation, a provider failure or a
malformed journal returns exit 2 and no fabricated incarnation. Unknown
provider state has no trusted revision. The resolver performs no journal
writes, registrations or installations. A qualified binary/caller binding and
receiver adoption are required before a host timer can use this as its live
identity input. Messenger's independent supported Runtime sender port and all
other job-effect guards remain required.
