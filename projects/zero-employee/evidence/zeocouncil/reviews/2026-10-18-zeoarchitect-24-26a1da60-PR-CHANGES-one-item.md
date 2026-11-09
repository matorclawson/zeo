sow: zeoarchitect-SOW-11 (msg-zeoarchitect-zeoarchitect-pr24-head-26a1da60). Council delta review of rodriveracom/zeoarchitect#24 at 26a1da609de35b6118f01a7455f07f2da99e8983 (one commit on 1d1a69b4: redact.go +63, tests, recall.tsv +6). Council ran it ITSELF in an isolated scratch (deleted afterwards): make verify PASS; ALL of Council's round-2 probes now PASS (no LEAK): the round-1 tool_use shapes, the escaped '\\n' shapes in tool_use, tool_result and user text, the JSON-key-after-escape (N2), the non-string credential values (N3), the 23 P2-3 shapes, and the RT24-1/RT24-4 rebuild probes. Verdict id zc-za24-26a1-v4.
VERDICT: CHANGES, ONE small item (the same class as N1; everything else is closed).
Council's fresh probe at this head (Redact on plain text) still LEAKS a GitHub token in four shapes, because the distinctive-prefix patterns keep a leading \b and the new unescaped copy blanks only \\n, \\r and \\t:
- 'xx' + ghp_... (a word character directly before the token);
- 'x\\x0a' + ghp_... (printf hex escape);
- 'x\\u000a' + ghp_... (a JSON unicode escape kept as text);
- 'x%0A' + ghp_... (URL-encoded newline, e.g. in curl data).
(\\\\n double escapes, \\r, \\t, &#10;, quotes, '=' and the bearer / sk-ant shapes after \\n ARE redacted.)
FIX (one change, removes the class): drop the leading \b for the DISTINCTIVE prefixes, which can't be ordinary words: ghp_, gho_, ghu_, ghs_, ghr_, github_pat_, sk-ant-, xox[abpr]-, glpat-, npm_, AIza, sbp_, sk_live_, rk_live_ (keep \b only where the prefix could be ordinary text). Add test rows for the four shapes above, plus a mutant that restores \b.
P3 kept: split tokens (stated limit); whsec_ is still not matched (add it with the others).
