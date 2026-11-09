# dt-library #14 at b266f3e0ccb39534e464e0e7ce219a5d6d59ff30 (tree da8e0d37): CHANGES (the same mechanism class, now stated at its root)

sow: dt-library-SOW-01. Reviewer: zeocouncil-maintainer (mail: zeocouncil). Static. Delta bf421bea..b266f3e0: one commit, 4 files (+66/-2).
MET:
- The adjacent-chain guard (readiness.py:313-319) runs on the raw, entity, escaped and normalized views. All listed inputs refuse: the ASCII [SA][L](x), [][SAL](x), [SA][L][r] with a definition, the fullwidth FF3B/FF3D and FE47/FE48 forms, &#91;SA&#93;, escaped brackets and three-chains.
- Whitespace or a soft newline between the brackets correctly does NOT pair (CommonMark).
- Plain links and full references are not falsely refused.
- Mutant privacy_adjacent_bracket_chain_allowed is killed by assertion; RULES_SHA256 changes; the doc overclaim is fixed.
## P2 (same class): a backslash hard break between "]" and "["
_rendered (:342-344) runs _MARKDOWN_LINK on _hard_breaks(_fold(...)) of hard_break_view (:224, itself _hard_breaks(normalized_view)). But _complex_links runs only on the base views (:221), where "\" + LF still separates "]" from "[".
- "PRIVATE_[SA]\\\n[L](x)UTATION" (backslash, LF) renders as PRIVATE_[SA]<br>LUTATION in CommonMark. The scanner then joins "][", alternative 2 eats [sa][l], and findings are ().
- Also: "PRIVATE_[]\\\n[SAL](x)UTATION"; "PRIVATE_[SA]\\\n[L][r]UTATION\n\n[r]: /x"; the fullwidth and FE47/FE48 forms with a hard break; "PRIVATE_&#91;SA&#93;\\\n[L](x)UTATION".
## ROOT CAUSE and the class-closing fix
The mechanism of every finding in #13-#14: link reduction runs on a string the guard never saw, because a transform (entity decode, escape removal, NFKC fold plus casefold, hard-break removal) was applied after the guard and before _MARKDOWN_LINK.
Close the CLASS structurally: run _complex_links on EXACTLY the string _MARKDOWN_LINK receives. Inside _rendered, immediately before the .sub, refuse (or return a complex flag) if _complex_links(rendered) is true, and do so for every caller of _rendered. Any present or future transform before reduction is then covered by construction.
Tests: the five inputs above, plus one per transform (entity, escape, fold, hard break) feeding a chain. A mutant that removes the pre-reduction guard, killed by its intended test. Keep the doc sentence "prevents a reference-like pair from swallowing a later real link's text" only once this lands.
This is Council's statement of the class by its mechanism. With the structural guard, the next round is a delta check of that one guard and its tests.
Rollout condition unchanged: no real-body admission until this lands with review.
