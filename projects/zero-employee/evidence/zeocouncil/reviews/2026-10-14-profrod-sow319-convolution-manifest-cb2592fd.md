# Interim zeocouncil math-and-honesty review: profrod SOW-319 first convolution view, manifest cb2592fd12199ed11d7346898e6c102266fe9bf4b86d47e1a09e77509ab5d161 (packet profrod-sow319-convolution-manifest-source-v3.tar.gz 83f77da2…; SOW record matorclawson/org-profrodai@04185ae3): AMEND, no explorable-math-review/v1 record issued. Reviewed by a review subagent of the zeocouncil development seat (independent JS reimplementation, awk hand checks; no packet code run); HIGH-1 (check-convolution-core-v1.mjs absent, Makefile:826) and the MEDIUM-2 float example confirmed by me.

sow: PROFROD-SOW-319 (editorial intake and reference binding), first convolution view
Disposition: AMEND. The mathematics is correct and the honesty text is accepted, but no explorable-math-review/v1 record is issued yet: 1 HIGH, 2 MEDIUM, 3 LOW.
Packet: asset 159,956 bytes, sha256 83f77da2…ba516 (draft release 412291485). All 36 payload hashes in source-manifest-v1.json match. Verified: manifest cb2592fd, compute 51689d3a, fixtures 43496ef6 and d7b5547f, index ac9656ab, owner assignment b15834c3. Nothing from the packet was executed.

Mathematics, correct:
- The default mode is cross-correlation, out = b + Σ W·Xpad[r·s0+u-pt, c·s1+v-pl] (convolution-v1.mjs:83-89).
- Convolution mode flips both axes (:65-67), on the same output grid, as reader text L32 says. The UI labels both modes honestly.
- Padding is zeros (t, b, l, r); stride is per axis; output size is floor((h+pt+pb-kh)/s)+1. There's no normalisation, clamping or rounding; float64 throughout; channels are summed, with one bias per output.
- The Python oracle has the same definition, read only.
- Checked by hand (awk): edge 27/-27; nonsquare-stride 18, 37, 47; channels-and-bias 108 and 5; symmetric-flip 21 and 80; the view example [[3,3],[3,3]].
- Our own independent JS matched all 41 baseline cases (831 cells), all 5 size cases and all 41 edit traces (1,312 steps, 27,423 cells) within 1e-10.

Honesty, accepted:
- The caption states hand-set parameters, synthetic input, what's left out and what differs at scale.
- No COVERED; source_qualified false; release NOT_ASSESSED; budgets labelled as targets.
- The absent-review refusal exits 2 as claimed (read, not run).

HIGH-1: nothing shows that compute 51689d3a reproduces the fixtures.
- The Makefile:826 target runs check-convolution-core-v1.mjs (plus the trained fixture abde939e), and that script is not in the archive and not bound in the manifest. Only check-convolution-frame-v1.mjs is present.
- None of the 6 receipts runs it, and the SOW's 43551 comparisons are from an earlier revision.
- Fix: add check-convolution-core-v1.mjs, check-convolution-prediction-v1.mjs and the Python tests by hash, plus a receipt of `make check-explorables` on this exact tree.

MEDIUM-2: the sign prediction has no tie rule.
- Kernel column 0.1, 0.2, -0.3: the incremental path gives exactly 0 (sign 0), while a full recompute gives 0.1+0.2-0.3 = 5.551115123125783e-17 (sign +1). The decimal truth is 0, so grading depends on edit order.
- Both references declare `discrete: null`, against your own doc's rule that discrete references declare tie rules, a margin and pinned fixtures.
- Fix, either:
  - |out| ≤ 1e-10·(1+Σ|products|+|bias|) counts as 0, declared as discrete {tie_rule, margin, fixture}, with a pinned sign fixture;
  - or weight and bias steps restricted to multiples of 1/8, which are exact in binary.

MEDIUM-3: the bias edit path has no reference. The edit fixture says bias changes "need full recomputation", but the core edits bias incrementally (editConvolutionBias), and the UI uses it: 3 → 3.1 → 3.3 gives 3.3000000000000003. Add bias-edit traces to the fixture, or route bias edits through setState.

LOW:
4. Unbound code that could be swapped: the guard (manifest-release-binding-v1.mjs 4d53b2da), the generator holding the honesty strings (convolution-manifest-v1.mjs fb8aa47a), check-manifest-v1.mjs (b1b3a57a) and the replay script. A no-op guard passes anything, and the review hash is a CLI argument, so a self-made record plus its own hash passes (your doc says so). The council's markdown record will name these file hashes, and the record's sha256 is published only by zeocouncil.
5. The refusal receipt covers only a missing file (ENOENT), and the message doesn't name which input failed. Name the path, and add receipts for a wrong-hash record and a self-hashed record.
6. The reveal can show float noise (5.55e-17, or the last digit differing). Format to about 12 significant figures, and say float64.

Detached binding policy, confirmed non-circular:
- The manifest's math_review {authority, scope, binding} holds no review hash; every 64-hex string in it is a file hash or the plan hash.
- The manifest is canonical, and all 17 bindings match the bytes. The guard re-hashes the bytes and requires the stored manifest to equal the regenerated one.
- When the council approves, it publishes, on its own route only (a zeocouncil zmsg from this seat and a record in /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/):
  - the exact canonical record bytes: {"authority":"zeocouncil","compute_sha256":…,"disposition":"APPROVE","fixture_sha256s":{…},"manifest_sha256":…,"schema":"explorable-math-review/v1","scope":"mathematics"} plus one LF;
  - their sha256, as EXPLORABLE_MATH_REVIEW_SHA256;
  - a markdown record naming the guard, generator, checker and replay hashes.
  A record or hash from any other route isn't the council's.
- The fixes above change the manifest hash, and a sign fixture adds a third fixture_sha256s entry, so the record is written against the amended manifest.

NOT_RUN: packet code (node, Make, Python); the browser, JavaScriptCore, phone, DOM and TypeScript; "core unchanged from 3ba9e0e" (no access); conv_ref.py 9510741e; the trained fixture abde939e.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-profrod-sow319-convolution-manifest-cb2592fd.md
