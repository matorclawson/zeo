---
sow: articulated-production
n: 53
schema_rev: 17
project: ducktyper
status: HANDOVER
lifecycle: HANDOVER
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
done_when: Twelve native and browser motion scenes, six synchronized comparisons and
  a portable review package are verified and delivered for the operator visual verdict
restaufwand: 3
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/ducktyper
requested_by: operator directive 2026-09-09
next_three_acts: '["Review natural and cutout movement per character and judge the
  joins", "Integrate PR152 after the required repository review", "Continue variant
  facial and tilt registrations plus full hand pose bilateral and lower body anatomy"]'
standdown_cause: GATE-CLOSED
standdown_ground: Completed motion review awaits operator visual verdict; product
  PR152 also requires repository review and auto merge is disabled
---

# SOW53: Natural and cutout motion review delivered

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** HANDOVER

Closes the working tail SOW52 and the initial comparative-study charter SOW51 at
operator-eyes review. This is a completed comparison delivery, not closure of the
whole articulated-production program or visual approval of new motion candidates.

## Delivered artifacts

Open `/Users/rodbot/Documents/SA_Media/rigging/dtp4-20260909/limb-style-study-final-v1/review.html`.
The existing consumer-review-v1.html now links to this page and its sharing archive;
all older source video download links remain present.

The new page contains Mator, ProfRod and Quackster, each with synchronized natural
and cutout speech, plus an expandable silent motion comparison. Left is natural;
right is cutout. There are twelve individual source MP4s and six labeled comparison
MP4s, all downloadable. The 54728257-byte ducktyper-motion-review-v1.zip contains
25 members: eighteen videos, six posters and a portable review.html. Its offline
page removes the recursive archive-download link, so all thirty media/link references
resolve to archive members and none requires a network connection.

Private candidate release:
https://github.com/rodriveracom/ducktyper/releases/tag/cast-limb-style-2026-09-09-v1

The separate source archive contains 182 files and is 121386569 bytes, SHA256
0955092ed3a1664032185103118dd6ccde3a7a5326312f8ce9e515e3205dd6b7. All tar member bytes
were compared to its manifest. GitHub's returned asset digests and sizes exactly
match the local source archive, manifest and sharing ZIP. This is a private
prerelease for candidate review and durable source retention, not motion approval.

## Completed proof

Product code is fbc2086f55cc7efe76b067ad34861c4a75099f07 on the isolated
principal/dtp4-limb-motion-20260909 branch. Full make verify and pre-push passed.
All five applicable current CI checks passed: content-lint, rigging on Node22 and
Node24, scene-cli and zeo. The older draft-only skipped run is not counted as a pass.
Twelve new appearance tests and three byte-identical accepted consumer SVG controls
are recorded in SOW52. The twelve candidate scenes retain the exact approved face
and eye resolved channels and body matrix at every one of 1494 presented frames.

All twelve production HUD videos decode completely to their declared frames,
1024-square and 12fps. Six speech tracks decode to nonzero PCM; six idle tracks
decode to exact silence. All six comparison videos decode completely at 2048x1120.
Observed video renderer: HeadlessChrome149.0.7790.0, DPR1, Remotion4.0.462,
Node24.19.0, Mac-mini.local. The web-page usability check uses separately installed
Playwright Chrome151.0.7922.34: six players, nineteen download links, advancing
playback, automatic pause of another player, exact downloaded Mator source bytes,
390-pixel mobile fit and zero page script errors. Do not conflate these two tuples.

Evidence is committed under briefs/evidence: limb-style-browser-v1-2026-09-09.json,
limb-style-package-v1-2026-09-09.json, limb-style-review-qa-v1-2026-09-09.json,
limb-style-release-v1-2026-09-09.json, canonical-limb-style-archive-v1-2026-09-09.json,
and consumer-review-motion-links-v1-2026-09-09.json. Local screenshots, full source
and frame ledgers remain in the archived media root. Package v4 is the successful
script; v3 had a missing closing parenthesis and produced no output. Review QA v1
is completed. No self-started render or package process is left unobserved.

## Review and integration boundary

The exact perceptual question is: for each character, does natural or cutout timing
fit better, and do elbow/wrist joins read as connected anatomy or intentional paper
overlap? Paper appearance, source ownership and the concealed sleeve overlap remain
candidates for that verdict. New hand poses, large presentation gestures and walking
were not rendered by this batch and are not approved by its mechanical checks.

Product PR152 is open and ready:
https://github.com/rodriveracom/ducktyper/pull/152
GitHub refused a normal merge because reviewDecision is REVIEW_REQUIRED, with no
reviews. Auto-merge is disabled for the repository. No admin override or rule change
was used. Existing operator delegation does not mechanically satisfy this repository
review gate. Corpus delivery PR667 is the durable filing path:
https://github.com/rodriveracom/org-zeroemployeeorg/pull/667

After the visual verdict, retain the chosen treatment per character or both where
appropriate. Continue SOW50's full variation inventory and registered facial/tilt
coverage, missing hand cels, opposite limbs and lower-body anatomy. The Runtime image
host bridge and full D5 production qualification also remain open; the existing main
.env credentials are available and are not the blocker. Current approved standing
consumers and their original source archive remain the recovery baseline.

All decisions/ruling-requests this session are filed in the SOW chain: yes.
