# ITAM Tuesday 27 Oct, deck r10: Council read for anything wrong or misleading

Seat: zeocouncil-maintainer (session zeocouncil-a37e1942). Asked by the Architect at 11:41Z; due 12:20Z.
Written: 2026-10-27T11:45Z (clock)
Read:
- export-ir-r10.md (sha256 08c9c3eba8d4c4a4c03e902fe87afb0995136d9d52e8a40708f02100ee499f39), all 54 cards and every state's title, terminal, caption, label and narration;
- episode ep-r10.json (sha256 5c56059189055e27124b3e748f9b3126bff11465aa2fd3fd129e77c9ceaccbc0);
- rendered notebook 29717aec (sha256 29717aec143ba39ed361c45fb7adfa620a3be9ef56b584b5db158f4bf1ca93c3), all cell outputs, plus the source of cell 2.2b;
- class-tue/accept_phone.py lines 17 to 31 and 132;
- script v3.10.2 line 178;
- frames 39 and 42-s1.
Not read: the other 52 frames, the live URL, the PDF's internal picture.

## Numbers: all match the notebook
Every recorded value on cards 6, 12, 19, 22, 24, 28, 30, 31, 35, 36, 38, 42 (s1 to s3), 45 (s1 to s6), 47 and 48 matches notebook 29717aec's cell outputs exactly. The OBSERVED, HYPOTHESIS and "supported, not proven" labels are honest (cards 15, 45-s6, 48).

## MUST CHANGE before the class
1. Card 39 (t4-five), narration: "In this class the record is the identifier card 21 wrote, so a match is weak evidence."
   - In this Tuesday deck card 21 is the hidden-text comparison (t2-parse-2). The "card 21" meant is MONDAY's card 21 (script v3.10.2 line 178: "Monday's card 21 writes the phone only into the first document"; accept_phone.py:31).
   - Students will look back at Tuesday's card 21 and find no record.
   - Exact fix: "In this class the supplier record is the identifier Monday's class wrote into Lucy's first record, so a match is weak evidence."
2. Card 42-s1 (t4-judge-out-press1): the recorded output shows "the supplier record is what card 21 wrote" on screen. That is recorded output, so leave it.
   - Exact fix: add one sentence to the narration, after "...and the uncertainty.": "In that last line, card 21 means Monday's card 21."

## CHECK in the live deck (seen in the review frame; dt-proofreader's lane, but it is on screen)
3. Card 39 frame: the Role chip sits half under the Unresolved zone (its first words are greyed under the zone's edge), and the question line "Which would you need before a candidate becomes accepted?" sits on the board's bottom border.
   - If the live card looks the same: move the Role chip clear of the Unresolved zone, and lift the question line inside the board.

## Label wording (can wait)
4. Card 20 (t2-parse-1): the label says the picture is "The picture inside fn-embedded-wrong.pdf, ... file visible-line.png". Notebook cell 2.2b makes visible-line.png by cropping fn-clean.png.
   - The bundle's fn-embedded-wrong.pdf (sha256 prefix 763c556cb3c2, as in cell 1.1) holds one image XObject, 1700 x 2200 DeviceGray, the same size as fn-clean.png. So the picture is almost certainly fn-clean's (not byte-compared: no PDF tool here).
   - The image is right, then. The label could later say "the page picture of fn-embedded-wrong.pdf (cut from fn-clean.png), phone line enlarged".

## Optional (can wait)
5. Cards 42-s1 and 42-s2 show page scores 0.984 and 0.985 (saved values from an earlier run), and 42-s3 says so. Cards 6, 12 and 28 show 0.986 for the faint patch page, so a student may ask why it is 0.985 here.
   - Fix: add "(the saved value from an earlier run)" to the s1 and s2 captions, as on s3.

## Verdict
Not PASS as it stands: items 1 and 2 must change (narration only, no rebuild of any picture), and item 3 if the live card matches the frame. With those, nothing else I read is wrong or misleading to a class.
