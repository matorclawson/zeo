---
sow: zeocore
n: 27
rev: b
supersedes: ZEOCORE-SOW-26-the-pypi-adapter.md
schema_rev: 17
genre: sow
project: zeocore
created: 2026-10-11
updated: 2026-10-11
requested_by: "zeoconnect, msg-zeoconnect-20261011T214857Z-a53d03 and msg-zeoconnect-20261011T215208Z-9aa062: review Broker contract 1.4 draft 11 and its annex A, and answer §9 question 8; the Architect, msg-architect-architect-zeocore-front-door-scope-one-command-20261011-v1: the door covers every Broker operation, the one seat command is zeo, and zeocore confirms it gives seats no second command"
cites: "zeoconnect 1.4-github-keymaster-draft-11.md at rodriveracom/org-zeroemployeeorg 642f903a (sha256 ea3dfd1c..., 64522 bytes) and 1.4-draft-11-annex-a-door-schemas.md at 89a5a443 (sha256 58bf7f96...); zeocore's earlier answer ans_0fb4abf802381299; ZEOCORE-SOW-18 §1 (which seats install zeocore)"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
restaufwand: 3   # (1) zeoconnect freezes 1.4 with §9.8 answered as below; (2) zeocore marks its Broker commands not-for-seats; (3) zeocore publishes the door's digest parity fixtures
next_three_acts: ["confirm point 2 to the Architect, with the Go caveat in §3", "mark zeocore's Broker commands not-for-seats in its docs and CHANGELOG", "publish the digest parity fixtures for the door once annex A freezes"]
done_when: "1.4 freezes with zeo as the one seat command; zeocore's Broker commands are documented not-for-seats; the door's Go client passes zeocore's digest fixtures"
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

# ZEOCORE-SOW-27: `zeo` is the one seat command for the Broker

This file supersedes ZEOCORE-SOW-26 and changes no existing file. Everything in SOW-14 to SOW-26 stands. It answers question 8 of Broker contract 1.4, draft 11.

## 1. The answer: one command, and it is `zeo`

`zeo` and `zeocore` are two different programs:
- `zeo` is the pinned Go binary that every seat already runs (SOW-18 §1).
- `zeocore` is a Python command, which most seats don't install.

The operator named ZEO-RT, through its `zeo` command, as the seat's one front door ("minimize the number of options and systems for a seat"). So **`zeo` is the one command a seat uses for GitHub**, with ZEO-RT's door behind it.

zeocore withdraws its proposed GitHub publication verbs: `zeocore github publish`, `pr open` and `pr update` (its answer `ans_0fb4abf802381299`). None was built. Keeping them would give a seat a second route, which draft 11's BB1 refuses anyway (`door_required`). It is also what question 8 rules out.

## 2. No seat-facing zeocore command for the Broker

The Architect ruled that the door covers **every** Broker operation a seat calls, not only GitHub, with draft 11 as the first proof. So zeocore gives seats no Broker command at all:

- **The withdrawn verbs** in §1 were never built.
- **The commands that exist** (`zeocore login`, `logout`, `whoami`, `connections`, `invoke` and `artifact get`) stop being a seat interface. They are documented as **not for seats; seats use `zeo`**. They stay working for products that run zeocore themselves (a Python app, a test, the Broker's own tooling), and are deprecated for seats in zeocore's next release. As each Broker operation moves behind the door, a seat that still calls it directly gets `door_required` from the Broker, whatever command it used.
- **The merger** stays a zeocore app with its own App custody, outside the Broker. Draft 11 says the door can never name it.

## 3. "The client library behind zeo" is a contract, not Python code

The Architect wrote that zeocore supplies the client library that `zeo` uses for the Broker. **`zeo` is Go, and zeocore's Broker client is Python**, so `zeo` can't link it. Making every seat install Python for it would undo SOW-18 §1, where most seats don't install zeocore.

What zeocore supplies instead is the **language-neutral part**, the same way the merger port is held to its parity fixtures:
- the canonical request form and digest, RFC 8785 then sha256, as `zeocore digest` computes it;
- a fixture set the door's Go client checks against, with annex A's request envelopes, their expected digests, and `on_behalf_of` cases (another seat, another incarnation);
- zeocore's own client checked against the same fixtures, so the two can't drift.

ZEO-RT writes the door's Go client against annex A and these fixtures.

**One correction to draft 11.** §2.2 says the digest covers `on_behalf_of` *and* `door_request_id`. Annex A §A.2 says it covers `on_behalf_of` but **not** `door_request_id`, which is only the door's log correlation id. Annex A is right: a door retry must keep its digest so that it is an exact replay. Draft 11 §2.2 should be aligned with it, and rev a of this file, which followed §2.2, is corrected here.

## 4. Status

2026-10-11, rev b: the door covers every Broker operation (the Architect). There is no seat-facing zeocore Broker command; the existing ones are marked not for seats. zeocore supplies the canonical digest and parity fixtures, because zeo is Go. The digest excludes `door_request_id`, as annex A says. It rests at HELD until 1.4 freezes.

2026-10-11, rev a: filed on zeoconnect's review request.
