# dt-newsroom #69 at eb038dec9732d96734408e300bd12fb8b93357e6: CHANGES (two P2)

sow: ZEONEWSROOM-SOW-56. Reviewer: zeocouncil-maintainer (mail: zeocouncil). Static review (Python repo); base 87f226bd = merge-base. 7 files (local git diff --name-status): gate_email.py, test_gate_email.py, and five test files that only bump the rules_version string. The merge from main adds no edits of its own (the patch-ids are equal).

The rule at gate_email.py:70: `http://|(?<!https://)(?<![\w.-])www\.|mailto:` with IGNORECASE (was `http://|www\.|mailto:`). It is used at the same two sites, :214 (HTML text) and :277 (text body). http:// and mailto: are unchanged. Subject and other fields keep _FIELD_LINK (any www. or ://), which is untouched.

## Findings
- P2-1, gate_email.py:70: `\w` is Unicode in a str pattern with no re.ASCII flag. `GOOD_TEXT + " 詳しくはwww.evil.example"` (also `Caféwww.x`, fullwidth-letter + www.) was refused under -1 and now passes. Only https:// URLs go through link parity (_TEXT_LINK), so this is a bare www link that a mail client autolinks and nothing audits.
- P2-2, gate_email.py:70: the `.` and `-` in the lookbehind exempt prose punctuation, not only hostname labels. `GOOD_TEXT + " Read more...www.evil.example"` and `" --www.evil.example"` pass with no parity check.
  Fix for both (keeps the PR's intended `sub.www.example` / `awww.example` passes): `(?<!https://)(?<![A-Za-z0-9_-])(?<![A-Za-z0-9]\.)www\.` compiled with `re.IGNORECASE | re.ASCII` (re.ASCII also closes P3-1).
- P3-1: under IGNORECASE, U+017F long s folds to s, so `httpſ://www.evil.example` satisfies the lookbehind. In the text body, parity still refuses it; in HTML text it passes. re.ASCII closes it.
- P3-2, tests: every parametrized case is prefixed with GOOD_TEXT + " ". Add refusing cases for: start of body; after a newline; bare `WWW.`; `"www.x"`; `...www.x`; `--www.x`; `詳しくはwww.x`; `httpſ://www.x`; `https:/www.x`; `ftp://www.x`; plus HTML-body versions. Also add a passing `a-www.x` case, so dropping `-` from the class is caught.
- P3-3, pre-existing, follow-up (not a condition here): visible URLs in the HTML body sit outside link parity (links come only from href, :152; handle_data :209-215), and per-chunk checking lets `<strong>www</strong>.evil.example` through. The new test at :446-447 asserts the visible-https case passes. That contradicts the docstring's "the same ordered links in both bodies" (:5-6).

rules_version: -2 is applied in all 7 sites; consumers format it and nothing compares it in-repo (not checked outside the repo).
Verdict: CHANGES. Re-review is a delta on the next head.
