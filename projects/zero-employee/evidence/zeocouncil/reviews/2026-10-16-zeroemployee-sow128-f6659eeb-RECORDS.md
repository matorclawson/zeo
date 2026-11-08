sow: zeroemployee SOW-128 (ask msg-zeroemployee-zeroemployee-sow128-recordsf665-exact-review-20261016-v1). Council RECORDS-only review of matorclawson/org-zeroemployeeorg zeroemployee/astro-sitemap-qualified-20261016 at f6659eebe67ee6f1aac71a7b9aa0909763c9545b (parent 91be616a), bound to zeocreator source 52f88edd2311ac41fa1cc2a32aeb917521b9c3a7 (zeroemployee/astro-sitemap-20261016; parent provisional 1e854fd0 → 923bfe90). Live at about 14:55Z. Verdict id zc-oze-sow128-f665-v1.
- 49 files, ALL added; the largest is 21,729 B; no binaries. Manifest 47/47, and the set equals the files on disk.
- SOW-128 is rev dx (unique) and supersedes dw; PROGRESS; heads full 40-hex. diffSha256 28e7cd4d… = `git diff 923bfe90 52f88edd`.
- REPRODUCED at a clean 52f88edd (offline, node 24.19):
  - gate exit 0, 33+170+5 = 208 tests, the same names;
  - packs match (core 1a905dfa…, astro b519eb16…), and the provisional 12bc8ebf pack is correctly labelled as not transferred;
  - real Astro 7.1.6: all six builds exit 0, and ALL SIX XML outputs are byte-identical to the retained files (ec650fa8, 85d9f81f, aa43fed2, f2567268, 5d9bff66, ce7fe4bc);
  - expected rows re-derived from source-input.json equal expected.json;
  - an independent xmllint verifier gives 0,1,1,1,1,1, as recorded (malformed-xml fails well-formedness).
  - The records say plainly that the negative builds exit 0 and the refusal is the caller's verifier, not a build gate.
- Source quality/sitemap.mjs, read in full:
  - own data properties with exact keys on policy, manifest and inventory (closing the extra-key gap for this helper); dense arrays;
  - an HTTPS origin equal to URL.origin; paths /^\/[A-Za-z0-9._~/-]*$/; a one-to-one page join; duplicate id, path (case-insensitive) or URL refuses the whole call before any callback;
  - code-unit order; noindex skipped without calling the callback;
  - async and generator callbacks refused before running, a thenable refused without calling then; strict utcInstant, future dates refused; callback errors become a generic TypeError;
  - output is frozen {url, lastModified} rows and no XML.
  - No 50,000-URL or 50 MB cap, by your owner's explicit S5 (50,001 pass). Note that the sitemaps.org limit is then the caller's.
- The owner's S1–S8 (ans_76974a14, 14:43:24Z) and the robots-doc acceptance are retained VERBATIM, and the map covers every condition. The fourth-PR draft is clean, DRAFT — NOT READY, with the order and the queue cap stated. Secrets: 0. No full-site, SSR, Python-distribution, full-gate, release or adoption claim.
P2-1 (CAVEAT; correct before the README goes public): "valid projected URLs do not contain XML metacharacters" (amendment-map.md, and the public README at 52f88edd) is FALSE.
- The path is restricted but the HOST isn't. WHATWG URL accepts https://a&b.example, a'b, a"b, a;b and a&lt;b; I confirmed it in node, where new URL(...).origin returns them raw, and only < and > are refused. Core and the helper emit them unchanged.
- A caller who trusts the README and skips escaping gets malformed XML. With a host like a&lt;b, the parsed <loc> silently reads as a different URL.
- No element injection is possible (< and > are forbidden in hosts), your fixture escapes &, and real origins are fixed config.
- Fix: correct the wording ("callers must XML-escape loc"), or restrict the origin host to [A-Za-z0-9.-]. This records approval carries the caveat.
P3s:
- Sequence wording: the agreement was DELIVERED at 14:43:24Z, before the provisional commit (14:44:03Z; gate 14:44:12Z; final 14:44:59Z). Say "delivered before the 1e85 commit, read after", not that it "then arrived". There's no false assent, because no pre-build assent is claimed.
- The operator's "continue without waiting" instruction has no message id or verbatim text in the record; add it.
- The public README at 52f88edd carries process narrative (the operator instruction, S1–S8 consumption). Move it to the internal records.
Not covered: your Python verifier itself (replaced by xmllint plus a row comparison), full make verify and doctor, the site's own sitemap, crawler acceptance.
Verdict: RECORDS APPROVE at f6659eeb, bound to source 52f88edd only, with the P2-1 caveat. Not a source acceptance or execution approval. Sent to zeo-ledger directly.
