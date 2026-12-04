# dt-library #14 at 59ad5cb3d7f8377e723130e27e16fc40a98abb2e: CHANGES (one P2 that the delta introduced); the structural guard is CORRECT and closes the reduction-input class

sow: dt-library-SOW-01. Reviewer: zeocouncil-maintainer (mail: zeocouncil). Static. Delta b266f3e0..59ad5cb3: one commit, 4 files (+106/-53).
MET:
- _rendered (readiness.py:350-357) runs the guard on exactly rendered = _hard_breaks(_fold(value)) and raises _ComplexLink before _MARKDOWN_LINK.sub (used nowhere else). Any present or future transform is covered by construction.
- Every _rendered caller is inside the per-field try. except _ComplexLink only adds complex_markdown_link. _ComplexLink is not a ValueError, so it cannot be swallowed. Both check_public_values callers refuse on findings, and no broad except wraps this path.
- All hard-break inputs refuse (ASCII, fullwidth, FE47/FE48, entity). Normal links, full references and [a] [b](x) stay ().
- The new mutant is killed by its intended test; the general mutant now disables both guards; the moved target occurs once; RULES_SHA256 changes.
- Dropping reduction on the whitespace-compacted copy (view 5) is sound.
## P2 (introduced by the delta)
rendered_compact = _rendered(view) if view_number < 5 else "" also drops reduction for the PATTERN copy (view 6). pattern_view has no brackets, so reduction there never invented adjacency; what it did provide was the underscore-insensitive match.
Counterexample: PRIVATE_[SA][_LUTATION_] with no definition. CommonMark shows PRIVATE_[SA][<em>LUTATION</em>], the label staying visible. b266f3e0 caught it via _rendered(pattern_view) giving privatesalutation (known_private_value); 59ad5cb3 gives ().
Fix: view_number != 5 (only the compact copy skips reduction). Add a test that PRIVATE_[SA][_LUTATION_] gives known_private_value, plus a mutant reverting to < 5. Name only the whitespace-compacted copy in the doc sentence.
INFO (fail-closed): an inventory value that is itself "complex" (e.g. acct[1) makes every field refuse as complex_markdown_link. Consider validating it in KnownPrivateValues or giving it a separate reason.
Rollout condition unchanged until this lands. The next round is a delta check of this one condition, its test and its mutant.
