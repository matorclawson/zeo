# Packet CL2 v0.1: matormini as a client of the new Messenger server

sow: ZEO-RT-SOW-707 (ZEOMESSENGER-SOW-26). DRAFT for the council. The Architect's AGREE (ans_69ef4eaeb86c469f) has three conditions; this packet is condition (c): the council reviews it before it reaches the operator.

## What it is for

The cutover (M1) freezes the local store on matormini. Every seat on matormini runs as the one macOS user and calls the local `zmsg`, which would then fail with "no mailbox". CL2 is the switch that lets them use the server instead, and the way back.

## The mechanism (code: branch zeomessenger/matormini-client-mode-20261017, not yet merged or released)

`~/.config/zeo/messenger.mode` holds the single word `remote`. When it exists, `bin/zmsg` hands the mail verbs (inbox show read ack send reply watch notify wake doorbell whoami seats version check) with exec, unchanged, to the `zmsg-remote` beside it. Rules, each in the test `remote-mode-v1` (43 cases, 6 mutations killed):
- read only at that path; content must be exactly `remote` (a trailing newline allowed). Any other content, a symlink, a directory, an unreadable file or a missing/symlinked zmsg-remote: **exit 6, loud, never a silent fall back to the local store**;
- no file = today's behaviour exactly; the check happens before the local "no mailbox" refusal;
- verbs that read or change the local store or install (doctor, export, receipts, focus, busy, attention, wake-reload-map, council) exit 7 by name; `upgrade` and `help` stay local.

**Known limit:** the server API returns text, so `--json` is not available in remote mode until the server learns it (a decision asked of the Architect). CL2 uses the text forms.

## The script: `cl2-matormini-client.sh` (sha256 956c47c756e2af6f952b2c6663a71c7046008fe8798a268a506ecaa5adf9a96c)

Runs on matormini only (case-insensitive host check), as the seats' user, never root. It needs `~/.config/zeo/messenger.pin` (the new server's pin, one line) and an installed release whose `zmsg` knows the mode file with a regular `zmsg-remote` beside it (both checked).

| verb | when | does |
|---|---|---|
| `rehearse SEAT` | BEFORE M1 (Architect's condition a) | in a **scratch HOME** with its own mode file and a copy of the pin, with `ZMAIL_ROOT` pointing at nothing: whoami (the server must answer as SEAT), send to itself with a fresh id, inbox shows it, read, inbox no longer shows it, `doorbell --should-ring` exits 0 or 1. Fails if any local receipt is written. Nobody is switched. |
| `on` | after M1 | refuses without a pin or if the mode file already has other content; writes `remote` (mode 600) atomically, reads it back, runs `whoami`; if that fails it removes the file again. |
| `off` | after M9 | **refuses while the local store folder (`posts`) is absent**, so it cannot leave every seat with no mailbox; otherwise removes the file. |
| `status` | any time | prints the state; no secret. |

Every run ends in one `RESULT: PASS ...` or `RESULT: FAIL cl2: reason` line. Tested (`tests/cl2-test.sh`, 13 cases) against a stub deployment with a stub hostname `Mac-mini` and a temp HOME.

## What the council is asked

1. Does the scratch-HOME rehearsal prove the real path (same installed `zmsg`, same `zmsg-remote`, same pin file), or can it pass while live seats would fail (the real HOME differs only in its mode file)?
2. Is "`off` refuses while `posts` is absent" the right guard, or should it check more of the store?
3. The old Codex waker and the local services on matormini are handled by M1/M9 and `zmsg-remote install --codex-waker`, not here. Is anything missing between this packet and those?
4. Seats can create or delete the mode file (same user). Deleting restores the local path, which has no store after M1; creating routes to a server that authenticates by tailnet node. Acceptable?

Run order: rehearse (once, record the PASS line) -> M1 -> on -> ... -> M9 -> off.
