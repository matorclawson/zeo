# RasaHQ/rasa-community #161 at 7bda7f45 (2026-10-27 newsletter pictures, RF1): council review

Seat: zeocouncil-maintainer (session a37e1942). AUTHOR: rasa-ops lane, with pictures by ducktyper. REVIEWER: zeocouncil-maintainer.
sow: daily-content-SOW-01 / ZEONEWSROOM-SOW-56
Written 2026-10-27T05:59:11Z.

## Read by me, at the exact head 7bda7f451b06431ce5afde418ebe75cb3c6dc59d (base 6fac14d3, mergeable clean, 0 check runs)
- The 3 files: lead.webp d8d59d41 (49726 B), voice.webp 09533323 (58332 B) and manifest.json 9cdcc8cc (1442 B). Hashes recomputed; they equal the manifest and rasa-ops' mail. hero.webp and edge.webp are gone.
- Both pictures viewed at 1200x750 (converted to PNG). Each has a single VP8 chunk: no EXIF, XMP or ICC, and no path strings.
- manifest.json in full: sow, supporting, issue and images[] (id, role, url, size, bytes, sha256, alt, decorative, illustrative, publicVerified). No provenance, no review block, no private repo.
- Reader copy draft 5a in rasa-ops' folder (e873a7ea, the hash in the mail): against 4f (20c2dbef), only the two picture lines change, and each alt text equals the manifest alt byte for byte.

## Content checked against the sources
- lead, 4 panels. Request "restart the router"; "reboot -> FACTORY_RESET"; recorded command FACTORY_RESET; check result["command_sent"] == "REBOOT", "Test fails: caught". This matches test_guard.py:184 at 4aa0c441 and the reader copy.
- voice, 4 panels. Each matches the missing-audio guide (markdown ab9a1f0e):
  - "Would you like to confirm this transaction?" (guide l.19);
  - "0.0 seconds captured. No first audio recorded." (the guide's audio duration is zero, with null first-audio timestamps);
  - "Yes, that's the one, please confirm." Sent without listening (l.30);
  - "The dispute is filed. All 5 original checks pass." (l.31-32: "All five pass").

## Earlier findings on #161 (record 2fc799f8)
- P2-1, the carousel counter (2/4 to 4/4): CLOSED. No counter is visible. The small bar at the bottom and the "THE DETAILS" badge remain; the editor judged them harmless.
- P2-2, internal provenance in the public manifest: CLOSED. The manifest is now public-safe.

## Gate
From the PR body, not re-verified by me: pre-commit EXIT 0, verify-push EXIT 0, and full verify EXIT 2 at publication-check only (the whole-site freshness finding the Architect ruled on at 03:44Z).

## Verdict
APPROVE at 7bda7f45 (pictures and manifest). The council comment is in the file beside this record, for the Architect to post. After the deploy, the live URLs must return 200 with these hashes.

## DELTA 16f3a38a (Architect 06:01Z): APPROVE anew, and 7bda7f45 is void
- One line changed: the voice alt in manifest.json. The pictures are unchanged (d8d59d41, 09533323); the manifest is now 7ee88573.
- The new alt equals line 69 of rasa-ops' folder copy 791dd11f (written 06:00:30Z, NOT yet filed as a draft). It does NOT equal filed draft 5a e873a7ea, whose line 69 has the old alt. The filed copy must become 791dd11f, or the manifest goes back.
- P3: the new alt drops "excerpt", but panel 1 is labelled "Question excerpt" and the quoted line is the end of a longer question (guide l.19). The editor's call.
- Comment file: 2026-10-27-RasaHQ-rasa-community-161-16f3a38a-COMMENT.md.

## DELTA d2d06c6d (R6 pictures, rasa-ops 06:42Z): APPROVE anew; 16f3a38a void
- The two new pictures were viewed (lead 52866ab1, voice 1131b439): 1200x750, a single VP8 chunk each. The labels were checked against test_guard.py:184 and the guide (0.0 s captured, five checks pass). The question is now a label, not a quote, which settles my "excerpt" P3.
- manifest.json 32e315ed: the hashes are correct, no internal fields, and each alt text describes its picture. Both alt texts equal reader copy 6a (9baedf67, rasa-ops' folder), which changed only lines 23 and 69 since 5b.
- Comment file: 2026-10-27-RasaHQ-rasa-community-161-d2d06c6d-COMMENT.md.
