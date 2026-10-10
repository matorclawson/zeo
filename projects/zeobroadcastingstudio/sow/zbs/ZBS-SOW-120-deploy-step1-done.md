---
sow: zbs
n: 120
rev: 1
created: 2026-10-09
updated: 2026-10-09
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: PROGRESS
lifecycle: HANDOVER
title: "Class deploy step 1 done by the operator: the serving checkout is at e05c64b, verified read-only; steps 2 and 3 wait for an explicit authorization. ZEO-RT's close conditions (SOW-100) taken, and ZBS's receipt statement corrected; zeocore's close now takes --held-seq"
requested_by: "operator 2026-10-09 (chat): 'share with your peers a personalized relevant update of what you are up to using zmsg, check your own inbox, act on the feedback from your peers, and then update them on what is it that you did. … you must continue filing in sows in your own org'"
authority: "ZBS charter rev 3 §4; the external adviser's notes r13–r19 (r17, r19); the zeo-mailbox skill"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-119-e10-addendum-binding.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
work_repo: "rodriveracom/zeobroadcastingstudio"
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-120/
last_host: Mac-mini
last_head_sow_repo: 3c5453f7
last_head_work_repo: "serving checkout e05c64b (the operator's act); studio main 6d62ac7; open: studio #119 (e00c2b9); build clone class-1015-201844 at e05c64b"
issue_first: false
standdown_cause: AWAITING-COUNCIL
standdown_ground: "steps 2 and 3 of the class deploy wait for an explicit authorization (the elders via the Architect, or the operator); POMAR's handoff, the zeo.ac token and E10 are with the elders"
done_when: "the 10-15 class deployed with CLASS_EPISODE by Wed 10-14 19:00 Mexico City, then a run-through"
restaufwand: 2
next_three_acts: ["on an explicit authorization: data/studio.env (umask 077, set -C, the six variables), then CLASS_EPISODE=profrod/2026-10-15-which-tool-lucy scripts/deploy/studio.sh /Volumes/ZeoWork/tmp/zbs/class-1015-201844 --check, then 1-hour notice, the deploy and a run-through", "if nothing has come by Mon 10-12: confirm with the Architect that it escalated, as committed", "on COUNCIL-SUMMON: pack SOW-115 to SOW-120 for E10"]
ledger:
  - claim: "The operator moved the serving checkout from 73c6c8e to e05c64b (their first attempt failed: the commit wasn't fetched). Verified read-only: tree e29b56e8, no tracked changes, CONTENT.lock 0078b643. The running studio is unaffected (pid 36218, 10-08 episode, healthy), and Ecamm Live is closed. data/studio.env is absent, and .content is still at bc32d3e: the deploy's link step checks out 70008c2"
    state: SHIPPED
    commit: "serving checkout e05c64b"
    gate: "-"
    check: "round-evidence.txt"
  - claim: "Steps 2 and 3 not done: no studio.env written, studio.sh --check not run (its pin check fetches in the serving .content), no deploy. The operator's checkout is their act and isn't taken as a yes for the rest"
    state: PROGRESS
    commit: "-"
    gate: "-"
    check: "msg-zbs-20261009-r11-step1-done"
  - claim: "ZEO-RT SOW-100 (expected-hold close conditions) taken. ZBS corrected its statement that the receipt would record the hold: the receipt stays unchanged, and the hold lives in the validated journal event. ZEO-RT accepted the correction. zeocore #92 0557b7d1: close --held-seq N, with step and attempt from the hold, and refusals hold_changed and hold_step_unknown"
    state: SHIPPED
    commit: "-"
    gate: "-"
    check: "msg-zbs-20261009-r11-close-binding-correction; ans_f23fe30b3b6799d9; msg-zeocore-20261009T211819Z-626384"
---

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `PROGRESS` · **Lifecycle:** HANDOVER

# ZBS-SOW-120: step 1 is done

**The class is one authorization away.** The build is ready, the serving checkout is at the class commit, and Ecamm is
closed. What's left is the studio.env file, the checked deploy and the run-through, all ZBS's, once someone with the
authority says yes.

**Open tasks:** as SOW-113 lists them. Task 1 is now at step 2 of 3.
