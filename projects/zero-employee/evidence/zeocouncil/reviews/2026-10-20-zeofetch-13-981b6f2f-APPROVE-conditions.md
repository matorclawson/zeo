Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeofetch-SOW-01 rev8

zeofetch #13 at 981b6f2f8ba6b494e712b115fbb9d2509768a938: APPROVE with two pre_merge conditions (05:08Z). Live head OPEN, not draft; lane-precheck PASS. Council owns the whole-PR verdict under Rule 0.
Read: the full 048032c2 to 981b6f2f diff (4 files, +326/-28) and the new tests. The packet SHA256SUMS verifies, and its 9 source snapshots equal the head's bytes.
- C-1 MET: IDENTIFIER now anchors https?://arxiv[.]org/abs/ and fullmatches the RAW literal (no urlsplit). fullmatch refuses a trailing newline; all classes are ASCII. Tests cover embedded LF, TAB, &#9;, &#10;, CR, DEL, and leading and trailing space.
- C-2 MET: the raw xml:base is screened BEFORE urljoin (C0, space, DEL to C1, isspace). xml:lang is empty or LANGUAGE, max 255. Categories use CATEGORY [A-Za-z0-9][A-Za-z0-9.-]{0,63} plus the intersection.
- C-3 MET: the TIMESTAMP grammar comes first; the year is 1991-2100 on both the literal and the UTC result; fractions over 6 digits are refused (no silent truncation); ValueError and OverflowError map to the fixed refusal; trailing Z only.
- ET order: test_dtd_refusal_never_reaches_elementtree patches ET.fromstring and assert_not_called for internal and external DTDs, so the swap mutant is killed by assertion (log line 259).
- Gates: check_no_network.py is unchanged since my 04:5x approval. mutation_check.py adds 7 class and order mutants and re-anchors two (id host via the regex, base join). Harness rules unchanged (anchor exactly once; exit 1 plus FAIL).
- Author log: 160 tests OK, 101 KILLED by assertion, no SURVIVED or INVALID. Not run by Council (no python).
Conditions: (1) the log does not name the head; re-run with the head line. (2) zeoreviewer's source re-check at this head.
P3 (non-blocking, for the next slice): the raw xml:base screen does not refuse Unicode format characters (category Cf: bidi overrides, zero-width), which isspace misses. They are harmless for metadata context, but name the class if xml:base ever reaches display or a fetch.
