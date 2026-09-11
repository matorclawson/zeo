---
sow: articulated-production
n: 87
schema_rev: 17
project: ducktyper
status: SHIPPED
lifecycle: DESIGN-MEMO
created: '2026-09-10'
updated: '2026-09-10'
genre: sow
done_when: Reported outer waist gap closes through motion with unchanged artwork outside
  the upper pants band
restaufwand: 0
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/org-zeroemployeeorg
requested_by: operator close the waist gap at 4.21 seconds by extending pants upward
  2026-09-10
---

# SOW-87: Extend pants overlap beneath torso tilt


**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** SHIPPED

Follows the operator's near-approval of SOW86 and the precise remaining gap at4.21 seconds on screen-right beneath the sweater near the d. Scope is the upper pants overlap through torso tilt. SHIPPED means review delivery, not aesthetic approval.

## Correction and rejected draft

Player22's cropped pelvis starts below the tilted sweater at the outer tip. SOW86's interior trouser columns missed this silhouette gap. Player23 adds one1024px-video pixel of upper pants paint; the opening shrinks but remains at the outer tip. Player24 uses one pixel at the established240px display size, equal to1254/240 canonical pixels or4.2667 pixels in the1024px video. This fully covers the observed opening. A24-canonical-pixel-high strip of existing pelvis paint is drawn before the ordinary pelvis image, shifted upward and constrained by the existing trouser-side clip. The rest of the pelvis, legs and crotch remain in place. No source PNG changes or bone transforms are introduced.

Player24 used a nested SVG viewport. Browser validation caught the review controls resizing that viewport along with the root figure. Player25 uses a normal SVG clipping group and leaves one root SVG per panel. Candidate-v1 is retained as the failed browser draft. Player25 and candidate-v2 are the delivered correction. Supported commands: export-waist-overlap-v2, verify-waist-overlap-v2 and verify-waist-overlap-review-v2 in tools/stream-instruments/shoulder-transition-v1.

## Verification

The new detector checks six outer waist columns for light pixels between dark sweater and pants contours. It sweeps all192 frames of each8-second paper/smooth cycle and the explicitly reported4.21-second time in each style:386 states. The previous renderer produces372 gap-pixel observations; the correction produces0. At4.21 the count falls from10 to0 per style. Every rendered pixel outside the upper pants band matches player22 exactly. Removing the one overlap command leaves all prior draw commands byte-identical. This is a regression check against the actual outer-edge failure, not the interior probe that missed it.

All34 browser/video checks pass, including complete decodes of three192-frame videos,24 old/new browser/native frame comparisons including4.21, waist/full views, actual240px rendering, mobile overflow, links and browser errors. Frame101, the nearest24fps frame to4.21, is separately decoded and inspected at8x magnification. All28 original source/part identities and nine module syntax checks pass. Configured make verify is the repo gate. No new package or credentials are needed; full native SVG migration remains outside this local refinement.

## Delivery

Review: /Users/rodbot/Documents/SA_Media/rigging/profrod-waist-overlap-20260910-v1/candidate-v2/index.html. It begins at4.21 in waist close-up and retains neck/full/240px views, synchronized timing, previous/corrected source videos and reusable players. The stable consumer hub leads with this revision, backed up first as consumer-review-before-waist-overlap-v1.html.

Archive profrod-waist-overlap-v1.zip: 66 verified members, 20249950 bytes, SHA256 835bccaa3f5da9c55eb0b245914aed7ca57ff5fc502294dab08114eb82c08c69. Private review release: https://github.com/rodriveracom/ducktyper/releases/tag/profrod-waist-overlap-2026-09-10-v1. Draft PR675 carries the source. Own-branch durability follows RULING-007; proof instruments remain private under RULING-049. No main merge or production promotion is performed.

All decisions and findings this session are filed in the SOW chain: yes.
