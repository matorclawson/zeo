---
sow: articulated-production
n: 111
schema_rev: 17
project: ducktyper
status: HANDOVER
lifecycle: HANDOVER
created: '2026-09-11'
updated: '2026-09-11'
genre: sow
done_when: Deliver corrected native Mator wrist joins with verified motion closeups
  and unchanged Quackster
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/ducktyper
requested_by: operator 2026-09-11 wrist lines above both Mator thumbs
---

# SOW-111: Deliver curved Mator wrists and retained Quackster

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** HANDOVER

## Delivered repair

Supersedes SOW110. Final source is /Users/rodbot/Documents/SA_Media/rigging/mator-wrist-join-20260911-v1/mator-v3. Final review is review-v2/index.html. The operator reported horizontal lines across both Mator hands at wrist level above the thumbs; Quackster was reasonably good and is retained exactly.

The old forearm polygons extended across the cream hand and thumb cap to source y813/819, below the curved cuff at roughly y780–805. Wrist motion exposed this overlap as a straight line. The new forearm clips follow the cuff; curved hand clips exclude forearm paint, concealed hand backing covers the wrist overlap, and a short hidden continuation completes the thumb contour at the maximum wrist turn. Native geometry changes are limited to the two forearm and two hand assets. The original master, other eight assets, material, socket axes, action definitions, shoulder attachment repairs and bilateral leg sequence remain exact.

Initial local v1 retained a small proud stroke cap/backing edge. V2 fixed those but its decoded maximum wrist pose revealed a small break above the thumb. V3 adds the concealed thumb contour and is the delivered candidate. Prior attempts remain under their unique names. This is native SVG source editing; no raster replacement or new canonical drawing.

## Evidence

Four8x source probes prove the foreign palm/thumb paint is removed from the forearm layers: old counts37685,37734,9216and9216 become0 each. All384 resolved smooth/paper motion samples, including every part matrix and socket, match the prior delivered Mator exactly. All assets outside the four intended wrist layers are compared directly. Quackster character JSON and both timing videos are byte-identical to the preceding review.

The final browser gate passes49 checks across characters, timings, wrist extremes and leg poses, including native/live parity, equipment removal, live playback, held actions and mobile layout. Production verification passes28 checks: four full movie decodes plus24 native/video frame comparisons at0,31,62,96,122and170. Both new Mator videos are1024square,24fps,192frames; the two Quackster videos are retained and verified, not rerendered. Product runtime stays fb4b2b0016d899b5d609c1a5ed6c6414d063d997.

The wrist comparison is a1200x960 four-pane video: previous on the left, corrected on the right, screen-left wrist above screen-right wrist. Inspect2.60and4.00seconds. Final delivery checks gate all local links, four embedded video metadata records, the fully decoded comparison, four timestamp buttons and mobile overflow. Archive round-trip hashes, published download identity, hub link validation and the full org gate are retained in this stream evidence directory before the implementation commit.

## Durability and remaining decision

New instruments live at tools/stream-instruments/mator-wrist-join-v1; PROVEN-v2.md pins final source/tool versions. Publication target is https://github.com/rodriveracom/ducktyper/releases/tag/mator-wrist-join-2026-09-11-v1. Extract the source-and-video archive and open index.html. The stable consumer-review-v1.html points at this revision after delivery verification and retains all prior reviews.

RULING-007 covers own-branch durability; no trunk merge or product registry rewrite. ProfRod is unchanged. The operator supplies the perceptual acceptance decision; numerical checks do not declare the artwork perfect. The broader side-view, walking, facial and equipment program retains its prior disposition. One acceptance/continuation phase remains explicit.
