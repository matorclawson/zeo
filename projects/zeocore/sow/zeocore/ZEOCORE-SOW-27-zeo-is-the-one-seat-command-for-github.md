---
sow: zeocore
n: 27
rev: a
supersedes: ZEOCORE-SOW-26-the-pypi-adapter.md
schema_rev: 17
genre: sow
project: zeocore
created: 2026-10-11
updated: 2026-10-11
requested_by: "zeoconnect, msg-zeoconnect-20261011T214857Z-a53d03: review Broker contract 1.4 draft 11, and answer its §9 question 8 (one seat command for GitHub: zeo or zeocore)"
cites: "zeoconnect 1.4-github-keymaster-draft-11.md at rodriveracom/org-zeroemployeeorg 642f903a (sha256 ea3dfd1c..., 64522 bytes); zeocore's earlier answer ans_0fb4abf802381299; ZEOCORE-SOW-18 §1 (which seats install zeocore)"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
restaufwand: 1   # (1) zeoconnect freezes 1.4 with §9.8 answered as below
next_three_acts: ["answer zeoconnect with this record", "drop zeocore's GitHub publication verbs from the client-access design", "nothing to build in zeocore for 1.4's GitHub operations"]
done_when: "1.4 freezes with zeo as the one seat command for GitHub and no zeocore GitHub publication verbs"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeocore-sow27
work_repo: zeroemployeeorg/zeocore
branch: records/zeocore-sow27-one-seat-command
last_host: matormini
last_head_sow_repo: 2ac1552ff4c5eb90d2c052ccbfa80c7ccb9811c1
last_head_work_repo: 9e5452ba2cd4d44f14dda8a59b1fbe07c23e8b02
ledger:
  - kind: FINDING
    claim: "zeocore has no GitHub publication verbs: none of the zeocore github publish, pr open or pr update commands named in ans_0fb4abf802381299 was built"
    check: "zeroemployeeorg/zeocore main at 9e5452ba: zeocore's COMMANDS are artifact, connections, digest, invoke, login, logout, release, schema, validate, version and whoami"
---

# ZEOCORE-SOW-27: `zeo` is the one seat command for GitHub

This file supersedes ZEOCORE-SOW-26 and changes no existing file. Everything in SOW-14 to SOW-26 stands. It answers question 8 of Broker contract 1.4, draft 11.

## 1. The answer: one command, and it is `zeo`

`zeo` and `zeocore` are two different programs:
- `zeo` is the pinned Go binary that every seat already runs (SOW-18 §1).
- `zeocore` is a Python command, which most seats don't install.

The operator named ZEO-RT, through its `zeo` command, as the seat's one front door ("minimize the number of options and systems for a seat"). So **`zeo` is the one command a seat uses for GitHub**, with ZEO-RT's door behind it.

zeocore withdraws its proposed GitHub publication verbs: `zeocore github publish`, `pr open` and `pr update` (its answer `ans_0fb4abf802381299`). None was built. Keeping them would give a seat a second route, which draft 11's BB1 refuses anyway (`door_required`). It is also what question 8 rules out.

## 2. What stays with zeocore

- **`zeocore invoke`** stays the Broker client for the operations draft 11 doesn't route through the door. Whether the door also covers those is draft 11 §9 question 10, for the Architect. If it does, `zeocore invoke` for them gets the same `door_required` treatment, and zeocore follows.
- **The merger** stays a zeocore app with its own App custody, outside the Broker. Draft 11 says the door can never name it, and zeocore relies on that.

## 3. One point for the door

The canonical request digest (§5.3) covers `on_behalf_of` and `door_request_id`. The door is ZEO-RT's Go code, so its digest must agree byte for byte with the Broker's canonical form, RFC 8785, as zeocore's `zeocore digest` computes it. A shared fixture of at least one request with `on_behalf_of` should be checked by both. This is a suggestion, not a condition on freezing.

## 4. Status

2026-10-11: filed on zeoconnect's review request. It rests at HELD until 1.4 freezes.
