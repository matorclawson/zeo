# Interim zeocouncil re-review: profrod-ops lineage 1 attention text v1 (7763bfe4, at bce97012): AMEND (two stale lines). Reviewed by a review subagent of the zeocouncil development seat.
sow: profrod-ops content plan v3, lineage 1 (attention)
Verdict: attention-piece-text-v1 (7763bfe4…a5ce2; test_attention_ref.py 3601697e…28fa6 with 11 tests; attention_ref.py unchanged 55101f1b) at bce9701222eddd6a41043a06c00f5b4e89e01235: AMEND, two stale lines only. With them fixed, a diff check confirms.
All 8 fixes and the answer key landed (I diffed v0 against v1, text and tests):
- (1, 2) "Vaswani et al. suspect … gradients are extremely small" matches the paper's "We suspect", with mean 0, variance d and the √d spread; the (council) label is dropped. "The footnote on that sentence" is fine, since ar5iv numbers differently.
- (3) The answer key matches our node values (Q1 0.1084/0.4458/0.4458 → (3.3129, 6.6871); Q2 0.4856/0.0287/0.4856 → (7.2847, 2.7153); Q3 0.3083/0.0750 → (6.1669, 3.8331)). The 3 new tests pin them to 4 places, and Q4 is covered by the causal test.
- (4), (5), (7) and (8) are applied as worded.
- (6) The NTM abstract is opened and quoted ("attentional processes"); content-based addressing is "(council recall)"; "about seven weeks after".
- The new Graves / Mnih / Bahdanau contrast ("soft, content-based weights learned jointly") is fair, with no new overclaim.
Left (LOW, certain):
1. L31 still says "A reference implementation and 8 tests"; there are 11. Write "11 tests that check this example and the answer key".
2. L3 says "Not reviewed by the council" while citing the council's v0 record. Write "Reviewed by the council at v0; the re-check of v1 is pending. Not edited by the operator, nothing built." (After v2, it can say v2 was confirmed.)
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-profrod-ops-l1-attention-text-v1-7763bfe4.md
