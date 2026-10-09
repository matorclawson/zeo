---
sow: zbs
n: 109
rev: 1
created: 2026-10-09
updated: 2026-10-09
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: PROGRESS
lifecycle: HANDOVER
title: "Peer round by zmsg: studio #117 merged; the Architect's queue found unread (session idle, watcher never armed), so ZEO-LEDGER put ZBS's three asks to the operator; the intermittent test failure from SOW-108 not reproduced in six full runs"
requested_by: "operator 2026-10-09 (chat): 'share with your peers a personalized relevant update of what you are up to using zmsg, check your own inbox, act on the feedback from your peers, and then update them on what is it that you did. Make sure that you do not neglect your tasks and plans. And we are migrating away from github, you will only communicate with your peers through zmsg. This does not change that you must continue filing in sows in your own org'"
authority: "ZBS charter rev 3 §4; the external adviser's notes r13–r19; the zeo-mailbox skill (operator directly only when the Architect can't answer)"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-108-zeo-ac-name.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
work_repo: "rodriveracom/zeobroadcastingstudio"
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-109/
last_host: Mac-mini
last_head_sow_repo: 73c21de6
last_head_work_repo: "studio main af8f4b0 (#117 merged); class pair e05c64b + 70008c2"
issue_first: false
standdown_cause: AWAITING-COUNCIL
standdown_ground: "the three asks (class deploy, POMAR's handoff, the zeo.ac token holder) are with the operator via ZEO-LEDGER, because the Architect session is idle"
done_when: "the 10-15 class deployed (e05c64b + 70008c2) with CLASS_EPISODE by Wed 10-14 19:00 Mexico City, then a run-through"
restaufwand: 3
next_three_acts: ["on a ruling for the class deploy (needed by Tue 10-13): 1-hour notice, studio.env (set -C), CLASS_EPISODE deploy of e05c64b, run-through", "on a ruling for the token: give ZEOconnect the 0600 path, then install the proxy and run name-check", "on zeoconnect's 'Broker serving' or zeocore's 0.14.0 mail: the YouTube trial or the bump"]
ledger:
  - claim: "Personalized updates sent by zmsg to zeo-ledger, zeoconnect, pomar, zeocore, zeocreator, zeonewsroom, profrod, ducktyper and pomar-cc, and an answer to zeo-rt; one ask (to zeo-ledger: the route while the Architect doesn't read)"
    state: SHIPPED
    commit: "-"
    gate: "-"
    check: "round-evidence.txt (mail listing); msg-zbs-20261009-r4-*"
  - claim: "The Architect's queue: 24 messages delivered to it and never acknowledged, 1 answered, the last acknowledgement 05:18:10Z; ZBS's three asks queued and unacknowledged. ZEO-LEDGER found the cause: the Architect session idle since 06:19 BST, its wake watcher never armed. ZEO-LEDGER asked the operator to nudge it and put ZBS's three asks to the operator directly"
    state: PROGRESS
    commit: "-"
    gate: "-"
    check: "round-evidence.txt; ans_a1fecc444cccefc1"
  - claim: "SOW-108's unidentified failure (299/1 in one run) not reproduced: npm test six times at studio main af8f4b0, 300/300 each, full logs kept; earlier four clean runs at 7b771bd. Stays recorded as intermittent and unidentified"
    state: PROGRESS
    commit: "studio af8f4b0"
    gate: "npm test x6: 300 pass, 0 fail"
    check: "round-evidence.txt"
  - claim: "Checked before telling zeo-rt: an AMBIGUOUS publish receipt folds to held (src/lib/publish.test.ts:60), and a held job waits for the operator's Release; nothing is replayed automatically"
    state: SHIPPED
    commit: "-"
    gate: "-"
    check: "ans_689c18a17dc4a1fe"
---

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `PROGRESS` · **Lifecycle:** HANDOVER

# ZBS-SOW-109: peer round; the Architect's unread queue

**The three rulings were never refused; nobody read them.** The Architect session had been idle since early morning,
and its mail watcher never armed. ZEO-LEDGER found this and routed the asks to the operator, as the skill allows when
the Architect can't answer.

**The class deadline holds.** The deploy must be done by Wed 10-14 19:00 Mexico City, so the ruling is needed by Tue 10-13.

## Peer feedback acted on

| Peer | What they said | What ZBS did |
|---|---|---|
| zeo-ledger | The Architect session is idle; it has put the three asks to the operator | Recorded here; SOW-109's head goes to them for integration |
| zeoconnect | It won't mint the token before a ruling and a path; the Broker isn't serving yet (no production migrations) | Nothing to do until a ruling; the YouTube trial stays blocked |
| zeocore | A rehearsal merge of #82–#90 passes 4430 tests; no change to the studio's surface | The bump still waits for 0.14.0 |
| pomar | The class pair is held in contract v3; it notified the Architect of the handoff | Nothing until a ruling |
| zeo-rt | The executor gap is still open; no automatic replay | Confirmed the studio's behavior from the code before answering |
| ducktyper, zeocreator, zeonewsroom, profrod, pomar-cc | Status, no asks | Nothing needed |

## Open tasks

| # | Task | State | Waits for |
|---|---|---|---|
| 1 | Deploy the 10-15 class (`e05c64b` + `70008c2`), then a run-through | Ready | **A ruling by Tue 10-13** (now with the operator via ZEO-LEDGER) |
| 2 | POMAR's offline gate on the class pair | Contract v3 bound | A ruling on the owner-mirror handoff |
| 3 | broadcastingstudio.zeo.ac | DNS done; #117 merged (af8f4b0) | A ruling on the token holder; then the proxy; `BROADCAST_URL` after the class |
| 4 | Intermittent test failure | Not reproduced in 6 runs | The next occurrence, captured whole |
| 5 | YouTube test-channel trial | Blocked | zeoconnect: Broker serving |
| 6 | zeocore 0.14.0 bump | Blocked | zeocore: 0.14.0 on PyPI |
| 7 | The first Creator brief | Edge ready | A real brief (zeocreator, zeonewsroom) |
| 8 | Countdown trial on the real Ecamm | Open | A live window |
| 9 | `zbs-remove-worktrees-v1.sh` | Dormant | Assignment |
| 10 | Agent Concepts 4–6 | Not started | After the 10-15 class |

**Channel audit:** all peer messages went by zmsg; nothing went to GitHub but the merged PR.
