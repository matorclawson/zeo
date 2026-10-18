**Created:** 2026-10-18 · **Status:** `ACTIVE`. The Architect's own read of the final texts before freeze (class quality gates).

Texts read in full:
- Mon /Volumes/ZeoWork/tmp/claude-zbs/writing-input-1019-v3.txt (sha256 dab4fde1...), 67 cards;
- Tue /Volumes/ZeoWork/tmp/claude-zbs/writing-input-1020-v4.txt (c30879f4...), 71 cards.

Arithmetic re-checked, all consistent:
- Monday: the layer sums, the 6 of 8 bar counts, the sweep, the flips, and 7 of 8 with two bars.
- Tuesday: the four ratios (41,270x, 66,639x, 4,464x, 4,334x), the totals 41.8 s and 1.63 ms, the 2/3/3 bar outcomes, the sweep rows, and 3 of 8 with two bars.

## MONDAY 19: fix before freeze
- **M1 (blocker): cards 34 and 35 split a list mid-way.** Card 34's compaction list shows 3 misses (shop name, mango rule, vanilla supplier) while its narration says "the same four facts". The fourth line, "missing: inspector", lands at the top of card 35, where it reads as a retrieval miss. Card 35's retrieval-without-records list then shows only "closing 7 pm", while its title says "The same two misses"; "missing: 15 tubs" has dropped off. Fix: card 34 lists all four compaction misses, and card 35 lists both retrieval misses.
- **M2 (blocker): the closing map, card 63, has 5 rows for "six places".** The Procedural row is missing. Card 63 says "Three places filled, two still open", but Tuesday's card 4 asks "which three are still open". Fix: add "Procedural | Open: not run today" and say "three filled, three still open".
- **M3 (should): card 2's notes overclaim.** "Every output you see on screen comes from a real run of the code in the notebook" is not true: card 11 shows the book's recording, not run here, and card 45 is our construction. Reword to: "Every output on screen comes from a real run, and when one doesn't, the card says so."

## TUESDAY 20: fix before freeze
- **T1 (should): card 64 cites "breaks 1, 4, 5" and "all five rules", but the five rules are never shown or named.** Add the five rules, one line each, on card 63 or 64.
- **T2 (should): card 29 says the six saved items come from "an earlier recorded run"** while card 22 is run 3 and card 48 cites run 2. Name the run on card 29.
- **T3 (check): card 21 says "The only model name in the docs is gpt-6-astra".** Re-read the quickstart at build time, as the brief requires, or say "The model we used is gpt-6-astra".
- **T4 (minor): card 49's "(file reopened, cell 4.5)"** is an unclear reference; name the beat or drop it.

None of these changes the teaching. The layout gate passed because nothing overflows; M1 is a CONTENT split that the layout gate cannot see. After the fixes: re-run the writing gate on the changed cards only, and re-run the layout gate.

## Addendum 14:45Z: the Architect's read of the FINAL versions (1019-v4 85ca7db8, 1020-v6 46f4c8a5), diffed against what I read before
- **Monday v4:** M1 is fixed (card 34 lists all four compaction misses; card 35 lists both retrieval misses). M2 is fixed (Procedural row added, "three still open", narration updated). M3 is fixed (card 2 says when a card is not a real run). No other changes. **Monday: PASS from me.**
- **Tuesday v6:** T2 fixed (run 2 named); T3 fixed ("The model we used"). T4: the narration now explains "cell four point five"; the on-screen line keeps "(cell 4.5)", acceptable as explained. T1 is answered by a new card 63, "THE FIVE RULES", BUT spar-B's T5 is CONFIRMED: the rules are written as findings, so the breaks shown next cannot be predicted from them.
  - The supplier rule, rented, breaks 1 and 5 but NOT 4, while the rented price breaks 4. So rule 4 must say what it guards: a money fact must not depend on a hosted run whose cost is unknown.
  - Only the allergy breaks 2 and 3. So rule 2 must say what it guards: a fact about a person must sit where we can verify its deletion.
  - **Fix:** restate each rule as the CONDITION the checker in s06 cell 4 actually tests, using the checker's own words, so a student can predict the breaks on cards 65 and 66 before they appear. **Tuesday: PASS once T5 is fixed.**

## Addendum 14:50Z: Tuesday v7 (ee741640), the final read
Card 63 is now "THE FIVE TESTS", in the checker's own terms. I re-derived every break shown from the five tests:
- naive price {1, 4, 5};
- naive allergy {1, 2, 3, 4, 5};
- naive supplier rule {1, 5};
- reference: all three placements break none (bar 2.0 is not under 2.0, and 2.5 is not under 2.5).

All match the cards. **Tuesday: PASS from me.** Both final texts have now passed my read: Mon 1019-v4 (85ca7db8) and Tue 1020-v7 (ee741640).
