---
sow: articulated-production
n: 38
schema_rev: 17
project: ducktyper
status: FINDING
lifecycle: HANDOVER
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
done_when: Complete facial construction and the existing rigging program with reviewed
  evidence
restaufwand: 3
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/org-zeroemployeeorg
requested_by: operator directive 2026-09-09 refine Mator and ProfRod and accept Quackster
---

# Operator verdict recorded and native mouth corrections delivered

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** FINDING

Continues SOW37. Operator accepts Quackster's exact complete-beak/face-plate speech
construction: it looks great and appears solved. Record bounded acceptance, not blanket
approval of future angles or live Runtime. The accepted video is unchanged and hash-
verified. Operator reopens Mator because its upper mouth contour looks chopped. Operator
rejects ProfRod's high narrow closed semi-smile and requests lower/wider/thicker, more
attractive proportions. Those verdicts supersede older positive controls and unqualified
size trials; a source-face geometric PASS did not measure the rejected aesthetic property.

Implemented native SVG recovery and authored smile correction in
org@daa3d63e80b1870b24391001fcde156350eac506. No new provider call, dependency or product
schema. Mator default path338 supplies a mouth-free canonical base and compact closed
cel; mid611-624 and wide161-192 are complete native mouth parts. The full wide component
includes80 alpha>=32 pixels outside the old rectangle, which had discarded upper contour.
ProfRod's new10px closed smile curve has130px painted width versus92px, with centroid
24.744px lower. The original canonical open-mouth paths88-92 are restored; the mid cel
uses those same complete native shapes. Face, chin, eyes and body remain canonical.
Preparation affines create held raster cels; runtime deformation remains rigid.

All261 native speech frames preserve pixels outside authored facial allowances:186
ProfRod,75Mator. All4 ProfRod states stay within opaque source face-fill. All14,043
protected Mator eye/brow pixels survive the base,all4 prepared states and75frames.
The current audio and exposure arrays are unchanged. Both actual EpisodeComposition
videos render with audio. The longer composition/bounded export fix avoids the outro;
first two cover frames remain, with underlying states available as native PNGs. Encoded
frames and contact images were inspected for content. Attractiveness remains operator-
judged; neither new family is artistically self-qualified. Quackster stays byte-identical.

Current instruments in tools/stream-instruments:
- dtp3-mouth-native-recon-v1.mjs, inspect original path candidates.
- dtp3-mouth-refine-prepare-v1.mjs, whole native cels and authored closed smile.
- dtp3-facial-speech-wire-v5.mts and dtp3-facial-episode-render-v5.mjs.
- dtp3-mouth-refine-audit-v1.mjs, source-face/eyes/proportion checks.
- dtp3-mouth-refine-review-v1.mjs and dtp3-mouth-refine-packet-audit-v1.py.

MEDIA: /Users/rodbot/Documents/SA_Media/rigging/dtp3-20260908.
CURRENT: mouth-refine-prepared-v1, mouth-refine-speech-v1, mouth-refine-episode-v1.
OPERATOR ENTRYPOINT: mouth-refine-review-v1/review.html. Paired before/after videos,
canonical references, four-state contacts and accepted Quackster are included. Chromium
loaded all5videos and exercised both paired controls with only the revised clip audible.
The selection.json in that directory records Quackster ACCEPTED_BOUNDED and the two
new candidates. It is embedded in the durable review packet, not a new product IR schema.

IR Bible: briefs/ducktyper-ir-bible-face-construction-v3-2026-09-09.md.
Packet: briefs/evidence/ducktyper-elders-mouth-refine-v1-2026-09-09.md.
393313bytes; SHA2568885392e4ec9c5fb7991864e446f4090bf59ea5ee3d4052dc0572805ab2a9a1e.
The audit read19embedded text records,2JPEG payloads and391 local output files against
actual sizes/hashes. Selected native mouth SVGs are included. No large archive to forward.
Published: https://github.com/rodriveracom/org-zeroemployeeorg/issues/612#issuecomment-5594312044
GitHub raw bytes and posted comment were read back and matched; publication receipt is
filed beside the packet. Full org make verify passed at the original base and integration
base: /tmp/dtp3-mouth-refine-org-verify-v1.log and-v2.log. Instrument syntax checks passed.

Integration changed during this turn. PR643 was closed as superseded by PR649, whose
reviewed head773bc7ef40d5af77b9aeba5635f7966fa840d733 contains SOW37/head5813afcc.
Preserved original revision38110eb6dadf5624a322e38d9c4773623a64d5b7 on the old remote
branch, then created principal/dtp3-mouth-refine-20260909 from the exact integration
head and cherry-picked only this turn's9-file change. Explicit file diff proved all9bytes
unchanged; full gate reran on the integration base. Existing workspace path is still
/Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-dtp3-paper-recon-20260908.
Focused dependent PR650 targets master/org-reconciliation-20260909. PR649 and its
reviewed source branch were not modified. Neither PR merge nor fresh approval is claimed.
When649 lands, check650's base and retarget to main if GitHub has not done so; preserve
reviewed bytes. Do not reopen or append new work to closed643 as if it were still active.

NEXT: operator eyes on the new ProfRod closed smile and Mator complete contour through
held speech. If rejected, revise native recipe under a fresh name and retain same timing
for comparison. Keep accepted Quackster pinned. No further generation is needed merely
because earlier trials used Nano Banana. Canonical-host, independent semantic references
and live Runtime trust/connection remain open from SOW35/37; no broad closure is claimed.
