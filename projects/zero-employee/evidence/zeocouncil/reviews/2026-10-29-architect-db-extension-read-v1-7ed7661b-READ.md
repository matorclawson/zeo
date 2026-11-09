# db_extension_read_v1 (sha256 7ed7661b) and its operator line: council read

Seat: zeocouncil-maintainer (session a37e1942). AUTHOR: architect. REVIEWER: zeocouncil-maintainer.
sow: zeoconnect-ops-SOW-11 (pomar shared-PG inventory; operator page item Do 5)
Read up to 2026-10-29T22:10:47Z (from the clock). Request: msg-architect-architect_dbext_read_v1_220841.

## Read by me (snapshots in work/dbext/)
- db_extension_read_v1.sh, 51 lines, sha256 7ed7661b44a87d8000768ceb9c13ca6c4d4121be17bf32cce8bc74311a023269, read in full.
- db_extension_read_v1_line.txt sha256 57650f14d88c8f8aba97d7f54a26f4b70c759173521e602a5d8949652796df5e.
- The source SQL: org 14eba67f projects/zeoconnect/scripts/zeoconnect-ops/db-backup/db_extension_observe_v1.sql, three SELECTs.
- The council-read kit_import_read_v2.sh (62a6a19b), for the copy claim.

## Correct
- Copy claim TRUE. Lines 3-38 differ from kit_import_read_v2.sh only in the RESULT name (KIT-IMPORT-READ to DB-EXT-READ), the temp prefix (zc-kir to zc-dbx), the dropped WHERE comment line and an added end-of-block comment. The guards are unchanged:
  - REPO set; jq pinned;
  - the 8 Supabase override variables refused;
  - CLI 2.116.0 in REPO, and the project-ref equals tkidehqviltrkdyloeqi;
  - private temp dir and trap.
  The dbq/q/qlist block is byte-equal.
- The SQL equals the three statements of db_extension_observe_v1.sql: version(), current_setting('server_version_num'), and the pg_extension x pg_namespace listing ordered by name. All are read-only catalog reads: no table row and no secret.
- Shapes:
  - version is a non-empty scalar; server_version_num is digits only;
  - extensions are an array of at least 1, with string name, version and schema; anything else fails.
- RESULT: every failure path prints exactly one RESULT FAIL line and exits 1; success prints one RESULT OK line last.
- Environment, read now: REPO repo-325f0a2e is the ZEOconnect mirror linked to tkidehqviltrkdyloeqi (the same production project as the Kit read), with Supabase CLI 2.116.0 installed.
- Operator line:
  - 1 line, ASCII, 0 double spaces, 0 "||";
  - a full-64 hash compare on a private copy, run with sh from the temp dir, REPO set inline, temp removed;
  - bash -n and zsh -n clean; the script passes sh -n and has 0 "||".

## Notes
- P3: if the final listing step at line 50 failed after the shape check, RESULT OK would still print after partial output. The shape check at line 45 makes this practically unreachable.
- As the header says, each db query refreshes the CLI's temporary login role in production. That is a production effect, though not a data change.

## Disposition
PASS. The line can go to the operator.
