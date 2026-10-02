---
sow: zbs
n: 54
rev: 1
created: 2026-09-30
updated: 2026-09-30
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: HELD
lifecycle: HANDOVER
title: "The Director becomes the host's cockpit: the script large, a programme monitor, what comes next (studio PR #41); R-41 after #40"
requested_by: "operator 2026-09-30 (chat): '/director became my cockpit and we must maximize the viewport such that i can see what i am showing on screen there … the notes are tiny … i don't have a teleprompter … this is a high stakes situation and there is no space for a second take … i can see what my viewers are seeing'"
authority: "ZBS charter rev 3 §4; the operator's direction above; elders' merge bridge R-41"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-53-ecamm-pip-no-setup.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio   # private
work_worktree: "/Volumes/ZeoWork/tmp/zbs/wt-ecamm (#41); the live tailnet studio on 4397 serves /Volumes/AIPEMedia1/code/zeroemployeeorg/zeobroacastingstudio-zbs at a05d6f1 (pages swapped in, no restart; previous pages kept as dist.prev-010807)"
branch: zbs/director-cockpit-2026-09-30
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-54/
last_host: Mac-mini
last_head_sow_repo: a41db362
last_head_work_repo: a05d6f1
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "PR #41 needs the operator's merge; the programme monitor on the iMac needs the operator's one-time camera permission there"
next_three_acts: ["the operator opens the Director on the iMac and allows camera access once; confirm the monitor shows Ecamm Live Virtual Camera", "after #41 merges: make verify on main (R-41)", "after the dry run: timings and card fixes; regenerate the recording-day sheet"]
ledger:
  - claim: R-41 after #40 merged
    state: FINDING
    commit: "zeobroadcastingstudio@fab72d5"
    gate: "make verify"
    check: "exit 0 in 44 s, 121/121; posted on #40"
  - claim: The Director as the host's cockpit
    state: SHIPPED
    commit: a05d6f1
    gate: "make verify (R-41, clean worktree) + browser review at 1920×1080 and 1440×900"
    check: "exit 0 in 39 s, 124/124; no page scroll, controls at the bottom edge, script fitted at 50–64 px; fake camera composited under the graphics"
  - claim: The programme monitor shows Ecamm's output on the iMac
    state: OPEN
    gate: "the operator's camera permission on the iMac"
    check: "not yet observed"
---

**Created:** 2026-09-30 · **Last-updated:** 2026-09-30 · **Status:** `HELD` · **Lifecycle:** HANDOVER · All times UTC

# ZBS-SOW-54: the cockpit

## 1. The need

The host has no teleprompter. They read the Director on a display by the lens and talk in one take. The old layout didn't serve that:
- it gave the right column to static setup;
- it showed the spoken lead as a 14 px note and left out the step lines;
- it previewed the graphics over a placeholder instead of what viewers see.

## 2. The change (studio PR #41)

- **The script** (`src/lib/script.ts`): the card's lead, then one line per step. The lines being said now are the largest text on screen, fitted to the column; lines already said disappear; after the last step comes the next card's opening sentence.
- **The programme monitor** (`ProgramMonitor.tsx`): Ecamm's own output ("Ecamm Live Virtual Camera") when the Director runs on the Ecamm Mac; otherwise a camera under the graphics, or the graphics alone.
- **Next card:** where the host will be in the picture.
- **One top bar:** card and step, the take clock, time on this card with a bar, drift, Ecamm, and the studio link.
- **Banners** appear only when something needs attention.
- **Double-click** to jump to a card.
- **Setup** moves to a drawer.
- **Dark**, so the screen throws little light on the face.
- **The dry-run sheet** says to open the Director on the iMac.

## 3. Evidence

- **Browser review** (these screenshots): a fake camera and a test studio on 4398 with `ECAMM=off`, so the set's Ecamm was never touched.
- **`make verify`** at the head, and on main after #40.

**Deployment:**
- **How:** the operator's live studio received the new pages by a directory swap, with no restart; there was no server change.
- **What was running:** the operator's session (a code card on air) and Ecamm's following continued. Afterwards Ecamm reported `ready`, with the PiP shown for the stage card.

**OPEN:** the monitor with the real Ecamm virtual camera. It needs the operator's permission on the iMac.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes.
