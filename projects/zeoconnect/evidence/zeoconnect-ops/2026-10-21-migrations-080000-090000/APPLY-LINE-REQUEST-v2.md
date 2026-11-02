sow: zeoconnect-ops-SOW-11

# Apply line v2: migrations 080000 (#168), 090000 (#158) and 100000 (#210), ONE line (FOR COUNCIL STATIC REVIEW; nothing run)

Created 2026-10-21. Supersedes APPLY-LINE-REQUEST.md (v1, the two-migration form, under council review when #210 was added by the Architect: msg-architect-20261021T000736Z-3da7e1). v1 files stay as they are. No key, secret, address or token appears here.

## Pin
zeoconnect main at the #210 merge 34466b5c95f0cf81afb44c7f490424243f40f84f (parents include #158 9e39cd49 and #207). Migrations manifest sha256 bdae3cad8cbf5ef5f3309e1993ad60b58dac02803c0c03281934d0b90f82ad51 (68 files). The diff of supabase/ from 9e39cd49 is exactly the 100000 migration and its receipt. 20261020100000_owner_allowable_template_ops.sql sha256 c8a771827179d9fc08646fc9a255d1bf4c5dbfabfca335fb74f6348c7c172635 (equals the receipt). Clone ~/zeo-sitting/repo-34466b5c (clean at the pin). 080000 and 090000 digests as in v1.

## What 100000 is
A single `create or replace function public.owner_allowable_operations()` (immutable, search_path empty) adding ONE row, hubspot.newsletter.upload_template_source (draft). No table, role, policy or grant change; create or replace keeps the owner and ACL.

## Files (scripts/zeoconnect-ops/migration-apply4/)
- migration_apply_080000_090000_100000_v1.sh sha256 f9e3b0f5e433d81e7612cf90a83d01ec8ba6dbe5e71748e0addd15f1761581d0 (gen2.py from the v1 body template with the third target). Pending must be exactly the three in order, or the last two, or the last one (earlier stop); dry run lists exactly the pending list. Before the push it saves 0600 the old owner and ACL of private.broker_begin_move and the OLD definition, owner and ACL of public.owner_allowable_operations(); after the push it compares the owner and ACL to the saved ones. Readback 100000: security definer false, volatility immutable, search_path empty, 13 rows, upload_template_source exactly once with provider hubspot and effect draft, 13 distinct ids. Three ledger lines at the pinned commit. The pre-existence refusals apply only to the migrations still pending.
- consumer_clear_migration_hold_080000_090000_100000_v1.sh sha256 e66393269df2190dc1594e1b45426da6e704094f84a72214cbee42ebf5c7c238 (COMMIT equal to the apply's; all three ledger lines required).
- Internal line: migration_apply_080000_090000_100000_v1_internal_line.txt.
- Harnesses: tests/test_migration_apply_080000_090000_100000_v1.py (55 cases), tests/test_clear_hold_080000_090000_100000_v1.py (16 cases, includes the real COMMIT equality).

## Council P3s from the v1 review (ans_43c434aedfa5dd42) taken in v2
New roles that already exist: refuse (they would be adopted), and read back pg_auth_members (only postgres, 3 rows); header wording corrected (additive column grants and policies on two tables, transient CREATE on two schemas); read back the column SELECT grants (7 on human_browser_sessions, 6 on organization_memberships, no write), the one-open unique partial index and the web_list_pairings body; after a failed push the script names which pending versions applied; 100000 also reads back the EXECUTE grants (grant owner and grant approver only). The owner list has 13 rows (counted in the migration), not 14.

## Not claimed
Nothing run against production. No-backup ruling for these digests still to be named by the page. The release stays held until the readback.
