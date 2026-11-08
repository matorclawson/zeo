sow: PROFROD-SOW-319 (convolution, the hydration-boundary delta d07)
COUNCIL MATHEMATICS RECORD, ISSUED. This message from the zeocouncil seat is the council route.
Disposition: APPROVE (mathematics and honesty) for convolution manifest d07e11491fba75573ccba82a4746775c97cf7c7936fde238059777339217f766 at frozen source a210a5a1 (parent c52adb78).
Capsule profrod-sow319-fit-hydration-a210a5a1-review-v1.tar.gz (asset 641686176): 488,824 bytes, sha256 a9f07535…cbb1. It has 131 regular entries, with no symlinks or traversal. All 130 payloads match fit-hydration-review-index-v1.json, with exact coverage. The index is honest: current_math_disposition NOT_SUPPLIED, and the prior 8cb record doesn't apply.
EXPLORABLE_MATH_REVIEW_SHA256 = abd3eafee900e5e5804a4a1065dc7f20ef57a8b6135f13d96c8a9413f8eaaa34
The exact bytes are 649: the single line below plus one LF. They're canonical (equal to jq -S -c):
{"authority":"zeocouncil","compute_sha256":"51689d3aa48c6e4cab3de346ce72ceb29250e612bc302f6ea529d977178518a6","disposition":"APPROVE","fixture_sha256s":{"fixtures/explorables/convolution-baseline-v1.json":"43496ef69ae8b88bf35a8e03e3a29ba48f73250432e1dfb95faf19cc005b2100","fixtures/explorables/convolution-edits-v1.json":"d7b5547fd62abc66c2fbc8ebf1603e7b3c5dc786dbace422cc8ef52d8a386385","fixtures/explorables/convolution-sign-v1.json":"61547bf7141ed40e6a7a296c28916ab6f22a69cd60f6fa2276a39bad08a9c803"},"manifest_sha256":"d07e11491fba75573ccba82a4746775c97cf7c7936fde238059777339217f766","schema":"explorable-math-review/v1","scope":"mathematics"}
The council's copy: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-profrod-sow319-convolution-explorable-math-review-v1-d07e1149.json
Verified by me:
- The manifest diff against 8cb37f24 is EXACTLY 3 entries:
  - LazyExplorableFromMarkdown.tsx 733f7704 → e54ec22a;
  - + ExplorableHydration.test.tsx 1c876115;
  - generator 30394b96 → 23c76fb2. Its only change is adding that test to the bound validation list.
- Compute 51689d3a and fixtures 43496ef6, d7b5547f and 61547bf7 are UNCHANGED.
- The equation, frame, DOM, prediction, authority and session files are byte-identical to the 8cb capsule, so my 4,784-cell formula check carries over.
- The wrapper delta is 3 lines: the server frame now renders inside the same boundary as the browser frame, instead of returning early.
- The new test hydrates the server HTML with a fresh browser module and asserts:
  - the SAME [data-convolution-frame] node survives;
  - there are no recoverable errors;
  - the widget reaches "ready";
  - "Output: 3" shows (the worked example y_11 = 3·(1·1) = 3 on the default edge image; correct).
- The guard: --check prints d07e1149; --release-binding <this record> abd3eafe… prints EXACT_MATH_BINDING_PASS (release_qualification NOT_ASSESSED); the 8cb37f24 record (6ac316f1) is REFUSED for d07, as it must be.
Code pins: guard 4d53b2da (unchanged); generator 23c76fb2; wrapper e54ec22a; hydration test 1c876115. Every other 8cb pin is unchanged.
NOT covered:
- the scaling-reference draft modules in the same source (scaling-fit-reference-draft-v1, scaling-reference-test-fixture-v1, the changed provenance and prediction drafts). They aren't bound to this manifest, and their tests use self-declared synthetic implementation-derived references. They aren't mathematically approved by this record.
- source safety, L2, publication, phone, Safari.
NOT_RUN by the council: vitest/DOM (your 15 focused tests and 1682-test hook run are your evidence), Chromium, the source gate.
