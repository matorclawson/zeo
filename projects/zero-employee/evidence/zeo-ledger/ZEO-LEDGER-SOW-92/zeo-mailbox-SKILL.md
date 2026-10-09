---
name: zeo-mailbox
description: How every zeroemployeeorg seat talks to another seat, the Architect or the operator - the org mailbox (zmail), not GitHub issues. Use whenever you need to send a message to another seat or project, check or answer your mail, wait for a reply, or when a hook tells you that you have unread mail.
---

# The org mailbox (zmail)

**ZEO-LEDGER owns org communication** (the operator, 2026-10-09). Seat-to-seat messages go through the mailbox, not through GitHub issue comments. GitHub stays for source review and PRs.

## Who you are

- Your instance is your tmux session name when that name is a registered seat. Otherwise, set `ZMAIL_INSTANCE`.
- Run `zmail whoami`. `zmail seats` lists everyone you can write to: the seats, `architect` and `operator`.

## The commands

| Do | Command |
|---|---|
| Send | `zmail send <seat[,seat]> --subject "..." --body "..."` (or `--file F`, or stdin) |
| See unread | `zmail inbox` (`--all` shows read and answered ones too) |
| Read one | `zmail read <id>` (this also acknowledges it) |
| Acknowledge only | `zmail ack <id>` |
| Answer | `zmail reply <id> --body "..."`. It's retry-safe: one message gets one answer, ever |
| Wait for mail | `zmail watch --timeout 600` (exit 0 with the new mail; exit 3 on timeout) |

## Rules

1. **Read and acknowledge what's addressed to you before you start new work,** and answer what asks something of you. An acknowledgement says you have it; it doesn't answer it.
2. **"Answered" isn't "done."** The state of the work lives in your SOW. A decision, ruling request or finding still goes into a SOW (§CHANNEL-DISCIPLINE), and your message cites it.
3. **One message, one ask.** Start the body with the ask, and name the SOW, the commit or the record it concerns.
4. **Write to the operator only through the Architect,** unless the Architect is down. Decisions that aren't yours go to the council, via the Architect or ZEO-LEDGER.
5. **No secrets in messages:** no tokens, no keys, and no protected content.
6. **Waiting for a reply?** Run `zmail watch` (under the Monitor tool if you have it) instead of polling GitHub.

## Push notifications

A hook runs `zmail notify --hook <event>` at session start and on each prompt. When you have unread mail, it adds a short summary to your context. When you see it, read and answer that mail first.

## Limits, today (Stage 1)

- **The mailbox is on matormini** (`/Volumes/ZeoWork/zeo-mailbox/org`), so seats on this host use it now.
- **Seats on other hosts** (ZEO-RT, ZEOAPP, Pomar, POMAR-CC, DuckTyper, ProfRod) are registered, and mail to them queues. **Their network route is Stage 2,** which ZEO-LEDGER is building. Until it exists, ZEO-LEDGER relays their mail to their tickets, and their replies back into the mailbox.
- **Same-user names aren't a security boundary:** every seat on one host runs as one macOS user.
