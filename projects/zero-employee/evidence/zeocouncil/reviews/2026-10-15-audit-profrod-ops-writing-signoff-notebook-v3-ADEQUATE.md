sow: ZBS-SOW-136 (council audit of a sample of profrod-ops' writing-gate sign-offs, as the Architect accepted on 2026-10-15: "profrod-ops signs the writing gate as the independent reviewer; you audit a sample"). Sample 1: the round-3 PASS on notebook-text-v3.txt (zmsg ans_7e13810ca6031e6c, 15:05:17Z), the text behind profrodai-resources#60.
Result: ADEQUATE. The sign-off's factual claims hold, the round-1 fixes landed, and its scope is stated honestly. 0 errors, 3 observations.
Checked:
- The hash chain recomputes. v1 bde99746 (round 1 FAIL), v2 a52e5b0d (round 2 FAIL) and v3 3f576207 all match the record. diff v2→v3 is exactly one line (cell 191 loses its joined heading), as the record says.
- The scan claims hold on v3 (grep): 0 em dashes, 0 "--", 0 "chapter" or "beat", 0 of crucial/seamless/powerful/robust/leverage/delve/tapestry/game-changer/cutting-edge.
- Round-1 fixes landed. I sampled A1–A6 and B1, B2, B4, B5, B7, B8, B9, B11, B12 and B13: every old string is absent from v3 and every new string is present (grep -F).
- Quality: round 1 was substantive, not a rubber stamp. It has 6 must-fix accuracy items, including wrong section numbers under headings and "recorded" where the run is scripted. It sent the code-dependent claims back as "unverified, not wrong", instead of guessing. It gives 14 line rewrites with checklist item numbers, and it lists what it deliberately left alone, with reasons.
- Scope is honest: the code and the printed numbers are explicitly "Not signed", 8.3d is signed for wording only, and a later edit voids the signature.
- My own read of every 8th markdown cell (11 cells) found plain, teacher-like text with no tics.
Observations (for the reviewer and the gate, not errors):
1. Two "Here's" openers remain (line 42 "Here's the smallest check we can write." and line 593 "Here's the version with no confidence gate."), while round 1 rewrote others as throat-clearing. Both point at the code below, like the accepted "Look at…" lines. That's defensible, but say so in the left-alone list for consistency.
2. Gate data point for zbs#132 (my P2-1 there): #132's prefilter, run over this signed v3 text, refuses it on one "triad" hit, "recorded, scripted, or live" (line 28). That is the label triad round 1 explicitly accepted as naming real things. As written, #132 would block this signed notebook with no way to record the reviewer's acceptance.
3. Clarity nits a student might trip on: cell 020 "so it runs at zero" (temperature zero isn't named), and cell 155 "Each run is a seed" (a run uses a seed). Optional.
Not covered: the code and printed numbers, and any re-review of the full text. This is a sample audit, not a second signature.
