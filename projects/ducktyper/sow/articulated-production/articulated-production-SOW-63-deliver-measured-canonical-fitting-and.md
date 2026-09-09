---
sow: articulated-production
n: 63
schema_rev: 17
project: ducktyper
status: HANDOVER
lifecycle: HANDOVER
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
done_when: Portable review and source clips pass canonical proportion regression joint
  checks and make verify
restaufwand: 3
sow_repo: example-org/org
work_repo: example-org/ducktyper
requested_by: operator canonical ground truth fitting following SOW62
next_three_acts: '["Review canonical-fit-v10/review-v9.html against originals", "Apply
  any operator correction through the recorded fitting loop", "Continue approved variants
  and episode integration"]'
standdown_cause: DOD-MET
standdown_ground: Measured candidate and complete source clips delivered with passing
  portable and proportion regression checks
---

# SOW63 — Measured canonical fitting and repaired anatomy

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** HANDOVER

Completes SOW62 at the operator visual-review boundary on matormini. The broader articulated-production program remains open. All decisions and findings this session are filed in this chain: yes.

## Delivery

Open `/Users/rodbot/Documents/SA_Media/rigging/dtp4-20260909/canonical-fit-v10/review-v9.html`. The portable archive is `ducktyper-canonical-fit-v2.zip`, 72,242,025 bytes, SHA256 `40daebb859a3c4067f219db2addb321e1ffb99f760db3de8d9079dd708e94485`, 183 members. It includes 48 transparent drawings, three manifests, six source MP4s, three comparison MP4s, eighteen assembled poses, canonical targets, before/after boards, residual heatmaps, search histories and the offline workshop. The existing consumer hub receives the new review and download links while preserving prior deliveries. Candidate release: https://github.com/rodriveracom/ducktyper/releases/tag/cast-authored-parts-2026-09-09-v1 . Publication receipts are verified separately before this session ends.

Evidence and source selection: [canonical-fit-v1-2026-09-09.json](../../briefs/evidence/canonical-fit-v1-2026-09-09.json). The archive includes selection.json distinguishing the selected ProfRod v4 raster trace from the rejected v5 trace; the selected trace is fit/profrod-raster-search-selected.json.

## What changed and what improved

ProfRod has a sleeve-free trunk, concealed waist bridge and full loose trouser legs. A constrained 117-candidate overlap search selected 1.275 times leg scale and 0.75 hip spread, compensating vertical overlap so every upper-body rest transform stays fixed. Whole sleeves still rotate only at shoulder and wrist; nine active parts, no elbow nodes. This closes the rectangular upper-crotch gap without the previous shorts-over-tights construction.

Mator has a broad three-quarter chassis with a better-positioned neck opening, solid hip cylinders replacing duplicated lower-leg shells, corrected forearm attachment landmarks, and fitted asymmetric rest placement and dimensions. His presentation camera pans 60px right to contain the complete gesture envelope; physical rig parameters and fixed evaluation images are unchanged by framing.

Quackster retains all sixteen drawings and his accepted rest proportions. Open-hand pivots now match separately annotated cuff centres within one source pixel, and these drawings paint behind the sleeve cuff. Both open gloves retain overlap and fully covered wrist-centre patches across six poses and both sleeve drawings. Source annotations have approximately four-pixel uncertainty; the numerical pivot residual is not anatomical subpixel truth.

After removing whole-character size and translation from both comparison candidates, ProfRod pixel MAE falls 13.1498 to 10.3710, a 21.1 percent reduction, and silhouette IoU rises 84.75 to 91.65 percent. Mator MAE falls 32.6655 to 21.7543, a 33.4 percent reduction, and IoU rises 79.25 to 90.06 percent. Fixed-canvas reductions are separately recorded, approximately 21.6 and 46.5 percent; the size-normalized results establish that improvement is not merely global resizing or recentering. Quackster global rest metrics remain unchanged because its open variants are the scoped correction.

## Fitting and verification

The private instruments invoke the existing product compareVectorFidelity and diffRawBuffers implementations by reference. Canonical PNG hashes and a fixed 760px target height are immutable. Manually annotated semantic envelopes and shoulder/wrist/hip landmarks guide bounded coordinate descent; actual raster residuals refine within an anatomical trust region. The selected ProfRod/Mator paths plus final pants grid contain 12,801 parameter evaluations. This is constrained asset fitting, not model-weight training or a proof of a global optimum.

Latest fitting instruments: optimize-v5 for Mator, optimize-v4 plus pants-search-v4 for selected ProfRod; seed-v1 and mator-repair-v1 import selected art. Pants-repair-v1 records the rejected alternate drawing. Delivery uses player-v2, stills-v2, video-v2, review-v4, qa-v2, package-v2 and portable-qa-v2, all under tools/stream-instruments/dtp4-canonical-fit-. Evidence uses evidence-v3, joints-v1 and proportions-v1. The final camera is declared in kit.canvas.viewBox and framing.json.

All 810 tested parent/child combinations retain painted overlap; both open Quackster cuffs receive an additional 24-case sweep. Exact A/A comparisons are zero and translated controls fail identity at two resolutions. All 1,152 source frames and 576 comparison frames decode. Every source-frame geometry corner fits its declared review viewBox. All 48 alpha/ownership/hash checks pass, complete body poses hold in cutout mode, natural mode interpolates, final rest is exact, and hand swaps retain sockets. The extracted ZIP opens with networking blocked, all characters and canonical references render, source PNG/MP4 downloads match bytes, SVG exports embed images, mobile fits 390px, and browser errors are empty. make verify passes the configured corpus gates and 111 tests; JavaScript instruments also pass syntax checks.

## Rejected iterations and limits

Bounding boxes alone detached ProfRod shoulders, so actual joint landmarks and interior-paint penalties were added. An A/A test exposed unequal SVG-versus-PNG rasterization scales in the comparison call; both inputs now rasterize at the common native size before comparison. Mator's initial fitted silhouette still exposed a neck hole and duplicated boot shapes, requiring art repairs rather than more scaling. Three imagegen edit calls ran; two supply selected artwork, the alternate ProfRod hip-tab sheet was rejected after assembly. The initial pants grid omitted the cosine of the pelvis rotation in its vertical compensation and failed its invariant; v2 fixes it. A 90-percent ochre-only ROI gate rejected legitimate dark seams; a cream-area gate also counted intentional vertical sticker borders. These rejected instruments and trials remain preserved. The final test checks paint coverage and substantial ochre presence, reports cream coverage, and still routes clothing appearance to operator eyes.

Manual envelopes include inferred hidden coverage and are not exact segmentation labels. Rest error still includes paint, expression and perspective differences. The tests establish measured improvement and functional assembly; they do not confer visual acceptance. No canonical production asset or episode adapter is promoted by this delivery. Resume with the operator verdict on proportions and joints, apply any remaining concrete corrections through this measured loop, then continue approved variants and episode integration.
