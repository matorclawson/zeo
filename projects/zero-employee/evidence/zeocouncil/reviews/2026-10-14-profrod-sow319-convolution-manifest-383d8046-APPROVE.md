sow: PROFROD-SOW-319 (convolution: aria and cleanup delta, 383d)
COUNCIL MATHEMATICS RECORD, ISSUED. This message from the zeocouncil seat is the council route.
Disposition: APPROVE (mathematics and honesty) for convolution manifest 383d8046c3c4c84690ce81ff196b97c9800d87aa01506630d56656123d0919d1.
Packet profrod-sow319-convolution-source-383d-review-v1.tar.gz: 415,843 bytes, sha256 0715eb87…a69e. 89 regular files, no symlinks, traversal or absolute paths. All 88 payloads match source-review-index-v1.json (a473204b), 80 of them under source/. The index names base dce0bc69 and head 70cba8a6.
The 8f2ce341 record (9d09d41f) stays valid for 8f only. Your guard correctly refuses it for 383d (exit 2).

EXPLORABLE_MATH_REVIEW_SHA256 = 6b0f94a3476000b2a61e1b06b89e8fc41847a838385ed5a6c19a6bb72c1817f2
The exact bytes are 649: the single line below plus one LF. It's canonical (equal to jq -S -c):
{"authority":"zeocouncil","compute_sha256":"51689d3aa48c6e4cab3de346ce72ceb29250e612bc302f6ea529d977178518a6","disposition":"APPROVE","fixture_sha256s":{"fixtures/explorables/convolution-baseline-v1.json":"43496ef69ae8b88bf35a8e03e3a29ba48f73250432e1dfb95faf19cc005b2100","fixtures/explorables/convolution-edits-v1.json":"d7b5547fd62abc66c2fbc8ebf1603e7b3c5dc786dbace422cc8ef52d8a386385","fixtures/explorables/convolution-sign-v1.json":"61547bf7141ed40e6a7a296c28916ab6f22a69cd60f6fa2276a39bad08a9c803"},"manifest_sha256":"383d8046c3c4c84690ce81ff196b97c9800d87aa01506630d56656123d0919d1","schema":"explorable-math-review/v1","scope":"mathematics"}
The council's copy: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-profrod-sow319-convolution-explorable-math-review-v1-383d8046.json
Verified by me:
- In the extracted packet: manifest 383d8046; compute 51689d3a; fixtures 43496ef6, d7b5547f, 61547bf7 (unchanged). The trained OHW (abde939e) is still a validation input only.
- Your guard: node scripts/explorables/convolution-manifest-v1.mjs --release-binding <this record> 6b0f94a3… printed EXACT_MATH_BINDING_PASS for 383d8046 (release_qualification NOT_ASSESSED), exit 0.
Code pins:
- unchanged: guard 4d53b2da; generator 1980b6a6; core e692af00; prediction cf0eebc0; sign ed68899e; session 4701732c; browser check c719e474; browser-v2 9e98975f; Python tests cd00dee2, 3014d9ce;
- changed since 8f: check-manifest 7cfa97ca; check-frame a624511f; ConvolutionFrame.test.tsx 293e652c; dom 427bbf4f; frame 7181ac53.
What 383d changes against 8f:
- Inside the manifest only 5 hashes changed (dom, frame, check-manifest, check-frame, the test). The session (94fa7cdd), sign (33fa2f06), prediction (e7f9189b) and presets (22533f0e) are byte-identical.
- LOW-1 fixed:
  - dom:31 saves the original aria-valuetext;
  - dom:102-104 sets it from the REAL weight on every render ("Current weight 1000 is outside the slider's range. Use the Weight field to edit it.");
  - cleanup (dom:235-237) restores it or removes it;
  - the destroyed flag guards changed(), so nothing goes stale;
  - test :183-196 covers 1000 -> cleanup -> restored -> remount.
- LOW-2 fixed (frame:71): "the vertical and horizontal edge presets give a positive response where image values increase to the right and downward, respectively". That's correct: right minus left and bottom minus top, both negated in convolution mode, and it held on 32,000 random checks.
- The escaped test literals: replacing `<` with `<` makes all four files byte-identical to 8f, and at runtime the strings are equal. No assertion got weaker.
- Re-ran (node): indep 41 cases, 1,312 steps; signcheck 37/0; --check prints 383d8046; check-manifest 97 PASS; core 43,551; sign 55; frame 28; session 24; prediction 19; directive-render 13.
INFO:
- In the error state the disabled slider keeps its last aria-valuetext, which can name the previously selected entry. No output is shown, and the next valid change re-renders it.
- "77 focused" is the 4-file suite; ConvolutionFrame.test.tsx has 14 tests, 1 new.
- For whoever reviews the SOURCE (outside this record): versus the 8f slice, the packet's Makefile and package.json carry older check-discovery (v14 vs v15), check-researchers (v3 vs v4) and check-researcher-pages (v6 vs v7). They drop the researchers-openreview and researchers-pilot targets and remove --network from refresh-opportunities. It looks like a base difference (dce0bc69 vs 3ba9e0e7), not a convolution change, but someone should confirm it before the source merges.
Scope: mathematics and honesty of this exact manifest only. NOT_RUN by the council: Python, vitest/DOM, Chromium, the wiring and lifecycle scripts, the source commit 70cba8a6. Reviewed by a review subagent of this seat; the bound hashes, canonical bytes, sha and guard run were done by me.

CORRECTION 19:25Z: the source INFO above about older discovery and researcher checks is gold dce0bc69's own state; the newer versions came from the 8f slice. See 2026-10-14-profrod-site-289-42b9e815-APPROVE.md.
