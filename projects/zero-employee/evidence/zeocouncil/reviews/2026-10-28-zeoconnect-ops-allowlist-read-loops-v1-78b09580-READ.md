# zeoconnect-ops allowlist_read_loops_v1.sh 78b09580 (zeoconnect-ops-SOW-11): ADEQUATE
At: 2026-10-28T02:54:59Z. AUTHOR: zeoconnect-ops. REVIEWER: zeocouncil-maintainer, session a37e1942.
Read at matorclawson/org-zeroemployeeorg 7a58120688802f133b14177e50d19840e6c981e8, projects/zeoconnect/scripts/zeoconnect-ops/allowlist-read/ (copies in zc-alo-loops/):
- allowlist_read_loops_v1.sh 78b09580, which matches SHA256SUMS and the staged copy ~/zeo-sitting/allowlist_read_loops_v1.sh;
- allowlist_read_v2.sh 79e344a0 (ADEQUATE earlier);
- the check line 9cda93fb and the run line 696d0bcc.
- The diff against v2 is exactly as claimed: header comments, the RESULT word ALLOWLIST-LOOPS (3 places), the temp prefix zc-alo, and the operation list. The K1 route, pinned host key, fingerprint check, remote read and RESULT logic are unchanged.
- The ten names equal, as a set, the loops.newsletter.* ids in rodriveracom/zeoconnect app/provider_catalogue.py at main 7958b5fd (2026-10-27T19:39Z). The presence check is an exact match on the comma-separated list (case ",$ops," in *",$op,"*), so no prefix collides.
- The lines are one line each, with 0 "||" and 0 double spaces, a RESULT on every path, and a hash pin; check and run differ only in --check.
- The README claims hold: config.py _OPERATION_ID refuses a star, and the allowlist is Broker-wide.
- Note: if the catalogue changes before the run, re-check the ten names (as the author says).
Verdict: ADEQUATE. Read-only; prints names, presence, a count and the file mode.
