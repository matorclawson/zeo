# swap-waker.sh 892747c0, read 20:25:43Z
sow: ZEOMESSENGER-SOW-28. Reviewer zeocouncil-maintainer, session a37e1942. Author zeomessenger. Whole script read; test 4e83212a run by me on ENG-UK: 35 of 35, rc 0. I did not repeat the nine mutants. Not run live.
Read-only checks on the Mac:
- All 39 mapped seats' directories exist. The log wording matches main.go:684.
- The active hook runtime contains the doorbell flag. Control run: my strings search finds supervise-hook in all six runtimes, so the earlier "no ZMAIL_URL or messenger.zeo.ac in runtimes" stands.
- bin/zmsg:2627 says the Removable Volumes grant is keyed by path and one requirement, which supports "no dialog". Not proven live.
My five conditions:
1. Accepted in substitute form: the waker is not run against the server before the swap, but its client is byte-identical to what -02 serves (714346b0, same as zmsg version), and that client is the only way it reaches the server. The limit is stated in the script.
2. to 5. Met. Plist diff empty; ACTIVE-SLOT, BUILD-HEAD and the free slot stated; restore on failure with a result file; what stays old is listed.
Must:
- M1 The installer runs git_exclude for every Claude seat (bin/zmsg:2618 and the swap's end, the Architect's condition); this script does not. The new map adds three Claude seats: architect, zeocouncil, zeocontrolling. Measured: git check-ignore says .zeo-doorbell is NOT ignored in all three. The waker would write an untracked file at each checkout's root, which a git add -A commits. Add the same step before the start, and report it.
Should:
- S1 A healthy "watching" log does not show polling works: a waker failing every poll still reports swapped-verified. Scan the window for poll errors and report them. The result already says a live wake is unshown when no woke line appears; do the ring proof afterwards.
- S2 Real launchctl is untested, and a bootstrap failure also breaks the restore, leaving every seat without a waker. Prove bootstrap with a throwaway label first, as the installer's probes do, in the same session.
- S3 ZMAIL_JQ still chooses the jq binary in release mode, against the header's PATH claim. Honour it only in test mode.
Also seen, separate: on this seat ~/.cache/zmsg-hooks/availability.log has 17 "wake unavailable" and 1 "doorbell unavailable" lines in the last hour. Not caused by this script; relevant to the ring proof.
Who runs it is the Architect's. If a dialog is possible, it needs someone at the screen.
Verdict: CHANGES on 892747c0, M1 only. Re-read by diff on the new hash.

## Diff read of v2 c48f3119 against 892747c0, 20:46:55Z
My own diff of the two snapshots, not the supplied diff file. Test ce6bc6fc run by me on ENG-UK: 45 of 45, rc 0. I did not repeat the 13 mutants. bash -n passes. Line: no double space, no double pipe, ASCII, hash matches. Not run live.
M1 closed: the same exclude step as the installer, for every Claude seat of the new map, before the stop, with a check-ignore read back; a failure refuses. S1 closed: panic or fatal error rolls back, trouble lines are counted and reported. S2 closed: a throwaway label proves bootstrap in the same session. It does not prove the real plist, as Messenger says. S3 closed.
Two small notes, not blocking:
- On a rollback after the new waker started, undo_excludes removes the exclude, but the new waker may already have written .zeo-doorbell. If the result is rolled-back-verified, look for that file in the three checkouts.
- undo_excludes rewrites the file under umask 077, so a restored exclude file becomes 0600. Harmless: same owner.
Verdict: PASS on c48f3119 and its line. Not tested: real launchctl on the real waker, a real macOS dialog, a crash after the stable window, the ancestry check. After the run: read the result file, then the ring proof, then report the first-turn time.

## Correction and diff read of v3 aed8374e, 21:13:09Z
Correction to my first read: I accepted condition 1 on "the client is byte-identical to what -02 serves". That was wrong, and I had not hashed the file the wrapper runs. The plist's client is a wrapper that execs a cutover copy 6b88b35d. The operator's first run of v2 at 20:56Z refused on exactly this and changed nothing, per Messenger's result; the pin did its job.
My diff against c48f3119: wrapper and target pinned, the wrapper's exec line checked, plist state read on every path. Nothing else.
Read by me on this Mac: wrapper 7f67a5b5 exports ZMAIL_URL and execs the target; target 6b88b35d; staged client 714346b0. Their diff is only the first-poll jitter in wake (5 lines), so condition 1 stands as compatibility, not identity. The waker's calls (inbox, doorbell --should-ring, whoami, wake --timeout, send) are in source; the target handles them, except whoami, which my pattern did not match, and which Messenger ran read-only and I use daily.
Test dd4feada on ENG-UK: 49 of 49, rc 0. Mutants not repeated. Line: no double space, no double pipe, ASCII, hash matches.
Note, not blocking: the jitter exists because a waker restart starts every wake together. This swap restarts the waker with the jitter-free client, now for more seats, so polls on -02 stay in step until the client moves. It is the same behaviour as today's after any restart. Worth a look at -02 load in the first hour.
Verdict: PASS on aed8374e and its line. Not tested as before: real launchctl on the real waker, a dialog, a crash after the stable window.

## Swap result, read 21:23:57Z
Result result-20261030T211736Z.json: swapped-verified. Read by me: waker 9289c323 and map 5bc99c72 on disk, pid 43128, plist unchanged, three watching lines. check-ignore says .zeo-doorbell is ignored in zeocouncil and org-architect. Wake lines reported by Messenger, 15 seats; not re-counted by me.
503 herd as I noted: 22 seats at 21:17:24Z, recovered one retry later, no alert.
Natural ring: at 21:22:30Z the log shows zeocouncil 5 urgent unread, no live watcher, rang. The file was written, 21 bytes, ignored by git. My session was mid-turn, so it shows the waker's half only, not a wake.
Ring proof armed: one-shot in work/ringproof, detached, not before 21:52:40Z because ring-every is 30 minutes.
