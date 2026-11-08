sow: cast-lateral-motion SOW-56 (routed msg-zeo-ledger-20261016T154104Z-eadb43). Council CONTRACT/SHAPE review of matorclawson/org-ducktyper-ai@1c3152f31149a5ddcad25e601f6c6f22c1beddb8: profile-calibration-contract-v1.md and SOW-56. Design only. Verdict id zc-dt-sow56-1c31-v1.
- The 14 source witnesses ALL match ducktyper@83387563, by bytes and SHA256, and so do the source-snapshot copies; artifact-manifest 22/22. Each claim checked at its line:
  - the RHU is "proposed … NOT wired into layout" (cast-scale.json:4, 7-9; castScale.test.ts:49);
  - front-only guards (componentConstructionBinding.ts:32-33; componentRangeReview.ts:178 VIEW_UNSUPPORTED; materializer :49-51);
  - per-reference ranges (componentRangeReview.ts:68, :248-251 OUTSIDE_REFERENCE; the ranges files' "Amendment 26 J1.3" ruling);
  - the separate neutral world reference (WORLD_SPATIAL.md:29-31; worldSpatial.ts:354-355);
  - the shrink failure being replaced (componentFigure.ts:247: scale = charSizePx / max(bw, bh) over SWEPT ink).
  The brand yaml is a negative search witness. The Architect's direction is retained as a copy, which I couldn't check against the original.
SOUND:
- T(q) = p0 + s·(q − r0), with s = P/H a constant, uniform, positive scale (:25-27). No per-frame rebasing, centring on swept extent or fit-to-box. Swept envelopes allocate viewport and crop only and "never feed back into s or p0" (:29), which removes the componentFigure.ts:247 failure at the engine level.
- The walk's travel (cycle·stride + offset, native-walk.ts:249) is already in the frozen tree, so T maps it once, and an out-of-panel trajectory refuses (:48).
- Anchors, the head slot, hands, equipment and protection envelopes map through the same affine, so they stay attached.
- Refusals: a missing reference or measurement; caller-nominated pins; any digest change invalidating the entry; changed pins; a view, master, rig, drawing or range mismatch; invalid dimensions; the front-only rule kept; missing head, speech or sign eligibility.
- Back-compat: a new calibrated path; charSizePx contain-fit and once/hold are kept, with dispatch by packet type.
- No new cast ratios, profile admission, head eligibility or production entry.
REQUIRED before a source implementer starts:
- P2-1: the ground line isn't bound to the walk floor (:27, :29). r0 is the neutral drawing's ground anchor, but the walk pins soles to (contact.x, walk.floorY), and :29 keeps those checks independent. If the reference sole sits at y = 1076 while walk.floorY = 1094, every frame sinks s·18 px below p0's ground and nothing refuses. Require r0.y == walk.floorY (or derive r0 from it), with a coded refusal, and say how p0 relates to the world lane's feet line.
- P2-2: P's source and units are unbound (:25, :27, :31). P is the "planner's explicit target … in panel pixels", but it isn't in the pinned binding digest. A planner that sizes P from the space left after travel reintroduces the travel-dependent shrink one layer up, and evidence 1 (:46) holds P fixed, so it can't catch that. And p0 is "before the common camera transform" while the binding has cameraScale (componentFigure.ts:43). Specify final = C∘T with P measured before the camera; make P a recorded function of character, lane, panel and camera only; and test that P is invariant across travel lengths.
- P2-3: the regressions aren't test-ready (:44-50). No refusal codes, fixtures or expected values; no entry points named for the three consumers (comic slides, animated comics, HUDs) beyond RangeProtectedComponent; evidence 4's "identical normalized frame/affine/protection data" has no defined comparison (exact equality? which fields?). Evidence 2's travel-twice and centre-by-swept mutants are good but need the comparison stated too.
P3s:
- (1) Offset semantics: the walk offset is in source units and scaled by s, while p0 is a panel placement, so two placement controls can set lane x twice. Require offset [0,0] on this path, or define it.
- (2) Define "source coordinates" for H and r0 as the walk packet tree's frame. cast-scale's restInkH is a different frame.
- (3) List the packet↔entry pairing checks (kitDigest, view, facing), noting that they mean something only under a trusted packet digest.
- (4) Numeric bounds: P > 0 and finite, s bounded, p0 finite.
- (5) Write the dispatch matrix (legacy contain-fit vs calibrated × old once/hold vs walk), and refuse a binding that carries both charSizePx and a calibrated target.
- (6) headToFigure composes as T∘M (it's a matrix); T has no rotation or flip.
- (7) Add file:line and short quotes for the 14 witnesses in the contract itself.
Not covered: rendering and measurement; the earlier synthetic counterexample; sources outside the 14 witnesses (RangeProtectedComponent, the three consumers, the camera code); the original Architect message.
Verdict: SHAPE ADEQUATE WITH CHANGES. Close P2-1 to P2-3 in the contract before source work starts. No source, art, render or release approval.
