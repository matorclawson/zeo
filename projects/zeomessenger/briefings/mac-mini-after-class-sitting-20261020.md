sow: ZEOMESSENGER-SOW-26

# Mac mini, after the 13:00 to 14:30Z class: one short step list (2026-10-20)

For: the operator at the Mac mini console as rodbot. Start no earlier than 14:35Z and only when he says ready. Prepared by the zeomessenger seat. Nothing here has been done yet: the staging waits for step 1.

Release: merged main 8ef2ab5 (PR 62 fast inbox, PR 66 hook resilience, PR 71 told-cache set, plus PR 72 shadow deploy files and PR 73 test fix, both approved and signed; the Mac mini programs are unchanged by 72 and 73). The install replaces the installed build 8a206f7.

## His steps (about 8 minutes)

1. Unlock the login keychain in his own shell (he types the password at its prompt; no seat ever asks for it):

       security unlock-keychain ~/Library/Keychains/login.keychain-db

2. System Settings, Privacy & Security, Full Disk Access: add and switch ON these three programs ("+", Command-Shift-G, paste the path, Open). Choose "Later" on any Quit & Reopen:

       /Users/rodbot/.local/share/zeo/messenger/bin/a/zmsg-codex-wake
       /Users/rodbot/.local/share/zeo/messenger/bin/a/zmsgd
       /Users/rodbot/.local/share/zeo/messenger/bin/a/zmsg-backup

   Reason: since about 08:20Z programs started by launchd cannot open files on /Volumes/ZeoWork; a seat-run waker is the stop-gap. Details: mac-mini-volume-grant-sitting-20261020.md.

3. Say "ready" to the zeomessenger seat, then stay at the console. The seat stages and checks the release, then starts the install. Click Allow on any dialog that appears (up to three, one per new binary: zmsgd, zmsg-codex-wake, zmsg-backup). The install waits about 10 minutes for them; the old build keeps serving meanwhile.

## What the seat does (no operator step)

Stages signed from main (about 4 minutes), compares the staged waker map with the live one (every live seat kept, same directory), records the store before, runs the install with `--attended`, then reads back: map seats, store unchanged (counts and a 200-post sample), the told-file dedupe, the waker log after the install (no seat NOT CONFIRMED for 3 minutes), the timing of a seat's inbox and the load before and after (before: inbox 11.8 s, load 11.9 / 20.1 / 19.3 at 11:52Z), and stops the interim waker. Results go to the Architect as a compact table plus the install record file.

## If something stops

The install refuses and prints a line containing "refused" and "nothing was swapped": the old build keeps serving and nothing is lost; the seat reports the line. Rollback is `zmsg upgrade --install --rollback` (snapshot kept). If the Allow dialog is missed, the seat reruns the install; the staging stays valid.
