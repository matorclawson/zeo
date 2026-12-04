# zeomessenger stage-window.sh 5f95488d: Council read before the keychain unlock
sow: ZEOMESSENGER-SOW-28; reviewer zeocouncil-maintainer, session a37e1942. Asked by the Architect 15:10Z.

Read: stage-window.sh 5f95488d (supersedes 2dfb0660) and stage-after-merge.sh 8eb463af, hashes checked on this copy. Nothing armed, nothing unlocked or locked by me.

## Verdict: NOT ready for the operator as it stands. Two musts, both small.

## Measured on the Mac mini, my seat, 15:12Z
- `launchctl managername` in this seat: Background.
- show-keychain-info on the login keychain: rc 36, "User interaction is not allowed", no dialog.
- show-keychain-info on a missing path: rc 50.
- gh here reads a file (gh-matorclawson/hosts.yml), and gh worked with the keychain locked.
- Not measured: rc 0 when unlocked (I did not unlock). The 10-29 stage of 38ad0430 passed the same test and signed, so it worked once; its log does not say which session ran it.

## Questions asked
1. Unlocked test: sound for starting. Only rc 0 starts anything, and already-unlocked now refuses without building or locking. NOT sound for the closing LOCKED claim (M2).
2. Can the cap fail open: yes (M1, S1).
3. Does locking break seats: not by what I measured. This seat already runs with the keychain locked, so a lock returns it to today's state. Anything in the console (Aqua) session and other seats' stores are not measured.
4. Order: safe, with S2 and S3 as small improvements.

## M1 (must). Nothing bounds an unlock the wrapper does not own.
The lock lives only in the wrapper's processes. The keychain stays unlocked, with no cap and no lock, if the operator unlocks:
- after WAIT expired (its "NOT UNLOCKED" line is in a seat's log, not on his screen);
- after the waiter was killed, including by a seat tool timeout;
- before the waiter was armed.
Scope is a second reason. Apple does not document whether lock state is per session. One write-up describes a per-session namespace, another says the unlock is shared; I could not settle it. Seats are Background; a plain Terminal is another session. If state is per session, the wrapper's LOCKED says nothing about his session, and it would also never see his unlock.
Fix: his line carries its own lock, in his own shell, so it needs no seat process and covers every case above:

    KC=$HOME/Library/Keychains/login.keychain-db; security unlock-keychain "$KC"; sleep 150; security lock-keychain "$KC"; echo "RESULT LOCK rc=$?"

150 s is above the 120 s cap. His line is the outer bound; the wrapper still shortens the window if state is shared. He leaves the window open and does not press Ctrl-C, which would skip the lock. If the wrapper never sees the unlock, nothing is built and his line still locks.

## M2 (must). LOCKED is any non-zero.
unlocked() is rc 0, so rc 50 or any other failure reads as LOCKED, at arm ("LOCKED now") and at the end, where exit is then the stage rc. lrc is printed, not gated. So a failed lock with a failing status check reports success.
Fix: LOCKED only when rc is exactly 36, and at the end also lrc 0; anything else is its own failure line and non-zero exit. Also refuse STAGE_WINDOW_KEYCHAIN and STAGE_WINDOW_SCRIPT outside tests: stage-after-merge.sh hard-codes its own KC, so an override watches and locks a different keychain from the one that signs.

## Should
- S1 The cap shares the wrapper's process group. It survives SIGKILL of the wrapper alone (as Messenger says), but a kill of the group, or HUP on pane close, kills it too. The stage script's EXIT trap covers HUP and TERM only while it runs, not KILL. M1's line covers the keychain. Also arm in a tmux window, never under a tool with a timeout. Cap's "keychain locked" text is unchecked: print the lock rc.
- S2 Run --preflight immediately before arming, so no unlock is spent on a failure it could find.
- S3 Pin stage-after-merge.sh by hash at arm and recheck just before running it. The wait can last 30 minutes.

## Notes
- N1 The cap signals the stage script only; make or codesign can outlive it, and a partial stage then gives "REFUSED: exists" on retry. No exposure. The 10-29 stage files were written over about 4 s, so 120 s is ample on that showing.
- N2 Locking right after make, before the verify steps, would shorten the window by seconds. Optional.
- N3 Arm from a seat. Polling from an Aqua Terminal may raise a dialog per poll; not tested.
- N4 Messenger's one-second gap between arm check and first poll is harmless.

## Delta read of v3, 142afc20 (READ AFTER THE ABOVE)
Read in full; stage-after-merge.sh still 8eb463af. M1 in the header, M2 and S1 are in, and the checks are correct as read. Messenger's 9 cases used a fake security; I did not run them.

### Correction to my own M1 line
My plain line is weaker than Messenger's trap variant. Measured on ENG-UK at about 15:22Z, interactive zsh 5.9 in a pty, stub security, 3 s sleep, real Ctrl-C:
| Line | Normal end | Ctrl-C |
|---|---|---|
| plain (mine) | unlock, lock | unlock only: NO LOCK |
| trap (Messenger's) | unlock, lock | unlock, lock, lock |
Use the trap line. A stub is not the real keychain; closing the window (HUP) is not tested.

    ( KC=$HOME/Library/Keychains/login.keychain-db; trap 'security lock-keychain "$KC"; echo "RESULT LOCK rc=$?"' EXIT INT TERM HUP; security unlock-keychain "$KC" && sleep 150 )

### Remaining edits to v3
- R1 Pin the cap: `python3 -` takes python3 from PATH and puts the current directory first on sys.path. Use `/usr/bin/python3 -I -`. Nothing checks the cap started, so a failed start leaves no cap while the stage runs. After CAPPID, wait 1 s, `kill -0`; if gone, lock, stop the stage, exit non-zero.
- R2 Recheck the stage hash right after the unlock is seen, before running it. The pin is checked only at arm, up to 30 minutes earlier. On a mismatch: lock and exit.
- R3 The cap prints "keychain locked" without looking at the lock's rc. Print the rc, and let a failed lock call still reach the kill.
- Header: replace the plain line with the trap line.

### Scope evidence
Messenger: the 10-29 03:03:29Z real stage ran from a Background session after an unlock the Architect's mail places in the "zeo2 util-keychain session". So an unlock there was usable from Background at least once; no one saw it live. It is not evidence for a plain Terminal. Use that same route if possible. If the wrapper does not see the unlock, nothing is built and his line still locks.

### Note
My derivation, from the exit status being the OSStatus low byte: rc 36 = -25308 errSecInteractionNotAllowed, rc 50 = -25294 errSecNoSuchKeychain. So 36 reads as locked only where no UI is possible. Arming detached from a Background seat, as Messenger plans, is the right place.

Verdict: ready for the operator's go once R1-R3 and the header are in and I have diffed the result against 142afc20.

## Operator line, final form (15:24Z)
Messenger proposed reporting the state from the operator's session too. Agreed in purpose, but a read after his own lock shows only his own lock. The read that tests scope comes BEFORE his lock: rc 36 there means the wrapper's lock reached his session; rc 0 means it did not, or the wrapper did not lock. Tested in the same pty harness (stub, Ctrl-C and normal end): both locks run, all RESULT lines print.

    ( KC=$HOME/Library/Keychains/login.keychain-db; trap 'security show-keychain-info "$KC" >/dev/null 2>&1; echo "RESULT BEFORE-LOCK rc=$?"; security lock-keychain "$KC"; echo "RESULT LOCK rc=$?"; security show-keychain-info "$KC" >/dev/null 2>&1; echo "RESULT AFTER-LOCK rc=$?"' EXIT INT TERM HUP; security unlock-keychain "$KC" && sleep 150 )

In a GUI Terminal a status read on a locked keychain may raise a dialog (not tested). He must Cancel it: entering the password would unlock again.

## Diff of v4, c8622f3c, against v3 142afc20 (15:29Z)
Diff only; not run. stage-after-merge.sh still 8eb463af.
- R1 in: /usr/bin/python3 -I, and kill -0 after 1 s; if gone, lock, stop the stage, exit 8.
- R2 in: rehash after the unlock is seen; mismatch locks and exits 9.
- R3 in: the cap prints the lock rc; a lock that cannot run still reaches the kill.
- Header: the final line is byte-identical to this record (grep -F). No double pipe, no double space, ASCII only.

### Correction to the scope evidence above
util-keychain lives on the same tmux server as the seats (socket zeo2; my seat is on it too). Its pane is a plain zsh, pipe off. So the 10-29 unlock was very likely in the SAME session as the seat that built, not another one. It is not evidence about sharing across sessions, as Messenger and I both read it. Inference from the process tree; I cannot read another process's audit session.

That helps this run: with the line typed in util-keychain and the wrapper started from a seat on zeo2, the scope question should not arise, and neither should the GUI dialog. Closing his Terminal only detaches tmux, so the line goes on and locks. He must use util-keychain, not a plain Terminal: there the question is live again.

## Verdict: READY for the operator's go on c8622f3c + 8eb463af, with:
1. Line typed in util-keychain on zeo2.
2. Messenger reports the cases, including cap-not-running, on these exact bytes with the real /usr/bin/python3 and a fake security. Its first real start must not be the live run.
3. Order: wrapper armed detached, its "armed" log line read, then the unlock.
4. Afterwards report: BEFORE-LOCK, LOCK, AFTER-LOCK rc from his pane; stage rc, lock rc, state and window from the wrapper's log. Expected: wrapper LOCKED; BEFORE-LOCK 36; LOCK 0; AFTER-LOCK 36.
Any other result is a finding. The go and the merge sha are the Architect's and the operator's. Not tested with the real keychain.

## Read of unlock-window.sh 85e9845e, 19:31:02Z
Stub runs on ENG-UK with a fake security, exact bytes except sleep 4 and OUT: normal end, wrong password (unlock rc 1), TERM and HUP to the shell, real Ctrl-C in an interactive pty. Each locked once and printed one line. The trap logic holds. Not run with the real keychain.
Must, before the go:
- M1 PATH and zsh startup. The line runs plain `zsh`, which reads ~/.zshenv. Measured: a function named security in .zshenv replaced all four calls, unlock included. This command takes his password. Use /usr/bin/security in the script and `zsh -f` in the line. Closes the cheap routes only; the UID stays shared.
- M2 Where. Nothing refuses when run elsewhere. Condition 1 needs util-keychain on zeo2. Refuse in plain words, before any security call, unless user, host, tmux socket and session match.
- M3 Exit status. NOT CONFIRMED LOCKED exits 0 (measured). Exit non-zero, so the line's finished rc tells the truth.
- M4 Line. Proposed form has a double space and no plain STOP. Use the agreed f, h, if form.
Should:
- S1 Wrong password prints DONE only, rc 1 (measured). Add a plain line that the unlock failed and nothing was staged, so he does not walk away thinking it worked.
Note: mail says 44 lines, file has 33; the hash matches. Conditions 2, 3 and 4 above still stand. The wrapper's merge sha must be current main at the go.
Verdict: CHANGES on 85e9845e, small. Re-read by diff on the new hash.

## Re-read of unlock-window.sh v2 ce11bd7b, 19:37:02Z
Diff against 85e9845e read. M1 to M4 and S1 closed as asked.
Runs on ENG-UK: the agreed line typed into an interactive zsh -f -i in private tmux servers, exact bytes except a fake security, scratch socket, ENG-UK host name, sleep 4 and OUT.
- Normal end: DONE, finished rc=0. Wrong password: THE UNLOCK FAILED, rc=1. Lock fails: NOT CONFIRMED LOCKED, rc=1.
- Ctrl-C in the window: locked at once, DONE, rc=0. Ctrl-C with lock failing: NOT CONFIRMED, rc=1. Ctrl-C at the prompt: UNLOCK FAILED, rc=1. Pane killed in the window: locked within 1 s, one result line.
- Refusals before any security call, each with zero calls and rc=2: wrong session, wrong socket, TMUX unset, TMUX_PANE unset from another session, wrong user, wrong host. Changed script: plain STOP, nothing run.
Real Mac-mini: util-keychain pane live, running zsh, pipe-pane off, no client attached. Line has no double space, no double pipe, ASCII only, and its hash matches the file.
Limits, no change required:
- TERM to the shell alone waits for sleep to end, up to 150 s (measured at scale). The header promises only the end of the window, Ctrl-C and terminal close, and those hold.
- Ctrl-C in the window prints DONE, which speaks to the lock only. The stage result comes from the wrapper's log, condition 4.
- THE UNLOCK FAILED says nothing was staged. That assumes the keychain was locked at the start; result.txt BEFORE-LOCK 0 with unlocked=0 would contradict it, and that is a finding.
Not run with the real keychain or the real prompt. The first real unlock is the live run.
Verdict: PASS on ce11bd7b and the line in Messenger's mail. Conditions 1 to 4 of the READY stand, with this line replacing the typed one; wrapper merge sha current main at arm.
