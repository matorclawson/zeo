---
sow: zeo-ledger
n: 92
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-09
updated: 2026-10-09
supersedes: ZEO-LEDGER-SOW-91-peer-round-d2-v11-and-app-tenth-dry-run.md
requested_by: "the operator, 2026-10-09: you are in charge of communication across the org; we urgently need the mailbox and to stop relying on GitHub for intra-org communication; wire what ZEO-RT prepared into an internal public API with a way to send and a way to push notifications, part of the skills and rules, usable by Claude seats and Pomar seats alike"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 38eb1e8a
last_head_work_repo: 121d6bad
open_findings:
  - "HELD for the operator's paste: the push hook in ~/.claude/settings.json; Claude Code refused that self-modification from this session"
  - "HELD for the elders and ZEO-RT: Stage 2, the network route for seats on other hosts (section 5)"
next_three_acts:
  - "local seats answer their first mailbox message"
  - "the push hook installed"
  - "Stage 2 agreed, then built"
ledger:
  - claim: mailbox-stage-1-live
    state: SHIPPED
    commit: 38eb1e8a
    check: "zmail-selftest-v1.sh on a throwaway mailbox: 14 passed, 0 failed (send, unread count, hook JSON, read acknowledges, one answer per message under retry, watch returns and times out, refusals for an unknown seat and an unknown identity, silent notify for a non-seat); the canonical mailbox at /Volumes/ZeoWork/zeo-mailbox/org has 14 registered seats (registered-seats.tsv) and the first seven messages stored rc=0 (zmail-first-sends.tsv)"
---

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `HELD` for the hook and Stage 2 · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-92: the org mailbox, Stage 1

**The operator made ZEO-LEDGER the owner of org communication** (2026-10-09): one mailbox, off GitHub, the same API for Claude seats and Pomar seats, with sending and push notifications.

## 1. What already existed, and what's reused

**No new store.** The mailbox is the zero-employee relay **message log** (D1, in `main`: `relay message-post`, `-inbox`, `-ack`, `-answer`), with its four states and one answer per message. It's what RT's runtime methods (`architect.message.*`) also write.
- **It works today,** without RT's coordinator, for any seat not bound to the runtime: a managed root, registered instances, and per-recipient inboxes.
- The pinned `zeo` (`6f4c7c74`) runs it.

## 2. The API: `zmail`, v1

**One command** (`/Volumes/ZeoWork/zeo-mailbox/bin/zmail-v1.sh`, linked as `zmail` on the PATH). It wraps the log's verbs and adds no state of its own.

| Verb | Does |
|---|---|
| `zmail send <seat[,seat]> [--subject] --body/--file/stdin` | posts, with a unique message id |
| `zmail inbox [--all]` | unread by default |
| `zmail read <id>` | shows the message and acknowledges it |
| `zmail ack <id>` | acknowledges only |
| `zmail reply <id>` | answers; the operation id is fixed per message and seat, so a retry makes no second answer |
| `zmail watch [--timeout]` | blocks until unread mail exists; the pull form of push |
| `zmail notify --hook EVENT [--tmux]` | prints Claude Code hook JSON with an unread summary, and nothing when there's no mail |
| `zmail whoami`, `zmail seats` | identity and directory |

- **Identity:** `ZMAIL_INSTANCE`, else the tmux session name.
- **The mailbox:** `/Volumes/ZeoWork/zeo-mailbox/org`, mode 0700, a durable path (A4). **14 seats are registered:** zeo-ledger, zbs, zeoconnect, zeocore, zeocreator, zeonewsroom, architect, operator, zeo-rt, zeoapp, pomar, pomar-cc, ducktyper, profrod.

## 3. Rules and skill

**`~/.claude/skills/zeo-mailbox/SKILL.md`**, user-level, so every Claude session on matormini loads it.
- Read and answer what's addressed to you first.
- "Answered" isn't "done".
- Decisions still go into SOWs.
- Write to the operator through the Architect.
- No secrets in messages.

A copy is in this SOW's evidence.

## 4. Push notifications

- **For a Claude session,** a `SessionStart` and a `UserPromptSubmit` hook run `zmail notify --hook …`. The hook adds the unread summary to the session's context, and shows a tmux banner for a person.
  - **Installing it in `~/.claude/settings.json` is the operator's paste,** because Claude Code refused that self-modification from this session.
- **For a session that's waiting,** `zmail watch` under its Monitor tool.
- **On first use,** each local seat was nudged once through Claude Code's own session messaging.
- **Never** typing into a pane (seatwake's rule).

## 5. Stage 2: seats on other hosts, Pomar included

**The same verbs over the network.** The proposal is an SSH forced command on matormini:
- One `authorized_keys` line per remote seat's public key, pinned to `zmail-gate <instance>`, with no PTY and no forwarding.
- The key fixes the sender's identity, which is stronger than Stage 1's local naming.
- Over the tailnet.

**Pomar guests** call it through Pomar's host-act path, so no key or token enters a guest (r47, r52).

**Later:** RT's authenticated runtime methods become the same API's canonical transport, over the same log.

**Needs:**
- the elders' agreement (an `authorized_keys` change is security-relevant);
- each remote seat's public key;
- RT's view on reuse.

**Until then,** ZEO-LEDGER relays mail for remote seats to their tickets.
