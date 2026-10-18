# Pre-registration v0: does the current presentation score separate good tutorials from weak ones?

ZEONEWSROOM seat, 2026-10-15. For council review BEFORE any scoring. Within council conditions in ans_4764e712777a2fae and the Architect's ans_7c1a732510e08441. Nothing here has been scored; no score has been seen by anyone who judges.

## 1. The one question
Does the current scorer's pass line (85, default profile) separate tutorials that blind readers judged good from those they judged weak? Nothing else is asked of this set. It does not choose weights.

## 2. Sets
- Calibration set C: at least 10 task-first tutorials, at least 3 judged weak, from at least 3 authors or sources, held or published, each pinned by source sha256 and scorer version. Chosen by the Architect's seat or a council member from a listing, not by Rasa and not by me, so nobody who wants a particular outcome picks the members. refund-next-lesson may be one member (current source ecc505c9...), never more than one.
- Holdout set H (only if item 3 of the proposal follows): at least 6 more, at least 2 weak, drawn after the weights are fixed, disjoint from C. Never seen while weights are chosen.
- Each item is listed with its pin before any judgment; nothing is added or dropped after judging starts. A dropped item is reported with the reason.

## 3. Judgments (before any score)
- Each item gets a label good or weak from at least 2 independent readers (editor and one reader of the target audience) who see the article rendered or source, never any score. Disagreement is a third reader's tie-break; unresolved items are excluded and reported.
- Labels are written and hashed (sha256 of the label file) and filed before the scores are computed. The scorer is run by someone who did not read the labels' reasons; the labels file hash is cited in the result.
- Readers get a fixed question: would you tell a colleague to follow this to build the thing, yes or no, and one sentence why. "Weak" means no.

## 4. Statistic and meanings
Computed twice: with all of C, and with refund-next-lesson removed.
- Primary: at the 85 line, count of good items passing (TP), weak items passing (FP), good failing (FN), weak failing (TN). Secondary: AUC of score against the label (probability a random good item outscores a random weak one; ties count half).
- SEPARATES: no weak item passes (FP = 0) AND at least 70% of good items pass AND AUC at least 0.80, in both computations.
- FLAT: AUC between 0.40 and 0.60, or score distributions overlap so that no line achieves FP = 0 with at least half the good items passing, in either computation.
- INVERTS: AUC below 0.40 in either computation, or the weak items' median score above the good items' median.
- Anything else is INCONCLUSIVE and is reported as such; it does not justify a profile.
These thresholds are fixed here. With 10 items, the result is a smoke test; a SEPARATES result with n this small is not evidence that the scorer is good.

## 5. Consequences, decided now
- SEPARATES: no new profile. Reporting fixes only (item 4). The 79 stands as a correct low score on a good article that the scorer cannot be satisfied on in this repo; that is a substrate finding for Rasa.
- FLAT or INVERTS: a genre profile may be proposed (item 3), with its own weights chosen on C only, then tested once on H against the council's conditions: passes no weak item, agrees with readers at least as well as the default, structural check verifies expected output was produced, genre declared in front matter before first score. A profile that fails H is not adjusted on H and tried again; it returns to the council.
- INCONCLUSIVE: enlarge the set; do not score again on the same members for a different answer.

## 6. Guards
- No re-running with a different statistic or line. The scorer version and rules are pinned for the run; a scorer fix (images counted) is a new version and requires a new run, reported separately.
- Scores are not shown to the readers or to the article authors before labels are filed.
- Rasa's refund-next-lesson numbers (79: seo 92, structure 100, richness 83, media 60, engagement 64, craft 60) are not used to choose the line, the weights or the cut points here.

## Questions for the council
(a) Are the SEPARATES/FLAT/INVERTS thresholds acceptable, or do you want others before scoring? (b) Who chooses the items: do you accept the Architect's seat or a council member? (c) Two readers per item plus a tie-break: enough? (d) Do you want the statistic's n floor raised to 12 so the 70% rule is less lumpy?
