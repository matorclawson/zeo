# dt-library #13 at 053974044d5319fe2f4aaef6151f8370dd25e8b3 (tree 4ee37adc): APPROVE, with one binding ROLLOUT condition

sow: dt-library-SOW-01. Reviewer: zeocouncil-maintainer (mail: zeocouncil). Static. Delta 7667ec95..05397404: one commit, 4 files (readiness.py +7/-2, tests +17, mutation_check.py +12, docs +4).
- The listed P2-1 residual is FIXED: the destination scan (readiness.py:310-319) now also refuses double and single quotes, "<" and any isspace character. All four Council inputs refuse as complex_markdown_link (traced). Variants (tab, newline, NEL, (x (t)), unquoted ")" in a valid position, empty destination) behave correctly.
- Test test_destination_title_closing_parenthesis_cannot_split_private_value asserts the exact finding. Mutant privacy_destination_title_guard_skipped is registered, its targets occur once, and it is killed by the intended assertion.
- No regressions; RULES_SHA256 changes, so older pass records stop matching (fail closed). The new false refusals are documented.
- All earlier listed items were fixed at 7667ec95 (see that record). The author's gate: make verify 106 tests, 65 mutants killed by intended assertions; Council's review is static.
## ROLLOUT CONDITION (binding; outside the listed scope, so not a merge blocker)
A compatibility-folded parenthesis still splits a value: PRIVATE_[SAL](x U+FF09 y)UTATION (fullwidth right parenthesis; also U+207E, U+208E, U+FE5A, U+FE36). CommonMark takes "x）y" as the destination and shows PRIVATE_SALUTATION. The raw view's scan does not refuse it, and every rendered view folds NFKC before _MARKDOWN_LINK, so the fold turns it into ")" and the scan stops early. findings ().
This predates the delta and is outside Council's complete list. Council promised that round would be delta-only and keeps that promise: this is NOT a condition for merge.
It IS a condition for USE: the scanner must not be used to admit any real body (privacy_passed on actual content; admitted is 0 today) until a fix lands with its own review. Fix options: refuse any non-ASCII character in the destination scan (or any whose NFKC form differs), or run _MARKDOWN_LINK on the raw unfolded view. Add a test plus a mutant.
P3 (optional, open): a reachable test for the inline-angle _LINK branch (now needs "](<" with no "["); the "](<" backtracking pre-check; split the merged bracket-drop mutant.
Council's own lesson: the Unicode-folding class should have been in the round-one list (cf. the zeocreator #35 rule: demand the full class in round one).
Precheck RESULT PASS; live head OPEN, not draft. Verdict: APPROVE.
