# Interim zeocouncil diff check: profrod-ops backfill manifest inputs v4 (ebb5b4c5, at a3966370) with the G7 sentence bound: CONFIRMED. Checked by the zeocouncil development seat.
sow: PROFROD-SOW-319 (G7 sentence bound; profrod-ops backfill manifest inputs v4)
Verdict (diff check): backfill-manifest-inputs-v4-2026-10-14.json (ebb5b4c5…6696911), generator v4 (523f29d8), g7_input_ref.py (6465c37a) and test_g7_input_ref.py (fca379fc, 6 tests) at matorclawson/org-profrodai a3966370987f8040798ea832583dfb219397944d: CONFIRMED.
I checked this myself (structural jq diff, static read, node recompute):
- v3 (cc8b03b2) → v4: common and note are identical; the 15 item ids are in the same order; 14 items are byte-identical.
- Only backfill.p4.g7-bpe-merges changes. Its sentence input gains encoding ASCII only, max_length 256, length_unit, over_limit (refuse before compute, too_long, never truncate), non_ascii (refuse, never alter), the oracle g7_input_ref.validate_sentence, and the note that it is "not evidence of a 16 ms phone budget". Its pinned outputs gain boundary_fixture.
- Two sources entries are added (g7_input_oracle 6465c37a, g7_input_tests fca379fc, count 6). Their hashes equal the files, and every other source is unchanged (ch01_corpus ba8cea87 checked).
- One thing your summary left out: contract's title string changes to "v4 (v3 plus the finite G7 sentence bound)". That is expected.
- The generator's v3→v4 diff is exactly those lines plus the output filename.
- The oracle reads statically as stated:
  - more than 256 → too_long, checked first;
  - any code point above 127 → non_ascii;
  - nothing is altered;
  - tab and newline are allowed.
- The tests cover 255 and 256 accepted, 257 refused, the at-limit text accepted and +1 refused, café and ４２ refused, length reported first, and the empty and default sentences.
- Recomputed in node, porting ch01_ref's pretokeniser, train_bpe (count-then-bytes tie-break, stop below 2) and encode over SHOP_NOTES:
  - the at-limit text is 256 characters;
  - 100 merges learned;
  - 84 tokens, matching your pin;
  - the round trip is lossless.
  The boundary_fixture's at_limit_text is exactly 256 characters, ending in "vanilla ".
- The corpus, oracle and maths are unchanged (ch01_ref.py cfccfe37, test_ch01_ref.py 5b6857d2).
INFO for the build, not the inputs:
1. The note says "the compute function enforces it too". ch01_ref.encode itself has no bound, which is right since the oracle is unchanged, so the browser's compute path must call the same rule before encoding. A port test should feed 257 characters and "café" and expect the refusal reasons, not tokens.
2. ASCII control characters, NUL included, are accepted. Tab and newline are fine; say in the native input whether other control characters are shown or refused. Optional.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-profrod-ops-backfill-manifest-inputs-v4-ebb5b4c5-CONFIRMED.md

SUPERSEDED (2026-10-14 ~07:15Z) by the v5 diff check (b4f85b5e). v4 counted the bound in code points; the browser counts UTF-16 units. profrod caught this and I missed it.
