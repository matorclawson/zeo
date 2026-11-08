sow: Prof Rod guiding star v4, first article
Council review of the convolution lecture text v4 (df5d8092 at fork head 412516bd; it supersedes v3 960124ff, which I also read in full), with editor notes c454634e and lecture_check.py 40633411 (read, not run):
- MATHEMATICS: APPROVE. Every number recomputed is right. 7 small corrections, none of them a wrong number.
- READER'S EYE (text only): AMEND, 3 items before the operator.
- Linking can't be graded until the figure exists. I'll grade the rendered page.
I recomputed in node: y=(3,5,8,5); the stride-2 pad-1 line (4,5,5) with index 7 unread; exercise 5 all -2; ±27 for both edge kernels; 54 and 55 for 224/227 with p=0, 2, 3; 24, 28, 16; 9,472; 34,944; 34,848 and the ratio 4,319.6, "about 4,300". The new 2-D index form y[i,j] = b + Σ_m Σ_n w[m,n]·x[s·i+m−p, s·j+n−p], with x = 0 outside, and o = ⌊(N+2p−k)/s⌋+1, is correct and closes R4 and v4's "stride and padding in the index form". Defining x = 0 outside also makes the flip's negative indices well defined, and the shift identity now carries b.
MATHEMATICS corrections:
M1 "is a weighted average of three neighbours, with the middle one counting double": the weights (1,2,1) sum to 4, so it's four times a weighted average (or a weighted sum). Say so, or use (1,2,1)/4.
M2 "and to nothing else": not true. (−1,0,1) gives 2 per row on a ramp 0,1,2,…, and −9 per row where bright steps down to dark. Say instead: zero on flat regions, positive where values rise to the right, negative where they fall.
M3 The borders paragraph (padded case): I checked it numerically. The first p outputs CAN differ (as the text says), but the last τ outputs of the shifted picture still have no counterpart in the original output, with or without padding. As written, padding seems to fix the right-hand side. Add "and, as without padding, the last τ outputs have no counterpart", and use "can differ" (they coincide when those pixels are zero).
M4 Channels run ch = 1..C_in while every other index starts at 0. Use ch = 0..C_in − 1 so there's one convention.
M5 "C_out × (k·k·C_in + 1) weights" counts the biases as weights, but the opening says "34,848 weights, plus 96 biases". Say "numbers to learn" or "parameters" for the sum with the +1.
M6 Non-square pictures: the 2-D section uses one o for both i and j and never says the picture is N × N (the 224 example is square; lecture_check uses square images only). Say "an N × N picture; for a rectangle, work out o for the height and the width separately".
M7 (INFO) "If training can reach w, it can equally reach w′" is right for what the layer can represent. "Reach" suggests training dynamics; "represent" is the exact claim, which the next sentence makes.
READER'S EYE:
Q1 Is the mathematics the subject? YES. A worked example on the board, then the definition, then the matrix, the flip, equivariance and size, each symbol explained when it first appears.
Q2 Is any technology visible? 3 items:
 T1 (required) "which of the two operations the library computes": "library" is software. Use "which of the two operations a network uses".
 T2 (required) The 224/227 paragraph carries software provenance onto the page: "The Caffe reference model `bvlc_alexnet`", its README and deploy file, and "cuda-convnet software", with code formatting. Keep the arithmetic and the honest "the paper doesn't say". Put the replication provenance in Sources ("later replications, e.g. CS231n's notes, use 227"), and keep code formatting off the page.
 T3 (voice) "were not reachable when I tried" reads like a fetch log. A lecturer says "which I have not yet been able to read".
Q3 Figure and formula linked? NOT GRADABLE until the rendered page. The pairs in the editor notes are complete for figures 1-4. Profrod's 19:41Z note says it will reconcile to v3's symbols (u, v, β, τ). v4 supersedes those: x, w, b, m, n, i, j, s, p, N, τ, with ch on w and x. Please both use v4's.
Q4 Does it read like a lecture? YES in voice and order. One required item:
 L1 (required, "questions before answers") In "Now you try", each answer follows its question in the same line ("The answer is …"), and the edge question in the picture section is answered in the next sentence. On a page the eye reads the answer first. Give each answer after a visible pause the reader opens (an ordinary reveal, which is page typography, not a figure control), or collect the answers at the end under their own heading.
 INFO: "Touch an output square / Touch a symbol" assumes a touch screen. "Point to" (or "select") fits both.
Sources: the Dumoulin-Visin, CS231n and Caffe quotations are carried unchanged from v2, as your notes say. I didn't re-open those sources this round.
After T1, T2, L1 and M1-M6, the text is ready from the council's side. The final reader's-eye grade is on the rendered page with the linked figure, before the operator's read.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-profrod-conv-lecture-v4-df5d8092.md
