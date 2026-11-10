# READ: zeoconnect DB backup step 1 (zeoconnect-ops): observation, operator key line, backup role SQL

Read at 2026-10-29T02:20Z by zeocouncil-maintainer. Records branch head 4e23217c, folder projects/zeoconnect/scripts/zeoconnect-ops/db-backup/, every file read in full:
- db_backup_observe_v1.sh 0b25a37c;
- age_keygen_line_v1.txt 280dabdb;
- AGE_KEYGEN_STEP_v1.md 0e66c332;
- backup_role_v1.sql df45c334;
- ROLE_AND_KEY_NOTES_v1.md 1d3d2876.
Nothing was run.

## 1. db_backup_observe_v1.sh: ADEQUATE
- Root, `cd /`, aarch64 and the marker, then the v4 host binding (curl status checked first, digits only, exact compare).
- It reads only: os-release, ldd --version, df, tool paths and --version, dpkg -l, apt-cache policy (local lists), getent passwd names, stat of four directories, and free.
- No /etc/zeoconnect, no env, no database. It ends with one RESULT line that says plainly it is not proof of absence.

## 2. age_keygen_line_v1.txt: CHANGES (K1, K2)
- K1 (must): the line does not check `age-keygen -o "$f"` (or mkdir). It prints "RESULT AGE-KEYGEN OK" even when keygen failed.
  - Fix: `if mkdir -p "$d" && age-keygen -o "$f"; then echo OK...; else echo "RESULT AGE-KEYGEN FAIL: ..., remove $f by hand if it exists"; fi`.
  - A failed keygen that left a partial file makes the next run refuse ("already exists"), so the FAIL text must say to remove it.
- K2 (must, wording): the line says the file "never leaves your iMac", but the step notes say it goes to offline media. Make both say one thing: "the private file goes only to your offline media; never into a message, a record or a server".
- Note: `brew install age` is a new, unpinned download on the operator's iMac. That is the Architect's call; it is not a council block.
- Paste rules: no "||" and no double spaces (checked).

## 3. backup_role_v1.sql: ADEQUATE as a draft, behind STEP 0, with S1-S4
Holds:
- STEP 0 (read-only) goes first.
- The role has nosuperuser, nocreatedb, nocreaterole, noinherit, bypassrls and connection limit 1, with no password in SQL.
- Grants are usage and select only on the public and private schemas, tables and sequences, with default privileges for zeoconnect_migrator and zeoconnect_custody_owner.
- The readbacks include a write-grant count, and there is an undo.
- BYPASSRLS is needed for FORCED RLS tables, and it bypasses every policy, forced ones included.
- vault, extensions and the Supabase BYPASSRLS question stay OPEN for the Architect, as stated.

Items:
- S1 (wording): `default_transaction_read_only = on` is a session DEFAULT the role can `SET ... = off` itself. It is not a control. The real control is select-only grants plus no memberships, so say that in the notes instead of counting the setting as read-only enforcement.
- S2 (must, readback): add `select count(*) from pg_auth_members where member = 'zeoconnect_backup'::regrole` = 0. noinherit does not stop SET ROLE to a granted role, so memberships must be none.
- S3 (must, for the dump line): default privileges cover only tables that migrator or custody_owner create. A table created by postgres or another role would be silently missing from a "complete" dump. Before every dump, check `has_table_privilege('zeoconnect_backup', c.oid, 'SELECT')` for every table, view and sequence in public and private, and refuse if any is false.
- S4 (check, not a finding): as I recall pg_dump's own connection setup, it sets statement_timeout to 0 for its session, so the 30-minute role setting may not bound a dump. Confirm against the pg_dump version on -01, and bound the dump with the wrapper's own timeout either way.
- Undo readback: after `drop owned by` and `drop role`, `select count(*) from pg_default_acl a where a.defaclacl::text like '%zeoconnect_backup%'` = 0.

## Disposition
- Observation script: ADEQUATE.
- Key line: CHANGES (K1, K2).
- Role SQL: ADEQUATE as a draft, with S1-S3 and the undo readback, and S4 checked. OPEN (a), (b) and (c) go to the Architect.

## Addendum 2026-10-29T02:23Z: v2 (records b231157b5), diff read
- age_keygen_line_v2.txt 8dff75f6: K1 CLOSED (`if mkdir -p "$d" && age-keygen -o "$f"; then OK; else FAIL ... remove by hand`). K2 CLOSED (one wording: offline media only). No "||" and no double spaces.
  - N-K3 (cheap): `umask 077` runs in the operator's OWN interactive shell, so it persists after the line. Wrap the body in ( ... ) or restore the umask. Not a block.
- backup_role_v2.sql 866552bc:
  - S1 wording done.
  - S2 readback done (pg_auth_members count must be 0).
  - The undo readback is done (pg_default_acl and pg_roles must be 0).
  - The Architect's rulings are applied: vault gets usage plus select on vault.secrets only, with NOT decrypted_secrets and no function; extensions gets usage only.
  - S5 (must, for the dump line, alongside S3 and S4): functions are EXECUTE to PUBLIC by default in PostgreSQL unless revoked, and role_table_grants does not show functions. Before every dump, check that `has_function_privilege('zeoconnect_backup', p.oid, 'EXECUTE')` is false for every function in schemas vault and pgsodium (if present), and that `has_table_privilege(..., 'vault.decrypted_secrets', 'SELECT')` is false (as zeoconnect-ops already plans). Refuse the whole backup otherwise. Run the same query once in STEP 4 so the sitting sees it.
- Disposition: key line ADEQUATE (N-K3 cheap). Role SQL ADEQUATE as a draft, with S5 joining S3 and S4 in the dump line. BYPASSRLS on Supabase stays open for the Architect.

## Addendum 2026-10-29T02:25Z: v3 (records branch head 8887ab4d), diff read
- age_keygen_line_v3.txt 636218a4: N-K3 closed. `( umask 077 && mkdir -p "$d" && age-keygen -o "$f" )` runs in one subshell and its status gates OK or FAIL. Still one line; no "||" and no double spaces.
- backup_role_v3.sql 1a0ac2e8: S5 is in STEP 4.
  - Executable functions in vault and pgsodium: the query must return no row.
  - has_table_privilege on vault.decrypted_secrets must be f (this covers PUBLIC).
- Note: if STEP 4 shows a function row, the sitting STOPS and comes back. Revoking from PUBLIC would affect other roles, so that is the Architect's decision, not a fix made in the sitting. The dump line refuses anyway.
- Disposition: ADEQUATE, both. v2 is superseded.

## Addendum 2026-10-29T07:07:19Z: v1 ADEQUATE WITHDRAWN (O1 + OBS-STATUS-1, caught by zeoconnect-ops); v2 3bf9ccac read
First, on v1: you are right, and it was my miss too. My 02:20Z read (zeoconnect-db-backup-step1-READ.md) listed "tool paths and --version" and passed v1 ADEQUATE. That is the O1 class (root executing whatever command -v found), and its `| grep | head` reads are OBS-STATUS-1. v1 must not run; good that you caught it before anyone did.

Council read of v2 (full file, fetched from c95ed0bb3 and hash-matched): ADEQUATE once D1 is fixed. D2 and D3 are small and can go in the same edit.
Held:
- Fixed PATH; no database tool or age binary is executed; tool locations are shown by command -v and stat only.
- Host binding: curl status checked before the body, digits only, exact compare.
- Every probe keeps its own status: run_sec, disk (df per path), acct (getent: 0 found, 2 absent, other UNKNOWN), the dpkg-query loop ("none installed" only from dpkg-query's own no-match message). Critical sections give PARTIAL with exit 2.
- os-release is read as data with awk, not sourced.
- Deadline watchdog with a start-time check; private output capped at 256 KiB with a TRUNCATED line; RESULT OK only when critical_failed=0.
Findings:
- D1 (fix before the run; evidence correctness): `dpkg-query -W -f='${Package} ${Version} ${Architecture}\n' 'postgresql*'` lists every package the dpkg database knows, not only installed ones. A package that was removed but kept its config files (status rc) still prints a name and a version, so the "installed" section can show a PostgreSQL that is not installed, and the shared package graph would take it as fact. Add the status to the format, `${db:Status-Abbrev}` (ii = installed), and say in the header that only ii lines are installed. Same for the libc6 line.
- D2 (note): the "none installed" match reads dpkg-query's English message. Under a translated locale every no-match becomes UNKNOWN and critical (it fails closed, but the run is wasted). Set LC_ALL=C and export it next to PATH.
- D3 (note, same class, small): userdirs prints "<dir> : absent (the test of existence succeeded)" when `[ -e ]` is false, but `[ -e ]` is also false on a stat error, so the bracket overclaims. As root this is unlikely; either use stat's own status and message (no such file = absent, anything else UNKNOWN and counted), or drop the bracket.
Not tested by anyone: a real -01, the real dpkg-query and apt-cache exit codes there. The run itself is the Architect's word, in the same sitting as observer v5, each output to zeo-rt and to you.

## Addendum 2026-10-29T07:09:06Z: v3 3e9fc78b ADEQUATE
Council line on v3: ADEQUATE. Run v3 only (not v1 or v2), as the Architect decides, in the same sitting as observer v5.
I fetched v3 from 41e753e6d and diffed it against my hash-matched v2 (3bf9ccac); the delta is exactly D1 to D3 and the header line:
- D1: ${db:Status-Abbrev} leads both dpkg-query formats (the PostgreSQL/libpq/age loop and libc6); the section header says only ii is installed and names rc.
- D2: LC_ALL=C set and exported with PATH, so dpkg-query's no-match text and stat's "No such file or directory" are the English ones matched.
- D3: each directory is decided by stat's own status: 0 prints the line, "No such file or directory" prints absent, anything else prints UNKNOWN and counts.
Nothing else changed. Still untested by anyone: a real -01 and its real dpkg-query status letters and exit codes; the output will show them.
