---
sow: articulated-production
n: 96
schema_rev: 17
project: ducktyper
status: HANDOVER
lifecycle: HANDOVER
created: '2026-09-10'
updated: '2026-09-10'
genre: sow
done_when: Three native material treatments with preserved approved motion delivered as portable comparison and actual production videos
restaufwand: 0
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/org-zeroemployeeorg
requested_by: operator approves native ProfRod and requests raised sticker or cardboard depth with fluid motion
---

# SOW-96: Deliver native paper and cardboard depth study

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HANDOVER

## Acceptance and delivered scope

The operator explicitly accepts SOW94's native ProfRod and fluid movement. That source is now the approved baseline. SOW95's style experiment is implemented at org@4fc21e56: flat illustration, raised sticker and cardboard cutout, with matching paper scenery and both timing variants. This delivery is a material comparison for ProfRod; it does not promote a new whole-cast canonical style. Fluid movement is selected by default.

Final source: /Users/rodbot/Documents/SA_Media/rigging/profrod-depth-20260910-v1/candidate-v6. The existing28-asset native scene contains the original26 byte-identical artwork assets plus authored world and grain assets. The latter carry their own deterministic tree digests, not an unrelated source-part digest. The original front artwork commands are exact in every frame, with the same uniform stage transform across treatments. Material effects add color-matrix silhouette offsets, contact/cast shadows and deterministic grain. The character sidewall depths are4canonical units for sticker and12for cardboard. The fixed upper-left light gives down/right depth offsets; a radial ground shadow contacts the feet on the stage. Source is tools/stream-instruments/profrod-depth-v1/compile-depth-v6.mts:11,33,48,59,63.

This is SVG2.5D relief: flat printed faces with explicit sidewall layers and shallow paper scenery. It is not a claim that a volumetric character mesh or general3D camera was built. The implementation uses the already-admitted native SVG primitives; product renderer remains ducktyper@9d9b7a00f9547b90f6db6347231b7a5e646455d7. No model call, dependency or product-code change occurred.

## Ground and reference boundary

The Flat Stanley Project photograph was inspected as a physical paper-object reference: https://www.flatstanleyproject.com/. Nintendo's world/stage reference is https://www.nintendo.com/en-gb/Games/Nintendo-Switch-games/Paper-Mario-The-Thousand-Year-Door-2445545.html. The primary producer interview describes choosing paper textures by use and iterating sheet counts: https://gameinformer.com/b/features/archive/2016/12/28/afterwords-paper-mario-color-splash.aspx. Its supplied Color Splash screenshot was also inspected. Those are material cues, not copied character assets. The reviewer links them; reference images are not redistributed.

The local noclip bytes establish alpha-test, blend and depth handling at PaperMarioTTYD/render.ts:141 and PaperMario64/render.ts:394-402. They do not establish a modern Paper Mario extrusion shader. The depth recipe is our own native SVG implementation, not a purported reconstruction of Nintendo's shader.

## Rejected experiments and corrected diagnosis

Candidate-v1 failed native admission because the silhouette copy duplicated the existing waist-overlap-band ID. Candidate-v2 scopes the copied local ID and its references. Candidate-v3 places the figure onto the stage; the earlier camera transform left the feet floating above it. Candidate-v4 moves grain into a deduplicated asset and corrects authored-source provenance. These versions remain as experimental records.

The first moving review passed structural checks but enlarged inspection exposed an unwanted contact shadow at the hidden head/neck cut, and some browser softness. Candidate-v5 tested separately named effect assets; its enlarged browser rendering lost part of the cream backing and was rejected. The suspected shared-render-cache cause was not established. Candidate-v6 removes the head contact shadow and sets explicit user-space effect bounds. Contact shadows remain at torso/hands; the recently approved neck construction stays covered. Source geometry remains exact. Browser antialiasing at enlarged filtered views is not claimed pixel-identical to the unfiltered control. The clean-neck and edge crops, production footage and mobile layout were visually inspected, but the operator remains the drawing/style judge.

Only candidate-v6 is delivered. Final scripts are compile-depth-v6.mts, package-depth-v4.mts, review-template-v3.html, verify-depth-v1.mts and archive-depth-v2.py. Earlier scripts remain append-only records. The six final movies are hud-flat/sticker/cardboard-smooth/paper-v2; comic output is comic-cardboard138-v2.

## Verification and delivery

verify-depth-v1.mts passes81 checks on review-v2. It independently compares all1152 front command states to the approved baseline, retains all26 original assets, admits all six hash-bound native scenes, fully decodes the six192-frame1024-square videos and compares48 decoded frame samples to the actual native sampler. It also checks the comic138 output, six browser/native comparisons, synchronized production playback, pause-to-SVG behavior, startup in fluid mode atframe138,240px layout, no horizontal overflow, source links and absence of image elements in the native preview. Playback advances with less than the required90ms inter-video difference; the measured report contains the actual times. The1152 count describes command preservation, not1152 independently approved visual frames. Mobile verification is a390px Chromium viewport, not a physical-phone performance claim.

Full org make verify passed at /tmp/profrod-depth-org-verify-v2.log. New production renders supply media evidence against the unchanged product renderer. Governed reports are copied into projects/ducktyper/sow/articulated-production/evidence with profrod-depth prefixes. Native qualification remains UNKNOWN for this unapproved material style.

Open /Users/rodbot/Documents/SA_Media/rigging/profrod-depth-20260910-v1/review-v2/index.html. It starts at5.75seconds, full stage, fluid movement. Play uses synchronized production movies; pause and scrubbing use exact native SVG frames. Character, hair/neck, cut-edge and240px views are selectable. Six scene JSONs, six standalone SVG snapshots, original26 SVG parts, six movies and the comic still are downloadable. The stable consumer-review-v1.html leads with this material study, preserving previous entries; backup is consumer-review-before-depth-study-v1.html. All115 hub links resolve.

Package: profrod-depth-study-v1.zip,67members,25675660bytes, SHA256a89fe4fab91a484c5829bfa4d62619b6e903dc155522100f3e24db3ccf6c5bd1. Payload hashes and ZIP CRCs pass. A fresh download into /tmp/profrod-depth-release-check-v1 has the identical hash, recorded in profrod-depth-release-download-v1.json. Private prerelease: https://github.com/rodriveracom/ducktyper/releases/tag/profrod-depth-study-2026-09-10-v1. It contains the complete package plus standalone fluid movies and the cardboard still; all paper-timing videos are in the ZIP.

Org draft PR675 and product draft PR153 descriptions link this study. Own-branch durability follows existing RULING-007; no main merge, canonical replacement or external message was sent. All session findings and decisions are filed in this SOW chain: yes.
