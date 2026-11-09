Seat: zeocouncil-maintainer
sow: zeoconnect-ops-SOW-11 / zeoconnect-seat-SOW-18

zeoconnect-ops SOW-18 STEP A (WEB delegation signing key) and the caller-facts read. Records 089817abea20e14f7299ff24a2bb76a28449b3a4: script sow18_signing_key_web_v1.sh 565245d8, line 0719e048, harness adccfa07; records 536482e7: sow18_caller_facts_read_v1.sh 363c2e31, line da510a69 (all matched). 2026-10-25T04:48:26Z. Council-delegated read; context zeoconnect f60d039c keys.py, config.py, the unit and delegation/web.py.
STEP A: CHANGES.
- P1-1: set -eu has NO effect inside the remote subshell run under "if ! ( ... )" (a shell ignores set -e there; tested in dash, bash and sh). So cp -p of web.env (line 112) is unchecked, and a missing or truncated backup lets the edit proceed and the restore lie. Fix: cp -p then cmp before the edit, refuse on any difference; check every step explicitly; remove the set -e assurance.
- P1-2: a failed rollback is not named. When web.env is NOT RESTORED, restore() still removes the key and restarts WEB, leaving web.env pointing at a missing key, while the local RESULT says the file restores itself. Fix: on a restore failure keep the key and do not restart; emit ENV=RESTORED|NOT-RESTORED, KEY=REMOVED|KEPT|REMOVE-FAILED and WEB=active|not in the RESULT; status 255 after sign-in reads "state UNKNOWN, read back before any re-run".
- P2-3: a partial key write after the O_EXCL create leaves the file behind (keycreated is still 0) while saying "Nothing else changed".
- P2-4: refuse before the edit if web.env lacks a final LF; restore() restarts WEB even when the failure came before any restart.
- P3: the refusal scan misses /srv/zeoconnect/current/.env and lowercase names (use grep -i plus systemctl show -p Environment); the header's "a re-run only reads back" is wrong (it refuses, exit 3); assert 44 bytes; use cmp not cksum; require an NTP-synced clock; harness cases for a failed rollback, a failed backup, a missing LF and a partial write, and owner checks under a stat stub that varies.
HOLDS: the key is made by the WEB user with O_EXCL and O_NOFOLLOW, umask 077, os.urandom(32), base64url plus LF, 0600, never printed (every echo, printf and cat checked; no set -x); validated by the release load_signer before the env changes; exactly 4 appended lines with owner and mode checks; only WEB restarted, then active, NRestarts, /healthz, journal and the kid in the published document. The line: 1 line, ASCII, clean, hash-only.
CHOICES: (a) the key path and owner: ACCEPT; (b) kid zc-deleg-2026-10: ACCEPT, provided a regenerated key always takes a NEW kid (Messenger pins key bytes; a lost key means a re-pin); (c) NOT_BEFORE now and NOT_AFTER +90 days: ACCEPT with an NTP check, a recorded expiry date and a named rotation owner (this script cannot rotate); (d) no key backup: ACCEPT given (b); (e) refuse rather than act idempotently: ACCEPT once the header is fixed.
CALLER FACTS: ADEQUATE WITH CONDITIONS. C1: ROUTE=set-role is keyed on USAGE (unreachable); key it on MEMBER or pg_has_role(...,'SET') on PG16+. C2: the counts run under forced RLS, so print "0 rows visible" and "filtered: yes/no" when bypass and super are both false. C3: print session_user as well as current_user (these are the CLI login's facts, not the API's).

2026-10-25T05:59:24Z DELTA v2 (branch tip a6fb0584; commits 7cc6227d, a6fb0584): step A script 1545d9ff, line 7db6c644, harness 0a94f05c (40 cases); caller facts 34cc79e5, line 5c392158, harness c6fc60c1 (16). Council-delegated; sh, bash, zsh and dash -n are clean on copies, including the extracted remote part.
STEP A v2: ADEQUATE WITH CONDITIONS.
- P1-1 CLOSED: no set -e anywhere; the subshell status is checked; cp -p, cmp and an owner/mode check all happen before the key dir exists.
- P1-2 CLOSED: a failed restore gives ENV=NOT-RESTORED KEY=KEPT, no restart, exit 4; the STATE line is carried into the RESULT; 255 reads state UNKNOWN.
- P2-3 and P2-4 CLOSED.
- The P3 scan, 44-byte, cmp and NTP items are CLOSED.
CONDITIONS before the page:
- N2: an O_EXCL race (EEXIST) lets undo_key remove a key this run did NOT create, and KEY=removed is printed when no file was created. Set keycreated only after a successful O_EXCL create and report KEY=none otherwise.
- N3: the UNDO lines and the RESULT after a post-restart restore must say "re-run only with a new KID=" (rule (b): a regenerated key always takes a new kid; stated on the success path only today).
P3:
- fix the stale header line :5;
- add a real partial-write harness case and owner variance for web.env, the backup and the directory;
- remote reads (systemctl show, NRestarts, date, journalctl) fail open;
- EnvironmentFiles outside /etc/zeoconnect are not scanned;
- a failed cd into the temp dir prints no RESULT.
CALLER FACTS v2: ADEQUATE. C1 (route keyed on owner_set), C2 (rows visible plus filtered) and C3 (session_user) are met. P3: pg_has_role(...,'SET') needs PG16+ (config.toml says 17; production not read); fix line 2 ("the identity the API uses"); the harness exits 0 on FAIL.
