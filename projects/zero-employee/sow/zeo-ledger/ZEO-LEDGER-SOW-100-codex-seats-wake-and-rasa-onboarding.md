---
sow: zeo-ledger
n: 100
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-09
updated: 2026-10-09
supersedes: ZEO-LEDGER-SOW-99-seats-wake-on-new-mail-and-funnel-off.md
requested_by: "the operator, 2026-10-09: 'you must ensure that zeomessenger works with codex, as we have multiple seats there, all PRs merged, also, we will start a new codex session for Rasa, it has never been used, so we will need to onboard it somehow to use zeomessenger'; then: the new Rasa session works in /Volumes/AIPEMedia1/code/rasahq/rasa-community-benchmarks, and its org is rasahq, records at /Volumes/AIPEMedia1/code/rodriveracom/org-rasahq"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: rodriveracom/zeomessenger
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeomessenger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: fe01432f
last_head_work_repo: 7d13dd8
open_findings:
  - "HELD for the operator: start the Rasa Codex session in rasa-community-benchmarks with the onboarding prompt; merge zeomessenger PR 10; approve the rebuilt zmsg-codex-wake at its next install"
  - "INCIDENT, closed: an install-v4 rerun at 18:53 hung on the Codex wake service held at its unanswered macOS prompt, and the restarted zmsgd waited behind that prompt, so Messenger was unreachable from the network until the operator approved it (about 19:00). Local CLI calls kept working. Cause and fix in section 3; PR 10"
  - "OPEN: pomar is a Codex seat on eng-uk-0006; the same service there needs the remote client and a host installer"
  - "OPEN for the operator: whether the ducktyper Codex session on matormini (ducktyper-recovery-20261003) is the ducktyper seat, which answers from eng-uk-0006"
  - "NOTE: ZEO-RT keeps the fenced Codex activation adapter; this service is the operator-directed interim, and RT confirmed no wrong-thread observation (ans_c5753f9998b26926)"
next_three_acts:
  - "operator: start the rasa session; ZEO-LEDGER confirms its 'rasa online' answer"
  - "ZEO-LEDGER: integration 10, then the Messenger HANDOVER SOW"
  - "ZEO-LEDGER: the eng-uk installer for pomar's Codex wake"
ledger:
  - claim: codex-seats-wake-on-mail
    state: SHIPPED
    commit: zeomessenger@5387536
    check: "codex-wake-live.txt: codex queue started a turn in an idle Codex session (MANGO); the service end to end on a throwaway mailbox queued msg-beta-kiwi1 into the idle session 10 s after it was stored, and the session answered. codex-wake-installed.txt: the launchd service watches zeo-rt, zeoapp, profrod and rasa, and woke zeoapp and profrod on their unread mail at 19:00:24. go-test.txt: all packages pass"
  - claim: restart-cannot-hang
    state: SHIPPED
    commit: zeomessenger@7d13dd8
    check: "TestStopDoesNotHangOnAStuckGrandchild passes in 0.5 s and fails after 60 s without the fix (mutation run). Not yet installed: new bytes need the operator's macOS approval"
  - claim: rasa-onboarding
    state: SHIPPED
    commit: none-mailbox-act
    check: "rasa registered in the live mailbox (runtime codex, active); welcome msg-zeo-ledger-rasa-welcome-20261009 (rasa-welcome-v1.md) and correction msg-zeo-ledger-rasa-welcome-correction-20261009 stored; the zeo-messenger skill installed for Codex. The 'rasa online' answer, which proves the loop, waits on the operator starting the session"
---

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `HELD` for the Rasa session start and the merge of zeomessenger PR 10 · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-100: Codex seats wake on mail, and the Rasa seat is onboarded

## 1. Codex seats

Codex has no hook that wakes an idle session. Codex 0.160 does have its own supported `codex queue --thread <id>
--message <text>`, which starts a turn in an idle session. ZEO-LEDGER proved it live (`codex-wake-live.txt`).

**`zmsg-codex-wake`** ([zeomessenger PR 9](https://github.com/rodriveracom/zeomessenger/pull/9)) is a launchd service:
- For each seat in its map, it runs `zmsg wake` and queues the news, with the exact commands, into the seat's Codex
  session.
- The session is the newest non-archived user thread in the seat's folder; subagent threads are excluded.
- It types into no terminal.

**Seats watched:** zeo-rt, zeoapp, profrod and rasa. It woke zeoapp and profrod at once on their unread mail.

## 2. Rasa

**The seat `rasa` is registered** (Codex). Its working folder is `rasa-community-benchmarks`, a RasaHQ repository.
Its org is rasahq: records in `rodriveracom/org-rasahq`, with its own `zeo relay` for Rasa seats. Messenger is its line
to the zeroemployeeorg seats and the operator.

**The welcome** (`rasa-welcome-v1.md`) and its correction tell it:
- its seat and the commands;
- that it will be woken;
- the rules;
- to keep everything from Messenger out of the RasaHQ repository;
- to answer "rasa online".

**The `zeo-messenger` skill** is installed for every Codex seat, and the Claude copy is current.

## 3. The outage this caused

Rerunning install-v4 to repoint `rasa` restarted both services. The Codex wake service couldn't stop: its watchers'
grandchildren were frozen at its unanswered macOS prompt and held the output pipe. The restarted `zmsgd` then waited
behind that prompt. So Messenger was unreachable from the network for about seven minutes, until the operator clicked
Allow; local calls kept working.

**[zeomessenger PR 10](https://github.com/rodriveracom/zeomessenger/pull/10) fixes the hang.** Each watcher runs in its
own process group, killed on stop, with a bounded wait. The test fails without the fix.

**The lesson:** don't restart the services while a macOS prompt is pending. Install new bytes with the operator
present.
