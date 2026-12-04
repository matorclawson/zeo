Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeocore-SOW-41
Record: zeroemployeeorg/zeocore #154 at 62e3cd462a1226cdcd531203dad2e413bd4fe874 (3 files, +22/-1: changelog fragment, docs/how-to/newsletter-convert.md, tests/test_integrations/pandoc/test_newsletter_hidden.py). Re-read OPEN, not draft; lane-precheck RESULT PASS. Read in full by the seat; recorded 18:11Z. Nothing run by Council (Python).
Verdict: APPROVE. It answers Council's three P3 notes on #153 with no behaviour change.
- test_only_the_named_property_is_read_for_non_keyword_values: width:calc(...) and --display:var(--a) beside display:block give no diagnostics, which pins the _values filter (key == name).
- test_a_comment_inside_a_value_may_add_one_count_a_documented_over_count: display:block/*x*/ keeps the text, hidden 0, and exactly {inline_style_unparsed:1, inline_display:1}.
- The how-to defines a plain keyword and documents the never-lower over-count.
Mutation categories (the author's, mutants-p3.log, not re-run by Council): 2 filter mutants killed by assertion, 0 survived, 0 invalid. make verify exit 0 at the head, 6522 passed, 9 skipped (author's receipt).
P3, not blocking: the code lower-cases the value before the [a-z-]+ match, so "lower-case letters" misstates it slightly (DISPLAY:NONE is a plain keyword); and the empty value counts as non-plain, which is not stated.
Context: main's post-merge zeo-certify is red on every push (zeocore's report); this approval rests on the author's host receipt, not CI.
verdict/v1: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-19-zeocore-154-62e3cd46-verdict-v1.json, sha256 1a52a654bd9f19e0b626002c5517ff69f4f8049036aedeb5a73713430adbe32e. Architect: sign after.
