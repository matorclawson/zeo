# Prepared export/v2 metadata decoder

`OperatorMessengerChanges` reads a bounded metadata envelope in memory. It has no
HTTP route, operator enrollment, body importer, SQLite writer or automatic retry.
The existing `inbox-export/v1` reader and creation-only watermark are unchanged.

Source contract and exact fixture pin: `rodriveracom/zeomessenger` PR24,
`7af8a26311a03130e12860fde5674eb928e0d7c3`,
`tests/export-v2-fixtures/MANIFEST-v1.tsv`. Forty copied JSON fixtures retain
their original bytes and SHA256 values. The native test verifies each manifest
entry before checking its disposition; no foreign checker script is executed.
This proposed source is separate from a served endpoint, durable Runtime inbox
sequence allocation, and attested operator authority.

| Result | Consumer meaning | Checkpoint |
| --- | --- | --- |
| `page` | Latest metadata, possibly further pages | Validated `complete_through` and verbatim resume |
| `refused` | Read denied or inbox unknown | None |
| `cannot-calculate` | Full refresh/reconciliation required | None |
| `incomplete-store` | Producer backfill needs repair; retry later | None |

The explicit result is required. Closed fields/reasons/states, exact scalar
types, UTC dates with absent or one through nine fractional digits, state instant
keys even when null, duplicate members, unique post IDs, increasing row sequences
and scoped version/inbox/incarnation/token binding are checked. Counts and
sequences are whole numbers in `0...2^53-1`, positive where required. Original
numeric bytes are checked too, preventing floating-point rounding from hiding a
fraction. Dates additionally reject impossible calendar/time fields. Metadata
and resume bytes remain unchanged; no sender assurance or message body is added.

A limited page must have a row, with `complete_through` equal to its greatest
sequence and below `upper_bound`. Complete pages may be empty. An optional
previous validated checkpoint rejects wrong scope, a changed store incarnation,
backwards progress and repeated rows. The owner reset outcome remains distinct
from such a malformed continuation. The local input ceiling is 256 KiB; it is
not an assertion of a producer page limit. Over-bound data is refused in full.

Before a live projection, persist row installation and the validated owner
checkpoint in one SQLite transaction scoped to principal, inbox and incarnation.
Never persist `upper_bound` as continuation. Crash rollback/reopen must prove
that no cursor is saved without its rows. Reset reconciliation must preserve
private drafts, reading positions and uncertain operations; this contract has
no deletion/tombstone instruction. Body retrieval still needs its own owner
contract. `incomplete-store` does not authorize a retry loop or grant access.

Run `make messenger-reader-test` and the full `make verify` only on the approved
ENG-UK/zeobuild venue. Window-free tests prove parsing/continuation behavior,
not connected service, authenticated principal or graphical acceptance.
