---
sow: articulated-production
n: 80
schema_rev: 17
project: ducktyper
status: SHIPPED
lifecycle: DESIGN-MEMO
created: '2026-09-10'
updated: '2026-09-10'
genre: sow
done_when: A moving shoulder comparison and downloadable rig preserve the approved
  artwork and motion with verified front sleeve overlap
restaufwand: 0
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/org-zeroemployeeorg
requested_by: operator correct ProfRod shoulder and torso joins 2026-09-10
---

# SOW-80: Deliver the ProfRod shoulder overlap correction

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** SHIPPED

Continues SOW79 after the operator called the overall rig great and identified the shoulder join as the remaining weak point. Legs, neck, head and wrists were relatively solved. SHIPPED denotes a delivered engineering candidate; the revised moving seam remains PENDING_OPERATOR for visual acceptance.

## Diagnosis and correction

Hypothesis: torso paint order covered complete sleeve caps, exposing angular torso contours and making the arms look behind the body. Direct evidence: the reviewed kit puts torso at7 and sleeves at5/6; the before/after sheet shows the torso's vest-like edge crossing the arms. Falsifier: if front sleeve ordering leaves the same rendered shoulder ownership or creates exposed gaps during movement, ordering alone is insufficient. Blind spot: pixel overlap and correct order cannot certify a convincing seam aesthetically.

The isolated correction pins the operator-reviewed baseline kit SHA256 `043ccfae4b9726fea3334528689353e6da0184fc3816bc9106a3b3e33107e6c5`. Its only semantic change is order: pelvis0, legs1/2, torso3, hands4/5, sleeves6/7, head8. Sleeve caps now paint in front of torso; hands remain behind cuffs. All image bytes, source mappings, dimensions, parents and pivots are unchanged. Player-v3 and its stepped paper timing, wider shoulder movement and two pose substitutions are reused unchanged. No new generation or dependency was needed.

New private instruments: `revise-shoulders-v1.mjs`, `export-v4.mjs`, `compare-shoulders-v1.mjs`, `verify-v3.mjs`, `verify-delivery-v2.mjs` under `tools/stream-instruments/open-pose-rig-v1`. README revision3 gives execution order. The comparison runs after export and supplies its referenced close-up movie. Prior numbered scripts, artwork and reviews remain intact.

## Verification

The general rig verifier passes59 checks. The shoulder-specific verifier passes9 more: pinned independent baseline; exact non-order metadata; front caps and fixed cuff ownership; identical transforms across386 motion states; zero rendered changes above y420 or below y710 in ten paper frames; actual sleeve paint replacing torso paint at both shoulders in all20 samples; output and wrong-baseline refusal; full192-frame comparison decoding. Every texture is unchanged, including approved head, neck, hands, pelvis and legs. This is an artwork and kinematics preservation proof, not a claim that every occluded pixel remains visible.

The existing browser/native comparisons pass at20 style/time pairs including pose boundaries and2.85/4.60/6.19seconds. All four new movies decode completely at24fps for eight seconds. The labeled close-up sheet and the decoded whole-character motion sheet were inspected; this does not substitute for operator visual acceptance. The remaining rounded cap seam is deliberate layered-paper geometry and still belongs in the operator's motion review.

The actual browser downloads the ZIP with matching bytes and follows all six consumer-hub links to real assets and a running rig. The bundle contains64 members,21344419bytes, SHA256 `0802aa144a2e7e823dd2facfe62c1a8b112cf361490ab5eae351ac9857ca7f67`; archive CRC and every extracted member match. Evidence JSONs alongside this SOW retain full checks and delivery receipts. The configured org gate passes, including111 tests, and all authored JavaScript modules pass Node syntax checks. No product dependency changes were made.

## Delivery and resting state

Local review: `/Users/rodbot/Documents/SA_Media/rigging/profrod-shoulder-joins-20260910-v1/candidate-v1/index.html`. It leads with an eight-second shoulder close-up: previous left, revised right, identical movement. Full-character paper/smooth views, hold controls, source images, parts and downloads follow. The ZIP includes original prompts and the previous kit. The existing `dtp4-20260909/consumer-review-v1.html` leads with this revision and preserves earlier cards; backup is `consumer-review-before-shoulder-joins-v1.html`.

Private review prerelease: https://github.com/rodriveracom/ducktyper/releases/tag/profrod-shoulder-joins-2026-09-10-v1. It targets existing product main `77c33d406d41c08457dfac52d5f1313bcc1b0781` and carries the ZIP plus four new videos. Publication bytes are checked by authenticated re-download in the accompanying receipt. This is a review artifact, not a production deployment.

PR675 remains the draft code-review vehicle. Own-branch durability push follows standing RULING-007; no main merge is asserted. The new candidate is ready for the operator to judge whether the rounded sleeve/torso seam remains coherent through both poses. Further visual correction takes a new numbered revision and preserves the approved anatomy and exact motion baseline.
