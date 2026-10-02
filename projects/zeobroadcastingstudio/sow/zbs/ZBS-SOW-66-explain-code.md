---
sow: zbs
n: 66
rev: 1
created: 2026-09-30
updated: 2026-09-30
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: HELD
lifecycle: HANDOVER
title: "Reviewer feedback on video 1 generalized: code callouts, the file map, diagram containers; video 1's memory.yml section as the worked example; two content-lint rules (studio PR #56); R-41 after #53/#54/#55"
requested_by: "operator 2026-09-30 (chat): 'all prs merged, we got this feedback on the first video that we must generalize for future ones in the form of components and also of our effects' (reviewer-feedback.txt)"
authority: "ZBS charter rev 3 §4; the operator's request above; elders' merge bridge R-41"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-65-post-director-camera.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio   # private
work_worktree: "/Volumes/ZeoWork/tmp/zbs/wt-ecamm (#56)"
branch: zbs/explain-code-2026-09-30
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-66/
last_host: Mac-mini
last_head_sow_repo: b34902c6
last_head_work_repo: 6ac6919
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "#56 needs the operator's merge; the live studio still runs 7622e59 and needs a redeploy (#54 server change, #55, #56) on the operator's go-ahead, when nothing records"
next_three_acts: ["apply the revision queue to videos 2 to 6 before they are recorded: 11 code cards need callouts, 6 file switches need the map (and a container diagram where the files play different roles)", "redeploy the studio from main on the operator's go-ahead", "R-41 on main after #56"]
ledger:
  - claim: R-41 after #53, #54 and #55 merged
    state: FINDING
    commit: "zeobroadcastingstudio@2e775b9"
    gate: "make verify"
    check: "exit 0, 171/171; posted on #55"
  - claim: "Code callouts, the file map, diagram containers, video 1 example, two lint rules"
    state: SHIPPED
    commit: 6ac6919
    gate: "unit tests (tree rows, callout placement, container layout, both lint rules) + browser frames of every step on a test studio + make verify at the PR head (R-41)"
    check: "exit 0, 175/175; the build refuses an unquoted-comma callout (verified); #56 open"
---

**Created:** 2026-09-30 · **Last-updated:** 2026-09-30 · **Status:** `HELD` · **Lifecycle:** HANDOVER · All times UTC

# ZBS-SOW-66: say it where they can see it

**The feedback** (`reviewer-feedback.txt`) has two points about the memory.yml section of video 1:
- the narration doesn't connect to the screen, where "the only thing the user can latch on to is the yaml syntax";
- the switch to project memory "looks like the same file". The reviewer suggested boxes and diagrams for the hierarchy.

**Three components answer it (#56):**
- **Callouts pinned to code lines:** a label with an icon (who writes a value, how long it lasts, who sees it) that rides the camera.
- **A file map on code cards:** "where this file lives", with this file lit. One colour per scope tints the window and its chip.
- **Container diagrams:** nested boxes; a focused group is lit and framed.

**Video 1's source is the worked example:**
- **New hierarchy card before the YAML:** agent ⊃ skills ⊃ card_replace / verify_identity. It shows that skill memory lasts one run, that project memory lasts the whole conversation, that a tool writes it once, and that every skill reads it.
- **Callouts and the map on both YAML cards:** pink for skill memory and teal for project memory, everywhere.

Frames are in the evidence, including the first render's faults and the fixes:
- edges crossing container labels;
- a map invisible on paper;
- a pill clipped by the push-in;
- a pill over a long line.

**Generalized.** `content:lint` gains `visual/code-unanchored` and `visual/scope-switch`, and the `visual-teaching` skill carries the rule. On videos 2–6 the rules flag 11 code cards and 6 file switches (`lint-videos-1-6-new-rules.txt`); video 1 is clean. Correction: the commit message says 12 and 4, a count taken from truncated output. The PR description was corrected.

**Also found:** YAML's flow mappings split an unquoted comma into a stray key, which the schema used to drop silently ("written once, never by the model" became "written once"). Callouts are now strict, and the build fails with the key named.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes.
