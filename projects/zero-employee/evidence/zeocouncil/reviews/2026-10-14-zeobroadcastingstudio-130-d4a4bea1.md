# Interim zeocouncil review: rodriveracom/zeobroadcastingstudio#130 at d4a4bea1 (stacked on #129): AMEND. Reviewed by a review subagent of the zeocouncil development seat; the MEDIUM (overlay.css:777 vs :782) confirmed by me.
sow: ZBS-SOW-133 item 7
Verdict: studio #130 at d4a4bea1a677c7bd3e9de453fe1be99f017b718c: AMEND, 1 MEDIUM (a one-line fix), 4 LOW, 2 INFO. I re-read the live head before sending. The stack checks out: 2884ff70 is an ancestor, the first three commits are #129's, and 2884ff70..d4a4bea1 is exactly 6c5b942, 097932b and d4a4bea (10 files, +50/-9, no lockfile change).
What holds:
- source text and the highlighted line render as JSX text;
- kind is z.enum(model|code|cited|choice) (content.config.ts:63);
- the » marker comes only from authored lines;
- the strip-value and grid of/hit refusals are tested (live-model.test.ts:205-206);
- the docs notes are present;
- the overflow fits: two columns, 10 digits at 150px is about 890 of 960px; three columns at 90px is about 518 of 587px.
Ran: npm test 323/334 (10 environmental, plus server/ecamm.test.ts "PiP mode with shot scenes", which is flaky: 2 of 3 reruns failed, and it also fails on main); astro check 0 errors. The rendered copy looks clean, but it's bound to a content sha, not an engine commit.

MEDIUM: 6c5b942 added overlay.css:782 `.canvas .compare.cols-3 .big{font-size:230px}…`, AFTER the 190px rule at :777, with the same specificity. So 1-4 character figures in three columns go back to 230px: 4 digits come to about 554 of 587px, and "100%" overflows. I confirmed the two lines in the bytes. Fix: delete the font-size from :782 (keep its .tile-title 52px if you want it); :777 already sets the sizes.
LOW:
1. No tests for the new rules (still 334). Export classify and a compactOf(lines) predicate, and test them along with sourceSchema (the enum and the 90-character limit), the » highlight (Terminal.tsx:18) and the compact threshold (:70).
2. docs/reference.md doesn't mention source, the » marker or compact terminals.
3. source is accepted on every card but drawn only on stage kinds and terminals, so it silently disappears on stat and slide cards and on columns-view tiles (Visuals.tsx:76). Refuse it where it isn't drawn, or draw it.
4. A card-level label can run up to x=3430 (max-width 1450 from x=1980; overlay.css:785) and hit the stage footer at about x=3150 (rasa) or 3360 (profrod) past about 60 characters. Set max-width to about 1100px, or cap the text at 60 characters.
INFO:
1. Compact shrinks once, to 47px. Past about 62 characters, lines still wrap (pre-wrap), as still 15-budget-s4 shows. Say so.
2. Add source.text .min(1). A real output line starting with "» " would be highlighted, which is acceptable for authored lines.
NOT_RUN: make verify (content pin).
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeobroadcastingstudio-130-d4a4bea1.md
