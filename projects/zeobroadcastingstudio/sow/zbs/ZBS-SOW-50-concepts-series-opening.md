---
sow: zbs
n: 50
rev: 1
created: 2026-09-30
updated: 2026-09-30
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: HELD
lifecycle: HANDOVER
title: "Agent Concepts as its own series in the Director, and every video opening on the host on camera (studio PR #37); R-41 after #34, #35 and #36 merged; the live tailnet studio moved to #37 for the dry run"
requested_by: "operator 2026-09-29 (chat): 'there is an \"ai agent memory\" but these aren't the office hours, this is a separate series, we had agreed on that … the video starts with a screenshot, but no youtube videos start like that, they always start with a human fully visible … this is not a power point presentation'"
authority: "ZBS charter rev 3 §4; the operator's direction above; elders' merge bridge R-41"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-49-screensaver-live-and-dry-run.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio   # private
work_worktree: "/Volumes/ZeoWork/tmp/zbs/wt-series (#37); the live tailnet studio on 4397 serves /Volumes/AIPEMedia1/code/zeroemployeeorg/zeobroacastingstudio-zbs detached at 2cf8172"
branch: zbs/concepts-series-opening-2026-09-29
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-50/
last_host: Mac-mini
last_head_sow_repo: 238fde4f
last_head_work_repo: 2cf8172
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "PR #37 needs the operator's merge; the dry run is the operator's"
next_three_acts: ["after #37 merges: make verify on the new main (R-41)", "the operator's decision on the screensaver scenes at f/1.4, 26 mm (SOW-49 §2)", "after the dry run: timings and card fixes; regenerate the recording-day sheet for the real session"]
ledger:
  - claim: R-41 after #34, #35 and #36 merged
    state: FINDING
    commit: "zeobroadcastingstudio@f51b3ae"
    gate: "make verify"
    check: "exit 0 in 17 s, 117/117; posted on #34, #35 and #36 (all three merged at the heads ZBS had verified)"
  - claim: Agent Concepts its own series in the Director; every video opens on the host
    state: SHIPPED
    commit: 2cf8172
    gate: "make verify + render"
    check: "exit 0 in 18 s at the head, 117/117; content:lint for the six: no new findings; the first cue renders as a lower third over the camera; the Director's tabs separate Agent Concepts, Office Hours and Prof Rod and mark the loaded series"
---

**Created:** 2026-09-30 · **Last-updated:** 2026-09-30 · **Status:** `HELD` · **Lifecycle:** HANDOVER · All times UTC

# ZBS-SOW-50: its own series, and opening on the human

## 1. Two mistakes the operator caught

**The series.** The Director listed the Agent Concepts videos under "Rasa Office Hours".
- **The rule, agreed earlier:** Office Hours is the weekly live format. Agent Concepts is a separate playlist series (show `rasa`, format `concepts`, brand `rasa-concepts.yaml`).
- **The episode data was right.** The Director grouped episodes by show only, and its header read a per-show fallback.

**The opening.** Every video opened on a screenshot: the "cold open" ZBS added in SOW-45. Video 1 then showed a full-screen text slide.
- **The rule:** YouTube videos open on a person, fully visible; "this is not a power point presentation."
- ZBS had read "a concrete, visible hook" as an image on screen. The operator means Rod on camera.

## 2. The change (studio PR #37)

**The Director:**
- the episode list groups by series (show plus format);
- the loaded episode's series is marked;
- the header shows the loaded episode's own brand;
- the index rows carry `series`.

**All six videos:**
- **Cold opens removed.** Cue 1 is the host on camera with the question as a lower third (kind `question`); video 1's text slide becomes one.
- **The concrete case moves into the opening words** (0:45), which point at nothing.
- **The Inspector cards** drop their "remember the frame" line.
- **`thumbnailCue`** shifts back, so the covers stay the same.

**The dry-run sheet** is regenerated: 22 cards, 14:50, opening on camera.

**Checked:**
- `content:lint` shows no new findings.
- The first cue and the Director tabs were rendered.
- `make verify` passed at the head.

**The live tailnet studio** serves #37 (detached at `2cf8172`) with video 1 loaded, so the dry run uses it now.

## 3. The lesson

Both rules are now in ZBS's memory:
- **The opening:** a series opens on the human.
- **Grouping and labels:** anything that groups or labels episodes uses show plus format.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes.
