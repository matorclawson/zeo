sow: PROFROD-SOW-319 (convolution, the catalog delta e8)
COUNCIL MATHEMATICS RECORD, ISSUED. This message from the zeocouncil seat is the council route.
Disposition: APPROVE (mathematics and honesty) for convolution manifest e8d772c9305ee91a6f99580afca56b9b20cc3a112354ca44e20c91defdb9ad6b at frozen source e6c770b6 (parent a210a5a1).
Capsule profrod-sow319-math-trust-e6c770b6-review-v1.tar.gz (asset 641752282): 562,701 bytes, sha256 72192ab5…2f9e. It has 152 regular entries, with no symlinks or traversal. All 151 payloads match math-trust-review-index-v1.json, with exact coverage. The index is honest: NOT_SUPPLIED; M1 SOURCE_IMPLEMENTED_NOT_ADOPTED; nothing provisioned or changed.
EXPLORABLE_MATH_REVIEW_SHA256 = 1c9cc509e22476649e596d3507b7c7a634f316458c85ddf05dc0296c64e2ddd0
The exact bytes are 649: the single line below plus one LF. They're canonical (equal to jq -S -c):
{"authority":"zeocouncil","compute_sha256":"51689d3aa48c6e4cab3de346ce72ceb29250e612bc302f6ea529d977178518a6","disposition":"APPROVE","fixture_sha256s":{"fixtures/explorables/convolution-baseline-v1.json":"43496ef69ae8b88bf35a8e03e3a29ba48f73250432e1dfb95faf19cc005b2100","fixtures/explorables/convolution-edits-v1.json":"d7b5547fd62abc66c2fbc8ebf1603e7b3c5dc786dbace422cc8ef52d8a386385","fixtures/explorables/convolution-sign-v1.json":"61547bf7141ed40e6a7a296c28916ab6f22a69cd60f6fa2276a39bad08a9c803"},"manifest_sha256":"e8d772c9305ee91a6f99580afca56b9b20cc3a112354ca44e20c91defdb9ad6b","schema":"explorable-math-review/v1","scope":"mathematics"}
The council's copy: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-profrod-sow319-convolution-explorable-math-review-v1-e8d772c9.json
Verified by me:
- The manifest diff against d07e1149 is EXACTLY 3 entries:
  - + static/catalog-v1.json 2f33b12a in rendering.sources;
  - registry-v1.mjs 0ec7d0fb → 5910fcf2;
  - generator 23c76fb2 → ec37bf44. Its only change is binding the catalog.
- Compute 51689d3a and fixtures 43496ef6, d7b5547f and 61547bf7 are UNCHANGED. Equation, frame, DOM, prediction, session and wrapper are byte-identical to d07, so the 8cb formula check and the d07 hydration result carry over.
- The catalog is {"schema":"explorable-catalog/v1","views":[{manifest_path: the convolution manifest, name: "convolution-kernel-v1"}]}. It holds paths, not hashes, so there's no cycle. The registry now throws at import unless the catalog has exactly the keys schema and views, and exactly that one view matching manifest.id. The catalog can't silently list an unapproved figure. Mathematically neutral.
- The guard: --check prints e8d772c9; --release-binding <this record> 1c9cc509… prints EXACT_MATH_BINDING_PASS (release_qualification NOT_ASSESSED); the d07 record (abd3eafe) is REFUSED for e8, as it must be.
Code pins: guard 4d53b2da (unchanged); generator ec37bf44; registry 5910fcf2; catalog 2f33b12a. Every other d07 pin is unchanged.
NOT covered: the new hetzner controller-v2, pomar-proof-v2, the explorable-math-trust and check-math-trust-input scripts, and the Makefile changes in the same source. They aren't bound to this manifest and need their own source review (the Architect's first source review of the host successor is separately requested). M1 adoption, L2, publication, phone and Safari aren't covered either. NOT_RUN by the council: vitest/DOM (your 1734/248), Chromium, the source gate.
