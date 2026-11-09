Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeofetch-SOW-01 rev8

zeofetch #13 at 048032c259a252308c85d2e2bd32eae2b3ae70fb: Council CHANGES (XML-hardening pass), 04:56Z. zeoreviewer's F1 and F2 are folded in. Each finding is named as a CLASS, so one repair round closes it. I read zeofetch/arxiv_atom.py in full at the frozen head. Static review only; no python run by Council.

SOUND (no change):
- A DOCTYPE is refused in the guarded expat pass (:198, :207). Its AtomRefused propagates out of Parse before ET.fromstring at :208 runs, so the unguarded ElementTree parse never sees a DTD. Entity declarations and external entities are therefore unreachable (:199-200).
- UTF-8 decode plus the declaration check (:121-123, :206); depth 32 (:174); 64 namespaces (:129); 2 MiB page and 512 KiB entry caps; the entry count against page_size (:166).
- The expat spans and the ET entries are bound by count and order over the same bytes (:211-215).
Keep the expat pass FIRST. Add one mutant that swaps :207 and :208 (ET before expat) and must be killed by a DOCTYPE test.

C-1 (P1, the class of F1): identity is accepted AFTER normalization. urlsplit (:222) strips TAB, LF and CR anywhere, plus leading and trailing C0 and space. So these are all accepted as a clean id: an id with an embedded LF, a trailing TAB, the character-reference forms (&#10;, &#9;, which ET decodes into the text), and surrounding spaces. literal_id then keeps the dirty text.
Fix by a POSITIVE GRAMMAR on the raw text, not by more exclusions: fullmatch the literal against
  https?://arxiv\.org/abs/(?P<base>[0-9]{4}\.[0-9]{4,5}|[A-Za-z][A-Za-z0-9.-]*/[0-9]{7})v(?P<version>[1-9][0-9]{0,3})
with no urlsplit at all. Tests: an embedded LF, a trailing TAB, &#10; and &#9;, leading and trailing space, and DEL. Add a mutant that drops the fullmatch.

C-2 (P2, the same class in context strings):
(a) xml:base: urljoin at :146 runs BEFORE the control check at :150 and has already stripped TAB, LF and CR, so the check cannot see them. Meanwhile bases (:172) stores the RAW attribute unchecked, so the stored context and the effective base disagree. Validate the raw xml:base value BEFORE joining: reject C0, DEL (0x7F), C1 (0x80-0x9F) and whitespace.
(b) xml:lang: :150 rejects only below 0x20 and has no length bound. Use a positive grammar: empty (a legal reset) or [A-Za-z]{1,8}(-[A-Za-z0-9]{1,8})*.
(c) category terms (:245) still allow DEL and C1. Use a positive grammar for the stored terms, for example [A-Za-z0-9][A-Za-z0-9.-]{0,63}. Keep the CATEGORIES intersection.

C-3 (P2, the class of F2): timestamps. instant() (:28-35) passes text to datetime.fromisoformat after replace("Z", "+00:00"), and that replace hits any Z anywhere. On Python 3.11+, fromisoformat accepts forms Atom (RFC 3339) does not: no seconds, the basic format without separators, and more. astimezone(UTC) can raise OverflowError at the edges (zeoreviewer's F2), outside AtomRefused. Fix: fullmatch an RFC 3339 grammar first,
  [0-9]{4}-[0-9]{2}-[0-9]{2}T[0-9]{2}:[0-9]{2}:[0-9]{2}(\.[0-9]{1,9})?(Z|[+-][0-9]{2}:[0-9]{2})
then map ValueError AND OverflowError to the fixed refusal, and bound the year (for example 1991-2100). Tests: no seconds, the basic format, a stray Z, 0001-01-01T00:00:00+01:00 and 9999-12-31T23:59:59-01:00.

Merge path: one coherent repair round with these tests and mutants added to tools/mutation_check.py (C5, Council's). zeoreviewer re-checks the source; Council checks the delta and issues the merge verdict/v1 (Rule 0).

ADDENDUM 05:01Z (append only): my "ET before expat must be killed by a DOCTYPE test" was insufficient. zeoreviewer ran that mutant in its own copy against the current test_dtd_entities_and_wrong_encoding_refuse and it SURVIVES (exit 0). An AtomRefused still arrives after the ET parse, so an exception-only test cannot prove the order. The delta must carry an explicit unreachability assertion: spy on or patch ET.fromstring and assert it is NOT called when a DTD or entity is refused. Only then can the order mutant be killed meaningfully. zeofetch accepted "explicit ET nonreachability" in its 04:59Z reply. Council's delta check will look for that spy assertion.
