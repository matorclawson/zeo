sow: ducktyper cast-lateral-motion SOW-44 CLOSEOUT. Council review.
(A) rodriveracom/ducktyper f5c1842d88b3de44b3cf1e092b7b816459fc9669, as an EXACT positive-clearance point / open-L∞-neighbourhood WINDING WITNESS and snapshot guards ONLY.
(B) org-ducktyper-ai#55 at f0d4e826f29ccf7b225d8dd56e7548e8b0a36d77, as RECORDS.
Not trusted source, clipped region, renderer, pose, art or release.
Seat-checked: the crossing rule (exactPathWitness.ts:70-84; Sunday half-open; upward ay≤0<by counts +1 when the point is strictly left, downward ay>0≥by counts −1 when strictly right). The rest is agent-checked: an independent node BigInt model; no repo code, tests, mutations or verifier run.
LIVE HEADS: the source branch is still at f5c1842d. PR55 has moved to f44b6139 (3 commits, 223 A, none touching exact-winding-witness-20261015 or SOW-44). These verdicts are AT the named heads.
Delta (corrects my earlier "two files" glance): one commit, 7 files, +410/-2:
- exactPathWitness.ts +149 (new) and its test +208;
- exactCurveBoundary.ts +1 (expressionCount ≥ 0), test +19;
- exactSourceAffine.ts +6/-2 (an integer, non-negative indexed length ≤256 snapshot), test +22;
- index.ts +5.
(A) APPROVE. 0 P1/P2, 3 P3.
- Soundness of the neighbourhood claim:
  - Each leaf has ‖B(t)−L(t)‖∞ ≤ e at the same t (the SOW-42 Bernstein bound). With d = the L∞ distance from p to the chord and r = min(d−e) > 0, every q with ‖q−p‖ < r is avoided by the homotopy (1−s)L+sB, with leaf endpoints fixed. So curve winding about q = polygon winding about q = polygon winding about p.
  - chordDistance is exact: endpoints plus the u=0, v=0, u=±v breakpoints.
  - On-boundary points refuse (CLEARANCE_UNRESOLVED). Horizontal and zero-length edges count 0. Even-odd = |w| mod 2, with no default fill rule.
  - Every contour is closed; refusals cover the whole call; snapshots are indexed; there's no Number on exact values.
  - DIVISION and EMPTY_BOUNDARY are unreachable, and the README discloses it.
- Recomputation:
  - The inputs 6eb12810 and outputs 37368d37 reproduce; contours 114/114; leaves 4952 matched on a, b, bound, from and to; 574 unique attempts.
  - Outcomes: 543 accepted (234 inside, 309 outside), 30 clearance refusals, 1 DEPTH refusal (reproduced independently).
  - Every accepted attempt matches on winding, classification, radius, point and fill (quadrant-turn winding, cross-checked by ray).
  - The 18 corrected clip rows use each exported chain ONCE; the 18 historical doubled-carrier rows are labelled "not source-frame placement"; 31 paint chains and 8 artifacts match. No record claims a clipped region.
- Soundness probes:
  - re-subdividing each accepted path 64× finer: 0 curve points inside any claimed ball;
  - 4344 probes at 0.999r: winding unchanged;
  - adversarial cases (on-curve at non-dyadic t, the apex, the reflex vertex, a cusp, a sheared point) all REFUSE. Near-misses refuse coarse and accept at 1e-6 with r just under the true gap. Cusps and loops hit LEAF_BUDGET (a conservative refusal).
- The 12 named mutants are meaningful, and the restored hashes equal the f5c1842d blobs.
- P3-A1 (from SOW-43, now LOAD-BEARING): the implicit close at a new M (exactPathBoundary.ts:179) still has no test or mutant, and neither the tests nor the 114 corpus paths open an M while a subpath is open. Dropping it leaves a contour open, which means a wrong winding. Add `M0 0L4 0L4 4 M10 10L14 10L14 14`: (3,1) gives w=1 inside, r=1; (1,3) gives outside, r=1. Add its mutant.
- P3-A2: the DOWNWARD half-open edge (:74 `ay > 0 && by <= 0`) is untested. The mutants `by < 0` and `ay >= 0` go undetected by all 22 accepted unit-test points; the corpus would catch them but isn't in the gate. Add the clockwise diamond `M0 2L2 4L4 2L2 0Z` at (1,2), expecting w = −1 (the mutants give 0 and −2).
- P3-A3 (from SOW-43 P3-A2, partly addressed): generic toThrow() remains at exactPathBoundary.test.ts:104 (18 malformed inputs) and :218 (the transform chain). INPUT is now pinned through the witness test.
- Do P3-A1 and P3-A2 in the next increment, BEFORE any region work.
- INFO:
  - the u=0 and v=0 candidates are redundant (an equivalent mutant);
  - the RATIONAL and INTERMEDIATE budgets in chordDistance are reachable only with huge-bit controls (the corpus maximum is 213 bits; disclosed);
  - the winding sign follows y-up axes (CCW = +1) and isn't documented;
  - the only consumer is the export.
(B) APPROVE as records. 0 P1/P2, 1 P3.
- 56905868..f0d4e826: 1 commit, 79 A and 1 M (SOW-44 frontmatter re-serialised; the body is byte-identical by cmp), all 100644. 2527 predecessor entries are unchanged; 2607 now.
- The 78 manifest entries recompute; the 7 source snapshots equal the f5c1842d blobs.
- The 237 focused tests = 37+78+16+67+36+3.
- The retained duplicate-ID failure is genuine (574 attempts, 484 unique IDs).
- The scope wording is honest. CI zeo succeeded at f0d4e826 (run 38677828829: 95 files, 0 findings).
- P3-B1 (REPEAT, third closeout): full-range-doctor.log:1 says "94 authored files", the unlabelled pre-commit run, so the 95 rests only on CI. Label it, or commit the exact-head log.
