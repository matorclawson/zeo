---
sow: zbs
n: 67
rev: 1
created: 2026-09-30
updated: 2026-09-30
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: HELD
lifecycle: HANDOVER
title: "Live studio updated to main 0ce2b8b (post-production, camera, code callouts live); videos 2-6 get callouts, file maps and a folder diagram (studio PR #57); images for the operator on #757"
requested_by: "operator 2026-09-30 (chat): 'yes, update the studio' · 'yes apply the fix now to all future videos' · 'i can't see your links, you have to open a ticket and link there where i can see those images, also the pr is merged'"
authority: "ZBS charter rev 3 §4; the operator's messages above; elders' merge bridge R-41"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-66-explain-code.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio   # private
work_worktree: "/Volumes/ZeoWork/tmp/zbs/wt-ecamm (#57)"
branch: zbs/explain-videos-2-6
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-67/
last_host: Mac-mini
last_head_sow_repo: 088c4e88
last_head_work_repo: 07b4cc2
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "#57 needs the operator's merge; after it, a studio redeploy (content and overlay only) on the operator's go-ahead"
next_three_acts: ["after #57: R-41 on main and a redeploy so videos 2-6 show the new cards", "videos 2-6: the remaining v3 treatment (voice warnings on openings, pacing), then record video 2", "the operator's first real 🎬 Post run from the Director"]
ledger:
  - claim: R-41 after #56 merged
    state: FINDING
    commit: "zeobroadcastingstudio@0ce2b8b"
    gate: "make verify"
    check: "exit 0, 175/175; posted on #56"
  - claim: Live studio updated to 0ce2b8b
    state: FINDING
    commit: "zeobroadcastingstudio@0ce2b8b"
    gate: "operator's go-ahead; nothing recording (Ecamm not connected); smoke tests local and over the tailnet"
    check: "pages 200; tailnet upload/download/delete of a 2 MB probe ok (deploy-0ce2b8b.txt)"
  - claim: "Videos 2-6: callouts, maps, video 4 folder diagram; placement and map fixes"
    state: SHIPPED
    commit: 07b4cc2
    gate: "content:lint on all six videos + unit tests + every step of 15 cards filmed + make verify at the PR head (R-41)"
    check: "new-rule findings 17 → 0, 0 errors; 0 page errors; exit 0, 175/175; #57 open"
---

**Created:** 2026-09-30 · **Last-updated:** 2026-09-30 · **Status:** `HELD` · **Lifecycle:** HANDOVER · All times UTC

# ZBS-SOW-67: the studio updated; videos 2–6 explained where they're seen

**Images for the operator.** Chat attachments don't reach the operator. The studio repository has issues turned off, so the images live in org-zeroemployeeorg#757, embedded from the committed evidence. That is now the standing practice (a session memory).

**Deploy.** The operator approved it ("yes, update the studio"). Nothing was recording. Main `0ce2b8b` went live: 🎬 Post, the camera, and the code callouts. The smoke tests passed locally and over the tailnet (`deploy-0ce2b8b.txt`).

**Videos 2–6 (#57).**
- **Findings closed:** 11 code cards and 6 file switches, now 0.
- **Callouts** restate each card's narration. Four were corrected before commit: one claim was wrong, two were pinned one line off, and one condition was pinned to the wrong line.
- **Names:** the same file had been named three ways; now it has one name.
- **New card:** video 4 gets a folder diagram (gates, values, exact wording) before its four code cards.

**Frame review shaped the components** (every step is in the sheets):
- leaders crossed text, now elbows;
- pills landed four lines away, now at most two, or in the empty space around the code;
- a render race crashed the overlay, now fixed;
- maps clipped, then pushed the explanation out; they're now two-line entries, compact folders, and scale with the column.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes.
