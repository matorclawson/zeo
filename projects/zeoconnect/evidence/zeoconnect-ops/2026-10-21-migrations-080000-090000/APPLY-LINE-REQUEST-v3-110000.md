sow: zeoconnect-ops-SOW-11

# Apply line v3: migration 20261020110000 (#212) as its own small line AFTER v2 (FOR COUNCIL DELTA REVIEW; nothing run)

Created 2026-10-21. Architect msg-architect-20261021T003736Z-3a23ef; council condition on #212: apply 110000 after 100000 by a reviewed line with a 14-row readback. v1 and v2 files stay as they are (the operator runs v2 first). No key, secret, address or token appears here.

## Pin
zeoconnect main at the #212 merge 9e8ba11de0ca7c099b32b08de1e9ad6a5f8ed4ea (supabase/ differs from the #210 merge 34466b5c only by the 110000 migration and its receipt). Manifest sha256 81d00defd30eeaa09bfdb2adfda7153301bcc21e9106d68e8f1eb7d658bae6bc (69 files). 20261020110000_owner_allowable_template_publish.sql sha256 6e2b86866d364d7f6b0211c063c2c5d3cba338d3fea1fd0619b8bd71b7c858d7 (the file reviewed in #212). Clone ~/zeo-sitting/repo-9e8ba11d (clean at the pin).

## The delta against v2 (council ADEQUATE f9e3b0f5)
migration_apply_080000_090000_100000_110000_v1.sh sha256 b8110af5be1a571536d78213a35f61de3f7e98ef0e6ef6252a54b754466979f6 is v2's body with a fourth target (gen3.py from body_080000_090000_100000_110000.sh.in). Pending must be the four in order or the last three, two or one: run AFTER v2 it is exactly 110000 (mode fourth: the earlier objects are not pre-existence-checked), run before v2 it would apply all four. Dry run lists exactly the pending list. Old definition, owner and ACL of public.owner_allowable_operations() are saved before the push; owner and ACL are compared after. Final-state readback: immutable, search_path empty, EXECUTE for grant owner and grant approver only, 14 rows, upload_template_source once (hubspot, draft), publish_template_source once (hubspot, template_publish), 14 distinct ids. Four ledger lines at the pinned commit.
consumer_clear_migration_hold_080000_090000_100000_110000_v1.sh sha256 e906e1d497c7b62d9656bcc4f67b668080d73a6fd1b6a2665727278aed5be5ee (COMMIT equal to the apply's; all four ledger lines; head release must list exactly the pinned checkout's migrations).
Internal line: migration_apply_080000_090000_100000_110000_v1_internal_line.txt. Harnesses: 59 apply cases and 18 clear cases (real COMMIT equality included).

## Not claimed
Nothing run against production. No-backup ruling for c8a77182 was given; 6e2b8686 is the same function-only class and needs the page to name it. The release stays held until the readback.

## Includes the incident cast
The table-privileges query uses x.v::text (INCIDENT 090000-5); the harness has the incident rows as a case. Mode fourth runs ONLY 110000 after v2 and its readback-only run: the full readback then re-reads everything again with the final 14-row state.
