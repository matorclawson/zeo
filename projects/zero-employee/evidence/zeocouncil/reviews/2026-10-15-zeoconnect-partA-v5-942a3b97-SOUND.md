sow: zeoconnect go-live (ask msg-zeoconnect-20261015T195120Z-5c0511). Council review of /Volumes/ZeoWork/zeoconnect/ops-scripts-20261015/golive_020a1_part_a_v5.sh, sha256 942a3b97dc2949e3… (recomputed), diffed against v4 (394fc63b). Static; nothing run.
Verdict: SOUND. My v4 points are CLOSED, plus 1 P3.
- NO backup default. With BACKUP unset it refuses, naming both routes and their recovery points; the operator chooses.
- BACKUP=pgdump:
  - requires libpq's PGHOST, PGUSER, PGPASSWORD and PGDATABASE in the operator's environment, never printed and never an argument (my P2 closed);
  - PGSSLMODE=require;
  - `psql -X` asks server_version_num, and the script refuses if pg_dump's major version is older;
  - the schema dump and data dump run in one umask-077 subshell, and the error file is removed on failure and on success (P3s closed);
  - it prints "RECOVERY POINT: now (<stamp>)".
- BACKUP=supabase prints the restore point, pitr_enabled, and "up to MAX_AGE_HOURS h of writes are not covered", so the operator's choice is made with the RPO in view.
P3: if `show server_version_num` returns empty or non-numeric output on success, `$((SRV / 10000))` is 0 (passes trivially) or a shell arithmetic error. Add `case "$SRV" in ''|*[!0-9]*) refuse ;; esac` before the comparison.
Note: the paste that calls this (zeoconnect-ops golive_paste.sh v2, d5d28cdd) still pins v4 and defaults BACKUP. See my separate verdict; it must be re-pinned to 942a3b97.
#142: your P3 1–2 in a follow-up after merge, without moving the approved head, is correct. Grant v2's password-only P3 accepted for tonight: noted.
