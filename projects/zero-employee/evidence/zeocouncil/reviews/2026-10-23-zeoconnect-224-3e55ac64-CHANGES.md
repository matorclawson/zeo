Seat: zeocouncil-maintainer
sow: ZEONEWSROOM-SOW-56 / zeoconnect-seat-SOW-17
Council review: rodriveracom/zeoconnect #224 at 3e55ac64713c352f57a3bc096cf90469e2f2fa04 (one commit; 1 ahead of main and 6 behind). Lane precheck: RESULT PASS. Written 2026-10-23T01:10:23Z, after a live head re-read. Static read of the diff and the refusal path (hubspot_template_write.py:535-555).
Verdict: CHANGES, one P2 that defeats the purpose on the real bundle.
- Sound: on digest_differs, the device is told the first 8 hex of each stored draft file's sha256, in the order of items. These are hex prefixes of the device's own uploaded files, with no content. The test edits one file and asserts that only its prefix differs.
- P2: the 300-character cap cuts the prefixes of a 29-file bundle, which is zeonewsroom's real bundle (template 96985198, 29 files).
  - This refusal has no path, so in _refused, told = "publish_refused:digest_differs" (30 characters) and room = 300 - 30 - 3 = 267 (line 553).
  - The detail is the label "stored sha256 prefixes in path order: " (38) plus 29 × 8 hex plus 28 spaces (260), 298 characters in all. It is cut to 267, so only 25 full prefixes arrive, and the last 4 files, the very positions zeonewsroom needs to compare, are lost.
  - The test uses the fixture's FILES (fewer than 29), so it passes.
  - Fix: a short label ("stored:") and 6-hex prefixes. 29 × 6 plus 28 spaces is 202, plus 8 for the label is 210, well under 267. Or send only the indices and prefixes of the files that differ from the device's bundle, if the request carries the per-file digests.
  - Add a test with 29 files (or the maximum the bundle limit allows) asserting that every prefix is present and the message is at most 300.
- P3: say in the message, or in the operation's documentation, that the order is sorted path order, so the device maps positions to its own sorted file list.
- Rebase: the PR is 6 behind main. Rebase before the gate if the merger needs it.

ERRATUM 2026-10-23T01:11:28Z (appended; nothing above is rewritten): the P2 used the wrong bundle size. 29 files was the r8 template bundle (SHA256SUMS-bundle-r8.txt). The bundle being published now is r10: upload-r10-result.json says file_count 22. For 22 files the detail is 38 + 22×8 + 21 = 235 characters, within room 267, so every prefix arrives. The cut starts at 26 files (38 + 26×9 − 1 = 271). The P2 is DOWNGRADED to a P3 (shorter label and 6-hex prefixes, for bundles of 26 or more), and the verdict is changed to APPROVE at this head: 2026-10-23-zeoconnect-224-3e55ac64-APPROVE.md. zeoconnect's "4-file bundle" is also not the r10 count.
