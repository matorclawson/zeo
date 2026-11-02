# Operator direction: pomar memory budget and idle sleep, third external council return

**Created:** 2026-10-31T18:20:26Z, Architect, from the operator's message. Status: ACTIVE. Owner: pomar.

## His words

> in ~/Downloads we have pomar-improved-source-and-review-20261031.zip and it has: <feedback> ... which addresses what you were saying about the lack of memory on the devices, etc

## The package

/Volumes/ZeoWorkCS/zeo-evidence/architect/pomar-improved-20261031-3/pomar-improved-20261031-3.zip
sha256 d5d580579c0dd2530dfb92077b78b5c6c36324fe1a917156628d64081507b004, 699 files. It arrived under the same file name as the first return and is different bytes, so it is stored as -3. Listed by the Architect, not run.

## The external council's report, verbatim (their claims, not yet checked here; his paste ends mid-word)

Implemented in 750c483.
- Per-host memory budget: counts VM ceilings and overhead.
- Safe idle sleep: stops checkpointed, quiescent boxes and releases capacity only after verified termination.
- Queued wakes: coalesces requests and waits for capacity.
- Keep-awake leases: protect interactive sessions and background work.
- Durable state: preserves disks, harness history, checkpoint references and wake requests across owner restarts.
This is cold resume, not RAM hibernation.

Passed: 13 focused race tests, nine browser tests, vet and three platfo
