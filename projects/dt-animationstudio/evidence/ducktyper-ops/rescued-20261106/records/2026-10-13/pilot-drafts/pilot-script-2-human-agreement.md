# HELD DRAFT, not rendered. Pilot note 2 of 3: human agreement before an LLM judge
Source (linked, not copied): https://www.profrod.ai/notes/resolve-reviewer-disagreement-before-scaling-the-judge (2026-10-09)
Status: script only. No engine run. No voice chosen. Claims and arithmetic checked 2026-10-13.

Meaning to keep: if the people who wrote the rubric disagree, a judge cannot give a stable signal. The note's worked example is arithmetic, not a measurement, and the site has not run the protocol on a task; say so.

1. Two reviewers, one rubric, 60 outputs, pass or fail, no peeking.
2. Compute observed agreement and Cohen's kappa. Caption: "Measure the humans first."
3. Worked example (arithmetic only): agree on 51 of 60, so p_o = 0.85; pass rates 70% and 65%; p_e = 0.56; kappa about 0.66.
4. Fix the rubric, not the reviewers: read every disagreement, add examples at each score level, set an explicit threshold.
5. Tune the judge prompt on half the labelled items; test agreement on the other half.
6. Example: 26 of 30 agree, 0.87 plus or minus about 0.12. Caption: "Tune and test on the same items, and it tells you little."
7. Probe known biases: swap the two responses and count how often the verdict flips (position bias); the note also names verbosity bias.
8. Takeaway: agree first, fix the rubric, validate on held-out items. Link: the note, and the OpenAI evaluation guide it cites.
