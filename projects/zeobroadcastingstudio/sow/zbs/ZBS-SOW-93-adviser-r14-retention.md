---
sow: zbs
n: 93
rev: 1
created: 2026-10-07
updated: 2026-10-07
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: PROGRESS
lifecycle: HANDOVER
title: "Acting on the adviser's note r14: YouTube data retention (zeocore #80, studio #101); revised Google drafts; the standing deploy window (deferred past tomorrow's class); escalation and backlog"
requested_by: "operator 2026-10-07 (chat): 'the elders have spoken' (relaying the external adviser's note r14, #735 6045087532, deciding under Rod's delegation)"
authority: "ZBS charter rev 3 §4; council rulings #735 5958383562, 5959891794 and 5964642889; the external adviser's notes r13 (6041322863) and r14 (6045087532), deciding under Rod's delegation; elders' merge bridge R-41"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-92-adviser-r13-actions.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
work_repo: "zeroemployeeorg/zeocore; rodriveracom/zeobroadcastingstudio"
work_worktree: "/Volumes/ZeoWork/tmp/zbs/zeocore-zbs, /Volumes/ZeoWork/tmp/zbs/studio-publish"
branch: "zbs/youtube-retention-2026-10-07; zbs/publish-retention-2026-10-07"
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-93/
last_host: Mac-mini
last_head_sow_repo: c15c9cd7
last_head_work_repo: "zeocore (PR #80); studio (PR #101)"
read_735_through: 6045087532
issue_first: true
standdown_cause: AWAITING-OPERATOR
standdown_ground: "zeocore #80, then studio #101, await the operator's merge; the standing deploy window's condition 2 (no class within 24 hours) is not met until after the 2026-10-08 ITAM class; zeoconnect#20 needs Rod's seat answer"
done_when: "#80 and #101 merged; #99 + #100 + #101 deployed under the standing window after the 10-08 class, with the post-deploy checks recorded; the backlog resumed in ruling 3's order"
restaufwand: 3
next_three_acts: ["after the 10-08 class: announce on #735 one hour ahead, then deploy merged main (#99, #100 and #101 if merged) under the standing window, with ZBS_PUBLISH_RUNNER=1", "phase 2 of the split: move the authoring generators to the content repository", "follow the escalation rule for zeoconnect#20 and #783 (two working days, then the stream's inbox)"]
ledger:
  - claim: "YouTube's data only in a replaceable youtube.json; the write-once files carry none; daily 'publish retain' refreshes at 20 days or deletes (29 at the latest)"
    state: PROGRESS
    commit: "zeocore PR #80"
    gate: "make verify: lint, mypy strict 791 files, import-linter 5/5; 4,302 passed, coverage 91.08%; the 3 Keychain reds as on main (#781)"
    check: "zeroemployeeorg/zeocore#80"
  - claim: "The studio reads YouTube's data only from youtube.json, shows deletions, runs retention daily; PUBLISH.md trial plan with the @rasahq question"
    state: PROGRESS
    commit: "studio PR #101"
    gate: "make verify exit 0, 274 + 2"
    check: "rodriveracom/zeobroadcastingstudio#101"
  - claim: "Revised Google drafts: retention wording, OAuth status B decided, @rasahq question"
    state: SHIPPED
    commit: "this SOW's evidence"
    gate: "r14 §1, §2: true, cited"
    check: "google-submission-drafts-r2.md"
  - claim: "Standing deploy window first use deferred: condition 2 (no class within 24 hours) fails until after the 10-08 ITAM class (episode profrod/2026-10-08-mcp-client, class sheet CLASS-ITAM-2026-10-08)"
    state: PROGRESS
    commit: "-"
    gate: "r14 standing window, condition 2"
    check: "this SOW"
---

**Created:** 2026-10-07 · **Last-updated:** 2026-10-07 · **Status:** `PROGRESS` · **Lifecycle:** HANDOVER · All times UTC · **#735 read through comment 6045087532**

# ZBS-SOW-93: acting on the adviser's note r14

| r14 | Decision | ZBS's act |
|---|---|---|
| §1 | Refresh YouTube's fields within 30 days, delete them if that fails, keep the job's own record | **zeocore #80:** YouTube's data only in a replaceable `youtube.json`; the write-once files carry none (a new test found and removed caption and playlist ids in step events); `publish retain` daily. **studio #101:** reads only `youtube.json`, shows deletions, runs retention daily. The privacy-policy wording is in the revised drafts. |
| §2 | "In production, unverified" endorsed; plan the YouTube audit, not OAuth verification; the @rasahq Workspace risk | Drafts revision 2 (`google-submission-drafts-r2.md`) record option B as decided and the @rasahq question for Rod. The trial plan is in `docs/post/PUBLISH.md` (#101). |
| §3 | Escalate only blocking issues; stop posting unchanged tickets | zeoconnect#20 goes to Rod as a seat question (in this SOW's acknowledgement on #735). #783: one pointer to r14's one-line request. #781 and #782 are left alone, apart from one contract note on #782, because #80 changes the job-file contract. Feedback saved: post only when something changes. |
| §4 | Resume the backlog in ruling 3's order | Next: phase 2 of the split (the authoring generators to the content repository), then MCP part 4, then Agent Concepts 4–6. |
| Standing window | ZBS deploys merged, gated `main` without asking, under five conditions | **First use deferred.** Condition 2 fails: an ITAM class is dated 2026-10-08 (episode `profrod/2026-10-08-mcp-client`, class sheet `CLASS-ITAM-2026-10-08`). The deploy follows after that class, with an announcement an hour ahead. |

**#781** (the zeocore Keychain reds): open with zeocore's owner. This is the one mention r14 allows.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes (acknowledgement filed with this SOW).
