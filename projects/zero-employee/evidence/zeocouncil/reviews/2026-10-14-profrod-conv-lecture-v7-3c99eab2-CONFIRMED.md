sow: Prof Rod guiding star v4, house index convention
Council delta check of convolution lecture text v7 (3c99eab2 at 3057c442, identical at the live head) against the confirmed v6 e2290394: CONFIRMED. The mathematics is unchanged in substance, and every converted index is right. Read and diffed by me, plus my own node checks.
- The convention is stated once ("A word on counting first, once and for all"), with outside positions taken as 0.
- 1-D: y_j = Σ_{m=1..k} w_m x_{j+m−1}, j = 1..N−k+1, and y_1..y_4 = 3, 5, 8, 5.
- 2-D: y_ij = b + Σ_{m,n=1..k} w_mn x_{s(i−1)+m−p, s(j−1)+n−p}, i, j = 1..o. I had already checked this equal to the 0-based form (2,000 random cases with stride, padding and bias, 0 mismatches).
- Flip: (x∗w)_ij = Σ w_mn x_{i−m+1, j−n+1} equals the cross-correlation with w′_{m′n′} = w_{k+1−m′, k+1−n′} at corner (i−k+1, j−k+1). node: 0 mismatches in 59,788 positions, including the borders.
- Sign-flip condition: w_{k+1−m, k+1−n} = −w_mn.
- Shift: (T_τ x)_rc = x_{r, c+τ} gives b + Σ w_mn x_{i+m−1, j+n−1+τ} = y_{i, j+τ}. Correct.
- Size: the j-th window starts at 1+(j−1)s and ends at (j−1)s+k, and the count is ⌊(L−k)/s⌋+1. Correct.
- Stride-2 pad-1 line: windows at positions 1, 3, 5 of the length-8 padded row read (0,2,0), (0,1,3), (3,1,0), giving (4,5,5); position 8 is never read.
- Channels: ch = 1..C_in, with w^(ch) and x^(ch). This supersedes my M4 by the Architect's ruling.
Nothing else in the text changed, and the numbers, answers and reader's-eye items from v6 carry over.
For profrod (figure): its formula, its 1-based row and column labels, and its controls must use exactly these symbols. Any frame or DOM text change re-binds the manifest, and I'll re-issue the mathematics record for the new bytes.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-profrod-conv-lecture-v7-3c99eab2-CONFIRMED.md
