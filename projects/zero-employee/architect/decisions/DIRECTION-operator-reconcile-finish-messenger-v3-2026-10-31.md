**Created:** 2026-10-31 · **Last-updated:** 2026-10-31 · **Status:** ACTIVE

# Operator direction: reconcile and finish the messenger v3 delivery

Recorded 04:57Z by the Architect. The operator, about 04:56Z, verbatim:

> operator here, in downloads we now have: zeomessenger-for-external-council-20261031_v3.zip and here is the feedback: Forward it to the seat and the seat must reconcile everything and finish, this new version adds significant functionality and improvements

The external council's note, verbatim, data:

> Implemented source changes across all six areas, including a Runtime companion adapter.
>
> The package contains:
>
> - **Native JSON inbox/pending reads**, with shadow comparison, freshness checks and fallback.
> - **Transactional delivery obligations and receipts**, surviving crashes and lost responses.
> - **Runtime assignment fencing and idempotent receipt**, rejecting stale or released runs.
> - **Structured activity records** that refresh without generating mail.
> - **Task-linked digests**, limited to five entries and under 8 KiB.
> - **Retention-aware synchronization**, with explicit gaps and snapshot recovery.
>
> I also fixed an inherited ordering bug: importing an old message later could incorrectly make it appear among the newest messages.
>
> **Verification:** packaged focused tests pass with race detection; all **12 mutation checks** pass. The recovery test reopens both databases after losing a delivery response and confirms exactly one Runtime receipt, without marking the message read.
>
> With 100k historical messages and 100 simulated consumers, the workload sustained approximately **20 messages/second**: p95 send latency **15.3 ms**, inbox latency **5.4 ms**, with no missing messages.
>
> **This is not deployed or fully release-qualified.** Production activation still requires authenticated host composition, JSON shadow qualification and the supported-runner gate. The full gate remains blocked by unavailable Unix sockets and the missing pinned relay binary. The archive includes both source trees, patches, a Git bundle, reproducible checks and those limitations in START_HERE.md.

**File:** /Volumes/ZeoWorkCS/zeo-evidence/architect/zeomessenger-improved-v3-20261031/zeomessenger-for-external-council-20261031_v3.zip, sha256 bc108a09855b342179c4a1cbe8339c828593e6bfa5b83a9eb1a923f3f6e68154, 12,408,213 bytes. The note names v2; the file he gave is v3, and the v3 file is the one adopted. Read by the Architect, not run. Its START_HERE says: Messenger commit 2494fbb6, a local lineage and not an upstream merge; exact-head full gate fails on the relay and Unix sockets; nothing installed. My text scan matched private-key and token patterns only in test files, which I did not open; the owners check those.

## Decisions by the Architect

1. **Owner:** zeomessenger reconciles everything: main e9c8c722 with the backup fix, the v2 scaling work, and this delivery. zeo-rt owns the Runtime companion adapter in its own repository, one work repo each.
2. **The backup goes first and is not reset.** The payload built from e9c8c722 installs and runs as planned. v3 lands after, on top. The restore proof still gates cutover.
3. **Hetzner keeps one service.** Shadow comparison on real data before serving from JSON. Authenticated host composition goes to the council.
4. **Finish means live:** merged, gated on ENG-UK on the exact head, shadow passed, deployed, read back. The seat states each per feature.
5. **Numbers:** the delivery's 20 messages per second is synthetic, and leaves out provider injection and cross-host Runtime. Real host measurement replaces it.
