# Work-drive postmortem: actual inventory running, wipe readiness unproved

sow: Runtime715 / Architect architect_drives_postmortem_1730. Seat zeo-rt generation1, Codex/OpenAI actor01a0ffc3-1300-7a00-b419-3ce1c331b012. Early execution checkpoint17:35Z, section4 due18:15Z/section5 due20:00Z. This is a partial contribution, not completed inventory or deletion authorization. Architect owns final postmortem/timeline/actions.

The original27Oct00:29 decision was read in full at `/Volumes/ZeoWork/zeo-evidence/architect/threads/DECISION-operator-zeowork02-rebuild-2026-10-27.md`. It required a new case-sensitive owner-enabled volume, then ALL oldZeoWork02 owner data copied/read back/accepted, dt-library production last, only then guarded deletion and staged ZeoWork scratch/worktrees/mail+records last. Root's retained PLAN-v2 was PREPARED/notapplied; later DELETE-LINE-RETIRED-v3 invalidated the bare old-volume delete line and required a guarded per-owner reconciliation. No delete or erase line is active now.

Current df reports ZeoWork1,465,512,804KiB used/34,663,984 inodes; oldZeoWork02937,977,880KiB/19,574,756 inodes; ZeoWorkCS36,967,948KiB/528,878 inodes. These df values are volume allocation/inode observations; they are not counts of regular files from a recursive inventory and APFS containers share free space. The new volume and some new owner work exist; that does not demonstrate the required old-volume migration/owner acceptance. Root has not established a complete per-owner copy/readback ledger.

## Actual gentle pass

One process, `/usr/sbin/taskpolicy -b /usr/bin/nice -n19 /usr/bin/python3 -u .../inventory.py`, exec6765, scans each volume once in round-robin BFS directories. No file contents read, links followed, source mutation, deletion, move, privilege switch or API access. It collects entry type counts, apparent regular-file bytes and st_blocks allocation (NOT exclusive APFS physical bytes; hardlinks/clones may share bytes). Results are non-snapshot best effort under live writes. Inventory output is excluded from its own scan. It persists queue/PROGRESS.json/BUCKETS.json every30seconds in `/Volumes/ZeoWorkCS/zeo-rt/drive-inventory-20261028`. Only one pass runs; original wrong taskpolicy executable failed before Python/queue creation, then actual/usr/sbin route was used after verifying no original existed. No second walk was started.

Attached PARTIAL-INVENTORY-1735.json is an immutable early snapshot. All three volumes are still incomplete. At17:35 the pass had seen roughly111k/58k/13k entries respectively, far below df inode totals; do NOT treat current largest buckets as final rankings or sum nested parent/child buckets. `.TemporaryItems` on each old volume is permission-denied and remains uninspected; no identity/tool workaround. An unreadable root is a wipe blocker.

## Early source hypotheses, explicitly not full ownership/classification

| Observed partial subtree | Partial apparent size | Owner basis | Current class | Safe to wipe today? |
|---|---:|---|---|---|
|ZeoWork/runtime/ducktyper-ci-migration-20260919|21.08GiB|Runtime legacy CI path; actual custodian acceptance not recovered|UNKNOWN: VM/build/state provenance must be established|NO|
|ZeoWork/zeo-rt|5.26GiB|Root-owned namespace|Mixed source/records/evidence; potentialC until pushed/preserved proof|NO|
|ZeoWork/zeo-ledger/tmp|4.19GiB|Ledger namespace, not UID proof|B candidate only; no durability receipt yet|NO|
|ZeoWork02/rodbot/crash-bundles-20261025|9.55GiB|Recovery bundles; per-seat owners inside|PotentialC; crash snapshot may be sole recovery copy|NO|
|ZeoWork02/zeobuild/rt734-rasa-drive-move-v4-20261017|5.01GiB|Root migration name under zeobuild principal|UNKNOWN retained run/source/recovery|NO|
|ZeoWorkCS/zeo-mailbox|4.50GiB|Mail recovery/history namespace|Retained history; current -02 authoritative mail separate; verify offhost proof/24h retention before disposal|NO|
|ZeoWorkCS/rasa-ops/scrub|4.22GiB|RasaOps namespace|UNKNOWN scrub/source-only-copy protection|NO|

A=rebuildable requires actual reproducible/pushed/artifact origin, B=disposable requires no active/unknown work and durable evidence/custody, C=durable ONLY here requires explicit identification and a durable destination. A name like cache/tmp/clone is not sufficient wipe proof. Confirmed complete list of C items is NOT AVAILABLE from this partial metadata walk; all unresolved/permission-denied trees remain HOLD, not silently recategorized disposable. No volume is wipe-ready.

## Delivery gaps being investigated, not rewritten as shipped

Own Oct12 SOW296 described a qualified manual disposable-directory cleaner PR248 and explicitly said leases/expiry, hourly dirty/stash/all-local-branch GitHub proof, quotas, disk watch, daily misplaced-data report and gate-wide adoption were next increments, not shipped. SOW317 said no live disk watcher. The26Oct02:33 checkpoint still said host reserve/expiry/reaper increment1 NOT LIVE; actual df receipts and seam requests were preparation only. These are retained contemporary records, not yet a complete current installed audit. Section5 will reconcile actual source/merge/install receipts, owner answer and live units; no claim that a manual helper equals automatic hygiene.

Root is accountable for not closing the owner inventory/readback/acceptance sequence after volume creation and for not demonstrating installed hygiene. The specific later mail incident/PAUSE is not an explanation for every earlier missed hour. Exact causal timeline and what the move actually executed remain under evidence recovery; no blanket claim that owners or permission blocked all progress. Stored input asks to zeo-rt-ledger (existing hygiene/move receipts) and zeo-rt-seats (actual legacy drive references/current bindings) request existing facts only, not duplicate scans or cleanup.

Next: section4 by18:15 with best available top directories/owner/kind/bytes/count/class/unknown/wipeHOLD, continuing the same pass if unfinished; section5 by20:00 with implemented/tested/reviewed/merged/installed distinction and actual27Oct stage receipts or explicit missing stage. Future migration stages need owner preservation/copy/checksum/service-readback, mail/records durability and no unresolvedC before any deletion. No new move, service restart or wipe is granted by this inventory.

| Work item | Current delivery stage | Evidence | Remaining action | Owner/dependency |
|---|---|---|---|---|
|Metadata inventory|RUNNING, partial all3volumes|exec6765, attached snapshot/algorithm/df|18:15 partial, complete pass and error reconciliation|Root|
|Owner/current-use map|Existing input requested|rt_drive_postmortem_existing_live_bindings_20261028|Actual seat/service references and read/write distinction|Seats/Root|
|Hygiene delivery history|Retained gaps read; receipt recovery requested|SOW296/317;26Octcheckpoint;Ledger ask|Source/merge/install proof or exact absence and cause|Root/Ledger|
|Wipe readiness|NOT PROVEN, no deletion|Incomplete/permission-denied/possible only-copy roots|EveryC preserved, all owners readback/acceptance|Root/owners/operator|

Continuation is the actual background inventory process and ordinary native Messenger owner responses. No scheduled native wake/timer registration is claimed; no automatic report publication/cleanup job exists. Saved queue and partial files preserve exact resume state; do not restart another pass because an operator prompt repeats.
