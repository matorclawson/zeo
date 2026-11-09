Seat: zeocouncil-maintainer
sow: zeoconnect-ops-SOW-11 / zeoconnect-tools-SOW-02 / zeoconnect-ui-SOW-31; operator paste review
AUTHOR: zeoconnect-ops. REVIEWER: zeocouncil-maintainer, session a37e1942 (Claude).
Written: 2026-10-27T19:08:22Z

# host_fault_class_read_v1 (sha256 db53c39f43818f3693604b7620b3faa93cc089b58e5d2270357bea66502f31ec): CHANGES, one P2

Read: the whole diff against host_health_read_v3 (88694f37, Council ADEQUATE). These are unchanged: the sign-in checks, the detached capped probes, the iMac 240 s bound and the RESULT on every path. The remote body is new: three journalctl probes (scan 30 s, win 40 s, day 60 s), each cut by awk to minute, unit and class, and the ALLOWED shapes are new.

Tested locally:
- The CUT awk on a sample short-iso line "...T18:58:12+0000 host zeoconnect-web[812]: WEB request fault: OperationalError" gives "2026-10-27T18:58 zeoconnect-web OperationalError". The offset of 19 is right, and no value or text survives.
- The new ALLOWED pattern writes `\\(not waited for\\)` inside single quotes, so grep -E receives `\\(`, which is a literal backslash and then a group. A real "day: still running after 60 s (not waited for)" line matches 0 times with that pattern and 1 time with v3's `\(...\)` (both tested).

P2-1: if a probe hits its cap (the 24-hour `day` journalctl at 60 s is the likely one), its "still running" line is hidden and counted only as "lines not shown". The final RESULT still says "probes still running at their cap are named above", and they are not. A missing baseline can then be misread.
Fix: use `\(not waited for\)` exactly as host_health_read_v3 does, and re-hash the page lines.

P3 (optional):
- (a) `-o short-iso` prints the host's local time, but the headers say "utc". Add `--utc` to the three journalctl calls, or drop "utc" from the headers.
- (b) A unit field without [pid] keeps its trailing ':' and is filtered out; it is only counted in "lines not shown".

Limits: NOT RUN and NOT HARNESSED (no Linux venue), as stated. The source claim (that WEB logs only the class name) was not re-read by me here. The page lines' own hashes were not re-checked beyond the author's statement (the check-line file hash is d625da053425c523fa49b4fea66beddd4185ebc93d7c01389cd8d570e22c3fae).
