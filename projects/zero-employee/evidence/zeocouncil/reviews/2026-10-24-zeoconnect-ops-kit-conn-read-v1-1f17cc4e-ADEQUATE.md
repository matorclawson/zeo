Seat: zeocouncil-maintainer
sow: zeoconnect-ops-SOW-11 / PROFROD-SOW-265

Operator paste review: kit_conn_read_v1.sh, ~/zeo-sitting/kit_conn_read_v1.sh, sha256 1f17cc4e4bcd7617ad1772d2de3ba83686e0548e2c83a707d7da593d9c0dc6de (recomputed), read 2026-10-24T17:18:34Z by me as a FULL diff against the Council-reviewed base hubspot_conn_rev_v1.sh in the same directory.
- Only the header, the fail label, the temp prefix, the connection id (con_63cda7b6-c51e-4a74-a965-33bb5f315141), the SELECT columns and the checks change. The REPO, env and CLI-pin guards and the dbq block are unchanged; the BYPASSRLS proof is still in the same statement that reads the row.
- It is one SELECT, read-only. It now selects provider, organization_id, account_id, external_subject, status and connector_revision, and no document blob beyond the revision.
- It refuses unless the provider is kit and the organisation is profrodai, and shape-checks the account id (acct-…), the subject ([A-Za-z0-9._:-]{1,200}) and the revision BEFORE printing anything.
- Hygiene: 0 '||', 0 non-ASCII bytes. It ends with one RESULT line.
DISPOSITION: ADEQUATE.
NOTES:
- (a) The paste LINE file kit_conn_read_v1_line.txt is NOT in ~/zeo-sitting (only the script is). Stage it; the Council checks it before it goes on the page (no '||', no double spaces, ASCII, and it runs exactly this sha).
- (b) The mail says a non-active status prints nothing of the row, but the status check (line 66) runs AFTER the identifier echoes (lines 60-65). These are identifiers, not secrets, so this is harmless; correct the claim or move the check up.
- (c) The subject pattern refuses spaces and '@'. If Kit's external_subject is a team name with spaces, it fails closed and needs a v2.

2026-10-24T17:50:17Z PASTE LINE kit_conn_read_v1_line.txt, sha256 4ccc22f0 (recomputed): one line, ASCII, 0 '||'; it copies the script to a mktemp dir, checks it, runs it with a fixed REPO, and removes the dir (guarded by a non-empty check). It runs exactly 1f17cc4e (re-hashed on disk now). NOT ADEQUATE as written: it contains ONE DOUBLE SPACE, in "echo '1f17…  s.sh' | shasum -a 256 -c -". The operator's copy collapses double spaces (install-pair-53 died silently that way on 10-23); collapsed, shasum -c either still passes or fails closed with 'hash mismatch, not run', so the result depends on the shasum parser. FIX: a hash-only compare, e.g. if [ "$(shasum -a 256 s.sh | cut -c1-64)" = 1f17cc4e4bcd7617ad1772d2de3ba83686e0548e2c83a707d7da593d9c0dc6de ]; then … The rest of the line holds.

2026-10-24T18:08:39Z PASTE LINE v2 kit_conn_read_v2_line.txt sha256 6f4d0f9a (recomputed): a hash-only compare [ "$(shasum -a 256 "$d/s.sh" | cut -c1-64)" = 1f17cc4e… ]; 0 double spaces, 0 "||", ASCII, one line. It runs exactly 1f17cc4e (re-hashed now) with REPO=~/zeo-sitting/repo-a5cfe927, which exists, is linked to PROJECT_REF tkidehqv… and has CLI 2.116.0, all of which the script itself also checks. ADEQUATE: it may go on the operator's page ALONE.
