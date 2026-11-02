sow: zeoconnect-ops-SOW-11

# Source manifest, 29 Oct 2026: offsite database backup, zmsgd nodes, App01 observer, tailnet policy step

Records fork matorclawson/org-zeroemployeeorg, branch zeoconnect-ops/records-20261012. Every file below is under `projects/zeoconnect/scripts/zeoconnect-ops/` (path column relative to it) and is listed with its sha256 as committed. **226 files, 33 of them CURRENT.** CURRENT is exactly the set named by `db-backup/DB_BACKUP_PLAN_v22.md` (22.1, 23.2, 26.4) plus the zmsgd, observer and tailnet files named in the SOW-11 current-state entry. Everything else is SUPERSEDED and stays as filed (append-don't-revert); diffs and test records are the history. **Nothing here is installed or run on any production host.** Council: ADEQUATE on each CURRENT file at the byte level named in its own verdict; pomar: no remaining blocking source finding for the two custody IDs at restore v14, sweeper v7 and the unit set v9 (SOURCE level only: real kernel, real unit and cgroup receipts are the attended run's first step). Pins in the driver are EMPTY by design.

## CURRENT files
| Path | sha256 | bytes |
|---|---|---|
| app01-observe/app01_receiver_observe_v4.sh | 67d13d345a20d6f503bbe60d09fdf6f1ebe1209a244a0dddcab40853bf23faeb | 12122 |
| db-backup/AGE_KEYGEN_STEP_v2.md | 8215d05862d8664cda9a22a10e2b07ad6985f79d0545b16bf9d3134af4ec3d3f | 1889 |
| db-backup/DB_BACKUP_PLAN_v22.md | 6a5535d2d1c69e4d7e15a20e2ab0269a37cb5d3ea60a12f9575ca7f8c908ff75 | 90990 |
| db-backup/LOCAL_TEST_RESULTS_v22.md | 8ba79703dce26b10337d4ba53627b67c803207ed91985d24c8218102c5a69a50 | 1482 |
| db-backup/ROLE_AND_KEY_NOTES_v2.md | 0ad014ac9fd2abc279d9739bde2f4b97d4a0bd14cc70c825ca5443b4ae52944a | 2052 |
| db-backup/age_keygen_line_v3.txt | 636218a408d3b3cbeab7ee49eeddd7f11ae836adf1066ab18088897954a44cb5 | 623 |
| db-backup/backup_role_v5.sql | 60b586df9df5dedb1095d1ce45d0fc76ec3330bf9d03cb45a8f44132ec30dea9 | 6574 |
| db-backup/db_backup_box_keygen_v2.sh | d76b86156b10b1dc985180ce44cc450c333290a3cb3365bf33c06c2c7fe89b16 | 6856 |
| db-backup/db_backup_inventory_v2.sql | 8b62ecbb6186d4379d4ac17270a61642d0493d910e0185a6831120b88dbff662 | 10052 |
| db-backup/db_backup_kept_sweep_v7.sh | ced3880b4a8fbac5a9c225cfb2e23c97169c525d0d73780df287b7853d0c1521 | 8816 |
| db-backup/db_backup_observe_v1.sh | 0b25a37c58f12abded5b60bcf57a18ac963dca8ea2c39d1fce5e439aa01a0b88 | 4166 |
| db-backup/db_backup_restore_test_v14.sh | 1472050e1192e6e015247e68f0b620e9cb281630c56f4b87d851b306e2013235 | 50303 |
| db-backup/db_backup_retention_report_v2.sh | 4415341f105366c38b464b0d39f9d74fd44ca93196f5169cf4183ffeefe08a04 | 15465 |
| db-backup/db_backup_run_test_v2.sh | 3312bb6d83bebf46a1728c66739ed3d33254db96e651cb333baef0e2c4dd1c7a | 33073 |
| db-backup/db_backup_run_v7.sh | dfab1c29f9d370b89e155af472398f3673cc23b41816f768bd1ee6189c2a2665 | 36322 |
| db-backup/db_backup_toc_expected_v2.sql | 2acc44f7c71da813fec60d785d917801c439312971d655252abd777c8e06cdbf | 2419 |
| db-backup/db_backup_user_create_v2.sh | e4bc1c571af5c6b097ed1d5ff0d4801e8ff60a5aafe4eb6335379e2bd12f37a0 | 11702 |
| db-backup/db_extension_observe_v1.sql | 38d2fbbdf600c8108e7a43f3e68b004c5ff7317645857b3e1e4c800c2ca455a8 | 808 |
| db-backup/storagebox_db_sub_v1.sh | adb5b0972b09218e5c4ae4d68932fdf08593c339b0d0bdf22887b9a1222b3545 | 12231 |
| db-backup/systemd-v9/INSTALL-NOTES.txt | 3213aaaeb0f5fe0067d676fe9369657a7829ca0219db350195425eb924a7b90d | 5980 |
| db-backup/systemd-v9/zeoconnect-backup-restore.service | 024301594f75c9e492824f305587630426f9354c7d1e30d39195e2fd598a1b8d | 2559 |
| db-backup/systemd-v9/zeoconnect-backup-retention.service | a6264eaa830ce8ba353b286409ccf984db9299e13e9916d5dc65d006f0f1ad0f | 1498 |
| db-backup/systemd-v9/zeoconnect-backup-retention.timer | b2895b990308b0609211c9ac984902efa68bbf563bfc97301d26a5ca8c659d89 | 748 |
| db-backup/systemd-v9/zeoconnect-backup-sweep.service | eb9c8a6908f29c6b9b568d1957db2c4e4cb3c72e3da222e04214a59c8af5811f | 1513 |
| db-backup/systemd-v9/zeoconnect-backup-sweep.timer | 93378ace76fbd827fcc8248adb7885bc621c5f63618abbc39afcd59a63b2c9f0 | 402 |
| db-backup/systemd-v9/zeoconnect-backup.service | eb0d5cbcb3e922ad2e5aee7d7f735a72502ba7190f5b5b5754f5f7101d8bece2 | 1763 |
| db-backup/systemd-v9/zeoconnect-backup.timer | 6d96730c6b521e36c2a69604a785cbdf02af1bff87d581cfd6017ea52fc151a3 | 610 |
| tailnet-policy/tailnet_policy_hash_check_v2.sh | bf2a1511ed786182a44d15239e8b39e45cac78f69c42338ed7e7b398e328833f | 2477 |
| tailnet-policy/tailnet_policy_save_line_v2.txt | 0d00dca2e117a91ae555a9e1bb0b9d50b892f9b7ce63348b9c45de289ac1f0b3 | 872 |
| zmsgd-nodes/AGENDA_NODE_NOTE_v1.md | 891aededcfca52c85aa378877aebcc95e8bf14a55ea90bec12583b1e23ba31ba | 2866 |
| zmsgd-nodes/AGENDA_NODE_NOTE_v2.md | 430fbd4febe7a505865b5a49832544aae8ee3f2762e48b976a897bc7e505b183 | 1405 |
| zmsgd-nodes/zmsgd_nodes_add_node_v1.py | c4be7645cfa03cd5eadd91db6419e45c352487f5ab50ae5e2f62322c9f1320f1 | 12756 |
| zmsgd-nodes/zmsgd_nodes_add_seat_v3.py | 5e19176acc44115290d1a1f65b9f2e37757693a5269905f7274365539370da9e | 11940 |

## All files (including superseded versions, diffs and test records)
| Path | sha256 | bytes | role |
|---|---|---|---|
| app01-observe/app01_receiver_observe_v1.sh | c25ad6d66c3587a596ae5896eb5ba3ee2f57e07df410c3a4ca6fa31694dc8dfd | 7147 | SUPERSEDED (kept as filed) |
| app01-observe/app01_receiver_observe_v1_to_v2.diff | 4e62c1382bea37392cb171c26909911675d8c6e3244022447ec5bbf14416d253 | 10875 | diff (record) |
| app01-observe/app01_receiver_observe_v2.sh | 8279a5e464f43a4499b579a9cda4199ba78d3fe303c0290aad85b5b482a351c7 | 8771 | SUPERSEDED (kept as filed) |
| app01-observe/app01_receiver_observe_v3.sh | 7d3a20dbb42a82dd60a1efe6ed3e2902e43743b9fd96e58a21ab141701a27b10 | 11497 | SUPERSEDED (kept as filed) |
| app01-observe/app01_receiver_observe_v3_to_v4.diff | b00c62ec7a348c459590a6fb51922974f15d0f0181f66e0b89f811ffe082673d | 1480 | diff (record) |
| app01-observe/app01_receiver_observe_v4.sh | 67d13d345a20d6f503bbe60d09fdf6f1ebe1209a244a0dddcab40853bf23faeb | 12122 | CURRENT |
| db-backup/AGE_KEYGEN_STEP_v1.md | 0e66c3327ea0497c3fba602f02bb0613ad2c2023f3d596b9b3b24e6cf1cb7455 | 1343 | SUPERSEDED (kept as filed) |
| db-backup/AGE_KEYGEN_STEP_v2.md | 8215d05862d8664cda9a22a10e2b07ad6985f79d0545b16bf9d3134af4ec3d3f | 1889 | CURRENT |
| db-backup/DB_BACKUP_PLAN_v1.md | 1088e38c2b79ba3a420ca2c3edf60b9a4b7b09eb829fcafaa5eded6e9dffc553 | 12815 | SUPERSEDED (kept as filed) |
| db-backup/DB_BACKUP_PLAN_v10.md | 1325285c056b921f7310238d57fec56f1b0fb1c4ac7d3fb58e2454ea1c80c196 | 43362 | SUPERSEDED (kept as filed) |
| db-backup/DB_BACKUP_PLAN_v10_to_v11.diff | 33a842a207def7aac8d3e677e4a3ac158de802a4c022b71a552601b84cd530c4 | 5035 | diff (record) |
| db-backup/DB_BACKUP_PLAN_v11.md | 6e34f93a6eabae8b9b6955791173d9195311200da5da17b881f1177850f47839 | 47670 | SUPERSEDED (kept as filed) |
| db-backup/DB_BACKUP_PLAN_v11_to_v12.diff | 513ca06aebe0e0001fae7fa9f18691ff163d20037023f73cc94e6dd38a1e25d3 | 5179 | diff (record) |
| db-backup/DB_BACKUP_PLAN_v12.md | 7aa660ff96bb088947a85425d266a37d6fa2959cc89f61187e3197d9cbf34bfd | 52112 | SUPERSEDED (kept as filed) |
| db-backup/DB_BACKUP_PLAN_v12_to_v13.diff | 79bc244666e02a5f49f074f3ed3ad7d1c155724a6cbbb94dd7e48fb950ce8bdc | 2803 | diff (record) |
| db-backup/DB_BACKUP_PLAN_v13.md | 3f1cb333766e3d352ae5f3f8e133b04af74a5d8b0c2fbc04f53b6e40a8112b7f | 54190 | SUPERSEDED (kept as filed) |
| db-backup/DB_BACKUP_PLAN_v13_to_v14.diff | 5e60713e24c6aa148e4b7839d03de5aa7ddda5efd4c48156b7f396f071e4cb32 | 6765 | diff (record) |
| db-backup/DB_BACKUP_PLAN_v14.md | 1e1b0bcc2279c7c045ca6e1c82bcdfdf9e879ef3c3a0f1a1d770c9b0c9a6caa7 | 60222 | SUPERSEDED (kept as filed) |
| db-backup/DB_BACKUP_PLAN_v14_to_v15.diff | 77d0f27d83ad42dd21692dc2b1a47062f14b308f734e6006c431b859c6da2015 | 5841 | diff (record) |
| db-backup/DB_BACKUP_PLAN_v15.md | 6f7e7ce33a113c5e7b0dd551a2a5dff72b111e9f746193dc1039f919ad626945 | 65332 | SUPERSEDED (kept as filed) |
| db-backup/DB_BACKUP_PLAN_v15_to_v16.diff | 13cd8b255db6b9b7669a853263b92ba51e0bf92b1cfd471489b67357613c253c | 5364 | diff (record) |
| db-backup/DB_BACKUP_PLAN_v16.md | 8fc5890d3c80d16595f637fb3f04e8724e136df7275c2c09c0dabef92df4150b | 69965 | SUPERSEDED (kept as filed) |
| db-backup/DB_BACKUP_PLAN_v16_to_v17.diff | 491a0e8e308beeba8850b479cc316dfe704dfc21a4a3ee0c8fecdc04562cf592 | 5638 | diff (record) |
| db-backup/DB_BACKUP_PLAN_v17.md | 383982987e573e853cd0c26159a55842ccf59216d96f0e70d8525cc5d41685d1 | 74870 | SUPERSEDED (kept as filed) |
| db-backup/DB_BACKUP_PLAN_v17_to_v18.diff | fe76af1d9e7c55e8e95e0e4096fa8c7fe1962aa633c1e11ceea60ea5b1d8c2e8 | 6136 | diff (record) |
| db-backup/DB_BACKUP_PLAN_v18.md | 1313bcf4b3de5098979dd1331f3e4badb60c8a3f13d77349bea9868170192748 | 80271 | SUPERSEDED (kept as filed) |
| db-backup/DB_BACKUP_PLAN_v18_to_v19.diff | 398aea66f31a753c05d14538fddd565947cfae5441807919c23ac857d9133cc2 | 5006 | diff (record) |
| db-backup/DB_BACKUP_PLAN_v19.md | 972c6a4a046b2af4e4c6805a2d275c05c24e9742924a93c6698eeb971dcc111b | 84526 | SUPERSEDED (kept as filed) |
| db-backup/DB_BACKUP_PLAN_v19_to_v20.diff | 632d1f7ec5f4cefd6107d638963aac7d169cf398fe45b87a10b0cc083a4b44a4 | 2513 | diff (record) |
| db-backup/DB_BACKUP_PLAN_v1_to_v2.diff | c2149938172f20b1a7d8fe3011d2db585943be3d9fef292aeffa90b8870d21ad | 9678 | diff (record) |
| db-backup/DB_BACKUP_PLAN_v2.md | 7d436b2a93043185e80745be1e341655336df307114e11ec81f6b8bbad7496ab | 14576 | SUPERSEDED (kept as filed) |
| db-backup/DB_BACKUP_PLAN_v20.md | d6eda7fc22fb15e5349c16583ea2b02999f4f48f26c46ac944a8b775b75543b1 | 86292 | SUPERSEDED (kept as filed) |
| db-backup/DB_BACKUP_PLAN_v20_to_v21.diff | f7cb7bcc511a0987b01604c7e4c9ac50d45654301050d7fb160c2bf3ffd49a50 | 2779 | diff (record) |
| db-backup/DB_BACKUP_PLAN_v21.md | aa42d2bf6334167e7ff06c657c84bc1c291175586f0e48af0f871bf1b3ea9013 | 88324 | SUPERSEDED (kept as filed) |
| db-backup/DB_BACKUP_PLAN_v21_to_v22.diff | 569109a4a3b760b7b56353896dfbf8d1980c30e5d36ce676dd3283933530b99c | 3459 | diff (record) |
| db-backup/DB_BACKUP_PLAN_v22.md | 6a5535d2d1c69e4d7e15a20e2ab0269a37cb5d3ea60a12f9575ca7f8c908ff75 | 90990 | CURRENT |
| db-backup/DB_BACKUP_PLAN_v2_to_v3.diff | fad610ebe343bf44d903d355b37ad0677c207867242ff9e13f20cf435577bae2 | 31320 | diff (record) |
| db-backup/DB_BACKUP_PLAN_v3.md | 2712a83748e608da15944ec9dff78122ff19d50e680122102ac9fab6891840d6 | 16406 | SUPERSEDED (kept as filed) |
| db-backup/DB_BACKUP_PLAN_v3_to_v4.diff | 98329c15632d60872058c989a119f703913607e333ce2516dca8ecc37bc694da | 10530 | diff (record) |
| db-backup/DB_BACKUP_PLAN_v4.md | 6d508c4b92691d96364d51177d998c1c2e0ff61379f85ac2ac01150d5c4ac2af | 19182 | SUPERSEDED (kept as filed) |
| db-backup/DB_BACKUP_PLAN_v4_to_v5.diff | 73520d3b00ab9ad3858da85e4b2bcb4d0c3fa53fdf131b45375085f13722dfd6 | 15873 | diff (record) |
| db-backup/DB_BACKUP_PLAN_v5.md | c298c846ad002b35ee04390e10146cb907891c92aae803fd72ae95d8c3bfdae4 | 25840 | SUPERSEDED (kept as filed) |
| db-backup/DB_BACKUP_PLAN_v5_to_v6.diff | 830248d58f97d0a347019da572ab46471eba665cd7adde69950f7d9391846174 | 4231 | diff (record) |
| db-backup/DB_BACKUP_PLAN_v6.md | d3c6edcdc31ff62733f0c9a8ba6955aa860cbb248b50ac82414bfde10c7bc099 | 26541 | SUPERSEDED (kept as filed) |
| db-backup/DB_BACKUP_PLAN_v6_to_v7.diff | a2e638e7ffa7f227acf551af357509794914fedfb0145399d250b2a034cace8f | 5358 | diff (record) |
| db-backup/DB_BACKUP_PLAN_v7.md | b8737a6eab633209302b47eaa77df0143ecb15b8183d3084fe0e422d11845042 | 31259 | SUPERSEDED (kept as filed) |
| db-backup/DB_BACKUP_PLAN_v7_to_v8.diff | a3c4ed50dfc5ab2d8d77ce5ac453db77fd0ba5bef13b98001d6dac05e0eeb002 | 4246 | diff (record) |
| db-backup/DB_BACKUP_PLAN_v8.md | 0b983cbc1618a4b159f45d8e383ca06cefc539852b79736b974c3f813ca90873 | 34786 | SUPERSEDED (kept as filed) |
| db-backup/DB_BACKUP_PLAN_v8_to_v9.diff | 98a6689c17df7dccf593cfd403de4474ba7f0486a6a50c8f105f4ad08268243f | 5110 | diff (record) |
| db-backup/DB_BACKUP_PLAN_v9.md | 829028738b04437278f2a6ee243dc45f24f55276b9220c1a051e022412e6e1d3 | 39161 | SUPERSEDED (kept as filed) |
| db-backup/DB_BACKUP_PLAN_v9_to_v10.diff | 9d1297a1b9f1934d57c5cae7c15252c880a5879271f4a72bf54508fbd966fe0d | 4926 | diff (record) |
| db-backup/LOCAL_TEST_RESULTS_final_files.md | c6c03472ffeea0b08864363bf502dd71cc336366f2cb2597fbbb7913663fd18f | 3065 | test record |
| db-backup/LOCAL_TEST_RESULTS_restore_v1.md | d580dc08963d1fc1f47f8296a569f9160593af06c7389bab56c9e0d4462be8c6 | 2769 | test record |
| db-backup/LOCAL_TEST_RESULTS_restore_v3_and_test_copy.md | f8a0f0cf97b78b7b301ad7c5b8bacc5a354a4b118595ea3a4fd3cee33e609334 | 1961 | test record |
| db-backup/LOCAL_TEST_RESULTS_restore_v5.md | 25faa807e079a711fda2f10627f08fef63c0164e2f0d521c9d65f63c4810544d | 1077 | test record |
| db-backup/LOCAL_TEST_RESULTS_restore_v7.md | dc4665160d6e1ed821469aed6f60e3b35313fd8aee1151cb2b4ca34178c6cf52 | 2132 | test record |
| db-backup/LOCAL_TEST_RESULTS_run_v1.md | 43af4d0f982612b623300c3881b2edfab210d9e5417071d8b51cff49e0fbef11 | 4524 | test record |
| db-backup/LOCAL_TEST_RESULTS_run_v3.md | 13d367c831eb574d3d83655dbec234d59347f1014f80763c3d2b8ec7fcf48f27 | 2031 | test record |
| db-backup/LOCAL_TEST_RESULTS_run_v4.md | 1983e7a23490ff13a46498d9a065cb949ef2d897a351da357834c1e1c1fbaa04 | 2242 | test record |
| db-backup/LOCAL_TEST_RESULTS_run_v6.md | 2de4c34944e99dce5f1c50648bbd65f3cedad4b062bed27527ba818b37c9bad2 | 1395 | test record |
| db-backup/LOCAL_TEST_RESULTS_run_v7_restore_v4.md | f20695959b739666fcc41827bf8f163770d8ec8073853aaabf289f3682ea6b74 | 1905 | test record |
| db-backup/LOCAL_TEST_RESULTS_v16.md | 44910ddc9acfc0926dd5cd813d081f37f81b152114cdf65b2c3338267ceb7b3c | 2053 | test record |
| db-backup/LOCAL_TEST_RESULTS_v17.md | 04cb16cbd42e4dc1df664286213c5ee82837d31f9368e483024e48b33fdb0331 | 2472 | test record |
| db-backup/LOCAL_TEST_RESULTS_v18.md | 387286fd60da6807de85d60f4204b1a058eb4254009dfae54daf8835eb24a767 | 1850 | test record |
| db-backup/LOCAL_TEST_RESULTS_v19.md | 33cecad6194c44536b2afab4bab6f6a39bd110381227f3d75c3d0b296867535e | 1648 | test record |
| db-backup/LOCAL_TEST_RESULTS_v20.md | 5feefc6300ef2ad6b91daa5e83ffcbaa95ad803008ab467d03253398fa07cbdf | 911 | test record |
| db-backup/LOCAL_TEST_RESULTS_v21.md | 83eea0f2ccb272a6593803f3d9c0889b5df772ab1ad74e02d2ebbc7fd5f4cb20 | 1160 | test record |
| db-backup/LOCAL_TEST_RESULTS_v22.md | 8ba79703dce26b10337d4ba53627b67c803207ed91985d24c8218102c5a69a50 | 1482 | CURRENT |
| db-backup/ROLE_AND_KEY_NOTES_v1.md | 1d3d287642396fa01286ab94697864d82ebd2f9c5be2d3bc761ee816894d01e7 | 1371 | SUPERSEDED (kept as filed) |
| db-backup/ROLE_AND_KEY_NOTES_v2.md | 0ad014ac9fd2abc279d9739bde2f4b97d4a0bd14cc70c825ca5443b4ae52944a | 2052 | CURRENT |
| db-backup/age_keygen_line_v1.txt | 280dabdb1051a4dca76228e6b17ccbdae7a7f8cb2f2b8dd589d5630a29c8d961 | 442 | SUPERSEDED (kept as filed) |
| db-backup/age_keygen_line_v1_to_v2.diff | 872bcd0e0b9084e3879f736c08609f93e2099bddeb640ea77f0a806f9540458f | 1071 | diff (record) |
| db-backup/age_keygen_line_v2.txt | 8dff75f630b02bcdbc9e5bafeea26a6b32a3af712df972ebdde97b6cd8d5ff5f | 617 | SUPERSEDED (kept as filed) |
| db-backup/age_keygen_line_v2_to_v3.diff | 5afde95ba9f6c57c370db5a49f7fec2b7bddee15e50e165db65e381181328f6d | 1252 | diff (record) |
| db-backup/age_keygen_line_v3.txt | 636218a408d3b3cbeab7ee49eeddd7f11ae836adf1066ab18088897954a44cb5 | 623 | CURRENT |
| db-backup/backup_role_v1.sql | df45c3349e1d9e9970b2e1d0389254560c4b290cfaebc5d89b323320b6de12c1 | 3829 | SUPERSEDED (kept as filed) |
| db-backup/backup_role_v1_to_v2.diff | 58777115ffb61faecb9dae5b29a3e39312ee0c840f9f03a4201469529910442e | 2488 | diff (record) |
| db-backup/backup_role_v2.sql | 866552bc9b4daf028aa0e05e0f027e0e628a995a207583d9c7e38ecdfc1d573f | 5157 | SUPERSEDED (kept as filed) |
| db-backup/backup_role_v2_to_v3.diff | 0de8e41ba26ea7c7c9578122cf65a98332a0aad5e20cd420d9ceb6f2832420a5 | 735 | diff (record) |
| db-backup/backup_role_v3.sql | 1a0ac2e8d77063507e5444065e5fe35ac8460a5356853663a44a1bae1ce057f0 | 5869 | SUPERSEDED (kept as filed) |
| db-backup/backup_role_v3_to_v4.diff | 5bee24461ec6c0aab47549fa8faf25db385ea8a1a6d6cd002933a39ceb6382e9 | 472 | diff (record) |
| db-backup/backup_role_v4.sql | 73786e8b6fa4c1917113ea9031de443ebf9561dc408159fb2529254126c74abf | 6327 | SUPERSEDED (kept as filed) |
| db-backup/backup_role_v4_to_v5.diff | 9619d8c3ed228d1c998adc1542a4d0f7847c1c402ff32c2d339ed9b69ad31a90 | 1069 | diff (record) |
| db-backup/backup_role_v5.sql | 60b586df9df5dedb1095d1ce45d0fc76ec3330bf9d03cb45a8f44132ec30dea9 | 6574 | CURRENT |
| db-backup/db_backup_box_keygen_v1.sh | 86aa56e4ae27630dd5030108c73919df566af3ef7dd207b5757a699c72d0ae80 | 6364 | SUPERSEDED (kept as filed) |
| db-backup/db_backup_box_keygen_v1_to_v2.diff | e91be98cfdfbe1e6038e18b7e6833f175a06332985210236239aa8e067cd7180 | 1342 | diff (record) |
| db-backup/db_backup_box_keygen_v2.sh | d76b86156b10b1dc985180ce44cc450c333290a3cb3365bf33c06c2c7fe89b16 | 6856 | CURRENT |
| db-backup/db_backup_inventory_v1.sql | 2851c2f92f7909c289f9458430392d6c975e0b1d7823b9e6eedb3044f7a8ba3b | 6274 | SUPERSEDED (kept as filed) |
| db-backup/db_backup_inventory_v1_to_v2.diff | 0de17f30850c59c5227b4cacfe0b83bdfa053d1f9202a223932e157362eac2a3 | 4949 | diff (record) |
| db-backup/db_backup_inventory_v2.sql | 8b62ecbb6186d4379d4ac17270a61642d0493d910e0185a6831120b88dbff662 | 10052 | CURRENT |
| db-backup/db_backup_kept_sweep_v1.sh | 0ab90e6993cd2ce1730cd2c0556c17e5af4856513edc340d2adb0c74d7b540ea | 4101 | SUPERSEDED (kept as filed) |
| db-backup/db_backup_kept_sweep_v1_to_v2.diff | 1d5296379b246269afeb30d92d1b9500d3855e367bdad4c4b55f8e0334630bfd | 3852 | diff (record) |
| db-backup/db_backup_kept_sweep_v2.sh | 255fc74221ae01f1dad3eed2d0f70f7d246a82ac3ffe641ebf9b9cb04189b14a | 4428 | SUPERSEDED (kept as filed) |
| db-backup/db_backup_kept_sweep_v2_to_v3.diff | 3dc26572c2194327f035cb4e19afb22f4c1e59c972430506cfa4a273d8100bdf | 3369 | diff (record) |
| db-backup/db_backup_kept_sweep_v3.sh | 8727a7240ffa650c5bf6ec7f31dd7cd83a2f6254e5210797da42a69088388d8b | 5278 | SUPERSEDED (kept as filed) |
| db-backup/db_backup_kept_sweep_v3_to_v4.diff | 8614f42358c8fd7e29c7c844a76e245386e4da3b052109d676258e9044349b3d | 2431 | diff (record) |
| db-backup/db_backup_kept_sweep_v4.sh | 0e15a84bfff3033be7eabda4642ab8e06ef1830c5e3e1622cc85626355d0290e | 6288 | SUPERSEDED (kept as filed) |
| db-backup/db_backup_kept_sweep_v4_to_v5.diff | 3f6c9f5ee9deef899eb8f5ae08ce9b5e5037903ec402e997487e31ba87cf5bc8 | 5281 | diff (record) |
| db-backup/db_backup_kept_sweep_v5.sh | 042a5d113f20eb4e5f35e52645a93a194820ab19d245daa8f2c6e83fe7bd62b3 | 7751 | SUPERSEDED (kept as filed) |
| db-backup/db_backup_kept_sweep_v5_to_v6.diff | a5f6b41a6ad34761f9fa7d986c6b6ac939e7d2b26f248d959c19c71519b73f47 | 4992 | diff (record) |
| db-backup/db_backup_kept_sweep_v6.sh | ada70b1264e5050a327b4702605878613940c210f6438d6ca987ae746db00a13 | 8505 | SUPERSEDED (kept as filed) |
| db-backup/db_backup_kept_sweep_v6_to_v7.diff | 25952b87fa7ebb9f264e8c0950c07e4f8d73508ba125e87ea0b6c74fd2488c5b | 6062 | diff (record) |
| db-backup/db_backup_kept_sweep_v7.sh | ced3880b4a8fbac5a9c225cfb2e23c97169c525d0d73780df287b7853d0c1521 | 8816 | CURRENT |
| db-backup/db_backup_observe_v1.sh | 0b25a37c58f12abded5b60bcf57a18ac963dca8ea2c39d1fce5e439aa01a0b88 | 4166 | CURRENT |
| db-backup/db_backup_restore_test_v1.sh | ed908ac7316ce48daee6fa3e6ee33dd8a052df9b74b0b4e1471e98d52f828ae6 | 23478 | SUPERSEDED (kept as filed) |
| db-backup/db_backup_restore_test_v10.sh | 2d1dd5b0b55bc46acaf7d31cc43d9bfc03bd6427b94fcaadb319064f463db089 | 43813 | SUPERSEDED (kept as filed) |
| db-backup/db_backup_restore_test_v10_to_v11.diff | 3bc865d9bc314cd4760e72cac36c1f2fdde16328459e2f5b586446bcba243251 | 4657 | diff (record) |
| db-backup/db_backup_restore_test_v11.sh | 86b237858968f0f15d85dc8d3d411390e1a6c7c02f94ec03950b3256018df054 | 46967 | SUPERSEDED (kept as filed) |
| db-backup/db_backup_restore_test_v11_to_v12.diff | f3b60fecc593c963c8653ee381cee3f286dae205d47dc99865d6a44043a0d0df | 1242 | diff (record) |
| db-backup/db_backup_restore_test_v12.sh | 6921f0a443e5dce44fc47bc1c94f0890044c8ff442af4352fe77ff71259fd048 | 47995 | SUPERSEDED (kept as filed) |
| db-backup/db_backup_restore_test_v12_to_v13.diff | e0b796cc791156648d453567db4e66c826746485ba2ab4da8421eb1bb30420e9 | 1459 | diff (record) |
| db-backup/db_backup_restore_test_v13.sh | 3d0c64cda40ba6b314a34bd5918da1fb655f2de4d75c8d509188436dbd179c0a | 49138 | SUPERSEDED (kept as filed) |
| db-backup/db_backup_restore_test_v13_to_v14.diff | 786d92bb48d92fd3863b65152a77b7b6bc2b09e444aa52abf2c5ba351981e082 | 3253 | diff (record) |
| db-backup/db_backup_restore_test_v14.sh | 1472050e1192e6e015247e68f0b620e9cb281630c56f4b87d851b306e2013235 | 50303 | CURRENT |
| db-backup/db_backup_restore_test_v1_to_v2.diff | fa8ba6484838f700488721dae2406bbe8f54eec2059f6251633fe3ed6aae1b2b | 284 | diff (record) |
| db-backup/db_backup_restore_test_v2.sh | 85317db499b0e03b032cce184a215691c6e8e9b2724a9fa5b465d1e7bc579e9f | 23698 | SUPERSEDED (kept as filed) |
| db-backup/db_backup_restore_test_v2_to_v3.diff | c27569951bb5695ce8fdfa5f254b5fe3370bf55e46d46c52ea28770da155c8b7 | 4345 | diff (record) |
| db-backup/db_backup_restore_test_v3.sh | 366752387f91262c7affaad21f066bae112585615ec6723c44adf9d8fd70b8c6 | 26355 | SUPERSEDED (kept as filed) |
| db-backup/db_backup_restore_test_v3_to_v4.diff | 299f52ad78bc9c30867be740f04a1f1dbbc63adb3a507885492a17926eb0cdd5 | 6077 | diff (record) |
| db-backup/db_backup_restore_test_v4.sh | df3f96a6aa2ff13a49f933f8debdb7b3f8461fd0e3e6fe2fcbeb4e546b7ca353 | 29633 | SUPERSEDED (kept as filed) |
| db-backup/db_backup_restore_test_v4_to_v5.diff | ef472816539f5e7670a4a8ee91d78b0e4c59c193572ade886330378408a296e3 | 2255 | diff (record) |
| db-backup/db_backup_restore_test_v5.sh | 8d595bbb88fb0007bfeb8573cde4a82568eab306b7a7e2fbaf27c8049970894b | 30768 | SUPERSEDED (kept as filed) |
| db-backup/db_backup_restore_test_v5_to_v6.diff | 00022eee601e1da26dae8625defe8691046ec13115e477d33d742bd1f2e1e764 | 1534 | diff (record) |
| db-backup/db_backup_restore_test_v6.sh | 661ee49e418becd1c8c3ef5943f1f6ba6bdc1bbee285e319fe8cc77f45765256 | 31714 | SUPERSEDED (kept as filed) |
| db-backup/db_backup_restore_test_v6_to_v7.diff | 2f0d49fad790c2a7c4b5004f0898c16ac054fa57df2b180a96d55a221dc74921 | 11026 | diff (record) |
| db-backup/db_backup_restore_test_v7.sh | 37ed1132dea8d2e997ea1c74edeac58ddcd19b2652c4f49767eff20fe37b797f | 34628 | SUPERSEDED (kept as filed) |
| db-backup/db_backup_restore_test_v7_to_v8.diff | 68bfb90ca28e5d339b456b345118b9840b63ddbdec6b154c96fd39dab09256b6 | 4430 | diff (record) |
| db-backup/db_backup_restore_test_v8.sh | b23eb23db8e54c6d49798cd3e1977db3195cb3e37cdce2b0ed8f5e3003e2b671 | 36276 | SUPERSEDED (kept as filed) |
| db-backup/db_backup_restore_test_v8_to_v9.diff | 272b692207e3272af127d3a5eccea3b443004542592f2fe9a0570568c790f9e8 | 5291 | diff (record) |
| db-backup/db_backup_restore_test_v9.sh | aadd3a73f629c7e703b4ab764169cb8920a968d3acca342ea26b67e090b30234 | 39755 | SUPERSEDED (kept as filed) |
| db-backup/db_backup_restore_test_v9_to_v10.diff | 45f1772502a1a0f49a019c3d5ff3740fc2246f608d29a882dd6d9c6ca2deeba4 | 7542 | diff (record) |
| db-backup/db_backup_retention_report_v1.sh | 2ed47b9eaf295e464d4cf2a8c4f91146547c5862e0e88dc04e8d6cdd6d93f458 | 13715 | SUPERSEDED (kept as filed) |
| db-backup/db_backup_retention_report_v1_to_v2.diff | df6b63bf6e8043f98acc3f6b643d7eb2be9c8fbf9d6df02d349b7ce745024c73 | 3912 | diff (record) |
| db-backup/db_backup_retention_report_v2.sh | 4415341f105366c38b464b0d39f9d74fd44ca93196f5169cf4183ffeefe08a04 | 15465 | CURRENT |
| db-backup/db_backup_run_test_v1.sh | a5170694962a8035a3690fb16f02436315abf5275a1dc6efebe13f6b3c78ccc7 | 32381 | SUPERSEDED (kept as filed) |
| db-backup/db_backup_run_test_v2.sh | 3312bb6d83bebf46a1728c66739ed3d33254db96e651cb333baef0e2c4dd1c7a | 33073 | CURRENT |
| db-backup/db_backup_run_v1.sh | fcdcab3d7696d066a7a3b57515df303adaca4a4212ff584d54b8b52d3181b7d6 | 26567 | SUPERSEDED (kept as filed) |
| db-backup/db_backup_run_v1_to_v2.diff | cb8ba828a2f8d04b37a8e5b2c074960d0b79667a20b27ce24a943ec86e7f76fa | 1988 | diff (record) |
| db-backup/db_backup_run_v2.sh | 6bd508d19535f8b0389610e41a03a47d4953d0c11b977e6d3e63e29c69b1e970 | 28055 | SUPERSEDED (kept as filed) |
| db-backup/db_backup_run_v2_to_v3.diff | 46431506d6f3a8dce5e3d351e691849fd7ea68ac34e3202aeb09b4b9f24785d5 | 6072 | diff (record) |
| db-backup/db_backup_run_v3.sh | 44e2d3be57cd5df181b09c0142e4b8d76cb9734a45e60411dfefbb39dba5dd57 | 30839 | SUPERSEDED (kept as filed) |
| db-backup/db_backup_run_v3_to_v4.diff | 8d2c83e509356a871e5a82bdc3ec6819e5bce9b4fe9125a2bb65a5193fe1984f | 10270 | diff (record) |
| db-backup/db_backup_run_v4.sh | f4dfddacba1c7cbc94710d95429697cdad35d8fb15159932d5238959d07cdf7c | 34691 | SUPERSEDED (kept as filed) |
| db-backup/db_backup_run_v4_to_v5.diff | 135d5a39e00b901f50c85df330302806b46656451ebede2e2ee5ef54df80c47b | 805 | diff (record) |
| db-backup/db_backup_run_v5.sh | 2ef8fc62df826b66b41f650e22d3f55e6ceaeb87b13922e840a8b4dbe084c4d8 | 34962 | SUPERSEDED (kept as filed) |
| db-backup/db_backup_run_v5_to_v6.diff | 413b7a41e1b751b41f230b494290c0adc12c7bd742e0428b6824779685e469ce | 850 | diff (record) |
| db-backup/db_backup_run_v6.sh | c23eb4ba0dc6b45b3e0dd331cce1480f244ba805adacaf7d28cd1a1bd3c73a11 | 35402 | SUPERSEDED (kept as filed) |
| db-backup/db_backup_run_v6_to_test_v1.diff | dd9100e835b256498354d0c9eb9b3f6bafe73e8c2269d512eb8f0eff469deb05 | 9733 | diff (record) |
| db-backup/db_backup_run_v6_to_v7.diff | b69ae944499b8bdbde558c9c9916d7803af7354c61ddfae8dbcb27495a98acc3 | 1158 | diff (record) |
| db-backup/db_backup_run_v7.sh | dfab1c29f9d370b89e155af472398f3673cc23b41816f768bd1ee6189c2a2665 | 36322 | CURRENT |
| db-backup/db_backup_run_v7_to_test_v2.diff | c5861d62449f0c206a5b9c3888bf37dfbb5fcdce6f460a20ed668cedfc598d17 | 10053 | diff (record) |
| db-backup/db_backup_toc_expected_v1.sql | d56d636c7a30916470ab9260994b94645148cb745e3311a1ef0336f26bedec43 | 2187 | SUPERSEDED (kept as filed) |
| db-backup/db_backup_toc_expected_v1_to_v2.diff | 6d2b96e2d1ed230d3c1631b75e8995a81af4e0927832f99fbbde7f789b24d85e | 344 | diff (record) |
| db-backup/db_backup_toc_expected_v2.sql | 2acc44f7c71da813fec60d785d917801c439312971d655252abd777c8e06cdbf | 2419 | CURRENT |
| db-backup/db_backup_user_create_v1.sh | 9dab3a3941c96a88f2b5bfc747bdf070f87b98f6a3f52a9d6868c554c5092d69 | 10438 | SUPERSEDED (kept as filed) |
| db-backup/db_backup_user_create_v1_to_v2.diff | 19a71d10936db8caea142d682896a09e8f76c893728332c0d7e8b248cef9ebed | 3309 | diff (record) |
| db-backup/db_backup_user_create_v2.sh | e4bc1c571af5c6b097ed1d5ff0d4801e8ff60a5aafe4eb6335379e2bd12f37a0 | 11702 | CURRENT |
| db-backup/db_extension_observe_v1.sql | 38d2fbbdf600c8108e7a43f3e68b004c5ff7317645857b3e1e4c800c2ca455a8 | 808 | CURRENT |
| db-backup/storagebox_db_sub_v1.sh | adb5b0972b09218e5c4ae4d68932fdf08593c339b0d0bdf22887b9a1222b3545 | 12231 | CURRENT |
| db-backup/systemd-v2/INSTALL-NOTES.txt | e7dc9400c6a8f5b81466adb23b9f6339884fa102cb6bee3d2d771c11df45bf82 | 2424 | SUPERSEDED unit folder |
| db-backup/systemd-v2/zeoconnect-backup-sweep.service | d2b2eb2df8d013f47c5e9b23d358ffa4fd69525947c97ab8f6ff1199e5f850f1 | 1512 | SUPERSEDED unit folder |
| db-backup/systemd-v3/INSTALL-NOTES.txt | b9c2a63ca5e68ed15145d5afb961fa3c7ecda35ba1d143ce89446edd0ed373db | 3297 | SUPERSEDED unit folder |
| db-backup/systemd-v3/zeoconnect-backup-retention.service | 55d70bf1989aa2c188601271c8cd7c85d3db29d77f2fc8a02c4f280fc0f7c500 | 1499 | SUPERSEDED unit folder |
| db-backup/systemd-v3/zeoconnect-backup-sweep.service | e79fc87d9f8e1cba064f7f50fa9d8f338649b48a4be96af07b0f6a926556f94d | 1476 | SUPERSEDED unit folder |
| db-backup/systemd-v4/INSTALL-NOTES.txt | 90c7bc4529a6c07ff51d552bac2651b90d83c0654430d41e1aaf30a58b1fd7ed | 4440 | SUPERSEDED unit folder |
| db-backup/systemd-v4/zeoconnect-backup-restore.service | 0713410bb9f4ce187c02af78b8e82be5dc99319689713f6262798c878cc12ed9 | 1914 | SUPERSEDED unit folder |
| db-backup/systemd-v4/zeoconnect-backup-sweep.service | 7434599070fe8fc0bfd917ba7bdb096169945b525da174e8e7bc2274bde63fb2 | 1483 | SUPERSEDED unit folder |
| db-backup/systemd-v5/INSTALL-NOTES.txt | 1a81d6124ff8dab5f968bff2263ac75df22badf50544a6f121ee4a429bdc2493 | 4774 | SUPERSEDED unit folder |
| db-backup/systemd-v5/zeoconnect-backup-restore.service | acf06ed0fb86662d594a47beed2a06bf19fe7126e2d32f8ca56ae3b0194eab5c | 1915 | SUPERSEDED unit folder |
| db-backup/systemd-v5/zeoconnect-backup-retention.service | 6ac01398c0a916699b0feb076892ae684982521b1226bdfef43bbc3015e9ab6f | 1498 | SUPERSEDED unit folder |
| db-backup/systemd-v5/zeoconnect-backup-retention.timer | 8eadce7b6bfe49d14801412a221572cb354485025d345585a31cd58364d1b43f | 748 | SUPERSEDED unit folder |
| db-backup/systemd-v5/zeoconnect-backup-sweep.service | b95d907aadf7b9aea7c241134cf465c37c62f53d6f90ef19d229eb87075633a7 | 1476 | SUPERSEDED unit folder |
| db-backup/systemd-v5/zeoconnect-backup-sweep.timer | 8320bd156b0255fff7c5f7893bd9837320168ab93eb62fb1862bcff059f06b15 | 402 | SUPERSEDED unit folder |
| db-backup/systemd-v5/zeoconnect-backup.service | 1e701859e1d77ca093e2ed1639ae185fcda79b9fcd56b2d30829058e8d46ad96 | 1763 | SUPERSEDED unit folder |
| db-backup/systemd-v5/zeoconnect-backup.timer | dcacb540699dbc8264515a937e303f9f18920733c91c8178e14e0e7a642cfe7f | 610 | SUPERSEDED unit folder |
| db-backup/systemd-v6/INSTALL-NOTES.txt | a8e943e29484ae5be057f7c0df1893863939286a23ddee412c766b141e3f4baf | 5297 | SUPERSEDED unit folder |
| db-backup/systemd-v6/zeoconnect-backup-restore.service | 482740d67ff68fbf691696eef3ad42b94532d4134374ae14e56c244835cb31da | 1915 | SUPERSEDED unit folder |
| db-backup/systemd-v6/zeoconnect-backup-retention.service | 05519e09705be0d6e715314d463ee92a2528a3450f15685c639c7ddbca4b9019 | 1498 | SUPERSEDED unit folder |
| db-backup/systemd-v6/zeoconnect-backup-retention.timer | a85da12aa232654d832dd64963c7881fe40daa2439f5351e9f9799a5588c793a | 748 | SUPERSEDED unit folder |
| db-backup/systemd-v6/zeoconnect-backup-sweep.service | a80573b0cc5e5d42ca4ab237af674d17f05a55578b2ed1743bbc1876137ee6b3 | 1483 | SUPERSEDED unit folder |
| db-backup/systemd-v6/zeoconnect-backup-sweep.timer | 4ec2729306a8ea2cc0e4b3f25e83e1bfce9932143fec7925fb6cd2b834e583ca | 402 | SUPERSEDED unit folder |
| db-backup/systemd-v6/zeoconnect-backup.service | 6b85ed89a5e7116e9325c0d2825aad5d6769ba5b4d8730d4855cd80960f10be7 | 1763 | SUPERSEDED unit folder |
| db-backup/systemd-v6/zeoconnect-backup.timer | 7d482dca2efd52103c715fe2a2094aca45e19c71539964598cc2a135d8c5caa7 | 610 | SUPERSEDED unit folder |
| db-backup/systemd-v7/INSTALL-NOTES.txt | 4b1374818ffd6f2c29e4eec1b63f5709b8a7be739e54226dcfc1ab59a0b98419 | 5350 | SUPERSEDED unit folder |
| db-backup/systemd-v7/zeoconnect-backup-restore.service | 3b6efde4747da39c22732786bb608f2d012f8211b9f3021c79d3bf668e73ed0f | 1915 | SUPERSEDED unit folder |
| db-backup/systemd-v7/zeoconnect-backup-retention.service | 9d1a9f74e52ce6699df129227bd56bdadf7b99430503743f1ef261db4e208318 | 1498 | SUPERSEDED unit folder |
| db-backup/systemd-v7/zeoconnect-backup-retention.timer | 3eff5784e5fb95fc01da1a0fe9b9c81099f26691dd3cdee71b1e483f735ab50b | 748 | SUPERSEDED unit folder |
| db-backup/systemd-v7/zeoconnect-backup-sweep.service | 4df51dac48de88e9d982650e28e0137db2e84a0851225505ebc0d3902da1e07a | 1483 | SUPERSEDED unit folder |
| db-backup/systemd-v7/zeoconnect-backup-sweep.timer | 2d07069c3905d00551f35f7a403b5ce130278690ba5b8cfe1b02fa8a55e7aefd | 402 | SUPERSEDED unit folder |
| db-backup/systemd-v7/zeoconnect-backup.service | 6d5a832a0e0416860d3d022e5718b4338737f846a6a1c747d73f9f0fbe876d7a | 1763 | SUPERSEDED unit folder |
| db-backup/systemd-v7/zeoconnect-backup.timer | 12d4e470aaf05529a85009a6a232ba1c19b42852a36b9fc6a542506ee9601e3b | 610 | SUPERSEDED unit folder |
| db-backup/systemd-v8/INSTALL-NOTES.txt | a3e28dab1180968b431db3d9c72ea37cfe194cb5ad428b909ae14f2c6eee92cd | 5483 | SUPERSEDED unit folder |
| db-backup/systemd-v8/zeoconnect-backup-restore.service | 0ad83809f766314eef4588e63f4450dd4764ab59feca994fc59e1ae7e10181e4 | 2147 | SUPERSEDED unit folder |
| db-backup/systemd-v8/zeoconnect-backup-retention.service | 5078942501afb18b49806ed54f228e684edff5283a63ea44bfcab2717f4e5b1f | 1498 | SUPERSEDED unit folder |
| db-backup/systemd-v8/zeoconnect-backup-retention.timer | 4af8718aa9e2aa0dda2937ca149e9d735e335ed91971c09e88cfe7e5853112a0 | 748 | SUPERSEDED unit folder |
| db-backup/systemd-v8/zeoconnect-backup-sweep.service | 9ae2dbf95aff71c34f112a9538560c5de58f495817c472a6a1be55a66ce634c8 | 1483 | SUPERSEDED unit folder |
| db-backup/systemd-v8/zeoconnect-backup-sweep.timer | 0eaa5031626a8b240961adcd43c5fff731d6f28941bc759df633d45af9cd38f6 | 402 | SUPERSEDED unit folder |
| db-backup/systemd-v8/zeoconnect-backup.service | 01c7ce89de6642f0e5f8531e4a2f6a6964a02fd1cd3b12c0ca204bded5106e68 | 1763 | SUPERSEDED unit folder |
| db-backup/systemd-v8/zeoconnect-backup.timer | 78c9e9c0d97406a43144295a7ee874a0b7427713b82710500fcb08a2c126c898 | 610 | SUPERSEDED unit folder |
| db-backup/systemd-v9/INSTALL-NOTES.txt | 3213aaaeb0f5fe0067d676fe9369657a7829ca0219db350195425eb924a7b90d | 5980 | CURRENT (units, complete set) |
| db-backup/systemd-v9/zeoconnect-backup-restore.service | 024301594f75c9e492824f305587630426f9354c7d1e30d39195e2fd598a1b8d | 2559 | CURRENT (units, complete set) |
| db-backup/systemd-v9/zeoconnect-backup-retention.service | a6264eaa830ce8ba353b286409ccf984db9299e13e9916d5dc65d006f0f1ad0f | 1498 | CURRENT (units, complete set) |
| db-backup/systemd-v9/zeoconnect-backup-retention.timer | b2895b990308b0609211c9ac984902efa68bbf563bfc97301d26a5ca8c659d89 | 748 | CURRENT (units, complete set) |
| db-backup/systemd-v9/zeoconnect-backup-sweep.service | eb9c8a6908f29c6b9b568d1957db2c4e4cb3c72e3da222e04214a59c8af5811f | 1513 | CURRENT (units, complete set) |
| db-backup/systemd-v9/zeoconnect-backup-sweep.timer | 93378ace76fbd827fcc8248adb7885bc621c5f63618abbc39afcd59a63b2c9f0 | 402 | CURRENT (units, complete set) |
| db-backup/systemd-v9/zeoconnect-backup.service | eb0d5cbcb3e922ad2e5aee7d7f735a72502ba7190f5b5b5754f5f7101d8bece2 | 1763 | CURRENT (units, complete set) |
| db-backup/systemd-v9/zeoconnect-backup.timer | 6d96730c6b521e36c2a69604a785cbdf02af1bff87d581cfd6017ea52fc151a3 | 610 | CURRENT (units, complete set) |
| db-backup/systemd/INSTALL-NOTES.txt | 68d60667953d09f6515b34f000a9d7e2392561f779d7c57b14f39030b1f6af93 | 2071 | SUPERSEDED unit folder |
| db-backup/systemd/zeoconnect-backup-retention.service | c7c32c280a0259862fbeea9b3f4cd1f4eb15691e2e32533b18af322056f571c6 | 1306 | SUPERSEDED unit folder |
| db-backup/systemd/zeoconnect-backup-retention.timer | ef3e0aa8363eb96bf336e04c690d6887abcf7323ff9c3e06d21bbd74018ba7c9 | 347 | SUPERSEDED unit folder |
| db-backup/systemd/zeoconnect-backup-sweep.service | 06f457ef7a5f3036b5848fe13fe29b0da22db91a8c8429b1762a3c8f92f0a780 | 1248 | SUPERSEDED unit folder |
| db-backup/systemd/zeoconnect-backup-sweep.timer | 126dd5f5f55829c7778a8f87da4ea474f12e7a3331a881396225eb87cab67f48 | 395 | SUPERSEDED unit folder |
| db-backup/systemd/zeoconnect-backup.service | 8947421f181af8ea19da06db82d3d7527ddfe16de8e00913050287225039b3b6 | 1756 | SUPERSEDED unit folder |
| db-backup/systemd/zeoconnect-backup.timer | ebed09dc34a5de313d0b542c6b498de394ea47afe3506f1f368a6b2584df273f | 603 | SUPERSEDED unit folder |
| tailnet-policy/tailnet_policy_hash_check_v1.sh | 9f41dc63692bacfa79bbd9a5a681db02cedffeeb9df7c71f3835cd15e6348692 | 804 | SUPERSEDED (kept as filed) |
| tailnet-policy/tailnet_policy_hash_check_v2.sh | bf2a1511ed786182a44d15239e8b39e45cac78f69c42338ed7e7b398e328833f | 2477 | CURRENT |
| tailnet-policy/tailnet_policy_save_line_v1.txt | 44b73d446660a62ab509212198acdb349dbbe48addda7d97d2ee3982b29b9b32 | 731 | SUPERSEDED (kept as filed) |
| tailnet-policy/tailnet_policy_save_line_v2.txt | 0d00dca2e117a91ae555a9e1bb0b9d50b892f9b7ce63348b9c45de289ac1f0b3 | 872 | CURRENT |
| zmsgd-nodes/AGENDA_NODE_NOTE_v1.md | 891aededcfca52c85aa378877aebcc95e8bf14a55ea90bec12583b1e23ba31ba | 2866 | CURRENT |
| zmsgd-nodes/AGENDA_NODE_NOTE_v2.md | 430fbd4febe7a505865b5a49832544aae8ee3f2762e48b976a897bc7e505b183 | 1405 | CURRENT |
| zmsgd-nodes/zmsgd_nodes_add_node_v1.py | c4be7645cfa03cd5eadd91db6419e45c352487f5ab50ae5e2f62322c9f1320f1 | 12756 | CURRENT |
| zmsgd-nodes/zmsgd_nodes_add_seat_v1.py | 6546f0668078d8b58d6b9272d2f45d161665a9402e12496a738f994fedf2168f | 9731 | SUPERSEDED (kept as filed) |
| zmsgd-nodes/zmsgd_nodes_add_seat_v1_to_v2.diff | 4dbd88b25ff2b6317568641d6a7c9fd7ab6971f2eabb3f495a805f8cdc3d25b7 | 548 | diff (record) |
| zmsgd-nodes/zmsgd_nodes_add_seat_v2.py | 3d393114f11a1195f23e47bacada0b5f3d470071317b9ac989bafed409178882 | 10225 | SUPERSEDED (kept as filed) |
| zmsgd-nodes/zmsgd_nodes_add_seat_v2_to_v3.diff | 846d2196117e91b9b509cdee9f9ef1a5a33d130f42a73061193c6638eb90b402 | 3009 | diff (record) |
| zmsgd-nodes/zmsgd_nodes_add_seat_v3.py | 5e19176acc44115290d1a1f65b9f2e37757693a5269905f7274365539370da9e | 11940 | CURRENT |
