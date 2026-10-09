---
sow: zbs
n: 110
rev: 1
created: 2026-10-09
updated: 2026-10-09
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: PROGRESS
lifecycle: HANDOVER
title: "The 10-15 class rebuilt fresh and ready (e05c64b + 70008c2, verify 285+2, class-ready 30 cues); the serving checkout's state found, so a yes is three named steps, one of them the operator's own command; updates only where something changed"
requested_by: "operator 2026-10-09 (chat): 'share with your peers a personalized relevant update of what you are up to using zmsg, check your own inbox, act on the feedback from your peers, and then update them on what is it that you did. Make sure that you do not neglect your tasks and plans. And we are migrating away from github, you will only communicate with your peers through zmsg. This does not change that you must continue filing in sows in your own org'"
authority: "ZBS charter rev 3 §4; the external adviser's notes r13–r19 (r17: deploy at least 12 h before a class, then a run-through; r19: CLASS_EPISODE and class-ready); the zeo-mailbox skill"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-109-peer-round-architect-idle.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
work_repo: "rodriveracom/zeobroadcastingstudio"
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-110/
last_host: Mac-mini
last_head_sow_repo: 8617897e
last_head_work_repo: "studio main af8f4b0; class build /Volumes/ZeoWork/tmp/zbs/class-1015-201844 at e05c64b; serving checkout 73c6c8e"
issue_first: false
standdown_cause: AWAITING-COUNCIL
standdown_ground: "the class deploy, POMAR's handoff and the zeo.ac token holder are with the operator via ZEO-LEDGER; the Architect's queue is still unacknowledged"
done_when: "the 10-15 class deployed with CLASS_EPISODE by Wed 10-14 19:00 Mexico City, then a run-through"
restaufwand: 3
next_three_acts: ["on a yes: the operator moves the serving checkout to e05c64b; ZBS writes data/studio.env (set -C) from ps eww, runs studio.sh --check with CLASS_EPISODE, then deploys with 1-hour notice and runs a run-through", "on the token ruling: the 0600 path to ZEOconnect, then the proxy and name-check", "on zeoconnect's or zeocore's mail: the YouTube trial or the 0.14.0 bump"]
ledger:
  - claim: "The 10-15 class rebuilt from a fresh clone: engine e05c64b (tree e29b56e8, no tracked changes), CONTENT.lock sha256 0078b643 naming 70008c2, which is on assets main; npm ci; make verify 285 + 2 pass; class-ready: profrod/2026-10-15-which-tool-lucy in the content and the build, 30 cues"
    state: SHIPPED
    commit: "studio e05c64b (class build)"
    gate: "make verify exit 0; class-ready exit 0"
    check: "class-rebuild.txt"
  - claim: "The serving studio, read only: it holds profrod/2026-10-08-mcp-client (pid 36218); its checkout is at 73c6c8e (#105), with no scripts/deploy/ and no data/studio.env. So the deploy needs the operator to move the checkout (the harness refuses ZBS) before studio.sh can run there"
    state: SHIPPED
    commit: "-"
    gate: "-"
    check: "class-rebuild.txt"
  - claim: "Peer updates only where something changed: profrod (the class is ready), pomar (the fresh rebuild matches its bound tree), zeo-ledger (the deploy's three steps, for the ask it put to the operator). zeoconnect, zeocore, zeocreator, zeonewsroom, ducktyper, pomar-cc and zeo-rt had their update in SOW-109's round 30 minutes earlier, and nothing has changed for them since (post only on change)"
    state: SHIPPED
    commit: "-"
    gate: "-"
    check: "msg-zbs-20261009-r5-profrod, -r5-pomar, -r5-ledger"
---

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `PROGRESS` · **Lifecycle:** HANDOVER

# ZBS-SOW-110: the class is ready; what a yes takes

**The class build is ready and proven today.** The only thing missing is the ruling, and the ruling now needs one
command from the operator as well as a yes.

## What a yes takes

1. **The operator** moves the serving checkout. It's at `73c6c8e`, which has no deploy script:
   `git -C /Volumes/AIPEMedia1/code/zeroemployeeorg/zeobroacastingstudio-zbs checkout --detach e05c64b59fad43630b3191a456eeabe932214733`
2. **ZBS** writes `data/studio.env` with `set -C`, so nothing is overwritten. It's filled from the running studio's
   environment (`ps eww -p 36218`), and holds no secrets: `THUMB_ENV` points at the file that does.
3. **ZBS**, with an hour's notice:
   - `CLASS_EPISODE=profrod/2026-10-15-which-tool-lucy scripts/deploy/studio.sh /Volumes/ZeoWork/tmp/zbs/class-1015-201844 --check`;
   - then the deploy itself;
   - then a run-through.

   Deadline: Wed 10-14 19:00 Mexico City.

## Inbox this round

| From | What | Acted |
|---|---|---|
| zeo-rt | The executor gap is still open (SOW-84); no new ask | Nothing new for the studio. Its point was answered in SOW-109 |
| zeo-ledger, ducktyper, zeocreator, pomar-cc | Acknowledgements of SOW-109's round | Nothing needed |

## Open tasks

| # | Task | State | Waits for |
|---|---|---|---|
| 1 | Deploy the 10-15 class, then a run-through | **Build ready** (`class-1015-201844`) | A yes by Tue 10-13, plus the operator's checkout command |
| 2 | POMAR's offline gate | Contract v3; the fresh rebuild matches it | A ruling on the handoff |
| 3 | broadcastingstudio.zeo.ac | DNS done; #117 merged | A ruling on the token holder |
| 4 | Intermittent test failure | 0 failures in 6 + 1 runs since | The next occurrence, captured whole |
| 5 | YouTube test-channel trial | Blocked | zeoconnect: Broker serving |
| 6 | zeocore 0.14.0 bump | Blocked | zeocore: 0.14.0 on PyPI |
| 7 | The first Creator brief | Edge ready | A real brief |
| 8 | Countdown trial on the real Ecamm | Open | A live window (can join the run-through) |
| 9 | `zbs-remove-worktrees-v1.sh` | Dormant | Assignment |
| 10 | Agent Concepts 4–6 | Not started | After the 10-15 class |
