# Nine lab render measurements and explicit scale-bound proposal

sow: dt-animationstudio-SOW-01 / Comic01 Program A. ACTUAL DIAGNOSTIC COMPLETE30Oct2026 07:44:49Z; numbers due08:30Z. This is one synthetic current-catalog lab request measured at nine dimension/scale combinations, not production approval or installed1600-format capability. Source69af747ef70c4fad67a6335543cb4126d018573a stayed clean/read-only.

| Native canvas | Scale | Readiness s | First screenshot s | Repeat s | First encode s | Peak browser MiB |
|---|---:|---:|---:|---:|---:|---:|
| newsletter-1200x750-1x | 1 | 1.333 | 0.795 | 0.023 | 0.027 | 635.6 |
| pilot-1600x1000-1x | 1 | 2.339 | 1.111 | 0.032 | 0.037 | 648.9 |
| pilot-1600x1000-2x | 2 | 15.368 | 5.832 | 0.107 | 0.041 | 850.2 |
| instagram-post-1080x1350-1x | 1 | 3.637 | 5.667 | 1.905 | 0.041 | 702.3 |
| instagram-post-1080x1350-2x | 2 | 23.931 | FAIL 30.002 | 15.501 | NOT_RUN | 963.5 |
| linkedin-carousel-1080x1080-1x | 1 | 3.704 | 0.048 | 0.030 | 0.032 | 664.1 |
| linkedin-carousel-1080x1080-2x | 2 | 21.001 | 0.110 | 0.071 | 0.027 | 740.7 |
| instagram-story-1080x1920-1x | 1 | 4.874 | 5.957 | 2.001 | 0.047 | 732.9 |
| instagram-story-1080x1920-2x | 2 | 31.801 | FAIL 30.002 | 17.599 | NOT_RUN | 1044.7 |

Readiness is the actual maintained renderer stage, separate from screenshot and Sharp delivery encoding. It includes layout/font/paint settlement; Node font-service time3–5ms is transfer service, not an independent measurement of all font decoding. First baseline uses the unchanged production captureSupersampled/encodeDelivery before DOM instrumentation. Repeat is a warm same-page capture, not another cold operation. Each1600 case is explicitly canonical-planner diagnostic dimensions: current installed newsletter-panel is1200x750; these measurements do not add a1600 producer or override a command schema. All request pairs were canonically replanned for actual native geometry/rig heads/world placement, then differed only by scale.

All native1x cases completed: wholecase (two captures, encodes, browser setup/close)3.82s newsletter,4.79s1600,12.31sIGpost,4.79sLinkedIn,13.87sIGstory. At2x, IGportrait and IGstory first capture failed the unchanged30000ms screenshot limit; their restored full-filter captures failed too. A later warm repeat passing15.50s/17.60s does not override cold failure. LinkedIn2x first screenshot0.110s alone conceals21.001s readiness; pilot2x readiness15.368s plus first5.832s. Total ready-and-capture work, not screenshot alone, matters.

All actual SVG DOMs have32filters/544filter primitives/893SVGnodes, but geometry-dependent projected filter regions differ. Pilot2x summed37.48M screen pixels; LinkedIn2x87.41M yet completes. Therefore raw filter area or primitive count alone is not a valid universal refusal threshold. Summed filter areas overlap and are diagnostic work estimates, not unique output pixels.

Same-page diagnostic-only ablations at1600/2x: full first5.832s/repeat0.107s; world filters disabled0.467s; cast shadow disabled15.113s; both disabled0.368s; restored original15.185s. This supports substantial cold world-material/filter raster cost, with cast shadow alone not explaining the slowdown in that case. At IG2x, world-off11.606s, cast-off30s failure, both-off27.480s, restored30s failure; story2x similarly world-off12.119s/both-off24.584s/cast-off and restored30s failure. Mixed ordering/cache/invalidation after timeouts prevents universal primitive-only attribution from those controls. Font transfer and final25–47ms encoding do not explain the failed screenshot interval. No material/filter/font/profile/productiontimeout/source change was made. All ablation images are explicitly NOT_DELIVERY.

## Concrete bound proposed for new lab requests

Use the existing supported backend `generate-comic-carousel --scale=1` / `RenderProtocolCarouselOptions.scale:1` explicitly for newly issued lab requests after owner adoption. Preserve native canvas dimensions, exact content/cast/font/material/scene/layout and normal phone-size/content receiving. This is a recipe/request choice, not a global default change or a silent downgrade of an explicit2x request. A request explicitly requiring2x remains held for a bounded optimization and exact requalification; neither raise timeout nor silently replace its pixels. Future/actual briefs still need their own cold readiness/capture and phone quality checks: a one-character synthetic benchmark is not proof for every three-character multi-panel pilot. Rendering1600 remains unavailable through a new installed format/producer until normal implementation/integration, independent of this diagnostic.

I inspected the actual native1600x1000/1x baseline: canonical ProfRod, legible large balloon text and unchanged lab material are present. The underlying single-panel basefont64px (effective67px) corresponds to approximately16.3px at390 display width, but this is source-derived arithmetic and native inspection, not actual pilot/editor/operator phone acceptance. That acceptance remains required on each requested brief. No output quality/profile/supersampling policy was changed by this report.

## Execution and custody

One localstandard p1-20261030 original07:36:59..07:44:49, launcher0/watch0/drainclean/TMPremoved. Zero exit means all planned diagnostics completed, not that all individual captures passed. Every actual browser was created/closed by maintained public renderer API; per-case knownPID+ownbrowserPG absence positive, then finalknownIDs/groups/TMPabsence positive. No Scheduler selection was invented for local measurement. Real dt host-lock acquired/released, source69afclean unchanged. Peak browser1044.7MiB; maximum simultaneous sampled browser-plus-worker1710.9MiB. Launcher reported272MiB for its own group scope; detached browser/Node groups were independently sampled. These are observed RSS scopes, not kernel quota or whole-system memory claims.

Private immutable artifacts in /Volumes/ZeoWorkCS/zeo-evidence/ducktyper/p1-20261030:
- measurements.json: 640003B SHA256 0b3a0b44147ef5909afc6d344242832066b4a74c04ecc7465bcc17b930f2e04e
- summary-table.json: 97367B SHA256 b974fb04e85637336ad97e4860b830bbfa480680c02174e1dc147c8d5c733cd6
- positive-custody-readback.json: 1691B SHA256 18cfabb9fa455f2c00dea563d6b2109babfea28860bff18f269d7e58e93d6626

Each case also retains exact request/fullSHA, world admission/geometry, phase timestamps, RSS samples, captured-input manifests, DOM/SVG/region counts, original and diagnostic PNGs with byte hashes, and positive browser custody. Sourceauthor owns read-only cause/finite proposal, DuckTyper sole execution; no duplicate browser/native booking. Native fullgate currentR2flat d1ea/profile33e6 is separately prepared/hashconfirmed/revieweraccepted and waiting actualScheduler selection at this filing. No Native fullPASS/productPR/publication inferred.
