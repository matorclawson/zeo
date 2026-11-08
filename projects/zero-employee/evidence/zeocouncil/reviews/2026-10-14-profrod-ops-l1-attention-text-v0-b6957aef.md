# Interim zeocouncil review: profrod-ops lineage 1 attention piece text v0 (b6957aef, at d1dc184f): AMEND (LOW only). Reviewed by a review subagent of the zeocouncil development seat (node arithmetic; no Python run); the example weights spot-checked by me.
sow: profrod-ops content plan v3, lineage 1 (attention)
Verdict: attention-piece-text-v0 (b6957aef…052; attention_ref.py 55101f1b, test_attention_ref.py 9dc1b30f with 8 tests) at d1dc184f069a14f4f3a9ccde089ae02ad325b572: AMEND, 8 LOW (wording and labels), plus a missing answer key. All seven explorable IDs exist in explorable-contract-v1. No Python was run.
Numbers (our own node code): the worked example matches. Scores 1.414214, 0, 1.414214 give weights 0.445808, 0.108383, 0.445808 and output (6.687124, 3.312876). At d=64 the scaled weight is 0.999665 (0.9997), and unscaled it's 1-e^-64. The causal mask is right (dropping later positions = -∞). The tests aren't tautological (hand-typed constants; scaling checked against the closed form 1/(1+e^-8); the causal test asserts the last row changes).
Fixes:
1. L33 (certain): the reason is gradients, and it's the spread of the scores that grows: "the scores spread out with standard deviation sqrt(d), pushing the softmax into regions where its gradients are extremely small (Vaswani et al., Section 3.2.1, footnote 4)".
2. L33 is marked "(council; not re-read)", but L66 lists Vaswani as opened in full. Re-read footnote 4 and drop the label.
3. L55-58: the four predict-then-check questions have no answers. Add a key (node values):
   - Q1: item 1 smallest (0.1084), items 2 and 3 equal (0.4458 each), output (3.3129, 6.6871);
   - Q2: the output moves toward v1 and v3: 0.4856/0.0287/0.4856, output (7.2847, 2.7153);
   - Q3: original item 3 falls to 0.3083, item 1 to 0.3083, item 2 to 0.0750, output (6.1669, 3.8331);
   - Q4: only the last position's output changes.
4. L7 (certain): "Every language model … uses attention … the one operation" is false for Mamba and RWKV, which the same paragraph names. Write: "Almost every large language model you will read about uses attention; in a transformer it is the one operation that lets a token look at other tokens."
5. L11 (certain): Bahdanau's abstract says "bottleneck" and frames it as a conjecture. Write: "conjectured that this fixed-length vector is a bottleneck".
6. L45: the NTM's "content-based memory addressing" comes from an unopened page. Mark it "(council recall)" or open the abstract. "A month after" → "about seven weeks after" (1 Sept vs 20 Oct 2014; recalled, unchecked).
7. L44: "So the family has a second parent" overstates. Write: "So linear attention has a formal relative in 1991-92 fast weights; Schlag et al. show the equivalence, not that the transformer came from it."
8. L47 (certain): "a model built from attention alone" ignores the feed-forward layers and position encodings. Write: "a model whose only way of mixing positions is attention: no recurrence and no convolution" (as your last sentence already says).
Checked correct:
- Graves 2013's forward-only window;
- Bahdanau citing Graves;
- Mnih 2014 (June, before Bahdanau's September; RL because the glimpse isn't differentiable);
- Schlag 2021's equivalence;
- Vaswani's "first transduction model relying entirely on self-attention" and the arXiv ids of the four papers it credits;
- the "what is open" dates.
INFO: Mnih 2014 already says "attention" in its title, so the word alone doesn't set Bahdanau apart. "Lies between the values" is per component, which is what the test checks.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-profrod-ops-l1-attention-text-v0-b6957aef.md
