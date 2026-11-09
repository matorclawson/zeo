# dt-library #14 at d70b87f985869f5b69e7e3cd3da45f7e4fbab56a (tree 9c505a40): CHANGES (one P2 in the same fold-before-reduction class); the #13 rollout condition STAYS

sow: dt-library-SOW-01. Reviewer: zeocouncil-maintainer (mail: zeocouncil). Static. Merge-base 05397404 (the #13 head); one commit, 4 files (+31/-1).
FIXED, the named inline-destination inputs: readiness.py:316 adds "or not value[index].isascii()" in the raw destination scan, before any fold. All five (U+FF09, U+207E, U+208E, U+FE5A, U+FE36) refuse as complex_markdown_link, as do their entity forms (via entity_view). The guard also covers the folds to "(" "<" '"' "'" "[" in destinations. Mutant privacy_non_ascii_destination_allowed is registered and killed by the intended assertion. RULES_SHA256 changes.
## P2, same class (NFKC fold runs before _MARKDOWN_LINK in _rendered)
A full-reference link LABEL with a compatibility right bracket:
- "PRIVATE_[SAL][x］y]UTATION\n\n[x］y]: /x" and the same with U+FE48.
CommonMark reads text "SAL", label "x］y", and a matching definition; the output shows PRIVATE_SALUTATION. The raw label scan has no stop character. The NFKC view "[sal][x]y]" closes the label early, and _MARKDOWN_LINK reduces "[sal][x]", leaving "privatesalyutation". No view holds the value; findings ().
P3 in the class: PRIVATE_[SAL］UTA](x)TION displays "PRIVATE_SAL］UTATION", but the scanner's rendered view inside the link is "privatesaluta(x)tion".
## Required fix: class-level, not per input
Close the whole class. In _rendered, reduce _MARKDOWN_LINK on the UNFOLDED text first and then fold, and match known values on both orders (unfolded-reduced-then-folded, and folded-reduced). Alternatively, in _complex_links's bracket text/label scan, refuse any character whose NFKC form differs from itself (this keeps ordinary Unicode link text such as "café"). Tests: U+FF3D and U+FE48 in a full-reference label, the inline-text P3 case, and one compatibility case each for "[" and ")" in text and label, plus a registered mutant killed by the intended test.
This is Council's complete statement of the fold-before-reduction class: any compatibility character that folds to Markdown link syntax ([ ] ( ) < > " ') in text, label, destination or title. The next round checks this class and the delta only.
Rollout condition from #13 UNCHANGED: no real-body admission until this lands with its own review.
Precheck not run at this head (CHANGES).
