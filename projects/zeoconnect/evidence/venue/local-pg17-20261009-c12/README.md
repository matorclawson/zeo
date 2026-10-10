# Venue runs for Broker contract 1.2.0 (`connection_revision`, `broker_expected_bindings`), local PostgreSQL 17.11

- **Venue:** "local PostgreSQL 17 on matormini, chosen by the operator 2026-10-09". This is the same cluster as `../local-pg17-20261009/`.
- **Clean start:** each run used a new database.
- **Receipt:** these results back `supabase/receipts/20261009220000_connection_revision.sql.md` in rodriveracom/zeoconnect PR #59, which stacks on #56.
- **Migration sha256:** `519a6a142b22055c2ab22a5dcde399407efaf3433257df0dcfd19591132076f0`. It is identical in both runs.

| Run | File sha256 | Source | Result |
|---|---|---|---|
| 1 | `5fa8b3562f1f32cad7485ce03e138332638424d71d79699da2a53bf57b0ea92c` | `55433a5` | FAIL, kept as consumed. The application wrote an unread binding as JSON `null`, which the migration's check refuses. The fix was in the application (`JSON(none_as_null=True)`). |
| 2 | `44d8226066b18d727597c21ed216883d4a03534c4de5514c58a844c69e725c66` | `c06eeac2901fd0abf86c9df65abf98e2e97aba32` (tree `9596ac79…`, clean) | PASS: all 21 migrations (the branch does not carry #58's); the custody check passed; PostgreSQL tests 21/21; the production target matched with no drift |

These records are add-only. A later run goes in a new directory.
