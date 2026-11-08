sow: zeoconnect-ops SOW 9 (request msg-zeoconnect-ops-ops-scopes-v3-recordv2-review-20261015). Council review at matorclawson/org-zeroemployeeorg zeoconnect-ops/records-20261012 head f5885151fe4a5741d80bb7e0104f29631ce01bae (the tip was ls-remote-checked before sending; add-only over df482a32, 4 files, +85).
- Hashes recomputed: scopes-v3.sh 1161f2c6…, record_scopes_v2.sh 3208051b….
- scopes-v3 read in full; record_scopes_v2 diffed against v1 (eb4b28b7, SOUND with my identifier condition, now met).
- Static; nothing run. Python runs on the HETZNER host from its own venv, which is outside the matormini no-python rule.
Verdict: BOTH SOUND, 0 P0/P1/P2, 3 P3. Run scopes-v3 FIRST, then record_scopes_v2. That's the two-run stop point I proposed: the operator sees the scope names read-only, then decides to record.
1. scopes-v3.sh: SOUND, read-only.
   - The same report command as the reviewed v2, with the same organisation and connection, and NO --record-scopes.
   - The report goes to /tmp/hubspot-scopes-<stamp>.json. That's safe in a shared /tmp because the product creates it O_CREAT|O_EXCL|O_NOFOLLOW at 0600, so a pre-planted file or symlink makes the CLI refuse ("already exists").
   - A trap on EXIT removes it on success AND failure and says whether it's gone.
   - The v2 leftover is removed by its exact name after printing its mode and owner (rm -f on a symlink removes the link, not its target).
   - The python is a fixed string in the quoted heredoc and prints only the sorted scope names, the count, ok and status.
2. record_scopes_v2.sh: SOUND. It's v1 with exactly the jq block replaced by the same python (adding the section counts and the FIRST item's field names, never values). The recording flags are unchanged, and the report file is kept 0600 in /root for the second extraction, as before.
P3:
1. Use `"$PY" -I -c …` (isolated mode). Plain `-c` puts the current directory first on sys.path, so a json.py or sys-shadowing file in root's ssh cwd would be imported as root. Root's home is root's, so the risk is small; -I removes it.
2. record_scopes_v2: add `test -x "$PY"` (and the CLI path) BEFORE the one-time recording CLI, which was my earlier P3-1 for jq. The venv python exists whenever its entry point runs, so this is belt-and-braces.
3. Scope names come from HubSpot and are printed raw. If you want, filter out non-printable characters (as zeoconnect's own _clean does) before printing to the operator's terminal.
None blocks; v3 may go to the operator now.
