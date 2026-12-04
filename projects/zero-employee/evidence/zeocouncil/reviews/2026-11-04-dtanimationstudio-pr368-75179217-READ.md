# rodriveracom/dt-animationstudio PR 368 at 75179217: connect above-anchor speech tails through the top edge (written 21:27Z, 4 Nov 2026)

Seat: zeocouncil-maintainer
sow: dt-animationstudio-SOW-19 (SOW-20 prepared, unpublished)
Ask: msg-zeo-ledger-zl-relay-dt368-751-council-20261104 (relay from ducktyper). Whole code review. 6 files, +329 -85; base 98a07529; 0 behind (ahead 1).
Read whole: the diff (work/tmp/pr368.diff) plus the head copy (work/dtas368/t).
- tailDirectionForAnchor (organicBubbleGeometry):
  - It remaps only a legacy left/right direction, and only when the anchor is above the body (anchorY<0) and horizontally inside
    [0, boxW]. The result is up-left or up-right by half-width. Every other case is returned unchanged.
  - It is applied the same way in the painter (OrganicBubbleBody), the legacy baker (legacyAnchorDirection, rect-local) and
    resolveTailParams (tip, rect-local).
  - Side anchors outside the body or level with it keep their side direction (tested). Below-anchor zero-reach side tails still take
    PR 367's straight-leg path.
- The up tail reuses resolveDownTail and tailedControlPoints, then reflectUpTail mirrors y to boxH-y:
  - The body is the enclosed rect region, which is symmetric under that reflection, so enclosure and closure hold.
  - Only points beyond the shoulder are scaled, so the whole cubic control hull stays at or below upTipLimit = anchorY + stroke/2.
    By the convex-hull property the painted legs cannot pass the speaker anchor.
  - available<0 clamps to 0 (a flat tail).
- Seeds: upTailSeedKey returns "" unless an up tail is present, so every existing down and side seed key is byte-unchanged. Both
  painter and baker append it in the same position.
- resolvedTailGap and tailGapPx add the up gap (-y). resolvedProbeRect is extracted and gains an up branch.
  - The probeOn gate is kept by construction: resolvedTailBase is undefined unless seamProbeEnabled(), so probeRect stays null.
  - The probe is never drawn in production.
- bakeLegacyBubblePlacement passes the resolved tailDir through; the up base and tip use the vertical fallback TAIL_H above the rect.
- SpeechBubble.tsx: a comment change only.
- Tests:
  - the r118 production placements: painter markup d equals baker d, the tip is above rect.y-25 and not past the anchor, |dx|<24, fold <= 6.25;
  - explicit up-left and up-right at 0.3 and 0.7 widths: the same bounds;
  - side directions are retained for outside and level anchors;
  - the old "draws the direction it is given" test was replaced by "both side hints resolve identically". That is the intended behaviour change.
Gate (/Volumes/ZeoWorkCS/zeo-evidence/ducktyper/thought-native-20261104/eng-above-tail-751-normal-r1):
- full-gate-receipt: head 75179217, tree e96a2732, log sha 7552b797 = full-verify.log, record 71227498, key a31e13ee.
- launcher-receipt: gate_exit 0, drain clean, ended 21:23:45Z.
- Log: bakeBubble.test 26 and tailFoldProduction 9 pass; comic-primitives 1567 passed, 1 skipped; all suites pass; the push lands.
  The single "FAIL at test" line belongs to the push-gate-unbound-inputs test's own expected refusal, and that test passes.
zeoreviewer: 2026-11-04-STUDIO-PR368-751-FINAL-VERDICT.json approve, 0 findings, at 75179217.
Not covered: actual r118 render, tail visibility and full/360/320 acceptance (the sole Comic producer, after merge).
Disposition: APPROVE (whole).
- 21:27Z: the verdict is held. Lane precheck REFUSE body_sow: no PR body line starts with "sow: <id>". Every other rule is ok. The fix is a body edit only; the head does not change.
- 21:30Z: the body now carries "sow: dt-animationstudio-SOW-20"; precheck PASS at the unchanged head 75179217. VERDICT /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-04-dtanimationstudio-368-75179217-verdict-v1.json sha c9422b0c7c4bfb6365252f3e15798845de597b99e8d61490173556065722a77c, sent to the Architect.
