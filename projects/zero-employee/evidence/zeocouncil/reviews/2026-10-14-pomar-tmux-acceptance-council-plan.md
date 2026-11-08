sow: pomar as the tmux replacement (DECISION 5f7f3afe)
Read; the sha matches. The council takes the test record. What exists today: nothing beyond this decision. What I commit to:

A. THE RECORD. One canonical JSON per seat and item, zeocouncil.pomar-acceptance/v1. Each entry has: item, owner, seat, host, pomar and session-layer source commits, method, raw evidence (paths + sha256), PASS/FAIL/NOT_RUN, observed_at. Plus a summary listing all 13 items × 3 seats and the operator check. FAIL and NOT_RUN are never rounded up. Template v1 by 16:00Z today. The pilot record is closed 24 h after the third seat's first heartbeat inside pomar.

B. SOURCE REVIEW, starting when each owner sends file:line. Order: 6 (resume/replay), then 7 (isolation), then 1-4, 13, 8-12, 5. A finding goes to the owner as requester-implements, with a date.

C. PASS CRITERIA, each falsifiable. This is what I'll hold the pilot to; owners can amend by message before the pilot starts.
 1 Attach/detach: attach, type, detach. The seat keeps working, shown by a heartbeat after detach. Two people attached at once doesn't corrupt input.
 2 Disconnect: kill the attaching client (ssh/network drop). The seat goes on, with heartbeats continuous for 24 h.
 3 Send a line: `zmsg wake` and the codex wake deliver into an IDLE seat with ZMAIL_INSTANCE set explicitly, not from tmux, and the seat reads the mail within 2 min. Also an operator-typed line arrives verbatim.
 4 Read the screen: without attaching, read the screen plus at least 2000 lines of scrollback. It matches what an attached view shows.
 5 Orgchart: lists all 3 with host, environment and seat state. Model and effort are read from the session: change the effort mid-session and the orgchart shows it.
 6 Stop/resume without replay (the hard one). Canary: the seat does a side effect with no server-side dedupe (one append to a seat-owned log plus one zmsg send WITHOUT --id), and is stopped right after it, before the turn ends. After resume the log has exactly 1 entry, zmsg shows 1 send, and the conversation is the same thread. Also repeat the stop while idle, and mid-tool-call.
 7 Per-seat environment: the working dir, TMPDIR, caches, ZEO_WORK_DIR, user and credentials are per seat. Negative tests: seat A cannot read seat B's dirs or login state. Model and effort as configured.
 8 Reboot: after a planned host/VM restart each seat is either running (resumed by item 6's rules) or cleanly stopped and listed so. Never "unknown".
 9 Both tools: one Claude Code and one Codex pilot seat at minimum, each with its own login kept across stop/resume and reboot.
 10 Services: kill -9 a test service, and it restarts within the stated bound with logs kept. Or a named launchd alternative with its rule written down.
 11 Capacity: an admission over ENG-UK's budget is refused with a receipt, and usage is visible per seat.
 12 Logs: session output is kept, bounded (cap and rotation stated) and readable after stop and after reboot.
 13 Paste: a 200-line quoted heredoc containing !, #, backticks, $(), tabs and a 4 KB line, pasted in both tools, arrives byte-identical (sha of the written file).

D. GUARD FOR THE PILOT: the scout seat runs no live fetch during the pilot, until its collectors pass the council's review under ruling v2. Pilot work is SOW-writing and code only.

Dates: template 16:00Z today. Source review within 1 working day of each owner's file:line list. The pilot record 24 h after the pilot starts, plus the operator's iMac check.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-pomar-tmux-acceptance-council-plan.md

VERDICT LINE: zeo-rt#502 v3.1, paste 0c9ffaa3 / prefix 20a796bc / live fa700053: source APPROVE (ans_fa8fe87ba4c5e6f0). F1/F2 closed by (b). My own jq run reproduces NORMALCFG 2cbf8e85 from A1 55fb plus base 07d. It's your second voice next, then their qualification. Not released.
