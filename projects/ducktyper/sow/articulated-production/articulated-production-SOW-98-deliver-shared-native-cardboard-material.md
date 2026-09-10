---
sow: articulated-production
n: 98
schema_rev: 17
project: ducktyper
status: HANDOVER
lifecycle: HANDOVER
created: '2026-09-10'
updated: '2026-09-10'
genre: sow
done_when: Reusable native cardboard material wired into production with cross-cast review and downloadable sources
restaufwand: 0
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/ducktyper
requested_by: operator selects cardboard and requests consistent automated treatment across characters and world
---

# SOW-98: Deliver shared native cardboard material across characters and world

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HANDOVER

## Delivered behavior and scope

SOW97 is implemented in ducktyper@99c2ad48c598c698b031f744e37d0033bf724e5b. This replaces the study's bespoke per-part treatment with a first-class native SVG material. `nativeCardboardSheet(artwork, bounds)` marks a physical sheet. Shared scene settings control rim, thickness, light direction, paper/edge colors and grain. Arbitrary characters, variants, props and scenery use the same function; no character names, painter indices or limb-specific material list exist in the product module. Ground: packages/rigging/src/native-cardboard.ts:5,48,63,137 and packages/rigging/docs/native-cardboard-v1.md.

The material operates on composited alpha after pose transforms and clipping. A morphology rim surrounds the visible shape in every direction, followed by directional cardboard thickness and a close shadow. Original print is drawn above that effect. The silhouette is evaluated once per material filter and reused for thickness offsets, avoiding the first implementation's repeated full-artwork filtering. Grain is clipped to the entire printed face. Source IDs are defined once, generated IDs avoid all existing scene IDs, and compiled output remains bounded. Ground: native-cardboard.ts:75,86,137. This is object-local 2.5D relief; lighting rotates/scales with the sheet, not a volumetric character or a free 3D camera.

Data flow is wired: native-vector.ts:369 admits optional scene material settings; createNativeVectorPlayback invokes the compiler at:480, validates generated references and serializes the resulting frames at:515. Existing HUD and comic production already consume that playback through the articulated surface dispatcher. The production CLI and both actual consumers were exercised. Qualification remains UNKNOWN for perceptual acceptance.

## Artifact and preservation evidence

Final source candidate: /Users/rodbot/Documents/SA_Media/rigging/native-cardboard-20260910-v1/candidate-v2. Final review: the same root's review-v2/index.html. It opens at frame101, 4.21seconds, with synchronized old/current production footage. Shoulder, waist/hip, neck and240px views are provided. The gallery uses approved ProfRod motion, two existing SVG poses each for Mator and Quackster, a mug with an open handle, a book, clouds, hills and a stage. Mator and Quackster sway as whole sheets and switch poses at4seconds; this delivery does not claim new limb rigs or new canonical artwork for them.

All26 approved ProfRod native asset trees and384 original ink-command states are exact. The adapter removes nine active legacy backing layers per frame by tracing their source-asset references; it preserves the approved ink and procedural shoulder, neck and waist corrections. The fixed count is an assertion about this source adapter, not a product renderer part list. Native material replaces those old backing silhouettes. Four additional cast SVG files are copied from the existing product assets. No provider call or dependency installation occurred.

Coverage-v1, repeated at the committed product revision as coverage-v2, produces identical reports. Across seven frames,1096 independently selected exterior boundary probes include10 misses in the previous treatment and zero misses with the new material. Shoulder and hip subregions are also reported. This is a sampled raster coverage test, not a claim about every possible pose or aesthetic perfection. The old treatment is a negative control, so the test demonstrates sensitivity to the reported failure rather than only internal consistency.

## Verification and corrected instrument

Product make verify passed at /tmp/native-cardboard-product-verify-v4.log, and the enforced pre-push suite passed again at /tmp/native-cardboard-product-push-v1.log. The first gate exposed an SVG helper named use being interpreted as a React hook; it was renamed. A later gate exposed the budget guard exceeding the cognitive-complexity limit; accounting was extracted without changing output. The final rigging tests include four-sided coverage, clipping, holes, empty sheets, overlap concealment, outer transforms, independent marked assets, deterministic seeks, invalid settings, malformed morphology and nested-sheet refusal. Org make verify passed at /tmp/native-cardboard-org-verify-v1.log; its configured gate reports absent formatter/linter/typechecker explicitly and runs its test suite.

The delivered verification-v2.json passes36 checks: all three new192-frame1024-square videos fully decode,21 decoded samples agree with their rendering reference, comic101 matches the native sampler, browser source matches the product runtime, all three videos advance in sync, pause returns to SVG, closeups and240px layout work, downloads resolve, and there are no image nodes in the native artwork or browser errors. Both cast variant boundaries, frames95/96, are sampled. Native screenshots and production frame contact sheets were inspected; operator remains the style judge. Reviewer resource IDs are prefixed per panel to prevent cross-panel SVG fragment collisions.

Do not erase verification-v1's red: dense cast footage differed from Sharp's SVG rasterization by2.04–2.20 mean byte units, exceeding the transport check's threshold2. Direct browser rendering of that same source differs from the footage by1.48–1.61, passing the unchanged threshold. Browser-versus-Sharp material rendering differs by.84–.87; the unmaterialized control differs by.253. These are rasterizer diagnostics, not evidence of a dropped animation frame. Verification-v2 retains the original failures under crossBackendDiagnostics and explicitly replaces that confounded transport reference with direct browser output. No threshold was silently widened. The independent coverage test and perceptual closeups remain separate evidence. A concurrent webpack cache rename warning did not abort rendering; all produced artifacts are checked against their source.

## Delivery and durable continuation

Portable ZIP: review-v2/native-cardboard-v1.zip,65members,23680397bytes, SHA2565aa35b82b72d80b241d699ce6ad88d5cbf62a7ee3f8c537b1c76ab689e9c6ea4. Manifest hashes and archive CRCs round-trip. Private prerelease: https://github.com/rodriveracom/ducktyper/releases/tag/native-cardboard-2026-09-10-v1, targeting product99c2ad48. It includes the complete package plus standalone fluid ProfRod and cast/world movies and the comic still. The stable consumer-review-v1.html leads with this review and retains all historical links;121local media/source links resolve. Backup: consumer-review-before-shared-cardboard-v1.html.

Private instruments and preparation histories live in tools/stream-instruments/native-cardboard-v1. Final pinned copies are compile-review-v2.mts, verify-coverage-v2.mts, package-review-v3.mts, verify-review-v2.mts, verify-browser-source-v2.mts and archive-review-v2.py. proof-record-v1.json records exact body identity to the executed preparation versions; archive-v2 additionally gates on the corrected verification report. Review template-v2 scopes resource IDs. Historical candidate-v1 and review-v1 are not delivered. Evidence JSONs are copied into this chain's evidence/ directory with native-cardboard prefixes.

Own-branch push follows standing RULING-007; product origin matches99c2ad48 and is clean. No trunk merge, force push, canonical replacement or message to another person was performed. Product PR153 and org PR675 remain the review channels. All session findings and decisions are filed in this chain: yes.
