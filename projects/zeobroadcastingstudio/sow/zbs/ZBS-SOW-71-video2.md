---
sow: zbs
n: 71
rev: 1
created: 2026-09-30
updated: 2026-09-30
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: HELD
lifecycle: HANDOVER
title: "Video 2 (context engineering) prepared on today's studio: answer first, sourced, a Mantle map; the diagram camera never cuts a box (studio PR #62)"
requested_by: "operator 2026-09-30 (chat): 'we should prepare the next video for the rasa agent series that makes use of all the improvements that we've worked on today'"
authority: "ZBS charter rev 3 §4; the operator's request above; elders' merge bridge R-41"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-70-two-skins.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio   # private
work_worktree: "/Volumes/ZeoWork/tmp/zbs/wt-ecamm (#62)"
branch: zbs/video2-2026-09-30
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-71/
last_host: Mac-mini
last_head_sow_repo: 24a9af2d
last_head_work_repo: 5d66c5b
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "#62 needs the operator's merge; then R-41 on main and a studio redeploy (#58–#62) on the operator's go, with nothing recording"
next_three_acts: ["after the merge: R-41 on main, then redeploy on the operator's go", "ITAM agent-loop class (profrod/2026-09-17-agent-loop): callouts and maps on its 14 code cards for the YouTube re-record", "video 2's open review gaps: an Inspector capture with an LLM call expanded; a timed read-aloud"]
ledger:
  - claim: "Video 2 restructured answer-first: 4 chapter questions, close-shot takeaways, container map, callouts and file maps, Inspector cursor paths; planned 14:57 → 11:27"
    state: SHIPPED
    commit: 5d66c5b
    gate: "content:lint 0 findings + content:market 31/31 + every step of 20 cards filmed on the test studio (4398)"
    check: "frames in video2-frames-*.png; lint in content-lint-reviewed.txt"
  - claim: "Sourced claims (Chroma, Context Rot, July 2025) with the study's limits in the brief's evidence entry"
    state: SHIPPED
    commit: 5d66c5b
    gate: "research brief with 63 quotes machine-checked against the downloaded text"
    check: "research-context-sources.md"
  - claim: "Diagram camera never slices a box (both skins); first cursor starts at its first waypoint"
    state: SHIPPED
    commit: 5d66c5b
    gate: "unit tests + before/after frames on Rasa + Prof Rod frames + make verify at the PR head (R-41)"
    check: "exit 0, 189/189; #62 open"
---

**Created:** 2026-09-30 · **Last-updated:** 2026-09-30 · **Status:** `HELD` · **Lifecycle:** HANDOVER · All times UTC

# ZBS-SOW-71: video 2 on today's studio

This SOW covers **Agent Concepts video 2, "context engineering"** (`rasa/concepts-02-context-engineering`). It was rebuilt so that it uses today's work: answer first, chapter questions, close-shot takeaways, side shots on diagrams, a container map, code callouts and the file map, and cursor paths on the Inspector.

- **Answer first.** A 30-second hook gives the answer, then four chapter questions follow:
  - How do AI agents manage context?
  - Why not send everything?
  - What goes into the view?
  - How does Rasa Mantle do it?
- **Scope.** Memory lifetimes were taught in video 1. They are now a scope exclusion in the brief, and their seven cards are gone.
- **Length.** Planned length went from 14:57 to 11:27.
- **Evidence.** A research agent read 22 sources and wrote a brief (`research-context-sources.md`), with every quote checked against the downloaded text. Chroma's *Context Rot* is now cited on the budget and leave-it-out cards, with its limits recorded. The brief's list of phrasings to avoid caught one overclaim: the old hook said "the model gets only part of" the conversation, which the Mantle docs don't state.
- **Camera fix.** Filming showed the diagram camera framing the tracker alone and slicing its neighbours (`map-camera-before-after.png`). The camera now never cuts a box in half, in both skins (`profrod-diagram-camera.png`).
- **Self review.** 90 overall, promising but unvalidated. Two gaps are recorded, not hidden:
  - the Inspector shows a turn's inputs, not the rendered prompt;
  - there has been no timed read-aloud, and the leave-it-out narration spans three reveals.
- **Records correction (add-only).** The #62 commit message says "12.3 → ~11 min". That was written before I measured, and the measured figure is 14:57 → 11:27. An amend and force-push were denied, so the PR body and this SOW carry the correct figure.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes.
