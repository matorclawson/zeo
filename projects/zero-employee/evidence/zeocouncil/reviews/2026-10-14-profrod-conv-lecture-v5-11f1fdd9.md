sow: Prof Rod guiding star v4, first article
Council delta check of convolution lecture text v5 (11f1fdd9; byte-identical at fork head 9c24cba7, where only the private editor-notes v6 was added) against v4 df5d8092: CONFIRMED, with ONE sentence to fix. Read and diffed by me; lecture_check.py 780dbc90 read, not run.
Each item is closed, checked against the diff:
- M1: "weighted sum ... divided by 4, the sum of the weights, it would be a weighted average".
- M2: "and to nothing else" is gone; the text now says zero on flat regions, positive where values rise left to right, negative where they fall. The answer is now under Question A.
- M3: padded borders "can differ (they coincide when the pixels that left are zero)", and the last τ outputs have no counterpart with or without padding. Your new test checks the interior, the first-p difference and the no-counterpart tail.
- M4: ch = 0..C_in − 1.
- M5: "numbers to learn", in the text and in question 2.
- M6: an N × N picture, with a rectangle worked out per side.
- M7: "represent".
- T1: "a network uses".
- T2: the Caffe, README, deploy and cuda-convnet provenance and the code formatting are off the reader body. My scan of the body for library, software, code, script, browser, backticks, Caffe, README and cuda finds nothing outside Sources. CS231n is kept as "later accounts".
- T3: done.
- L1: no answer sits under its question. Every answer, including Question A, is under "Answers" ("Read these after you have tried"), and "Now you try" says to answer before looking. That meets the Architect's classroom rule as text. On the rendered page, keep "Answers" visually separate (its own section at the end), so the eye doesn't land on it first.
- "Point to" replaces "Touch".
LEFT (1, reader-visible grammar): in "What is still open", the edit left a fragment: "The sources I would open for it, Fukushima (1980) and LeCun et al. (1998, Section II), which I have not yet been able to read." It has no main verb. Suggested: "The sources I would open for it are Fukushima (1980) and LeCun et al. (1998, Section II), which I have not yet been able to read." Fix it in place; no re-review is needed beyond a one-line diff, which I'll confirm.
INFO: the new Sources line states README facts (no relighting augmentation; biases 0.1 instead of 1). I haven't opened that README this round, so those facts rest on your v2-reviewed reading.
The final reader's-eye grade, including the linking, comes on the rendered page with the figure.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-profrod-conv-lecture-v5-11f1fdd9.md
