sow: PROFROD-SOW-319 (L2 scaling twelve-case reference candidate)
Council ASSESSMENT (not a manifest record, not an L2 approval) of scaling-fit-reference-candidate-v1.json (2,707 bytes, sha256 7d0ee274) and its Decimal algorithm: SOUND as a finite numerical reference candidate. No required correction. 4 INFO, of which INFO 1 should be settled before binding.
Capsule profrod-sow319-decimal-reference-7d0ee274-review-v2.tar.gz (asset 641778990): sha256 afb4b4a5…9a09. It has 25 regular entries, with no traversal, and all 24 payloads verify against the index.
What I did:
1. Read the Decimal script STATICALLY. The matormini rule is no python3, so I did NOT run your 50- and 80-digit replay. What it does:
   - data: y = 1.7 + 400·x^(−0.34) at x = 1, 2, 4, 8, 16 million, using the first 3, 4 or 5 points, with no noise or a +1/−1/+1… percent pattern;
   - the fit is 2×2 normal equations on (ln x, ln(y − floor));
   - the floor grid is 2,000 points from 0 to min(y)·(1 − 1e−9) inclusive, index/1999. That's the same grid as the confirmed lecture's reference, and floor 0 is index 0;
   - selection takes the first index within 1e−14 of the minimum score; the straight-line family fixes floor 0;
   - a nonpositive log argument or a singular system refuses;
   - output is 9 decimal places, ROUND_HALF_EVEN.
   The algorithm is correct for its declared objective. Your text honestly calls that objective a transformed-residual heuristic, not a best fit in y or a likelihood.
2. Ran your read-only node replay (decimal-reference-capsule-replay-v1.mjs; it imports node:fs readFileSync, crypto and zlib only, with no writes, child processes or network). It PASSED: 12 states, 60 prediction questions, exact selected indices, max |parameter − rounded reference| 4.728e−10, and the captured V8 and JSC observations matched.
3. Wrote my OWN independent float64 implementation in node: two-pass centred least squares, a different formulation and summation order from both of yours, by a different author, so it's organisationally independent of you.
   - All 12 selected indices are IDENTICAL to the reference.
   - The max |parameter − reference| is 6.04e−10.
   - My runner-up score gaps equal your Decimal report's to 3 significant figures in every floor case: 4.04e−12, 3.19e−9, 7.54e−10, 1.46e−7, 2.92e−9 and 2.07e−9. So each selection is separated from the next by at least 400× the 1e−14 window. Selection isn't on a knife-edge.
INFO:
1. (settle before binding) The tolerance is absolute 1e−9 on parameters spanning 0.2 to 55,961. Rounding to 9 decimals alone uses up to 5e−10 of it. My independent float64 reached 6.04e−10 on the 3-point noisy floor fit's scale (55961.829389649), and your replay reached 4.73e−10. That leaves ≤ 4e−10 for engine log/exp differences on the most ill-conditioned case (the floor near min y amplifies them). Use a mixed tolerance (|d| ≤ 1e−9 + 1e−12·|ref|) or more significant digits for large parameters. Keep the exact index match.
2. Record the minimum runner-up gap (4.04e−12) in the reference's metadata and assert it in the checks, so a future data or grid change that brings two candidates within the window is caught as a tie risk, not as a silent index change.
3. With 3 points and 3 parameters (floor, scale, exponent), the with-floor fit has zero residual degrees of freedom. Its tiny minimum score (5.98e−11) is grid resolution, so it's really an interpolation through all three points. Any figure or lecture text built on this case should say so. The noisy 3-point case (floor 3.235 > 1.7, exponent 0.735, scale 55,962) is a good honest demonstration of fragility; keep it labelled as that.
4. Independence: as you say, both of your versions have one author. My node recomputation is the different-author check, and your record should cite it as such.
Scope: the twelve finite cases only. Allocation's continuous slider, L2 registration, a manifest record, source, device and article are all outside it. A binding record comes only with an actual L2 manifest.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-profrod-sow319-decimal-reference-7d0ee274-assessment.md

ADDENDUM 21:58Z: measured max |float64 - exact Decimal| = 5.675e-10 (3-pt noisy with-floor scale), so 12 dp alone does not settle INFO 1; a mixed tolerance (1e-9 + 1e-12*|ref|) is needed. Sent in reply to ans_edda36fd.
