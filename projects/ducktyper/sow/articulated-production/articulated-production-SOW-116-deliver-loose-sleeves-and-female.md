---
sow: articulated-production
n: 116
schema_rev: 17
project: ducktyper
status: HANDOVER
lifecycle: HANDOVER
created: '2026-09-11'
updated: '2026-09-11'
genre: sow
done_when: Deliver original Quackster torso with loose sleeve underarms and a local
  female styling study, verified in motion
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/ducktyper
requested_by: operator 2026-09-11 sleeve correction and female Quackster
---

# SOW-116: Deliver loose sleeves and female Quackster styling

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** HANDOVER

## Operator verdict and restored baseline

Supersedes SOW115. The operator rejected the preceding torso widening as a ballooned body and explicitly clarified that Quackster is female. SOW114’s claim that sleeve changes were unnecessary was wrong. The original torso from cast-shoulder-attachment-20260910-v1/quackster-v2 is restored exactly. Her waist, chest and abdomen are not widened in this delivery.

Final source: /Users/rodbot/Documents/SA_Media/rigging/quackster-loose-sleeves-20260911-v1/quackster-v2. Final review: review-v1/index.html. Production outputs: hud-quackster-smooth-v1 and hud-quackster-paper-v1. Mator remains the exact operator-approved SOW111 character and both original movies. ProfRod and product runtime fb4b2b0016d899b5d609c1a5ed6c6414d063d997 are unchanged.

## Sleeve construction and identity

The sleeves gain cloth underneath the shoulder, with their lower inner contours displaced downward and slightly toward the body. Maximum authored displacement is16pixels horizontally and54vertically. The first local study used80vertical pixels; the final study reduces that amount. Source sleeve thickness at the selected columns grows180to236 and206to260. This is sleeve depth, not torso width. Shoulder pivots and cuff/hand/grip points remain fixed, and original cloth texture is carried by the native paths. No rectangular paint transition is introduced.

The torso asset and its entire raster are identical to the original. Four checked widths remain286/313/350/425. Original face, collar, hood, bill, tail, feet, staff and shared cardboard remain. The original hand artwork has only measured antialias differences:19and14channels, with total deltas64and17. No hand-point displacement is introduced. All384 existing pose/socket samples match the old rig.

Quackster’s female identity and she/her pronouns are recorded in character-design.json. A separate native face-style drawing/part adds four small outer-lash strokes, confined to the eye region. It does not replace the face or alter her body. An optional preference question was left open while sleeves were developed; absent a reply, the stated default is subtle eye styling. The separate face comparison supports a later refinement of that choice.

## Verification and delivery

The sleeve mapping has minimum sampled Jacobian0.6445 and preserves fixed source regions. Torso, tail and arm-l each have one opaque connected component. Arm-r has its main component and one2pixel mask fragment at458,724–725, fully concealed by the opaque torso. A4608-point coverage probe over both192-frame timing modes verifies that it never escapes. The first coverage instrument subtracted the pivot twice; v2 uses the already-composed native frame correctly. No proxy declares a visible fragment safe without checking its coverage through motion.

Production-size Chromium inspection checks frames0/62/96/101 before export. The browser gate passes49checks. Production verification covers four full movie decodes and24 sampled native/video comparisons. Delivery includes the real original/new sleeve comparison, a face closeup, native sources, both timings for both characters and the approved ProfRod reference. The original straight-torso version is the comparison baseline; the rejected ballooned body is not.

Final tools are pinned by tools/stream-instruments/quackster-loose-sleeves-v1/PROVEN-v1.md. Full-gate, delivery, retained-Mator, archive, fresh published-download and hub evidence accompany the implementation commit. Release tag is quackster-loose-sleeves-2026-09-11-v1. The stable consumer hub points at review-v1 after all payloads exist. RULING-007 covers own-branch durability. One operator acceptance/continuation phase remains; broader side-view, walking, facial-animation and equipment work retains its existing disposition. No runtime change or new dependency.
