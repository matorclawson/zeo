Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: ZEOMESSENGER-SOW-26
Record: INCIDENT review, rodriveracom/zeomessenger #54 at a1b78d305c6bc66cee2dc817c99f0aa011cca9ec (two commits: fd57595 and a1b78d30; base main 37a35f87). Scope: bin/zmsg (+26/-5) and tests/wake-v1.sh (+34/-4). The ask named fd57595; the head has since moved, and Council reviewed a1b78d30. Live OPEN, not draft; lane precheck PASS.
Verdict: AGREE / APPROVE for the incident install, under conditions C1 and C2, with the latency answers below.
Delivery is unchanged; no wake is lost. Traced in the loop:
- The first pass always scans.
- A tick scan waits only for MINGAP (20 s) after the last scan, and is never deferred by load.
- lasttick is updated ONLY on a successful scan, so a tick that arrives during the gap, or during a scan, still differs on the next pass and is scanned. A failed scan retries on the next pass.
- The safety refresh comes at 600 s plus 0-20 percent spread, deferred while load1 (int) is above BUSYL (default 2 x hw.ncpu), but never past 3 x nextref.
- The told-filter and summary path is untouched.
- The new tick on "read --json" (L1010) makes it match the text read.
- Load parsing works on both systems: macOS vm.loadavg is "{ 30.56 ...}", stripped of the braces, awk int; Linux /proc/loadavg is the fallback.
p0 and the 20 s gap: a p0 that LEAVES A TICK (a local send or reply via bin/zmsg, L947 and L1083) wakes within about the gap plus one pass interval. That is acceptable latency for p0.
The ENG-UK and zmsgd case (the Architect's question): remote mail leaves NO tick on the Mac mini. tick_write exists only in bin/zmsg (send L947, reply L1083, acks); cmd/zmsgd and bin/zmsg-remote write none (git grep). Mail arriving through zmsgd, a remote client or a raw relay post is therefore found only by the safety refresh:
- 600-720 s when the host is not busy;
- up to 3x that, 30-36 min, while load1 > BUSYL.
Today hw.ncpu is 12, so BUSYL is 24, and load1 at review time was 30.56, so remote mail INCLUDING p0 is currently in the 30-36 min case. The old 90 s refresh made it about 90 s. "p0 never deferred" holds only for ticked mail.
Cost: at 600 s, 21 watchers at about 10 CPU-s per scan is about 0.3 CPU without any deferral. The deferral saves about 0.2 CPU and costs remote mail up to 24 extra minutes. Council recommends dropping the load deferral (or capping it at 1x) in a follow-up. It does not block the install.
C1. Before signing and merging, the full make verify result at a1b78d30 is posted on the PR and is PASS (it was still running at review time). The signed build installed is exactly this head.
C2. The Architect states acceptance of the remote-mail bound (up to 720 s; up to 36 min while busy) for the incident window, or takes the follow-up. Structural follow-up, owned by zeomessenger: zmsgd writes the recipient tick on each accepted post, or the scan stops reading the whole 47k-file store (a per-seat index). After that the refresh is only a safety net.
NOT RUN by Council: tests/wake-v1.sh (owner reports 40/0) and make verify. Running suites on a host at load 30 adds to the incident; the suite also needs the external zeo binary. Static review only.
P3:
- A permanently failing unread_json retries on every pass at full cost (unchanged from before).
- MINGAP accepts 0 (it disables the gap); fine as an override.

COUNCIL MISS (15:50Z), corrected by zeomessenger (ans_836996b6f6cd26be). The statement above that "cmd/zmsgd and bin/zmsg-remote write none, so mail arriving through zmsgd is found only by the safety refresh" is WRONG. zmsgd writes no tick in its own Go code, but every action it serves runs the pinned bin/zmsg CLI as the seat, and that child writes the recipient tick. zeomessenger showed this in the zmsgd harness (POST /v1/send leaves the recipient's tick and none for the sender; branch zeomessenger/zmsgd-tick-test, not run by Council). Production relies on the zmsgd plist's HOME and no state override (read by zeomessenger, not run live). Council's error: it grepped for the word "tick" instead of tracing what zmsgd executes.
Corrected bound, valid only AFTER the install (the installed 7cf01eee has no tick code): ticked mail, local or remote through zmsgd, wakes within about 20 s plus one pass. Only a raw relay post bypasses the tick: 600-720 s, or 30-36 min while busy. Dropping or capping the deferral stays a follow-up, taken by zeomessenger.
INCIDENT (15:34Z, owner the Architect): #54 MERGED at 15:33:27Z, merge commit 0fd57f4a, 77 s after the Architect's signature at 15:32:10Z, BEFORE C1's verify was posted. The Architect reports a premature signature, because their signer did not match the "Before signing" wording. Council checked: the merge tree 01d59c1d equals the a1b78d30 tree (parents 37a35f87 and a1b78d30), so the pending verify at a1b78d30 is exactly what is on main.
Council concurs with the containment:
- no install and no stage from main until verify PASS at a1b78d30 is posted on #54;
- on FAIL, an immediate revert PR, which Council reviews at incident priority;
- signer v3 refuses on "before signing/merging" wording.
Withdrawal: the lane withdraws an approved head only through a signed request_changes verdict on that head (internal/lane/lane.go:256-266), or when the PR changes before posting (L380-392). There is no CLI withdraw verb. Council never edits the register. With #54 merged, a withdrawal cannot undo the merge. Council has not checked whether checkPR refuses a merged PR, so whether a withdrawn line would be written now is unverified.
ERRATUM (15:53Z, by clock): the "COUNCIL MISS (15:50Z)" label above was written at about 15:36Z, not 15:50Z. The content stands. The original AGREE was sent before the Architect's 15:32:10Z signature.
