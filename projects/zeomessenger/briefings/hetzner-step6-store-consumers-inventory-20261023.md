# Step 6: what on matormini touches the mail store directly (first pass, 2026-10-23 20:55Z)

sow: ZEOMESSENGER-SOW-26 / SOW-31. Read-only: LaunchAgents and LaunchDaemons plists, `ps`, and `grep` on the boot disk. No store scan, no per-seat environment read. Everything on this list must become a client of the server on -02 (or stop) before matormini holds no store.

## Verified (a plist, a process or a line of code names the store)

| Consumer | How it touches the store | Becomes |
|---|---|---|
| `ac.zeo.messenger.zmsgd` (pid at 20:50Z 65221) | the server: `-listen 100.123.206.49:7743`, store `…/zeo-mailbox/org`, call log, nodes file, request log, receipts, all on ZeoWork | stops on matormini after cutover; answers 503 `store-fenced` first; runs on -02 |
| `ac.zeo.messenger.codex-wake` (pid 65245) | the waker for the Codex seats on matormini, reads the store locally (`-root`, `-call-log`) | the remote waker install (the `install --codex-waker` transaction pomar uses; it needs a GUI session for the user) |
| `ac.zeo.messenger.backup` | `zmsg-backup -src …/zeo-mailbox` at 03:17 daily, tarball into `~/Library/Application Support/zeo/messenger-backup` | stops; the backup runs on -02 (step 4 of the plan) |
| the installed local `zmsg` CLI (`~/.local/share/zeo/messenger/bin/zmsg`, line 111: `ROOT=${ZMAIL_ROOT:-/Volumes/ZeoWork/zeo-mailbox/org}`) | every seat that runs plain `zmsg` writes and reads the store directly | `zmsg-remote` installed as `zmsg` for each seat |
| the seat launcher `~/.local/bin/zeo-seat-start-v1.sh` (line 15) | refuses to start a seat whose `instances/<seat>.json` is missing from the local store | must check against the server (or the registry) instead |
| `ac.zeo.zeoconnect.web-consumer` | its plist names the mailbox directory | owner (zeoconnect) to say what it reads; unknown to me |

Hook supervisors (`zmsg-codex-wake -supervise`, about 11 processes at 20:50Z) already talk to the server through the pinned `zmsg-remote` client; they follow the server's new name and need no store change.

## Checked and found NOT to name the store
`ac.zeo.zeocouncil`, `ac.zeo.zeocouncil.keycheck`, `org.zeroemployee.zeo.merger`, `org.zeroemployee.zeo.operator` (the LaunchDaemons contain no `zmsg`, `ZMAIL` or `zeo-mailbox`). They may still call `zmsg` from a script; I did not read those scripts.

## NOT inventoried (owners must say)
Per-seat environments (a seat started with `ZMAIL_ROOT` set, a script that calls `zeo relay` directly), the Architect's observer and survey jobs (`ac.zeo.zeoarchitect.*` reference no store in the plist), the council tool, Ledger's chain readers, the attention directory (58 directories under `zeo-mailbox/attention`), the two receipt chains (`zmsg-cli-receipts.jsonl` 89 MB, `zmsgd-receipts.jsonl` 42 MB; ZEO-LEDGER holds a chain head), and the operator's `ack`. The plan lists these as step 6 follow-ups with their owners.

## Two things this changes in the plan
1. The CLI receipts and the attention directory are written by the LOCAL CLI today. Once seats use `zmsg-remote`, the server (`zmsgd` children) writes them on -02, so the chains must continue there (plan step 8).
2. The seat launcher check in `zeo-seat-start-v1.sh` is a hard dependency on the local store: a seat cannot start once the store leaves matormini unless this changes first (owner: Runtime).
