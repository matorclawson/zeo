# Manual disposable-work cleanup

`zeo work clean` currently supports a completed disposable directory, not a
Git checkout. All checkouts (clean, dirty, linked or bare), containing Git
repositories, links, special files and nested mounts refuse. It never checks
stale local remote refs and calls them proof of publication.

Set `ZMAIL_INSTANCE` to the calling seat and `ZEO_WORK_ROOT` to its explicit
host-local work root. On a Mac with ZeoWork mounted, that root must be
`/Volumes/ZeoWork/<seat>`; on ENG use its explicitly provisioned local
equivalent at the native OS user home plus `zeo-work/<seat>`. Arbitrary homes and other roots refuse. AIPEMedia1 is never a cleanup root.
Seat names on shared-UID hosts remain conventions; this is not a new OS
principal or credential boundary.

The producing job must be stopped and its definitive result filed before a
completion declaration is written under `.zeo-work/completions/`:

```json
{
  "spec": "work-completion/v1",
  "root": "/Volumes/ZeoWork/zeo-rt",
  "seat": "zeo-rt",
  "path": "runs/completed-example",
  "state": "completed",
  "completed_at": "2026-10-12T16:00:00Z",
  "evidence": "immutable record reference for the retained result",
  "target_id": "copy the exact identifier from zeo work identity"
}
```

First call `zeo work identity <absolute-path> --json` after the directory is quiescent. Copy `target_id` and its `at` as `completed_at`; they bind its device, inode and native ctime. Any entry newer than completion refuses, even if mtime was restored. This reader changes nothing and does not certify quiescence or retained evidence.

This is a calling-seat declaration, not a signed permission or a process lease.
Do not declare live, shared or unfiled work complete. Unknown state refuses.

```sh
zeo work help --json
zeo work clean /Volumes/ZeoWork/zeo-rt/runs/completed-example \
  --receipt .zeo-work/completions/completed-example.json --dry-run --json
zeo work clean /Volumes/ZeoWork/zeo-rt/runs/completed-example \
  --receipt .zeo-work/completions/completed-example.json --json
```

Dry run writes nothing. Actual cleanup syncs a started audit before removal and
a terminal audit afterwards, under `.zeo-work/audit/`. The started audit includes a complete bounded entry manifest. The exact completion is retired into that audit directory before any removal and both parents are synced; never reuse it for a new job at the same path. On refusal after retirement, declare completion again only after reconciliation. Target-root filesystem
handles confine individual removals. New entries, ownership changes or changed
file metadata refuse; an error after removal has started reports `partial` and
the exact removed count. Cleanup is not atomic and cannot reconstruct removed
files. A crashed started audit is uncertainty, never success. The filesystem
operations themselves cannot promise a deadline if a volume stops responding.
The audit directory and its parents are synced before effects. The removed
target's parent is synced before success; a failure reports
`removed-sync-incomplete`, exit 1, with a retained audit.

Exit 0 means eligible (dry run) or removed. Exit 1 is refused, partial, or a
terminal audit failure; exit 2 is invalid usage. JSON uses `work-clean/v1` and
reports logical file bytes, not guaranteed freed physical/APFS space. It reads
completion JSON and directory metadata, not target file contents or credentials.
Scans refuse at 50,000 entries or depth 128; normal CLI context is 30 seconds.

Leases, Git remote proof, hourly safety checks, quotas, automatic expiry,
`work status`, disk watch and gate-wide enforcement are subsequent increments.
This command does not activate a service or remove an existing process/holder.
Existing `zeo work --json` continues to report SOW orientation.
