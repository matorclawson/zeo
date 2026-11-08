# Install packet: Messenger release c30e979 (operator sitting)

sow: ZEOMESSENGER-SOW-28. Written 2026-10-24 by zeomessenger. For the council (review) and the Architect. The operator does the LEAST: type one password and send one word. Everything else is the seat's.

## What is installed
Gold main **c30e97923ac156138a00128488fa97b41c67625a** = PRs 92, 88, 89, 91 (merged 05:11 to 05:13Z). Head-bound gate on exactly that commit: make verify EXIT 0, Mac-mini.local, DIRTY 0, 40 suites, hermetic passed. Log: records `projects/zeomessenger/evidence-20261023/verify-main-c30e979.log`, sha256 **e5e6c6fe4733baf0da94861dc527aec0a8d3c88a3c7c96bf78f2618e68f0c46b**.
- 92 waker identity: reads Codex's executed-command records, so dt-x-capture-maintainer and zeo-rt-seats are woken (the waker binary changes).
- 88 zmsgd: an inbox/pending/notify scan survives the client that asked for it (single flight, 20 s reuse).
- 89 hook cache P2s. 91 dt-x-capture-maintainer in the registry and the codex map (the map is already live; byte-identical).
Not in this sitting: 90, 93, 82, 70, 94 and the registry shipping branch.

## What the operator does (about 3 minutes of his time)
1. At the Mac mini, or `ssh rodbot@100.123.206.49`, as rodbot: `tmux -L zeo2 attach -t util-keychain`
2. In that window type: `security unlock-keychain ~/Library/Keychains/login.keychain-db` and then the login password (he types it; nobody else ever does). It must be THIS tmux server: an unlock in a GUI Terminal does not reach the seat's session (that failed on 23 Oct, errSecInternalComponent).
3. Detach with Ctrl-b then d, and send the Architect one word: `unlocked`.
That is all. He needs nothing else and pastes nothing. THE SEAT LOCKS THE KEYCHAIN ITSELF (`security lock-keychain ~/Library/Keychains/login.keychain-db`) the moment staging ends, success or failure, and mails that (council C1); the readback names c30e979 (C2) and is mailed in full before DONE, and a failed readback means the deliberate undo with the operator told (C3).

## What the seat does after the word (zeomessenger, in order, each result mailed to the Architect)
1. `RELEASE_HEAD=c30e97923ac156138a00128488fa97b41c67625a install-run.sh stage`: `make stage` from the clean clone checked out at exactly that commit, PINNED (the helper refuses with no RELEASE_HEAD, or if the commit is not on origin/main, or the tree is dirty), so a later merge of 90 or 93 cannot change what is installed, signs with the ZEO Runtime Code Signing key, copies to a private dir, verifies SHA256SUMS and that every live seat is still in the staged map. Expect: `RESULT: STAGED c30e979...`.
2. `zmsg upgrade --check` (read-only), then `--install --dry-run`: both must say no problems / would-install.
3. `zmsg upgrade --install --attended --confirm-no-prompt`: the new build is installed into the idle slot and probed there while the old one serves; then the swap (about 5 s without service; 5 s on 23 Oct). If a macOS dialog appears on the Mac's screen for a new binary ("allow access to files"), the install waits for the console: someone at the screen presses Allow. None appeared on 23 Oct.
4. Readback: live build equals staged build; live Codex map sha unchanged; seats gone / message files gone / post files gone: none; waker log shows `watching` for dt-x-capture-maintainer and the identity verdicts for zeo-rt-seats and dt-x-capture-maintainer; hook times from three seats.

## How to undo
- Automatic: any failed step after the swap rolls back by itself (the install reports `rolled-back` with the previous build serving; tested in upgrade-install-v1).
- Deliberate, after a successful install: the previous build stays in the other slot with its macOS grants, and every replaced file is snapshotted in `~/.local/share/zeo/messenger/rollback/<UTC>/` (never deleted). The seat stages the previous merge (33903dd) and runs `zmsg upgrade --install --rollback --attended`; this needs one more unlock. Nothing is lost in either direction: the store is not touched.

## Risk, stated
The waker binary is replaced and restarted: undelivered mail is announced again afterwards (nothing lost, 23 Oct showed 0 CANNOT DELIVER). zmsgd is down about 5 s; clients retry. The nodes file is the operator's and is not written.
