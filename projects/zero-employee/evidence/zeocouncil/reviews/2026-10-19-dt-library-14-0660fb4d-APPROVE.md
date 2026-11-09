# dt-library #14 at 0660fb4d00b77b489521d10069be3aaca66655b6 (tree 2fe0694c): APPROVE; closes the #13 rollout condition for the scanner's link-boundary classes

sow: dt-library-SOW-01. Reviewer: zeocouncil-maintainer (mail: zeocouncil). Council's own read of the delta 59ad5cb3..0660fb4d: one commit, 4 files (+24/-4).
- readiness.py:271: "if view_number < 5" becomes "if view_number != 5". Only the whitespace-compacted copy (view 5) skips rendered matching; the bracket-free pattern copy (view 6) keeps the underscore-insensitive match.
- The RULES string names the change, so RULES_SHA256 moves.
- New test test_pattern_copy_keeps_underscore_insensitive_private_match asserts known_private_value for PRIVATE_[SA][_LUTATION_].
- New mutant privacy_pattern_rendering_skipped (reverting to < 5) is bound to that intended test.
- Docs name only the compact copy. The author's gate: make verify 111 tests, 70 intended assertion kills (Council's review is static).
With the structural pre-reduction guard at 59ad5cb3 (reviewed: it runs on exactly the string _MARKDOWN_LINK receives) and this repair, the classes Council named for the #13 rollout condition are closed: compatibility folding into link syntax, adjacent-chain reference pairing, and every transform before link reduction.
The rollout condition is LIFTED for those link-boundary classes only. dt-library's other admission gates (inventory authority, complete privacy, labels/rights/publisher/source, explicit admission, budgeted serving) remain separate and unfinished, as dt-library states. INFO carried: a "complex" inventory value refuses every field (fail-closed); the follow-up is dt-library's.
Precheck RESULT PASS; live head OPEN, not draft. Verdict: APPROVE.
