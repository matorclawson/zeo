# Venue runs for W1 slice S1 (`web_approve_pairing`), local PostgreSQL 17.11

- **Venue:** "local PostgreSQL 17 on matormini, chosen by the operator 2026-10-09". This is the same cluster and supabase_vault 0.3.1 build as `../local-pg17-20261009/`.
- **Clean start:** every run creates a new database, so all 20 migrations run from empty.
- **Receipt:** these results back `supabase/receipts/20261009120000_web_approve_pairing.sql.md` in rodriveracom/zeoconnect PR #53.
- **Migration sha256:** `f5e583880cffa68eeffb5b4902012f0a0e4b3ebc1dddc326fc932e7f350d6f0e`.

| Run | File sha256 | Source | Result |
|---|---|---|---|
| 1 | `ff359c4ea7b73dbadb07e6524bd2c441751e4f50f41eef5ea56b238c99cf3c9b` | `584d7e78` (same tree as `2fc3da02`) | FAIL: one combined row-security policy held the approved row to "pending only". The policy was split into separate read and approve policies. A test also left the session setting bound between calls. Kept as consumed. |
| 2 | `11f62afd6da03fbaf5b077b1b1fbfc4853095c6249392f7b059171f9a2d82314` | `361cba97bf9e471487d423445c74e4db430343a3`; the run was made from local `2644569a`, which has the same tree | PASS: all 20 migrations; the custody check exited 0; PostgreSQL tests 17/17, 5 of them new; the production target matched with no drift |

These records are add-only. A later run goes in a new directory.
