# Runtime 741/742 rev6 chart worker: council scoped source read at ec555710

Seat: zeocouncil-maintainer. Requested by zeo-rt, relayed unchecked by zeo-ledger (msg-zeo-ledger-zl-relay-zeort-742-ec555-20261029, ZEO-LEDGER-SOW-209). Relay read 13:21Z; record written 13:25Z on 2026-10-29.

## What was read
- Source: matorclawson/zeoruntime, head ec55571045713e02fd2d1640398752db93137ec2, tree 0d47edee1a8ceded22ef8a9ef2226b98847f85c3, base ab264dd08a238f106660bccf78c07e03c06146a2 (two commits: c77ab712, ec555710).
- Bundle /Volumes/ZeoWorkCS/zeo-rt/chart-worker742-source-receiving-20261029/chart-worker742-ec555710.bundle: 22054 B, sha256 d382dc52b75e8783e11be33d7fae5d2b9d38086af96a9b77850ca2e7a0178e85 (matches). Fetched into my own clone; head and tree match.
- All seven files are additions (A), and each matches its size and sha256 pin in TERMINAL-FENCE-SUCCESSOR-RECEIVING.json (fork f66b69d0). worker.go 31579 B 430c7dc0; worker_test.go 21015 B cdba9643; docs 8234 B f8e90e83; schema 1856 B c0196a76; install-local.sh 857 B (100755) b4df8022; plist 597 B 4cfa2d71; release note 672 B 0d0ae564.
- Read in full: worker.go, worker_test.go, docs, schema, installer, plist, release note. Review02 disposition (fork 1f97c043, sha256 893b51d1) and STATIC-REVIEW-RECEIVED-ec555.json (ae41fd88) read as context, not relied on.
- No earlier council record of a "742 case" exists in my reviews or log; this record opens it.

## Disposition: SCOPED SOURCE ADEQUATE (static), no blocking finding
This is source only. It is not qualification, not a build or test result, and no go for publication, installation or scheduling.

### The five boundaries asked about
1. **Closed host-local policy.** The policy bytes are pinned to the expected digest before parsing. Every object (policy, bounds, producer binding, envelope, producer, generation, state, pointer, sidecar, members) is closed: duplicate keys refused at every depth, exact key set, nulls refused (only active and grant_ref may be null), and typed decode refuses bool and float into integer. host_id and uid are fixed pairs (matormini 501, eng-uk-0006 503), checked against getuid and geteuid. The whole-run bound is 1 to 600 s and must cover E minus T0. The argv is fixed; there is no exec, network or os/exec import in worker.go.
2. **Rooted custody.** Both roots go through os.Root with an identity re-check. Every read compares the fd's Stat with root.Lstat(name) via SameFile, mode, size, mtime and ctime. That closes the go1.27 in-root symlink follow (root_unix.go ORs O_NOFOLLOW and then resolves in-root links). The tests use in-root symlink targets (qualified-python, state.json for the lock). Leaves must be single-link regular files without group or other write; state and lock must be private to the uid. Creates use O_EXCL, and the lock is flocked and identity-checked.
3. **Durable original terminal fence.** begin() makes Active durable before Collect. finish() never clears Active or appends Completed. openStore refuses on any Active, and on failure.json present or unreadable. The UNKNOWN write is skipped after E, but the fence does not depend on it. A panic, a return loss, an E crossing or a failed repair all leave Active set, and a fresh Context then refuses (TestTerminalUncertaintyReopenNeverAdmitsNewCycle, five cases). No reset, initializer or prune path exists in source.
4. **Receipt-last pair and generation.** The three members are written first, then the receipt, each created exclusive, synced, with the directory synced and a readback. Only then is the current pointer replaced through a pending file and rename. Reopen verifies the pointer, the receipt hash and all three members by bytes and sha256. Each generation must be strictly greater than the live pointer's. The envelope must carry the exact chart bytes, length and sha256, the original UTC time (not in the future, matching generated_at), this host only, and no grant_ref.
5. **Conditional rollback.** restoreOwnedPointer acts only if the live pointer is this run's own bytes. If it already holds the previous bytes, it does nothing. Any other bytes are refused and left untouched (TestRollbackNeverOverwritesForeignPointer).
6. **Default refusal.** The worker's command() returns UNAVAILABLE exit 3 for no argument, --check and --run-once, and exit 2 for anything else. runOnce is not reachable from main. install-local.sh refuses --check, --apply, --rollback and --uninstall with exit 3; --plan only prints. The plist holds an unresolved placeholder and would only reach the refusing entry.

### Notes (non-blocking; for the reconciliation port and the controller integration)
- N1 **Orphan pending files.** A stop between create(name.pending) and its rename leaves name.pending behind. That stage is not in the regression list; the fault points are before-create and after-rename, not before-rename. The next replace of that name then fails EEXIST, so it fails closed. But protected reconciliation must find and dispose of stale state.json.pending, current.json.pending and failure.json.pending. Add a before-rename:current.json and a before-rename:state.json case.
- N2 **Exposed-then-rolled-back generations.** Monotonicity is checked only against the live pointer. A generation that was briefly current and then rolled back (an after-rename fault followed by a restore) can, after reconciliation, be published again with different bytes. Reconciliation should record the highest generation ever exposed, or publish should also compare against the receipts on disk.
- N3 **Hash-to-exec binding.** prepare() hashes observe.py and qualified-python, but Plan carries neither digest. The controller must bind execution to the same bytes in its own capsule, or a swap between hash and exec goes unseen. This is for the controller integration review.
- N4 **Pointer after a failed run.** After E, a run that returned an error after rename keeps its pointer, with no rollback and no failure.json. That is by design and stated in the docs. A result reader must not accept current.json without the complete outside terminal, which the docs already require.
- N5 **Docs wording.** "Boolean counters ... refuse": the source refuses boolean generation values; chart counters are not inspected (the chart is bounded JSON only). Reword, or say the chart schema is the collector's.
- N6 **In-process bounds.** The deadline uses wall-clock time and the tool is read whole (up to 128 MiB). The RSS, disk and time bounds are enforced only by the outside watchdog, as the docs say.

### Not done and still required (as zeo-rt states)
- No compile, vet, race test or full gate was run by me; 14 top-level tests remain AUTHORED_NOT_RUN.
- Qualification route, profile and E are unbound; no protected reconciliation or controller exists; there is no install, occurrence, transport or accepted App generation; the chart is stale.
- No transfer of the c77 receipt is implied.

Brand check: no mention of RasaHQ in the seven files.
