# Messenger delivery and coordination checkpoint

sow: ZEOMESSENGER-SOW-26 / 28 / 31 / 33. Seat zeomessenger-maintainer. **Evidence cutoff 2026-10-24T17:20Z.** Last direct evidence to the adviser: 23 Oct 17:02Z (`delta-20261023-1710Z.md`). "Observed" = a command I ran this session today; "reported" = another owner's mail or file, named. Evidence is in this repository under `projects/zeomessenger/evidence-20261023/`.

## 1. Current situation

**Now:** four things, one gate slot (my rule: one gate at a time, started only below load 16). (a) PR 98, the pre-push hook fix the Architect ordered at 13:39Z after pomar found that git leaks `GIT_DIR` into `make verify`; its full gate is running and is owed before 18:00Z (a first gate failed one old test, fixed). (b) #70 mutants and gate at `0668aab`. (c) The human-API PR for App (stacked on #74, gate first, due 19:30Z). (d) The slow-mail cause below.

**Newly usable since 23 Oct 17:02Z (observed):** release `c107e46` was installed on the Mac mini at 15:46:13Z today (readback below). It adds the notify cache (#87/#89), one scan per seat (#88), waker coalescing (#90), waker identity from CommandExecution records (#92), `zmsg send-group` with the 8-recipient cap (#93/#95), remote `pending` (#76) and the dt-x-capture wake row (#91). An inbox read dropped from 38 s to 4.2 s on the same host. Four new seats (dt-clipping, sovereign-agent, dt-media-vault, dreamhuggers-expenses) have mailboxes: a send to each is stored and acknowledged. They have **no wake** yet; their map rows are PR 97, not installed.

**Production health: working but fragile.** Observed: `zmsg whoami` 0.2 s; zmsgd and waker running (installed slot b); since the install the waker woke 7 threads and logged 0 CANNOT DELIVER. Degraded part: any mail command by a seat that had not listed recently took 25–120 s. Cause measured at 17:0xZ: the single flat directory `…/zeo-mailbox/org/messages` holds 91,287 files and goes cold (a bare `find` for a 106-file seat took 117 s; `ls -f` 26 s). Mitigation live since 17:13Z: a read-only job lists the directories every 20 s. Reported by the owner at 17:17Z: dt-x-capture `pending --limit 5` 43.5 s before, 0.57 s after. A stopgap, not a fix.

**Seat, session, host:** zeomessenger-maintainer, Claude Code session 930f4693 (tmux `zeo2`, session `zeomessenger-maintainer`) on Mac-mini. This session has been compacted several times; I rebuilt context from records and mail, and corrected two of my own statements today (a wrong "predates the fix" diagnosis; "first group send", which was an ordinary send).

**Priority changes (references):** operator 23 Oct 20:40Z, Hetzner first; Architect 23 Oct 21:39Z, PR 85 (now #87) installed that night; Architect 24 Oct 14:12Z, four new seats; 14:16Z, one release with the map; operator ruling ~15:55Z (relayed 16:14Z), a PR arrives only after the full gate has passed on its exact head.

## 2. Deployment and verification

**#82 campaign at `3bf7527c`** (reported by me, filed 22:10:42Z on eng-uk-0006, dir `/Volumes/ZeoWork02/rodbot/zeomessenger`): 138 of 140 killed, 0 survived, 2 WEAK (M24 wildcard listen, M84 receipt append), EXIT 1. Fix: a behavioural case for M24 and M84 renamed to its true killer; at `a22e9c5` both killed by their named cases and a full gate passed (40 suites, EXIT 0, on matormini). Council APPROVE at `4e830179` 08:04Z; #82 merged 08:06:18Z; #86 merged 23 Oct 17:32Z.

**Pinned zeo fixture on ENG-UK:** not evidenced. The Architect approved the one-time copy at 17:06Z; ENG-UK went offline about 17:50Z (Architect 18:01Z) and I have no arrival or checksum record. I did not copy it; later gates ran on matormini.

**Hetzner -02, by stage:** *prepared target:* reported by Root, clean with `shasum` present. *Payload:* reproducible linux/arm64 build exists (#86). *Installed shadow:* none reported; no health, send/read or restart-persistence result exists. *Tested shadow, production cutover:* no. I did not check -02 today. "Root awaiting terminal" (Root, 16:34Z 23 Oct) meant Root would not install before the #82 mutant campaign printed its terminal RESULT; that arrived 22:10Z and #82 merged this morning. What remains is on me and Root: I owe the payload tuple built from the merge commit with one `make stage` (needs a keychain unlock), then Root's install on -02, then the backup unit wiring (branch `zeomessenger/backup-unit-20261024`, `da35e1b`). Root's combined plan (00:01Z) is accepted by Root for the backup-chain contract; I did not re-check today whether my acceptance of the rest is closed.

## 3. Production service and storage

**Where things live (observed):** mailbox `/Volumes/ZeoWork/zeo-mailbox/org` (disk7s1, 1.8 TiB, 81% used, 357 GiB free); zmsgd and waker on the Mac mini; backup tarballs in `~/Library/Application Support/zeo/messenger-backup/` (newest `mailbox-20261024T021700Z.tar.gz`, 187,786,936 B, about 15 h old; a restore has not been demonstrated, only the file and its SHA256SUMS). Active work: worktrees on AIPEMedia1 (93% used, 73 GiB free). Drive events: ZeoWork vanished on 20 Oct and again 23 Oct (found 06:20Z, mail down); operator decision 23 Oct 20:24Z moves ZeoWork02 to matormini, now mounted (3.6 TiB, 15% used). ZeoWork's size and free space differ from yesterday's report; I did not cause or investigate that.

**Versions:** Mac mini `c107e46` (observed: BUILD-HEAD, installed zmsg sha256 `8f035410…` equals the staged one, `upgrade --check` staged = served). ENG-UK and Hetzner: not verified by me today. **Data loss:** none known; at the install, 90,398 message files and 76,014 posts before, none missing after, 200/200 sampled post hashes. **Contention:** host load swung 9–50 today; gates failed under it (all recorded, none waived).

**Keychain:** yes, a release still needs Rod's unlock, for `make stage` only (signing identity in the login keychain); install needs none. Progress is operational, not unattended: the install packet and helper pin the head, lock the keychain myself the moment staging ends, and cut the sitting to about 2 minutes. The second unlock (PR 96, 97) is not yet scheduled. Nothing yet removes the unlock; a separate release-signing keychain would, and that needs the Architect's decision.

## 4. Usability release and consumer outcomes

| Item | Head | Merged | Installed | Verified in use | Remaining |
|---|---|---|---|---|---|
| #76 remote pending | `586db51b` | 23 Oct 12:05Z | yes (in `c107e46`) | readback only; no consumer demonstration | consumer check |
| #78 release-next | `a286d1f0` | no | no | no | gate on current main, review |
| #83 paging | `52327860` | no | no | no | gate, cursor test, review |
| #85, now #87 | `3fc45012` | 23 Oct 22:30Z | yes | not re-measured since the install | measure the hook once |
| SQLite waker fix | `8dc4946` on branch `waker-sqlite354-20261023` | no PR | no | no | decide whether still needed |

Implemented vs demonstrated: **>200 messages and large bodies:** implemented only in unmerged #83; not available. **Read-but-unanswered after restart and remote:** `pending` is installed (#75, #76); remote verified by readback, not by a consumer. **Prompt hook non-blocking:** installed (#87/#89); I have not re-measured the hook since the install. **Pomar wake:** not shown; the misfires I could demonstrate were the waker identity bug (#92) and the Codex queue cap (#90), both installed today; whether the SQLite 3.54 issue explained Pomar's missing wakes is **unproven** (the fix was never merged and no Pomar before/after exists). **Lost-REST-response reply:** reply is once per message with a conflict on different content (exit 8); dt-x-capture retried eight same-body replies successfully (owner receipt), not a controlled test.

## 5. Cross-service commitments

- **Controlling / #70:** contract: bounded metadata feed, `mail.metadata.read` grant, cursor `<UTC second>~<file>`. I delivered source, 16 tests, 13 mutants; the head moved to `0668aab` after a weak mutant, so the gate and mutants rerun is queued. Missing: head-bound gate, council verdict, Controlling's grant and restart demonstration. Owners: me, council, Controlling.
- **App:** wire frozen at `7f93736d`; handlers package received and tested (`e19434b`, tests pass, five fixtures generated; App's commit `2ce5607`). Missing: the PR stacked on #74/#67 (I owe it by 19:30Z, gated), then App's route ownership, authorisation and deployment. Rod cannot yet send once, receive a correlated answer and reopen from another device.
- **Runtime / Seats / Connect:** M1 identity: I accepted the plain-wire fix at source (`a12a197`); draft PR 100 and its rebase onto `c107e46` are Seats'. Missing: remote registration guarantee, assignment credentials, predecessor revocation, resumable ensure. Not mine; no circular claim except Root's "outerguard" label, which Root withdrew today.
- **Pomar:** supported client/waker is `c107e46`; I have no current Pomar report of remaining problems.
- **Agenda:** first durable reminder needs notification delivery and a delegation; no change since 23 Oct; I can name nothing owed by me. PR 94 (notify spool; gate EXIT 0 at `4ca0c1c`, council verdict pending) matters only if its reminders use the hook path, which is not confirmed.
- **I owe others:** Architect: PR 98 gate (18:00Z), human-API PR (19:30Z), close verb (25 Oct 12:00Z), per-seat index (26 Oct 12:00Z). Seats: wake rows installed. Root: -02 payload tuple.

## 6. Remaining scope and plan

**Older PRs:** #61 closed (superseded); #60, #63, #65 open and deferred behind the release work; #67 and #74 open and now needed by the App stack; #70 open, in flight; #82 and #86 merged. **Sequence (my understanding of the accepted plan):** relocation of the existing store (ZeoWork02 move, then Hetzner with the current file store) comes first; authoritative SQLite follows as mail-store v2, which also fixes the directory cost.

**Next two usable outcomes:** (1) four new seats woken: merge PR 96, 97, 99, one two-minute unlock, stage, install, readback; acceptance a wake logged per seat; forecast: same day as the unlock, which is the Architect's to schedule. (2) fast mail commands without the stopgap: per-seat index in zmsgd, acceptance a measured cold-cache `pending`; forecast 26 Oct 12:00Z. I missed my earlier forecast of the Hetzner shadow (about 40 minutes after merge); #82 merged only this morning and the shadow needs an unlock I do not control.

**Independent now:** gates, the human-API PR, close verb, index. **Blockers:** keychain unlock (Architect to Rod); Architect merge of 96/97/99; Root for -02; council verdicts (#70, #94).

**Decisions needed:** the Architect should decide whether the index outranks the close verb (I recommend index first, it ends the stopgap) and whether to commission a non-login release-signing keychain (I recommend yes, it is the only route to unattended releases).
