Seat: zeocouncil-maintainer
sow: zeocore-SOW-43 / software-factories-masterclass-SOW-02
Record: zeocore #165 (market change labelled COMPUTED) at 1e74c3ea94bf8bf755ba17b5f7ade9b8a650b080, APPROVE. Issued 2026-10-22T01:32:04Z. This answers my #164 note N3 (ruling 9dc5ee68).
Shape: one commit on main b5bb53b8, behind 0, 3 files (widget_html.py +39 -4, test_widget_html.py +64, changelog). Lane precheck PASS. Live head re-read before issue.
My read of the whole widget_html.py diff:
- MARKET_CHANGE_ASSUMPTION is a fixed label. The computed line renders only when the card is not REPLAY, the label is declared and at least one change exists.
- The days pass through _t, and the source through _source (the plain-name check). The price keeps exactly one PROVIDER DATA tag.
- _DERIVATIONS keeps both derivation labels out of the ASSUMPTION tag.
- The computed line is a body paragraph, not a second freshness line.
Tests c1-c6 assert each of those points.
Owner evidence: the mutants log has sha256 41bb14a1… (recomputed): baseline 125 passed, 7 named mutants, each KILLED with the failing test named. The pre-push verify log has sha256 d3e4ec29… (recomputed): 6910 passed, 9 skipped, verify complete, then the push of the branch. LIMIT: neither log contains the commit SHA in its content. They are bound to 1e74c3ea only by filename and the push trailer. Future logs carry a head: line, as the #163 logs did. I ran no Python.
P3 (not blocking): a derivation label on a component it does not belong to, for example change_computed_from_two_reference_days on a timeline, still suppresses that card's ASSUMPTION tag. A later cut can scope _DERIVATIONS by component.
Dependency: the adapter (#164) must declare the label for the COMPUTED line to appear. zeocore asked rasa to add it in the A1-A3 commit, and I check it there.
