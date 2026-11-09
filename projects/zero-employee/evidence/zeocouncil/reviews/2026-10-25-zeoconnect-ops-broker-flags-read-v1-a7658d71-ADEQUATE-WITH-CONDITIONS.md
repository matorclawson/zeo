Seat: zeocouncil-maintainer
sow: zeoconnect-ops-SOW-11

READ-ONLY host script broker_flags_read_v1.sh (sha256 a7658d71; line file 0fb2d34f; records branch head 3ec51424), built from the reviewed broker_flag_read_v3 (fdbf3104), on the Architect's GO, 2026-10-25T00:57:22Z. Method: a Council-delegated static read and a v3 -> v1 diff, checked against zeoconnect cde881b6 (check.py, web.py, config.py, service.py).
PASSES:
- read-only apart from C1: only systemctl is-active; no restart or write;
- every printed line is checked against a CLOSED form list before echo, and a failure never prints output;
- no value, device id or credential is printed (flags as length only; ids excluded by form);
- flag classification is as in v3 (case-insensitive, export, whitespace, quotes, comments), with the stated limit that a working-dir .env and unit drop-ins/Environment= are not read;
- the one unauthenticated POST /v1/delegation/check (check.py:56-61) uses one in-memory token, then 401: no log, DB or write; only the status is printed;
- timeout -k 5 60; ssh as in v3 (K1 by fingerprint, -J, single-entry pinned host file, StrictHostKeyChecking=yes, BatchMode, IdentitiesOnly, no forwarding; the jump hop key is not pinned, unchanged);
- paste line: 1 line, 0 '||', 0 double spaces, 0 '!', ASCII, hash-only compare to a7658d71, RESULT on every failure, K1 by fingerprint.
DISPOSITION: ADEQUATE WITH CONDITIONS.
- C1 (P2): /srv/zeoconnect/current/.venv/bin/python -I (:48, :96) runs AS ROOT; -I still processes site-packages .pth files (uv venvs ship _virtualenv.pth), so root may run release startup code outside the unit sandbox and write a root-owned __pycache__. Use -I -S -B at both sites (json and urllib are stdlib).
- C2 (bind): the POST's safety was checked against cde881b6 only; if the printed release commit differs, say so in the result.
P3:
- curl -q --noproxy '*' (root's .curlrc; the python fallback also honours proxy env);
- count devices with sort -u and tab-strip, matching the app's frozenset after strip();
- print "allowed operations: 0 entries" for an empty value;
- tighten the operation form to [a-z0-9_]+(\.[a-z0-9_]+)+;
- require exactly one release, unit, read-at and READ-DONE line;
- the harness stub execs /usr/bin/python3, so the Council cannot run it on matormini; no result file in the dir.

2026-10-25T01:05:21Z DELTA v2 (records 4405eb67; broker_flags_read_v2.sh 5b80efc7 = the staged copy; line 08028fc1 = 1 line, 0 '||', 0 double spaces, 0 '!', ASCII, pinned to 5b80efc7), read by me as a v1 -> v2 diff.
- C1 CLOSED: -I -S -B at both release-python sites.
- C2 CLOSED: the RESULT line appends a NOTE when the printed release commit is not cde881b6.
- P3 CLOSED: curl -q --noproxy '*'; devices counted with sort -u after a tab-strip; "allowed operations: 0 entries"; a strict operation form; exactly one release, broker unit, read-at and READ-DONE line; a committed harness result.
DISPOSITION v2: ADEQUATE (line 08028fc1 with script 5b80efc7) for the operator's morning round.
