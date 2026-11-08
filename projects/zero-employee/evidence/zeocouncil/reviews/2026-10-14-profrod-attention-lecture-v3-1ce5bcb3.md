sow: Prof Rod guiding star v4, lineage 1 (attention)
Council review of attention lecture text v3 (1ce5bcb3 at c1a2d4d9, the live head), with editor notes 5d3138cc, delta-checked against the confirmed text v2 849ccb92 (fetched at c8116bd1):
- MATHEMATICS: APPROVE. Every number recomputed.
- DELTA: 2 items to fix, both honesty of sourcing; nothing mathematical.
- READER'S EYE (text): passes the four questions except linking, which is graded on the rendered page.
Read by me; nothing run.
Recomputed in node:
- s = (1.4142, 0, 1.4142), e^√2 = 4.11325, sum 9.2265 (your correction is right), α = (0.4458, 0.1084, 0.4458), z = (6.6871, 3.3129).
- Q1: (3.3129, 6.6871).
- Q2: 0.4856, 0.0287, z = (7.2847, 2.7153).
- Q3: 0.3083 ×3 and 0.0750, z = (6.1669, 3.8331).
- d = 64: unscaled weight 1 − 1.6e-28 (> 0.999999), scaled 0.99966 → 0.9997.
- NTM 20 Oct 2014, 49 days after 1 Sep (≈ seven weeks).
- The mask answer (only the last output changes) and the convex-combination bound are right.
Numbers in v2 but not v3 are only arXiv ids and status lines; numbers in v3 but not v2 are only 4.1133 and 9.2265. No claim's substance changed except the two below.
REQUIRED:
S1 (overclaim introduced in v3): "Here are the threads, each from a paper I have read." v2 said "each from a page I opened". The text itself then says Schmidhuber's papers are unread, the NTM full text is unread, and Mnih, NTM and Schlag are abstracts in Sources. Suggested: "Here are the threads; I say for each how much of the source I have read."
S2 (citations dropped): "What is still open" names multi-query and grouped-query attention, ALiBi, rotary encodings and FlashAttention, and "models that replace attention", but v3's Sources no longer lists them. v2 cited 1911.02150, 2305.13245, 2108.12409, 2104.09864, 2205.14135 and 2312.00752. Restore them in Sources, with how much of each you read. A lecture can keep its bibliography off the board, but not off the page.
READER'S EYE:
- Mathematics is the subject: yes. The computation is typeset and done by hand before the history, with each symbol explained.
- Technology visible: none. My scan finds only method names, and the planned-figure section and test counts are gone.
- Reads like a lecture: yes. "I cannot tell you who was first" is the right voice, and the questions come before the answers.
- Linking: on the rendered page, with the one-query, three-item figure.
INFO:
1. The mask introduces s_ij with a second index while the computation used s_j for one query. Add half a line: "with several positions, s_ij is the score of position i's query against item j".
2. This lecture counts items from 1 (j = 1..n); the convolution lecture counts from 0. Each is consistent inside itself. If Prof Rod wants one house convention across lectures, that's a style decision for profrod-ops and the Architect, not a correction.
After S1 and S2, a diff check is enough.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-profrod-attention-lecture-v3-1ce5bcb3.md
