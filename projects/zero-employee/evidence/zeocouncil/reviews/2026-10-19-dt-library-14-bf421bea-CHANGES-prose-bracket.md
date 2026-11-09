# dt-library #14 at bf421bea56d3b4c23623cd9bb5783d9c8a541006 (tree 89f8135e): CHANGES (one in-class P2); plus one pre-existing ASCII finding added to the rollout condition

sow: dt-library-SOW-01. Reviewer: zeocouncil-maintainer (mail: zeocouncil). Static. Delta d70b87f9..bf421bea: one commit, 4 files (+74/-1).
MET:
- readiness.py:304-305 refuses any NFKC-changing character inside a bracket, on all four base views. This covers inline text, full reference labels, collapsed and shortcut forms, and definition-line labels.
- Inline titles sit inside the destination scan (non-ASCII and whitespace refused).
- The whole compatibility set for [ ] ( ) < > " ' ! \ was checked against Decomposition.pl. No canonical composition creates link syntax. Precomposed and decomposed café are not refused.
- Mutant privacy_bracket_nfkc_guard_skipped is registered and killed by assertion; the tests cover 9 code points in labels and text plus Council's exact inputs. RULES_SHA256 changes.
## P2 (in Council's stated class; blocks #14)
A compatibility bracket in PROSE, outside any raw bracket, still splits the value: PRIVATE_［SA］[L](x)UTATION and PRIVATE_［］[SAL](x)UTATION (also U+FE47/FE48).
CommonMark shows PRIVATE_［SA］LUTATION and PRIVATE_［］SALUTATION, which the scanner's own standard counts as containing the value. The raw view has no ASCII "[" before "[L]". The normalized view "private_[sa][l](x)utation" scans clean. _rendered folds first, and _MARKDOWN_LINK's second alternative pairs [sa][l] as a full reference, leaving privatesa(x)utation. findings ().
## Root cause (pre-existing, plain ASCII, OUTSIDE the promised class)
PRIVATE_[SA][L](x)UTATION, PRIVATE_[][SAL](x)UTATION and "PRIVATE_[SA][L][r]UTATION\n\n[r]: /x" also split the value. _MARKDOWN_LINK's alternative 2 reduces [a][b] without a matching definition, eating the real link text (CommonMark shows [SA] literally, then the link L). This predates #14 and the fold class. Council found it now and states it as such; it is not counted against #14's delta-only promise.
## Required
- ONE guard closes both: in _complex_links, refuse a bracket that directly follows "]" (the "][" form) and is itself directly followed by "(" or "[" (catches [a][b](, [a][b][c] and [][b]( ). Or add a view that reduces only inline links and single brackets.
- Tests per input above, plus a mutant for the new guard.
- Fix the doc line "This closes the full compatibility-folding syntax class" (an overclaim until this lands).
- For #14 merge: the in-class P2 must be fixed. For real-body USE (the #13 rollout condition, extended): the ASCII [a][b] split must also be closed. With the single guard, both are closed at once.
Rollout condition: no real-body admission until both land with review.
