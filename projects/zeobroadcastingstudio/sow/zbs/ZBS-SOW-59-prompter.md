---
sow: zbs
n: 59
rev: 1
created: 2026-09-30
updated: 2026-09-30
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: HELD
lifecycle: HANDOVER
title: "/prompter for the Elgato Prompter: the Director's exact spoken script, large, for 1024×600 (studio PR #47); R-41 after #46"
requested_by: "operator 2026-09-30 (chat): 'the text does not match what i see in the director, i will be reading out loud straight from the prompter … elgato prompter … 1024 x 600 … i will be using the keyboard … /prompter offers a first class experience'"
authority: "ZBS charter rev 3 §4; the operator's direction above; elders' merge bridge R-41"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-58-audio-routing.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio   # private
work_worktree: "/Volumes/ZeoWork/tmp/zbs/wt-ecamm (#47); the live studio on 4397 serves 7eebcd5 pages (swapped in, no restart; no server change)"
branch: zbs/prompter-2026-09-30
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-59/
last_host: Mac-mini
last_head_sow_repo: abcd6641
last_head_work_repo: 7eebcd5
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "the host reads from the Elgato panel and reports; #47 needs the operator's merge"
next_three_acts: ["the host's read of video 1 from the Prompter; fix flagged sentences", "after #47 merges: R-41 on main", "videos 2 to 6: dialogue v2"]
ledger:
  - claim: R-41 after #46 merged
    state: FINDING
    commit: "zeobroadcastingstudio@7d10827"
    gate: "make verify"
    check: "exit 0, 137/137; posted on #46"
  - claim: Prompter and Director show the same words
    state: SHIPPED
    commit: 7eebcd5
    gate: "browser comparison at 1024×600 for every card-step of two episodes + make verify (R-41) + smoke start"
    check: "83 card-steps, 0 mismatches, 0 overflow, smallest 32 px; exit 0 in 52 s, 137/137"
  - claim: Readable on the Elgato panel through glass
    state: OPEN
    gate: "host"
    check: "not observed; F mirrors if needed"
---

**Created:** 2026-09-30 · **Last-updated:** 2026-09-30 · **Status:** `HELD` · **Lifecycle:** HANDOVER · All times UTC

# ZBS-SOW-59: the Prompter reads what the Director says

## 1. Why the text differed

**Different sources:**
- **The Director** showed the spoken script, from `scriptOf`.
- **The Prompter** still showed the card's screen text, with the spoken notes small at the bottom.

**A shared hazard:** both pages bolded the step's screen title into the spoken sentence, where it would be read aloud.

## 2. The change (studio PR #47)

**One component, used by both pages:** `SpokenLines`, so the words can't differ.
- The step title becomes a small label above its line.
- An amber → marks where the card's text ends.

**`/prompter` for 1024×600:**
- only what is said now, 26–64 px;
- thin top and bottom lines;
- the tally frame, the keys, mirroring (F), and a notice when the window lacks keyboard focus;
- talking points and poll counts for live shows.

**Deployment:** the new pages were swapped into the live studio with no restart.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes.
