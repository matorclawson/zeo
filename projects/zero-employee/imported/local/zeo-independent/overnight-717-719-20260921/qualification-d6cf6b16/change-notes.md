The context ledger now validates bounded organization/project/session components
and record IDs before filesystem access. Source identity includes unique message
ID and sequence within its session; exact replay preserves the existing record.

Cooperating runtime processes acquire shared/exclusive flock on the private
session directory, with a five-second contention deadline. Read-only queries do
not create missing directories or lock files. Writers serialize source admission,
summary creation and cursor advancement. Immutable records use a synced unique
temporary file, atomic link without replacement, temporary-link removal, parent
sync and exact readback. Cursor replacement uses its own unique temporary file
under the same exclusive session lock. Records and directories must be private,
owned, regular/non-symlink, canonical and bounded; reads reject unknown JSON
fields, duplicate keys, hardlinked records and foreign embedded scope.

Complete inventories are bounded to 4,096 entries and 16 MiB of canonical records
per source/summary directory; individual records are limited to 1 MiB. A summary
must reproduce a complete contiguous source interval and its exact digest list
and aggregate. Cursor readback requires a currently retained valid summary;
advancement preserves exact replay and refuses sequence regression, conflicting
same-sequence updates and backward timestamps. A corrupt cursor is not absence.

New tests cover invalid scope before IO, missing read-only scopes, competing
same-sequence appends from 16 goroutines and four separate test processes, exact
replay without overwrite, foreign scope, rehashed changed source, changed summary
links, unknown JSON fields, symlink/hardlink records, corrupt cursor preservation,
monotonic cursor/replay and an orphaned summary. The processes are isolated test
children on the delegated qualification venue; they are not live runtime workers.

This is integrity work on the existing context-ledger schema, not the full #719
organization work ledger or actor authorization. The private runtime UID remains
a trust boundary; directory flocks coordinate cooperating processes, not a hostile
same-UID attacker. A power loss or interrupted hardlink publication is not proven
by these tests. Uncommitted .pending files remain retained and count toward the
bounded inventory; a surviving extra link causes a conservative unsafe-record
refusal. No automated repair or destructive cleanup is introduced. Darwin
cross-compilation cannot establish native filesystem/runtime behavior.
