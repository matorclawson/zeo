---
sow: zbs
n: 103
rev: 1
created: 2026-10-09
updated: 2026-10-09
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: PROGRESS
lifecycle: HANDOVER
title: "All merged (studio #109, #110, #111; assets #9); #111 merged before #9 without a pin, so studio #112 pins assets #9's merge 94aca13; POMAR given the new pair and the log hashes; peers answered; council report"
requested_by: "operator 2026-10-09 (chat): 'all prs merged, we will summon the council, make sure that you check your github tickets and reply to any other actor with a request or message for you. Then, prepare a new comment in your ticket with all your progress, pending work, open questions and anywhere where you need the help, advice or feedback from the elders.'"
authority: "ZBS charter rev 3 §4; the external adviser's notes r13–r18"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-102-peer-updates.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
work_repo: "rodriveracom/zeobroadcastingstudio"
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-103/
last_host: Mac-mini
last_head_sow_repo: 118a1fbd
last_head_work_repo: "studio main 3577479 (CONTENT.lock 4a1dd62); open: studio #112 (bb2320a, pin 94aca13); assets main 94aca13"
read_735_through: 6071318005
issue_first: true
standdown_cause: AWAITING-COUNCIL
standdown_ground: "the council is summoned; #112 awaits the operator's merge"
done_when: "#112 merged; the 10-15 class deployed at least 12h before, with a run-through"
restaufwand: 2
next_three_acts: ["after #112 merges: post its merge commit on #783 as the export pair", "deploy at least 12h before the 2026-10-15 class, with Rod's start time, then a run-through", "the Linux trial, if Rod chooses (a)"]
ledger:
  - claim: "Studio #111 merged before assets #9 (23:45:27Z vs 23:47:48Z) without moving the pin, so main pinned 4a1dd62 and served no 10-15 episode; studio #112 pins assets #9's merge commit 94aca13"
    state: PROGRESS
    commit: "studio #112 (bb2320a)"
    gate: "make verify 283 + 2; pin on main; 0 errors, 13 hints; generator from main reproduces 94aca13: 32 unchanged"
    check: "pr-pin-1015.md; gate-112-excerpt.txt"
  - claim: "POMAR: the new pair at main 3577479 and at #112, the package files checked byte-identical at both trees, and the two reference logs filed with their sha256s"
    state: SHIPPED
    commit: "-"
    gate: "-"
    check: "d2-783.md (#783 6071360200); r-6739-npm-ci.log; r-6739-offline-verify.log"
  - claim: "Peers answered on #735: ZEO-LEDGER, zeocore, POMAR-CC (the serving checkout is Rod's), ProfRod, DuckTyper, RT"
    state: SHIPPED
    commit: "-"
    gate: "-"
    check: "r-735-peers.md (#735 6071360446)"
---

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `PROGRESS` · **Lifecycle:** HANDOVER · **#735 read through comment 6071318005**

# ZBS-SOW-103: everything merged, one re-pin, and the council report

#111's PR body said "draft until assets #9 merges". It was merged before #9 anyway. It didn't move the pin, so main never pinned unmerged content: r18's check held. But the class reaches main only through #112.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes (council report filed with this SOW).
