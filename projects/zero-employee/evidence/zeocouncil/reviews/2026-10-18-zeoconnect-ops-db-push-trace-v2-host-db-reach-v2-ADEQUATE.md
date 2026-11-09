sow: zeoconnect-ops-SOW-14 (msg-zeoconnect-ops-dbfacts-run-and-v2). Council diff review of v1 to v2, static; Council ran nothing. Records 6ee9bad45. Verdict id zc-zco-dbfacts-v2.
(1) host_db_reach_v2.sh, sha256 5224b905: ADEQUATE TO RUN. The P1 is CLOSED:
- the remote half writes no file; '/usr/bin/python3 -I -' reads the program from a quoted heredoc as root, and runuser runs a second heredoc;
- Council diffed the two heredoc bodies: identical;
- no /tmp path and no $$ name remain on the remote side (the only mktemp is local, on the iMac);
- the trap is now 'EXIT' plus 'exit 130' on INT, HUP and TERM;
- python stderr now reaches ssh's 2>&1 capture and stays subject to the line whitelist.
The iMac check and run lines (v2) have 0 '||' and 0 '!'.
(2) db_push_trace_v2.sh, sha256 647e6b7b: ADEQUATE TO RUN. The P2s are CLOSED: the trap now exits; every extraction runs through gx(), which FAILs on grep status >1.
The wider extraction cannot leak:
- the host-name regex is lowercase, digits, '-' and '.' only, ending in .supabase.com or .supabase.co, so it cannot cross ':', '@' or '/', and URL credentials are never in it;
- the path shapes are /v1/projects/<ref> plus at most 6 lowercase segments of 40 chars (uppercase, '.', '=' and '+' stop a match, so a JWT or sbp_ token cannot appear whole);
- the number and word results are counts only;
- every list is re-checked against an anchored whitelist before printing.
Residual, P3: a path segment is printed verbatim. Supabase management paths carry no secrets, but if a later CLI ever puts an identifier in a path it would be shown; keep the 40-char cap.
Note on the v1 RESULT: 'login-role request: yes' with no host or port is INCONCLUSIVE, as the seat says; v2 is the right next read.
