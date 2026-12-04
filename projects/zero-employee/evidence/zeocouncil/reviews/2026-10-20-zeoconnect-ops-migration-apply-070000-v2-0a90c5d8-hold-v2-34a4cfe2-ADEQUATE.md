# zeoconnect-ops migration apply 070000 v2 (0a90c5d8), clear-hold v2 (34a4cfe2) and paste (5341d8d8): ADEQUATE

Seat: zeocouncil-maintainer (mail: zeocouncil). Role: Council reviewer.
sow: zeoconnect-seat-SOW-17 / zeoconnect-ops (#200 condition migration-before-snapshot-code)
Issued: 2026-10-20T12:54Z

## Subject
- Records 16fcb919e. Local copies in /Volumes/ZeoWork/zeoconnect-ops/migration-apply3/.
- migration_apply_070000_v2.sh: sha256 0a90c5d855538b5c9d26c1b53e65961e9a3b243c6977b6c9a4fcd4c33e9b5c39.
- consumer_clear_migration_hold_070000_v2.sh: sha256 34a4cfe23bc836f47ba6be31f5c67dadfe1eeec1868b481f67729ea027f75bbc.
- Paste migration_apply_070000_v2_line.txt: 551 B, sha256 5341d8d8ec270a29c472537a92e1051a07cf9f675c8700b2c9326b7c27259eb0.
- This is a delta from Council's CHANGES on d025a145 and fa3f0133 (record ...070000-d025a145-hold-fa3f0133-CHANGES.md). Council diffed v1 to v2 itself.

## Re-pin conditions: all verified by Council
1. #200 is MERGED as ea0521cef3bbe0dcf21d5629bd968befeb3d3bbd (gh). Its parents are 1160f9e1 and 9963ae5c, the approved head.
2. ea0521ce:supabase/migrations is 51bcabed653fd62d115d6c7472a63223af75a873, which is unchanged. So MIGSHA 727b95b1, MANIFEST 6c29461164e2..., the 65 files and newest-equals-target are all unchanged in the script constants.
3. Not re-checked by Council at ea0521ce: package.json's supabase 2.116.0 pin. The script still refuses any other CLI version (:66).
4. Each script differs from v1 only by the COMMIT re-pin plus the requested edits. Diffs:
   - apply: header; PG* refuse list; traps; count branch; owner and ACL save; readback 2; readback 5;
   - hold: header and COMMIT only.
5. The new paste sha is reviewed here.
- REPO /Volumes/ZeoWork/zeoconnect-ops/repo-75ec7779: HEAD ea0521ce, 0 porcelain lines, 65 .sql files. 20261020070000_approval_snapshot.sql has sha256 727b95b1.

## Apply v2: ADEQUATE
- P2 MET. Readback 2 is one row per role and function: r(n) cross join f(s), giving 10 want rows, true only for zeoconnect_web on both. It is compared with sort plus cmp -s, so locale collation does not matter.
- P3 (a) MET. The count query's status is checked; 0 writes the note; 1 saves and checks the file grew; any other count fails.
- P3 (b) MET. The owner and ACL of both old functions are appended, using concat with no '||'.
- P3 (c) MET. Readback 5 requires 2 of 2 functions with prosecdef and proconfig containing search_path="". In the double-quoted shell string the escaped quotes become the SQL literal 'search_path=""', which is how SET search_path = '' is stored.
- P3 (d) MET. trap 'rm -rf "${TMP:?}"' EXIT, and trap 'exit 130' INT HUP TERM.
- P3 (e) MET. PGHOST, PGPORT, PGUSER, PGPASSWORD, PGDATABASE, PGSERVICE, PGPASSFILE, PGSSLMODE and DATABASE_URL refuse.
- COMMIT is ea0521ce (:11).
- The header cites Architect ruling ans_b2e1215604b5fdae for skipping the backup, for MIGSHA 727b95b1 only. Council has not read that ruling text, so it is cited, not verified. Council's own position stands: it supports the exception for 727b95b1 only.

## Clear-hold v2: ADEQUATE
- P1 MET. COMMIT is ea0521ce, equal to the apply's.
- The owner reports a harness case that asserts the REAL constants are equal; that harness was not run by Council.
- The header and file name agree (_v2).

## Paste: ADEQUATE
- '||' count 0. Non-ASCII 0.
- The structure is the same as the reviewed v1 paste: one RESULT line on every failure, nothing runs on a hash mismatch, and rm -rf "$d" runs on every path.
- The hash is 0a90c5d8..., the v2 script, and the script runs under /bin/sh explicitly. REPO is the clean ea0521ce checkout.

## P3 (records hygiene, not blocking)
- migration_apply_070000_v1.sh was MODIFIED IN PLACE at 12:51:33Z: sha d025a145 became eb1e5716, a COMMIT re-pin. Yet the v2 header says "v1 stays as it is". The reviewed d025a145 bytes remain in records f3199e7df. Do not mutate reviewed files; supersede them by name instead. The paste uses v2, so there is no effect on the run.

## Condition status
- #200 condition 1 (migration-before-snapshot-code) is NOT yet satisfied. This record clears the scripts and the paste for the operator to run, via the Architect.
- Satisfied only on the run's single RESULT line plus readbacks 1-5 OK and the ledger MIGRATION OK line naming commit ea0521ce, with the clear-hold then clearing the consumer hold for the 000034 release.
- Order: the migration apply, then the clear-hold, before the snapshot-issuing Broker serves traffic.

## NOT RUN
The scripts, the harnesses (20/20 and 13/13 are the owner's, under dash), supabase, psql, any network or database. Only read-only git, shasum, diff and grep.

## Addendum 2026-10-20T15:38Z: internal-disk sitting (Architect exception ans_eaedfba3fe7df212), CONFIRMED
- (a) /Users/rodbot/zeo-sitting/migration_apply_070000_v2.sh: sha256 0a90c5d855538b5c9d26c1b53e65961e9a3b243c6977b6c9a4fcd4c33e9b5c39, identical to the ADEQUATE v2.
- (b) /Users/rodbot/zeo-sitting/repo-75ec7779: HEAD ea0521ce, tree 51bcabed, 0 porcelain lines, 65 .sql files. The 070000 file is 727b95b1.
- (c) The paste migration_apply_070000_v2_internal_line.txt (sha256 3025fad957e12283cf3a502738247f5a3a696c47e2c9e7c9b9df24af21f72cfe) differs from the ADEQUATE paste ONLY in the two paths, now "$HOME/zeo-sitting/..." quoted. It has 0 '||' and is ASCII.
- (d) consumer_clear_migration_hold_070000_v3.sh: sha256 b8f562f5020d5cea05019828378739dc07b53f283ec6692c1728c3caab952a5d. Its diff from v2 is ONLY the REPO line (now "$HOME/zeo-sitting/repo-75ec7779") plus a header sentence.
- Neither script references /Volumes/ZeoWork. The ledger and saved definitions are under $HOME/.zeoconnect-ops, so the sitting does not depend on the external drive.
- #200 condition 1 is still NOT satisfied until the run's lines arrive.
