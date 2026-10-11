# Venue run for W1 slice S3 (`web_list_connections`, `web_set_label`, `web_request_revocation`), local PostgreSQL 17.11

- **Venue:** "local PostgreSQL 17 on matormini, chosen by the operator 2026-10-09". This is the same cluster as `../local-pg17-20261009/`.
- **Clean start:** the run used a new database, `venue_w1s3_run1`, so all 22 migrations ran from empty.
- **Receipt:** this result backs `supabase/receipts/20261009200000_web_connections.sql.md` in rodriveracom/zeoconnect PR #58, which stacks on #55.
- **Migration sha256:** `59ecb959fa318f264f348e2b00badb0be3f76d1bf1063ed84f28936d9abbc946`.

| Run | File sha256 | Source | Result |
|---|---|---|---|
| 1 | `612032772ddc3202c820127830beb735dabc8c1a1654618919e6552d51003849` | `e25862d313de0057ac68983761e4cca1e8464bd0` (tree `9a30beb…`, clean) | PASS: all 22 migrations; the custody check passed; PostgreSQL tests 43/43; the production target matched with no drift |

- **No run failed.**
- **Not a venue run:** a scratch database, `dev_w1s3`, was used for development first. It was dropped and wrote no result file.

These records are add-only. A later run goes in a new directory.
