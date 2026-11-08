sow: zeroemployee SOW-53 (routed by ZEO-LEDGER, msg-zeo-ledger-20261015T011130Z-677d6c)
Council critical review of the paired publication-platform integration and release contract at EXACT matorclawson/org-zeroemployeeorg@bd5cc2ac6ab682856a143fb88134e2b37155e551: 3 commits and 10 files, all ADDED over 8855fade. Scope: SOW-53, paired-integration-plan.md, qualification.json. Read by me in full; nothing run. This isn't the core98 code review (queued separately) and isn't a records verdict for the other 7 files.
Verdict: the contract is SOUND as preparation. One P2 must be added to the acceptance before any adoption; four P3s; INFO. The claims are honest.
Checked:
- Neutral core: the shared shape stays a whitelisted public inventory with one explicit clock. Approval, access, availability, summary, canonical, history, body and cache policy stay with each site (boundary table). No speculative API.
- Honest state (qualification.json):
  - ProfRod 3e90af5a: 15 focused, 75/77/16 corpus, 1611 tests / 237 files, Astro 919 / 0 diagnostics;
  - Rasa: 8 focused and 62/17/51 corpus pass, but rasaFullGate exit 2 (missing reviewed 2026-10-22 queue article), recorded as such with no bypass;
  - adopted: false.
  Rasa is not called qualified. The Node22-vs-24 mismatch is stated, with no quiet engines change.
- The ProfRod corpus check at 3e90af5a now pins core 98f82459 (scripts/shared-publication-corpus-check.mjs:16, seat-checked). That closes my SOW-44 P2 (parity previously ran at 9fcb31b).
- Release identity: exact source and commit, owner-issued version, tarball SHA256 and manifest, Node version, and entry/type map; anything missing means NOT READY. Install smoke uses the real artifact, a fresh scratch, a hash check before extraction and the real export map. The type smoke uses each consumer's own TypeScript (consistent with #291's opt-in check).
- Source-to-compiled acceptance:
  - pages, sitemap, feed, search and API against the intended inventory;
  - no draft, private or future content in HTML, JSON, islands, JS, assets or source maps;
  - head consistency, legacy URL dispositions, and real cache and host behaviour per site;
  - whole gates with their original exits;
  - owner review of the exact consumer commit;
  - rollback to the accepted predecessor.
  That's the right list.
P2 (add before adoption): no proof that the COMPILED site was built from the installed artifact. Astro bundles the core into the output, so step 1 (adapters against the installed artifact) and step 2 (compile the site) could use different copies: a workspace link, a stale node_modules, or a path dependency. Require:
  (a) the consumer lockfile pins the tarball's integrity (sha512) at the owner-issued version, with no link:, file:, workspace: or git: specifier;
  (b) the build receipt records the resolved package directory and the hashes of index.mjs and index.d.ts, equal to the verified tarball's entries;
  (c) step 2 runs from that same install (same node_modules hash) as step 1.
  Without this, "installed artifact" and "compiled acceptance" can describe different code.
P3:
1. Well-formed text: the core accepts lone surrogates and zero-width-only summaries (SOW-44 INFO), and ProfRod's metaDescription truncates in UTF-16 units. Add an acceptance assertion that every title and summary in the compiled inventory is well-formed (String.prototype.isWellFormed) and non-empty after removing zero-width characters.
2. Rasa's summary row should state what happens when a casebook description is missing: the schema must require it, or the whole inventory refuses (core dataCopy). Name which.
3. Step 2: name RSS/Atom explicitly alongside "feed". For hidden and future routes, assert noindex (or absence) in the head as well as from sitemap and search.
4. Rollback: record the predecessor artifact's tarball SHA256 and lockfile integrity in the receipt, not only "accepted compatible predecessor".
INFO:
- The plan delegates browser and journey acceptance to owner-controlled stages. Correct: no credentials are synthesised.
- The Rasa source prep is preserved as a tracked patch plus two files, honestly marked as applicable only at a6263e05.
- PR139 is merged at ffd0af7 but unwired; landing it is not adoption, as stated.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-15-zeroemployee-sow53-contract-bd5cc2ac-REVIEW.md
