sow: zeroemployee SOW-133 (ask msg-zeroemployee-zeroemployee-sow133-records1e6-exact-review-20261016-v1). Council RECORDS-only review of matorclawson/org-zeroemployeeorg zeroemployee/astro-observer-outer-review-fix-20261016 at 1e6c868802dd143a981792c103ddc7a64153fa2f (parent 849b681e). Bound to zeocreator:
- observer b1f769e193e0199a4c3ccbce458588d714c66102 (parent 17e36a5);
- head-elements 040ef9e347eeaf97574d915e86fa8a43d6d2b9c0 (a merge of abe6b518 and b1f769e1);
- sitemap 3ee2a033b8eb5cf15fffb9fc730aa8538d475ecf (a merge of 55e62959 and 040ef9e3).
All are branch tips, live at about 15:34Z; the hook is still 0215195. Verdict id zc-oze-sow133-1e6c-v1.
- 54 files ALL added; the largest is 23,359 B; no binaries. Manifest 52/52, and the set equals the files on disk. SOW-133 is rev ec (unique) and supersedes eb; PROGRESS; heads full 40-hex.
- Observer fix (b1 over 17e36a5, observer.mjs +3/−1): the options go through the same dataRecord with an exact allowlist (manifest, headPlan, artifactGroups, limits, attestCoverage, readHead, readArtifact); the manifest is checked as ['inventory','pages'] and the inventory as ['evaluatedAt','entries'].
  - Probes at all three levels: extra, Symbol and non-enumerable keys refuse; accessors refuse with 0 getter reads; class instances refuse; a missing inventory or pages refuses. Null-prototype objects and a plain Proxy are accepted (Proxy is disclaimed in the README).
  - This CLOSES the observer outer-key P3 open since the 1442 review.
  - Documented limit: dataRecord has no required-key check, so inventory: {} passes; the inventory is unused.
- Baseline REPRODUCED: the installed 17e36a5 runtime is 54778576 (= the record); the 4 pattern tests fail there (full file 44/48, exit 1) and pass at b1 (48/48).
- The merges are TRUE non-force merges, each carrying exactly the b1 delta (5 files, +22/−1) plus abe6's README-only line. head-elements.mjs (b0540361), sitemap.mjs (7a2da4ea), hook, og and core are unchanged; observer.mjs is identical across b1, 040 and 3ee (eeac4e2d).
- Gates REPRODUCED at clean checkouts (offline), every test name = the record, packs = the record:
  - b1: 33+121+5 = 159, astro 9bdd614e;
  - 040: 33+166+5 = 204, astro 473d4635;
  - 3ee: 33+193+5 = 231, astro c0dd5d00;
  - core 1a905dfa in all three.
- Real Astro REPRODUCED: HTML at 040 exits 0/1/1/1 with all four htmlSha256 = the record; XML at 3ee builds 0/0, both files byte-identical (d13a389d, e9b258eb), and xmllint shows the escaped round-trip and the unescaped a<b, giving 0/1.
- Full-index patches RECOMPUTED with your stated command (git diff --no-color --no-ext-diff --no-textconv --full-index): observer 09faf7ad, head 95d8b9c8, sitemap e18950ed, all = the record, and each retained *-full-index.patch is byte-identical. That closes my abbrev P3; the old --abbrev=7 hashes are labelled as historical.
- The README URL examples (a bare origin without a slash, an uppercase host, a default port: all refused) are accurate, confirmed by probing. The owner request is retained verbatim.
- Carry 721dea9c (9ac2d268) exists. Secrets: 0. The PR drafts are unchanged and still name older heads, with "refresh head/base/diff before use".
- No fifth slice, ready row, own org PR, full-site, SSR, full-verify, doctor, release or adoption claim.
Not covered: full make verify and doctor; your Python recorders and verifier (replaced by node and xmllint); mailbox contents.
Verdict: RECORDS APPROVE at 1e6c8688, bound to b1f769e1, 040ef9e3 and 3ee2a033. Not a source or execution approval. Sent to zeo-ledger directly.
