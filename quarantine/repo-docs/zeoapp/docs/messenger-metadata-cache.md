# Messenger metadata cache

`OperatorMessengerCache` projects validated export/v2 latest-state metadata into
its own `messenger-metadata.sqlite`. It does not hold message bodies, authenticate
users, read Runtime storage, acknowledge messages or initiate network requests.
The HTTP/enrollment/UI connection is deliberately a separate integration step.

A future authenticated transport supplies the authority, principal, inbox and
store incarnation. These four labels isolate the projection; labels themselves
are not proof of authentication. Request the installed checkpoint from a snapshot,
then pass that exact expected checkpoint with the response to `apply`. Under
`BEGIN IMMEDIATE`, the cache compares the persisted basis, decodes against it,
upserts metadata and commits the returned checkpoint in the same transaction.
A stale request fails without overwriting a newer continuation. `upper_bound`
never becomes a cursor. The owner's resume token and timestamp precision remain
verbatim. Latest-state updates replace a post's older metadata rather than append
invented transitions.

Refused, reset-required and incomplete-store outcomes retain existing rows and
progress; the caller must present their actual outcome. A valid complete empty
page can advance the returned cursor without clearing previously observed rows.
An explicit `discard` removes only the selected scope, with the same expected
basis check. A reset needs a subsequent initial owner page, never a locally
manufactured token. A different incarnation is a separate namespace.

For unreadable stored progress, explicitly obtain `recoveryBasis(scope:)` and
call `discard(scope:recovering:)`. This path compares the opaque raw stored value
under the write transaction without parsing it, so malformed JSON cannot prevent
rebuilding. The basis is scope-bound; newer stored values and a different scope
are refused. Cancel old in-flight transport work before requesting a fresh owner
page after a reset. This API is an explicit rebuild, not automatic recovery that
silently drops metadata.

Storage is separate from `local-work.sqlite` and the older `reading.sqlite`
import. Symlink destinations and foreign SQLite application identities are
refused. The cache uses synchronous FULL WAL transactions, a 2 MiB SQLite page
cache, at most 20,000 posts per scope and a 32 MiB database page ceiling.
Encoded rows also must fit the decoder's 256 KiB local bound; JSON-escaping
expansion is checked before installing a page or its cursor. Snapshots use
indexed keyset queries capped at 100 rows (at most 25 MiB of encoded row data).
A capacity failure
rolls back the whole incoming page instead of advancing past dropped metadata.
This is a hard failure requiring explicit scoped reclamation/rebuild, not silent
eviction under an advancing cursor.

First creation publishes a complete, exclusive `.init-v1` intent marker before
creating the 0600 database. Tables and application identity commit together.
An interrupted bootstrap can resume only with valid owned creation intent,
zero application/version identity and an entirely empty schema, checked again
under the write lock. Unmarked empty files and marked files with foreign schema
remain refused. Previously initialized cache databases need no marker migration.
The marker is local creation provenance, not authentication or a boundary against
another process acting as the same OS user. Database mode is set before WAL setup.
Every marker publisher and cleanup takes a nonblocking advisory directory lock.
Racing opens get five acquisition attempts with 10/20/40/80 ms between retries
(150 ms total requested sleep); persistent contention returns busy without
stopping the writer. OS scheduling can extend elapsed time beyond those sleeps.
Cleanup enumerates the locked directory descriptor and uses `openat`, `fstatat`
and `unlinkat` relative to it, so path replacement cannot redirect cleanup to
another directory. On the next open after a crashed publisher,
cleanup removes only UUID-named, owned 0600 regular marker fragments containing
a prefix of the known intent bytes. Fixed markers, SQLite journals, symlinks and
unrelated files are retained. This cooperative lock does not close the existing
same-user path-swap race. Existing directory permissions and per-call envelope
decoding remain known review limitations.
An older build that publishes markers without this cooperative lock can have
its temporary fragment reclaimed during publication. Its link/verification then
fails with a storage error; no committed metadata or private work is discarded.

SQLite automatically checkpoints every 128 WAL pages, with unused journal size
limited to zero. Before further writes, a retained WAL above 8 MiB requires a
successful SQLite truncating checkpoint. A busy reader remains open; callers
receive busy instead of unlinking a journal or stopping the reader. The 8 MiB
threshold is a **pre-write retention threshold**, not an instantaneous WAL cap:
one transaction may add up to the database's page ceiling, and a pinned reader
can prevent truncation. Do not copy a database/WAL for every trial. Cache clear
does not reclaim freelist pages from the file immediately; the file remains
reusable within its ceiling. Binary rollback never restores or deletes private
notes or queued work.

`make messenger-reader-test` includes native fixtures for concurrent stale
writers, rollback, real child-process exit before commit and reopen, namespace
isolation, updates, blocked/empty outcomes, bounded queries/row capacity, busy
readers, raw checkpoint recovery, real initialization process exits, scoped
reclamation, orphan marker cleanup and live-publisher refusal, invalid marker
bytes/size, incompatible marked versions, isolated cleanup guards, bounded
existing-open retries and foreign-file protection. The failure/crash and cleanup seams
are compiled only with `ZEO_MESSENGER_CACHE_TESTING`; the App does not include them.
Run this target and `make verify` only on ENG-UK as zeobuild under ordinary
shared-host admission. Source, native, attended GUI and live acceptance remain
separate claims.

## Owner readiness and integration boundaries

Owner readiness as of October 11, 2026, in Messenger response
`ans_09b75340be52811c`. Re-check this dated status when export/v2 or Phase 1
ships; a merge alone does not establish current serving or supported enrollment.

- export/v2 has a design and golden fixtures, but its serving implementation is
  not built. It depends on Runtime's relay counter; Messenger has no implemented
  export/v2 source or service pin to supply yet.
- The supported export/v1, spec rev b (Messenger SOW-10 at
  `zeomessenger@73aa12dc`), is a local, same-host read. It carries no cross-seat
  capability.
- Principal binding, enrollment and an approved issuer route do not exist.
  The local CLI does not check identity and reports `authority:"none"` in its
  receipts. This Phase 0 attribution is separate from the unbuilt Phase 1
  identity boundary.

The App decoder and SQLite cache are qualified against fixtures, independently
of those two owner dependencies: implemented export/v2 and Phase 1 identity.
Neither a local CLI receipt nor a cache scope label permits a remote App read.
Messenger will supply merged-head updates; they must still be distinguished
from supported serving and enrollment bindings before connected acceptance.
Do not substitute export/v1 for export/v2 or enroll an invented principal.

Preparation can continue without network access: keep the existing decoder and
scoped cache, arrange synchronous cache initialization off the UI thread, and
retain the precise outcomes and owner-returned checkpoint. Before wiring an
authenticated reader, obtain the supported transport and principal binding,
then exercise cancellation and recovery without moving private local work into
the cache. Native fixture checks remain separate from a live connection.

The operator's October 11 factory/studio/publication boundary also applies to
that integration. Tenant and organization identifiers arrive as owner data;
the generic App does not own publication identity or editorial policy. Current
repository/source identifiers stay intact until their owners supply an explicit
migration mapping. Navigation labels do not establish legal ownership or grant
editorial or execution authority. No repository moves or package/seat renames
are part of this connector step.
