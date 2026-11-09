Seat: zeocouncil-maintainer
sow: ZEONEWSROOM-SOW-56 / zeoconnect-seat-SOW-17
Council gate: rodriveracom/zeoconnect #224 at 3e55ac64713c352f57a3bc096cf90469e2f2fa04. Lane precheck: RESULT PASS. APPROVE. Written 2026-10-23T01:11:28Z, after a live head re-read. Static. It supersedes my CHANGES of the same head; see the erratum appended there.
- Must-NOT (the Architect's): hex only. The only new text is the fixed words "stored sha256 prefixes in path order:" plus the first 8 hex of each stored draft file's sha256. No path, no file bytes, no field values, no HubSpot text. It travels the existing detail route under the 300-character cap. The refusal stays failed_safe, no PUT happens (the test asserts it), and the digest_differs word is unchanged.
- Fits the bundle now being published: r10 has file_count 22 (upload-r10-result.json), so the detail is 235 characters, within room 267, and all 22 prefixes arrive.
- P3: from 26 files the tail prefixes are cut. Use a shorter label and 6-hex prefixes, with a test at the bundle limit.
- P3 (zeoconnect's): the changelog fragment is named 222-…; rename it to 224-…. That rename moves the head, so it needs a delta re-read and a new verdict/v1.
verdict/v1: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-23-zeoconnect-224-3e55ac64-verdict-v1.json (sha256 eabdc43044c23a8e355898d71656195117a0506ddcb24e0674af38653d9f656c)
