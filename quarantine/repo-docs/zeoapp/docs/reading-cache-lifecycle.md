# Reading projections and experiment storage

Reading imports are rebuildable SQLite projections of screened, dated source.
`local-work.sqlite` contains human drafts, reading positions and queued or
outcome-unknown submissions. It is durable private work, not a cache. Never
retire an experiment by deleting its whole state directory.

## Avoid writing the same projection again

`OperatorReadingDatabase.rebuild` fingerprints every retained source file and
the importer revision. An unchanged generation with matching persisted row
counts reuses the existing projection. A changed source is replaced atomically;
its generation marker is committed in the same transaction. Import-time reads
must match the fingerprinted files. Bump `reading-projection-v2` whenever an
import transformation or index interpretation changes.

Use an existing compatible reading directory for repeated experiments against
the same screened snapshot. Keep each person's local-work directory separate.
The application does not yet allocate a shared generation-addressed disk cache
or deduplicate existing trial roots: unchanged-generation reuse applies within
the same projection directory. Do not copy the 1.5 GiB projection into every
capture merely to open the same source. Record source identity and importer
revision in the run receipt instead. Coordinate one importer; SQLite readers
must be allowed to keep their snapshots. No automatic directory migration or
cross-account cache sharing is introduced.

## Reclaim completed journals through SQLite

A successful import requests a nonwaiting TRUNCATE checkpoint. An unchanged
generation requests it too, providing a retry after earlier readers finish.
`lastCheckpoint` distinguishes completion from a busy/error result; `storage()`
exposes database, WAL and free-page bytes. A busy checkpoint leaves the valid
import intact. It must never be treated as an import failure or trigger deletion
of its WAL. SQLite explains [checkpoint and reader lifetime](https://www.sqlite.org/wal.html).

For existing closed trial caches on ENG-UK-0006 as zeobuild, use the supported
maintenance command. Start with inspection and a unique receipt:

```sh
python3 scripts/reading-cache-maintenance.py \
  --root /Users/zeobuild/zeoapp/local-reading-20261007 \
  --receipt /Users/zeobuild/zeoapp/reading-maintenance-inspect-UNIQUE.json
```

Then request checkpoints with a second unique receipt:

```sh
python3 scripts/reading-cache-maintenance.py \
  --root /Users/zeobuild/zeoapp/local-reading-20261007 \
  --checkpoint \
  --receipt /Users/zeobuild/zeoapp/reading-maintenance-checkpoint-UNIQUE.json
```

Only physical, account-owned `reading.sqlite` files in the existing reading or
state/reading run layouts are inspected. Dry inspection reads file metadata and
open handles without opening SQLite. Checkpoint validation first opens SQLite
read-only; it records the verified result before opening a write connection.
Open handles, unfamiliar/private schema,
incomplete import manifests/counts, ownership ambiguity and busy checkpoints are
kept with a reason. Completed-import counts and logical signatures are durably
recorded before checkpointing; unchanged signatures and allocated-byte deltas
are checked afterward. Receipts contain no source bodies. Preserve the receipt
with the run's result on the seat ticket. This tool removes no run, database,
private work, binary, Git tree or journal by hand.

### Cache-local holder evidence

The holder scan passes only the explicit database and existing WAL/SHM paths to
`lsof`, across all processes visible to the gate user. Before and after the
scan, `lstat` must establish
an unchanged physical owned directory and exact regular, single-link file set,
including optional sidecar absence. Permission/stat errors, symlinks, identity
or content-metadata changes, unexpected exits and timeouts keep the cache. Any
reported holder keeps it; the scan never filters by UID or PID.

Darwin lsof can emit a mount-table stat diagnostic even with explicit file
selection. Only its complete recognised three-line mount diagnostic can be
proved unrelated: the canonical unescaped mount path must be outside (and not
an ancestor of) the cache, and its device id must differ from every validated
cache device. Missing/zero/unknown device evidence, same-device/cache-path
warnings, partial or extra diagnostic text keep the cache. There is no general
stderr suppression. A no-holder result requires exit1 with empty holder output
and unchanged before/after identity evidence. Raw stdout/stderr, argv, exit,
identities and unrelated-device classification remain in `holder_inspection`
receipts. No source bodies enter them.

The gate exercises actual SQLite holders and closed-cache absence plus refusal
controls for cache stat failures, races, unsafe paths and ambiguous diagnostics.
This inspection change grants no new host/account/maintenance admission; the
standalone tool's historical venue remains separately scoped.

WAL size and unused database pages are different measurements. Checkpointing
the completed Oct7 imports reclaimed about 26.21 GiB while typical databases had
only about 1 MiB of free pages. VACUUM was therefore not useful for those runs.
Do not VACUUM by default: [SQLite documents](https://www.sqlite.org/lang_vacuum.html)
that it may require up to twice the database size in free space. Compaction
requires a closed owned projection, substantial measured free pages, enough
headroom, and verification of retained contents; it is not implemented by this
maintenance command. `PRAGMA shrink_memory` releases connection memory, not
these database copies on disk.

## Retire experiments deliberately

Every new run should record owner, source commit/generation, importer revision,
result receipt, produced binaries/images with SHA256, private-state path, open
operation identities, and retention pins. Close the run's result before doing
storage maintenance. Review the owned family after each experiment batch and
before gates; account for database plus WAL rather than database size alone.
Check free space before imports/builds and retain the existing host fill floor.

Existing historical roots have no complete retirement manifest. Keep them until
their result, private work and pins are reconciled. An old timestamp, absent PID,
merged PR or clean source does not release an assessment or evidence dependency.
Do not impose an age-based automatic deletion policy on those roots.

Only reproducible output with no open operation, receipt or ruling dependency
can be released. Keep evidence not yet on remote main, retained environment
disks and journals, ruling-held artifacts, drafts and unresolved submissions.
Use `swift package --package-path OWNED_PACKAGE clean` for finished package
outputs; preserve required binary/image hashes first. Do not delete package or
module caches by recursively removing shared roots.

Before removing any owned clone or worktree, fetch all remotes with prune,
require an empty porcelain status and stash list, check every needed branch has
an upstream with no ahead commits, and require
`git log --branches --not --remotes --oneline` to be empty. Preserve/publish work
with a normal push if any check fails; keep the tree when publication cannot
be verified. Remove worktrees using `git worktree remove` followed by prune,
and merged branches only with `git branch -d`. Integrated records are add-only.

Report host disk use before/after, owned paths and allocated sizes released,
kept dependencies and unverifiable remote work on the seat ticket. Storage
receipts establish reclamation; they do not establish GUI, connected, release
or signing acceptance. Other seats' data, accounts and processes remain outside
this maintenance scope.
