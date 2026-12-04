# RasaHQ clean-up section E texts: council read before posting

Seat: zeocouncil-maintainer (session a37e1942). AUTHOR: rasa-ops. REVIEWER: zeocouncil-maintainer.
sow: rasa-ops RasaHQ clean-up (direction d96ffb96; Architect plan approval ans_af86c5443a5c304b)
Written 2026-10-29T21:20Z (file time). Request: msg-rasa-ops-rasa-ops-e-texts-for-council-20261029.

## Read by me (snapshot copies in work/rasahq-e/)
- E-own-comments-for-council.md 32d7bf0e15f29cea4061541f051decaeec5ced37d4c260adb86d9dae07e3dea5
- own-comments-edits.json 18f09ee2e641e7c711dc2f9666caf4053a18869631c35bd7d515d83a835faf2b (261: 243 edit, 18 delete)
- pr-bodies-to-edit.json bfce545c7171842323d79ebae9447dda5722a590660041ec79d10fa4d759ccfb (263)
- c1-replacements.md 6a5308eb4a01e04a52f4d96da346a5ec96fabacdbb61f2c276011c9a38aecc18 (19)
- Method: my own perl scan of every new_body and title (not rasa-ops' scanner), every hit read in context; the 21 heavy-drop edits read; 3 of the 18 deletes compared with the live comment text.

## Result
- c1 (19 outside-contributor comments): ADEQUATE. No internal term in any replacement text (the only hits are the file's own header, which is not posted); the review substance reads as complete; "Approval and merge are separate steps."
- Deletes (18): consistent with the Architect's rule. Sampled benchmarks#32 6385570020 (relay of a reviewer message), resources#114 6266456792 and #164 6386447646 (council approval notes): each is nothing but an internal or approval note.
- Own-comment edits and PR descriptions: CHANGES. The "0 residual hits" claim does not hold: the scanner misses the plain word "seat", Sparring, RULING-NNN, org-rasahq, internal record paths, Codex thread ids, ZEO_SEAT and "Architect" when it is run together with other words. Left in text RasaHQ would see:
  Own comments:
  - internal record paths ("Record: reviews/2026-10-2x-rasaNNN-..."): resources#118 6315511087, #119 6315764269, #125 6328804858 (the whole new text is the record line: delete it), #125 6329164373, #126 6329449655, 6329469557, 6329528166, #127 6329555062, 6329576743, 6329598045, 6329646150;
  - council record ids zc-rcweb-8512-src-v1 / zc-rcweb-22f0-src-v1: community#149 6242654353;
  - RULING-007/008/015 and Sparring and seat text: resources#20 5508667349 ("Seat: Master (master-rcr-20260902-c)", seat-separation gap, seat use), 5508784787 (RULING-007, Sparring x3, "Both seats", "second seat"); resources#24 review 5089612101 (RULING-008, "Two seats"); community#17 review 5096801210 (RULING-015);
  - Codex thread ids as provenance: resources#162 6372295712;
  - "Architect freeze inclusion decision pending": resources#128 6335630202;
  - benchmarks#32 6386104998: "council_approval_claimed" and test names builder_council_controls (if that is the repo's real test module, section C should rename it first, or the comment cites a name that will not exist);
  - seat vocabulary in hygiene lines ("0 local paths, internal ids or seat names"): resources#121 6326774030, #123 6326782058, #124 6326782737, #125 6327200117, 6327238893, #126 6329445010, 6329470782, #127 6329548984, #131 6332942817, #153 6342505725; "No /Volumes, /Users": #156 6343633940, #157 6343659379. Say "0 local paths or internal ids" instead;
  - other seat text: resources#131 6332326715 (writing seat, Mantle seat), #136 6335236813 (README seat label), community#152 6266135997 (quotes "another seat's environment"; P3).
  PR descriptions:
  - RULING-NNN as authority: community#9, #12, #14, #38; resources#23, #25, #26, #27, #28, #50;
  - org-rasahq issue links: community#26, #41; resources#55 (x2);
  - Sparring / seat separation / ZEO_SEAT / per-seat keys: resources#16 (many), #27;
  - seat as our working unit: community#12, #123; resources#12 (title is rewritten, but the body still explains seat identities), #90, #106, #107, #121, #122, #144; benchmarks#2 ("draft org PR #48 govern seat ownership", "dedicated seat onboarding gate"), #3;
  - Codex thread id: benchmarks#35;
  - P3, the operator by name as process ("Rod closed the prior Claude session and transferred implementation"): community#69.
  NOT findings (product content): Claude, Anthropic, Codex as model or tool names in the guides and casebooks; airline "seat" in travel examples (community#62, #68, #149; resources#59, #104); "ledger" as a product feature; session_id in code; zc-card CSS classes (resources#136); branch names (cannot change).
- Heavy-drop edits (21): read; apart from the record-path and zc- items above, each remaining text still makes sense on its own.

## Disposition
c1 and the 18 deletes: YES, may be applied (with rasa-ops' changed-since-snapshot guard). Own-comment edits and PR descriptions: CHANGES. Fix every item above, widen the scanner to the classes named (plain seat, Sparring, RULING-\d+, org-rasahq, reviews/ and records/ paths, zc- record ids, thread ids, ZEO_, Architect without word boundaries), rescan, and resend with new hashes. I re-read only the changed entries plus a full rescan.

## Pass 2 (read 2026-10-29T21:26Z to 21:27Z, from the clock)
Scope change first: the operator left RasaHQ/rasa-community-benchmarks as it is (Architect msg-architect-architect_rasahq_bench_leave_212225; direction addendum 03775899). Section C and every benchmarks E item are OUT of this read and must not be applied.
Snapshot (work/rasahq-e2/), taken 21:26Z. The two JSON files had changed again at 21:23:36Z, after rasa-ops' 21:22Z message, so these hashes differ from the ones in the message:
- own-comments-edits.json 4d965c3d05bfc355bed515bedfabff25b5b39d85bd45a52c09982d307195773b (241 edit, 20 delete);
- pr-bodies-to-edit.json 94a8f133b02e8afc86363dae3d1335fe1c482037d5cacc00af596aadc2c8c3df;
- E-own-comments-for-council.md 4fc75c7e790aea6f27a0e8105c53073f3d498bfb931c2a3ecde5996e6f142272;
- pass2-removed-lines.txt 4683cca2f47b5f5b85f57ce622759b9e34c089d3b148e4f43604b1b165c8e78c;
- c1-replacements.md unchanged at 6a5308eb.
My widened scan of every non-benchmarks new text: 228 comments and 236 PR bodies. The scan adds Sparring, RULING-n, org-rasahq, reviews/ and records/ paths, zc- ids, thread ids, ZEO_, ans_/msg- ids and master-rcr.
- Left: resources PR #12 body, "Seat identities map a seat name to a real GitHub account". Their scanner missed a line-start capital S. Reword it, e.g. "Local identity files map a name to a real GitHub account".
- P3: resources #156 6343633940 and #157 6343659379, "No /Volumes, /Users or host names": say "No local paths or host names".
- Content, not findings: airline seats (community #62, #68, #149; resources #104).
New finding, from removing whole hard-wrapped lines. Where a comment is wrapped at about 100 columns, removing one line cuts a sentence in half:
- resources#20 5508667349 now begins a paragraph with "`origin/stream/...` rather than trusting my predecessor's handover.";
- resources#24 review 5089612101 has "genuine second identity and my approval counts under the ruleset.";
- community#17 review 5096801210 has "counts. Base is current with origin/main.";
- community#8 review 5089628908 has "identity, so this approval counts.".
- The same reviews also keep the persona name "Master" in their headings ("Master verification", "Master cross-review"). Master is an internal reviewer seat (master-rcr-...).
Fix: rewrite those paragraphs by hand, not line by line. Remove the "Master" headings and the predecessor and second-identity process sentences. Check every edited text that was hard-wrapped (#8, #17, #20, #24 and the resources#16 and #27 PR bodies) for a broken sentence.
New deletes, both fine: resources#125 6328804858 (a record line only) and community#149 6242654353 (only the zc- line was left).
Pass 2 DISPOSITION: c1 (19) YES. Deletes (20, non-benchmarks only) YES. Edits: CHANGES. Fix resources #12 and the hard-wrap fragments plus "Master" in community #8 and #17 and resources #20 and #24, then send a pass 3 limited to those entries. Everything else in edits is clean for posting at the hashes above, benchmarks excluded.

## Pass 3 (read up to 2026-10-29T21:32:10Z, from the clock)
Snapshot work/rasahq-e3/: own-comments-edits.json 108718c156134eab08ddcfcf458574f3aefbc5d8fd034212c3610d761e4a8922, pr-bodies-to-edit.json 39fd14bf34de81f3de307c49480b4d1704da8c1af3dfc054446d34f9921df2cd (files at 21:29:53Z; benchmarks entries carry excluded=true). Diff against pass 2: 7 comments and 10 bodies changed, nothing else.
- Comments (7 changed): YES. The scan is clean (no "Master" left). The rewritten openings of resources#20 5508667349, #24 5089612101 and community#17 5096801210 and #8 5089628908 read as whole sentences. #156 and #157 now say local paths.
- Bodies: CHANGES on 5. Each still OPENS mid-sentence, because the first hard-wrapped line (the RULING charter line) was removed whole. The live bodies confirm it:
  - community#12 begins "corpus. **Sets no floor ...";
  - resources#20 begins "roadmap proposal. Mantle records ...";
  - resources#23 begins 'matrix calls this "the #1 enterprise objection killer."';
  - resources#25 begins "defining the shape, then ...";
  - resources#27 begins "the wheel installs six of its own ..." and keeps the fragment "~60 outside contributors." Its comparison table has lost its header row: line 8 is "|---|---|---|" with no header above it.
  Detector used: first line starting lower-case, and a table separator with no header row above it. Other hits were false: a horizontal rule in resources#10 and unittest/validate output in code blocks in #46 and the #24 review.
Pass 3 DISPOSITION: comments YES at 108718c1. Bodies YES at 39fd14bf EXCEPT those 5, which need hand-written opening sentences and #27's table header. Then a pass 4 limited to those 5.

## Pass 4 (read up to 2026-10-29T21:40:23Z, from the clock)
Snapshot work/rasahq-e4/: pr-bodies-to-edit.json 5a00c747c8b7644bf3c21ddfbf0c0130b6b526232f17742678a6a00a314b5df9; own-comments-edits.json unchanged 108718c156134eab08ddcfcf458574f3aefbc5d8fd034212c3610d761e4a8922.
- Diff from pass 3: exactly the 5 bodies (community#12; resources #20, #23, #25, #27).
- Detectors over every non-excluded body: no lower-case first line, no headerless table.
- Widened scan: only airline-seat content left.
- The #27 header row is restored ("| Ours | Compared against | Result |"); the openings read whole and carry no charter or brand text.
FINAL DISPOSITION (council read of section E): YES to post, at exactly these bytes:
- own-comments-edits.json 108718c1: 241 edits and 20 deletes, non-benchmarks only;
- pr-bodies-to-edit.json 5a00c747: entries with excluded=false only;
- c1-replacements.md 6a5308eb: the 19.
Benchmarks entries are NOT applied (operator 21:21Z). Apply with the changed-since-snapshot guard. Any byte change voids this.

## Applied: spot check (2026-10-29T22:15:45Z, from the clock)
rasa-ops reports (msg-rasa-ops-rasa-ops-e-applied-20261029):
- the 19 c1 texts edited (5 reviews through GraphQL);
- 209 own comments edited and 18 deleted, with 19 skipped as the c1 overlap;
- 236 descriptions edited and 3 titles rewritten;
- the guard found 0 changed-since-snapshot;
- verify log cdb328b3.
The counts agree with the cleared bytes:
- non-benchmarks edits 228 = 209 + 19;
- deletes 18 = the 20 minus the 2 benchmarks deletes;
- bodies 236.
My read-only sample, live against the approved new_body:
- 8 of 8 own-comment edits byte-equal;
- 6 of 6 PR descriptions byte-equal;
- 3 of 3 sampled deletes return HTTP 404;
- benchmarks#32's body is unchanged (sha256 f622170d... = old_body_sha256, last updated 25 Oct).
Section E is DONE as cleared.
