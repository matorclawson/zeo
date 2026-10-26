---
sow: zbs
n: 124
rev: 1
created: 2026-10-10
updated: 2026-10-10
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: PROGRESS
lifecycle: HANDOVER
title: "Progress not yet in main: scanned every ZBS clone. The only piece was the run-through's page check from the 10-15 deploy, now studio #121 (scripts/deploy/pages-check.mjs + RUNTHROUGH.md). The Architect approved it with a doc note, and the note's new head is back with it for review. zeocore #92 now closes youtube_rejected too"
requested_by: "operator 2026-10-10 (chat): 'open PRs for any progress that has not been yet included and inform the architect about it for review and approval'"
authority: "the operator's request in chat (above); the operator's rule that the Architect reviews every new PR (ZBS-SOW-122); r17"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-123-pr120-reviewed-merged.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
work_repo: "rodriveracom/zeobroadcastingstudio"
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-124/
last_host: Mac-mini
last_head_sow_repo: c0e71bce
last_head_work_repo: "studio main 5871f28c; open: studio #121 (9d78d063), with the Architect for re-review; serving e05c64b + 70008c2, untouched"
issue_first: false
standdown_cause: AWAITING-COUNCIL
standdown_ground: "#121 waits for the Architect's re-review, then the operator's merge; the held-job close waits for E10 (#787) and zeocore #92's release"
done_when: "#121 approved by the Architect at its final head and merged by the operator"
restaufwand: 1
next_three_acts: ["on the Architect's verdict on 9d78d063: nothing more if approved; any finding becomes a new head and a new bundle", "after E10 and zeocore #92's release: the studio Close for refused_in_zeoconnect, provider_refused and youtube_rejected (a legacy youtube_rejected hold has no typed step: Release once, then Close), as a PR under review", "the studio stays untouched until the 10-15 class"]
ledger:
  - claim: "Scanned every ZBS clone of the studio and the assets for unpushed branches and uncommitted changes. Three old branches are already in main by patch (git cherry '-'). One assets clone holds a deliberate guard-test fixture. Nothing else was unmerged"
    state: SHIPPED
    commit: "-"
    gate: "-"
    check: "round-evidence.txt"
  - claim: "studio #121: the page half of the r17 run-through, from SOW-121's scratch script. It is read-only. It fails on a non-200, a page error or a failed request, and ignores only /favicon.ico. It comes with a test and docs/deploy/RUNTHROUGH.md. Run once against the live studio: four pages ok. The Architect approved 6ea13f02 from the bundle; its note (the 2.5 s window) was added at 9d78d063 (doc only) and sent back for re-review with a new bundle"
    state: PROGRESS
    commit: "studio #121 (9d78d063)"
    gate: "make verify: 305 + 2 pass, 0 type errors"
    check: "round-evidence.txt; msg-zbs-zbs-review-121-6ea13f02; ans_9c0e58f181f76b34; ans_d44f50d62fa7f38a"
  - claim: "zeocore #92 (76365118, draft, held for E10) now closes youtube_rejected too. Its hold records step 'video'. Nothing is sent, and the journal keeps 'uploaded'. A hold written before the change refuses as hold_step_unknown: Release once and verify re-holds it with the step. A hold not on the closeable list refuses as hold_not_closeable. #88 (0.13.0): a CDN or edge 502/503 without the Broker header ends as upload_rejected, a local hold that Release resumes; the studio adds advice text for it at the 0.13.0 bump"
    state: SHIPPED
    commit: "-"
    gate: "-"
    check: "ans_bb30f08d270f0494; ans_8c1d8d1ad2de1648; msg-zeocore-20261010T043839Z-b9b33e"
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `PROGRESS` · **Lifecycle:** HANDOVER

# ZBS-SOW-124: what wasn't in main

**One piece of progress lived outside the repo:** the page check that proved the 10-15 deploy. It is now a tested
script, and every later run-through can use it.

**All three holds that hide Release will have a close** once E10 rules and zeocore releases #92.
