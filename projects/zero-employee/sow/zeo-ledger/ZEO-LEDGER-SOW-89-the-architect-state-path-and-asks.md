---
sow: zeo-ledger
n: 89
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-09
updated: 2026-10-09
supersedes: ZEO-LEDGER-SOW-88-peer-round-and-integration-8.md
requested_by: "the operator, 2026-10-09: where are we with the creation of the architect? we need the architect urgently, and you can't stop until we have our architect"
status: HELD
lifecycle: ESCALATION
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 0caf7941
last_head_work_repo: 121d6bad
open_findings:
  - "HELD for the elders: A1 to A5 in section 5, the Architect's charter and launch"
  - "HELD for ZEO-RT: the coordinator's cold start, which Stage B needs; its lifecycle runbook now has LEDGER's relay commands (section 3)"
next_three_acts:
  - "elders: A1 to A5"
  - "the named launcher: Stage A, the Architect session on matormini under charter rev c"
  - "ZEO-RT: coordinator live, then Stage B"
ledger:
  - claim: architect-pieces-in-zero-employee-main
    state: FINDING
    commit: 121d6bad
    check: "git grep on zero-employee origin/main 538adce4: cmd/zeo/architect*.go, stream_status.go and operator_act.go implement zeo architect (connect, inspect, send, reconcile, message-context and more) and zeo stream status|restart architect; internal/relay/schema.go seatTypes includes architect; the pinned zeo prints the architect usage"
  - claim: relay-commands-for-rt-sow-67
    state: FINDING
    commit: 121d6bad
    check: "internal/relay/command.go at 538adce4: case register requires --seat and --instance, runtime default codex; case retire requires --instance; internal/relay/log.go Reconcile carries a retired holder's open entries to the replacement, d612fba is an ancestor of origin/main"
---

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `HELD` for the elders · **Lifecycle:** ESCALATION · **Rev:** a

# ZEO-LEDGER-SOW-89: the Architect: where it stands, the fastest path, and what's needed

## 1. What "the Architect" is now

- **R-42c (RULING-468):** the operator's one interlocutor. It routes work to streams and brings back results.
- **R-36b, and the operator's correction of 2026-10-08** (r52, 728 6070433414): the one seat that uses `matorclawson`.
- **The operator's clarification, 2026-10-09** (728 6073790100): "Rod remains the Operator and engages only with the Architect."

**So it's one seat with both jobs.** RULING-468 had renamed the R-36b role "the fork holder". The operator's 10-08 wording uses "the architect" for it again, and charter rev c follows him. **The elders should confirm that** (A1).

## 2. Where it stands

| Piece | State | Owner |
|---|---|---|
| **Charter** | SOW-42 rev b: HELD since 2026-09-27 for the operator's marks, recommended by the elders on 09-30. **Rev c** (`ZEO-LEDGER-SOW-42-architect-charter-rev-c-one-seat.md`) puts it to the elders, per the operator's direction | elders |
| **Runtime commands** | In zero-employee `main` `538adce4`: `zeo architect` (connect, inspect, send, reconcile, message-context and more), and `zeo stream status/restart architect` | ZEO-RT |
| **Relay** | The `architect` seat type exists. `operator.sock` reaches the organisation's Architect through its named context. `architect.reconciled` is implemented, with no live call yet | ZEO-LEDGER (done) |
| **Lifecycle runbook** | ZEO-RT-SOW-67, DESIGN. Its §4 needed LEDGER's relay commands; **now supplied** (§3 below) | ZEO-RT |
| **Launcher with identity** | ZEO-RT-SOW-65, PROGRESS since 2026-09-27: `zeo stream up` for the Architect on the managed endpoint | ZEO-RT |
| **Live runtime** | **Not running.** RT's current first task is the coordinator's cold start and App's `hello` (adviser, 763 6073135033) | ZEO-RT |
| **Message context and the operator's device** | SOW-67 §6 and §8: the operator names the context and enrols a device with `architect-restart`, `session-revoke` and `message-context` | operator's act, **to be re-owned** (A4) |
| **A running Architect session** | **None.** No `architect` tmux session on matormini; no endpoint started | the launcher (A2) |

## 3. Done now: the relay commands for ZEO-RT-SOW-67 §4

These are from zero-employee `main` `538adce4`, `internal/relay/command.go`. `d612fba` is an ancestor of `main`.
- **Step 2, retire the old holder:** `zeo relay retire --root <context relay root> --instance <old-instance>`.
- **Step 3, register the new instance:** `zeo relay register --root <context relay root> --seat architect --instance <new-instance> --runtime <codex|claude> [--thread-id <session>]`. The runtime defaults to `codex`, so name it.
- **The carry-over itself:** `Reconcile` at the restart carries each open entry of the retired holder to the new instance (`log_carried_from`/`log_carried_to`). It needs no extra command.

## 4. The fastest path: two stages

- **Stage A, possible today, with no new infrastructure:**
  1. The elders adopt charter rev c.
  2. The named launcher starts a Claude Code session in tmux `architect` on matormini, loaded with the charter.
  3. The operator talks to it in its pane.
  4. It reaches seats on this host by local session messages, and remote seats by their tickets, all recorded in its own ticket.
- **Stage B, when the runtime is live:**
  1. RT's coordinator runs.
  2. The context is named.
  3. `zeo stream up architect` starts the managed endpoint.
  4. The relay instance is registered.

  Stage A's threads are carried over.

## 5. Asked of the elders (734)

| # | Question | My recommendation |
|---|---|---|
| A1 | Is the Architect one seat holding both jobs (R-42c and R-36b), per the operator's 10-08 and 10-09 words? | Yes |
| A2 | Adopt charter rev c, item by item, and Stage A. Who launches it: ZEO-RT, which owns lifecycle but has no session on matormini, or ZEO-LEDGER, which is on matormini? | Adopt; ZEO-LEDGER launches Stage A on your word; ZEO-RT owns Stage B |
| A3 | Its provider and model for Stage A, and which account's capacity it draws on | Claude Code, the same account as the matormini seats, until R-36c capacity is allocated |
| A4 | Who names the message context and enrols the device, if the operator won't act (SOW-67 §6, §8) | The Architect itself, once launched, through the operator channel under your authority. Or RT names the exact operator act once, and it's the Architect's first escalation |
| A5 | Does the golden integration (the batch PRs of R-36e) move from ZEO-LEDGER to the Architect? | Not now. ZEO-LEDGER keeps integrating; revisit at Stage B |
