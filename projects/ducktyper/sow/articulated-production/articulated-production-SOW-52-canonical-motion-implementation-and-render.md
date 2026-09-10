---
sow: articulated-production
n: 52
schema_rev: 17
project: ducktyper
status: PROGRESS
lifecycle: DECISION-RECORD
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
done_when: Canonical dual style code and source corrections are committed with full
  gate evidence and the browser review completion path is durable
restaufwand: 3
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/ducktyper
requested_by: operator directive 2026-09-09
---

# SOW52: Canonical motion implementation and render evidence checkpoint

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** PROGRESS

Continues SOW51. Product commits ac253536 and fbc2086f are pushed on
principal/dtp4-limb-motion-20260909. Draft PR152 is open. The full make verify gate
and normal pre-push gate passed on matormini; the only initial gate failure was
Sonar's duplicated height attribute string, fixed with a shared constant.

## Implemented contract and checks

DrawingSchema now accepts optional bounded paperAppearance. resolvePart carries it
only from the selected visible drawing. renderResolvedSvg uses that drawing's alpha
for a border and directional shadow in drawing coordinates. It uses the shared
production path, not a review-only pose renderer. Twelve tests pass: actual ink,
edge and shadow pixels, exact drawing switch boundary and reverse seek, same-named
parts across actors, transform scaling, zero effect, strict fields and finite ranges.
All three previously approved consumer frame-zero SVGs are byte-identical; receipt
is briefs/evidence/limb-appearance-accepted-regression-v1-2026-09-09.json.

The final source batch is SA_Media/rigging/dtp4-20260909/limb-style-study-final-v1.
It contains twelve admitted scenes: Mator, ProfRod and Quackster, speech and idle,
natural and cutout, 1494 total presented frames. Source profile v4 is committed at
content/rigging/limb-style-study-v4/profiles.json. The final builder v7 verifies
rigid limb matrices and exact approved face/eye resolved channels and body matrix
at EVERY frame, exact source audio and original raster asset retention, reverse
seeking and half-open end behavior. Eighty-four sampled native stills include entry,
exit and gesture extrema; every sampled painted bound stays inside the delivery.
This is not a claim of all-frame paint qualification or semantic anatomy approval.

## Construction findings and corrections

Outward rotations exposed unpainted joints and ownership artifacts in the retained
B pieces. Versioned profiles explore a restrained inward conversational range first;
large presentation, additional hand poses, opposite limbs and legs remain open.
ProfRod's sleeve had 1422 source pixels, including an outer strip, assigned to the
body. They now move with the sleeve. A further 2856 opaque source pixels form a
bounded upper-sleeve overlap. Quackster's hand carried 1810 hood/edge pixels; they
are returned to the body. New assets preserve those original pixel values, while
all original assets remain registered and available. The face and eye assets were
not repainted. These are explicit candidate ownership/overlap polygons to inspect,
not mechanical evidence that each polygon is an anatomically correct registration.

Natural uses coordinated eased proximal/wrist timing. Cutout holds limb exposures
for two delivery frames, delays wrist timing and adds small borders/shadows to limb
drawings. Both preserve the approved speech and standing timing. Plain natural joins
are not a claim of photorealistic deformable anatomy. Body, sleeve and hand stay rigid.

## Failed instruments and completion path

Builder v1 omitted the speech register required by strict scene admission; v2 added
approved consumer metadata but omitted explicit idle hold audio. V3 uses the package's
pinned sharp library and explicit hold metadata. A mixed-library native run dropped
body paint where browser rendering retained it; a standalone pinned-library render
restored it. Do not trust that failed thumbnail as evidence of source disappearance.
V4's new assets left unreferenced original bindings and admission correctly refused;
v5 retains the original registered drawings and selects new drawings. V6 adds the
source overlap; v7 adds per-frame accepted face and eye equality.

Browser renderer v1 incorrectly assumed an idle movie has no audio stream. Remotion
muxes a silent AAC stream. Full PCM decode measured exactly zero peak. Renderer v2
checks decoded silence for idle and nonzero decoded speech, plus complete frame count,
resolution, clock, ffmpeg decode, source hashes and observed browser tuple. It is
currently running, not abandoned. Run it from the product worktree so Remotion's cache
belongs there. The accidental org .remotion cache was moved to SA_Media as an owned
artifact, not committed. Package v2 expects browser-final-v1, creates six labeled
synchronized comparisons, a portable HTML page, eighteen MP4 links and a CRC/byte-checked
ZIP. Complete browser render, package and browser usability checks before final handover.

Next SOW must close this working tail with completed artifact links and scoped visual
review. SOW50's variation registration/facial/tilt work and the broader Runtime, D5,
bilateral/leg and pose program remain open. Existing .env credentials are available.

All decisions/ruling-requests this session are filed in the SOW chain: yes.
