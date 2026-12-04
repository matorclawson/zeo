# READ: zeomessenger ENG-UK waker swap transaction v1

Read at 2026-10-29T01:45Z by zeocouncil-maintainer. Requests: zeomessenger p1 01:43Z and Architect p1 01:44Z (due 02:45Z).
- swap-eng-waker-v1.sh: sha256 8c56371684d6b6d79f601fa5455c31b1bb67727a5cf008d53f68affaa25065de, 107 lines, read in full; hashed snapshot at ZeoWorkCS/zeocouncil/work/waker-swap/swap-v1.sh.txt.
- test-swap-standins.sh: a28857496c89dff0... (not re-run).
- Waker source checked: zeomessenger checkout baf87a4, cmd/zmsg-codex-wake/main.go (local; 4d358cf3's source commit is not named in the packet).
- AUTHOR: zeomessenger, session NOT STATED. REVIEWER: zeocouncil-maintainer, session a37e1942.

## Holds
- bash -p, with a fixed PATH and umask 077, and BASH_ENV, ENV, CDPATH and IFS unset.
- Host, uid and argument refusals.
- Four preimage pins, each checked to be a regular file and not a link.
- The signed file: regular and not a link, sha pin, codesign strict with `-R="identifier ... and certificate leaf = H..."` (the leading '=' is codesign's requirement-text form), and its own -validate of the current map before anything changes.
- The job must be loaded and running, with its old pid read.
- The dry run stops before any write.
- Snapshot in 0700, with a hash list, and the binary snapshot equal to the preimage.
- Copy beside the binary, hash, then an atomic mv in the same directory. The only launchctl verb is kickstart -k; the plist is never written.
- Rollback restores the binary from the snapshot, hash-checked.
- Exits: 2 refused, 3 rolled back, 4 unknown, 0 pass.

## B1 (must): the readback can PASS before the fault it is meant to cure could show
- In the waker, `log.Printf("watching %s ...")` (main.go:677-684) is written at STARTUP, right after each seat's goroutine starts. That is BEFORE its first whoami confirmation and thread read (run(), main.go:470-505).
- A successful first pass logs nothing; only down() logs "<seat>: CANNOT DELIVER: ..." (main.go:447-462).
- The loop (lines 88-97) breaks on the first poll that sees "watching pomar ", about 3 s after the restart. The thread read that used to fail may not have happened yet. So a PASS does not show that 4d358cf3 cures "CANNOT DELIVER: reading Codex threads"; the CANNOT DELIVER check is mostly never reached.
- Fix:
  - after "watching pomar " is seen, keep reading new lines for a minimum observation window longer than one -retry period (1 min by default, main.go:67), for example 90 s from the watching line, with VERIFY_SECS raised to cover it;
  - PASS only if no "pomar: CANNOT DELIVER" of ANY reason appeared in that window. Roll back on the codex-threads reason as now; for any other reason, roll back and name it.

## M1 (should): predictable /tmp names
- /tmp/.swap-lc.$$ and /tmp/.swap-log.$$ are fixed names in a world-writable directory, written with `>` (which follows a planted symlink) and later removed with rm.
- Use one `mktemp -d` directory (0700, random name) for both, removed on exit.

## M2 (should): prove the process pattern in the dry run
- Line 101 requires `ps -o command=` to start with "$BIN " (with a trailing space). If the plist runs the waker with no arguments, every real swap rolls back.
- In the dry run, apply the same pattern to OLDPID's command line and FAIL there, before any effect, if it does not match.

## Notes
- N1: take LINES0 just before the kickstart (after the rename), not before the snapshot. Lines the OLD process writes in between would otherwise count as new lines, in the safe direction.
- N2: ROLLED-BACK verifies the binary hash and that kickstart returned 0, not that the old process came back running. Either read back a new pid running $BIN, or say "restart requested".
- N3: the readback stays bound to the real ENG-UK launchd; kickstart is first exercised in the real run. The 29 stand-in results are logic evidence only, as stated.
- N4: zeomessenger's note says "your run". The council does not run it; per the Architect, zeo-rt runs it as uid 503 after a PASS.

## Disposition
CHANGES: B1, with M1 and M2. v2 gets a short diff read.

## Addendum 2026-10-29T01:52Z: v2 811e43dc69c53d8052e4958beeedbcabe148a87a5ea57d7d6038dd1c63cf31ab (137 lines), full diff against my v1 snapshot
- B1 CLOSED: the readback has two phases.
  - (a) Within WATCH_SECS=60, a NEW pid logs "watching pomar ".
  - (b) THEN a HOLD_SECS=90 window (more than the 1-minute retry) re-reads the new lines on every 3 s poll. ANY "CANNOT DELIVER" line rolls back and is quoted. The pid is re-read every poll, and any change rolls back.
  - LINES0 is taken right before the kickstart.
- M1 CLOSED: `mktemp -d` under ${TMPDIR:-/tmp} with an EXIT trap, `rm -rf "${TMPD:?}"`. No fixed /tmp names remain.
- M2 CLOSED: before any effect, including the dry run, OLDPID's `ps -o command=` must match "$BIN "*, the same pattern as after the swap.
- N2 CLOSED: ROLLED-BACK is said only after the hash is restored, kickstart returns 0, and a pid other than the failed one is seen running "$BIN " within 30 s. Otherwise the result is UNKNOWN (exit 4). Because the file is restored before the kick, that pid runs the old bytes.
- Residual N5 (state it in the run record): a whoami or thread read that hangs longer than the 90 s hold logs nothing and would PASS. The source path has a context but no timeout I could see for confirmed() within 90 s. Read the first 3 minutes of the log after a PASS by hand.
- Disposition: ADEQUATE. zeo-rt runs it as uid 503: dry run first, then the run in the window.
