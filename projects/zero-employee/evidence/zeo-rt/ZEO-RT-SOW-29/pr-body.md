R-34b.3 (#729): "The runtime checks storage at claim time only and never refuses a job mid-run." This PR also adds R-31d's worker-side notification for storage refused when eviction can't fix it. The server's already exists (`quota_unsatisfiable`).

**Why.** On 2026-09-24 the DuckTyper worker was enabled, claimed #196's pipeline, and five minutes later was stopped mid-job by its periodic storage check. That cut off the job, and the worker then needed a human to reconcile it (ZEO-RT-SOW-25).

**What changes (worker, `internal/localci`):**
1. **Capacity gates the next job only.** The worker still runs its check every few seconds, but a capacity shortfall (`ci.storage_capacity_refused`) is now decided by `storageGate`:
   - **A job is running in the guest** (any container in `docker ps -q`; every Woodpecker step is a container, and the agent itself is a systemd service): the shortfall is reported once per episode as `phase=worker.storage_deferred`, and **the job goes on**.
   - **The guest is idle, or its state can't be proved:** the worker refuses as before. No new job is claimed and queued work waits. No job was cut off, so no reconcile is needed; the worker resumes by itself when there is room.
2. **Identity is still proved on every check, and first.** `validateLive` now checks both volumes' identity and the root's safety before returning a capacity refusal. Before, a shortfall on the venue volume returned early and skipped the parent's identity check, which a deferral would otherwise have hidden. Any identity failure still refuses at once.
3. **The capacity refusal is distinguishable.** It is the sentinel `ErrStorageCapacityRefused` (`StorageCapacityRefused(err)`), and it survives the call-site wrapper and `errors.Join`.

**What changes (worker loop, `cmd/zeo`):**
- **A storage refusal notifies (R-31d)** when the refusals start, then at most hourly: a record at `local-ci/workers/<plan>/notifications/<ns>-storage_refused.json` and a `zeo-ci NOTIFY kind=storage_refused` line.
- **Its HELD line no longer sends the reader to reconcile:** `clear="none needed: it resumes by itself once its volumes have room"`. A refusal joined with an unresolved guest execution keeps the reconcile command.

**Tests:**
- `TestStorageGateDefersCapacityOnlyWhileAJobRuns`: room; identity failure; short with a job running (deferred); short and idle (refused); short with the guest unknown (refused).
- `TestStorageCapacityRefusalIsDistinguishable`.
- `TestStorageIdentityIsProvedBeforeCapacityIsReturned`: the parent's identity failure wins over the volume's shortfall, and an unsafe root refuses even during a shortfall. It uses a new `validateLiveWith` seam.
- `TestWorkerStorageRefusalNotifiesAndNeedsNoReconcile`: notifies at the start and after an hour; another block ends the episode; a joined refusal keeps the clear command.
- `TestWorkerNotifierWritesRecordAndLine`.

**Qualification.** An isolated zeoci run PASSED on this exact head `29c3426d`, 2026-09-24T04:15:50Z to 04:23:46Z:
- request `09a048bb5cd185bf42282a68649a8869857b07185033ff7db8196c2f84b1e936`;
- plan `ci-review-29c3426d-v1` (digest `768dc6a9…`), base `25967602`;
- log digest `e958b10f…`, retired receipt `b4af89891779adb0474d6082b21eb4ea31e8e0d15ea8e8dae535922bfae5111f`.

It ran the new tests ×5 under race alongside #149's set, and `make verify GREEN`. It was pushed through `zeo publish`, bound to that receipt.

**Self-deploy.** This is the first change self-deploy installs on its own (R-31b). Once it is approved on this exact head and merged green, the org controller (policy v2) records the merge as deployable. deploy-watch then builds it on zeoci, signs it, binds it to the build log, and switches the six slots one at a time, gating each on health. All six slots have their grant records.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
