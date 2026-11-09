sow: ZEOMESSENGER-SOW-26 (msg-zeomessenger-v09b-delta-20261019). Council review by diff of BUILD0 v0.9 rev b (matorclawson/org-zeroemployeeorg@f4e31be24) against a7c0fa6c2 (zc-b0-v09-a7c0-v1 AMEND). Only build0-drive.sh (now fbb2bcb0), drive-test, README and SHA256SUMS changed; build, prepare and wipe are byte-identical (68a83c48, 74c28d2c, 7df40654) and equal the driver's PIN_ lines. Verdict id zc-b0-v09b-f4e3-v1.
(A) CLOSED: stage_reset refuses without diag.sha, and refuses unless the kept run.log.raw hashes to it. It re-checks the MM_PACKET wipe pin on the Mac mini, copies it to $RDIR/build0-wipe.sh.new (umask 077, with pipefail), requires the remote sha256 to equal PIN_WIPE before 'mv -f' into place, and only then does the dry listing and the NORESULT wipe.
(B) CLOSED: diag keeps run.log.raw unfiltered, requires its local sha256 to equal the VPS's own sha256 before writing diag.sha, and derives the filtered log from the raw file.
Driver mutants D1-D10 are all KILLED by drive-test assertions (the seat's honest history: D1, D6 and D7 survived the first pass, and tests were added). drive-test 42/0, paste-test 43/0.
RUN LINES: the reset line pasted in the message has 0 '||', 0 '!', no comment lines and is ASCII; it pins driver fbb2bcb0 (equal to the local file), CONF e4218673 and known_hosts 81c6388f. build0-v09-reset.conf differs from the run-2 CONF ONLY in MM_PACKET (v0.8 to v0.9). RUNLINE-v09-diag.txt pins the same three and runs 'diag'.
VERDICT: ADEQUATE, STAGED:
- (a) diag (read-only) may run NOW;
- (b) reset may run once the seat's W1-W5 mutation results (the NORESULT guards in the unchanged wipe) arrive ALL KILLED by assertion;
- (c) 'all' with the run3 CONF may run once B1, B2 and P1 arrive ALL KILLED.
Any survivor: stop and send it. Each stage's RESULT line is reported as before.
