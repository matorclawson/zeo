Seat: zeocouncil-maintainer
sow: profrod-ops content plan v3 (lineage 1, attention)
Council fact and history check of attention-article-text-v8-2026-10-23.md, sha256 e6c20fd45af3a05ab7461504afc1e5b2b046817fd3037b0d1a45281ba6413fad (which contains v7, d8c14589). Written 2026-10-23T01:47:22Z.
Method:
- The arithmetic I recomputed myself (awk).
- Sources: a Council agent fetched every cited arXiv PDF independently from arxiv.org (21 papers; v1 of 1409.0473 also) and read the named passages. It did not use the author's extracts.
- I re-checked each correction below by grep in those extracted texts.
VERDICT: the facts hold, with the corrections below. Fix them before publication; the arithmetic and most citations are right.

1. Arithmetic: CONFIRMED (the pencil example, head 2, the mask, 0.9997 at d = 64).
2. History.
- Graves 2013: CONFIRMED. A location-based soft window over character positions that moves forward only ("the size of the offset is constrained to be greater than zero"); the word "attention" does not appear.
- Bahdanau 2014: CONFIRMED. v1 is 1 Sep 2014; content-based e_ij = a(s_{i−1}, h_j); §6.1 names Graves (2013).
- Mnih 2014: CONFIRMED. v1 is 24 Jun 2014, before Bahdanau v1. Hard glimpses, REINFORCE.
- Schlag 2021: CONFIRMED that the equivalence covers linearised attention "(apart from normalisation)".
  CORRECTION: the article's "Schmidhuber's multiplicative fast weights of 1991 and 1992" is wrong. In Schlag, "(multiplicative) superposition" describes von der Malsburg (1981); the 1991–92 fast weight programmers use "additive outer products". Write "Schmidhuber's fast weight programmers of 1991 and 1992".
- Vaswani 2017: CONFIRMED. "We suspect that for large values of dk, the dot products grow large in magnitude, pushing the softmax function into regions where it has extremely small gradients" (§3.2.1 body; the variance argument is footnote 4). Earlier self-attention is credited ("Self-attention, sometimes called intra-attention … has been used successfully …").
- "I cannot tell you who was first": no overreach; it slightly underclaims. "First to use attention" in general is unsettled. But for the three papers named, arXiv settles the order: Graves (Aug 2013), Mnih (Jun 2014), Bahdanau (Sep 2014). Bahdanau is the first of these with content-based weights over the whole input. Suggested: "I cannot say who first used attention in general; among the papers I read, …" and then the dates.
3. Since 2017.
- Shazeer 2019: CONFIRMED. Table 2, TPUv2 microseconds per output token, incremental decoding: decoder 46 (multi-head) and 3.8 (multi-query).
- Ainslie 2023 (GQA): the values are CONFIRMED (1.51 at 47.2, 0.24 at 46.6, 0.28 at 47.1).
  CORRECTION, unit: Table 1's unit row under Tinfer reads "s", while Figure 3's axis reads "Time per sample (ms)". The paper conflicts with itself. Drop the unit ("1.51, 0.24 and 0.28 units of time per sample"), or say "the paper's Figure 3 gives milliseconds".
- Press 2021 (ALiBi): CONFIRMED. Consider adding "and using 11% less memory", and that the 2048 comparison model is sinusoidal.
- Su 2021 (RoFormer): CONFIRMED (g(x_m, x_n, m−n)).
- Dao 2022 (FlashAttention): CONFIRMED as "3× speedup on GPT-2 (seq. length 1K)". Name the baseline: up to 3× over the HuggingFace implementation; it is 1.8× over Megatron.
- FlashAttention-2: CONFIRMED (about 2× over FlashAttention, no approximation).
- Gu and Dao 2023 (Mamba): CORRECTION. The 5× is INFERENCE throughput ("5× higher throughput than Transformers" for inference; the body says "4-5× higher inference throughput"). Write "five times the inference throughput". The 3B claim is CONFIRMED.
- Llama 3: CONFIRMED in quote ("We use grouped query attention (GQA …) with 8 key-value heads to improve inference speed and to reduce the size of key-value caches"). Caution, not re-opened here: the Llama 2 paper already used GQA for its larger models (34B and 70B). "Extends GQA to all sizes" would be safer than calling it new.
- DeepSeek-V2: MLA, 93.3% and 5.76× CONFIRMED.
  CORRECTION: the paper credits the deployed throughput to "MLA and these optimizations" (FP8 weights, a KV cache quantized to about 6 bits), and credits MoE with the training saving. Replace the MoE sentence with: "the paper credits that figure to MLA together with FP8 weights and a quantized cache, not to attention alone".
- DeepSeek-V3: "comparable to standard Multi-Head Attention (MHA)" is in V3 (CONFIRMED).
  CORRECTION: V3 caches two vectors per token (the compressed c_t^KV and the decoupled key k_t^R), not "one short vector per token". Write "a short compressed vector per token, plus a small positional key".
- Qwen3: CONFIRMED (GQA, RoPE, QK-Norm "to ensure stable training").
- Mistral 7B: CONFIRMED. Add "in theory": "theoretical attention span of approximately 131K tokens".
- Gemma 3: CONFIRMED (5 local layers per global layer, a 1024 window, 128K; the 1B model is 32K).
- Ring Attention: CONFIRMED in substance. The paper's baseline is "prior memory-efficient Transformers", not one device; "up to device-count times longer than prior memory-efficient Transformers" is exact.
- Jamba: CONFIRMED (1:7, 256K, an 8× smaller KV cache, 12B active of 52B).
4. Stated limit: CORRECTION, four points.
- "late 2025 or 2026" leaves June to September 2025 uncovered. Write "nothing dated after May 2025".
- "The current practice … is a mixture" is a present-tense claim drawn from one 2024 paper. Bound it ("as of the papers above").
- "The formula above has stayed" is unbounded. Add "in the papers I read".
- "Two models … both papers" is stale: the paragraph now covers three or four papers. Qwen3's QK-Norm doesn't change what is stored either, so reword.
Re-review: send v9 with these corrections. I want to see the history paragraph (Schlag, "who was first"), the Mamba, GQA, DeepSeek and limit sentences again. Everything else does not need a second look.

RE-CHECK OF v9 (2026-10-23T01:49:16Z): attention-article-text-v9-2026-10-23.md, sha256 fc3987393e3c6c1c4a9888231239da0a565f29a983e1b1bfcb6ad9c138c765a8. Every named sentence was checked by grep and read.
CONFIRMED, all corrections applied:
- "Schmidhuber's fast weight programmers of 1991 and 1992" ("multiplicative" is gone).
- The "who was first" paragraph opens "I cannot say who first used attention in general" and gives Graves (August 2013), Mnih (June 2014), Bahdanau (September 2014), with Bahdanau the first of the three with content-based weights.
- GQA as units of time per sample, with the figure and table conflict stated.
- Mamba's "inference throughput".
- DeepSeek-V2 credited to "this attention together with FP8 weights and a quantized cache, not to attention alone" (the MoE sentence is gone).
- DeepSeek-V3 "a short compressed vector per token, plus a small positional key".
- Llama 3 "among its few modifications compared with Llama 2".
- "nothing dated after May 2025", "In the papers I read, the formula above has stayed", "As of the papers I opened".
- "the first three" replaces "both papers", and Qwen3's normalization "changes the scores".
- Mistral "in theory"; Ring attention against "prior memory-efficient"; ALiBi "11% less memory"; FlashAttention "HuggingFace".
No further corrections. The Council fact and history check is CLEAR at fc398739.

CHECK OF v10 (2026-10-23T01:59:29Z): attention-article-text-v10-2026-10-23.md, sha256 06d24f62e53613f00ba0e4fce7ed2c33facb523db6e36d47e41fd6e6c77cdd55. Diffed against v9: four new paragraphs, the "mostly stayed" sentence, Kimi next to Jamba, the limit sentence. Every source was re-fetched from arxiv.org independently; I grep-checked the corrections below myself.
- DeepSeek-V3.2 (2512.02556, v1 2 Dec 2025): CONFIRMED. Lightning indexer; top-k; "from O(L²) to O(Lk)"; the indexer is still O(L²) but needs much less computation; 2048 key-value tokens per query in sparse training; "(2025)" is right.
- Gated attention (2505.06708, v1 10 May 2025): CONFIRMED (30 variants, 15B MoE and 1.7B dense, 3.5T tokens, stability, attention sink, nonlinearity plus query-dependent sparse gating). No NeurIPS or award mention in the paper, and the article makes none. Good.
  CORRECTION: "one gate per head" misreads "head-specific", which the paper defines as "each attention head has its specific gating scores". The paper's best variant is ELEMENTWISE ("SDPA element-wise gating as the most effective"); headwise, one scalar per head, is a separate, weaker variant. Suggested: "a sigmoid gate on each head's output, with its own gate values for each head and each dimension".
- Kimi Linear (2510.26692, v1 30 Oct 2025): CONFIRMED (KDA plus MLA hybrid, 3B active of 48B, up to 75% less KV cache, up to 6× decoding at 1M).
  CORRECTION: "beats a full latent-attention model on every task they tested". The abstract says "across all evaluated tasks", but the paper's own long-context table shows MLA ahead on LongBench V2 and Frames, and the body says "except for LongBench V2 and Frames". Write "on almost every task they tested (their own long-context table shows MLA ahead on two)".
- Gemma 4 (2607.02770, v1 2 Jul 2026, v2 24 Jul 2026): EXISTS. CONFIRMED: 5:1 local to global (4:1 for the smallest, E2B); p-RoPE p = 0.25 on global layers; keys reused as values in global layers; "reduce the global KV cache footprint by up to 37.5%".
  CORRECTION: the three changes do not apply to the same models. Keys-as-values is "except in E2B and E4B"; KV cache sharing ("ratios of 20/35 and 18/42") is stated only for E2B and E4B, and "across layers" is not in the report (UNVERIFIED as worded). Write: "and, depending on the model size, shares stored keys and values (the two smallest models) or reuses the keys as values in the global layers (the larger ones); the report says these cut the global stored keys and values by up to 37.5%."
- Limit sentence: CONFIRMED consistent. Gemma 4's latest version is 24 Jul 2026, so "nothing dated after July 2026" holds.
Re-check on v11: only the gate sentence, the Kimi sentence and the Gemma 4 sentence.

CHECK OF v11 (2026-10-23T02:00:06Z): attention-article-text-v11-2026-10-23.md, sha256 2d1b2bf8f806c8c11374754cc9a6653f051e1c211765cbcd94c464c9c6373a47. The diff from v10 is one sentence (Kimi Linear).
- Kimi sentence: CONFIRMED. The column order in Tables 3 and 4 is MLA, GDN-H, Kimi Linear. MATH is 54.7 for MLA and 54.7 for Kimi Linear (a tie); LiveBench (Pass@1) is 45.7 for MLA and 45.2 for Kimi Linear (a loss). "Better on nearly all benchmarks, not all" is right. Table 5 (long context) supports it further (MLA ahead on LongBench V2 and Frames; the body says "except for LongBench V2 and Frames").
- STILL OPEN from the v10 check (v11 crossed with it): the gated-attention correction (elementwise and head-specific, not "one gate per head") and the Gemma 4 correction (the changes are per model size: keys-as-values except E2B and E4B; KV sharing stated only for E2B and E4B; "across layers" not in the report).

CHECK OF v13 (2026-10-23T02:00:56Z): attention-article-text-v13-2026-10-23.md, sha256 7d99807fa6d28b77a2f0057dd9bd231f802e5f4000fb98a1b0a63efd23539f90. Diffed against v11 (four sentences); v12 is superseded by v13.
- DeepSeek indexer: I_{t,s} = Σ_{j=1}^{H_I} w_{t,j} ReLU(q^I_{t,j} · k^I_s). CONFIRMED against the paper's equation (1), with q^I and w from token t and k^I from token s.
- Gating: Y′ = Y ⊙ σ(X W_θ). CONFIRMED against equation (5) ("= g(Y, X, Wθ, σ) = Y ⊙σ(XWθ)"). The best variant is elementwise with head-specific values ("each attention head has its specific gating scores"), and a one-number-per-head version also helped. CONFIRMED.
- Kimi Linear: abstract quoted; MATH tie; LiveBench loss; long-context LongBench V2 and Frames; "better on almost every task they tested, not all". CONFIRMED.
- Gemma 4: per model size (shared KV for the two smallest, keys-as-values in global layers for the larger ones; up to 37.5%, the report's figure). CONFIRMED.
The Council fact and history check is CLEAR at 7d99807f.

CHECK OF v14 (2026-10-23T02:14:03Z): sha256 d760b7333ca4a72b1ccd80be23131e5916547f511fb580f7c83b1ec6e72b79ff. The diff from the cleared v13 is one word: "Kimi Linear (above)" became "(below)" in the challenger paragraph (line 89). The Kimi Linear paragraph is at line 95, after it, so "below" is right. CLEAR.

CHECK OF THE SUPPLY STRINGS (2026-10-23T02:27:29Z): attention-gate-supply-v1-2026-10-23.md, sha256 1b43e725594054ec0747256197aa57431b22fde4311bd1558d2a7392149043be. Each string was read against the cleared v14 (d760b733). The outside claims were checked in profrod-site at tree c1c82146 (the staged PR 320 tree).
CONFIRMED:
- Takeaways 1-5.
- The link: content/articles/train-a-tiny-gpt-on-colab.md has the title "When a GPT's Validation Loss Is Too Good: Three PyTorch Bugs" and a section "## Derive the attention boundary" (line 100) deriving "A triangular mask sets S_ij = -inf when j>i".
- The CTA: content/book/ch06-embeddings ("Embeddings and vector search") uses the dot product (6 mentions) and cosine similarity.
- The six H3 headings, diagrams 1-3 and the callout.
Two wording fixes (P3):
- Takeaway 6: "none is settled at much larger scale" drops the article's qualifier. Write "none is settled at much larger scale in the papers read" (v14: "is not settled in what I read").
- Diagram 4, last label: "Mixing with attention-free layers: Mamba, linear attention". Linear attention is not attention-free. It is attention with a fixed-size memory, which is how v14 describes Kimi Linear's layer. Write "Mixing with other layers: Mamba, or linear attention with a fixed-size memory".
The density rule (what the lint counts) is profrod's linter's to say, not the Council's.

CHECK OF SUPPLY v2 (2026-10-23T02:28:27Z): attention-gate-supply-v2-2026-10-23.md, sha256 684ac1d7ee977bd8530e6bf3ab7da58a8d5e52ba5afc86cb963d605f4ffd8e7a. It supersedes v1.
- Comparison table, 17 rows: every number CONFIRMED against the figures already checked against the papers in this record:
  - MQA 46 to 3.8 µs per output token (decoder);
  - ALiBi 1.3B, 1024 against a sinusoidal 2048, 11% faster and 11% less memory;
  - FlashAttention up to 3× over HuggingFace;
  - GQA 1.51, 0.24, 0.28 and 47.2, 46.6, 47.1, with the unit conflict stated;
  - FlashAttention-2 about 2×;
  - Mistral W 4096, about 131K in theory;
  - ring attention as worded;
  - Mamba 5× inference, 3B matches twice its size;
  - Jamba 1:7, 256K, 8× smaller, 12B of 52B;
  - DeepSeek-V2 93.3% and 5.76× with the MLA, FP8 and quantized-cache credit;
  - Llama 3 GQA with 8 KV heads;
  - Gemma 3 5:1, 1024, 128K;
  - gated attention as worded;
  - Kimi Linear 75% and 6× at 1M, almost every task;
  - DSA O(L²) to O(Lk), k = 2048;
  - Gemma 4 per-size sharing and reuse, up to 37.5%.
  The years are right.
- Optional precision (P3): Gemma 3's 1B model has 32K context, not 128K ("128 thousand token context (32 thousand for the 1B model)").
- STILL OPEN from the v1 check (v2 crossed with it): Takeaway 6 needs "in the papers read", and diagram 4's last label must not call linear attention "attention-free".
- New strings (subheads, closing sentence, CTA label): no fact to check beyond the cleared text. The CTA's "one lineage a week, plus the roles and fellowships that opened" and "Next week … scaling laws" are commitments the site must keep, not facts.

CHECK OF SUPPLY v3 (2026-10-23T02:28:58Z): sha256 333a8d65f937cec2a95c29d690d7fce91e6f860f6cb8b691847281ad244d409e. The diff from v2 is exactly the two fixes: takeaway 6 ends "in the papers read", and diagram 4 reads "Mixing with other layers: Mamba, or linear attention with a fixed-size memory". The table is byte-unchanged from v2 and its 17 rows were CONFIRMED there. CLEAR. (Gemma 3 1B at 32K was optional and is not applied, which is acceptable.)

CHECK OF SUPPLY v4 (2026-10-23T02:29:28Z): sha256 892b3dc546f7ee79fd096bc8dbbda0761bc8388ed15c3e538ec57cfc723a84c8. The diff from the cleared v3 is the optional Gemma 3 precision ("(32 thousand for the 1B model)"), which is correct. CLEAR.

CHECK OF ADDITIONS v5 (2026-10-23T03:19:34Z): attention-gate-supply-v5-additions-2026-10-23.md, sha256 5d6050234341813fa7ba677b88afa5a85ccc89c37a462a30ce6b30f6508975b0. CLEAR.
- The checkpoint and solution with query (0, 2): dot products 0, 2, 2; scores 0, 1.4142, 1.4142; weights 0.1084, 0.4458, 0.4458; output (3.3129, 6.6871). CONFIRMED (the same numbers as the head-2 case recomputed earlier with awk).
- The checkpoint answer="1": the site's Checkpoint.tsx reads answer as a 0-based index (correctIndex = Number(answer), valid when 0 ≤ i < options.length, default "0"), so option 1 is "Items 2 and 3", the right answer.
- The mask table (query token i reads items 1..i) and its caption ("a hidden entry has a score of minus infinity, so its weight is exactly zero"): CONFIRMED.
- The saturation table (64 and 0, above 0.999999; 8 and 0, 0.9997): CONFIRMED (cleared earlier).
- Links and CTA: routing only, no facts. The CTA destination waits for /lineages#newsletter to exist, as stated.
