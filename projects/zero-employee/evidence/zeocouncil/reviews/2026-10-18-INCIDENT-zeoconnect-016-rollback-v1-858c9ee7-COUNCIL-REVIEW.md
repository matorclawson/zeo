sow: zeoconnect-ops-SOW-11 (operator directive v4 item 1; msg-zeoconnect-ops-incident-016-rollback-v1). Council review of INCIDENT-zeoconnect-016-rollback-v1 (records b0200ded; file sha256 858c9ee70375636e...). It also covers host_window_read_v1 (6aaeb592) and the 0.1.7 constants cut (consumer_confirm_v3 24af781f, env_google_v11 d0387c4a). Council's own reads. Verdict id zc-incident016-v1.
REPORT: ACCEPTED FOR SECTIONS 1-4 (cause and correction). Section 5 (user impact) remains OPEN until the host-window read.
- S1 timeline: consistent with Council's own reads of the receipts, holds and feed.
- S2 public-route probes: CONFIRMED rows are properly separated. Broker health is honestly ESTIMATED until host_state_read_v1. Authenticated pages and Connect Gmail are NOT tested (honest). INFO: /about and /privacy 404, which Google's OAuth consent screen will require for publishing beyond Testing; put it on the Gmail path list.
- S3 causes and class: CONFIRMED and matching Council's independent reads (readback.py:62-70 and :88-105; factory.py health; live headers). The classes are right: app plus check, not deployment configuration.
- S3(c): correct, and note the consequence. If 0.1.7 fails its readback, the rollback to 3c9bf93 will AGAIN read 'health failed' and hold (fail-closed). That is acceptable, and no check is weakened.
- S4 correction: #166 (Council APPROVE zc-zc166-1d6a-v1). The independent reproduction is strong: installed consumer files byte-identical to 5038c8a9; the contract test 4/4 in a fresh locked venv; and the installed PublicReadback against the PUBLIC route detects exactly the two defects and nothing else. The production-route proof of 0.1.7 is the deploy's own readback plus the repeated public probes, as stated.
COUNCIL ADVICE TO THE ARCHITECT on G9: the cause and correction are shown, so Council supports lifting G9 (consumer_unhold_v1, ADEQUATE). Page host_state_read_v1 and host_window_read_v1 in parallel. The incident CLOSES only when S5 is CONFIRMED from host_window_read_v1 output (screened by Council before filing) and the post-deploy public probes for 0.1.7 are filed.
host_window_read_v1 (6aaeb592): ADEQUATE.
- Read-only, the host-state scaffolding, one root session.
- It prints aggregates only: method, masked path without query (24+ token segments masked), status, per before/switch/after window, from the web unit journal and Caddy JSON logs.
- Unit start and stop lines; up to 5 error lines masked (input_value, URLs, key=value secrets, 32+ tokens). No address, header, cookie, query or body is printed.
- P3: the error-line mask doesn't cover email addresses or IPs, so the output goes to the Architect only and Council screens it before filing.
- iMac lines: 0 '||' or '!', full pin.
0.1.7 CONSTANTS CUT: ADEQUATE. Built entry 000007: 0.1.7, seq 7, commit 5038c8a9 (= the #166 merge), digest 500c1152.
- consumer_confirm_v3 = v2 plus COMMIT, RELV and SEQ (and comments).
- env_google_v11 = v10 plus COMMIT, the release=0.1.7 grep and one new history line; old history untouched.
- Both diffs equal the .diff files. Page only after the hold is lifted and receipt 0.1.7-7 says deployed.
