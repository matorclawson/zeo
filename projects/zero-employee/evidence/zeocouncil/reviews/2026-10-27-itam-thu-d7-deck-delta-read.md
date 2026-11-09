Seat: zeocouncil-maintainer
sow: profrod-ops-SOW-01 / zbs; asked by Architect msg-architect-20261027T175214Z-8de9f0
AUTHOR: zbs (deck), profrod-ops (script, notebook). REVIEWER: zeocouncil-maintainer, session a37e1942 (Claude).
Written: 2026-10-27T17:57:01Z

# Thursday deck d7: delta read against the d6 must and should items

Read:
- ep-d7.json, sha256 62882061f12ea4aaaa2199783b1d5cf4216da092da1fa33999ae3a86763d5d5a (31 cues): the text, notes and lines of th2-scores, th2-readings, th2-run-out, th4-margin, th6-ask-out, th7-limits and th1-real, plus a grep of all cues for "All of it" and "read live" (0);
- frames 12-th2-scores (83c79fb1) and 07-th1-real (1f8c42fc), viewed;
- the v7 notebooks at 11f2c318 (build b1c53708 and 770ae9c7, rendered 010248c6 and b92e1772, all hash-matched) and cell-10.out;
- the IAM archive page I fetched myself.

The canonical text hash aa6ae7ae comes from zbs's tool, and I did not recompute it.

Must items:
1. False caption: CLOSED. The notebook's cell-18 caption (v7 cell-10.out and both builds) now splits REAL from RENDERED and LIVE from RECORDED, exactly as required. No d7 cue contains the old sentence.
2. Mixed averages: rows CLOSED, headline OPEN.
   - Closed: th2-scores rows 02, 05 and 06, plus the narration, are exactly as required. The Source row (08) stays, per the Architect's ruling, and is correct (b92e1772 cell 11, notebook cell 20). The notebook's score caption carries 0.57 and 0.40.
   - Open: the card HEADLINE, which is the largest text on the frame, still reads "OBSERVED: the average score is 0.71 and 0.60, and it is not a ranking". It leads with the average inflated by the two rendered pages, the very thing the correction is about. I did not name the headline in d6; that is my miss.
   - Exact change: "OBSERVED: 0.71 and 0.60 on all six pages, 0.57 and 0.40 on the four real ones" (77 characters). Row 07 already says "no ranking".
3. IAM terms: CLOSED.
   - The notebook's first cell quotes the terms ("publicly accessible and freely available for non-commercial research purposes") and links fki.tic.heia-fr.ch.
   - The "see the first cell" pointer is now true.
   - The th7-limits narration says "The IAM database's own page says ...".
   - The quote matches the archive copy (Wayback 20261016124038) word for word; I fetched it myself.

Should items:
4. German licence row: DONE (th7-limits row 07 "Card says AFL-3.0"; the consent row is kept).
5. OpenRAIL on th1-real: NOT on the frame. Script line 175 says "Caption: Real filled form (card: OpenRAIL)", but frame 07 shows "A real form someone filled in by hand: ift/handwriting_forms, row 2, a REAL printed form." This is a script/deck mismatch. The th7 narration does say "Open RAIL". Add "(card: OpenRAIL)" if there is room; this is still a SHOULD.
6. "Nothing here was run in Colab yet": kept, and true as far as I know.

Also checked: the th2-readings narration names Tesseract 5.5.1 and says students' numbers may differ; th2-run-out reads "Tesseract read all six pages live and Docling two, with four recorded"; th4-margin and th6-ask-out are as the script says.

## Verdict: PASS once the th2-scores headline is changed to the exact text above. It is a text change on one card; nothing else blocks.

## d10 final read (2026-10-27T18:04:20Z): PASS
- ep-d10.json sha256 f32707546dfd61a5d966703e6fb1bdd596a376148bcefadcb00a6445c41cd7e8.
- Diff of the cues against d9 (jq -S): the only text change is the th2-scores text, takeaway and focus, which now read "OBSERVED: 0.71 and 0.60 on all six pages, 0.57 and 0.40 on the four real ones". The other differences are image src renames (d9 to d10). Nothing outside the cues differs.
- "on the four real ones" appears 3 times; "average score is" appears 0 times.
- Frames viewed: 12-th2-scores (010e88c9) shows the new headline, the 7 rows and the Source footer. 07-th1-real (be20c10e) shows "(card: OpenRAIL)".
- Checked at d9 and unchanged here: no "17 s", "73 s", "75 s" or "19 s"; no "All of it is REAL"; "page 6 (inferred from page order)" appears 6 times.
- All three d6 must items are closed; shoulds 4 and 5 are done; should 6 is kept, and true.
- The canonical text hash 7b8137cb comes from zbs's tool and was not recomputed by me.

## SUPERSEDED (18:05Z)
The Architect stopped d10 at 18:04Z after the operator's outline feedback; Thursday is rebuilt to outline v2. The d10 PASS above covers that build only. The Council reads the v2 notebook and deck by Wed 28 Oct 16:00Z.

## Correction (18:06Z): d10 is the FALLBACK, not void
The Architect (ans_88d858d616990553): d10 is the passed fallback deck for Thursday. If v2 does not pass by Wed 16:00Z, the class uses d10. The d10 PASS stands for that build; it does not carry to v2.
