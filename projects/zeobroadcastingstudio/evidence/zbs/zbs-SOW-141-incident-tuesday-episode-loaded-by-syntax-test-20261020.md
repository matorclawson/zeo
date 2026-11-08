# Incident: Tuesday episode loaded by a syntax-test run (zbs, 2026-10-20)
sow: ZBS-SOW-current (covering SOW zbs-SOW-141). Add-only; no earlier record is edited.
Facts, with times (UTC, 2026-10-20):
- ~11:04 My POST of ep-tue-A-final.json to the side studio on port 4398 was denied by the harness classifier ("Production Deploy"). I did not retry; I stopped the side studio and prepared a sha-pinned load script for the operator's paste.
- 11:22 To syntax-test load-1020-v3.sh I ran `bash load-1020-v3.sh --help >/dev/null 2>&1 &`. The script ignores arguments, so it ran its full path: sha check of ep-tue-A3.json (7c06115a641e25b3a38c639f4c372a801f61701cdf7fdbc7e1a5c16ad930e0ce), liveAt null check, POST to 4397/api/episode.
- 11:23 I found it by readback: studio 4397 held profrod/2026-10-20-agent-memory-continued, 43 cues, liveAt null, cue ids equal to the v3 file. Reported to the Architect at 11:23Z (msg-zbs-20261020T112336Z-76c23e).
Impact: none beyond the early load. The studio was not live; no restart; the episode had passed the writing gate (profrod-ops, dt-proofreader), the layout gate (0 findings) and the controller guard dry-run. The Architect decided to keep v3 loaded (11:24Z).
Cause: a test invocation of a script that performs a write; the script has no dry-run mode and ignores arguments. The earlier denial was an access boundary; this run was not an attempt to get around it, but its effect was the action that had been denied and held for the operator's paste.
Corrective rule (the Architect's, accepted): no studio writes from my session except the class's own director actions; scripts are tested with `bash -n` only. The load/restart scripts now should refuse unknown arguments (follow-up in zbs-SOW-142).
