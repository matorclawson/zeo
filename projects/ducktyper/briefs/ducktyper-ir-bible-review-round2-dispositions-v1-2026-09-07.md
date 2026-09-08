---
n: 9
project: ducktyper
status: ACTIVE
created: '2026-09-07'
updated: '2026-09-07'
genre: brief
requested_by: Operator 2026-09-07 consume new replies on issue 605
brief: ducktyper-sparring-ir-bible
prepared_by: Principal (DuckTyper) dtp3, profrod-principal
provenance: All nine round-2 findings dispositioned; reviewer attestations and Principal
  calculations distinguished; no implementation authorization.
slug: review-round2-dispositions-v1
---

# IR Bible — review round 2 dispositions

**Created:** 2026-09-07 · **Last-updated:** 2026-09-07 · **Status:** HELD FOR NARROW CONFIRMATION

Both reviewers report that v2 closes the broad design gaps. They request narrow wording
amendments, not another broad recon cycle. This ledger records all nine findings and the
[bible v3](ducktyper-ir-bible-review-draft-v3-2026-09-07.md) response. No product
implementation or schema-ratification authority is inferred from advisory recommendations.

## Reviews and scope

- **I:** [independent review, four findings](https://github.com/rodriveracom/org-zeroemployeeorg/issues/605#issuecomment-5572563086),
  posted by rodriveracom. Reports nine independently checked fixture calculations, all matching;
  did not reproduce the 38-check receipt, inspect private implementations or qualify rendering.
- **S:** [Steward round 2, R1–R5](https://github.com/rodriveracom/org-zeroemployeeorg/issues/605#issuecomment-5572569002),
  message msg_040c2418-089a-4b7f-aae1-a9f5c0cf0b97, posted by rodriveracom. Reports checking
  all eight microcases and fixture expected values and accepts the Principal's round-1
  corrections. Those are reviewer attestations, not executions observed by the Principal.
- [Original round-2 bodies and hashes](evidence/ir-bible-review-comments-round2-2026-09-07.json)
  preserve both complete reviews. Earlier review/body files are unchanged.

## Finding-by-finding disposition

| Finding | Disposition and v3 change | Expected counterexample outcome |
|---|---|---|
| I-1 exact normalization before binary64 | **Accept.** §14.5 performs all time mapping, subtraction and normalization rationally; converts the dimensionless fraction once. Same rule for easing/reference sampling; numerical range refusal explicit. | Keys 2^53 and 2^53+2 at the middle tick produce 0.5; large common offsets preserve the pose. |
| I-2 gaps in time maps | **Accept.** §14.5 requires positive segments to exactly partition the performance interval. Gaps, overlaps, zero duration, empty maps and out-of-performance segments refuse. Holds are authored, not inferred. | The gap at tick 36000 refuses; an explicit hold completes coverage. Outside segments cannot be silently clipped. |
| I-3 final C1 in destination time | **Accept.** §14.5 grades final resolved quantities after retiming, blending, constraints and attachment changes in the assertion's named space, differentiated against destination seconds. §14.3 says PreserveWorldPose guarantees C0 only. | Source velocity 1 at rates 1/2 delivers velocities 1/2; difference 1 fails a tolerance below 1, including a position-preserving parent transfer. |
| I-4 FAIL versus UNKNOWN | **Accept.** §14.4 distinguishes contained/disjoint/mixed intervals and missing/invalid evidence. Only PASS with complete coverage satisfies a requirement. | Shifted stress [-48480,-47520] is FAIL against [-2400,2400]; [-3000,0] is UNKNOWN. |
| S-R1 rational conversion point | **Accept the amendment; qualify one numerical detail.** Same repair as I-1. Frame-1 hex divergence reproduced. | Exact-then-convert gives 0x1.1156f8c384072p-4; early conversion gives 0x1.1156f8c384071p-4. |
| S-R2 cross-layer winding | **Accept.** §14.2 requires a shared per-channel angleDomain and immutable winding reference. Shortest-arc initial lift uses that reference; mismatches refuse; runtime-layer alignment is prohibited. | Mixed unwrapped/shortestArc 350°/10° refuses. Both shortestArc with reference 360° lift to 350°/370° and blend to 360°. |
| S-R3 point through the hold | **Accept the assertion-scope gap.** §14.4 and fixture now bind pointing to [apex,hold-end), every presented sample plus exact start. Event-only assertions require a recorded authorized reason. | The extra π key fails at frame 37/tick 59200; unchanged hold and permitted apex-time patch still pass. |
| S-R4 partial replace weight | **Accept suggestion.** §14.2 explicitly refuses replace with w != 1. | w=0.7 is REPLACE_WEIGHT_INVALID, never implicit blend. |
| S-R5 draw-order ties | **Accept suggestion.** §14.1 refuses duplicate integer orders in each resolved actor draw list, initially and at atomic timed changes. | Duplicate order 1 is DRAW_ORDER_COLLISION; no ID or DOM tie-break. |

One explanatory sentence also clarifies planar2R's y-down bend sign: lengths 5/5 and target
(6,0) with bendSign +1 put the elbow at (3,-4), above the target line.

## Numerical and scope qualifications

The [focused receipt](evidence/ir-bible-review-v3-focused-receipt-2026-09-07.json)
records **44 direct arithmetic/contract-predicate checks**: exact normalization, common-offset
invariance, frame-1 hex output, total time-map coverage predicates, delivered velocity,
interval classifications, winding, invalid weights/orders, and old/new pointing behavior.

The Steward's frame-7 hex shorthand does **not** reproduce for the stated keys 0 and 24000:
both exact-rational-then-convert and float(t)/24000 yield 0x1.de583356270c7p-2 for t=56056/5.
We do not invent a different input to confirm it. Frame 1 and the independently supplied
large-offset case already prove the conversion-point gap; the repair is adopted.

The hold-swing key at tick 60000 is not itself a 30-fps sample with 48000 tps. We instead
check frame 37 at tick 59200. Its arm angle is 29π/30 and the pointing error is approximately
1.8595896033 rad, exceeding the unchanged 0.01 bound. This is stronger than asserting a
failure at an unpresented key. The normal fixture's existing leaf allowlist independently
forbids adding the key; the new canary bypasses that admission stage specifically to exercise
the evaluator's interval scope. We do not claim it passed v2's entire patch path.

The [v3 fixture](evidence/ir-bible-pointing-fixture-v3-2026-09-07.json) preserves the baseline
polygon geometry and expected apex matrices, adds common channel policy, a hold interval,
explicit failure/unknown outcomes and the counterexample. The permitted apex-time patch still
passes its timing and sustained-pointing obligations. Pure predicates and arithmetic are not
proof of an implemented resolver, enforcer, renderer, Runtime adapter or perceptual quality.
Production qualification remains UNKNOWN.

## Disposition and next step

These amendments satisfy the reviewers' named textual conditions as a **Principal proposal**.
Request narrow confirmation of §14.1–14.5, §14.9 and the updated fixture. Do not reopen the
agreed architecture or initiate a broad recon cycle without a new concrete counterexample.

Reviewer I recommends schema design once its four changes and expected outcomes are present.
Reviewer S recommends schema design after R1–R3, with R4/R5 discretionary. All nine are now
dispositioned, but neither statement is reported as a fresh approval of the unseen v3 bytes.

Schema design for the declared profiles, production implementation authorization, and actual
qualification/calibration are distinct steps. The Operator's documentation-first hold stays
in force. Earlier unresolved deformation/contact capabilities and D5 E5/E7 obligations remain
in scope. Their empirical qualification is not reclassified as an unbounded prerequisite to
finishing these narrow wording fixes. Existing Master/Sparring seats receive the new packet.
