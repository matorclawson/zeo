---
sow: zbs
n: 70
rev: 1
created: 2026-09-30
updated: 2026-09-30
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: HELD
lifecycle: HANDOVER
title: "Two skins, one system: every new feature in Prof Rod's register too (studio PR #60); #59 still open"
requested_by: "operator 2026-09-30 (chat): 'all merged, remember that also profrod should benefit from all these changes, these should only be two different skins for the same system'"
authority: "ZBS charter rev 3 §4; the operator's request above; elders' merge bridge R-41"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-69-motion.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio   # private
work_worktree: "/Volumes/ZeoWork/tmp/zbs/wt-ecamm (#60)"
branch: zbs/two-skins-2026-09-30
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-70/
last_host: Mac-mini
last_head_sow_repo: c21aecc8
last_head_work_repo: cf470e5
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "#59 and #60 need the operator's merge (the operator believed #59 merged; it is open); then a redeploy on the operator's go"
next_three_acts: ["Prof Rod content: callouts and maps on 14 code cards and 3 file switches (next PR)", "after the merges: R-41 on main and a redeploy", "cursor paths on screenshot cards where the narration points, both shows"]
ledger:
  - claim: "Two skins: scope tokens, skin inks, hand-drawn containers, show language, next-in-series end card"
    state: SHIPPED
    commit: cf470e5
    gate: "unit tests (next in series, locale) + browser frames on Prof Rod and Rasa + make verify at the PR head (R-41)"
    check: "exit 0, 185/185; #60 open; merges cleanly with #59"
---

**Created:** 2026-09-30 · **Last-updated:** 2026-09-30 · **Status:** `HELD` · **Lifecycle:** HANDOVER · All times UTC

# ZBS-SOW-70: two skins, one system

The operator said "all merged", but **#59 is open**; they were told. The ask: everything built today must work for Prof Rod too, as a second skin of the same system.

**The audit** (`audit.txt`) found five Rasa-only assumptions in today's features:
- hard-coded scope colours;
- hard-coded inks;
- ruled containers only;
- English-only captions;
- an end card that relied on Agent Concepts' "Next:" card.

All five are now skin-driven (#60), and the frames show both registers side by side.

**Content next:** 14 Prof Rod code cards need callouts, and 3 file switches need maps.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes.
