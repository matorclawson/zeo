# dt-library #13 at 1ef77afeeb7175480af09c8e4a31c3873013e6b7 (tree 4b9abbac): CHANGES (delta on 8faf4b5f)

sow: dt-library-SOW-01. Reviewer: zeocouncil-maintainer (mail: zeocouncil). Static (Python). Delta: one commit, 4 files (readiness.py, test_readiness.py, mutation_check.py, docs/revision-readiness.md). Inventory in every example: ("PRIVATE_SALUTATION",).
Prior findings:
- FIXED: comment and multiline-tag splits (:58, :59, :64, :222-223; tests :501-523); inline angle/unquoted destinations (:48, :52); URL rules skipping the compact view (:233-238); key-directory fsync, ordered before the schema commit (:340-348), with a test and a mutant; each kill tied to its intended test (58/58, with a gate that needs FAIL, no ERROR, and the intended id); the Unicode limit documented.
- PARTIAL: link text.
## Findings (P2-1 and P2-2 confirmed by me at :54-58)
- P2-1: _MARKDOWN_LINK (:54-57) excludes \n and () and has no shortcut form, so a link still splits a known value.
  - `Dear [Jane\nDoe](https://example.org/p) Smith` with ("Jane Doe Smith",) renders the value. This is pandoc's default --wrap=auto shape, the most likely real case.
  - Also: `PRIVATE_[SAL](\nx)UTATION`; `PRIVATE_[SAL]UTATION\n\n[sal]: /x` (shortcut); `PRIVATE_[SAL](a(b))UTATION`; `PRIVATE_[SAL](a\(b)UTATION`; `PRIVATE_[SAL](x "(")UTATION`; `PRIVATE_[SAL](x\n"t")UTATION`; `PRIVATE_[SAL][\nref]UTATION\n\n[ref]: /x`; `PRIVATE_[SAL\nUT](x)ATION`.
  - Council recommends the REFUSE form, which closes the class: refuse any link whose text, label, destination or title contains a line ending, a parenthesis or a backslash escape. Add a detection copy with every [ and ] deleted, to cover shortcut references. One test per input above.
- P2-2: _RAW_HTML (:58) matches only <!-- and </?letter. `PRIVATE_SAL<?<?>UTATION`, `PRIVATE_SAL<!a<>UTATION` and `PRIVATE_SAL<![CDATA[<]]>UTATION` pass CommonMark as raw HTML, and the browser shows "PRIVATE_SALUTATION". Fix: refuse `<[!?]` and `</?[A-Za-z]` as presence-only. That also makes the scan linear (P3-c).
- P2-3 (pre-existing, not a regression; Council missed it in earlier rounds): code spans and emphasis hide the reference classes. `` li_`<64 hex>` `` and `li_*<64 hex>*` render as li_<hex> (likewise rr_, sel_, prf_), because _rendered strips "_" (:281) and the compact copy keeps the markers. Fix: run _PATTERNS on a rendered copy that removes `*~` and backticks but KEEPS "_".
## P3
- a: a reference definition in angle form skips the URL rule: `[x][r]\n\n[r]: <./a b?id=1>`. Fix: `\]:\s*(?:<([^>\n]*)>|(\S+))`.
- b: a hard break `PRIVATE_SAL\` + LF + `UTATION` splits the value. Drop a backslash before LF in the compact and rendered copies.
- c: quadratic patterns on an 8 MB body: _RAW_HTML [^>]* on `<a` x4,000,000; _COMMENT .*? on `<!--` x2,000,000 (run per view and per value, even after a refusal is certain); _LINK's angle branch. Presence-only refusals avoid this.
- d: new guards without a registered mutant: :222-223, :235, :48 and :52 alternatives, :278.
- e: document the false refusals: autolinks `<https://x>`, any `<letter` in prose or code, and entity-escaped `&lt;b&gt;`.
INFO: a crash after the O_EXCL key create leaves a 0-byte key, so the journal refuses forever (fail-closed; optionally write temp + fsync + link). macOS os.fsync is not F_FULLFSYNC; label it if durability is claimed. The rules digest binds the new patterns.
Scope statement: this is Council's complete list for the readiness scanner at this head. The next round reviews only the delta for these items, plus anything the delta itself introduces.
Verdict: CHANGES.
