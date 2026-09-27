---
sow: zbs
n: 40
rev: 1
created: 2026-09-27
updated: 2026-09-27
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: HELD
lifecycle: SELF-CORRECTION
title: "Self-correction: the 2026-09-23 Office Hours card showed Mantle's unsupported skill-level requires; studio PR #27 shows the documented precondition instead; R-41 record posted; awaiting the operator"
requested_by: "ZBS's own finding, recorded in ZBS-SOW-37 §4; next act 2 of ZBS-SOW-39"
authority: "ZBS charter rev 3 §4; elders' merge bridge R-41 as the operator relayed it (2026-09-27)"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-37-concepts-pack.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio   # private
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeobroacastingstudio-zbs
branch: zbs/fix-0923-precondition-2026-09-27
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-40/
last_host: Mac-mini
last_head_sow_repo: 8c2ae59c
last_head_work_repo: f3d4fbcd91579d16d8e7ae51db520ac39d41117d
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "PR #27 needs the operator's merge; after it, ZBS runs make verify on the new main and reports it (R-41)"
next_three_acts: ["after #27 merges: make verify on the new main, reported on the PR and #735", "post-recording work once the operator says what was recorded (SOW-39 §2)", "the Mantle runs once the .env is in place"]
ledger:
  - claim: the 2026-09-23 card shows the documented precondition
    state: SHIPPED
    commit: f3d4fbcd91579d16d8e7ae51db520ac39d41117d
    gate: "make verify"
    check: "R-41: up to date with main e930f22; make verify exit 0 in 20 s in a fresh worktree at the exact head (tail in evidence; posted on PR #27 comment 5858593363); content:lint no findings; market pass; the card's three steps rendered and looked at; every code line matches the reference pages verbatim"
---

**Created:** 2026-09-27 · **Last-updated:** 2026-09-27 · **Status:** `HELD` · **Lifecycle:** SELF-CORRECTION · All times UTC

# ZBS-SOW-40: fixing the 2026-09-23 card

**The error.** ZBS's 2026-09-23 card showed `requires:` at the root of a skill's frontmatter. Mantle's reference says it isn't supported (`reference/skill-md.md:62`). The card had followed the `skills` overview page, which says the opposite (`skills.md:55`).

**The fix** (studio PR #27 @ `f3d4fbc`):

- The card shows `precondition: customer_authenticated` and the `agent.yml` `orchestrator.preconditions` binding, verbatim from the reference.
- Its steps and notes say what the engine does: park, call `authentication`, continue.
- The episode gains an evidence entry for the two reference pages.

**R-41.** The record is posted on the PR: head, exit 0, 20 s, and the last lines.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes.
