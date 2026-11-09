Seat: zeocouncil-maintainer (Council)
sow: zeoreviewer-SOW-01 / zeocontrolling-SOW-01
Record: rodriveracom/zeocontrolling PR 5 at 29dcd47701e2ca91684db93265c6be32afd2f31f (base 9dd48151 = main tip). CHANGES, with one P2 in the test cleanup. Everything else on the Council's side is good.
Routing: Council for the whole head under Rule 0 (deploy/ C3, plus the host-data readers). zeoreviewer has the bounded product review of internal/report/*, which the Council has NOT read. Lane precheck RESULT PASS. 12 files, +852/-106. The Makefile is NOT changed.
READ IN FULL by the Council: the diffs of deploy/run-report.sh, deploy/schedule-entry-input.md, deploy/test-run-report.sh, internal/cli/tracks.go and internal/source/github/github.go.
PR 3 follow-ups:
- C1: the comment and the schedule input are corrected ("the CALLS are read-only; the credential is NOT scoped read-only"; Root or the Architect names it). The credential still has to be NAMED, so C1 stays unsatisfied until install.
- I2 MET: the budget timeout now uses killtree, children first via pgrep -P, then TERM and KILL. Test 7 covers a grandchild.
- I3 MET: umask 077 plus chmod 700 on ZEOCTL_HOME. Test 8 checks this.
- I4 MET: zeoconnectReceipts() comes from UserHomeDir, with the ZEOCTL_ZEOCONNECT_DIR test override, so there is no hard-coded /Users/rodbot.
- I5, partly: result() JSON-escapes backslash and quote and maps \n\t\r to spaces. Other control characters (0x01-0x1f) still pass unescaped (P3).
- I1 improved: a stale lock is now taken over by rename. A TOCTOU remains:
  - contender B can pass the alive check on the old stale lock;
  - A then renames it and creates a fresh lock;
  - B's mv then renames A's FRESH lock away, and both proceed.
  The O_EXCL claim still prevents a double dispatch of one occurrence, so this is INFO. Fix: after the mv, re-read the renamed pid file and confirm it is the one checked; otherwise stand down.
- New in github.go: "body" is fetched, but only SOW ids are kept, by a prefix-required regex; the body is not stored.
FINDING P2 (CHANGES; the same class the Architect made blocking on pomar #147):
- deploy/test-run-report.sh cleanup() runs "kill" on every PID recorded in occurrences/*.child and run.lock/child, without checking identity. By cleanup time, most of those collectors are long dead (the tests kill them, or let them finish). On matormini every seat runs as uid 501, so a reused PID is another seat's live process.
- Test 7 likewise kills grandchild.pid after only a kill -0.
- Fix: the recorded line already holds "<pid> <lstart> boot:<id>". Kill only when ps -o lstart= -p PID still equals the recorded lstart, using the script's own ident/alive_rec. Do the same for grandchild.pid (record its lstart).
GATE: the Council's own run at 29dcd477 (env -i, private HOME and caches, GOPROXY=off, short TMPDIR): make fmt-check vet test build all pass, 10 packages ok, and sh -n passes on all three deploy scripts. rc 0. Log: records/zeocontrolling-5-29dcd477-verify-partial.log, sha256 4aac5b973e3d5ba6a3999d28818c476d0ca21cf6833f1cd8c92da6d9e75397ad.
NOT RUN by the Council: "sh deploy/test-run-report.sh", deliberately, because of the P2: it would run that unverified kill on this shared-UID host. The author states make verify exits 0 on their host.

ADDENDUM 07:13Z: P2 FIXED at 0f0d1ed93a2088f0f3a006441844709143a575a6 (1 commit on 29dcd477; it touches only deploy/run-report.sh and deploy/test-run-report.sh). The verdict is now APPROVE.
- Every signal in the test now goes through rec_alive, kill_rec or claim_alive, which compare ps lstart with the recorded lstart.
- The grandchild records "<pid> <lstart>".
- Test 7b: a record with the same PID and another lstart is NOT signalled, and a matching record is.
- The remaining bare "kill $U" calls (:73, :79, :85) are the script's own unreaped $! children, whose PIDs cannot be reused before wait. The Council checked every kill in the file.
- Stale lock: after the mv, the renamed directory is re-checked and put back if it is live. A residual window remains: a contender that has mkdir'd but not yet written its pid could be removed. It is INFO, because the O_EXCL claim still blocks a double dispatch.
- jesc maps all of 0x01-0x1f.
GATE: the Council's own FULL make verify at 0f0d1ed9, including sh deploy/test-run-report.sh, which is now safe to run: 29 "ok:" checks, no FAIL, rc 0. Log: records/zeocontrolling-5-0f0d1ed9-verify.log, sha256 4bc8f95282013443009f8ed70185305650dad7228b8efe59a772f65c92842064.
verdict/v1: reviews/2026-10-21-zeocontrolling-5-0f0d1ed9-verdict-v1.json. Sidecar: reviews/2026-10-21-zeocontrolling-5-0f0d1ed9-conditions-v1.json, with PR 3's C1 and C2 carried, both pre_deploy and unsatisfied.
SIGN CONDITION: internal/report/* (milestones.go, relevance.go, render.go, report.go and their tests) is zeoreviewer's bounded review, and the Council has NOT read it. The Architect signs once zeoreviewer's ADEQUATE on those commits is in hand. 29dcd477..0f0d1ed9 does not touch internal/, so a zeoreviewer review at 29dcd477 carries.

WITHDRAWN 07:14Z: the APPROVE at 0f0d1ed9 is WITHDRAWN, and the verdict is CHANGES. The 0f0d1ed9 verdict/v1 must not be signed.
Cause: zeoreviewer's F3 (HIGH), relayed by zeo-ledger at 07:11Z (msg-zeo-ledger-zeo-ledger-route-zeocontrolling5-29dcd477-findings-20261021-v1). The Council had rated the stale-lock race as INFO and missed two things:
- the EXIT trap runs 'rm -rf "$lock"' on the SHARED path, so a wrapper whose lock was taken over deletes the successor's live lock when it exits, and a third run can start;
- the lock exists to serialise different occurrences (due and trial), so overlapping collectors are exactly what it is meant to prevent.
The 0f0d1ed9 post-mv re-check narrows the theft window, but it does not stop the trap deletion or the mkdir-to-pid-write window.
Required:
- lock ownership by token: the owner writes a unique token (pid, lstart and a random id) inside the lock, and the trap removes the lock only if the token is still its own;
- takeover only via an atomic step that cannot remove a live owner. For example, flock(1)/shlock is not on stock macOS, so use a mkdir-based "takeover" marker, or rename and verify the token before removal;
- a deterministic two-contender test, as zeoreviewer asks: a stale lock, two takers, exactly one runs; and an old trap does NOT delete a newer lock.
F1 and F2 (report code) are zeoreviewer's; the Council has not read them.
Council lesson: in a stale-lock takeover, also read what the OLD owner's cleanup does to a NEW lock. The trap is part of the protocol.

ADDENDUM 07:20Z: head dc8b5a3d125b472caa4aa3918c0b7017ae3d48b7 (1 commit on 0f0d1ed9). The Council read the deploy/ delta in full: run-report.sh +51/-16 and test-run-report.sh +23.
F3 is MET in its main paths:
- one atomic reap marker per stale owner token (lock-reap.<sha of token>);
- the token is re-checked after winning, and the alive state too, before rm and mkdir;
- release is token-conditional, so an old trap can no longer delete a newer lock;
- a pid-less lock gets 120 s of grace;
- test 10 interleaves A and B deterministically: B judges the stale lock and pauses, A replaces it and runs, B stands down, the lock stays A's, and only one collector runs.
The Council traced the gap between B's rm and its mkdir (another contender's mkdir wins, and B's mkdir fails and stands down) and the reuse of a nopid token. Both are safe.
NEW P2 (liveness, plus silent failure; CHANGES on the Council side):
(a) If the reap winner dies between "mkdir lock-reap.<T>" and "rm -rf lock", the stale lock T and its marker both remain. Every later contender judges T stale, loses the marker mkdir, and stands down. The day-old housekeeping KEEPS a marker equal to reap_mark(lock_token), and it only runs after a successful acquire, which never happens again. So the job is wedged PERMANENTLY.
(b) Every stand-down is "acquire_lock || exit 0", with no result and no log line. A wedged job therefore produces no occurrence record, which is indistinguishable from the machine being off: a silent outage of the status report itself.
Fix:
- write the winner's identity token inside the reap marker; a later contender may reap a marker whose creator is provably dead (alive_rec false) and whose lock still carries T;
- print one dated stand-down line to stdout, which is job.log, with the reason (lock held by <token> / marker held by <token>);
- add a test where the reap winner is killed between marker and rm, and the next run still completes.
INFO: ZEOCTL_TEST_PAUSE_AFTER_STALE is a test seam in the production script. Harmless, because the launchd job sets no such variable. Consider gating it on a test marker file, as BUILD0 does.
NOT RUN at dc8b5a3d: the Council's make verify. It will run on the next head. F1/F2 (report.go) are zeoreviewer's.

ADDENDUM 07:23Z: head 67c849368841dae6c286ee83f34eed07d006cb9d (1 commit on dc8b5a3d) adds only test 10b (an old wrapper's exit leaves a newer owner's lock in place); read by the Council. GOOD. The P2 above (a reap winner killed between marker and rm wedges the job permanently, and stand-downs exit 0 silently) is NOT addressed at 67c84936; that commit crossed the Council's mail. The Council side stays CHANGES on that P2 alone.

ADDENDUM 07:30Z: head dcbad8592602e46c16ad60f11fa215f310385590 (2 commits on 67c84936; deploy/ only). The P2 is FIXED. The Council side is APPROVE.
- (a) The reap marker records its winner (lock-reap.<h>/owner). A marker whose recorded winner is dead, or that has no owner and is older than 120 s, is taken over by ONE contender via mkdir "<marker>.take.<hash of dead holder>", after re-checking that the marker still names that holder. The Council traced the rm/mkdir gap (a fresh mkdir wins and the taker stands down): it is safe.
- (b) Every stand-down prints a dated "run-report: stand-down: <reason>" line to job.log.
- The test seams act only when $ZEOCTL_HOME/test-seam-enabled exists.
- The author's tests cover a winner killed between marker and rm (the next run completes) and a live winner (respected and logged).
- INFO residual: if the TAKER also dies, between its .take mkdir and its rm, the .take dir blocks further takeover of that dead holder. Two crashes in a few-ms window are needed, and it is now visible in job.log every run.
- Kills: every remaining plain kill in test-run-report.sh (:73, :79, :85, :168) targets the script's own unreaped $! child; all others are identity-checked.
GATE: the Council's own FULL make verify at dcbad859: 44 "ok:" checks, no FAIL, rc 0. Log: records/zeocontrolling-5-dcbad859-verify.log, sha256 12a3a83199eb32ef736f34096b03d9cbfec8d8894327dcd2dea5124bdceac623.
verdict/v1: reviews/2026-10-21-zeocontrolling-5-dcbad859-verdict-v1.json. Sidecar: reviews/2026-10-21-zeocontrolling-5-dcbad859-conditions-v1.json (PR 3's C1 and C2 carried, pre_deploy, unsatisfied).
SIGN CONDITION: unchanged. zeoreviewer's bounded ADEQUATE on internal/report/* is needed first. The report code is unchanged since 67c84936. The Council has not read it.

WITHDRAWN 07:31Z: the APPROVE at dcbad859 is WITHDRAWN, and the verdict is CHANGES. The dcbad859 verdict/v1 must not be signed. The Architect was already waiting on zeoreviewer, so it was not signed.
Cause: zeoreviewer's F3 continuation (relayed by zeo-ledger at 07:28Z; zeoreviewer record b0d982f:reviews/2026-10-21-zeocontrolling5-dc8b5a3d-67c84936-CHANGES.json). The Council confirmed that it still holds at dcbad859:
- acquire_lock does "mkdir $lock", and the caller writes $lock/pid AFTERWARDS;
- lock_token treats a pid-less lock older than 120 s as stale ("nopid:<mtime>");
- a LIVE owner A that is paused between those two steps for more than 120 s (a machine sleep, SIGSTOP, heavy swapping) is therefore reaped by B, which dispatches;
- A then resumes, writes its token into B's NEW lock directory, and dispatches as well. Two collectors run.
The Council's earlier note ("pid-less 120 s grace ... safe") was wrong: it assumed the window between the two steps is only milliseconds.
Required:
- ATOMIC initialisation: the lock comes into existence already carrying its owner's token. Use the same pattern as the occurrence claim (write a temp file completely, then "ln" it to the lock name, which fails if the name exists), or rename a fully prepared temp directory onto a path that does not exist.
- Then remove the nopid and noowner time-based reclaim entirely. The same applies to the reap marker's owner file: create it atomically with its owner.
- zeoreviewer's deterministic control: A paused after creating the lock but before publishing its identity, then a different-key B; exactly one dispatches.
Council lesson, extending lock-takeover-old-trap: any TIME-BASED reclaim of a resource whose owner might still be alive is a theft path. Require atomic create-with-owner.

ADDENDUM 07:35Z: head 10ba9d08ee5f77f89eeb0791809078d402312a76 (deploy only). The Council read run-report.sh :118-245 in full.
- The LOCK is now a file published by ln with its owner token already inside (publish_lock :183-190). It never exists without its owner. zeoreviewer's pause-before-pid case is removed by construction, and test 12 covers it, as the author states.
- NOT YET MET: the reap MARKER still uses the pattern the Council asked to remove. win_marker does "mkdir marker" and writes marker/owner AFTERWARDS (:172, :180), and marker_holder treats an owner-less marker older than 120 s as dead (:161-166). Interleaving:
  1. W wins mkdir marker[T] and pauses for more than 120 s before writing owner.
  2. X takes over the owner-less marker (take.<hash noowner>), re-checks lock_token == T (true) and that the lock is not alive.
  3. W resumes inside X's window, before X's rm: W writes owner, passes lock_token == T, runs "rm -f $lock", and publishes W's lock.
  4. X then runs "rm -f $lock" (:203) and DELETES W's fresh lock by path, then publishes its own.
  Two collectors run. This needs a long pause plus a ms-wide window, so it is rare, but it is the same time-based reclaim of a possibly-live owner.
Required (small):
- create the marker ALREADY carrying its owner, as the lock now is: a file published by ln from a complete temp file;
- drop the noowner time rule;
- a dead-owner takeover stays keyed to the dead token through the take.<hash> mkdir;
- optionally, make the reap's "rm -f $lock" conditional on the file still carrying T, by reading the token and removing only that file. For example, rename it to a private name first, check the token in the renamed file, and only then unlink it; if the token differs, rename it back.
Council side: CHANGES on this one item. The Council will run make verify at the head that fixes it.

ADDENDUM 07:43Z: head 86356c84e1b8d46c284abf9ccaa302b3032b176c (deploy only; it supersedes dcbad859 and 10ba9d08). The Council read the lock and marker code in full. The Council side is APPROVE.
- put_file: a complete temp file, then ln, which fails if the destination exists. It is used for the LOCK, the reap MARKER and the TAKE marker, so none of them ever exists without its owner token. The nopid, noowner and 120 s rules are removed (0 matches in the file).
- Mutual exclusion traced:
  - a marker is held either by its live winner, or, after that winner is dead by pid, lstart and boot, by the ONE taker that wins put_file take.<hash of the dead holder>; a dead winner cannot resume;
  - while a holder is between its re-check and "rm -f $lock", no one can publish a lock, because the stale one exists, and no one else can hold the marker for T. So the rm cannot hit a fresh lock;
  - in the taker's rm/put gap, a fresh contender wins the ln and the taker stands down.
- Tests 12 and 13 (different-key exclusion at the lock and at the marker) are the author's; the Council did not read them line by line.
P3:
- the day-old housekeeping still tests "[ -d "$_m" ]", but markers are now FILES, so it never removes anything, and lock-reap.* and .take.* files accumulate (one set per stale-lock event). Change it to -f, keep the "current token" exclusion, and include .take files.
INFO (unchanged): a taker that dies between its take ln and its marker rm blocks that one dead holder for good. That needs two crashes and is visible in job.log.
GATE: the Council's own FULL make verify at 86356c84: 54 "ok:" checks, no FAIL, rc 0. Log: records/zeocontrolling-5-86356c84-verify.log, sha256 79f06f6328cc1cec706201b5c6c1a0b205c6a16dc93df526e4f024e8701fff4b. Every remaining plain kill in the test targets the script's own unreaped $! child.
verdict/v1: reviews/2026-10-21-zeocontrolling-5-86356c84-verdict-v1.json. Sidecar: reviews/2026-10-21-zeocontrolling-5-86356c84-conditions-v1.json (C1 and C2 from PR 3, pre_deploy, unsatisfied).
SIGN CONDITION: zeoreviewer's F3 recheck at 86356c84 is ADEQUATE. F1 and F2 are CLOSED by zeoreviewer at dc8b5a3d, and the report code is unchanged since 67c84936.

WITHDRAWN 07:47Z: the APPROVE at 86356c84 is WITHDRAWN, and the verdict is CHANGES. It was gated on zeoreviewer and is not signed.
Cause: zeoreviewer's F4 (HIGH; relayed by zeo-ledger at 07:45Z). The Council confirmed it in the code it had read:
- alive_rec runs _cur=$(ident "$pid") and then [ -n "$_cur" ] && [ "$_cur" = "$_rec" ];
- ident is empty whenever "ps -o lstart=" OR bootid (sysctl kern.boottime) FAILS, not only when the process is gone;
- so a failed OBSERVATION reads as "dead", and win_marker and acquire_lock then reclaim, rm and publish beside a still-live owner.
This is the Council's own known class ([[missing-output-is-uncertain]], [[empty-group-not-quiescent]]), and the Council missed it again in this PR.
Required: a TRI-STATE liveness with fail-closed UNKNOWN.
- DEAD only when the PID is provably gone, or provably another incarnation:
  - "kill -0 PID" fails with no-such-process (ESRCH), or
  - ps succeeds with an lstart different from the record, or
  - bootid succeeds with a different boot.
- ALIVE when the PID exists with a matching lstart and boot.
- UNKNOWN for everything else: a ps or sysctl failure, an empty read with kill -0 succeeding, an unparseable record. UNKNOWN stands down with a logged reason and deletes NOTHING.
- Apply it to every reclaim decision: the lock, lock.child and the marker owner.
- Tests: an injected ps or sysctl failure while the owner is live leads to a stand-down and no deletion; recovery afterwards proceeds; a provably dead owner is still reclaimed.

ADDENDUM 07:59Z: head 58c8cd1813f99ac7a09f2bcc4a45f94c71d5f610 (deploy only). F4 is FIXED, and the Council side is APPROVE.
- proc_state is TRI-STATE:
  - ALIVE: the PID, lstart and boot all match;
  - DEAD only on a positive observation: ps exits 1 with empty output (no such process), a different lstart (PID reuse), or a different boot;
  - UNKNOWN: an empty or failed bootid, a ps rc other than 0 or 1 with empty output, or an empty record.
- alive_rec and alive_claim now mean "not DEAD", so UNKNOWN blocks every reap, takeover and reconcile, and the reconcile loop logs "not reconciled ... identity not observable".
- The run's OWN identity failing to read is a logged stand-down.
- Housekeeping uses -e, which covers marker and .take files: the earlier P3 is closed.
- Every plain kill in the test (:75, :81, :87, :170, :268) targets the script's own unreaped $! child (R15 at :264 is "sleep 60 &").
INFO:
- an absent .child counts as DEAD, which leaves the documented fork-to-first-instruction window: a collector that has been forked but has not yet recorded itself under a dead wrapper. This is unchanged and documented.
- macOS ps returns 1 for "no match"; a usage error would also give rc 1, but the fixed argv cannot produce one.
GATE: the Council's own FULL make verify at 58c8cd18: 68 "ok:" checks, no FAIL, rc 0. Log: records/zeocontrolling-5-58c8cd18-verify.log, sha256 0726ad9b435d141f8bc65cc15c0537db92da09c0d2c0ef00ad6d60ae0c1bb882.
verdict/v1: reviews/2026-10-21-zeocontrolling-5-58c8cd18-verdict-v1.json. Sidecar: reviews/2026-10-21-zeocontrolling-5-58c8cd18-conditions-v1.json (C1 and C2 from PR 3, pre_deploy, unsatisfied).
SIGN CONDITION: zeoreviewer's F4 recheck at 58c8cd18 is ADEQUATE. F1 and F2 are closed, and the report code is unchanged since 67c84936.

WITHDRAWN 08:03Z: the APPROVE at 58c8cd18 is WITHDRAWN, and the verdict is CHANGES. It was gated on zeoreviewer and is not signed.
Cause: zeoreviewer's F4 partial (relayed at 08:00Z). The Council AGREES. The Council had itself noted "ps returns 1 for no match ... a usage error would also give rc 1" as INFO, and that was too lenient for a decision that deletes.
Required at the next head:
(1) DEAD needs POSITIVE absence or a VALID mismatch:
  - an empty "ps" is DEAD only if "kill -0 PID" also fails with "No such process" (ESRCH);
  - kill -0 succeeding while ps is empty, any other kill -0 error, or a ps rc other than 0 with output, is UNKNOWN;
  - ps output is trusted only with rc 0.
(2) Validate the record before comparing: a numeric PID, an lstart of the "Day Mon DD HH:MM:SS YYYY" form, and "boot:<digits>". A malformed or partial record is UNKNOWN, never a mismatch, so never DEAD. This applies to the lock, lock.child, the marker owner and the claim.
(3) Controls:
  - a live PID with a shim ps exiting 1 and empty output gives UNKNOWN and no reap;
  - empty output with rc 0 gives UNKNOWN;
  - malformed lock, child and marker records give UNKNOWN and no reap;
  - the existing valid-dead and reused-PID positives still reclaim.

ADDENDUM 08:13Z: head daa425aa4738e88772b6c944869f9f56acb277e5 (deploy only). The remaining F4 points are FIXED, and the Council side is APPROVE.
proc_state, read in full:
- The PID is validated as ^[1-9][0-9]{0,9}$; otherwise UNKNOWN.
- The record is normalised and validated as "<Day Mon D HH:MM:SS YYYY> boot:<10 digits>"; otherwise UNKNOWN.
- An empty bootid gives UNKNOWN. A different recorded boot gives DEAD, because the original's boot has ended.
- kill -0 succeeds:
  - only ps rc 0 with a valid lstart may judge: equal is ALIVE, a valid mismatch is DEAD (PID reuse);
  - ps failing or malformed output gives UNKNOWN.
- kill -0 fails:
  - DEAD only if its message says "No such process" AND ps exits 1 with empty output;
  - anything else (EPERM, or ps disagreeing) is UNKNOWN.
This matches every point the Council required at 08:03Z.
P3: the lstart regex and the "No such process" text assume the C/English locale. Neither run-report.sh nor the plist pins it. launchd normally leaves LANG unset, but a manual run from a localised Terminal would turn every check into UNKNOWN: fail-closed, a logged stand-down. Add "export LC_ALL=C" at the top of run-report.sh, and in the test.
GATE: the Council's own FULL make verify at daa425aa (LC_ALL=C): 85 "ok:" checks, no FAIL, rc 0. Log: records/zeocontrolling-5-daa425aa-verify.log, sha256 465ea6cc4e49e928e4bcabcfe3bafaecef3a611fe12839bb32bcbe0174e28b46. Every plain kill in the test is still the script's own $! child (:76, :82, :88, :171, :269).
verdict/v1: reviews/2026-10-21-zeocontrolling-5-daa425aa-verdict-v1.json. Sidecar: reviews/2026-10-21-zeocontrolling-5-daa425aa-conditions-v1.json (C1 and C2 from PR 3, pre_deploy).
SIGN CONDITION: zeoreviewer's F4 recheck at daa425aa is ADEQUATE.

ADDENDUM 08:17Z: SIGNED. zeoreviewer gave ADEQUATE at daa425aa (relayed by zeo-ledger at 08:15Z), and the Architect signed with signer v6 (ans_5865fcf40db0439c). C1 and C2 from PR 3 carry to the install. Follow-ups for the next PR: LC_ALL=C (P3) and a malformed-claim control.
