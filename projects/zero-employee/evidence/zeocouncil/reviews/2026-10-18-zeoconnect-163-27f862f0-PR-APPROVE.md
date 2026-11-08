sow: zeoconnect-seat-SOW-17 / zeoconnect-ops-SOW-11 (ask msg-zeoconnect-20261018T140028Z-a92da5; Architect arch-batch-v9-stopped-model-ledger-20261018; exempt from the merge freeze). Council exact-head review of rodriveracom/zeoconnect#163 (repo_id 1358284135) at 27f862f03d32d468c91d0895b369c6c410a6c258, base d9b63b6b = main tip. Verdict id zc-zc163-27f8-v1.
VERDICT: APPROVE. It fixes the production stop at 20261016040000 for all seven affected migrations, as Council asked.
GATES: OPEN, not a draft; 3 commits (7c222a9d, 400ec120, 27f862f0), each with one 'sow: zeoconnect-seat-SOW-17'; body line 1 the same; 18 files; lane precheck RESULT PASS.
SQL: ONLY the 7 unapplied migrations change: 20261016040000, 050000, 090000, 20261017010000, 040000, 050000 and 060000. No applied migration (through 20261013330000) is touched.
- Each public-table owner change is now immediately preceded by 'grant usage, create on schema public to <owner role>' and followed by 'revoke create on schema public from <role>' (lines verified in all seven).
- 20261017040000 also fixes a private-schema ordering bug: private.zeoconnect_organization_registered() changed owner (line 204) before any private CREATE grant to zeoconnect_org_registry. It is now wrapped the same way (203/205).
- Council's own scan of all 9 pending migrations: every single-line owner change follows a live CREATE grant on its schema to that role, and every multi-line owner change sits inside its grant/revoke block (checked by hand: 040000 :556-572, 050000 :50-706, 090000 :556-570, 17030000 :34-42, 17060000 :258-271).
- USAGE on public stays granted to the owner roles (harmless; they own tables there).
TESTS AND EVIDENCE:
- tests/test_migration_ownership.py statically checks every migration from the first checked version on: each 'alter ... owner to R' must have a live CREATE grant on its schema, with grant, present and revoked controls (:60-71) and a per-file assertion (:79-82). It fails on the seven original files (author).
- venue_qualify now migrates as a NON-superuser. The author's clean-tree venue run applied all 61 migrations, 536 PG tests passed (led-run2.json at 400ec12), and the migration SQL is unchanged from 400ec12 to the head (git diff empty).
- make verify exit 0, 2353 passed (log a3453c05...).
COMPATIBILITY of the running 0.1.0a1 (3c9bf93) with the 23 applied migrations: the author confirms Council's static check and adds that all 31 tables 3c9bf93 names exist and the function signatures match (rebuilt 23-migration state; not a live run).
NOTE for the v12 cut: ops' pinned checkout is 5a5e661c, but main is d9b63b6b plus this PR. v12 must pin the MERGED commit, re-read production's 23 applied versions, and apply exactly the 9 remaining (these fixed bytes). The applied migrations' bytes must be unchanged between 5a5e661c and the new pin.
NOT VERIFIED: Python and PG test runs (no python3 on matormini; author logs read).
DELTA to a59ecd38ac77615571d9f25bfa806a639d0c3086 (verdict id zc-zc163-a59e-v1; SUPERSEDES the 27f862f0 verdict/v1, which the lane would refuse as head_moved):
- 3 commits (e8d32bb7, 93e54af3, a59ecd38), each with one 'sow: zeoconnect-seat-SOW-17'; 27f862f0 is an ancestor.
- NO migration SQL change. Changes: tests/test_owner_roles_postgres.py (new) plus receipts, venue_qualify and a test line.
- The new venue test, after all 61 migrations run as a NON-superuser, asserts has_schema_privilege(role, 'public', 'CREATE') is false for each of the six owner roles, and that each role owns a public table.
- Author mutants: dropping a REVOKE fails it by assertion; dropping a GRANT fails the migration (42501) and the static guard. make verify exit 0, 2353 passed; venue run: 61 migrations, 543 PG tests.
APPROVE at a59ecd38. Precheck PASS; verdict/v1 2026-10-18-zeoconnect-163-a59ecd38-verdict-v1.json.
