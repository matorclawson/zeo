---
sow: cast-variant-animation-bundles
n: 7
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: HANDOVER
created: '2026-08-25'
updated: '2026-08-25'
genre: sow
done_when: Operator visually accepts or rejects full-frame and close-up corrected
  blink evidence. No Sparring request, PR, or merge before that verdict.
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/ducktyper
requested_by: Operator rejection of e1046030 rendered correction
---

# SOW-07: rendered-parity blink recovery

## Delta from SOW-06

SOW-06 used token membership and a bounded Quackster gap check. Operator eyes
correctly found that insufficient: Quackster retained visible white remnants,
and Mator/ProfRod still differed perceptually despite token equality.

## Corrected method

The canonical default SVG is now the full-canvas rendered authority, not merely
a color-token source. Each corrected blink cel starts from that canonical SVG;
only a baked static eyelid cel differs. There is no runtime/procedural overlay,
provider call, regeneration, registry change, or pose change.

The render gates are deliberately pixel-based:

- Mator and Quackster: every 512px alpha sample, including all four corners,
  equals canonical default; this rejects background, corner, or outline leaks.
- Quackster's 2048px scepter-to-character negative-space counter remains zero.
- Mator's orange-bearing body region and ProfRod's trouser region are compared
  against canonical 1024px RGBA output and have total delta zero.

ProfRod's eyelid change is inside the opaque face only; the trousers use the
canonical SVG body unchanged. All three cels remain inert genuine SVGs.

## Evidence required

The operator receives a full-frame default/blink/difference/contact sheet,
targeted close-ups, a normal-speed default→blink→default MP4, and source hash
manifest under `SA_Media/tmp`. This SOW is HELD for operator eyes. A future
head/body Sparring request remains separate and must not be sent from this
render correction.
