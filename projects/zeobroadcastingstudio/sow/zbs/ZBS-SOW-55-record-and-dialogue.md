---
sow: zbs
n: 55
rev: 1
created: 2026-09-30
updated: 2026-09-30
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: HELD
lifecycle: HANDOVER
title: "Record from the Director (studio PR #42) and dialogue v2: researched voice rules, their lint, and video 1's spoken track rewritten (studio PR #43); R-41 after #41"
requested_by: "operator 2026-09-30 (chat): 'how do we start recording? can we start recording controlled through the director? … the text for the prompter … sounds human … a skill for writing text that is human sounding on profrod-site and same on rasa-community … a recon online based on hard bytes on having dialogues for teleprompters and on youtube dialogue … the first card with the question … is super long … the first 15 seconds decide … right now it sounds like weird ai slop'"
authority: "ZBS charter rev 3 §4; the operator's direction above; elders' merge bridge R-41"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-54-director-cockpit.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio   # private
work_worktree: "/Volumes/ZeoWork/tmp/zbs/wt-ecamm (#42, #43); the live tailnet studio on 4397 runs server 87c8d86 with pages from a local, unpushed merge of #42 and #43 (db3dc73), video 1 reloaded with the new script"
branch: "zbs/director-record-2026-09-30, zbs/dialogue-v2-2026-09-30"
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-55/
last_host: Mac-mini
last_head_sow_repo: 2dfb4adf
last_head_work_repo: "87c8d86 (#42), cd33a36 (#43)"
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "#42 and #43 need the operator's merge; a real REC start/stop needs Ecamm in Record mode; natural delivery needs Rod's timed read"
next_three_acts: ["after #42 and #43 merge: R-41 on main, regenerate the dry-run sheet", "after the operator's read of video 1: fix the sentences he stumbles on, then apply the same rules to videos 2 to 6", "record one real run where the gated tool is blocked before authentication (self-review verification gap)"]
ledger:
  - claim: R-41 after #41 merged
    state: FINDING
    commit: "zeobroadcastingstudio@60e5012"
    gate: "make verify"
    check: "exit 0 in 37 s, 124/124; posted on #41"
  - claim: Record from the Director, never live
    state: SHIPPED
    commit: 87c8d86
    gate: "fake-Ecamm tests + make verify (R-41) + live read of the set's Ecamm"
    check: "Stream mode ('New') refused with 0 clicks; Record mode start/marker/stop one click each; exit 0 in 43 s, 126/126; live: button 'New' → REC off"
  - claim: A real recording started and stopped from the Director
    state: OPEN
    gate: "operator switches Ecamm to Record mode"
    check: "not yet observed"
  - claim: Dialogue v2 rules and lint; video 1 spoken track rewritten
    state: SHIPPED
    commit: cd33a36
    gate: "content:lint before/after + content:market + evidence-bound self-review + make verify (R-41)"
    check: "17 → 0 lint findings; opening 117 → 69 words (hook 35); market 0 findings on 6 episodes; self-review audience 90 / voice 80 / visual 80 (self, promising-unvalidated); exit 0 in 37 s, 126/126"
  - claim: Natural delivery of the new script
    state: OPEN
    gate: "Rod's timed read at the dry run"
    check: "not observed"
---

**Created:** 2026-09-30 · **Last-updated:** 2026-09-30 · **Status:** `HELD` · **Lifecycle:** HANDOVER · All times UTC

# ZBS-SOW-55: record from the Director, and a script that sounds like a person

## 1. Recording (studio PR #42)

**How it works:**
- **● REC** clicks Ecamm's main button.
- **Safety:** the same button goes live in Stream mode. The bridge reads the button's wording and clicks only on "Record" or "Stop…", reading it again right before every click. Ecamm on the set says "New" (Stream mode), so the Director shows REC off.

**Also shipped:**
- Starting a recording starts the take clock.
- Every card leaves an Ecamm marker in the recording.
- Stop asks first and has no key.

**Deployment:** the live studio restarted on 87c8d86. The restart archived the operator's trial session.

## 2. Dialogue (studio PR #43)

**The research** was done by two subagents of this session and checked by ZBS:
- `DIALOGUE-RECON.md` has 20 rules and 38 labelled sources. The Retention Rabbit figures are vendor data, and the API sentence-length study is untraceable; both are marked as such.
- `SKILLS-COMPARISON.md` compares the four human-writing skills of profrod-site and rasa-community with the studio's voice skill.

**The studio adopted:**
- a "Write for YouTube and for the prompter" section in `broadcast-voice`;
- `content:lint` v2, with 13 advisory English spoken-track checks;
- the upstream avoid-ai-writing word tables, MIT with notice and provenance.

The studio did not adopt rasa-community's blocking threshold or its British spelling.

**Video 1's spoken track, rewritten.**
- **Unchanged:** facts, labels, code and visuals.
- **The opening:** a 35-word hook echoing the thumbnail, then the payoff once and a one-line introduction. The operator's request is read as asking the opening to include what it lacked: why to keep watching, who the host is, and what the series is.
- **Lint findings:** 17 → 0.
- **Planned length:** 14:50 → 13:55.

**Self-review** (kind `self`, not independent): natural delivery and the reveals against the new lines were **not observed**; open actions are in the assessed report.

**Deployment:**
- **How:** the live studio received pages built from a local, unpushed merge of #42 and #43, so the REC control stays. There was no restart.
- **Video 1:** reloaded with the new script. This archived the operator's session, with card 1 on air and no recording.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes.
