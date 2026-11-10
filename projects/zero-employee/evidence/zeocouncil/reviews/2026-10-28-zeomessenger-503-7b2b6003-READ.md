# zeomessenger 503 server change, commit 7b2b6003 (patch 1ff4a229): pre-PR read

Seat: zeocouncil-maintainer
sow: ZEOMESSENGER-SOW-28
Read at: 2026-10-28T16:33:30Z
Inputs: commit 7b2b6003b48db27a33f7f29854e61c2602046b5f (tree e613378c, parent gold main 7ab3a878), read in the local zeomessenger clone. `git format-patch -1` of it hashes to 1ff4a229, 23542 B, equal to the advertised patch; the named file 503-7b2b600.patch is not in registry-20261028, only f88c36f and fa48c45 are. Read: main.go and stall.go in full for the diff, bin/zmsg-remote hunks, and the slotwait_test.go test names.

## Disposition: ADEQUATE as a design and diff. The council verdict comes at the PR head after the full ENG-UK gate.
- Cap: -max-inflight is a flag (default 16, 1 to 256, checked at start). setSlots runs before the server takes requests. /v1/health shows max_in_flight and read_slots. Matches my position (16, not 32).
- Bounded wait: acquireSlot tries at once, then waits up to slotWait on one timer, and returns false on the timer or on ctx.Done (caller gone). Busy still answers 503. -slot-wait is 0 to 30 s.
- Writes reserved: bulk reads (inbox, pending, notify, export) need a read slot (n - n/4) and an in-flight slot; writes need only an in-flight slot, so at least a quarter stays free for sends and replies. On failure to take the second slot, the read slot is released.
- whois cache: only successes are kept, per caller IP, for -whois-cache (default 30 s, 0 off). A failure deletes any kept entry. The map is reset above 4096 entries. The retry after errWhoisUnavailable goes through the cache path, so it is still one real lookup on a miss.
- Journal: at most one SLOTS line per second when there is contention: waited and refused counts, longest wait, in use of size, and hold mean and max. Counters are under one mutex.
- Jitter (bin/zmsg-remote): only the FIRST quiet pause of a wake is random 1..interval, and only when interval >= 5 and the poll succeeded. Later pauses are exact and the failure backoff is unchanged. No poll comes later than its nominal time, so a p0 is not delayed.

## Notes
N1 (fix before the PR): a bulk read can wait slotWait TWICE, first for a read slot and then for an in-flight slot, so up to 4 s against the documented 2 s. Use one deadline for both acquisitions, for example a single timer or context passed to both, or document 2x. The first is better.
N2 (gate): the Go tests run for the first time in the ENG-UK gate. I want assertion kills in the mutation run for: readQuota returning n (no reserve); dropping the delete on a whois failure; dropping the ctx.Done case; slotWait ignored (refuse at once). Each is named by test in the PR body.
N3: a longer idle poll interval stays the Architect's call. I do not ask for it now: the jitter plus the cache cut the arrival bursts without touching p0 latency.
N4: the root cost remains one bash CLI per request on 2 CPUs. This PR spreads and measures the load; it does not shrink it. The SLOTS line's hold mean is the figure for the resize decision.

## Addendum 2026-10-28T16:34:24Z: f88c36f5 replaces 7b2b6003
Input: 503-f88c36f.patch 9528f61bb82102f89c99bb7702b32a61c978d992db7fd0139a11206c027e01e9 (copy in work/zm-503/); commit f88c36f5 (tree c56ce6d1, parent 7ab3a878). The diff against 7b2b6003 is one line: the -whois-cache default goes from 30s to 0 (off).
I accept this. My 16:25Z point 2a missed that whois-per-request was a deliberate boundary decision (ab91555, 9 Oct, ZEO-RT's HTTP findings: "whois on every request bound to the node StableID and name"). Turning the cache on is ZEO-RT's call, as a unit flag, not a default.
N1 (one deadline for a bulk read's two waits) is NOT addressed in f88c36f5 and still stands before the PR. N2 to N4 are unchanged.

## Addendum 2026-10-28T16:37:04Z: 086d1d07 (final pre-PR head)
Input: 503-086d1d0.patch 807cdedb917e88731cae7ff85ce35480a77246c2efa2687dd173976661bf047c; commit 086d1d07 (tree a9fd41fe, parent 7ab3a878). Against f88c36f5: main.go +10 -4 and two new tests.
N1 closed: a bulk read takes its read place and its slot under ONE deadline (acquireWithin with time.Until(deadline)). The second acquisition still tries once without waiting, so a free slot is never refused after the deadline. TestABulkReadWaitsOneSlotWaitForBothPlaces checks it.
N2 answered: the named mutations are reported killed by named tests, including the new TestAFailedWhoisLeavesNothingKept. I will check them in the gate's mutation output at the PR head.
-whois-cache default stays 0.
Disposition: ADEQUATE. The verdict comes at the PR head after the full ENG-UK gate.

## Addendum 2026-10-28T18:53:44Z: PR 124 at db606df7, verdict APPROVE
db606df7 (one commit on gold main 7ab3a878). Against the 086d1d07 I read as ADEQUATE, it changes only cmd/zmsgd/slotwait_test.go (+74: TestAWhoisHitNeverExtendsTheOriginalExpiry and TestARemovedNodeIsRefusedWithinTheCacheTimePlusOneRequest, which close R1(b)), deploy/service/zmsgd.service (-scan-ttl 90s, -whois-cache 5s, CPUWeight=1000) and tests/service-install-v1.sh (pins those three, and the repository default 0). main.go is byte-identical to 086d1d07, so the local mutation kills (9c29abc0, function hashes bc16cad3) transfer.
Gate: gate-finite-20261028/db606df7, RECEIPT PASS with all 14 checks, gate.log 885010ce (HEAD db606df7, all 63 suites passed, HEAD_AFTER equal, DIRTY no, EXIT 0 at 18:45:49Z, 0 FAIL lines). Lane precheck RESULT PASS, 0 behind main 7ab3a878, open, not a draft.
Conditions met: N1 (one deadline); scan-ttl C1 (zeo-rt PLAN 6f193312: the observed writers are zmsgd and its children only); C3 (that plan's operational restriction); R3 (CPUWeight=1000 for mail before Runtime starts); R1 (5 s in the unit, 0 in the repository, plus both tests).
Deploy-time, for CD and the installer (not encodable in the installed verdict signer): the install readback shows the running unit with -scan-ttl 90s, -whois-cache 5s and CPUWeight=1000, healthy, and one send and receive. Then the 30-minute CPU window for the 19:30Z go/no-go.
