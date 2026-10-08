---
sow: zbs
n: 88
rev: 1
created: 2026-10-03
updated: 2026-10-03
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: PROGRESS
lifecycle: HANDOVER
title: "Record starts with a photo-booth countdown (3 · 2 · 1 · GO on the prompter and the Director), so the opening is never cut (studio PR, open); the operator closes the AC3 boundary review"
requested_by: "operator 2026-10-03 (chat): 'we already uploaded that video, we don't need anymore editing for it, rather, we need something to make sure that in the future, we don't cut … when we hit the record button … a counter … For example set on 3 seconds. At the end of the video … the moment we go fully silent, that is when we can cut and add the outro'"
authority: "ZBS charter rev 3 §4; the operator's request above (it supersedes the AC3 boundary review of ruling 5959891794 item 3 for that video); council rulings #735 5958383562 and 5959891794; elders' merge bridge R-41"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-87-boundary-review.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio   # private
work_worktree: "/Volumes/ZeoWork/tmp/zbs/wt-ecamm"
branch: zbs/record-countdown-2026-10-03
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-88/
last_host: Mac-mini
last_head_sow_repo: a4693826
last_head_work_repo: e684a7d
issue_first: true
standdown_cause: AWAITING-OPERATOR
standdown_ground: "the countdown PR awaits the operator's merge, then deployment in an agreed window and a trial on the real Ecamm"
done_when: "the countdown PR is merged, deployed in an agreed window, and a real Record from the Director shows 3 · 2 · 1 · GO on the prompter with GO logged"
restaufwand: 2
next_three_acts: ["deploy #88's boundary review and this countdown together in an agreed window", "a real-Ecamm trial: Record from the Director, the count, GO logged, Stop", "the engine/content split PRs, prepared in isolation"]
ledger:
  - claim: "Record from the Director: once Ecamm confirms, 0.7 s warm-up, 3 · 2 · 1 · GO on the prompter (whole screen) and the Director (banner); never on the program; GO logged; Stop cancels"
    state: PROGRESS
    commit: e684a7d
    gate: "R-41; the schedule tested; driven through the studio against a fake Ecamm"
    check: "r41-e684a7d.txt: 223 + 2, exit 0; countdown-trace.txt; prompter-count.jpg, prompter-go.jpg, director-count.jpg"
  - claim: "The end stays as it is: 1 s after the last speech, then the end card"
    state: SHIPPED
    commit: 3dc329a
    gate: "the operator's description matches the deployed behaviour"
    check: "docs/post/POST.md"
  - claim: "The AC3 boundary review is closed by the operator: the video is already uploaded and needs no further editing"
    state: SHIPPED
    commit: "n/a"
    gate: "the operator's decision, recorded on #735"
    check: "the review media stay in the evidence store; no re-render"
---

**Created:** 2026-10-03 · **Last-updated:** 2026-10-03 · **Status:** `PROGRESS` · **Lifecycle:** HANDOVER · All times UTC

# ZBS-SOW-88: a countdown before every take

**Why.** The agent-skills take lost "A customer says" at the start. Its recording also opened on 1.5 s of dead audio before Ecamm's sound came in. The operator asked for a photo-booth counter, so that recording is really running before they speak.

**What.** Record in the Director starts Ecamm. Once Ecamm's button says it is recording, there is a 0.7 s warm-up. Then the prompter fills with **3 · 2 · 1**, a second apart, then a green **GO · speak now**; the Director shows the same as a banner.
- **One clock:** the server sends each step, so every screen agrees.
- **Logged:** GO goes into the session's cue log.
- **Stop** cancels the count.
- **Program:** the countdown never appears on it.
- **Post** then finds the first word in a silent opening, 0.4 s before it. The end is unchanged: 1 s after the last speech, then the end card.

**The operator closed the AC3 boundary review.** The corrected Agent Concepts 3 is already uploaded and needs no further editing. The review reel and the corrected render stay in the evidence store.

**Validation.**
- The schedule's test passes.
- Through the studio against a fake Ecamm: Record was confirmed in 542 ms; 3 at 1.3 s, then 2, 1, and GO at 4.3 s; GO is in the studio's database.
- R-41: 223 + 2 tests, exit 0.
- **Not yet run against the real Ecamm,** so recording readiness is unverified.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes.
