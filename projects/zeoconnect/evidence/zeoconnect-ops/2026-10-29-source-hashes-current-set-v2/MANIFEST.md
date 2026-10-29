sow: zeoconnect-ops-SOW-11

# Source hashes, current set, 29 Oct 2026 (replaces 2026-10-29-source-manifest-db-backup-nodes-observer, which stays as filed)

Architect ruling 07:39Z: the scripts do NOT go to org main; they stay on the records branch (fork matorclawson/org-zeroemployeeorg, branch zeoconnect-ops/records-20261012), which zeo-rt fetches by commit and hash. This evidence folder carries only this list and the hashes. Source commit for every row: records head at the commit that adds this folder; the files changed last in 2c4a3fd0b (unit set v11, plan v24), 99096ca90 (retention v3, plan v23, unit set v10), 82653a1bc (nodes v2/v4), d53a90758 (observer v5), 41e753e6d (observe v3).
Paths are relative to `projects/zeoconnect/scripts/zeoconnect-ops/`. `SOURCE-HASHES.sha256` has the same hashes with paths relative to that directory; it is NOT named SHA256SUMS on purpose, because the files it lists are not in this folder (D2 would read a SHA256SUMS as relative to this folder and refuse). Check on a clone of the branch: `cd projects/zeoconnect/scripts/zeoconnect-ops && shasum -a 256 -c <this folder>/SOURCE-HASHES.sha256`.
Superseded and must not run or install: observer v1 to v4 (use app01 v5), db_backup_observe v1 and v2 (use v3), retention report v1 and v2, unit sets systemd/ and systemd-v2 to v10, zmsgd nodes node v1 and seat v1 to v3, plan v22 and older. Nothing here is installed or run.

| Path | sha256 | bytes |
|---|---|---|
| app01-observe/app01_receiver_observe_v5.sh | 39b67852c0292559196cb634420d8d4e1b349ba5e3b678546c5bc2de06f05c14 | 14026 |
| db-backup/AGE_KEYGEN_STEP_v2.md | 8215d05862d8664cda9a22a10e2b07ad6985f79d0545b16bf9d3134af4ec3d3f | 1889 |
| db-backup/DB_BACKUP_PLAN_v24.md | 4f8d4ca5bf6b4cd286beec744ecc6fdc75f8d3bbb21fe3be660c8480c2ffb5d1 | 93835 |
| db-backup/LOCAL_TEST_RESULTS_observe_v3.md | 691c34aa27ff2436ed6f062a267bf9ffec057f47a81080a32beea6ab1fbe9f53 | 968 |
| db-backup/LOCAL_TEST_RESULTS_retention_v3.md | 50ac72fde5a78ef66c938b829ca22f54c696d955bec2224007658a092e7796d6 | 696 |
| db-backup/LOCAL_TEST_RESULTS_v22.md | 8ba79703dce26b10337d4ba53627b67c803207ed91985d24c8218102c5a69a50 | 1482 |
| db-backup/ROLE_AND_KEY_NOTES_v2.md | 0ad014ac9fd2abc279d9739bde2f4b97d4a0bd14cc70c825ca5443b4ae52944a | 2052 |
| db-backup/age_keygen_line_v3.txt | 636218a408d3b3cbeab7ee49eeddd7f11ae836adf1066ab18088897954a44cb5 | 623 |
| db-backup/backup_role_v5.sql | 60b586df9df5dedb1095d1ce45d0fc76ec3330bf9d03cb45a8f44132ec30dea9 | 6574 |
| db-backup/db_backup_box_keygen_v2.sh | d76b86156b10b1dc985180ce44cc450c333290a3cb3365bf33c06c2c7fe89b16 | 6856 |
| db-backup/db_backup_inventory_v2.sql | 8b62ecbb6186d4379d4ac17270a61642d0493d910e0185a6831120b88dbff662 | 10052 |
| db-backup/db_backup_kept_sweep_v7.sh | ced3880b4a8fbac5a9c225cfb2e23c97169c525d0d73780df287b7853d0c1521 | 8816 |
| db-backup/db_backup_observe_v3.sh | 3e9fc78b96edd95c50c178aadbcd238f0a2ca0bd9a9681131a5e7e7713a36624 | 11566 |
| db-backup/db_backup_restore_test_v14.sh | 1472050e1192e6e015247e68f0b620e9cb281630c56f4b87d851b306e2013235 | 50303 |
| db-backup/db_backup_retention_report_v3.sh | de8b36639271062d4d36d8e64016b93ad22f65269e62c3851c51131f562d225e | 15860 |
| db-backup/db_backup_run_test_v2.sh | 3312bb6d83bebf46a1728c66739ed3d33254db96e651cb333baef0e2c4dd1c7a | 33073 |
| db-backup/db_backup_run_v7.sh | dfab1c29f9d370b89e155af472398f3673cc23b41816f768bd1ee6189c2a2665 | 36322 |
| db-backup/db_backup_toc_expected_v2.sql | 2acc44f7c71da813fec60d785d917801c439312971d655252abd777c8e06cdbf | 2419 |
| db-backup/db_backup_user_create_v2.sh | e4bc1c571af5c6b097ed1d5ff0d4801e8ff60a5aafe4eb6335379e2bd12f37a0 | 11702 |
| db-backup/db_extension_observe_v1.sql | 38d2fbbdf600c8108e7a43f3e68b004c5ff7317645857b3e1e4c800c2ca455a8 | 808 |
| db-backup/storagebox_db_sub_v1.sh | adb5b0972b09218e5c4ae4d68932fdf08593c339b0d0bdf22887b9a1222b3545 | 12231 |
| db-backup/systemd-v11/INSTALL-NOTES.txt | 46dc9389f9436eade7189197a70db105028ec58d059c9aee7bb236b4039f15e2 | 5982 |
| db-backup/systemd-v11/zeoconnect-backup-restore.service | e882d279b6527dc00ef1e3a83d6c14be799554aebcb717a108abd918f2d03bba | 2559 |
| db-backup/systemd-v11/zeoconnect-backup-retention.service | 6780294cd0a790e9631f5f01a731f2183a8c7c31fe02a0f72fcc6ae140c281a7 | 1498 |
| db-backup/systemd-v11/zeoconnect-backup-retention.timer | bfd3ae4a05271bc6a2342cadb366dabdb25c3230882eb77c6f7fa7b2dbb55380 | 748 |
| db-backup/systemd-v11/zeoconnect-backup-sweep.service | c5aaeeb80f0e5cfb2079cce617c7acd6c29b5b549f45a55a6355a388408f3ea8 | 1515 |
| db-backup/systemd-v11/zeoconnect-backup-sweep.timer | d91302bb4e20608749ecbce5ac5a2dc6ab7ab0a4cc52b6723298aebe35aec735 | 402 |
| db-backup/systemd-v11/zeoconnect-backup.service | a0b3c9b9a712d30482dee1c5cfbf0e80504894da9950612b42b59926f3bb319c | 1763 |
| db-backup/systemd-v11/zeoconnect-backup.timer | f437b0af66095779b42e0f1782a0626fec5c145d0fa99fe70b98e12a0c238707 | 610 |
| tailnet-policy/tailnet_policy_hash_check_v2.sh | bf2a1511ed786182a44d15239e8b39e45cac78f69c42338ed7e7b398e328833f | 2477 |
| tailnet-policy/tailnet_policy_save_line_v2.txt | 0d00dca2e117a91ae555a9e1bb0b9d50b892f9b7ce63348b9c45de289ac1f0b3 | 872 |
| zmsgd-nodes/AGENDA_NODE_NOTE_v1.md | 891aededcfca52c85aa378877aebcc95e8bf14a55ea90bec12583b1e23ba31ba | 2866 |
| zmsgd-nodes/AGENDA_NODE_NOTE_v2.md | 430fbd4febe7a505865b5a49832544aae8ee3f2762e48b976a897bc7e505b183 | 1405 |
| zmsgd-nodes/AGENDA_NODE_NOTE_v3.md | 8d35f19a9ce62aa339a28fe4d1ff3ca9e83ccc1f88308dae729b0936a9b19c97 | 2460 |
| zmsgd-nodes/LOCAL_TEST_RESULTS_nodes_lock_20261029.md | 970df8d86443c1086756a1bbbca07eb41f860a4d043ae07d8717b7e450587cbe | 1602 |
| zmsgd-nodes/zmsgd_nodes_add_node_v1.py | c4be7645cfa03cd5eadd91db6419e45c352487f5ab50ae5e2f62322c9f1320f1 | 12756 |
| zmsgd-nodes/zmsgd_nodes_add_node_v2.py | 257a1fd18d40e92a2428f3f035e60dca4b2cdc44308955c6b87933fdae120621 | 14760 |
| zmsgd-nodes/zmsgd_nodes_add_seat_v3.py | 5e19176acc44115290d1a1f65b9f2e37757693a5269905f7274365539370da9e | 11940 |
| zmsgd-nodes/zmsgd_nodes_add_seat_v4.py | c2891baf9914571c8c173dfaf5bfbbf9653ec3bda09c72c2aa543ad7d5a99352 | 13984 |
