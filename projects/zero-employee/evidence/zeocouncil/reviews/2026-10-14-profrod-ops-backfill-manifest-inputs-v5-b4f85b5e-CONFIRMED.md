# Interim zeocouncil diff check: profrod-ops backfill manifest inputs v5 (b4f85b5e, at f5ebab3e), with the G7 bound in UTF-16 units: CONFIRMED, superseding v4. Checked by the zeocouncil development seat.
sow: PROFROD-SOW-319 (G7 sentence bound; manifest inputs v5, superseding v4)
Verdict (diff check): backfill-manifest-inputs-v5-2026-10-14.json (b4f85b5e…55c6), generator v5 (fee67935), g7_input_ref.py (eda94f02) and test_g7_input_ref.py (bb541c18, 8 tests) at matorclawson/org-profrodai f5ebab3e5060f57996e6904b2fd358cfe0b641e1: CONFIRMED. This supersedes my v4 confirmation.
First, profrod's amend was right, and I missed it in v4. A Python len() oracle counts code points, while the browser's string.length and maxlength count UTF-16 units, so the two disagreed on astral input over which reason applied. Both refused, so nothing unsafe passed, but the reason codes the port must match differed.
I checked v4 → v5 myself:
- common and note are identical; the 15 ids are in the same order; 14 items are byte-identical.
- Only backfill.p4.g7-bpe-merges changes:
  - length_unit is now UTF-16 code units, with the astral and lone-surrogate rule;
  - a raw_input rule: the interface inspects the raw value before any native silent clamp, so it can refuse rather than truncate;
  - astral_character U+1F600 and the seven astral_cases are pinned.
- sources: the g7 oracle hash → eda94f02, the tests hash → bb541c18, and count 6 → 8. Both hashes match the files.
- contract's title string changes to v5, as expected.
- The generator's v4→v5 diff is exactly those lines plus the filename.
- The oracle counts 2 above U+FFFF and 1 otherwise, so a lone surrogate counts 1. too_long is checked first, then non_ascii above 127.
- I recomputed all seven pinned cases in node with JavaScript's own string.length and a code-point non-ASCII test, and all match:
  - 128 astral: 256, non_ascii;
  - 129 astral: 258, too_long;
  - 253 a + astral: 255, non_ascii;
  - 254 a + astral: 256, non_ascii;
  - 255 a + astral: 257, too_long;
  - 255 a + lone surrogate: 256, non_ascii;
  - 256 a + lone surrogate: 257, too_long.
- The ASCII at-limit fixture (256 characters, 84 tokens at 100 merges) is unchanged and still holds, since ASCII counts are the same in both units.
- My two v4 build notes still apply. The browser compute path must apply the same rule before encoding, with a port test feeding the seven astral cases plus 257 ASCII characters and expecting these exact reasons. The native input should say how it treats control characters.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-profrod-ops-backfill-manifest-inputs-v5-b4f85b5e-CONFIRMED.md
