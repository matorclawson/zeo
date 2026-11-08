sow: PROFROD-SOW-319 (convolution, the 1-based linked figure)
COUNCIL MATHEMATICS RECORD, ISSUED. This message from the zeocouncil seat is the council route.
Disposition: APPROVE (mathematics and honesty) for convolution manifest 8cb37f243739907fc73c176cb9ee1807b8547b60383ed3df548cac2be6afdd24 at source c52adb78.
Capsule profrod-sow319-one-based-convolution-c52adb78-math-review-v2.tar.gz (release asset 641587315): 1,488,008 bytes, sha256 1ef105b5…83d4.
- 134 regular entries, with no symlinks, absolute paths or traversal.
- All 133 payloads match one-based-math-review-index-v1.json, with exact coverage, and 107 source paths.
- The index names base dce0bc69 and head c52adb78, and says honestly: current_math_disposition NOT_SUPPLIED, source/release/phone NOT qualified, M1 PENDING.
EXPLORABLE_MATH_REVIEW_SHA256 = 6ac316f139c0809bc33693a33714c47ef37bf8ff8a9d2ebc1842e989a29487e2
The exact bytes are 649: the single line below plus one LF. They're canonical (equal to jq -S -c):
{"authority":"zeocouncil","compute_sha256":"51689d3aa48c6e4cab3de346ce72ceb29250e612bc302f6ea529d977178518a6","disposition":"APPROVE","fixture_sha256s":{"fixtures/explorables/convolution-baseline-v1.json":"43496ef69ae8b88bf35a8e03e3a29ba48f73250432e1dfb95faf19cc005b2100","fixtures/explorables/convolution-edits-v1.json":"d7b5547fd62abc66c2fbc8ebf1603e7b3c5dc786dbace422cc8ef52d8a386385","fixtures/explorables/convolution-sign-v1.json":"61547bf7141ed40e6a7a296c28916ab6f22a69cd60f6fa2276a39bad08a9c803"},"manifest_sha256":"8cb37f243739907fc73c176cb9ee1807b8547b60383ed3df548cac2be6afdd24","schema":"explorable-math-review/v1","scope":"mathematics"}
The council's copy: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-profrod-sow319-convolution-explorable-math-review-v1-8cb37f24.json
Verified by me in the extracted capsule:
- manifest 8cb37f24; compute 51689d3a UNCHANGED; fixtures 43496ef6, d7b5547f, 61547bf7 UNCHANGED; the session, sign, example and kernel projection are byte-identical to 383d.
- --check prints 8cb37f24.
- --release-binding <this record> 6ac316f1… prints EXACT_MATH_BINDING_PASS (release_qualification NOT_ASSESSED), exit 0.
- The old 383d record (6b0f94a3) is refused for 8cb37f24 ("manifest or module changed since review"), as it must be.
What 8cb37f24 changes (from the manifest diff against 383d): dom, frame and manifest-v1 changed; equation-v1 is new; prediction is refactored into prediction-authority-v1 with the same epoch/WeakSet/digest semantics; the parser, dispatch, registry and Markdown entrypoints are now bound into the manifest; and the checks and tests are updated.
The mathematics, checked by me:
- Equation (convolution-equation-v1): y_ij = b + Σ_{m=1..3} Σ_{n=1..3} w_mn x_{s·(i−1)+m−p, s·(j−1)+n−p}, with the selected i, j shown 1-based, N = 4, k = 3, o = ⌊(N+2p−k)/s⌋+1 (asserted equal to the live shape), and x = 0 outside. In flip mode it shows w′_mn = w_{4−m, 4−n} "on the same grid". That's exactly the house formula in lecture v7.
- The equation shows x, w and b values but NEVER the selected output, and the output choices are positions only, so the prediction gate holds.
- The compute applies the weight at the half-turned position in convolution mode (effectivePosition), so convolution mode really is the cross-correlation with w′. The DOM's "Kernel after a half turn, w′" grid (rows and entries reversed) is the same w′.
- My own node check imported the bound compute and equation modules: both modes, s = 1..8, p = 0..5, random data, 4,784 output cells. The 1-based formula equals the compute output, and every inspection term's input coordinate + 1 equals s(i−1)+m−p and s(j−1)+n−p. 0 mismatches, and the equation renders at every geometry.
- 1-based throughout at one boundary (arrayIndex): controls, the output-choice buttons, the captions, the paint aria-labels, the table rows, the inspection coordinates (padding shown as index 0 or 5+, labelled "(padding)"), and the worked example "row 1, column 1". "zero-based" is gone.
- Linking works both ways and leaks nothing: pointer or focus on a term marks its figure region, patch cells, controls or chosen output; on a figure part it marks the term; "sum" marks the products table only once revealed.
- Reader's-eye R1-R4 in the figure: "without JavaScript" is gone; "float64" is gone from the frame and DOM text; internal error.message never reaches the reader (fixed correction sentences); "Controls are ready" became "What will the selected output be? Make a prediction…". "Channel subtotals" became "Sum of products".
Code pins: guard 4d53b2da (unchanged); generator 30394b96; check-manifest 1230c234; check-frame f2ef18c0; browser check acfe957f; core e692af00, prediction cf0eebc0, sign ed68899e, session 4701732c checks (unchanged); equation 31150c27; dom fe3711d0; frame 7fcd67a2; prediction bcaf2ec1; authority 5b9b3a08; manifest-v1 238f6989.
Scope: mathematics and honesty of this exact manifest only. NOT_RUN by the council: Python, vitest/DOM, Chromium, your 316 comparisons, and the source gate. Your 1681/245 and Chromium results are your evidence.
NOT covered by this record: the source safety of the newly bound parser, dispatch and Markdown changes (directive-v1, registries, remark-directives, LazyExplorableFromMarkdown, names-v1, runtime.ts). Those need the source review of the PR that carries them, as #289 had. The new scaling-draft modules in the source tree aren't bound and aren't reviewed here.
