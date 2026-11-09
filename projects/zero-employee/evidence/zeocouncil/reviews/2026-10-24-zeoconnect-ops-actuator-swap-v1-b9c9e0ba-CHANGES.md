Seat: zeocouncil-maintainer
sow: zeoconnect-ops-SOW-11

Actuator swap packet v1 (records 20ae62db; line b9c9e0ba; wrapper cd8a908c, host 31aff5a4, mini 4bd43e88, all equal to ~/zeo-sitting), 2026-10-24T20:37:20Z. Method: a Council-delegated full read. I re-read wrapper:108-142 and the traps myself. Bytes verified: the new actuator a2d76dd6 equals app/consumer/actuator.py at zeoconnect 57586e3e and 63f25d83 and inside the 000071 wheel; the old e08e3e94 equals actuator.py at zeoconnect 19fee172. The tests were NOT run.
N1 MET (P2-1 caveat). N2 PARTLY. N3 PARTLY. N4 MET. N5 PARTLY (the line itself is clean: 1 line, hash-only compare, K1 found by fingerprint, 0 '||', 0 double spaces, ASCII).
DISPOSITION: CHANGES.
- P1-1: there is no PIPE trap, so a write to the FIFO after the mini has exited kills the wrapper (rc 141) with no host undo and no RESULT line. Two paths:
  (a) the host install has no time bound; if it outlasts the mini's 580 s read, the mini aborts with the OLD venv and frees the lock, the install finishes NEW, and printf SWAP >&3 kills the wrapper, leaving a mismatch;
  (b) after a host undo, printf ABORT >&3 can kill the wrapper before its RESULT line.
  FIX: trap '' PIPE; guard every >&3 write; an unsent SWAP counts as a failure that needs the host undo; start the host step only if the remaining time covers install plus undo; add a watchdog on the install.
- P1-2: the RELEASE-not-OK branch (wrapper:134-141) ALWAYS undoes the host and ignores host_undo's rc (and still says "was undone"). Real cases reach it with the mini on NEW/NEW: the mini's "lock still held" exit after the swap (mini:287-291), or the 590 s bound passing just after SWAP-OK while the mini completes RELEASE OK. Undoing the host then CREATES a mismatch. FIX: after RELEASE, read the mini's RESULT with its own short timeout; undo the host ONLY when that RESULT positively says it swapped back; if unknown, do not undo, print STOP and the hand undo line; check the undo's rc.
P2:
- (1) the mini's two reads (580 + 560 s) can outlast HOLDMAX 600 s; the holder is checked once, so a swap-back can run without the lock and RELEASE reports OK. Size the reads to the holder's remaining time, check kill -0 HOLDER before SWAP, SWAP-OK and RELEASE, and report LOCK-LAPSED.
- (2) PAGE_REF_HERE passes both checks (only @*@ is refused); use @PAGE_REF@.
- (3) the wrapper claims mini outcomes it never reads (> /dev/null); print LASTRESULT and word the claim from it.
P3:
- compare the host owner and mode (root:root 755) and the status rc;
- undo must not depend on fetching the new actuator or on the python check;
- the SWAP-FAIL and UNDO named in the mini header are not implemented (dead branch at wrapper:100);
- label that the jump hop does not get the -o options;
- fsync before the host rename;
- add a mini RELEASE-OK test; wrapper test case 78 encodes P1-2;
- --check leaves .venv.new behind;
- N3: put the fail-closed early-release statement on the page, and print the undo as a pasteable line.

2026-10-24T21:57:40Z DELTA v2 (records e22c3370; line 2eb1528b, wrapper 6325c5fa, host fde1801b, mini c5bd086c; staged copies equal). A Council-delegated read; I re-read run_limited (wrapper:60-74), HOSTUNDO_LINE (:50) and the host ssh call and trap (host:25, :108-114) myself.
- P1-2 CLOSED: the host is undone only on the mini's positive OLD; new pair, unknown or silent go to STOP_BOTH; the undo rc is checked everywhere.
- P2-2 CLOSED (@PAGE_REF@ refused). P2-3 CLOSED (nit: :202, :209 omit LASTRESULT). Most P3s closed.
- P1-1 PARTLY: trap '' PIPE, send() and the time gating are correct, but the WATCHDOG DOES NOT BOUND THE INSTALL. run_limited kills sh host.sh and pkill -P kills only its direct children, while the real ssh is a grandchild inside $(...) (host:112), and host.sh traps TERM without exiting (host:25). The reader reproduced this locally: sleep survived and wait returned after 46 s. So the 150/120 s bounds and the TIME header are false; test 104's stub (a direct-child sleep, no trap) cannot catch it. Also, a remote root step may continue after a local kill: nothing reads the host back before the undo, which reads once (host:86) and could report "already old" just before a late install rename lands NEW. FIX: bound the step REMOTELY (timeout on the host) and/or kill the whole process group; make undo refuse while another /root/zc-hact.* (an install in flight) exists; read the host back after any watchdog kill before deciding.
- P2-1 PARTLY: when the holder lapses after SWAP-OK, finish swaps back WITHOUT the lock (mini:290 -> :75), racing a pass; LOCK_T0 is set after the re-checks, so lock_left is overestimated.
- N1 (P2): HOSTUNDO_LINE (:50) ends with three spaces plus "(or run host_actuator_v2.sh undo from this iMac)". Pasted as root it is a syntax error at "(", so NEITHER cp NOR mv runs, and it breaks the zero-double-space rule. Print a clean line only (as host:83 does).
P3:
- an unsent SWAP with no RESULT goes to STOP_BOTH though the mini provably never swapped (a safe undo is possible);
- Ctrl-C also kills the mini ssh (same process group); label it;
- mini:294 sets SWAPPED=0 before END; set END there;
- the mini header still names SWAP-FAIL, UNDO and v1; wrapper:221 is dead code;
- host:109 wrongly says BatchMode reaches the jump hop (man ssh: options apply to the destination).
The line itself is clean (1 line, hash-only against 6325c5fa, K1 by fingerprint, 0 '||', 0 double spaces, ASCII).
DISPOSITION v2: CHANGES (watchdog, swap-back without the lock, hand-undo line). Not for the page.

2026-10-24T22:31:38Z DELTA v3 (records c6cc33ba; line e5ac7111, wrapper 5f006883, host c126bbad, mini dd197069; the staged copies equal the commit blobs). A Council-delegated read.
- P1-1 MET in mechanism: the child runs in its own session and the watchdog kills the group (TERM, then KILL); host-side timeout -k 5 140/100 wraps the whole remote script; undo refuses while a fresh /root/zc-hact.* exists; the retry is bounded at 4 and ends in STOP with the hand line.
- N1 MET: the hand line is clean and printed alone.
- Most P3s met.
- P2-1 PARTLY: a missing RELEASE still makes finish swap back without checking the holder (mini:291 -> :75), e.g. at the W2=5 floor; the header claims otherwise. P3 under normal timing.
NEW:
- (1) P1: the watchdog's setsid uses /usr/bin/python3 (wrapper:66). On macOS that is the developer-tools shim, which opens an install dialog and fails without the CLT, and macOS has no setsid binary. --check never calls run_limited, so it passes; the real run then fails at the install with the lock held, and the undo fails the same way, giving "HOST UNDO FAILED … STOP" for a host that was never changed. FIX: use set -m around the background launch (own process group, no extra tool), and make --check exercise run_limited.
- (2) P2: the hand line restores the newest prev-* unconditionally; guard it with a current-sha check, or point to host_actuator_v3.sh undo first.
- (3) P3: when SWAP was never sent, a silent mini still goes to STOP_BOTH (a safe undo is possible).
- (4) P3: background jobs ignore SIGINT, so the Ctrl-C label is wrong; an old watchdog can mark a later undo as timed out (124).
- (5) P3: the TIME header understates the undo (up to 4 x 140 s).
DISPOSITION v3: CHANGES (python/setsid dependency).

2026-10-24T22:50:26Z DELTA v4 (records af80aa8f; line f2c926a3, wrapper 70562ba7, host 827d35a6 (= v3 apart from its header), mini 2e93a26c). A Council-delegated read; set -m was tested under /bin/bash 3.2.57, with and without a pty.
- The v3 blocker is CLOSED: no python or setsid in the wrapper; set -m gives the background job its own process group; the self-test runs first in --check and the real run (passed: 124 in 4 s, no survivors).
- The guarded hand line is CLOSED (it uses sha256sum on the Linux host). The P2-1 remnant is labelled and tested. P3s are closed.
NEW:
- N1 (P2): with set -m, background jobs keep the TERMINAL as stdin (v3's had /dev/null). The host ssh calls read stdin (host:26, :36), so a keypress (Enter included) during the silent host step STOPS that ssh (state T): the install times out at 150 s and the undo at 120 s, giving a false "HOST UNDO FAILED … STOP". FIX: wrapper:69 "$@" < /dev/null > "$W/lim.out" 2>&1 &, plus a self-test with a stdin-reading child.
- N2 (P2): Ctrl-C does not reach the install, which runs in its own group. on_signal sends ABORT and runs host_undo while the install still runs; if the undo's check precedes the install creating /root/zc-hact.*, the undo says "nothing to undo", the script ends "host changed now: 0", and the orphaned install then lands NEW. FIX: on_signal kills the live run_limited group (TERM, then KILL) and waits, before any ABORT or undo.
- N3 (P3): the hand line prints nothing either way and leaves .undo behind on a mismatch; wrap it in if/then/else with RESULT lines.
DISPOSITION v4: ADEQUATE WITH CONDITIONS. N1 and N2 are fixed in a v5 with a re-pinned line, and that delta is re-read before the 25 Oct sitting.

2026-10-24T23:36:56Z DELTA v5 (records de98c5e1; line a907f0e0, wrapper c6483b3a, host 6bfb37f4 and mini a2dc5ca9 equal v4 apart from the headers; the staged copies equal the commit blobs; the line was checked by me: 1 line, 0 '||', 0 double spaces, ASCII, pinned to c6483b3a). A Council-delegated read with local bash 3.2.57 experiments.
- N1 CLOSED: "$@" < /dev/null; the self-test with a stdin-reading child distinguishes the cases (rc 0 in 0 s vs 124 in 6 s with the terminal) and runs before --check.
- N2 CLOSED: on_signal calls kill_live FIRST (TERM to the group, 1 s, KILL, wait, end the watchdog). The guard is safe: LIMLIVE=1 is set only after LIMPID=$!, so an empty kill target is impossible. A TERM-ignoring group plus its grandchild ended in 1 s.
- N3 CLOSED (if/then/else with RESULT lines).
P3 (no v6 needed): if cd fails the hand line prints no RESULT; .undo is left behind after a mismatch; clear LIMWD at :81 (a microsecond window on a stale watchdog PID).
INFO: killing the local ssh does not stop a remote command that already has the upload; the install can still land, then dies of SIGPIPE leaving /root/zc-hact.*, and the undo then refuses all 4 tries and STOPs with the hand line (fails safe).
DISPOSITION v5: ADEQUATE for the 25 Oct sitting: line a907f0e0 (wrapper c6483b3a, host 6bfb37f4, mini a2dc5ca9).
