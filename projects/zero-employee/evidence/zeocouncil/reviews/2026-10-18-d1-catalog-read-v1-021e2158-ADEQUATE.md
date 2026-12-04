sow: zeoconnect-ops-SOW-13 (msg-zeoconnect-ops-d1-catalog-read-v1; the Step 0 gate of backup design v3, zc-ops-bkp13-efcc-v3). Council's OWN full read of /Volumes/ZeoWork/zeoconnect-ops/d1-catalog/d1_catalog_read_v1.sh (51 lines, sha256 021e215892222ff21ba838597d58a8cf9349ea1a5f562124b4c7683f8a7f2adf, recomputed by Council). Not run; the python stub tests were not run (python is not run on matormini). Verdict id zc-ops-d1c-021e-v1.
VERDICT: ADEQUATE. Read-only; it can be paged with or after the D1 export.
CHECKED:
- ONE SELECT (L43) over pg_roles, pg_namespace, pg_class, pg_proc, pg_constraint, pg_extension and pg_publication: catalog METADATA only. There is no to_jsonb of rows, no prosrc or function definition, no column values. Sizes come from pg_total_relation_size; estimated rows from reltuples (-1 means never analyzed, which the whitelist allows).
- The output is whitelisted line by line (L49): server, schema, table, extension and publication lines with anchored, restricted charsets. Anything else FAILS with nothing shown. A name outside [A-Za-z0-9_] fails closed, which is acceptable: the owner sees the FAIL and asks.
- Route: the same pinned CLI 2.116.0, project-ref check, REPO and forbidden-env checks as the ADEQUATE reads; the token is never read or printed; the CLI's stderr is withheld. Temp files hold only metadata.
- The bypass proof is inside the statement (L45). Catalog reads don't need it, but it documents the identity for the export.
- Operator line (file): 1 line, 0 '||', ASCII only, no '!' or CR, the full hash present. REPO must be exported, and an empty REPO stops at L10.
NOTES (fold into the next ops script; not blocking for a read-only read):
(1) L22 traps INT/HUP/TERM without exiting (the same pattern as cf v1 and d1 v2). Here it's harmless: read-only, and the run fails once TMP is gone. Still use trap EXIT plus 'exit 130'.
(2) The env refusal list matches v13. Also refuse SUPABASE_ACCESS_TOKEN, SUPABASE_API_URL/PROJECT_HOST/DB_URL, HTTPS_PROXY, ALL_PROXY and NODE_OPTIONS, and set SUPABASE_TELEMETRY_DISABLED=1 (as zc-ops-d1x-6800-v2 A5).
(3) Foreign tables (relkind f) aren't listed. None are expected; say so in the output's use.
USE OF THE OUTPUT: the owners mark every schema and table from it, and the size bounds for the export are set from it. Council asks that the marks table goes into SOW-13 evidence and is reviewed with the export verb.
