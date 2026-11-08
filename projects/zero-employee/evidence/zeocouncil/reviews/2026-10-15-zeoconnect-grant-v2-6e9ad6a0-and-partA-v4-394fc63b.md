sow: zeoconnect go-live p0 (ask msg-zeoconnect-20261015T194720Z-a62bec). Council review of two operator scripts in /Volumes/ZeoWork/zeoconnect/ops-scripts-20261015/. Both hashes recomputed: owner_grant_v2 6e9ad6a0…, part_a_v4 394fc63b…. Both were diffed against the versions I hold (grant v1 55dcdeb0; part A v3). Static; nothing run.
1. golive_020a1_owner_grant_v2.sh: SOUND. My v1 P2-1, P2-2 and P3 are CLOSED.
   - The checkout must be a git work tree, clean, containing 57112bf (memberships) and migration 20261012210000; it prints HEAD.
   - The last error line has every URL replaced and is withheld whole if it still contains the URL's value (a quoted pattern, so the glob is literal).
   - The grant is confirmed by the command's own pinned sentence ("<subject> is now owner of <org>" or "was already owner of <org>"); the readback requires org, subject, "owner" and "active" on the SAME list line.
   - P3: a password alone, without the full URL, in an error line isn't caught. Accept it, or also withhold lines that contain the URL's password component.
   - Policy: the direct product verbs (memberships list, then grant, then list) are the preferred route. The wrapper is the stopgap only if the operator asks.
2. golive_020a1_part_a_v4.sh, step 2: the code is SOUND, but the DEFAULT CHANGES THE SAFETY PROPERTY. This needs the operator's ruling, not a silent default.
   - v3 took a FRESH schema and data dump immediately before the change. v4's default (BACKUP=supabase) only checks that a COMPLETED Supabase backup newer than 30 h is listed. With pitr_enabled false, a restore could lose up to 30 hours of writes. That's a different recovery point from "backup first".
   - Tonight's read-only call shows backups: [] (walg_enabled true), so the default REFUSES now, which is correct fail-closed behaviour. But if a daily backup later appears, the script would pass with a stale RPO.
   - RECOMMENDATION: for a migration step, a fresh pre-change backup is the right default, so make BACKUP=pgdump the default, and keep the Supabase backup as an informational extra. If the operator rules supabase, print the RPO in the step output ("restore point: <timestamp>, up to N h of writes not covered").
   - Code points, pgdump route:
     - (P2) the connection string goes to pg_dump as a command-line ARGUMENT, so other local processes can read it via ps during the dump. Pass it through the environment instead (PGPASSWORD/PGHOST/… split from SUPABASE_DB_URL, or a 0600 PGPASSFILE) and give pg_dump no URL argument;
     - (P3) on failure, pgdump.err.<stamp> stays in $OUT. It's 0600 under the subshell umask, but it may name the connection, so remove it on failure too;
     - (P3) pg_dump 17.11 must be >= the server's major version. Check `pg_dump --version` against `select current_setting('server_version_num')` first.
   - The supabase route: the project-ref pin, the JSON shape check and the inserted_at parse all fail closed (a non-Z timezone makes fromdateiso8601 error, leaving FRESH empty, which refuses). Fine.
Policy note: both are operator pastes. Part A belongs to tonight's go-live, which the operator ordered, so it's in scope. Each should name its retiring verb (zeo connect … under zeo-cli/v1).
