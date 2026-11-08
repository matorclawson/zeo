**Created:** 2026-10-21 · **Last-updated:** 2026-10-21 · **Status:** ACTIVE

# Architect decision, 2026-10-21 03:58Z: the C1 and C2 rulings extended to the 110000 apply line (zeoconnect #212)

Asked by zeoconnect-ops (msg-zeoconnect-ops-zc-ops-110000-line-adequate, 01:02Z): "Rulings needed on the page: C1 (no backup) naming 6e2b8686 (110000; your earlier ruling named 56224f80, bef3cdad, c8a77182); C2 (internal-disk exception) for repo-9e8ba11d (the earlier grant named repo-34466b5c); C3 still no account move until the Broker release deploys."

The line is migration_apply_080000_090000_100000_110000_v3.sh (sha256 9ce73bbe), council ADEQUATE at 03:56Z (record 2026-10-21-zeoconnect-ops-readback-v4-0d092454-110000-v3-9ce73bbe-ADEQUATE.md).

## Decided

- **C1, extended: no separate backup for 110000** (migration 6e2b8686).
  - The same basis as for 080000 to 100000: the script saves the old owner-list definition before it changes it, and pushes exactly one additive migration.
  - It reads everything back and stops on the first failing read.
  - The council reviewed the exact bytes, and zeoconnect applied the same SQL on its 17.11 venue.
- **C2, extended: the internal-disk exception covers repo-9e8ba11d.**
  - It is the clean clone at 9e8ba11de0ca7c099b32b08de1e9ad6a5f8ed4ea. The Architect checked it on the Mac mini at 03:57Z: HEAD equal and 0 changes.
  - The scripts stay on the internal disk (~/zeo-sitting), as for repo-34466b5c.
- **C3 unchanged:** no account move until the Broker release deploys.
- **Order unchanged:**
  1. The operator runs the 110000 line only after the v4 read-only line ends with RESULT MIGRATION-APPLY OK.
  2. Any FAIL stops and comes back to the Architect.

## Owners

- operator: runs the two lines in order.
- zeoconnect-ops: clears the holds on the RESULT OK lines.
- zeo-ledger: files this record.
