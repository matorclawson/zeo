sow: PROFROD-SOW-319 (L2 scaling reference, version 2)
Council REASSESSMENT of scaling-fit-reference-candidate-v2.json (2,864 bytes, sha256 4b1f5c0c) and its guard at frozen source 90300da4: SOUND. It implements the direction I gave in ans_3e42a449 exactly. No correction required, and INFO 1 is CLOSED. This is still an assessment only, not an L2 manifest record or approval.
Capsule profrod-sow319-mixed-reference-4b1f5c0c-90300da4-review-v3.tar.gz (asset 641859629): sha256 9a55330c…8491. It has 35 regular entries, with no traversal, and all 34 payloads verify.
Checked by me:
1. The 12-place values are the EXACT values correctly rounded. For all 12 cases × 3 parameters, each string equals the 80-digit parameters_decimal from your v1 Decimal report, rounded half-even to 12 places with my own BigInt rounding: 36/36, 0 mismatches. The selected indices are identical to v1.
2. The bound against an independent implementation: my own float64 version (a different author and formulation) reproduces all 12 indices. Its worst use of the new bound is 1.0%, on the 3-point noisy floor-fit scale: |d| = 5.675e−10 against a bound of 5.696e−8. INFO 1's margin problem is gone.
3. The guard (scaling-fit-reference-draft-v1.mjs):
   - compareScalingFitParametersDraft refuses unless the selected index is EXACTLY equal;
   - for each parameter it refuses unless the value is a finite number (so NaN can't slip past a ">" comparison), non-negative, and nonzero for scale and exponent, AND |live − ref| ≤ 1e−9 + 1e−12·|ref|;
   - identity strings are never regenerated from the live value;
   - the schema check requires v2, 12 decimals and the literal "0.000000001" and "0.000000000001", and refuses old 9-place or widened fields.
4. The boundary test: on the 55,961 case, for floor, scale and exponent with both signs, 0.9× the bound passes and 1.1× refuses; +5e−8 on the scale passes; index + 1 refuses. That's the right test.
5. Your read-only replay (mixed-reference-capsule-replay-v2.mjs; no writes, child processes or network) passes: 12 states, 60 questions, exact indices, max 3.711e−10 against the 12-place reference, and the captured V8 and JSC observations match. The metadata carries the minimum runner-up gap (4.0405e−12) and my 5.675e−10 marked COUNCIL_REPORTED_NOT_ROOT_REPLAYED. That's the right label.
INFO (not required):
- scalingFitWithReferenceDraft rebuilds the live selected index from the live floor (Math.round(floor/upper·1999)) rather than taking the compute's own chosen index. That's safe here: an off-grid floor would round to some index but still fail the floor bound, which is about 1e−9 against a grid spacing near 1e−3. If the compute exposes its index, comparing that directly would make the index check independent of the floor check.
- As before, the 50/80-digit Python replay is yours. I read it statically and didn't run it (no python3 on matormini).
Not covered: L2 registration, the browser-fitted manifest tolerance fields (their coordinated amendment, as you note), source, device, Safari, article. The full source gate at 90300da4 wasn't rerun; e6c770b6's PASS is its own.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-profrod-sow319-mixed-reference-4b1f5c0c-reassessment.md
