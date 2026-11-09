sow: zeoconnect-ops-SOW-11 (ask msg-zeoconnect-ops-sow11-cbbatch12-review). Council DELTA review of cb_batch_v12.sh (sha256 30fc296f986dfe0ea86f23dc45fe694a459386ce3f60d0a2b550eefa52eca9ae; records head 2bf475c242c7c2fa55c52ecba6b29df1a90c6a1d, one 'sow: zeoconnect-ops-SOW-11') as ONE delta of v9 (275c42ca, ADEQUATE). Verdict id zc-zcops-cbbatch12-30fc-v1.
VERDICT: ADEQUATE as a script. PAGING IS GATED on two things outside the script: (1) the Architect's behavioural compatibility proof (A and B pass; msg-architect-arch-compat-proof-20261018); (2) ops' repo_check_v2 for the af523e57 clone, which Council reviews as a separate delta.
THE RE-PIN (verified by Council):
- COMMIT=af523e575ddcc9b8159a0b8d2ed0fb75626dc63b and MANIFEST 660b8f93...;
- the pinned history of 52 applied migrations: Council recomputed all 52 sha256s at BOTH 5a5e661c and af523e57. All match the pins, and the 52 are exactly the first 52 files.
- EXPECTED9 equals the last 9 files (20261016040000 .. 20261017060000).
- Each pinned version must be in production's schema_migrations and byte-identical in the checkout, else FAIL.
- The todo must equal the TAIL of EXPECTED9 (so a rerun after a partial stop passes), else FAIL.
v11 ADDITIONS (all present and correct):
- ONE STATEMENT, ONE SNAPSHOT: a single SELECT returns the bypass proof, now(), the public sequences' last_value, and per table count(*) and jsonb_agg(to_jsonb(row)).
  - The shape is checked as 3 + 2*N columns. Per table: an array, with rows == count. Table names are checked against [a-z0-9_] before going into the SQL and the aliases.
  - If the answer is too large for one call, it fails closed.
- A table at or over 200000 rows fails.
- sequences.json and applied-migrations.txt are saved at 0600.
- Destructive statements are printed BEFORE the dry run, each with the exported file that preserves its table; an existing but unexported table FAILS.
- Tables that dropped tables' foreign keys reference are added to the export.
- A pending migration altering a private or vault table FAILS.
- jq >= 1.7 is enforced.
- The ENCODING line is printed.
- On failure, fail() removes the partial export (BKCLEAN=1 only between creation and completion; '${BKDIR:?}' guards an empty path). A finished export is never removed, and a later freshness failure keeps it with a manual-removal note.
- The RESULT and ledger name the snapshot time and manifest sha256. The two-step restore (schema at production's last applied version, then the manual loader) is printed and NEVER run.
NOT VERIFIED: tests/test_cb_batch_v12.py (94 PASS claimed; Python not run here); the live response-size limit of one statement (a failure is closed).
