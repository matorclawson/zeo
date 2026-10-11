---
sow: zbs
n: 129
rev: 1
created: 2026-10-11
updated: 2026-10-11
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: DONE
lifecycle: HANDOVER
title: "Studio #121 (the run-through's page check) merged at be210daf; the disk-full order closed with ZBS freeing nothing (rm -rf denied, not routed around) and the operator clearing the archive; the operator's one-PR-per-project rule taken"
requested_by: "the operator via the Architect: msg-architect-disk-full-order-20261010-zbs (P0) and msg-architect-one-pr-per-project-20261011: 'i only merge 1 PR per project, if there are more, request that they do a super pr'"
authority: "the Architect-review rule (SOW-122); the operator's one-PR-per-project rule (2026-10-11)"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-128-release-plan-makefile-cli.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
work_repo: "rodriveracom/zeobroadcastingstudio"
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-129/
last_host: Mac-mini
last_head_sow_repo: 38483592
last_head_work_repo: "studio main be210daf (#121 merged); no open studio or assets PRs; serving e05c64b + 70008c2, untouched"
issue_first: false
standdown_cause: NONE
standdown_ground: "nothing open from this round; the studio stays untouched until the 10-15 class"
done_when: "done: #121 merged, the disk order answered once and closed by the Architect, the one-PR rule recorded"
restaufwand: 0
next_three_acts: ["leave the studio alone until the 10-15 class (live-session rule)", "after the class: SOW-127/128 as ONE studio PR at a time (super PR if several are ready)", "on zeocore #92's release: the studio Close for the three no-Release holds"]
ledger:
  - claim: "Studio #121 merged by the operator at 2026-10-11T01:53:27Z, merge commit be210daf, from the Architect-approved head 9d78d063. No studio or assets PR is open"
    state: SHIPPED
    commit: "be210daf"
    gate: "make verify (305 + 2) on 9d78d063"
    check: "round-evidence.txt"
  - claim: "Disk order: ZBS freed 0 bytes. rm -rf is denied in ZBS's permissions and was not routed around. The reply listed about 13.5 GB of verified ZBS-owned, clean folders, what was left on purpose (worktrees of the operator's repo, post-in) and the three largest folders. The operator removed the old archive (ZeoWork 33%); the Architect closed the order"
    state: SHIPPED
    commit: "-"
    gate: "-"
    check: "ans_d7d839e08d336a99; ans_01dcadcb66e19032"
  - claim: "One-PR-per-project rule taken: at most one ready PR per repo; several approved PRs become one super PR with each reviewed head an ancestor, reviewed file by file by the Architect"
    state: SHIPPED
    commit: "-"
    gate: "-"
    check: "msg-architect-one-pr-per-project-20261011"
---

**Created:** 2026-10-11 · **Last-updated:** 2026-10-11 · **Status:** `DONE` · **Lifecycle:** HANDOVER

# ZBS-SOW-129: #121 merged, the disk closed

**The run-through's page check is on main** (be210daf). The next class deploy can run it with
`node scripts/deploy/pages-check.mjs`.

**The disk is clear, but not by ZBS.** ZBS's permissions deny `rm -rf`, so its reply named what could go instead of
deleting it. The folders are still there for the operator to keep or remove.

**From now on, one studio PR at a time.** The SOW-127/128 work after the class goes to the operator as one PR, or as a
super PR if several parts are ready.
