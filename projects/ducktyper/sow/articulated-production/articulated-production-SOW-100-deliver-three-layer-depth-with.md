---
sow: articulated-production
n: 100
schema_rev: 17
project: ducktyper
status: HANDOVER
lifecycle: HANDOVER
created: '2026-09-10'
updated: '2026-09-10'
genre: sow
done_when: Three visible cardboard layers preserve continuous silhouettes and approved movement in a portable production comparison
restaufwand: 0
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/ducktyper
requested_by: operator requests restored beige middle layer and perceived depth
---

# SOW-100: Deliver three-layer depth with continuous cardboard silhouettes

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HANDOVER

## Delivered refinement

SOW99 is implemented in ducktyper@127d86314a78f3ec930d1927337ab862a51cc919. The shared material has a light paper face, beige core and dark brown backing. Default depth returns from9to12units, matching the original depth study; rim remains5. New core color #c6ab7c and coreFraction .55 select the upper sidewall band, while the lower band retains #96734b. Paper color remains #eee1c5. Fraction0 reproduces the prior single-color sidewall, fraction1 uses core color throughout, and depth0 renders paper only. The depth slices share the same composited alpha and continue to follow clipped, moving artwork. Ground: packages/rigging/src/native-cardboard.ts and packages/rigging/docs/native-cardboard-v2.md at the product commit.

All576 input frame command trees and every asset tree are exactly preserved across smooth ProfRod, paper-timed ProfRod and cast/world scenes. Only scene material settings change. Mator and Quackster still demonstrate existing SVG poses with whole-sheet sway, not newly authored limb rigs. The beige core applies to every marked character, prop and scenery sheet through the production playback already wired in SOW98. No new provider call, dependency, canonical redraw or trunk mutation.

## Render and acceptance evidence

Open /Users/rodbot/Documents/SA_Media/rigging/native-cardboard-layers-20260910-v1/review-v1/index.html. The comparison starts at4.21seconds and contrasts continuous two-layer and continuous three-layer treatment. Shoulder, hip/waist, neck and240px views are included. Playback uses synchronized production movies; pause/scrub uses native SVG. The old side is explicitly frozen with coreFraction0 and verified against its original movie, so the updated default does not silently restyle the control.

Actual HUD outputs are hud-profrod-v1, hud-profrod-paper-v1 and hud-cast-world-v1 under the same root. Comic output is comic-slides-profrod-v1 at frame101. Verification-v1 passes46 checks, including full decode of all three192-frame1024-square videos,21 sampled frames against direct browser rasterization, the comic, old-control identity, browser behavior, synchronization, closeups,240px layout and source links. Independent pixel probes on the sun's lower edge find the expected paper RGB238/225/197, beige198/171/124 and brown150/115/75 in all three production source scenes. This verifies visible bands, not just parameter presence. All1096 sampled silhouette boundary probes remain covered, including shoulder and hip regions. Coverage is retained separately from stylistic acceptance. Browser closeups and cast/world images were inspected; qualification remains UNKNOWN pending operator judgement.

Focused native suites pass23tests. The new behavioral test separately samples all three bands, unchanged red print, zero/full core fractions, zero depth and invalid fractions. Full product make verify passed at /tmp/cardboard-layers-product-verify-v1.log; enforced pre-push gates passed again at /tmp/cardboard-layers-product-push-v1.log. Org make verify passed at /tmp/cardboard-layers-org-verify-v1.log, with absent formatter/linter/typechecker explicitly reported by that corpus gate. Doctor validates this SOW before filing.

## Preview discrepancy and bounded diagnosis

Initial in-process Sharp cast PNG previews omitted the scenery, while ProfRod previews did not. The world asset trees were exactly equal between those inputs. Production Chromium showed all scenery; the exact saved SVG also rendered the scenery correctly in fresh Sharp processes. Probes at depth9/12, core fractions0/.55, renamed generated IDs and the parser's unlimited option all retained the sun. Thus neither a material-geometry omission nor an ID-renaming fix was established. The root cause of the initial batch discrepancy remains unknown; no product workaround or parser-limit bypass was shipped.

Final compile-layers-v2.mts uses the production browser for preparation PNGs. It was executed into candidate-v2, and its three scene JSONs and three standalone SVGs are byte-identical to candidate-v1's delivered native payloads. Corrected browser previews contain the entire world. The questionable initial Sharp PNGs are not in the package. Delivery verification uses direct browser rendering as its transport reference, retaining the SOW98 lesson about cross-rasterizer comparisons. Evidence: cardboard-layers-browser-previews-v1.json in this chain's evidence directory.

## Delivery and continuation

Package: review-v1/native-cardboard-layers-v1.zip,62members,22099190bytes, SHA256189d3b56029757ced1cab9628b1f41abbbd7470f55581e0b74325ad4ace8d156. Archive CRCs and payload manifest hashes round-trip. Private prerelease targeting product127d8631: https://github.com/rodriveracom/ducktyper/releases/tag/native-cardboard-layers-2026-09-10-v1. It supplies the full package plus standalone smooth ProfRod and cast/world movies and the comic still. All source SVGs and scene JSONs are included in the ZIP.

Stable consumer-review-v1.html now leads with this comparison and preserves historical entries;126 media/source links resolve. Backup: consumer-review-before-three-layer-cardboard-v1.html. Source payloads used in the review are candidate-v1; browser preview preparation is candidate-v2 with the verified identical native payloads. Instruments are tools/stream-instruments/native-cardboard-v1/compile-layers-v2.mts, package-layers-v2.mts, verify-layers-v2.mts, archive-layers-v2.py and review-layers-template-v1.html. Pinned package/verification/archive copies differ only in their proven-at header from the executed preparation versions; the browser compiler's deliberate change is described above. Evidence JSONs carry the cardboard-layers prefix.

Own-branch durability follows standing RULING-007. Product PR153 and org PR675 carry this delivery; no main merge, force push or external message was sent. All session findings and decisions are filed in this chain: yes.
