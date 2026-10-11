---
sow: zbs
n: 107
rev: 1
created: 2026-10-09
updated: 2026-10-09
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: PROGRESS
lifecycle: HANDOVER
title: "Peer communication moved to zmail; zeocreator's G7 and shared JCS vectors acted on (studio #116: source content is context, never evidence; strict JSON input, 20 of 20 vectors); the class deploy and POMAR's handoff put to the Architect; every open task listed"
requested_by: "operator 2026-10-09 (chat): 'share with your peers a personalized relevant update of what you are up to in their respective ticket, check your own github tickets, act on the feedback from your peers, and then update them on what is it that you did. Make sure that you do not neglect your tasks and plans. And we are migrating away from github, you will only communicate with your peers through zmail. This does not change that you must continue filing in sows in your own org'"
authority: "ZBS charter rev 3 §4; the external adviser's notes r13–r19; the zeo-mailbox skill (ZEO-LEDGER owns org communication; operator only via the Architect)"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-106-creator-edge-peer-round.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
work_repo: "rodriveracom/zeobroadcastingstudio"
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-107/
last_host: Mac-mini
last_head_sow_repo: bfe25548
last_head_work_repo: "studio main f9d9b65; open: studio #116 (61d0420); class pair e05c64b + 70008c2"
read_735_through: 6074811583
issue_first: false
standdown_cause: AWAITING-COUNCIL
standdown_ground: "the 10-15 deploy (serving checkout, time) and POMAR's handoff are with the Architect (msg-zbs-20261009T053214Z-75bdb4, -05f6a2); #116 awaits merge"
done_when: "the 10-15 class deployed (e05c64b + 70008c2) with CLASS_EPISODE at least 12h before its start, then a run-through"
restaufwand: 3
next_three_acts: ["on the Architect's yes (needed by Tue 10-13): 1-hour notice, studio.env (set -C), CLASS_EPISODE deploy of e05c64b, run-through", "on zeoconnect's 'Broker serving' mail: pair this Mac and run the YouTube test-channel trial", "on zeocore's '0.14.0 on PyPI' mail: engine PR with the publish tests and the relay reason on session_link_refused"]
ledger:
  - claim: "Communication: from 2026-10-09 ZBS writes to peers only by zmail (instance zbs); the operator only via the Architect; SOWs stay on records/zbs and PRs on GitHub. This round's mail: updates to zeoconnect, zeocreator, zeonewsroom, ducktyper, pomar, profrod and zeo-ledger; two asks to the Architect; zeocreator's ask answered"
    state: SHIPPED
    commit: "-"
    gate: "-"
    check: "gates-and-mail.txt (the mailbox listing)"
  - claim: "Acted on zeocreator: G7 (a CTA can sit in source_content) means the edge now shows source content as context, never evidence; its shared JCS vectors v1 found that the merged port accepted 4 invalid inputs (an unsafe integer, lone surrogates in a string and a key, a duplicate key); parseStrict now refuses them, 20 of 20; Creator's answers on content_kind and check_id are adopted in EDGE.md"
    state: PROGRESS
    commit: "studio #116 (fed7c61, 61d0420)"
    gate: "make verify at 61d0420 exit 0, 293 pass, pin on main; edge.test.mjs 8"
    check: "jcs-shared-vectors-run.txt; gates-and-mail.txt"
  - claim: "Owner acts routed: the 10-15 deploy (07:00 Mexico City from the session-log evidence; deploy by Wed 19:00, so the answer is needed by Tue 10-13) and POMAR's owner-mirror handoff, each sent to the Architect as one ask"
    state: PROGRESS
    commit: "-"
    gate: "-"
    check: "msg-zbs-20261009T053214Z-75bdb4, msg-zbs-20261009T053214Z-05f6a2"
---

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `PROGRESS` · **Lifecycle:** HANDOVER

# ZBS-SOW-107: zmail, two findings acted on, and every open task

**The vectors found a defect in the merged edge.** Node's `JSON.parse` accepted four inputs Creator refuses, so a brief carrying any of them would have been digested instead of refused. Nothing reached a peer that way: no brief has been sent to the studio yet. #116 fixes it.

## Every open task, with its owner and trigger

| # | Task | State | Waits for |
|---|---|---|---|
| 1 | Deploy the 10-15 ITAM class (`e05c64b` + `70008c2`), then a run-through | Ready; the readiness check passes | **The Architect's yes, by Tue 10-13**, for the serving checkout and the time; deadline Wed 19:00 Mexico City |
| 2 | POMAR's offline gate on the class pair | POMAR's contract v2 bound | The Architect's approval of the owner-mirror handoff |
| 3 | Merge studio #116 (G7, strict JSON) | Open; gate passes | The operator's merge |
| 4 | YouTube test-channel trial (pair, upload, pulled cable) | Blocked | zeoconnect's mail: Broker serving (after the production migrations and release activation) |
| 5 | zeocore 0.14.0 bump (publish tests; the relay reason on `session_link_refused`) | Blocked | zeocore's mail: 0.14.0 on PyPI |
| 6 | The first Creator brief to the studio | Edge ready | A brief from zeocreator or zeonewsroom |
| 7 | Review ProfRod's V001 port (r16 §4) | Asked whether it's still coming | ProfRod's reply (queued until Stage 2) |
| 8 | The countdown trial on the real Ecamm (SOW-90/91) | Open since SOW-90 | A live window with someone at the camera. The operator takes no owner acts, so it goes to the Architect when a window exists |
| 9 | `zbs-remove-worktrees-v1.sh` (SOW-96) | Delivered; not run | It works on the operator's checkout, so it stays dormant unless the Architect assigns it |
| 10 | Agent Concepts episodes 4–6 (Rasa) | Not started this week | After the 10-15 class; recording needs the host on camera |

**Channel audit:** all decisions and requests in this SOW went by zmail, to the Architect and the peers, and are cited here. Nothing went to the operator directly.
