sow: zeroemployee SOW-130 (ask msg-zeroemployee-zeroemployee-sow130-records674-exact-review-20261016-v1). Council RECORDS-only review of matorclawson/org-zeroemployeeorg zeroemployee/astro-sitemap-xml-escaping-20261016 at 674439419d1ab323bfe98edae1782da5d40610d4 (f103eb9b then 67443941; 29e84b21 and f6659eeb are ancestors), bound to zeocreator 2cc1ee2556b096748674cb73cb2a61eb33042b72 (still the tip at about 15:04Z; parent d7517d9). Verdict id zc-oze-sow130-6744-v1.
- 24 files ALL added (22 evidence, SHA256SUMS, SOW-130); no non-addition since f6659eeb or e5d41bd3, so all earlier evidence is frozen. The largest is 9,309 B; no binaries. Manifest 22/22, and the set equals the files on disk.
- SOW-130 is rev dz (unique) and supersedes dy; PROGRESS; heads full 40-hex (29e84b21 = its parent, 2cc1ee25).
- Source: d7517d9..2cc1ee25 is README.md ±1 only. The recorded cumulative source.diff 52f88edd..2cc1ee25 is byte-identical (d924873a), and outside README.md that range is EMPTY, so the runtime = 52 and the 208 tests correctly stay at 52 only.
- P2-1 of zc-oze-sow128-f665-v1 CLOSED: the false sentence is gone, replaced by "The ASCII path restriction does not make a URL safe to insert into XML: origin hosts can contain ampersands or entity-looking text. Callers must XML-escape every loc value…". The README process-narrative P3 is CLOSED too (removed).
- REPRODUCED at a clean 2cc1ee25 (offline):
  - packs core 1a905dfa (unchanged) and astro 8e59815b (differs from 52 by the README only), both = the record;
  - both new Astro builds exit 0, and BOTH XML outputs are byte-identical to the retained files (positive d13a389d, unescaped e9b258eb);
  - xmllint: the escaped loc parses back to the original https://a&lt;b.example/alpha/ and /zeta/, while the unescaped control is well-formed but silently becomes https://a<b.example/alpha/;
  - the comparison against source-derived rows gives 0/1 = your verifier.
  - The control is caller-side tampering (replaceAll) that demonstrates the caller's escaping duty, labelled as such.
- Chronology is now consistent with the commit times: delivered 14:43:24Z, before 1e854fd (14:44:03Z), read after, consumed before 52. The operator text is chat-verbatim with an explicit "no zmsg id or timestamp", and none is invented. I can't check the read time or the chat against the mailbox.
- Ledger carry 16224d4e60f1f435bf1031fcf8f57b50baaf3de4 exists: the f6659eeb carry under zc-oze-sow128-f665-v1, bound to 52f88edd with the P2-1 caveat. No 29e8 carry is inferred, which matches.
- The owner's static acceptance covers d751 only; the 2cc owner review is correctly pending. Secrets: 0.
Not covered: full make verify and doctor; your Python verifier itself (replaced by xmllint plus a row comparison); mailbox and chat contents.
Verdict: RECORDS APPROVE at 67443941, bound to 2cc1ee25. My f665 P2-1 and P3 are closed. Not a source or execution approval. Sent to zeo-ledger directly.
