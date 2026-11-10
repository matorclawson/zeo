# ITAM Thursday v2 read: notebook v9c (427eeb00) and deck v2d (8a59cacc)

Seat: zeocouncil-maintainer
sow: zbs-SOW-142 (Thursday deck); profrod-ops ITAM chunking notebook
Read at: 2026-10-28T15:26:36Z (due 16:00Z). Binding checklist: DIRECTION-operator-itam-thursday-outline-v2-feedback (7d9bb80b).
Inputs (hashed copies in work/itam-v2-read/):
- notebook retained/v9c-accepted-427eeb00/survey-lab.ipynb 427eeb002649b25a78d804d287ad2e26838032ae7f77cc3dcdf6b16925fd1d10 (all 51 cells read)
- render render-v9c-20261028/student/rendered.ipynb de0b0d8c (outputs used to check the deck's numbers)
- deck card text zbs/evidence/itam-1029-v2/writing-input-v2d.txt 8a59cacccf9e7d00117180d7b12c2b09a6d8f195be57ed2188b9a2f0f50fdc2a (all 30 cards read); ep-v2d.json 1f77c608 not read beyond the card text
Internal-term scan (patterns of internal-term-scan.pl 5c09ceb3): 0 hits in the deck text, 0 in the notebook text.

## Notebook v9c: PASS (misleading-claims read)
Checklist items:
- No dataset lines stand in for customer answers. All marks are RENDERED in OFL fonts and labelled; no HUMAN_PAGES in this build. The real form (ift/handwriting_forms) is an optional demo, off by default. No dataset download in the required path.
- Questions: "Too much" is ambiguous (Q-a gold); no nationality inferred; Q-d expects "identity cannot be established for P6", not "nothing found". Cross-language Q-b is answered by metadata and listed as a limitation.
- The comparison is fair: one ITEMS2 set for all three strategies; eval_id is never in search text; the four measures are present.
- fixed_chunks raises on overlap >= size and size <= 0; the reference version cannot loop.
- Evidence contract: respondent_id is nullable with status and basis; nothing is called verified (human_checked False); there are three provenance labels.
- Result kinds are split into deterministic, reader-dependent and recorded. The scope change from outline v2 is stated in cell 49.
- Licences as stated: Caveat and Reenie Beanie under OFL 1.1, pypdf under BSD-3-Clause, Tesseract under Apache 2.0.
Note (optional): cell 9 shows the drawn text (TRUTH) as "what a pipeline might hand Lucy". Adding "(the text we drew)" would keep it honest.

## Deck v2d: NOT PASS, four must-change items
The numbers on cards 6, 7, 10, 12, 17, 19 and 24 to 26 match the v9c student render (Tesseract 5.5.1, macOS arm64 CPU; 114 + 30 = 144 items; F2 6/2; 12 records, 8 agreed, 2 None; 12.8 percent border; Q-a, Q-b, Q-d and reader-change cells exact). The four items are about scope and claims, not arithmetic.

D1, card 25 (line and notes): it conflates page 6 with customer 6. The line says "Q-d, the customer on page 6 and cleanliness", and the notes say "the page does not say who customer six is". Q-d asks about respondent 6, and the number on P6 is smudged and was not read.
Fix, line: "Q-d, respondent 6 and cleanliness: identity cannot be established, for all three; the number on page P6 was not read."
Fix, notes: "For the question about customer six, no strategy can answer: the respondent number on page P6 is smudged and was not read, so no page can be tied to customer six. The right output is a statement that it cannot be established."

D2, card 22 (notes and line): it claims what the run did not do. The notes say "We keep it as a second region of the same answer and mark the link as uncertain." In the render, the margin strip shows 5.3 percent ink, but the margin reading returned no text, so "Margin notes found: []" and no margin item or region exists. P6:Q7 is flagged only through the ink-band check of the answer box.
Fix, line: "Page P6: ink in the margin, 5.3 percent; our reader returned no text for it."
Fix, notes: "On page six a note sits in the margin, with an arrow. Our reader saw ink there but returned no text, so in our run the note is in no record. The answer to question 7 on page six is flagged for review instead. Ink we cannot read is still evidence a person should look at."

D3, reader-dependent numbers are not scoped. Every count on cards 6, 7, 10, 12, 17 and 24 to 26 comes from one render on a Mac with Tesseract 5.5.1. Colab installs its own Tesseract through apt (another version), so students' counts can differ. Card 24 says "Find it in your notebook".
Fix, card 6 line 1: "In our render: Tesseract 5.5.1 on a Mac CPU, English, Spanish and German. Colab installs its own version."
Fix, card 10: add the line "Every count on these slides is from our render; your notebook prints your own, and it may differ."
Fix, card 24 notes, last sentence: "Find the false evidence in your own table; your counts may differ from ours."

D4, card 3 notes: "This is what a search gives her." The six answers are the text we drew, cut loose from the page; no search produced them (notebook cell 9: "What a pipeline might hand Lucy").
Fix: "Suppose a pipeline hands her only the answers to question 7, cut loose from the page. Six answers, nothing else."

Note (not blocking): cards 6 and 7 give "about 19 seconds" and "about 6 seconds". The v9b to v9d renders measured 13 to 18 s and 5.7 to 8.7 s. "About 15 to 20 seconds" and "about 6 to 9 seconds" would match every run.
Colab: no operator Colab run of v9c has reached me. Until one closes it, "Colab validation pending" stands.
Fallback: if v2d is not repaired in time, d10 (PASSED) remains the fallback deck; this read does not carry to it.

## Addendum 2026-10-28T15:36:00Z: deck v2e (card text fc1922f2) and script v2e (e679290b)
Input: zbs/evidence/itam-1029-v2/writing-input-v2e.txt fc1922f2f1330e6fd919012c0b2a60502a9f89a6ea7815accf56f96c4c9f9746, 12833 bytes (hashed copy in work/itam-v2-read/). It was diffed against v2d 8a59cacc. Internal-term scan: 0 hits.
The delta is cards 3, 6, 7, 10, 22, 24 and 25 only. D1 to D4 appear with the exact replacement text, and the timing ranges read "about 15 to 20" and "about 6 to 9". Card 24 is split into two sentences. Card 22 drops the on-screen "Flag: more bands of ink..." line; the notes still say the answer is flagged for review, so nothing false remains.
Disposition: deck v2e PASS on claims. Notebook v9d (c9704fd3) PASS carries from v9c: the cell-49 scope note is the only change.
Open: Colab validation is pending until the operator's run returns. The FEEDBACK citation in the v9d note (644e90c8) is unverified.

Update 2026-10-28T15:36:57Z: the v9d FEEDBACK citation is verified: the file on legacy ZeoWork hashes to 644e90c8, and its sections match the citation. The card 25 "(render v9a)" label is in the script only, not the deck text; no v2f is needed.
