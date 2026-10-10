# Venue run for W1 slice S2 (`web_decide_approval`, `web_view_approval`), local PostgreSQL 17.11

- **Venue:** "local PostgreSQL 17 on matormini, chosen by the operator 2026-10-09". This is the same cluster and supabase_vault 0.3.1 build as `../local-pg17-20261009/`.
- **Clean start:** the run used a new database, `venue_w1s2_run1`, so all 21 migrations ran from empty.
- **Receipt:** this result backs `supabase/receipts/20261009180000_web_decide_approval.sql.md` in rodriveracom/zeoconnect PR #55.
- **Migration sha256:** `1b32c485e2dd8e724b180a60d7012d474c892653ba097b9bcd13622d614b4508`.

| Run | File sha256 | Source | Result |
|---|---|---|---|
| 1 | `7e0cec899afcc3ea6baef2e8fd442326ea49cd5f3a17618a7faec52d3cda2f14` | `e13a3454b3c18a417a7901684b7355623b97b135` (tree `fd8f08ee`, clean) | PASS: all 21 migrations; the custody check exited 0; PostgreSQL tests 25/25, 8 of them new; the production target matched with no drift |

- **No run failed.**
- **Not a venue run:** the SQL was developed beforehand against a scratch database (`dev_w1s2`) in the same cluster. That database was dropped and wrote no result file; the receipt says so.

These records are add-only. A later run goes in a new directory.
