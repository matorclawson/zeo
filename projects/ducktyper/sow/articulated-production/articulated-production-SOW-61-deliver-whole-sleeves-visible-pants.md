---
sow: articulated-production
n: 61
schema_rev: 17
project: ducktyper
status: HANDOVER
lifecycle: HANDOVER
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
done_when: Whole ProfRod sleeves visible hands waist and crotch plus smaller Mator
  arms and larger Quackster hands delivered in verified review
restaufwand: 3
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/ducktyper
requested_by: operator whole sleeve and dimension correction following SOW59
next_three_acts: '["Operator reviews the three scoped corrections", "Incorporate the
  visual verdict without replacing unapproved canonical art", "Continue variants and
  episode integration after acceptance"]'
---

# SOW61 — Whole sleeves, visible pants and corrected arm dimensions

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** HANDOVER

AGENT execution on matormini. Completes SOW60's three operator-requested corrections at the visual-review boundary. The broader program remains open.

## Delivery

Open `/Users/rodbot/Documents/SA_Media/rigging/dtp4-20260909/authored-whole-sleeve-revision-v3/review-v7.html`. The existing consumer review links to this revision and retains all previous review/source-video links.

Sharing archive: `ducktyper-whole-sleeve-revision-v1.zip`, 48,651,256 bytes, 134 members; SHA-256 `0f089b253fab6a5c2074f210c545e9e387faa58961610bb98e94941ae3b43474`. It contains 48 transparent drawings, three manifests, the offline workshop with always-visible canonical references, 18 assembled SVG/PNG poses, three reference-comparison boards, six source MP4s and three comparison MP4s. Private candidate release: https://github.com/rodriveracom/ducktyper/releases/tag/cast-authored-parts-2026-09-09-v1 . Earlier revisions remain available as history.

## Scoped corrections

Mator upper-arm shells are 200px high instead of 235 and forearms 175 instead of 210: reductions 14.9% and 16.7%. All sixteen Mator component PNGs are byte-identical to SOW59; all other drawing registrations are unchanged. His accepted body proportions and artwork are retained.

Quackster hand drawings are 150px high instead of 105, a 42.9% increase. The wrist anchors move inward to produce deeper cuff overlap. All sixteen Quackster component PNGs and all non-hand drawing registrations are unchanged. The staff follows the enlarged gripping hand through the existing attachment chain.

ProfRod now has exactly nine active parts. Each arm is one authored full sleeve, directly parented to the torso shoulder socket, and each hand is directly parented to that sleeve's wrist. No upper-arm or forearm node and no elbow socket remain. Whole straight/bent sleeve drawings replace the previous four segment drawings in the sixteen-drawing atlas. Shoulder motion carries the complete gesture; there is no independent elbow transform. The sleeve selector now works for both ProfRod and Quackster.

ProfRod hands paint at order 50, after torso 30, head 40 and sleeves 20. His pullover is shorter, 240px instead of 290; the pants attachment is below the hem, with a newly authored waist/crotch panel and 185px lower trouser/shoe pieces instead of 205. Two imagegen edits authored the whole sleeves and then shortened the initially over-tall crotch panel. Exact prompts and source paths are included. No original canonical production asset or episode renderer was replaced.

## Direct evidence

The correction instrument removes each hand from the complete rendered assembly and counts changed opaque hand pixels. Across six poses, two sleeve drawings and three hand states, the minimum ProfRod hand contribution is 96.08%. This checks visibility in actual output rather than only the paint-order numbers. Waist and crotch landmark patches below the pullover contribute 153 and 135 changed pixels respectively. These are mechanical visibility checks, not aesthetic approval.

Across the same pose/drawing combinations, every Quackster hand intersects its sleeve mask at the cuff; the minimum shared area is 1,489 pixels at 550x520. Preservation checks compare all 32 Mator/Quackster PNG hashes to SOW59 and assert all unrequested drawing registrations remain identical. Rig checks prove ProfRod torso-to-sleeve-to-hand topology and absence of elbow nodes.

All 48 alpha/ownership/hash checks, whole-body hold checks, hand attachment checks and source-frame stage-containment checks pass. All 1,152 source frames and 576 comparison frames decode. The extracted ZIP opens with external networking blocked; canonical originals stay visible; PNG and MP4 downloads match source bytes; saved SVGs embed images; the mobile layout fits 390px with no page errors.

Evidence: [source, prompt, correction and package pins](../../briefs/evidence/whole-sleeve-corrections-v1-2026-09-09.json). Final register is whole-sleeve-register-v3, correction-proof-v2, and the other whole-sleeve instruments are v1.

## Preserved iterations and instrument correction

Revision-v1 had an over-tall upper pants panel that left very little lower trouser showing. A targeted imagegen edit shortened it. Revision-v2 exposed the waistband but left a gap at the hem; registration-v3 seats the panel against the pullover. Only authored-whole-sleeve-revision-v3 is the delivered media root.

Correction-proof-v1 incorrectly imposed an arbitrary 65% contribution threshold on the entire pelvis drawing, including intentional overlaps and same-colour pixels beneath it; it measured 57.14% and failed. That test did not match the operator's requested visible waistband and crotch. Version 2 retains the whole-panel measurement as evidence, grades the two requested landmark patches directly, and keeps the hand-visibility threshold unchanged. This is not a claim that every hidden attachment pixel must be visible.

## Resume

The operator judges the three corrections against the original and the previous revision. In particular, assess ProfRod's pants construction and shoulder silhouette, Quackster's hand scale/cuffs, and Mator's arm mass. Mechanical PASS does not grant visual acceptance. Incorporate that verdict before canonical promotion, expression/costume expansion or episode integration.
