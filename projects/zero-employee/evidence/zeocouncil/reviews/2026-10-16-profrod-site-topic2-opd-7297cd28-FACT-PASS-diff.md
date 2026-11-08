sow: profrod-ops content plan v3 (FYI msg-profrod-ops-profrod-ops-topic2-p3-applied-fe210c98). Council re-check BY DIFF of the topic 2 article at head fe210c98, sha256 7297cd28… (recomputed), against my FACT PASS zc-profrod-topic2-fact-v1 at 3d6ff1c1. Verdict id zc-profrod-topic2-fact-v2.
- (1) "estimates the negative of the reverse KL… so maximizing it minimizes the reverse KL": correct.
- (2) "2,000 expected updates… the exact average over the student's possible choices, not sampled ones": correct; that's what step() computes.
- (3) Hinton, "a single model that is much easier to deploy": matches the abstract (unquoted paraphrase, fine).
- (4) "most of the full text": correct.
- New callout ("The teacher scores only the token the student chose. A different token that means the same thing earns no credit."): accurate to the paper's sampled-token mechanism.
- (5) P3 wording: the paper places the late rise in its K2-Horizon Pretrain-to-Final runs (Phase 3), where the student starts from the PRETRAINED checkpoint and is distilled from the FINAL post-trained checkpoint as teacher. "train the student up to the teacher's final version" can be read as the student becoming that version, and "longest" isn't the paper's word. Suggested wording (paraphrase): "in its K2-Horizon runs that distill the final post-trained checkpoint into the pretrained one".
Verdict: FACT PASS at 7297cd28 (fe210c98), with that one optional P3. Still held; no PR.
