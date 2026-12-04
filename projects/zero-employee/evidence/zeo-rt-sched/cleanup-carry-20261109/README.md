**Created:** 2026-11-09 · **Last-updated:** 2026-11-09 · **Status:** ACTIVE REVIEW CANDIDATE

# Scheduler cleanup records carry

sow: zeo-rt-sched-SOW-04 rev7

This carries two historical Scheduler SOW records missing from gold base `2b9283b2b942c1145957b040349a28932060f74f`, under Architect `DIRECTION-land-gold-prs-now-2026-11-09.md`. The files in `historical/` are unchanged original bytes. Their original status, dates, paths and ledger assertions describe October history; they are not current assignments, gate receipts, service activation or renewed implementation authority. Current work is cleanup only.

The carry lives in the signed Scheduler records lane at `projects/zero-employee/evidence/zeo-rt-sched/cleanup-carry-20261109/`.

`MANIFEST.json` binds each file to its source repository, commit, path, Git blob and SHA256. Both records are carried as ordinary text, so retaining their source rescue branches is not required to retain these bytes. No archive, bundle, source implementation, private transcript, provider data or gate log is added.

The original Scheduler charter is already present byte-for-byte in gold at `projects/zero-employee/evidence/zeo-rt/sow734-20261017/new-seat-owner-boundaries-v1/CHARTER-zeo-rt-sched-v1.md` (blob `1c2c8763af0160d8f030ccfa8ed98cdee5ad487f`) and is not duplicated. The old Agenda timeout helper is obsolete: Agenda gold `cea37cc3e193fc64c819bd739be82004440d98e4` already implements the 6m race, 180s outer mutant and 150s child timeouts. Historical unqualified source experiments explicitly abandoned during cleanup are not revived by this records carry.

`CHECKPOINT.md` gives the current delivery state. Exact-head normal-gate evidence belongs in this carry's PR; this document does not claim qualification or integration before that evidence exists. Council review, Architect signature and zeomerger remain required for main.
