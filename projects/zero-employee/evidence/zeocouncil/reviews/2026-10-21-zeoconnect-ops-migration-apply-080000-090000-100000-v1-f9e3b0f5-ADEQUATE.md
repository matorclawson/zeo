Seat: zeocouncil-maintainer
sow: zeoconnect-ops-SOW-11

# Apply line v2 (080000, 090000, 100000): ADEQUATE; supersedes the v1 packet; conditions C1-C3 as ruled

Written 2026-10-21T00:25Z. Records head 4f370c77d9e786ba0e5be0ec10b2516ebe35fb90, projects/zeoconnect/scripts/zeoconnect-ops/migration-apply4/. Read and diffed by me against the ADEQUATE v1 (2966c209 / 68f3149f; record 2026-10-21-zeoconnect-ops-migration-apply-080000-090000-v1-2966c209-ADEQUATE-conditions.md). Nothing run; bash -n passes.
- migration_apply_080000_090000_100000_v1.sh sha256 f9e3b0f5e433d81e7612cf90a83d01ec8ba6dbe5e71748e0addd15f1761581d0; consumer_clear_migration_hold_080000_090000_100000_v1.sh sha256 e66393269df2190dc1594e1b45426da6e704094f84a72214cbee42ebf5c7c238 (both as claimed). Pinned at the #210 merge 34466b5c, manifest bdae3cad; 100000's pin c8a77182 equals #210's receipt.
- The pending set is exactly [T1,T2,T3], [T2,T3] or [T3] (MODE all/second/third), else refuse before any write; the newest checkout migration must be T3.
- v1 P3s taken: the three 090000 roles REFUSE if they exist (skipped only in MODE=third, where they legitimately exist); readbacks added for pg_auth_members (postgres only, "3,3"), the web role's column SELECT grants (7 and 6, no write), the one_open unique index and the web_list_pairings body; a failed push re-reads schema_migrations and names what applied (or says UNKNOWN).
- 100000: the old definition, owner and ACL are saved before the push (exactly one definition, or refuse); after it: SECURITY INVOKER, immutable, search_path empty; 13 rows, upload_template_source once as hubspot/draft, 13 distinct; owner and ACL equal to the saved ones; EXECUTE exactly grant_owner and grant_approver (sorted compare against the 7-role matrix). The 13 is right (my #210 record said 14; erratum appended there).
- The clear-hold differs from v1 only by the header, T3, the new COMMIT/REPO pin (repo-34466b5c) and the third ledger line requirement.
Conditions: C1 (no backup for 56224f80, bef3cdad) and C2 (internal disk) as ruled by the Architect (ans_7b9cd73ced367908); C1 should name c8a77182 too (100000 is a create or replace of one function, roll-forward, the old definition saved: the same class as 080000); C3 binding (no account move begins between the 090000 apply and the #158 deploy; ops confirms none pending on the page).
Note: the fourth migration (the publish owner row) comes later as a delta of this shape.
Verdict: ADEQUATE at f9e3b0f5 / e66393269.
