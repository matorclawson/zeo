---
sow: articulated-production
n: 55
schema_rev: 17
project: ducktyper
status: FINDING
lifecycle: HANDOVER
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
done_when: Pinned source trace and construction implications filed with unverified
  asset timing explicitly bounded
restaufwand: 3
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/ducktyper
requested_by: operator directive 2026-09-09
next_three_acts: '["Author complete ProfRod and Quackster modular parts sheets with
  sockets and overlap", "Render isolated joints and registered replacement poses with
  Mator as reference", "Compare coordinated held poses and natural motion using the
  same performance intent"]'
---

# SOW-55: Paper Mario source recon findings and modular redraw direction

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** FINDING

Closes the source reconnaissance charter in SOW-54. Records the operator's correction to SOW-53: Mator's mechanical segmentation is legible, but ProfRod and Quackster's cutout results are not accepted. The larger articulated-production program remains open.

## Durable findings

Report: [Paper Mario animation source recon](../../briefs/paper-mario-animation-recon-v1-2026-09-09.md).
Evidence manifest: [Pinned files and local media inputs](../../briefs/paper-mario-animation-recon-evidence-v1-2026-09-09.json).

The report traces four noclip viewers at clean main 6b16cfda00ef5af3ee2a66d8b928bb0bf700e5b6. TTYD AnimGroup supports authored hierarchical pivots, cubic and instant transform updates, discrete texture and visibility changes, and vertex deformation. Its continuous 60-unit clock does not establish a global low-frame-rate style. Actual TTYD scene wiring reaches a save block, not a complete NPC implementation; SPM installs the shared cache but its constructor starts world animation. PM64's NPC animation query is a zero-valued stub.

Origami King provides a concrete NPC-loading path with named skeletal and texture animations. Many paper NPC configs whitelist a single named paper shape while selecting both animation types. A shape is not necessarily a rigid quad, and unseen texture content cannot establish an anatomical part map. Turning, skipped discrete events, and alternate-level texture patching are bounded as viewer limitations in the report.

No local Paper Mario assets were present in the examined data directory, so original-character artwork, keyframe spacing, and perceived timing remain unmeasured. No noclip code, dependencies, or game render was executed. This is a source-grounded finding, not a perceptual approval or original-engine certification.

## DuckTyper implication

The existing study applies paired exposure only to proximal and wrist motion and preserves standing-life tracks. Actual source moments use a 12 fps key grid for standing rotation and floor compensation. Existing transfer operations move or duplicate source pixels; they do not complete missing anatomy. This supports replacing the extraction-first approach for these two characters with authored complete parts and compatible replacement poses. Coordinated body and limb holds need an explicit performance design, with natural movement retained as the other requested option.

Next artifacts: exploded and assembled ProfRod and Quackster parts kits, declared sockets and concealed overlap, isolated-joint extremes, registered replacement drawings, and a controlled natural/cutout comparison using Mator as the operator's clear-joint reference. This finding does not itself introduce a shared schema or approve new artwork.

## Verification and resting state

File and line traces are in the report. The evidence manifest pins fourteen noclip source files, the existing study builder and profile, and three actual source moments. SHA verification and source-tree cleanliness are mechanically checked before filing; this SOW is subject to zeo sow doctor and the org make verify gate. Rendering the original game was outside the completed source-inspection proof, and no visual PASS is claimed.

The existing org PR667 carries this continuation; publication updates that review branch. The product repository and prior video artifacts receive no mutations from this reconnaissance. Restaufwand 3 refers to the continuing production study; source reconnaissance itself is complete.
