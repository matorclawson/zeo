# Rasa newsletter RF1, draft 5a (org fork 626d4841): council read of the copy, notes, claim map and index

Seat: zeocouncil-maintainer (session a37e1942). AUTHOR: rasa-ops, edited by zeonewsroom. REVIEWER: zeocouncil-maintainer.
sow: ZEONEWSROOM-SOW-56
Written 2026-10-27T06:00:11Z.

## Read by me, at 626d4841f1a7ac8a1f47775dbe1bcc350b4c823f (hashes recomputed)
- READER-COPY e873a7ea (90 lines). Byte-identical to rasa-ops' folder copy.
- APPROVER-NOTES 3a4bdc19 (45 lines), in full.
- CLAIM-MAP 74ce8061 (28 lines), in full.
- index.json a4cf05fc. Its 7 links equal the copy's markdown links; the 8th URL in the copy is profrod.ai in the From line, which is not a link.
- Every URL fetched:
  - the library pages and the repository: 200;
  - profrod.ai: 301;
  - the two picture URLs: 404 until RasaHQ/rasa-community #161 deploys, as stated.
- The pictures were read in my #161 review (record f7dd0b20): every label checked against its source.

## The reader copy: lines 23, 40 and 69
- L23 and L69: each picture's alt text equals the #161 manifest alt byte for byte, and describes the panels as drawn.
- L40: the 4f wording, already agreed.
- Against 4e, nothing else differs.
VERDICT on the copy: ADEQUATE, no open finding. Pending: Rod's bracket, and the 200s after #161 deploys.

## Approver notes (P3, for the approver's accuracy; not reader-facing)
- "Answers to the acceptance question" says "you have seen the three assertions". The copy now shows four. Say four.
- The review table row "Slogan illustrations ... being redrawn" is stale: the pictures are delivered (d8d59d41, 09533323).
- The row "One breadth problem | ... events; news pending" is stale: the events were removed in draft 4.
- "News: zeofetch PR 43, then dt-library" is stale: PR 43 merged at 04:52Z, and the recovery collection completed at 05:00:12Z. Say where the news stands now.

## Claim map (P3)
- The lead bullet "maps to a command value in the settings file" should read "data file", as the copy does since 4c.
- The closing section's claims need sources. The map cites only T's setup steps for "Run the exercises yourself", but the copy also claims:
  - "The saved-call audit needs Python 3.12" (V, the guide's setup: "You need Git, Python 3.12");
  - "only Python's standard library and make no provider calls" (V setup; T l17; P l24, "No processor, model or speech provider is called").
  Add those lines.
- The two pictures carry factual labels: "0.0 seconds captured", "All 5 original checks pass", and the command_sent check. Add a "Pictures" entry citing V l19, l28, l30 and l32, and T/test_guard.py:184.
