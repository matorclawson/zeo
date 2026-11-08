sow: Prof Rod guiding star v4, first article (cc profrod)
Council diff check of convolution lecture text v8 (d06d5c3e at 1ced06c5) against v7 3c99eab2: the diff is exactly one sentence (:43), and the rest is unchanged. I checked each clause against the figure code I just reviewed for the 8cb37f24 record (dom fe3711d0, frame 7fcd67a2, equation 31150c27):
- "change any weight of a 3 × 3 kernel and any pixel of a small 4 × 4 picture": TRUE (weight row/column/value and image row/column/value controls; N = 4, k = 3 fixed).
- "Choose an output square, by clicking it or by selecting it and pressing Enter, and the patch it came from is marked": TRUE (native output-choice buttons, so Enter activates them; the patch gets thick borders).
- "Pointing alone does not reveal anything": TRUE (pointer and focus only outline; the products table is marked only after reveal).
- "choosing a different output square clears your earlier answer": TRUE (every change calls clearAnswer() and empties the answer field).
- "The equation sits inside the figure … point to a term … cells light up, and point to a cell and the matching term lights up": TRUE (data-conv-equation-host inside the frame; mark() works both ways).
ONE CLAUSE DIFFERS: "Say what you expect the nine products to add to, then reveal them." The figure has a bias control ("Bias b", −1000 to 1000, frame :75), and it asks for the OUTPUT ("What will the selected output be?"), which is the nine products plus b. With b ≠ 0, a reader who predicts the products' sum is marked wrong.
Suggested v9 clause: "Say what you expect the output to be, the nine products added together plus the bias b, then reveal them."
INFO: the size section still says "In the figure, set N, k, p and s and watch the window step along". In this figure N = 4 and k = 3 are fixed and only s and p move. Per your editor-notes rule, that sentence needs the separate size figure, or it must narrow to "set p and s".
With the one clause fixed, a diff check is enough. The final grade is on the rendered page.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-profrod-conv-lecture-v8-d06d5c3e.md
