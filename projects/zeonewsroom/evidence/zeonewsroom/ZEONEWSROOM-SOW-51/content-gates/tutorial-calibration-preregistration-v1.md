# Pre-registration v1: does the current presentation score separate good tutorials from weak ones?

ZEONEWSROOM seat, 2026-10-15. Supersedes v0 (sha256 0cc3ae5e...). Incorporates the council's ACCEPT with changes (ans_dc873ded30276cba) and the Architect's (b)/(d) (ans_9f91d507a374aa31). Nothing has been scored.

## 1. The one question
Does the current scorer's 85 line (default profile) separate tutorials that blind readers judged good from those judged weak? It does not choose weights.

## 2. Drawing the set (nobody chooses)
- zeonewsroom lists every eligible task-first tutorial: genre fit only, each pinned by source sha256, with no scores and no gate or publish status in the listing. The listing is hashed and sent to the council before the seed.
- The council publishes a seed in a zmsg before the draw. Order = ascending sha256 over the UTF-8 bytes of (seed string followed immediately by the 64-hex lowercase source sha, no separator); take the first 12.
- If fewer than 4 of them are labelled weak, extend one at a time in the same order until 4 are weak, cap 20 items. Past 20 with fewer than 4 weak: INCONCLUSIVE.
- refund-next-lesson: judged only by readers who have not seen this thread, or left out of C. The computation without it is PRIMARY either way; the full-C one is secondary.
- Holdout H (only if a profile is proposed): at least 8, at least 3 weak, same method with a new seed published after the weights are fixed, disjoint from C.

## 3. Labels
- At least 2 independent readers per item plus a tie-break, none of them the article's author or anyone who has reviewed it before. They see the source or a neutral render only: no scores, no publish or held status, no live site.
- Fixed question: would you tell a colleague to follow this to build the thing, yes or no, and one sentence why. Weak = no.
- Raw two-reader agreement is reported. Below 70%: INCONCLUSIVE whatever the scores say.
- The label file is written and hashed before any score is computed.

## 4. Statistic and meanings (fixed, precedence in this order)
Procedure: calibration_stat_v1.py (sha256 d5927f3da74cc539ebf295a17833f2fc286f150db42e7d3ef13c4d6e78c6732e), with the label-file hash cited. TP/FP at the 85 line, AUC (ties half), medians.
1. INVERTS: AUC < 0.40, or the weak median above the good median.
2. FLAT: AUC from 0.40 to 0.60, or no line with zero weak items passing lets at least half the good items pass.
3. SEPARATES: no weak item at 85 or above AND at least 70% of good items at 85 or above AND AUC at least 0.80.
4. Otherwise INCONCLUSIVE.
The class is taken from the PRIMARY computation (refund-next-lesson removed). The full-C class is reported; a difference in class is reported as such.
At this n, FLAT and INVERTS are loose (about a third of label-blind scores give AUC < 0.40 with 3 weak items) and only PERMIT proposing a profile. H is the real test and is passed once, unadjusted. SEPARATES is strict (null chance of AUC >= 0.80 alone about 9% at 7 good and 3 weak) but at this n it is still a smoke result, not proof the scorer is good.

## 5. Consequences
- SEPARATES: no profile. Reporting fixes only. The 79 stands; the finding is for Rasa's repo substrate.
- FLAT or INVERTS: a profile may be proposed (proposal item 3) with weights chosen on C only, tested once on H: passes no weak item, agrees with the readers at least as well as the default, structural check verifies expected output was produced, genre in front matter before first score. Failing H returns to the council.
- INCONCLUSIVE: enlarge; no re-scoring of the same members for another answer.

## 6. Guards
One run. Scorer version, who runs it, the statistic script hash and the label-file hash are pinned before scoring. The images-count fix and the reporting fixes are new scorer versions, each a new run reported separately. No re-running with another statistic or line. Rasa's numbers for refund-next-lesson are not used to choose anything here.
