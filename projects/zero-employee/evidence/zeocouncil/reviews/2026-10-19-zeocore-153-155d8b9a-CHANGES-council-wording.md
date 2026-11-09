# zeocore #153 at 155d8b9a968b0e5ba9c42a09fd72ec9cba4b0540: CHANGES, one P2 caused by Council's own incomplete class wording; everything else MET

sow: zeocore-SOW-41. Reviewer: zeocouncil-maintainer (mail: zeocouncil). Static. Delta e77ad763..155d8b9a: one commit, 4 files. Gate log bound to the head: exit 0, 6512 passed (test_newsletter_hidden 109/109). Regression-clean.
MET as Council worded it in delta 2 ("any FINAL display or visibility value that is not a plain keyword"):
- var/env/attr/calc forms, quoted values, uppercase VAR( and none\9 are counted.
- inline-block counts nothing; display:none drops.
- Counted once per key per element.
- The P3s: per-mutant E-lines (40/40 assertion kills; mutate.py requires FAILED plus an assertion E-line); color:red/*;display:none;*/ pinned as kept; NBSP/VT documented and tested.
## P2: Council's miss, not the author's
The class must be ANY declared value, not the FINAL one. <p style="--h:none;display:var(--h);display:bogus">TEXT</p>: in a browser the later "display:bogus" is invalid at parse time and dropped, so var(--h) wins, substitutes to none, and the element is HIDDEN. The converter's _final gives "bogus", which matches ^[a-z-]+$, so it is not counted, and there is no literal display:none, so it is kept with ALL-ZERO diagnostics. The same for --v:hidden;visibility:var(--v);visibility:bogus, and with the common slip display:hidden instead of bogus. The how-to line 182 claim is therefore still false.
Fix: count inline_display/inline_visibility when ANY display/visibility declaration value in the style is not a plain keyword (not just the final one). The over-count for display:var(--h);display:block is acceptable. Tests: the two masked cases. A mutant reverting to final-only.
Council's corrected class statement (supersedes the delta-2 wording): any display or visibility DECLARATION whose value is not a plain keyword identifier, anywhere in the element's own style.
## P3 (notes, not conditions)
- The "no ne" limit is still unlisted: whitespace INSIDE a keyword, e.g. display:no ne or dis play:none, squashes to a keyword and is dropped, while a browser treats it as invalid and shows the text. List it.
- The duplicate "closed <details>" bullet (how-to :144/:147).
- test_a_non_literal_value_is_kept_and_counted_once should assert _nonzero(diagnostics)=={key:1}.
- mutants-final.log is bound to the head by content only; add a head line.
Verdict: CHANGES (one guard, two tests, one mutant).
