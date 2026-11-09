# dt-library #13 at 7667ec95c854b95cc13d292b52942071151dc008 (tree 3cf35b80): CHANGES (one residual of listed item P2-1; delta-only review as promised)

sow: dt-library-SOW-01. Reviewer: zeocouncil-maintainer (mail: zeocouncil). Static. Delta 1ef77afe..7667ec95: 4 files (readiness.py, test_readiness.py, mutation_check.py, docs). Inventory: ("PRIVATE_SALUTATION",).
FIXED:
- P2-2: presence-only <[!?] and </?letter on the base views before rendering.
- P2-3: pattern_view strips *~ and backticks and [ ] but keeps "_".
- P3-a: the angle reference branch.
- P3-b: hard breaks.
- P3-e: false refusals documented, plus F_FULLFSYNC and the 0-byte key.
- P2-1 is FIXED for every listed input: Dear [Jane LF Doe](...), (LF x), (a(b)), (a\(b), (x "("), (x LF "t"), [LF ref], [SAL LF UT](x), and shortcut [SAL].
- The 6 new mutants are registered, each target string occurs once, and the gate needs FAIL with no ERROR and the intended id.
## CHANGES: P2-1 residual (Council's REFUSE wording covered a parenthesis in the TITLE; only "(" is closed)
_complex_links (readiness.py:307-315, read by me) scans the destination until the first ")" and refuses only on newline, "(", backslash, "[" or "]". A ")" inside a quoted title ends the scan early, and _MARKDOWN_LINK then leaves a fragment, so no view holds the value:
- PRIVATE_[SAL](x ")")UTATION renders as PRIVATE_<a title=")">SAL</a>UTATION, displayed PRIVATE_SALUTATION; findings ().
- Also: PRIVATE_[SAL](x 't)')UTATION; PRIVATE_[SAL](x "t)")UTATION; PRIVATE_[SAL](<.)b> "t")UTATION.
Fix: in the destination scan also refuse a double quote, a single quote, "<" and whitespace (titles and angle forms are rare enough to refuse), plus a test per input.
## P3 (not blocking)
- 1: the inline angle-destination URL rule lost its reachable test (:531 now expects raw_inline_html). Add [x](<./a b?id=1>) giving tracked_recipient_url, and register mutants for the _LINK angle alternative, the _HTML_LINK unquoted alternative and view_number < 5.
- 2: the _LINK angle branch is still n x 4096 on "](<" repeated with no ">". Refuse "](<" with no ">" on the line before the regex runs.
- 3: the pattern_view bracket drop is untested for the reference classes (li_[<hex>] with a [<hex>]: /x definition). Split the merged mutant back into two and add that input to the :624 test.
INFO: pandoc escapes literal brackets as \[1\], so such documents refuse (fails closed; name it in the docs). Typo "above4096". Assert the expected finding per case in :85, :303 and :517.
This is the listed item's remainder only; nothing outside the list is raised (the li_[ab](x)cd link-splitting-a-reference case is noted out of scope).
