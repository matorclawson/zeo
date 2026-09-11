---
sow: articulated-production
n: 88
schema_rev: 17
project: ducktyper
status: HANDOVER
lifecycle: HANDOVER
created: '2026-09-10'
updated: '2026-09-10'
genre: sow
done_when: Approved ProfRod artifact is pinned and remaining vector production and
  cast work is distinguished
restaufwand: 0
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/org-zeroemployeeorg
requested_by: operator approved ProfRod as perfect and asked what comes next 2026-09-10
---

# SOW-88: Record ProfRod approval and production handoff


**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HANDOVER

## Operator approval and frozen reference

The operator states: "now profrod is perfect, what's next now?" This is the visual approval missing from SOW87. Pin the approved drawing and delivered motion as player-v25 at org commit bc6b6ff7b8498842ce947b271d1c56b2f8a844b5. The approved package is /Users/rodbot/Documents/SA_Media/rigging/profrod-waist-overlap-20260910-v1/candidate-v2/profrod-waist-overlap-v1.zip, SHA256835bccaa3f5da9c55eb0b245914aed7ca57ff5fc502294dab08114eb82c08c69, rechecked this session. Its private release is https://github.com/rodriveracom/ducktyper/releases/tag/profrod-waist-overlap-2026-09-10-v1. The consumer hub records this ProfRod approval. Earlier rejected iterations stay historical; this approval does not certify new poses, other characters or a changed vectorization result.

## Grounded remaining work

The approved rig is still a hybrid renderer with embedded PNG parts. SOW84's format distinction remains valid. The product checkout at /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/principal-dtp4-completion-20260909 already contains vectorizeWithCache in packages/cast-art-pipeline/src/core/vectorizeCache.ts:128 and createRecraftVectorizeGenerator in adapters/recraftVectorizeAdapter.ts:120. verifyGenuineVector at adapter line77 rejects image elements at91. These live entry points were inspected; no provider calls or production asset changes run in this approval-recording turn.

The earlier cast correction remains SOW66: Mator forearms and hands were rebalanced, and Quackster's variant-dependent hand layering and cuff reach were corrected. SOW79 explicitly says the ProfRod trial does not approve the other cast members. They still need the complete approved-pose, authored-parts, contour and moving-overlap treatment and their own visual verdicts; do not automatically replace their existing mechanical or clothing joint choices with ProfRod's shoulder model.

## Recommended next execution order

1. Convert the approved ProfRod parts through the existing cached native-SVG route. Preserve source-to-canonical transforms, layer ownership, proportions, motion and the approved comparison reference. Prove fidelity on a representative part before a full batch; never silently bless changed facial features, lettering or silhouettes.
2. Connect the native rig to the ordinary content rendering path and produce a finished ProfRod clip. Verify the actual deployed consumer size, pose changes, shoulder/neck/waist overlaps and source exports. Success is an approved-look clip made through the normal production pipeline, not another isolated harness.
3. Apply the proven authoring and verification process to Mator and Quackster, preserving each character's identity and appropriate joint construction. Bring their source formats and consumers through the same production path.

This is a grounded recommendation responding to what-next, not a claim that native-vector migration or production promotion has occurred. Preserve the approved artwork as a regression reference through subsequent work. Own-branch reporting durability follows RULING-007; no main merge is performed. All decisions and findings this session are filed in the SOW chain: yes.
