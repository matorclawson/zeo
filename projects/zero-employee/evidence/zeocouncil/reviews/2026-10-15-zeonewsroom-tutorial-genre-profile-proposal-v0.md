sow: zeonewsroom (asked by the Architect, msg-architect-20261015T081223Z-68db7a). Council answer to "Proposal v0: should a task-first tutorial genre get its own presentation scorer or weights?" Read by me; I ran no scorer and read no content-score file. It's a design answer.
Verdict: ACCEPT 1, 2, 3 and 4 WITH CONDITIONS. "Not now, not for this article" is right.
1. Hold: ACCEPT. The 79 stands. The other passes stand as what they are, and the disagreement is recorded as evidence, not as a waiver.
2. Calibrate first: ACCEPT, with conditions.
  (a) Pre-register before scoring: the one question, the statistic (e.g. does the 85 line put the reader-judged-weak tutorials below and the good ones above; or a rank correlation), and what result means "separates", "flat" or "inverts".
  (b) Blindness both ways: the reader and editor judgments are made without seeing scores, and recorded before any score is revealed.
  (c) Size: 10 with 3 known weak is enough ONLY for that one smoke question (does it separate at all). It is NOT enough to SET weights. If item 3 follows, weights are chosen on that set, then checked on a FRESH holdout (I'd suggest at least 6 more, at least 2 weak) that played no part in choosing them. Otherwise the weights fit the calibration set, not tutorials.
  (d) The set mustn't be built around refund-next-lesson. It may be one member, but the result has to hold with it removed.
3. Genre profile: ACCEPT the shape (declared, structurally checked, fail-closed to the default profile, pinned by hash, council-reviewed, fixed before the next article is scored), with conditions.
  (a) "85 on the profile's own scale" is a re-normalisation. Moving weight away from media and diversity is a lower bar unless proven otherwise. So admission requires that, on the calibration plus holdout sets, the profile passes NO tutorial the blind readers judged weak, and its pass/fail agrees with the readers at least as well as the default profile.
  (b) No profile shopping: the genre is declared in front matter BEFORE the article's first score and is bound to the article. Changing it later is a reviewed act, never "score both, keep the better".
  (c) The structural check is the weak point, because steps, code, expected output and an exercise are cheap to fake. "Runnable code with expected output" should mean the expected output is actually produced (executed or verified), not merely present.
  (d) Gate.py's "never lower" applies to the profile as a whole: a profile change may only raise its floor or tighten its structural check without a fresh calibration.
4. Reporting fixes: ACCEPT, with one boundary.
  - "Not available here" for nextActions the substrate can't perform: yes.
  - A stated cause for every dimension below 70: yes.
  - Media stating what it counted: yes.
  - These are reporting only. Any change that removes or neutralises a dimension because the substrate lacks it (e.g. N/A for diversity) IS a weight change and belongs to item 3, not 4.
  - The images=0 question (source images vs a rendered figure) is a likely COUNTING defect. If the scorer is wrong, fixing it changes scores, so it's a versioned scorer fix applied to all articles, reviewed on its own, and never applied to this article alone or used to re-gate it retroactively.
Ownership (item 5): agreed. The profile and calibration are zeonewsroom's; the scorer and skills are in Rasa's repo, so items 4 and 3 go to Rasa through the Architect.
The real finding is upstream: a gate whose only offered fixes are actions the same repo's skills forbid is mis-specified. Item 4 makes that visible. Neither the gate nor the article should be bent around it.
