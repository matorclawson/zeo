sow: zeoconnect-ops-SOW-11 (ask msg-zeoconnect-ops-sow11-cbbatch8-delta-review; Architect rulings ans_94166df7ff2e48aa and ans_9d5c28c592d3fa76). Council DELTA review of cb_batch_v8.sh (sha256 3c458dd43643eb0ecb4b4a7af448e6b2c9cfc26b0c0062c2cc7319c8b08935b4) vs the ADEQUATE v7 (ca87ca2e, zc-zcops-cbbatch7-86c6-v1), at records head 96f2cbc74701a9d2908fa53ede286d0512b5be23 (one commit, 'sow: zeoconnect-ops-SOW-11'). Verdict id zc-zcops-cbbatch8-3c45-v1.
VERDICT: ADEQUATE. The operator may run v8. The diff vs v7 is exactly the header, step 3 (lines 142-243) and the ledger/RESULT tails (329-330). A non-empty backups list takes the v7 path byte for byte, and any other shape fails as in v7.
STEP 3, LOCAL EXPORT (only when the document is an object with an EMPTY backups array):
- prints every drop, truncate, delete, update-set, rename and alter-column-type statement of the todo migrations, with file:line;
- derives the touched public tables and intersects them with pg_tables;
- names private and vault tables as NOT exported;
- umask 077 BEFORE any write; root and run dir chmod 700; mkdir of the run dir must create it (no reuse);
- table names checked against ^[a-z0-9_]+$ before SQL;
- per table ONE statement does the bypass proof (rolsuper or rolbypassrls of current_user), count(*) and jsonb_agg in the same snapshot; it requires bypass=true and rows==count, and refuses above 200000 rows;
- each file is 0600 and verified non-empty, mode 600 and a JSON array; rows, bytes and sha256 go to a 0600 MANIFEST.txt; file count == table count;
- the RESULT and ledger name recovery=local-export plus the manifest sha256; the restore line is printed and NEVER run;
- every failure stops before the dry run and the push.
Row data passes only through $TMP (mktemp -d, 0700, removed per table and by the EXIT trap).
COUNCIL'S CHECKS AGAINST THE PINNED COMMIT 5a5e661c (ops' dedicated clone):
(a) Table derivation is COMPLETE for the 32 pending migrations. Every top-level data or DDL statement names public.; the unqualified hits are policy 'for update' clauses, comments and statements inside function bodies (the textual scan over-approximates, which is safe).
(b) NO pending migration touches a private or vault table, so excluding them loses nothing for this push.
(c) There is no pause between the export and the dry run and push (no prompts), so the Architect's 30-minute window holds by construction.
(d) Number fidelity: to_jsonb keeps numeric and bigint as JSON numbers. The script's jq is /opt/homebrew/bin/jq; on matormini it is jq-1.8.2, which preserves 20-digit integers and long decimals verbatim (tested).
(e) Exported public rows may include credential_envelopes ciphertext and digests; the wrapping keys stay in vault, which is not exported. Acceptable in 0600 on the local ZeoWork disk, with the retention below.
P3 (operator page or ledger text; NO new script needed):
1. Retention: delete /Volumes/ZeoWork/zeoconnect-ops/backups/<STAMP> 7 days after the release is accepted, or once a real Supabase backup exists, by a named manual ops step.
2. State that ZeoWork is a local, unsynced volume.
3. The tables are exported one by one, each internally consistent but not one cross-table snapshot; the push follows within the same run.
4. On the run host, jq must be 1.7 or later (it preserves number literals); check $JQ --version on the iMac before the run.
5. On a failure the partial export is left for manual removal. Next version: remove BKDIR automatically on failure (nothing in production has changed at that point).
NOT VERIFIED: the Python test file (72 PASS claimed; Council doesn't run Python here); the live CLI's response-size limits (a truncated response fails closed: jq parse or count mismatch).
