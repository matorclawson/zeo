---
sow: articulated-production
n: 65
schema_rev: 17
project: ducktyper
status: DESIGN
lifecycle: DESIGN-MEMO
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
done_when: Corrected kits and downloadable clips expose ProfRod neck and waist, correct
  sleeves, keep Quackster cuff layering invariant and rebalance Mator hands forearms
  and feet with rendered regression evidence
restaufwand: 5
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/org-zeroemployeeorg
requested_by: operator directive 2026-09-09
---

# SOW65 — Visible articulation correction

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** ACTIVE

Continues SOW64 on matormini in the existing clean principal/dtp4-authored-kits-20260909 worktree; PR669 remains open. Operator verdict supersedes the prior image-fit score as acceptance evidence.

Grounded defects: canonical-fit-v10 ProfRod pelvis hip sockets have negative normalized y, placing trouser tops over the waist bridge; sleeve drawings are assigned to the opposite anatomical sides; head PNG contains no neck. Quackster open drawings override paintOrder to 19 while other hand variants inherit 25, crossing sleeve order 20. Mator forearms have rendered heights 298.7 and 236 while hands are only 113 and 127.3. Viewer-left boot art toes inward.

Hypothesis: direct assembly registrations and invariant paint order correct these defects without regenerating identity artwork. Falsification: a rendered neck or waist remains occluded, wrist gap appears, hand layer changes at 2.85/4.60/6.19, or animation leaves the stage. Blind spot: mask intersection alone does not establish natural-looking cuff emergence; rendered comparisons remain required.

Implement a fresh versioned candidate, preserving previous results. Import the neck from the existing editable canonical SVG if feasible; correct sleeves, waist and wrist spacing; use stable Quackster hand order across variants; reduce Mator forearms and enlarge all hand variants and correct toe direction. Render explicit timestamp comparisons and all poses, regenerate six source and three comparison clips, exercise offline review/downloads and run make verify. Archive and publish a unique release asset with exact digest and file a successor handover. Do not claim the old fit scores apply to this correction. No product canonical replacement is part of this candidate revision.
