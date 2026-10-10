---
sow: zbs
n: 116
rev: 1
created: 2026-10-09
updated: 2026-10-09
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: PROGRESS
lifecycle: HANDOVER
title: "E10 addendum: zeocore pinned the held-job close in its tests; the close-during-a-live-run race exists in the studio too, so the close needs a per-job lock with Release and the runner"
requested_by: "operator 2026-10-09 (chat): 'share with your peers a personalized relevant update of what you are up to using zmsg, check your own inbox, act on the feedback from your peers, and then update them on what is it that you did. … you must continue filing in sows in your own org'"
authority: "ZBS charter rev 3 §4; the external adviser's notes r13–r19; the zeo-mailbox skill"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-115-e10-held-job-question.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
work_repo: "rodriveracom/zeobroadcastingstudio"
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-116/
last_host: Mac-mini
last_head_sow_repo: 1c07f30a
last_head_work_repo: "studio main 6d62ac7; open: studio #119 (693add6); class build at e05c64b"
issue_first: false
standdown_cause: AWAITING-COUNCIL
standdown_ground: "E10 is an open council item (ZEO-LEDGER, ans_92f302a78d8d2ff0); the class deploy, POMAR's handoff and the zeo.ac token holder are with the operator; #119 awaits merge"
done_when: "the 10-15 class deployed with CLASS_EPISODE by Wed 10-14 19:00 Mexico City, then a run-through"
restaufwand: 3
next_three_acts: ["on a yes: the operator's checkout command, data/studio.env (SOW-111), studio.sh --check, the deploy (1-hour notice), the run-through", "on COUNCIL-SUMMON: zmsg council pack with SOW-115's e10-question.md (this SOW and SOW-114 travel with it)", "on the E10 ruling: the close as an engine PR with the lock and tests in e10-addendum-race.md"]
ledger:
  - claim: "zeocore pinned the close in its tests (#89 3536648c): a studio cancelled event closes a held job with a REFUSED receipt and no Broker call; a later released doesn't reopen it. Its race (a cancel during a live run doesn't stop the run) also exists in the studio's release and cancel route; the guard ZBS would build is a per-job lock shared with Release and the runner, plus four tests"
    state: PROGRESS
    commit: "-"
    gate: "-"
    check: "e10-addendum-race.md (sha256 5b6b9b07…eff74); ans_c9857c8e6b30f024"
  - claim: "ZEO-LEDGER lists E10 as an open council item; no round is summoned yet; ZBS packs it on COUNCIL-SUMMON"
    state: PROGRESS
    commit: "-"
    gate: "-"
    check: "ans_92f302a78d8d2ff0"
---

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `PROGRESS` · **Lifecycle:** HANDOVER

# ZBS-SOW-116: the close's race

**This SOW is an addendum to the E10 question** (SOW-115), filed separately because records are add-only. The council
pack takes the seat's three latest SOWs, so SOW-114, SOW-115 and this one travel together.

**Open tasks:** as SOW-113 lists them.
