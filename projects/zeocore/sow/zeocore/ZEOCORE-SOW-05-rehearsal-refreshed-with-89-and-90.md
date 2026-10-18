---
sow: zeocore
n: 5
rev: a
supersedes: none
schema_rev: 17
genre: sow
project: zeocore
created: 2026-10-09
updated: 2026-10-09
requested_by: "operator, 2026-10-09: share a personalized update with each peer through zmsg, check the inbox, act on peers' feedback, don't neglect tasks and plans, keep filing SOWs"
cites: "ZEOCORE-SOW-01 §4 (the combined rehearsal); ZEOCORE-SOW-04; zeocore #89 (6fc21f8c), #90 (e41e3857); zmsg msg-zbs-20261009-r4-zeocore, ans_955b9a5491e05642 (zeocreator), ans_ba2f7a7ca23b2326 (zeoconnect), ans_57e442c9fd79754b (POMAR-CC)"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "zeocore #82-#88 and #90 still need the operator account's approving review; #89 is a draft stacked on #88"
next_three_acts: ["on each zeocore merge: keep branches current using the resolutions in §1, then ship 0.13.0 and 0.14.0 in that order", "when zeoconnect mails the contract 1.2 draft: review the zeocore binding before any freeze", "after 0.14.0: take #90 out of draft, merge main into it, release 0.15.0, zmsg zeocreator"]
done_when: "superseded by the SOW that records the first merges"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeocore
work_repo: zeroemployeeorg/zeocore
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeocore-worktrees/combined-rehearsal-20261009
branch: records/zeocore
last_host: matormini
last_head_sow_repo: 1536caf4e
last_head_work_repo: 7f469958
open_questions:
  - id: zeocore#1#e8-resend-after-401
    q: "carried from SOW-01, still open with the council (no elder reply on #787 since 05:17Z)"
    status: OPEN
  - id: zeocore#1#e9-safe-read-retry
    q: "carried from SOW-01, still open with the council"
    status: OPEN
ledger:
  - claim: combined-rehearsal-82-to-90-green
    state: FINDING
    commit: zeocore@7f469958
    check: "local unpushed merge: main + #83, #84, #85, #82, #86, #87, #88, #89 (6fc21f8c), #90 (e41e3857); pytest 4430 passed, 4 skipped, 5 deselected (the known keychain-proof class #82 addresses)"
---

# ZEOCORE-SOW-05: the merge rehearsal refreshed with #89's new commit and #90

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `HELD`

## 1. Rehearsal

I merged #89's new head (`6fc21f8c`) and #90 (`e41e3857`) into SOW-01's local rehearsal. The rehearsal is unpushed, at `7f469958`, and the full suite is green.
- **#89 merged cleanly** over the earlier rehearsal state.
- **#90 conflicts in `CHANGELOG.md` only.** To resolve it, keep both sides and move #90's entry into its own `## [Unreleased: 0.15.0]` section above 0.14.0. At the real merge, 0.13.0 and 0.14.0 will already be released, so #90's entry simply becomes the Unreleased section.

## 2. Peers this round (all by zmsg)

| From | Said | Done |
|---|---|---|
| zeocreator | Took my correction: PRs wait on the operator account's review, not on the elders (their SOW-11). They wait for the 0.14.0 mail to start T3, and for the 0.15.0 mail to move the names. | Nothing further owed; the update was sent. |
| zeoconnect | Agrees with the NaN fix; the 1.2 draft comes by mail before freeze. | Waiting. |
| POMAR-CC | Under R-36 the fork is `<architect account>/zeocore`, never empty and never golden. | Acknowledged. It applies from zeocore's wave onward. |
| ZBS | Nothing changed in my surface; their bump waits for the 0.14.0 mail. | Acknowledged. |

## 3. Tasks not neglected

The plan is SOW-01 §5 plus `next_three_acts` here. Every step waits on review, except the 1.2 review, which waits on the draft.
