---
sow: zbs
n: 73
rev: 1
created: 2026-10-01
updated: 2026-10-01
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: HELD
lifecycle: HANDOVER
title: "The circle shows the right camera again; video 2 uses video 1's layouts; a YouTube opening with the series line (studio PR #64); deploy of main and the thumbnail-booth fix"
requested_by: "operator 2026-09-30/10-01 (chat): 'ok, yes let's restart and provide the urls'; the thumbnail error; 'for the scene where it is a little circle … very zoomed in and on the wrong spot'; 'are we using our latest layouts as we had in the first episode? and also is the script optimized for youtube?'"
authority: "ZBS charter rev 3 §4; the operator's requests above; elders' merge bridge R-41"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-72-score.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio   # private
work_worktree: "/Volumes/ZeoWork/tmp/zbs/wt-ecamm (#64)"
branch: zbs/stage-shot-2026-09-30
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-73/
last_host: Mac-mini
last_head_sow_repo: 76214285
last_head_work_repo: f2db5fc
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "#64 needs the operator's merge; then R-41 on main and a studio restart between takes"
next_three_acts: ["after the merge: R-41 on main, restart the studio (full env, reload video 2)", "record video 2, then Post with the score", "ITAM agent-loop class callouts for the YouTube re-record"]
ledger:
  - claim: "Studio deployed at 98c2eff (#58–#63); thumbnail booth fixed by restoring BROWSER_PATH"
    state: SHIPPED
    commit: 98c2eff
    gate: "pages 200; booth's playwright-core launches Chromium 151 from BROWSER_PATH; video 2 loaded"
    check: "operator's photos intact (4, 22:31–22:37 UTC)"
  - claim: "Circle camera fix: stage/screen layouts decide their shot; lint visual/shot-conflict; five cards cleaned"
    state: SHIPPED
    commit: f2db5fc
    gate: "tests + make verify at the PR head (R-41)"
    check: "exit 0, 198/198; #64 open"
  - claim: "Video 2 uses video 1's layouts (concept diagrams as side panels) and a YouTube opening with the series line"
    state: SHIPPED
    commit: f2db5fc
    gate: "frames of every step of the changed cards; content lint 0; market 31/31"
    check: "frames in evidence"
---

**Created:** 2026-10-01 · **Last-updated:** 2026-10-01 · **Status:** `HELD` · **Lifecycle:** HANDOVER · All times UTC

# ZBS-SOW-73: the circle, the layouts, the opening

**Deploy.** On the operator's go, the studio was deployed at 98c2eff (#58–#63) with video 2 loaded.

**The thumbnail-booth break was mine.** My restart left out `BROWSER_PATH`, so the booth asked for Google Chrome, which isn't installed. It was fixed by restarting with the variable. The operator's photos were intact.

**The circle was also mine.** Today I put `shot: side` on five wide diagrams. The studio then switched Ecamm to "Studio Side" and hid the circle camera, so the circle showed a zoomed crop of the side scene (`cause.txt`). PR #64 makes the layout decide the shot on stage and screen cards, adds an error-level lint rule for it, and cleans the five cards.

**Layouts.** Video 1 shows its two concept diagrams as side panels. Video 2 showed its two as wide cards; they are now side panels too.

**YouTube script.** Checked against the `broadcast-voice` rules:
- the opening now starts from a concrete case, echoes the title, and carries the series line, as video 1 does;
- the teaser and the agenda were removed;
- the audit card is framed as a check to run, not a recap.

**Not verified:** Ecamm wasn't connected to the test studio, so the side camera's framing on the new panels has to be seen in Ecamm itself. Video 1's same layout was recorded this way, which suggests it will frame correctly.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes.
