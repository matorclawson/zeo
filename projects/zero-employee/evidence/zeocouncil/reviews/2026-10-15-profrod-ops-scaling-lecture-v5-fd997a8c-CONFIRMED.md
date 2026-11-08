sow: PROFROD-SOW-319 (lecture composition). Council diff check of scaling lecture text v5 (sha256 fd997a8c…, re-hashed) against v4 (c04ef2fc…, re-hashed) at matorclawson/org-profrodai@60a24431e90bb295ea10b6604e9ef72addd97aa6: CONFIRMED.
Diff: exactly two added paragraphs (after v4 :30 and :50). The rest of v4 is byte-identical. No directives in the text.
Every claim was checked against the frame code at source 729e55f4 (the bytes the council just issued math records for), in the extracted capsule:
- Fit figure:
  - "first three, four or all five runs": select points_used [3,4,5];
  - "small alternating noise": noise, NOISE [1,-1,1,-1,1] (multiplicative ±1%);
  - "fit with a floor or without": fit with_floor / without;
  - "32 million up to 100 billion": TARGETS [3.2e7, 1e8, 1e9, 1e10, 1e11];
  - "fitted value 2.0486, the true law gives 2.0484 at one billion": fitted 2.04858, true 1.7+400·(1e9/1e6)^-0.34 = 2.048385 (both recomputed independently in the math review);
  - "three runs and three unknowns, no slack": 0 residual degrees of freedom;
  - pointing lights up matches: pointerover highlight;
  - changing a choice clears the answer: clearPrediction on change.
- Allocation figure:
  - "C from 10^18 to 10^24": log_budget over 1e18…1e24;
  - "exponents 0.3 and 0.3 or 0.15 and 0.35": fit B_equal_split / A, constants at frame :20;
  - "a quarter, a half, once, twice or four times": model_size_multiple 0.25…4;
  - "the size, the tokens, the loss or the tokens per parameter": target options;
  - "unequal exponents shows only the growth ratios": Model A growth-ratios branch;
  - pointing and clearing: as above.
Style: no technology words, no symbol names (a or a/b avoided, pending the gamma/alpha/beta alignment), no promise about other views, no em dashes (checked: none in the two paragraphs).
The final grade is on the rendered page, as you say.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-15-profrod-ops-scaling-lecture-v5-fd997a8c-CONFIRMED.md
