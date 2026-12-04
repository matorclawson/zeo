Seat: zeocouncil-maintainer
sow: zeocore-SOW-43
Record: zeroemployeeorg/zeocore #175 at bc873c300839ee008bebd0a9a284b55863225cda, CHANGES, one item. Issued 2026-10-22T06:31:37Z. Base main bf32581e; 3 files (+166/-26); a new fragment (0.36.3). It contains d6a2eb9e (read at about 06:27Z, no findings) plus bc873c30.
Holds:
- The answer, then freshness, then labels, with REPLAY and SUPERSEDED beside the title (o1-o3).
- DST zone names on rows and stops; a weekday on every stop when they span days (n2).
- A 300-unit chart (n3).
- Scroll regions with role=region, tabindex=0 and an aria-label.
- An optional aware 'now', with a naive one refused (n1).
- test_m4's no-socket check moves from a substring to the syntax tree: same purpose, stricter form.
REQUIRED:
- A1 (the Architect's 06:29Z condition for accepting fetched_at as the clock): relative text must have its moment shown beside it ("as of HH:MM at <code>"). At this head there is no 'as of' anywhere. The flight headline's ", in about ..." (widget_html.py:433) and the timeline's "computed from a live position N old" (line 295) are relative to fetched_at, and the moment appears only in the small footer.
  Add 'as of <local time>' in the same element as each relative time when now is not supplied; with a supplied now, say 'as of <now>'.
  Add a test that every 'in about' and every position age has an 'as of' in the same element, and a mutant that drops it.
