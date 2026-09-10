---
sow: articulated-production
n: 50
schema_rev: 17
project: ducktyper
status: HANDOVER
lifecycle: DECISION-RECORD
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
done_when: Current visual approval recorded and next canonical limb and variant acting
  scope grounded against stored rig bytes
restaufwand: 3
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/ducktyper
requested_by: operator directive 2026-09-09
next_three_acts: '["Build canonical arm and hand gesture studies from retained pieces
  with joint seam evidence", "Inventory full character variants separately from mouth
  sprites and component assets", "Apply registered facial and standing acting across
  variants then integrate gestures and leg movement"]'
standdown_cause: GATE-CLOSED
standdown_ground: Operator approved all current reviewed videos and asked for next
  directions; approval and execution order are recorded
---

# SOW50: Current cast approval and next acting scope

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** HANDOVER

Continues SOW49. The operator says: "all of them are great and approved" in response
to the shared review videos, and names two next directions: limb movement for canonical
versions, then facial movement and body tilting for other variations. Record the
current Mator/ProfRod/Quackster consumer videos as visually approved. The prior request
for their visual verdict is CLOSED. This approval does not assert unrendered variants,
new limb movement, walking, or automated D5 qualification.

## Ground and sequence

The committed standing inputs for all three canonical characters contain standing-pivot,
body, proximal and wrist bones. Their construction region retains both pieces and
standing-cel states. Current standing output combines the body/arm/fixed face backing
in standing-cel to avoid independently resampled alpha seams. Independent motion therefore
requires returning to correctly registered pieces and qualifying the newly exposed joins.
Mator has forearm.picture-left/hand.picture-left; ProfRod has distal-sleeve.picture-left/
hand.picture-left; Quackster has wing-sleeve.picture-right/hand.picture-right. This is one
retained limb chain per character, not evidence of a complete bilateral or leg rig.

Priority1 is canonical limb acting, preserving the accepted face/blink/speech and standing
behavior. The first review batch should show rest, a restrained speaking beat, wave,
point/presentation and a return to rest across the three characters. Each character's
mechanical/human/duck morphology governs its articulation and timing. Qualify shoulder,
elbow and wrist cut edges, hidden geometry, overlap, and contact with held props. Extend
missing opposite limbs and lower-body anatomy as required; leg bends, weight transfer
and steps remain part of the larger limb scope rather than silently disappearing from it.
The initial gesture batch is a sequence, not a unilateral reduction of the full program.

Priority2 is variation coverage with the approved facial and standing behavior. Inventory
full character drawings/families first: the asset directories contain28Mator,77ProfRod,
40Quackster SVG files, but these counts include mouth states and other components and MUST
NOT be called variant counts. Register face regions, mouth/beak poses, lids and support
pivots for each actual variation. Reuse behavior timing/recipes with each drawing's own
registrations and appropriate tilt compensation. Side-facing, cropped, seated and
prop-bearing drawings need separate checks; their visibility and contacts cannot be
assumed equivalent to canonical standing. Prove a representative variant per character,
then cover the complete inventoried set and propagate qualified gestures.

Review should include idle and speech for every delivered case, plus entry/exit and motion
extremes, in the shared production consumer. Preserve downloadable MP4s and one ZIP per
review batch, as requested in the preceding operator turn. Every changed art candidate
gets a new version and review; the accepted canonical snapshot remains a recovery point.

Current consumer acceptance is distinct from Runtime commissioning. Main .env's existing
Gemini key is verified HTTP200 per SOW49; do not re-ask for credentials. Existing canonical
parts allow initial limb work while the real Runtime image-service bridge is implemented
for additional source art. No test verifier or invented authorization becomes live authority.
The original broader program and actual D5 requirements remain open.

All decisions/ruling-requests this session are filed in the SOW chain: yes.
