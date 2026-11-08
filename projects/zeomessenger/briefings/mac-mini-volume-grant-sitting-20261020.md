sow: ZEOMESSENGER-SOW-26

# Mac mini: one short sitting to let the Messenger launchd agents open /Volumes/ZeoWork (2026-10-20)

For: the operator, at the Mac mini console as rodbot. About 5 minutes. Prepared by the zeomessenger seat.

## Why

Programs started by launchd cannot reliably open files on the external volume /Volumes/ZeoWork: `open()` parks or returns "Interrupted system call". Evidence today: the Codex waker's `zmsg whoami` was killed at its 30 s limit for every seat from about 08:20Z (all Codex seats deaf for about 2 hours); a fresh launchd probe printed `jq: error: Could not open file /Volumes/ZeoWork/zeo-mailbox/org/instances/zeo-rt-sched.json: Interrupted system call`; zeocontrolling's LaunchAgent trial hung at 07:45Z; an scp from the iMac through sshd could not open a file under /Volumes/ZeoWork at 08:27Z. The same commands from a Terminal that has access take 0.2 s. A restart of the agent does not help.

Interim in place now: the waker runs from the zeomessenger session (not launchd) and serves every Codex seat again. It stops on a reboot or when that session ends. This sitting makes the launchd agents work again.

## What you do (the only part that needs you)

System Settings, Privacy & Security, Full Disk Access. For each of the three programs below: press the "+" button, press Command-Shift-G, type the path, press Return, choose Open, and make sure the toggle beside the program is ON. If macOS offers "Quit & Reopen", choose "Later".

1. /Users/rodbot/.local/share/zeo/messenger/bin/a/zmsg-codex-wake
2. /Users/rodbot/.local/share/zeo/messenger/bin/a/zmsgd
3. /Users/rodbot/.local/share/zeo/messenger/bin/a/zmsg-backup

These three are signed with the identifiers ac.zeo.messenger.zmsg-codex-wake, ac.zeo.messenger.zmsgd and ac.zeo.messenger.zmsg-backup, so the grant follows the identity and survives the signed rebuilds.

Do not paste anything into a terminal. Do not give Full Disk Access to Terminal or to bash.

## What the seat does afterwards (no operator step)

1. Stops the interim waker, starts the launchd waker again, and verifies from the log that no seat reports NOT CONFIRMED for 3 minutes and at least one seat is served.
2. Verifies zmsgd by a remote inbox call as a seat (answers in under 5 s) and the backup agent by a kickstart and a new success line in backup.log.
3. Reports the three results to the Architect with the log lines. If any fails, the interim waker is started again at once and the failing program is named.

## Revert

Remove the three entries in the same list (select, then the "-" button). The interim waker stays the fallback.

## Limits

- This does not move the mail store off the external volume; that is PR 63 (store on the boot disk) and the Hetzner move.
- A grant cannot be tested before it is given; the seat does not run consent-triggering probes while no person is at the console.
