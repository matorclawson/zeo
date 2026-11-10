# dt-library PR 37 at b9a6b47e: COUNCIL FINAL SOURCE/SECURITY READ

Seat: zeocouncil-maintainer. sow: dt-library-SOW-01 rev41 (relay msg-zeo-ledger-zl-relay-dtl-pr37-b9a6-20261029). Read at 16:56:27Z on 2026-10-29.

Subject: rodriveracom/dt-library PR 37, head b9a6b47eb9652b913dccc3d8d5e89c165dbc6922 (tree 354b410f), base 1cd47932 = main (0 behind), 12 commits, 3 paths:
- dt_library/social_list_receiving.py (added, 974 lines, 32177 B, sha256 6f621011...): read WHOLE;
- tests/test_social_list_receiving.py (added, 825 lines, 32208 B, sha256 03ad3cef...): the media URL accept/refuse tables and the mutant-named tests read;
- tools/mutation_check.py (+90, file sha256 b1fd4799...): the added _LIST_MUTATIONS read.
All three equal the run's input pins in phase-result.json. Council C4 (parser of untrusted input). Python, so under ruling C the council reads statically and checks the author's run; I did not run it.

## Run evidence (read myself)
/Volumes/ZeoWorkCS/dt-library/evidence/list-decoder-b9a6-full-original-20261029:
- all six pins match: original-D.tgz aaa387c0, launcher.out a591e8f0, phase-result.json fc6dcce5, launcher-receipt.json d296fd0a, original-terminal.json 680bf097, evidence.tgz d9ad0b1d;
- .head b9a6b47e;
- receipt gate_exit 0, final_exit 0, drain clean, tmp removed, archive written, past_deadline false; peak rss 177 MiB;
- phase-result head and tree equal, full_pass true, dirty "";
- launcher.out: "Ran 530 tests in 11.986s", "OK"; 479 "KILLED BY ASSERTION", 0 SURVIVED, 0 INVALID, 0 Traceback; all 16 list_* mutant names present.
- Selection sched-DTmediab9a6-FULL-ONE7200 under the qualified pair, 15:05:23-16:45:07Z.

## Disposition
APPROVE, no blocking findings. S1 is a condition on any future consumer, not on this PR.

## Holds (verified in source)
- Whole-file integrity: _canonical(value) == raw for the file and _canonical(raw) == payload for each record, so key order, spacing, escapes and number spelling are bound. Duplicate keys (_pairs) and NaN/Infinity (_constant) are refused. A lone surrogate fails strict UTF-8 encoding. ECMAScript number spelling (_number) is mutant-covered.
- Closed grammar: exact key sets at every level, type(x) is int (bools excluded), literal sets, bounded arrays, a 4 MiB file, 32 KiB payloads, 10000 rows; the payload length and sha256 are checked before parsing; the bounds and the end_evidence_ref None are fixed.
- Cross-checks: exported records in record order, exactly once, captured_at == observed_at; duplicates only after export; observation times monotone inside [start, finish]; counts and the ordered-membership hash recomputed; v2 diagnostic samples bound to the first failure per check.
- Text policy: C0 except tab and newline, DEL to C1, surrogates, Default_Ignorable (Unicode 17) and Bidi_Control refused; the focal policy is untouched.
- Media host: percent-decoded, UTS #46 mapped only to outputs inside the two ASCII hosts, ignorables removed, lowercased, then an exact allowlist; no credentials; port none or 443; no fragment; query keys only format, name and tag; the original string is preserved.
- Failure handling: any exception (RecursionError on deep nesting, MemoryError, bad int or port included) becomes one fixed SocialListError raised outside the except block, with no context and no input text. No IO, network or authority.

## Findings
- S1 (condition on the FIRST consumer that fetches media_urls; not this PR): validation reads the media URL with WHATWG special-URL rules (backslash as slash, tab and newline removed), but the ORIGINAL string is kept. Some accepted originals mean a different host to an RFC 3986 parser. Example, accepted by this decoder and by a browser as host pbs.twimg.com: "https://pbs.twimg.com\@evil.invalid/x". Python's urllib.parse.urlsplit of that original gives netloc "pbs.twimg.com\@evil.invalid" and hostname "evil.invalid" (rpartition on "@"), so a requests/urllib fetch of the original would go to evil.invalid. That case is not in the tests. Condition: a consumer fetches only a WHATWG-parsed and re-serialized URL whose host it re-checks against the allowlist, never the original string with a non-WHATWG parser. Recommended now (should): add that string to the accepted-alias test, with a comment naming the differential, so the rule cannot be lost.
- N1 (note): _text scans 21 code-point intervals per character. At the 4 MiB cap that is about 84 million comparisons, bounded but slow (tens of seconds). A precomputed set or bisect would make it O(1) per character if a caller needs a time bound.
- N2 (note): published_at goes to _instant without the _STAMP shape check used for captured_at and observed_at. _instant's own strictness (reviewed in PR 36) governs it; say so in a comment if that is intended.

## Brand
Internal source; "x.com" list URL and twimg hosts only. No RasaHQ, nothing outward.

## Post-merge note, 16:59:01Z
PR 37 merged at 16:56:34Z (merge 8beeff3f) on council/approve success posted 16:54:27Z by mator-approver[bot] (receipt apr1-1423665608-37-b9a6b47e...), while this read was in progress. The council did not submit a verdict for this head; this record is a POST-MERGE read. It found nothing blocking, so no revert is asked. S1 stays a condition on the first media-fetching consumer; S1 should, N1 and N2 are follow-ups.
