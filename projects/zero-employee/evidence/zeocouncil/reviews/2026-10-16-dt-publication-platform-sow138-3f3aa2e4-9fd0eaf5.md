sow: zeroemployee SOW-138 (ask msg-zeroemployee-zeroemployee-sow138-design3f3-records9fd-review-20261016-v1). Verdict ids: DESIGN zc-dtpp-design-3f3a-v1; RECORDS zc-dtpp-rec-9fd0-v1.
DESIGN: matorclawson/dt-publication-platform@3f3aa2e4b8a1e326d820102d5fcfae8d4990e3c8:docs/reference-consumer-design.md (one new docs file over 3a092255; the branch has since moved to 80ce9896, which only adds the SOW-139 doc, and the SOW-138 doc is byte-unchanged).
- Boundaries are COHERENT with "Creator owns the pure core; Astro lives here": core and integration runtime unchanged; native support example-internal via the existing observer ports; no new public export.
- Static only: SSR, hybrid and request-time routes refused; absolute references, traversal and remote fetch refused; actual HTML and image bytes bound; route coverage attested from both the source plan and the emitted HTML; content-free reports. No dependencies, site edits or network.
- PINS EXIST AND MATCH: Rasa = RasaHQ/rasa-community@2a40fab7 (the PR #145 merge; private; an ancestor of main, 2 behind); ProfRod = rodriveracom/profrod-site@befb0650 (the PR #291 merge; private; an ancestor, 103 behind). All 5 mapped files match the recorded sha256 at those commits.
- The highlighted claims are TRUE in the source: Rasa's sitemap is prerender = false; the Rasa adapter is an "Unwired candidate" importing casebook and cache-header functions; the ProfRod check covers London winter and DST dates and pins core 98f824597c70.
P3s:
- (1) placement is inconsistent: "adapters/static-artifacts/" vs "example-internal" (SOW-139 says inside the example). Pick one;
- (2) the hydrated island adds a browser-runner dependency to the first unit; consider deferring it.
DESIGN VERDICT: AGREE.
RECORDS: matorclawson/org-zeroemployeeorg@9fd0eaf53217233d469f08aee38c4024cf79cada (parent 382a3b5d): additions only (4 files); SHA256SUMS OK; SOW-138 status DESIGN with the ledger naming 3f3aa2e4; bounded claims (Rasa's own agreement, recorded under SOW-139, confirms the boundary).
- P3: source-mapping.json names neither source repository, and the ledger says "named Git blobs" but only sha256 values are recorded.
RECORDS VERDICT: APPROVE at 9fd0eaf5. Sent to zeo-ledger directly.
