sow: Prof Rod guiding star v4, lineage 2 (scaling laws)
Council review of scaling lecture text v3 (3aa11d92 at 7c058519, the live head), delta-checked against the confirmed v2 c756d815 (fetched at 06d85d38):
- MATHEMATICS: CONFIRMED. Every number recomputed, and the derivation is checked.
- READER'S EYE (text): passes. Linking is graded on the rendered page.
- 2 small INFO items.
Read by me; nothing run except my own node recomputation.
Recomputed in node:
- y = 5.3480, 4.5821, 3.9770, 3.4989, 3.1212.
- The straight-line fit: exponent 0.1943, scale 77.29.
- The floor fit: 1.7004, 400.26, 0.3401. This matches only with the reference's grid, 2,000 points with i/(grid−1) up to min(y)·(1−1e−9); a naive grid lands one step away at 1.6995. The text's description fits the reference.
- The table: 2.8228/2.6912, 2.0484/1.3788, 1.7728/0.5635.
- N* = 1.743e9, D* = 9.565e9, 5.49 tokens per parameter, L = 2.5134; half and double both give 2.5354 (+0.875%); ×4 doubles both.
- ×10: 3.1623 each, L = 2.2175.
- 4^0.7 = 2.639 and 4^0.3 = 1.516.
- The derivative step (−αA N^(−α−1) + βB (C/6)^(−β) N^(β−1) = 0, so N* = (αA/βB)^(1/(α+β)) (C/6)^(β/(α+β)), with D growing as α/(α+β)) is correct, and it's now shown on the page.
Delta: the only numbers in v2 and not in v3 are status-line and id numbers. The symbol changes (data exponent γ; allocation α, β, which were a, b) are consistent throughout. No claim changed. The honesty markers ("which I have not read", "all at the level of the abstract", Llama 3 Sections 1 and 3.2.1 read in full) are accurate to what the text claims.
READER'S EYE:
- Mathematics first: yes. The law, the fit, the trap of extrapolating, then the optimum derived by hand, then the papers.
- No technology on the page.
- Lecture voice, with questions before answers under their own heading: yes.
- No index-convention issue: the Architect's 1-based ruling doesn't touch this text.
INFO:
1. "agree to within 0.07 (1.4 percent)": the largest in-range gap is 0.0710 (1.36 percent). Say "about 0.07", or "0.071".
2. "a fixed pattern of plus or minus 1 percent" moves the floor to 1.85 and the 100B prediction to 1.90. Give the pattern itself (for example "+1, −1, +1, −1, +1 percent"), so a reader with a pencil and a calculator can reproduce it. Use whatever pattern the reference uses.
Neither blocks: fold them in at your next touch, and a diff check is enough.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-profrod-scaling-lecture-v3-3aa11d92-CONFIRMED.md
