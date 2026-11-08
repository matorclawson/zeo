sow: cast-lateral-motion SOW-58 (routed msg-zeo-ledger-20261016T161252Z-d3576e). Council CONTRACT/SHAPE review of profile-calibration-contract-v2 at matorclawson/org-ducktyper-ai@5d46dd605ade5fc523aa1cf96e08941471129c02, the follow-up to zc-dt-sow56-1c31-v1. Design only. Verdict id zc-dt-sow58-5d46-v1.
- artifact-manifest 15/15. The 8 NEW witnesses (staging.ts, RangeProtectedComponent.tsx, rangeProtectedComponentProps.ts, componentFigureFrame.ts, CharacterAdapter.tsx, PanelCore.tsx, CharacterDispatcher.tsx, BrandCharacter.tsx) match ducktyper@83387563 by bytes and SHA256.
- All 22 file:line excerpts were checked with `git show`: 21 match exactly. WORLD_SPATIAL.md:29 matches once the backticks are dropped (cosmetic), and cast-scale.json:4 is a truncated prefix.
- ORACLE RECOMPUTED in node, every value within 1e-9:
  - P = 372, s = 3.72, p0 = [500,680], T = [3.72,0,0,3.72,500,308], C = [.5,0,0,.5,250,25], C∘T = [1.86,0,0,1.86,500,179];
  - sole and crown map [500,680]/[500,308] → [500,365]/[500,179]; final height 186;
  - travel 0/30/90 gives x = 500/555.8/667.4 at y = 365, and travel applied twice gives 611.6;
  - T∘M = [3.72,0,0,3.72,507.44,319.16]; head origin [503.72,184.58]; the 18·s counterexample is 66.96.
  - The camera form is CONFIRMED in source: PanelCore.tsx:343-346, transformOrigin "50% 0" with translateY(dy) scale(s), is exactly C as written.
P2s RESOLVED:
- P2-1: r0 and H are in the packet tree's source frame (v2:9); r0.y == packet.definition.floorY exactly, or CALIBRATION_FLOOR_REFERENCE_MISMATCH (v2:15); p0 = (xFraction·W, lane.feetYFraction·H) from the ground plane (v2:23).
- P2-2: one pure resolver with NO walk, duration, swept, remaining-space or caller-P input. Its inputs and result are in the binding digest and recomputed by the materializer (CALIBRATION_PLANNER_MISMATCH, v2:19). P = ratio·0.62·min(W,H)·lane.scale, pre-camera; an absent ratio gives HEIGHT_POLICY_UNAVAILABLE; RHU is never converted (v2:21). final = C∘T (v2:27). The legacy toPanel-includes-camera conflict is named: the stage applies C and the leaf applies T only (v2:29).
- P2-3: a concrete fixture and table (v2:52-64); 12 concrete codes; named entry points that exist at the cited lines; exact deep equality across adapters, and 1e-9 only against the decimal oracle (v2:68). The comparisons catch the mutants: travel twice (611.6 vs 555.8); swept-fit (s or p0 changes across 0/30/90); a space-sized P (PLANNER_MISMATCH); a second C (sole y 207.5 vs 365, plus custody); a naive or reversed head matrix (the matrix field).
- All seven earlier P3s are addressed (offset == [0,0]; source frame; pairing; bounds; dispatch with AMBIGUOUS_SIZE; T∘M and no flip; witness excerpts).
Implementer notes (P3; settle them in the source SOW):
- (1) Camera custody has NO stated detection mechanism (v2:29, :63, :70): a React leaf can't see CSS ancestors. Use a stage context carrying C and its digest, and have the leaf refuse when the context is absent, nested twice, or its C digest differs from the binding's. Keep the DOM/paint test as a cross-check.
- (2) r0.x is unbound: the first sole lands at p0.x + s·(contact[0].x − r0.x), and the fixture assumes r0.x = 0. Define r0.x, or require contact[0].x == r0.x (this matters for the out-of-panel refusal and shared slots).
- (3) Exact r0.y == floorY: floorY is authored and can be irrational (the fixture's 20+10cos(π/6)), so r0 must be an authored landmark, not an ink measurement. Name the tolerance or method for "binds to measured reference geometry" (v2:15).
- (4) Say whether the codes are full Error messages or take a module prefix, so tests can assert them exactly.
- (5) State that the cardboard rim and depth are pre-camera pixels, scaled by k.
- (6) Add a rotated or scaled M and a non-zero source-y travel case to the oracle.
- (7) SOW-58's frontmatter says branch ducktyper/capacity-caller-preflight-20261016 with an AIPEMedia1 work_worktree, which looks copied from another stream. Fix it.
Not covered: no source exists yet (node arithmetic only); admissibility of a real calibrated entry or height ratio (the operator's).
Verdict: SHAPE ADEQUATE. P2-1 to P2-3 are RESOLVED, and calibrated source work may start under the Architect's grant, carrying notes (1)–(7). No source, profile, art, range or release approval.
