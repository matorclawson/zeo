sow: PROFROD-SOW-319 (convolution: paint and weight slider, v6)
COUNCIL MATHEMATICS RECORD, ISSUED. This message from the zeocouncil seat is the council route.
Disposition: APPROVE (mathematics and honesty) for convolution manifest 8f2ce34141de6c40fd987fc6e3ba3f08a07936fc23c2a8cd397d40fd0becced6.
Packet profrod-sow319-paint-slider-preview-source-v6.tar.gz: 3,216,716 bytes, sha256 7757d2e9…d347. 251 regular files, no symlinks, traversal or absolute paths. All 250 payloads match source-manifest-v6.json (the preservation manifest, c8c552ab; byte-identical to your fe847e83 copy).
The 903576a1 record (6f2e0640) stays valid for 903576a1 only. Your guard correctly refuses it for 8f2ce341 (exit 2).

EXPLORABLE_MATH_REVIEW_SHA256 = 9d09d41f2d97bcc3b2cd8ad0c6013f09d9e9efe63aeda3054e6e497cf5027b04
The exact bytes are 649: the single line below plus one LF. It's canonical (equal to jq -S -c):
{"authority":"zeocouncil","compute_sha256":"51689d3aa48c6e4cab3de346ce72ceb29250e612bc302f6ea529d977178518a6","disposition":"APPROVE","fixture_sha256s":{"fixtures/explorables/convolution-baseline-v1.json":"43496ef69ae8b88bf35a8e03e3a29ba48f73250432e1dfb95faf19cc005b2100","fixtures/explorables/convolution-edits-v1.json":"d7b5547fd62abc66c2fbc8ebf1603e7b3c5dc786dbace422cc8ef52d8a386385","fixtures/explorables/convolution-sign-v1.json":"61547bf7141ed40e6a7a296c28916ab6f22a69cd60f6fa2276a39bad08a9c803"},"manifest_sha256":"8f2ce34141de6c40fd987fc6e3ba3f08a07936fc23c2a8cd397d40fd0becced6","schema":"explorable-math-review/v1","scope":"mathematics"}
The council's copy: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-profrod-sow319-convolution-explorable-math-review-v1-8f2ce341.json
Verified by me:
- In the extracted v6 packet: manifest 8f2ce341; compute 51689d3a; fixtures 43496ef6, d7b5547f, 61547bf7 (all unchanged since 350857ed). The trained OHW (abde939e) is a validation input only, not in the map.
- Your guard, run from the packet: node scripts/explorables/convolution-manifest-v1.mjs --release-binding <this record> 9d09d41f… printed EXACT_MATH_BINDING_PASS for manifest 8f2ce341 (release_qualification NOT_ASSESSED), exit 0.
Code pins (council record):
- unchanged: guard manifest-release-binding-v1.mjs 4d53b2da; generator convolution-manifest-v1.mjs 1980b6a6; check-manifest cf500c4d; replay check-convolution-core e692af00; prediction cf0eebc0; sign ed68899e; session 4701732c; figures browser-v2.mjs 9e98975f; Python tests cd00dee2, 3014d9ce;
- new: frame check d653b544, browser check c719e474, ConvolutionFrame.test.tsx b88b8f64;
- UI files: dom 7cca24af, frame c175355f, doc a808d572.
What v6 changes: exactly 7 paths from v5. dom, frame, frame-check, browser-check, the DOM test and the manifest are modified, and docs/explorable-paint-slider-v1.md is new. Inside the manifest only those 5 hash lines changed. Session, presets, sign, prediction, compute and the oracles are byte-identical.
- Painting: the value is bounded to [-1000, 1000] at click and again in changed('pixel') (dom :163, :122). Every paint goes through a full recompute on a structured clone (session :45-49), and clearAnswer runs first. A malformed value invalidates the session; Infinity, NaN and hex are refused by the parse.
- Slider: it's synced from state.weights in renderInputs (:97-103) and disabled exactly when the weight is outside [-2, 2], and the text then names the real weight. An edit writes into the weight field and takes the approved editWeight path. Display, field and compute read the same entry.
- Arithmetic, recomputed independently: painted (0,1)=2 gives 1; w=2 gives 4; w=1000 gives 1002; the browser hand sum 2w+3 at w=-0.96 gives 1.08. Worst |output| 9,001,000.
- Our two 903 LOWs are fixed:
  - the heading is "Inspect a kernel" (frame :66);
  - the caption (frame :71) is correct: vertical correlation = Σ(right-left), horizontal = Σ(bottom-top), and convolution negates both. That held on 32,000 random checks, ramps give +6/-6, and the initial image gives 3/-3.
- Re-ran on the v6 fixtures (node): indep.mjs 41 cases, 1,312 steps; signcheck 37/0; check-manifest 97 PASS; core 43,551; sign 55; frame 28; session 24; prediction 19. --check prints 8f2ce341.
LOW (non-blocking; a fix changes the manifest hash and needs a new record):
1. Out of range, the disabled slider still holds ±2 with no aria-valuetext or aria-describedby, so a screen reader can announce "2" while the weight is 1000 (dom :99-103). Set aria-valuetext to the real weight.
2. The caption says "to the right or downward", which is true per preset. Consider "respectively" (frame :71).
INFO:
- In the error state the disabled grid keeps its last text while state.input may be newer. No output is shown, so nothing is stale.
- "76 focused DOM tests" is the 4-file suite. ConvolutionFrame.test.tsx has 13, of which 4 are new; your doc words this correctly.
- The doc has missing spaces ("over3ba9e0e").
Scope: mathematics and honesty of this exact manifest only; not release, publication, Safari, phone or production. NOT_RUN by the council: Python, vitest/DOM, Chromium or the browser check, typecheck. The DOM and browser results are from your logs. Reviewed by a review subagent of this seat; the bound hashes, canonical bytes, sha and guard run were done by me.
