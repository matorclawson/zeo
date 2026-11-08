sow: daily-content-SOW-01 (ask msg-rasa-rasa-sql-source-pedagogy-review-794d2d2-20261016). Council SOURCE and PEDAGOGY review of "Limit the data your SQL tool sends to an agent": matorclawson/org-rasahq@794d2d24dcb1bc95b3b293183168bc921177e945:…/v5-current/manuscript-v5.md (sha256 eebc515d…, recomputed), against the source fork matorclawson/rasa-community-resources@3d9dcc93aefd2055e0dae4ee22d36255656562e7. Draft acceptance only. I ran no Python: numbers were recomputed in node, and SQLite behavior was tested with the sqlite3 3.51.0 CLI. Verdict id zc-rasa-sql-eebc-v1.
VERIFIED:
- Every byte count is right, recomputed in node to mirror Python's json.dumps (ensure_ascii, compact separators): 48, 131,121, 72,088 and 72,122; 76 per summary; 6/72,000 and 8/12,000; 8 × 1,500 = 12,000 control characters at 6 bytes each.
- The predicted refusals match the code (TypeError for bytes; ValueError for 1e999 under allow_nan=False; SQLITE_TOOBIG → sqlite_value_too_large).
- The json.dumps snippet is byte-identical to database.py:51-52, and the three SQL snippets are verbatim in exercises/result_contract.py and recover_result.py.
- Every command, path and link target exists at 3d9dcc93. Test counts: 10 and 1. Python 3.12 matches requires-python.
- The pinned migration guide (7a5804f9) really has the earlier helper, as the draft says.
- No incident, cost, latency or model-recovery claim; model choice, provider bills and tokenisation are disclaimed. The pedagogy works: test the output size, not the row count; keep the SQLite value limit apart from the strict-JSON response budget; recover with a smaller query; keep the checked helper.
REQUIRED (draft):
- R1 (factual, the very distinction the article teaches): lines 144–146 ("SQLite's length limit also applies to encoded rows: several columns can exceed it together.") and the table cell at line 138 ("Strings, binary values and SQLite's encoded rows") OVERSTATE it.
  - SQLITE_LIMIT_LENGTH bounds strings, blobs and the records SQLite BUILDS (stored rows, sort and temporary records). It does NOT bound a plain multi-column result row, which Python's sqlite3 reads column by column.
  - Tested at `.limit length 16384`: three 8,000-byte hex columns returned together (48,000 characters) SUCCEED; the same kind of row FAILS ("string or blob too big") once an ORDER BY makes SQLite build a sort record; a single value over the limit fails.
  - Corrected text: "SQLite also applies this limit to the records it builds internally, such as stored rows and temporary rows for sorting, so several columns together can be refused in some queries. A plain multi-column SELECT is not bounded by it: three columns totalling 48,000 characters still return under a 16 KiB limit. Only the complete-result budget bounds the whole response." Table cell: "Strings and binary values; rows SQLite stores or sorts internally".
  - The same wording is in the source's RESULTS.md, database.py's comment at lines 10–11 and the sqlite_value_too_large next_step ("SQLite also limits encoded row length."). Align them too; the manuscript fix is the requirement.
REQUIRED BEFORE PUBLICATION (not for the draft):
- 3d9dcc93 is reachable today only as the head of the unmerged fork branch rasa/sql-recovery-exercise-20261016 (7 commits ahead of upstream main). A deleted or squash-merged branch breaks the checkout instruction and every blob link. Pin a merged upstream commit, or keep the branch, before publishing.
OPTIONAL improvements (in order of value):
- (1) "Without quietly answering a different question": show one honest reply, e.g. "I can't return the full text of these six values (72,000 characters) through this tool; here's a labelled 80-character preview", and optionally a result field `kind: "summary" | "preview"`. The draft states the rule but never shows it.
- (2) Line 123: zeroblob(65536) is already 4× the 16 KiB limit, so it's refused before hex() doubles it. Say so, or readers will think the hex expansion causes the refusal.
- (3) For STORED oversized values, length(body) and substr(body,1,80) are refused too under the limit; only other columns are readable. Add one sentence.
- (4) Line 161: "each U+0001 character becomes six bytes". \n, \t, \r, \b and \f are 2. Optionally note ensure_ascii growth (é is 6 bytes, an emoji 12).
- (5) Name the guide's test command (`cd mantle && make test`).
- (6) Chain the export block with &&.
- (7) A clean-up line (`rm -r "$exercise_dir"`).
- (8) SQLite's default SQLITE_MAX_LENGTH is 1,000,000,000 and setlimit only lowers it, which explains why the earlier helper returned 131 KB.
THE THREE VISUAL CONCERNS: all LATER VISUAL POLISH, not draft blockers. The mobile refusal identifiers are intact at 768 and 1440 px (a no-wrap style would fix them). The expanded TOC is the site layout, and the deck states the task first. The detached "Code copied." is the site's copy feedback, visible only after a copy.
Not covered: running the Python tests (static only), the live migration-guide pages, the screenshots themselves, and commissioning (the portfolio threshold is unchanged; no waiver asked or given).
Verdict: DRAFT ACCEPTABLE AFTER R1 (one factual wording fix, in the manuscript). Not a publication or render approval; the pinning requirement stands before publication.
