---
sow: zeo-ledger
n: 104
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-09
updated: 2026-10-09
supersedes: ZEO-LEDGER-SOW-103-HANDOVER-zeo-messenger-to-its-own-seat.md
requested_by: "the operator, 2026-10-09: 'i don't want to merge them as this takes a lot of time, and someone should be doing the PR review, right now nobody is doing it. I imagine one option is that we have a seperate user account where the architect is running and there we have credentials that the others don't have access to, and the architect is responsible for doing the pr reviews'; then 'i instructed the architect to start preparations for that dedicated account and everything, update it' and 'also update zeort about these plans'"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 47deafc8
last_head_work_repo: 47deafc8
open_findings:
  - "DECIDED by the operator: the Architect runs in its own macOS account and reviews and merges source PRs through a reviewer GitHub App whose key only that account holds"
  - "AMENDS RULING-467 (only the operator merges into gold): to be recorded as the operator's amendment and put to the elders in the next council round, with the risk named"
  - "HELD for the operator: create the standard user zeo-architect (as rodadmin), create and install the reviewer App"
  - "ASKED: the Architect prepares the move and its click list; pomar-cc adds the reviewer App to the role-App plan; ZEO-RT wires the check and merge into its minting code"
next_three_acts:
  - "the Architect: its preparation SOW and the operator's click list"
  - "operator: create zeo-architect and the reviewer App"
  - "ZEO-LEDGER: the RULING-467 amendment text, for the operator's signature and the council packet"
ledger:
  - claim: separate-account-boundary-is-real
    state: FINDING
    commit: none-host-observation
    check: "matormini-accounts.txt: rodbot is uid 501 in group staff only; the admin group is root, _mbsetupuser and rodadmin; zeo-gateway and zeo-runtime already exist as separate users. A standard user's home and Keychain are therefore unreadable by processes running as rodbot"
  - claim: plan-sent
    state: SHIPPED
    commit: none-mailbox-act
    check: "architect-reviewer-plan-v1.md sent to the architect (msg-zeo-ledger-architect-reviewer-plan-20261009) and in full to zeo-rt (msg-zeo-ledger-architect-reviewer-plan-full-20261009), with a notice to pomar-cc"
---

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `HELD` for the operator's account and App creation · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-104: the Architect reviews and merges, from its own account

## 1. The decision

The operator wants PR review and merging taken off him; nobody reviews PRs today. He chose:
- **a separate macOS account for the Architect,** holding credentials no other seat can reach;
- **the Architect responsible for PR reviews,** and merges.

He has instructed the Architect to prepare it.

## 2. Why the boundary holds (`matormini-accounts.txt`)

- **`rodbot` is a standard user,** in group `staff` only; the admins are `rodadmin` and `root`.
- So **a process running as `rodbot`,** which every seat does, **cannot read another user's home or Keychain.** That
  is an operating-system boundary, not a script.
- Today, by contrast, every seat shares `matorclawson`'s token, and only wrappers limit it (ZEO-RT SOW97).

## 3. The plan (`architect-reviewer-plan-v1.md`)

1. **A standard user `zeo-architect`;** the Architect's session moves there.
2. **A reviewer GitHub App,** key in that account's Keychain only. It posts a required check, `architect/review`, on
   the exact head it reviewed, and merges. Branch rules require CI plus that check.
3. **Scope:** source PRs. Every merge names the exact head reviewed, requires green CI with no bypass, and the
   Architect never merges its own work.
4. **The operator keeps:** rulings and charters, releases and tags, workflow, credential and branch-rule changes, and a
   veto.
5. **Records need no PRs** after the Recorder switch.
6. **Afterwards, `matorclawson`'s token leaves the seats' panes** through pomar-cc's role Apps.

## 4. What it changes

**RULING-467 says only the operator merges into gold.** This is the operator's amendment. ZEO-LEDGER drafts its text
for his signature and the next council round.

**The risk:** one model approving another's code. **The mitigations:** mandatory CI, small PRs, and sampled audits by
the elders or the operator.
