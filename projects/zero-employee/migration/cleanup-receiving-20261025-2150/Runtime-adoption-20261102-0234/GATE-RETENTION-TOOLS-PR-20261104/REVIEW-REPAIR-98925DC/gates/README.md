# Shared seat gate launcher and retention

Architect `ans_bdb30f36dfbad55d` designates this directory as the maintained home.
The first PR commit imports deployed launcher `83a9b834...` and watchdog
`b8992a54...` byte for byte. The second adds retention; the review successor repairs durability and late evidence handling. Nothing here replaces a
deployed helper; a source merge still needs normal host adoption.

The existing deadline, watchdog-first readiness, resource checks, process-group
drain, TMP custody, terminal marker and gate exit meanings remain unchanged.
Use a fresh gate directory and the SAME absolute deadline for watchdog and
launcher, with nonzero `--watchdog-ready-timeout`.

The launcher requests separate background housekeeping after its child starts
and after its final receipt/archive/terminal marker. It never waits for that
worker, never deletes the current attempt, and skips housekeeping if fewer than
two seconds remain. The helper is captured by UID, mode, inode stability and a
fixed SHA256 before execution from memory. A missing or changed helper retains
the worktree and writes a bounded sibling bootstrap diagnostic; it does not
turn a gate failure into success or change a gate's status.

Seats share an OS account: these lane names are conventions, not an isolation
boundary. `--retention-seat` defaults to `ZMAIL_INSTANCE`, then the seat in
`seat-gates/<seat>/...`. A caller using `.g/g.XXXXXXXX` MUST explicitly name its
seat, whose ordinary lane must already exist. Registration/sweep state is in
that lane's `.gate-retention/`, outside the gate. Unregistered or unknown-drain
attempts are never pruned. A clean failed run is eligible just like a clean
successful run; original failures are retained in the evidence.

Optional `--retention-head <40hex>`, `--retention-repo owner/repo`, and
`--retention-pr number` (or corresponding `ZEO_GATE_SOURCE_HEAD`,
`ZEO_GATE_PR_REPO`, `ZEO_GATE_PR_NUMBER`) bind early cleanup to a PR. `.head` may
supply the commit. Only a positive GitHub merge of that exact recorded head
permits early source pruning; closing unmerged or force-pushing does not. Otherwise,
eligibility starts 48 hours after the actual UTC terminal time, not registration.
Malformed cleanup metadata does not change the gate result.

Before source pruning the worker checks custody, inode, nested Git HEAD snapshots, source fingerprint, receipt
and optional `.head`, then `lsof` and start/slot marks. It archives receipts,
JSON/log/output/text/marker files, `FULLGATE*`, and `SHA256*` into the sibling
registry and re-reads every archived digest, including the exact terminal
receipt. Evidence files are excluded from the source fingerprint because they
are preserved, including later owner terminal metadata. Disposable caches,
`.git`, `.venv` and `node_modules` are not source fingerprint inputs. Other
source drift retains the entire tree. Start/slot marks are never removed.

The known ENG warning for the unrelated, inaccessible zeobuild MetalToolchain
mount is accepted only in its exact form outside that tree; any other warning,
unknown process read, live process, receipt drift or partial archive retains
custody. A durable deletion intent precedes removal. An interrupted removal
never automatically resumes; its archive and intent require manual reconciliation.

Each worker has a 30-second alarm, lower priority, bounded probe waits, 64 MiB
per evidence file and 256 MiB aggregate evidence bounds. Oversized or incomplete
archives retain the tree for explicit maintenance. Housekeeping is a distinct
short-lived process group; it is not gate workload qualification or proof of
kernel worker isolation. The gate's own deadline is never extended.

There is no new daemon or timer. Every later gate launch scans the seat-wide
registry, including prior case directories. An existing scheduler can invoke:

```
/usr/bin/python3 -I -S -B gates/gate-retention.py sweep \
  --root /Users/rodbot/zeo/seat-gates/zeo-rt/.gate-retention \
  --seat zeo-rt --budget 30
```

An idle lane waits for its next launch or an explicit scheduler pass; source
merge does not prove periodic scheduler adoption. Existing active attempts,
pinned old helpers and their receipts are never migrated or rewritten by this PR.

Review repair: automatic cleanup prunes disposable files, and retains evidence
files AND all directories in the original terminal tree. It does not rmtree a
source root: shared-UID late writers cannot be fenced by lsof. A final full
evidence inventory mismatch retains all source. Even a writer after that check
keeps its JSON/JSONL/TSV/log/output/text/marker files in place. Archives and intent
files are fsynced, and their parent directory is synced before any source unlink.
A sync error retains source. The result is source_pruned_evidence_retained, not
whole-root removal; residual evidence may need explicit owner maintenance.
Registration timeout propagates out of background work; it cannot consume the
one-shot alarm and continue into sweeping. Lane must be seat-gates/<seat>.
