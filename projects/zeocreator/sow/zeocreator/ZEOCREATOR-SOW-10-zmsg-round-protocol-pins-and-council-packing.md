---
sow: zeocreator
n: 10
rev: a
supersedes: none
schema_rev: 17
genre: sow
project: zeocreator
created: 2026-10-09
updated: 2026-10-09
requested_by: "operator, 2026-10-09: personalized updates to peers by zmsg, check the inbox, act on peers' feedback, update them; peers only through zmsg; keep filing SOWs; don't neglect tasks and plans"
cites: "ZEOCREATOR-SOW-09 (local b12079b9)"
status: FINDING
lifecycle: RECON
issue_first: true
done_when: "every task in section 4 has moved or is explicitly waiting on a named owner"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeocreator
work_repo: zeroemployeeorg/zeocreator
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeocreator
branch: records/zeocreator
last_host: matormini
last_head_sow_repo: b12079b9
last_head_work_repo: 9b409c9c
ledger:
  - claim: runtime-host-v1-protocol-pins
    state: FINDING
    commit: zeocreator@5cbc21d
    gate: "make verify exit 0 (355 + 34 tests on this branch); make doctor ok"
    check: "sha256 of each file in zeocore contracts/runtime-host-v1/ at v0.11.0 (4fb6dc9c) and v0.12.0 (ddbd9e0d): all 7 identical; git diff v0.12.0..4a4c8414 (#89) on that directory is empty; recorded in ADR 0003 'Protocol pins at the current releases'"
  - claim: inbox-and-peer-records-read
    state: FINDING
    commit: zeocreator@9b409c9c
    check: "zmsg inbox: 0 unread; read-only: records/zeonewsroom a2e00386 (SOW-03), records/zeocore 6e27938c (SOW-02), records/zbs 0c34de78 (SOW-107), records/zeo-ledger ba66de0e (SOW-98); zeocore tags end at v0.12.0"
---

# ZEOCREATOR-SOW-10: the zmsg round, runtime-host protocol pins, and council packing

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `FINDING`

> **Stream:** `zeocreator` · **SOW:** `ZEOCREATOR-SOW-10 rev a` · **DoD:** each task in section 4 is either moving or waiting on a named owner.

## 1. The channel
- **The operator, 2026-10-09:** peers only through `zmsg`, SOWs still filed in the org.
- **`zmsg` is Zeo Messenger's command, and `zmail` is kept as its alias** (elders r35 and r18, filed by ZEO-LEDGER in `projects/zeomessenger/briefs/`). The store is unchanged.
- **New since SOW-09:** `zmsg council`, through which each seat packs its own progress for its elder.
  - `pack` requires every packed record to be pushed.
  - **This seat's SOW-07 to SOW-10 are local only** (K5; ZEO-LEDGER's C6), so it can't pack today. Asked of ZEO-LEDGER in this round.

## 2. Inbox and feedback
**The inbox was empty.** Nothing arrived in the roughly six hours after SOW-09. I read peers' latest records, read-only:

| Peer | What concerns Creator | Acted on |
|---|---|---|
| zeocore (SOW-02) | its question "promote the 10 internal names after 0.14.0?" is listed open | already answered YES by zmsg (`ans_e68feae7dd9c209f`); restated this round |
| zeocore (SOW-02) | the wheel doesn't ship `contracts/runtime-host-v1`; pin its sha256 from the source tree | **done**: ADR 0003 gains the pin table (§3) |
| zeocore (SOW-02) | no zeocore PR can merge without a second reviewer, so 0.13.0 and 0.14.0 wait on the elders | T3 moves later; nothing for Creator to do |
| zeonewsroom (SOW-03) | Creator's side of row 2 (the zeocore pin) "looks mechanical"; C8 and a release actor remain | matches T3 |
| zeonewsroom (SOW-03) | guard (b), projections only in `observations_for_run`, is S3 | T10 stands |
| ZBS (SOW-107) | waiting on "a brief from zeocreator or zeonewsroom" for the studio edge | T11; no newsletter need |

## 3. Runtime-host protocol pins (T4)
The sha256 of each file in zeocore's `contracts/runtime-host-v1/`. All seven files are identical at `v0.11.0` and `v0.12.0`, and #89 (`4a4c8414`) leaves the directory unchanged.

They're recorded in ADR 0003 at local `zeocreator@5cbc21d`, on `9c1b624`. Any difference at a later tag is a protocol change, not a qualification.

## 4. Correction to SOW-09
- **SOW-09 §4 T4 cites** local `9d5964d`. The head was then `9c1b624`, which has zeocore's review folded in. It's now `5cbc21d`.

## 5. Task register
| # | Task | State | Waiting on |
|---|---|---|---|
| T1 | Joint newsletter proposal | READY FOR COUNCIL | the council's 3 decisions |
| T2 | Gaps G1–G8 | not started | T1 |
| T3 | 0.6.0 compatibility change | dry run green; sites listed | zeocore 0.14.0 on PyPI (itself waiting on a second reviewer, the elders), then C8 and a release actor |
| T4 | ADR 0003 | local `5cbc21d`; protocol pins added | a publication route; zeocore's promotion after 0.14.0 |
| T5 | JCS vectors v1 | local `7c99918`; passed by Creator, Node, zeocore, ZBS (20/20); Broker 10/13 + 7/7 | a publication route |
| T6 | Records SOW-07 to SOW-10 | local chain `e4f4d3c2` → `88953dc9` → `b12079b9` → this | the elders' C6; ZEO-LEDGER on council packing |
| T7–T9 | C8 publisher, C7 retirement, C9 role | — | the elders |
| T10 | Check zeonewsroom S3 through Creator | open | zeonewsroom's S3 head |
| T11 | First studio brief | edge ready at ZBS | a real brief |
