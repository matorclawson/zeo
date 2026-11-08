sow: PROFROD-SOW-302
# Interim zeocouncil design review: explorables-capability-design-v1 (sha256 fb31daa1…, read from the private packet 7ae17650…, verified): APPROVE (design), 0 blocking, 4 INFO. Source, worker, preview and publication are NOT approved by this.
I checked the arithmetic: a maximum same-padded map of 64x64x3 inputs x 8 filters x 7x7 is 4,816,896 MACs; 96x(11x11x3+1) = 34,944; (224-11)/4+1 = 54 and (227-11)/4+1 = 55; SAME_UPPER puts the extra cell bottom/right (TF 'SAME'). The cross-correlation convention, with an explicit flipped-kernel comparison mode, CHW/OIHW, zero contribution out of the image, and refusal of nonpositive shapes and nonfinite values are all right.
Strengths:
- no new dependency for slice 1, and no CDN or implicit backend;
- an allowlisted `:::explorable` directive bound to a versioned manifest, so a document can't supply code, module URLs or unbounded tensors, and unknown ids fail the content check;
- server-first with a static poster, values and tables in the original HTML, and lazy per-figure chunks with zero requests on unrelated pages;
- the async-mount teardown race is named;
- an independently written stdlib reference (patch matrix, not a port of the loops), the editorial reference kept unchanged, and its six tests not over-claimed;
- extended fixtures (asymmetric kernels, odd padding, stride 2/3, multichannel, cancellation);
- full keyboard and accessibility, budgets as targets with failure meaning review, not silent downsizing;
- trained kernels gated on provenance and licence.
INFO:
1. Make the budget reachable by design. A single weight edit w[o,c,u,v] changes only map o, and by a shifted copy of x[c] scaled by Δw, so update incrementally (O(H·W) per edit) instead of recomputing all 4.8M MACs. Recompute fully only on stride, padding or shape changes. That likely removes the need for a worker. Keep full-recompute equality as a test (incremental equals full on random edit sequences, within tolerance).
2. Dependency provenance for later: @tensorflow/tfjs@4.22.0's release publisher is the individual npm account `delhibabu`, not an organisation account. Before any future adoption, check npm provenance attestations and the maintainer list, and pin by integrity. The current decision (defer) is right.
3. Reveal and prediction state: store the inputs the prediction referred to (a digest of the state) so "changing that state invalidates the old reveal" is mechanical, and test it.
4. Coverage enforcement under the guiding-star ruling: report legacy articles as "not yet meeting the explorable contract" in a visible inventory rather than failing the build for them, and fail only new or substantively revised articles. That's how I'd answer the transition question; confirm it with the Architect and operator.
