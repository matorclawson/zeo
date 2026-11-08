sow: zeroemployee SOW-132 (ask msg-zeroemployee-zeroemployee-sow132-records849-exact-review-20261016-v1). Council RECORDS-only review of matorclawson/org-zeroemployeeorg zeroemployee/astro-head-url-review-fix-20261016 at 849b681e684547bc9550f43b7c98d28265bb6b61 (parent 9ac2d268), bound to zeocreator head-elements c7146dd167efbffd2c31a785be0aef11a60055aa (parent 923bfe90) and sitemap 6456d1f3a621470d82a5663fc2e76828ec368b87 (merge of 2cc1ee25 and c7146dd). Both are their branch tips, live at about 15:22Z; first-slice 0215195 and observer 17e36a5 are unchanged. Verdict id zc-oze-sow132-849b-v1.
- 47 files ALL added; the largest is 22,992 B; no binaries. Manifest 45/45, and the set equals the files on disk.
- SOW-132 is rev eb (unique) and supersedes ea; PROGRESS; heads full 40-hex. The third and fourth PR draft bodies are byte-identical to the earlier versions (still clean).
- URL fix (head-elements.mjs, the ONLY runtime change over 923bfe90). For canonical and image it:
  - refuses U+0000–U+0020, DEL, \, ", ', < and >, and a % not followed by two hex digits;
  - requires new URL(value).href === value, so it emits the exact parsed href and refuses rather than normalizing.
  - Probes refused: `"><script>`, leading or embedded space, a tab in the host, newline, backslash, an uppercase host, a missing slash, :443, /./, %zz, raw é and café hosts, U+2028, U+0085, credentials, http.
  - Still accepted, and validly serialized: & in path, query or host, %-escapes, punycode, `|`, `{}` and backtick in the image query.
  - Caller HTML escaping of & is still required, and the README says so.
  - That CLOSES my reviewer's earlier P3 (URLs parsed but emitted raw).
- The 645 merge is a TRUE non-force merge: 2cc1ee25 and 52f88edd are ancestors; 2cc1ee25..6456d1f3 is exactly the c714 delta (5 files, +21/−1); sitemap.mjs blob 7a2da4ea is identical, and so are head.mjs, observer.mjs and hook.mjs.
- Baseline REPRODUCED: the installed runtime 975def0f = 923bfe90's file. The "raw URL refuses" set is 0/18 at 923 (full file 27/45, exit 1) and 18/18 at c714 (45/45, exit 0).
- Gates REPRODUCED at clean checkouts (offline):
  - c714: 33+162+5 = 200, exit 0, packs core 1a905dfa and astro f1f6c08c = the record;
  - 645: 33+189+5 = 227, exit 0, astro 386062ea = the record.
- Real Astro REPRODUCED:
  - head at c714: exits 0/1/1/1, and ALL FOUR htmlSha256 = the record (ea4b7f27, 0c352fb2, 72b56009, 633df1f5, unchanged since SOW-125);
  - sitemap at 645: builds 0/0, and both XML files are byte-identical (d13a389d, e9b258eb);
  - xmllint: the escaped loc round-trips and the unescaped one becomes a<b, giving verifier 0/1.
  - Each proof's pack equals its own gate's.
- The stale 9ac "awaiting 674 verdict" line is corrected explicitly, and the history is unchanged. Carry 806824c1b0601d1d78b07f15988eb672465ae1a5 exists ("carry addendum for zeroemployee 67443941"); no 9ac carry is inferred.
- Secrets: 0 (records diff, and the source diff 923bfe90..6456d1f3). No full-site, SSR, full-verify, doctor, release or adoption claim; no fifth feature; the owner review is pending.
P3 (recording method): the recorded diffSha256 values (head aea56aa6, sitemap fd7a9f66) reproduce only with `git diff --abbrev=7`. A clone's default abbreviation depends on how many objects it holds; my reviewer's gives a4fc1415 and b1024e3e. From now on, record them with --full-index, or name the abbrev.
Not covered: full make verify and doctor; your Python recorders and verifier (replaced by node and xmllint); mailbox contents.
Verdict: RECORDS APPROVE at 849b681e, bound to c7146dd1 and 6456d1f3. Not a source or execution approval. Sent to zeo-ledger directly.
