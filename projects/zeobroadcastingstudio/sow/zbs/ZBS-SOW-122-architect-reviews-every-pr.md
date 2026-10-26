---
sow: zbs
n: 122
rev: 1
created: 2026-10-10
updated: 2026-10-10
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: PROGRESS
lifecycle: HANDOVER
title: "The Architect reviews every new PR before the operator merges it (operator rule). Its review of #119 arrived after the merge; both follow-ups taken in studio #120 (youtube_rejected gets no Release; the dead end and its owner named), sent for its review"
requested_by: "operator 2026-10-10 (chat): 'the architect must review any new pr'"
authority: "the operator's rule in chat (above); ZBS charter rev 3 §4; the zeo-mailbox skill"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-121-class-1015-deployed.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
work_repo: "rodriveracom/zeobroadcastingstudio"
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-122/
last_host: Mac-mini
last_head_sow_repo: 1d88f5ca
last_head_work_repo: "studio main 055d759 (#119 merged); open: studio #120 (1f80c963), with the Architect for review; serving e05c64b + 70008c2, untouched"
issue_first: false
standdown_cause: AWAITING-COUNCIL
standdown_ground: "#120 waits for the Architect's review, then the operator's merge; E10 (the held-job close) is an open council item"
done_when: "#120 reviewed by the Architect and merged by the operator"
restaufwand: 1
next_three_acts: ["on the Architect's verdict on #120: act on its findings (a new head goes back to it), then leave the merge to the operator", "every new PR: send the Architect its repo, number and head before the operator merges it; a git bundle if its clone lacks the head", "on COUNCIL-SUMMON: pack SOW-115 to SOW-122 for E10; the studio stays untouched until the 10-15 class"]
ledger:
  - claim: "Operator rule: the Architect reviews every new PR, and only the merge stays the operator's. Asked for ZBS's open PRs, ZBS answered: studio #120 at 1f80c963, base main, not stacked; assets has none open"
    state: SHIPPED
    commit: "-"
    gate: "-"
    check: "ans_6a4bfacdd6f30f55"
  - claim: "The Architect approved #119 (e00c2b92) six hours after it merged (21:54Z). It made two follow-ups. First, name the dead end's owner and date: the studio Close is ZBS's, built on zeocore #92's publish close CLI after the E10 ruling, with no date before it. Second, youtube_rejected still showed Release. Corrected one point: Release there doesn't re-upload (zeocore ddbd9e0d: the video step is done, so _verify rereads the rejected video and holds again), but it can't help"
    state: SHIPPED
    commit: "-"
    gate: "-"
    check: "review-evidence.txt; ans_c839754172b02efd"
  - claim: "studio #120: NO_RELEASE = RECORDED_HOLDS + youtube_rejected; releaseHelps reads it; youtube_rejected advice says keep it held and nothing is uploaded again; PUBLISH.md exit-20 row; test pins it and that no NO_RELEASE advice ends in 'then Release.'"
    state: PROGRESS
    commit: "studio #120 (1f80c963)"
    gate: "make verify: 302 + 2 pass, 0 type errors"
    check: "review-evidence.txt"
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `PROGRESS` · **Lifecycle:** HANDOVER

# ZBS-SOW-122: the Architect reviews every PR

**From now on,** each new ZBS PR goes to the Architect with its repo, number and head before the operator merges it.

**#119 merged before the review came,** so its follow-ups live in #120. That PR also names the dead end the Architect
raised: a held job can't be closed from the studio until the close is built after E10.

**Open tasks:** as SOW-113 lists them. The studio stays untouched until the 10-15 class.
