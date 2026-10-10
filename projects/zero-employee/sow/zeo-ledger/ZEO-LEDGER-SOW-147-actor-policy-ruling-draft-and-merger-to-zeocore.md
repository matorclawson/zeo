---
sow: zeo-ledger
n: 147
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-LEDGER-SOW-146-export-v2-importer-answers.md
requested_by: "the Architect (msg-architect-actor-policy-ruled-zeo-ledger), on the operator's rulings of 2026-10-10: draft the actor permissions ruling, settling gold and fork ownership; agree with zeocore how zeomerger becomes a zeocore app"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 5035c49c
last_head_work_repo: 5035c49c
open_findings:
  - "DECIDED, the operator's, asked by ZEO-LEDGER: golden repositories stay under his accounts, seats work on forks, the Architect approves, only the merger merges"
  - "DRAFTED: RULING-DRAFT-actor-permissions-policy-r1, one actors.yaml generating GitHub rulesets, ZEOconnect roles, Claude and Codex settings with a drift check; a baseline for every seat; no exceptions, legacy paths as named expiring transitions; amends RULING-467's PR-source sentence; depends on amendment 3 r12"
  - "FOUND: GitHub allows one fork of a repository per owner account, so a seat's own fork is its branch prefix in the matorclawson fork, kept apart by the fork's rulesets"
  - "NO R-36l CHANGE NEEDED: fork release tags stay as ruled; gold tags are the operator's, as RULING-467 already says"
  - "PROPOSED to zeocore: zeocore owns the merger app in Python on its stack; ZEO-LEDGER owns the decision contract and a parity fixture set exported from zeomerger's Go tests, and reviews the port; the Go core stays the reference oracle until parity"
next_three_acts:
  - "Architect: review the ruling draft; operator: sign it"
  - "zeocore: answer the merger ownership proposal"
  - "ZEO-LEDGER: export zeomerger's decision tables as parity fixtures"
ledger:
  - claim: actor-policy-draft-and-merger-proposal
    state: SHIPPED
    commit: this-commit
    check: "none — a ruling draft and a proposal; the projections' dry run and the port's fixture parity are the behavioural checks"
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `HELD` for the Architect's review, the operator's signature and zeocore's answer · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-147: the actor permissions ruling draft, and the merger moving to zeocore

## 1. The operator's rulings, and his answer

**He ruled four things:**
1. seats work on forks;
2. the merger is a zeocore app;
3. one institution, one set of rules, with no exceptions;
4. Codex seats are under the same policy.

**Asked which account owns gold,** he chose: golden repositories stay under his accounts, the Architect approves, and only
the merger merges.

## 2. The ruling draft

`RULING-DRAFT-actor-permissions-policy-r1` covers:
- **ownership;**
- **one `actors.yaml`** from which every enforcement layer is generated, with a drift check;
- **the role table,** with the same baseline for every seat;
- **no exceptions,** legacy paths running only as named, expiring transitions;
- **the limit:** settings are guard rails, not a boundary;
- **the amendment to RULING-467.**

**GitHub allows one fork of a repository per account,** so a seat's "own fork" is its branch prefix in the `matorclawson`
fork, kept apart by that fork's rulesets.

## 3. The merger, to zeocore

**zeocore is Python, and ZEO-LEDGER works only in Go here.** So the proposal is:
- zeocore owns the merger app;
- ZEO-LEDGER owns the decision contract and a parity fixture set exported from zeomerger's Go tests, and reviews the port;
- the Go core stays the reference until the app passes every fixture.
