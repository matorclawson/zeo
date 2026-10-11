# Venue runs for the repaired Broker contract 1.2.0 implementation, local PostgreSQL 17.11

- **What changed:** this repair (zeoconnect PR #59) answers RT's review, ZEO-RT-SOW-96:
  - mode and identity are decided atomically at the claim;
  - the final binding commits with the outcome;
  - stale enrolment writes are refused by compare-and-swap.
- **Migrations it adds:** a rewritten `20261009220000_connection_revision` and a new `20261009230000_web_view_expected_binding`.
- **Supersedes:** the runs in `../local-pg17-20261009-c12/`, which certified the old migration bytes. Those records stay as they are.
- **Venue:** "local PostgreSQL 17 on matormini, chosen by the operator 2026-10-09".
- **Clean start:** each run used a fresh database.

| Run | File sha256 | Source | Result |
|---|---|---|---|
| 1 | `13702d9fadbe56cd665b9351865bdd258e929903f0524c5d3db41e1f0a3201bb` | `8afc1dd`, database `venue_c12b_run1` | FAIL, consumed. 2 of 51 PostgreSQL tests failed, both from faults in the tests themselves: one wrote at a stale revision, which the new compare-and-swap correctly refused, and one had a parameter-name clash. Fixed in `0830606`, with no application or migration change. |
| 2 | `3257e33bb4fc33ef5466467b5fe1197cfa5d9a47e0b40e19d96d68b15ab4c724` | `0830606d5ad8db0405c4aaa8fa9c88c1cd10821b` (tree `d4362291…`, clean), database `venue_c12b_run2` | PASS: all 24 migrations (main's 22 plus the 2 above); custody passed; PostgreSQL tests 51/51; the production target matched with no drift |

After run 1, the corrected tests were run once against the consumed database, only to diagnose the failure (34 passed). That was not a venue run, and the receipt says so.

These records are add-only.
