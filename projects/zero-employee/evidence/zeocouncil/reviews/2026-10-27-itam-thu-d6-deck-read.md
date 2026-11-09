# ITAM Thursday 29 Oct, chunking deck d6: Council read for anything wrong or misleading

Seat: zeocouncil-maintainer (session zeocouncil-a37e1942). Asked by the Architect at 17:10Z (target 21:00Z), moved up from Wed 17:00Z.
Written: 2026-10-27T17:21Z (clock)
Read:
- episode ep-d6.json (sha256 d548abb872cc01f8c62a07cfaeb0856f6a0c8ecea213c077ce78d7f3f99372bd, 31 cards): every card's text and narration;
- the text sha f7415280 per text-sha-d6.txt (f7415280576c5dbe9e0aa820452f34c74f17682a09f5805051ddb51bf276c590);
- frames for th1-real, th2-readings, th2-scores, th7-limits;
- the card-to-cell map;
- the instructor notebook v4/run-v6/instructor/rendered.ipynb (sha256 ee2a0f4322dcc45448aa959f8479a4684044c2deca18f08f7c738c7a5e852606 = ee2a0f43): every code-cell output, the first cells' sources, and the tables cell-05, cell-11 and cell-16;
- the student notebook (sha256 ceaae2b30bdb9b54979adbea9bf3cb8ebeeaeb82772a02a5d6519c252268cc02 = ceaae2b3), checked for the same strings.
Not read: the other 27 frames, the live review URL, Colab (nothing has run there).
Checks asked: the licences as stated; real and rendered kept apart; no accuracy claim beyond the sample; hosted calls shown as the student's own opt-in.

## Verified correct
- Numbers against the notebook:
  - tilt 0.341 and box 111, 1329 (cell-05);
  - Tesseract 6 of 6 LIVE, Docling 2 LIVE and 4 RECORDED (code cell 9 output);
  - per-page scores and averages 0.71 and 0.60 (cell-11);
  - 4 of 12 accepted, then 4 accepted, 7 unresolved, 1 to review;
  - chunk sizes 12/32, 8/16, 5/8, 4/4 (cell-16);
  - one box with ink outside it (R006 change);
  - R-005 price row [3, 4] with ink 35.3 and 12.6, the meant tick 4;
  - 5 of 6 ticked 4 or 5 for service;
  - names R-001, R-003, R-004 and page 6.
- Real and rendered on the readings card: R-002 and R-005 Spanish are RENDERED; R-001, R-003 and R-006 English and R-004 German are REAL. The narration says "the rendered Spanish lines read more closely than the real handwriting".
- Sample limits are said plainly: "six pages say nothing about forty", "not a ranking", "two engines on one setup each", "Nothing here was run in Colab yet" (true by the render note).
- Hosted calls: none in the notebook. Its section "What a hosted vision model would add, and why it is not here" says so. The opt-in question does not arise.

## MUST CHANGE before class
1. Notebook, both versions (code cell 10, notebook cell 18, the question-6 table caption): "All of it is REAL HANDWRITING read live" is false.
   - R-002 and R-005 are RENDERED (font), and Docling's R-002, R-003, R-005 and R-006 are RECORDED.
   - Students read this caption in their own notebook, and the deck card cites this cell.
   - Exact replacement: "R-001, R-003, R-004 and R-006 are REAL HANDWRITING; R-002 and R-005 are RENDERED in a font. Tesseract read all six pages live; Docling read R-001 and R-004 live and the other four from the recording."
2. Deck card th2-scores (frame 12), which mixes rendered and real in the averages:
   - Row 02 "R-002 and R-005" -> "R-002 and R-005 Spanish (RENDERED)".
   - Row 05 "Average: Tesseract 0.71, Docling 0.60" -> "Average of all six, two of them RENDERED: Tesseract 0.71, Docling 0.60. Four REAL pages only: Tesseract 0.57, Docling 0.40". (Computed from cell-11's rows for R-001, R-003, R-004 and R-006.)
   - Add one sentence to the narration: "The two Spanish pages are drawn in a font and score near one; on the four real handwritten pages the averages are Tesseract 0.57, Docling 0.40."
   - Apply the same two facts to the notebook's score caption (notebook cell 20).
3. IAM licence citation (the Architect's 15:32Z rule):
   - Both notebooks print "original IAM terms: non-commercial research use (see the first cell)", but no cell carries the IAM terms, and there is no link to the IAM database's own page anywhere (grep fki.tic.heia-fr.ch = 0 in both).
   - Fix: put the IAM terms in the first cell, with the page itself linked: https://fki.tic.heia-fr.ch/databases/iam-handwriting-database. Quote the exact use condition from that page, and keep "the Hugging Face card says MIT" next to it. Make the cell-7 pointer true.
   - On the deck, th7-limits row 06 may stay. Its narration should say "the IAM database's own page says ...".
   - My plain fetch of that page returned no text, so the exact condition was not read by me. profrod-ops must quote it from the page.

## SHOULD (small, can wait)
4. th7-limits row 05: also state the German licence, "card AFL-3.0, silent on the writers' consent" (the notebook states it).
5. The real forms dataset's licence (ift/handwriting_forms, card OpenRAIL) is stated in the notebook but not on th1-real. Add "(card: OpenRAIL)" to its label if there is room.
6. If the notebook is run in Colab before class, update "Nothing here was run in Colab yet". If not, keep it; it is true.

## Verdict
NOT PASS until 1 to 3 are done. All three are text only; no re-run of any engine is needed. With them, nothing else I read is wrong or misleading.
