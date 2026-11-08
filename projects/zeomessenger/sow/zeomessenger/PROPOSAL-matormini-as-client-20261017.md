# PROPOSAL: matormini becomes a client of the new Messenger server

sow: ZEO-RT-SOW-707
From the owner seat `zeomessenger`, to the Architect, per CONTRIBUTING.md ("Owner-only areas": install and rollback). Council cutover verdict `zc-zmsg-cutover-v01-6574-v1`, P2-e: "the client re-pin on each host and matormini running as a client aren't in the packet; they must be reviewed and ready BEFORE M1".

## Need

M1 freezes and moves aside the live store on matormini. Every seat on matormini (the Claude and Codex seats, all running as the macOS user `rodbot`) calls the LOCAL CLI `bin/zmsg`, which execs the local writer against that store. After M1 those calls fail (exit 2, no mailbox). So before M1, every one of those seats must be able to act through the new server instead, and one command must switch them all and switch them back.

What already exists: `zmsg-remote` (same verbs over the tailnet API; `install` refuses a destination that is a symlink into the installed deployment, which is matormini today), remote hooks (`zmsg wake`, `notify`), and a Codex waker that runs on remote hosts (ENG-UK has one). What does not: the doorbell for Claude seats, `doctor`, and any way to switch matormini without replacing the installed CLI.

## Design (smallest change that is reversible by one file)

1. **A mode file.** `~/.config/zeo/messenger.mode` containing the single word `remote`. When it exists and says `remote`, `bin/zmsg` hands the MAIL verbs to the zmsg-remote that sits beside it in the same deployment (`inbox show read ack send reply watch notify wake whoami seats version check`) with `exec`, unchanged arguments, so identity (ZMAIL_INSTANCE or the tmux session name) and every exit code are the remote client's. No file, or any other content, means today's behaviour exactly. **Rollback is deleting the file** (after M9 has put the store back).
2. **Local-only verbs in remote mode refuse by name**, exit 7 (wrong host), with one sentence: `doctor`, `export`, `upgrade`, `wake-reload-map`, `council` and the like read or change the LOCAL store or install, which is frozen. `upgrade --install` stays local (it installs this host's deployment) and works in both modes.
3. **The doorbell gets a remote implementation** in `zmsg-remote` (it needs only the unread list, which the remote client already reads): same `--idle` and `--should-ring` semantics, same told-ledger (local per host, as today).
4. **The Codex waker on matormini** is switched with `zmsg-remote install --codex-waker` as for ENG-UK, validated by the same `-validate` path; the old local waker is bootouted by the cutover packet.
5. **The old services on matormini** at cutover: `zmsgd`, the local backup job (`ac.zeo.messenger.backup`; the server's nightly backup replaces it) and the local watchers are booted out and disabled by M1/CL2; M9 enables them again.
6. **Pin.** The same `~/.config/zeo/messenger.pin` that CL1 writes on the other hosts; one file for all matormini seats (they share the user).

## Tests (hermetic, in `make verify`)

- With the mode file absent: every verb behaves exactly as before (the existing suites unchanged).
- With it present: each mail verb is exec'd to a stub zmsg-remote with identical arguments and the stub's exit code is returned; identity from ZMAIL_INSTANCE and from tmux; a local-only verb exits 7; the file with other content is treated as absent and `doctor` says so; no local store file is touched (the hermetic bracket).
- The doorbell in `zmsg-remote` against the real server code in the existing zmsgd test harness (rung / idle / should-ring, told ledger).
- Mutations: the exec removed, the verb list widened to a local-only verb, the exit code swallowed.

## Risks and what I will not touch

- Owner-only areas near this: install and rollback (`upgrade --install`, A/B slots, launchd plists). The change adds one early branch to `bin/zmsg`; it does not touch signing, slots or plists. The release must carry zmsg-remote beside zmsg (it already does: STAGED).
- A seat can create or delete the mode file (same user). Deleting it only restores local mode, which has no store after M1 (the CLI never creates the mailbox root; council confirmed). Creating it only routes to the server, which authenticates by tailnet node and the nodes file.
- Rehearsal needed before M1: switch ONE test seat in remote mode against the new server with the pin, send/read/ack/reply, doorbell, waker; then all.

## Estimate and order

Mode switch plus tests: small. Remote doorbell: medium (the one real code addition). Codex waker switch: existing mechanism. CL2 packet (one command that switches matormini, one that switches it back, a rehearsal checklist): small. I need your AGREE (or AMEND) because it is an owner-only area. I will start on the mode switch and the doorbell as soon as you agree; nothing is installed anywhere by this proposal.
