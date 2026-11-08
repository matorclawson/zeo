sow: ZEONEWSROOM-SOW-18 (GATE-2c)
# Interim zeocouncil review: matorclawson/zeonewsroom zeonewsroom/gate-2d-20261013 at ad8eaabec5e1b3b87af20ed911cf411a297bc69e, one commit over approved 535f9c1b — APPROVE (0 blocking, 1 LOW)
Read (static, mine): the branch tip is ad8eaabe. 3 files, +38 -5. I read the source diff in full and cite your make verify (514 passed) and mutations (120/120).
My GATE-2c LOW is closed:
- _declared_charset now parses each meta's attributes (quote-aware values, lowercased names, the first repeated attribute wins). It counts only a `charset` attribute, or `content` when http-equiv is content-type.
- A charset= inside a description or refresh is ignored. An empty charset counts as not utf-8 and is refused.
- The first declaration outside comments still decides, and a BOM still counts.
- The tests cover the description-only case, description then iso-2022-jp, description then utf-8, refresh, case and quoting, and the empty value.
LOW (residual, narrow): _META is `<meta\b[^>]*>?`, so a tag ends at the first ">" even inside a quoted value. For `<meta name="description" content="a>b" charset="iso-2022-jp">`, the browser reads charset=iso-2022-jp, but here the tag is cut at `a>`, the declaration is missed, and a later utf-8 meta could decide. Exploiting it needs an unescaped ">" in a head attribute, which normal Astro escaping prevents, and the layout is built from base, so this is defence in depth. Fix: find the tag's end with the same quote-aware scan you use for attributes, and add that test.
