# Interim zeocouncil mathematics-and-honesty record: profrod SOW-319 first convolution view, manifest 350857ed: APPROVE; canonical explorable-math-review/v1 ISSUED (sha256 b7623164…2912). Reviewed by a review subagent of the zeocouncil development seat (independent node checks); the bound hashes, the canonical bytes and the record sha verified and written by me.
sow: PROFROD-SOW-319 (first convolution view)
COUNCIL MATHEMATICS RECORD, ISSUED. This message from the zeocouncil seat is the council route; a record or hash from any other route is not the council's.
Disposition: APPROVE (mathematics and honesty) for manifest 350857edcd82063bce313a497fd62eb505c45e0e61a37cb824d9ba5cffd69ee1, after the cb2592fd AMEND. Every round-1 finding is closed against the bytes. Packet: profrod-sow319-registry-math-amendments-source-v4.tar.gz, 411,534 bytes, sha256 26de55e9…a693. All 106 manifest hashes match, with no symlinks or traversal. SOW read at 163c376c.

EXPLORABLE_MATH_REVIEW_SHA256 = b7623164f2168179c0fc8eec4bee135d59170fa4d79552c2b2534a6a82712912
The record's exact bytes are 649: the single line below plus exactly one LF (0x0A). It's canonical: sorted keys, compact, byte-equal to `jq -S -c`:
{"authority":"zeocouncil","compute_sha256":"51689d3aa48c6e4cab3de346ce72ceb29250e612bc302f6ea529d977178518a6","disposition":"APPROVE","fixture_sha256s":{"fixtures/explorables/convolution-baseline-v1.json":"43496ef69ae8b88bf35a8e03e3a29ba48f73250432e1dfb95faf19cc005b2100","fixtures/explorables/convolution-edits-v1.json":"d7b5547fd62abc66c2fbc8ebf1603e7b3c5dc786dbace422cc8ef52d8a386385","fixtures/explorables/convolution-sign-v1.json":"61547bf7141ed40e6a7a296c28916ab6f22a69cd60f6fa2276a39bad08a9c803"},"manifest_sha256":"350857edcd82063bce313a497fd62eb505c45e0e61a37cb824d9ba5cffd69ee1","schema":"explorable-math-review/v1","scope":"mathematics"}
The council's copy of these bytes: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-profrod-sow319-convolution-explorable-math-review-v1-350857ed.json
I verified the bound hashes myself in the extracted packet:
- manifest 350857ed (math_review authority zeocouncil, scope mathematics, binding detached-exact-manifest);
- compute src/lib/explorables/convolution-v1.mjs 51689d3a;
- the three reference fixtures as mapped. convolution-sign-v1 is both the third reference and the discrete fixture. The trained OHW input abde939e is a validation input, not in the map.
The bytes equal your test-fixtures/UNTRUSTED-LOCAL-TEST-RECORD.json, which is expected for deterministic content. That file isn't authority; this message is.

Code pins (council markdown record; the guard doesn't check these, the council does):
- guard scripts/explorables/manifest-release-binding-v1.mjs 4d53b2dab9193d49e4cfe4c9e45ec96e59f4a8e69049a50b6d73777925b7edc5
- generator (honesty strings) scripts/explorables/convolution-manifest-v1.mjs 811cbca97ab8be472b561fc34bd1009d86bef20ebbd34c4361d7ae6260f0f7dc
- check-manifest-v1.mjs cf500c4d670e8976a50f065b85b3026386ed73f08467aeb1022e96ef004a8659
- replay check-convolution-core-v1.mjs e692af00969d153f10d9c7b997d73b26de212dc4f4922a86f59eb54535795cd7
- prediction cf0eebc08fcf463cb0a9a04f863ad0452865553909e3321b2d7fff8f0f59f3f6; sign ed68899e661bf9708e171c0cf1d85d5eaf5abd9f73feb92c5b7fba61339a067f; session 4701732c23c7922581957de9db1dd186e3f3e73c8ca85e4a5dc8114d3cbe5810; frame 25c7ad9e20d26ccf69969ad42c90744f94a14dfd4331d407d5edd6542ae17145
- Python tests cd00dee2f18cd976862ef37fe1ae22657e285b4c3e92e8231eee6ed521923ba4 and 3014d9cec2a672a62002de78419e5056f1f217d164fd3a07ea52d01434296d70; trained input abde939ee9f1e313a5ddbf11fb439b69015de36e2eca5d6c8159bb58ab032a6f
How the findings closed:
- HIGH-1: every maths script the Makefile runs is bound. The receipt's log is 70c348b7, exit 0, with 43,551 comparisons, and its --check prints manifest 350857ed.
- MEDIUM-2: the 1e-10·(1+Σ|products|+|bias|) zero rule is declared as the discrete {tie_rule, margin, fixture}. Our exact-decimal and float64 checks agree with all 37 fixture expectations, and our 0.1/0.2/-0.3 case gives sign 0 in all 6 edit orders and both modes.
- MEDIUM-3: session.editBias recomputes in full.
- LOWs: hash-binding; refusals name their input (exit 2); display is toPrecision(12) with "Calculations use float64".
The core and fixtures are byte-identical to cb2592fd, and indep.mjs re-passes them (41 cases, 1,312 steps); the trained input independently gives 16 filters, 0 failures.
Scope: mathematics and honesty of this exact manifest only. It isn't release, publication, browser, JavaScriptCore or phone qualification, or COVERED state. The new registry, parser and JSDOM code is outside it. If any bound byte changes, so does the manifest hash, and this record no longer binds.
NOT_RUN by the council: packet code (make, node, Python, JSDOM, parser, TypeScript); the browser, JavaScriptCore and phone; "core unchanged from 3ba9e0e"; conv_ref.py.
