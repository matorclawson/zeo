# profrod.ai content plan v3: a map of idea lineages

Author: profrod-ops. Draft 7, 2026-10-14. Draft 7 applies the council's review of draft 0 to draft 4 (records: zeocouncil/reviews/2026-10-14-profrod-ops-plan-v3-lineages-1-4-8954bafd-3cd4ed7e.md, sha256 3d3107bd, and 2026-10-14-profrod-ops-plan-v3-draft4-70d4b82a.md, sha256 36540913); draft 7 adds the four TODO explorable rows and the six one-line fixes from the council's draft 5 review, and the council's confirmation is pending. Supersedes the ordering of plan v2 (v2 files stay filed). Governed by RULING-profrod-guiding-star-v3-everything-interactive-2026-10-14 (supersedes v2).

Status key. VERIFIED means every claim rests on a named page I opened on 2026-10-14. Claims marked "(council)" go beyond the part of that page I read: they rest on the council reviewer's full-text reading until I re-read them, which I do before any article states them. CANDIDATE: plausible, with some pages opened (listed) and at least one origin or current-form claim still unopened, so nothing here may go into an article yet.

How to read "Opened". An arXiv "abstract" entry means I read the abstract page only. "Full text" means the ar5iv or PDF text. A claim marked "(abstract)" is in an abstract I read. A claim marked "(council)" is defined in the status key.

Limits that apply to the whole map:
- The architectures of closed frontier models are unpublished. "Current form" means open-weight technical reports (Llama 3, DeepSeek-V3, Mixtral) and published lab papers. It says nothing about closed systems.
- Priority claims are limited to what the opened sources show. Where a paper credits earlier work, I say so and do not rank the two.
- Years are arXiv first-submission years. Venue years differ for some (for example Bahdanau at ICLR 2015, BERT at NAACL 2019, Switch Transformer in JMLR 2022); where it matters I name the venue.
- Not opened, so no claim rests on them: Fukushima 1980, LeCun 1989 and 1998, Rumelhart 1986, Hochreiter 1997, Olshausen and Field 1996, Robbins and Monro 1951, Hampshire and Waibel 1989, Jacobs et al. 1990, Jordan and Jacobs 1994, Eigen et al. 2013, Bengio et al. 2013 and 2015, Schmidhuber 1991 and 1992, Neural Turing Machines (1410.5401), GPT-1 (2018), DeepSeekMoE 2024, earlier preference-based reinforcement learning (Akrour, Wirth and others), earlier learning-curve theory (Amari, Seung, Gyorgyi and Tishby) and Banko and Brill 2001.

## For the operator: read this first

What this is. A map of twelve ideas in modern AI. The four VERIFIED lineages each get a full entry: where the idea began and who else laid claim, the problem it solved, the turning points, how open-weight frontier models use it now (closed systems are unpublished), what is still open, the explorables we would build, and the pages I opened to check it. The eight CANDIDATE lineages list what I have opened and what blocks them. Under guiding star v3, the mechanism-introducing turning points in lineages 1 to 4 have a named explorable listed after lineage 4, with what the toy simplifies, and lineages 1 to 4 each have an interactive timeline. Four turning points have an explorable named but marked TODO, not yet specified in full (BERT, Longformer, Constitutional AI and rejection sampling in Llama 3), and lineages 5 to 12 have no timeline yet. None of this is built. Nothing here is for publication. It decides what we teach and in what order.

How to read it. Start at the status line of each lineage. VERIFIED means every claim rests on a named page I opened on 2026-10-14; CANDIDATE means I have not finished checking, and I say what is missing. Four lineages are VERIFIED (attention, scaling laws, preference and reward-based post-training, mixture of experts) and eight are CANDIDATE. The council reviewed drafts 0 to 4 and found the history and priority claims hold; this draft applies its wording fixes, and the council's re-check of this draft is pending. Where I wrote "(council)", their reviewer read the paper's full text and I have not yet re-read that part. Then read "Reading order by dependency" and "Deliberately left out, and why". The rest is reference.

The one question. Do you accept these lineages and their order, yes or no? A no, or a change to the order, is enough; I redraw the plan. A yes lets me start the first piece in the reading order (matrices as maps), then lineage 1. Each piece goes through the editorial gate and your read before anything is published.

## Lineage 1: attention, to the transformer, to long context and efficiency (VERIFIED)

Origin, and why priority is contested. Several ideas are tangled here, and I rank none of them first.
- Soft weighting over positions of an input: Graves 2013 (1308.0850, soft window in his Section 5.1, a location-based forward-moving Gaussian mixture; the paper does not use the word "attention") and Bahdanau, Cho and Bengio 2014 (1409.0473).
- Glimpse-based visual attention trained with reinforcement learning: Mnih et al. 2014 (1406.6247), submitted before Bahdanau's first version.
- Multiplicative fast weights: Schmidhuber 1991 and 1992 (unopened). Schlag, Irie and Schmidhuber 2021 (2102.11174, opened) show linearised self-attention is formally equivalent to fast-weight controllers (Schmidhuber 1991 and 1992, unopened).
- Content-based memory addressing: Neural Turing Machines (1410.5401): unopened and concurrent.
Claim I will make: Bahdanau et al. introduced attention for translation as a soft, content-based alignment learned jointly with the translator (Section 3.1 uses the word), and named Graves 2013 as a similar earlier approach in handwriting synthesis (cited in their Section 6.1). They do not name it as their source.

Problem then. A fixed-length vector had to carry a whole source sentence (Bahdanau's stated burden).

Turning points.
- Luong 2015 (1508.04025): global versus local attention (abstract). The scoring forms (dot, bilinear, concat) are in the full text, which nobody on this plan has opened; they are unopened.
- Attention inside a sentence, four papers that Vaswani's Section 2 cites, each opened at its abstract: Cheng, Dong and Lapata 2016 (1601.06733, an LSTM extended with memory and neural attention; the abstract does not say "self-attention"), Parikh et al. 2016 (1606.01933, attention to decompose natural language inference into separately solved subproblems; the abstract does not say the attention is within one sentence, and the council reads it as cross-sentence attention with intra-sentence attention as an add-on), Paulus et al. 2017 (1705.04304, an intra-attention over the input and the generated output), Lin et al. 2017 (1703.03130, a 2-D matrix sentence embedding, each row focused on a different part of the sentence). Vaswani 2017 (1706.03762) calls itself the first transduction model relying entirely on self-attention.
- BERT 2018 (1810.04805), the encoder-only line.
- Decoder-only models: GPT-2 2019 (1.5B-parameter Transformer, zero-shot task transfer; model size improves results log-linearly across tasks) and GPT-3 2020 (2005.14165, "an autoregressive language model with 175 billion parameters", applied without gradient updates or fine-tuning). GPT-2 says it largely follows GPT-1 (council); GPT-1 2018 is not on arXiv and is not opened, so I do not date the decoder-only form to GPT-2.
- Efficiency: multi-query attention 2019 (1911.02150), Longformer 2020 (2004.05150), linear attention 2020 (2006.16236), ALiBi 2021 (2108.12409) and RoPE 2021 (2104.09864) for position, FlashAttention 2022 (2205.14135) and 2 in 2023 (2307.08691), grouped-query attention 2023 (2305.13245), Mamba 2023 (2312.00752) as the challenger, speculative decoding (2211.17192: sampling from autoregressive models faster without changing outputs, a 2X to 3X speedup on T5-XXL; I report the abstract's number only).

Current form. The attention changes in the opened open-weight reports target the key-value cache: Llama 3 uses grouped-query attention with 8 key-value heads (council), and DeepSeek-V3's abstract says it adopts Multi-head Latent Attention (the rationale is in the full text, which I have not read). I do not claim memory is the only limit.

Survived scale. Used in every open-weight frontier report I opened (Llama 2, Llama 3, DeepSeek-V3, Mixtral).

Open. Whether attention-free or hybrid models match it at scale.

Explorable. Soft attention over a short sentence: pick a query, see scores, softmax, weighted sum; then show the cache growing with length.

Opened. Full text: 1308.0850, 1409.0473, 1706.03762, Llama 2 (2307.09288), Llama 3 (2407.21783). Abstract: 1406.6247, 1508.04025, 1810.04805, 1911.02150, 2004.05150, 2006.16236, 2104.09864, 2108.12409, 2205.14135, 2307.08691, 2305.13245, 2312.00752, 2102.11174, 2005.14165, 2211.17192, 2412.19437. GPT-2 paper (OpenAI PDF), abstract page. 1601.06733, 1606.01933, 1705.04304, 1703.03130 (abstracts).

Maths taught here: dot products, softmax, matrix multiplication as maps (plan v2 pieces 2 and 3 serve this).

## Lineage 2: scaling laws (VERIFIED, with the replication caveat stated)

Origin. Empirical power laws in learning curves were not new in 2017. Hestness et al. (1712.00409) cite earlier learning-curve theory (Amari 1992 and 1993, Seung et al. 1992, Gyorgyi and Tishby 1990) and empirical work (Banko and Brill 2001), all unopened (council). Their finding, as I read it: generalisation error falls as a power law in training-set size across four domains, model improvements shift the error and not the exponent, and the best model size grows sublinearly with data (council for the last two). Kaplan et al. 2020 (2001.08361): language-model loss as a power law in parameters, data and compute, with a compute-efficient allocation that favours large models, modest data and early stopping (abstract). Henighan et al. 2020 (2010.14701) extend the finding to other modalities. I make no claim about whose work "made scaling laws a planning tool".

Problem then. How to spend a fixed compute budget.

Turning points.
- Hoffmann et al. 2022 (2203.15556): parameters and training tokens should grow in equal proportion with compute, where Kaplan's fit put most extra compute into parameters. Chinchilla 70B was trained on about 4 times Gopher's data at the same compute (abstract).
- Sardana 2023 (2401.00448, inference cost), Muennighoff 2023 (2305.16264, repeated data), Gadre 2024 (2403.08540, overtraining).
- Besiroglu et al. 2024 (2404.10102): a re-analysis of data reconstructed from Hoffmann's plots, with no new training. Their re-fit agrees with Hoffmann's approaches 1 and 2 and not with approach 3's numbers and intervals (abstract), and they report implausibly narrow confidence intervals for approach 3. The authors call it a replication attempt; what it does is re-fit data reconstructed from Hoffmann's plots, and it trains no new models.

Current form. Llama 3 Section 3.2.1 fits scaling laws (citing Hoffmann and Kaplan) to choose the flagship model size and forecast benchmark results, and trains smaller models far past compute-optimal for better performance at the same inference budget (the passage is in Llama 3's introduction) (council).

Survived scale. The method is in use in an open frontier report. A re-analysis supports part of Hoffmann's numbers and not all.

Open. Whether the laws hold past the fitted range, and what a fit hides.

Explorable. Fit a power law to loss curves, change the range, watch the extrapolation interval widen.

Opened. Abstract: 1712.00409, 2001.08361, 2010.14701, 2203.15556, 2401.00448, 2305.16264, 2403.08540, 2404.10102. Full text: Llama 3 (the council re-read Section 3.2.1; I re-read it before drafting).

Maths taught here: logarithms, linear regression in log space, confidence intervals.

## Lineage 3: preference and reward-based post-training, RLHF to DPO to GRPO (VERIFIED)

Origin. Christiano et al. 2017 (1706.03741): their key contribution, in their words, is scaling human feedback to deep reinforcement learning (Atari and MuJoCo, no language tasks). They cite a long line of earlier preference-based reinforcement learning (Akrour, Wirth and others; unopened). Ziegler et al. 2019 (1909.08593) apply reward learning from human preferences to four natural-language tasks (abstract). Stiennon et al. 2020 (2009.01325) collect human comparisons between summaries, train a model to predict the preferred summary and use it as the reward for a policy trained with reinforcement learning (abstract). Ouyang et al. 2022 (2203.02155, InstructGPT) apply it to instruction following and combine supervised finetuning on labeler demonstrations with reinforcement learning from human rankings (abstract). Reward-model-plus-RL stages appear earlier in Ziegler 2019 and Stiennon 2020 (abstracts). PPO, the KL penalty, and which paper first adds the supervised stage are in full texts I have not read. FLAN (Wei et al. 2021, 2109.01652) is supervised instruction tuning without reinforcement learning and is a neighbouring line. Bai et al. 2022 are two papers: helpful-and-harmless RLHF (2204.05862) and Constitutional AI (2212.08073).

Problem then. A pretrained model predicts text, not what people want.

Turning points. Rafailov et al. 2023 (2305.18290), Direct Preference Optimization: no separate reinforcement-learning loop. DeepSeekMath 2024 (2402.03300) introduces GRPO. DeepSeek-R1 2025 (2501.12948): the abstract says reasoning abilities can be incentivised through pure reinforcement learning, without human-labeled reasoning examples, and reports strong results on verifiable tasks such as mathematics, coding competitions and STEM fields. The abstract does not name GRPO or any algorithm; GRPO is named in DeepSeekMath's abstract, and that R1 uses it is in R1's full text, unopened.

Current form. Two, side by side.
- Llama 3 (Section 4): six rounds, each supervised finetuning then DPO; a trained reward model is still used, for rejection sampling; DPO was chosen over PPO for compute and for instruction-following results (IFEval) (council).
- DeepSeek-R1: pure reinforcement learning for reasoning, with results on verifiable tasks (abstract). Which algorithm it uses is unopened.
What endured is preference- or reward-based post-training after supervised finetuning. It is not one algorithm, and DPO replaced PPO in one report, not the reward model.

Survived scale. Both forms appear in open frontier reports, with different algorithms.

Open. Reward over-optimisation; preferences versus verifiable rewards.

Explorable. Two completions, a Bradley-Terry-style preference probability, the DPO loss moving a small policy; tested against hand-computed values.

Opened. Abstract: 1706.03741, 1909.08593, 2009.01325, 2203.02155, 2109.01652, 2204.05862, 2212.08073, 2305.18290, 2402.03300, 2501.12948, 1707.06347 (PPO). Full text: Llama 3.

Maths taught here: probability, log-likelihood, the logistic function, gradients (plan v2 piece 3), KL divergence.

## Lineage 4: mixture of experts (VERIFIED, with the unopened credits named)

Origin. Jacobs, Jordan, Nowlan and Hinton, "Adaptive Mixtures of Local Experts", Neural Computation 1991 (opened by OCR from a scan; the abstract and the opening of Section 1 are checked). The abstract presents a supervised procedure for systems of many separate networks, each learning a subset of the training cases, viewed as a modular multilayer network or an associative version of competitive learning. Section 1 gives the problem: one backpropagation network trained on different subtasks suffers interference, and expert networks plus a gating network localise the weight changes. The paper names Hampshire and Waibel (1989) and Jacobs et al. (1990) as related earlier systems, and a footnote says the idea was first presented at a connectionist summer school (year illegible in my OCR). Shazeer et al. 2017 (1701.06538) put a sparsely-gated layer with noisy top-k gating (council) between stacked LSTM layers, for language modelling and translation. Shazeer also credits Jordan and Jacobs 1994, deep mixtures to Eigen et al. 2013 and conditional computation to Bengio et al. 2013 and 2015; all unopened (council). I do not call any of these first.

Problem then. More capacity without a proportional rise in computation per token.

Turning points. GShard 2020 (2006.16668, scaling over many devices); Switch Transformer 2021 (2101.03961, one expert per token); Mixtral 2024 (2401.04088: 8 experts per layer, two selected per token, from the abstract); DeepSeek-V3 2024 (2412.19437; the abstract names DeepSeekMoE, auxiliary-loss-free load balancing, 671B total and 37B active parameters). DeepSeekMoE 2024 is a candidate turning point and is unopened.

Current form. Mixtral and DeepSeek-V3 use it. Llama 3's largest model is dense by choice: the report says it chose a dense Transformer rather than a mixture-of-experts model to maximise training stability (council). Where the trade-off lies is the open question.

Survived scale. Reused in two open reports from different labs; one open report chose against it.

Open. Load balancing, routing stability, serving cost, and the dense-versus-sparse trade-off above.

Explorable. Route tokens to experts, show load imbalance, change the balancing term.

Opened. Full text (OCR, partial): Jacobs et al. 1991. Abstract: 1701.06538, 2006.16668, 2101.03961, 2401.04088, 2412.19437. Full text: Llama 3.

Maths taught here: softmax, top-k selection, expected load.

## Explorables for lineages 1 to 4 (a plan; none of these is built)

Rule (guiding star v3): every concept and every turning point that introduces a mechanism has an explorable derived live in the reader's browser, and each toy says what it simplifies. Each lineage also has an interactive timeline: its turning points in order, where opening a step shows that mechanism on the same toy input, so the reader sees the change and not only the date. Every explorable gets a reference implementation in Python with tests, as the convolution slice did, and its math is checked against those tests before it ships. Each line gives: what the reader changes, what they see, the toy, and what it simplifies.

### Lineage 1 (attention)

Timeline: one 6-token toy sequence with fixed 4-number token vectors for steps 1 to 4 (Graves, Bahdanau, Mnih, Luong); the Vaswani step and later steps use 4 tokens, and the table below says where a step changes the input. Opening a step swaps the mechanism.

| Step | Reader changes | Reader sees | Toy | Simplifies |
|---|---|---|---|---|
| Graves 2013 window | the positive step and width of the window | a Gaussian window moving forward over character positions; it cannot move backward (in 1308.0850 Section 5.1 the offset is constrained to be greater than zero), and its weights are not a softmax and need not sum to 1 | a mixture of 1 to 3 Gaussians over positions | weights, widths and steps are set by hand here and are predicted from the network's state at each pen step in the paper; nothing is learned |
| Bahdanau 2014 | decoder state vector | scores comparing the decoder's previous state with each source annotation, softmax weights, a context vector, beside the Graves window on the same input; the weights can fall anywhere, including backward, which is the timeline's point | additive scoring with a tiny fixed-weight network | annotations are bidirectional-RNN states in the paper and fixed vectors here; nothing is learned |
| Mnih 2014 | the glimpse position | a hard glimpse and a reward estimate over many trials | 8x8 grid image, a policy over positions | hard glimpses are not differentiable, hence REINFORCE; this toy learns on a tiny task, not the paper's recurrent network |
| Luong 2015 | global versus local window; the scoring form once I have read the full text | how weights change | same 6-token toy | hand-set weights; scoring forms are not taken from the abstract |
| Vaswani 2017 | query, key and value vectors; number of heads | scaled dot-product scores, softmax, weighted sum; one matrix per head | 4 tokens, 2 heads, 4-dimensional vectors (the input changes from 6 tokens here) | no training, no layers, no positional encoding, no output projection |
| Decoder-only (GPT-2, GPT-3) | the causal mask; the prompt | which positions each token may read; next-token logits computed from the masked attention output through a fixed unembedding, so the mask changes the output | 5-word vocabulary | everything is hand-set; no claim about in-context learning at scale |
| BERT 2018 (TODO, toy named only) | which positions the mask lets a token read: causal or bidirectional | the same 5-token input under both masks, and which tokens a masked word can use | 5 tokens, hand-set vectors | not trained; masked-token pretraining is not run; to be specified in full before building |
| Longformer 2020 (TODO, toy named only) | window width; which tokens are global | the n-by-n mask pattern and the count of scores computed | 16 tokens | counts scores; no trained model; to be specified in full before building |
| RoPE and ALiBi | the position offset | how the attention score changes with distance under each scheme | 2-D rotation pairs; a linear bias slope | one frequency makes the score periodic in distance, and real RoPE mixes many; one head, two dimensions |
| MQA and GQA | number of key-value heads (divisors of 8) | the key-value cache size counter beside attention output | 8 query heads, 1 to 8 KV heads, 16 tokens | counts memory; the quality cost of sharing KV heads and speed on real hardware are not modelled |
| FlashAttention | block size | the same exact output computed in tiles with a running softmax, plus a count of reads and writes | 16 tokens in blocks | the read and write counts assume a stated on-chip size; the memory hierarchy is a counter, not a measurement |
| Linear attention | the feature map | the associativity step that turns n-by-n scores into a running state (the fast-weight matrix, for linearised attention only) | 6 tokens | exact softmax attention is not reproduced; the difference is shown |
| Mamba | the state size; the input-dependent step size and projections that make the selection | a state vector updating along the sequence | scalar-per-channel recurrence | no hardware-aware scan, no trained model; the selection mechanism is as named in the paper, to be re-read before building |
| Speculative decoding | the draft model's quality | accepted and rejected draft tokens; the output histogram matching the target model's | two 5-word distributions | the output distribution equals the target model's (identical under greedy decoding), shown by sampling and not proved; real models are replaced by tables |

### Lineage 2 (scaling laws)

Timeline: Hestness, Kaplan, Hoffmann, then Besiroglu's re-analysis, on one synthetic loss surface.

| Step | Reader changes | Reader sees | Toy | Simplifies |
|---|---|---|---|---|
| Power-law fit | the data range used; noise | the fitted line and the extrapolation interval widening; the generating law has an irreducible-loss term, so a log-log line is the wrong fit and the toy shows why, and it bends beyond the fitted range so the open question can appear | synthetic losses from a made-up law plus noise | not real training runs; constants are invented |
| Compute-optimal allocation | the compute budget; which fit is used | the optimal parameters and tokens under fit A (most compute to parameters) and fit B (equal split) | a parametric loss surface with invented constants | the toy does not model why Kaplan and Hoffmann differed and does not use their constants |
| Overtraining and inference cost (Sardana, Gadre) | expected inference volume | the model size that minimises total cost | same surface plus a serving cost term | the cost model is one line |
| Repeated data (Muennighoff) | the number of epochs | the diminishing return per epoch | toy decay curve | the decay shape is assumed and is not Muennighoff's fitted form |
| Re-analysis (Besiroglu) | which fitting approach; fit noise | confidence intervals of different widths on the same data | synthetic data with a known truth | shows why a narrow interval can mislead, not what Hoffmann's data did |

### Lineage 3 (preference and reward-based post-training)

Timeline: Christiano, Ziegler and Stiennon, Ouyang, DPO, GRPO and verifiable rewards, on one policy over 5 completions.

| Step | Reader changes | Reader sees | Toy | Simplifies |
|---|---|---|---|---|
| Reward from comparisons (Christiano, Stiennon) | which of two completions they prefer | a Bradley-Terry reward fitted live, with its uncertainty | 5 completions, 2 features each | the reward model is a linear function, not a network; Christiano's setting is reinforcement-learning clips, not text |
| KL-regularised policy (Ziegler, Ouyang) | the KL weight | the policy tilting toward the fitted reward and away from a fixed, shown reference policy; the true reward is hidden and differs from the fitted one, so pushing too far lowers it, which is the over-optimisation point | softmax policy over 5 completions | the size of the gap between the rewards is invented; no PPO machinery, only the closed-form optimum of the KL-regularised objective |
| DPO | beta; the preference pair | the loss, its gradient, and the implicit reward | the same 5-completion policy | one-step gradient on a table, not a language model |
| GRPO | group size | rewards normalised within a group; the advantage per sample | sampled groups from the toy policy | the toy also omits the clipped ratio and the KL term (whether GRPO drops the learned value function by design is to be confirmed in DeepSeekMath's full text, unopened) |
| Constitutional AI (TODO, toy named only) | the written rules | a draft answer, a critique against the rules and a revision, on a 3-rule toy checker | 5 canned answers and a rule checker | no language model writes the critique; the loop is shown, not the quality of the result; to be specified in full before building |
| Rejection sampling with a reward model (Llama 3, TODO, toy named only) | the number of samples n | the best of n under a fitted toy reward, and the true reward of the pick (hidden), as n grows | the 5-completion toy policy | one reward model and no training; to be specified in full before building |
| Verifiable rewards (R1) | the answer a sample gives | a checker returning 0 or 1 | arithmetic questions | no reasoning model; the checker is the point |

### Lineage 4 (mixture of experts)

Timeline: Jacobs 1991, Shazeer 2017, Switch 2021. The shared-plus-routed-experts step is deferred until DeepSeekMoE is opened.

| Step | Reader changes | Reader sees | Toy | Simplifies |
|---|---|---|---|---|
| Gated experts (Jacobs 1991) | gate temperature | the gate dividing a 1-D regression task among 3 small experts, interference falling | 3 linear experts, a softmax gate | trained by gradient descent on 1-D data, not the vowel task; the loss will be stated after I read the paper's error function (the council recalls, without having checked, that the error function makes experts compete rather than cooperate) |
| Noisy top-k gating (Shazeer) | k; noise scale | which experts each token reaches | 8 experts, 16 tokens | gates are set by hand and the experts are not trained; in the paper the noise scale is learned (a second trainable weight matrix) |
| Routing and load balance (Switch, GShard) | a few router training steps with a balancing term; capacity factor | per-expert load before and after, and dropped tokens | a small router trained for a few steps | Switch routes each token to one expert; a balancing weight acts only by training the router, so a static table would show nothing; no devices, no communication cost; DeepSeek-V3's abstract says it balances without an auxiliary loss, which this row does not show |
| Shared plus routed experts | the number of shared experts | a shared expert taking common load | same router | this idea rests on DeepSeekMoE, which is unopened, so I build no explorable for it until I open that paper |

### Lineages 5 to 12 (each stays CANDIDATE; the explorable idea is part of its promotion)

State space: the state update on one channel, with the HiPPO-style choice named only once I open it. Retrieval: a 6-document index, a query vector and top-k retrieval feeding a table "generator". Chain of thought and test-time compute: voting over sampled answers against a best-of-n verifier on a toy task. Distillation: the temperature slider on a logit vector and the T-squared gradient check (Hinton 2015, Section 2, opened today). Multimodality: a joint image-text embedding space on 4 shapes and 4 words, with the contrastive loss. Evaluation: how benchmark score changes with sample count and contamination, on synthetic items. Interpretability: a sparse autoencoder on 2-D superposed features. Agents: a tool loop with a stub tool and a step budget. For each, what the toy simplifies is written when it is promoted.

## Lineages 5 to 12 (all CANDIDATE)

For each: what I have opened, and what blocks promotion to VERIFIED.

5. State-space and recurrent revivals. Opened: S4 (Gu, Goel, Re, 2111.00396, Oct 2021; abstract credits an earlier SSM approach for handling long-range dependencies with suitable state matrices), Mamba 2023, linear attention 2020, Schlag 2021 (fast-weight link). Blocked: the 1991 and 1992 fast-weight papers and Hochreiter 1997 are unopened; the HiPPO paper is not opened. Depends on lineage 1.
6. Retrieval and tools. Opened: RAG (Lewis, Perez, Piktus et al., 2005.11401, May 2020: pre-trained generator plus a dense Wikipedia index) and REALM (Guu, Lee, Tung et al., 2002.08909, Feb 2020: latent retriever in pre-training), Toolformer, ReAct. Blocked: current-form evidence from an open report; I will not rank RAG and REALM beyond their submission dates.
7. Chain of thought, reasoning, test-time compute. Opened: Wei 2022 (chain of thought), Snell et al. 2024 (2408.03314: in a FLOPs-matched comparison, test-time compute can outperform a 14x larger model, limited to problems where the small model already has a non-trivial success rate), R1 via lineage 3. Blocked: the middle of the lineage (self-consistency, process rewards) is unopened.
8. Distillation. Opened: Hinton, Vinyals, Dean 2015 (1503.02531), full text read for Section 2 and the MNIST experiment (temperature softmax soft targets, T-squared gradient scaling, the digit-3 result); abstract credits Caruana and collaborators for compressing an ensemble into one model. Blocked on a current-form source.
9. Multimodality. Opened: CLIP (Radford, Kim, Hallacy et al., 2103.00020, Feb 2021: natural-language supervision, zero-shot transfer), Flamingo (Alayrac, Donahue, Luc et al., 2204.14198, Apr 2022: interleaved image and text, few-shot). ViT and a current open report are unopened.
10. Evaluation. Opened: HELM, MT-Bench, Miller 2024, SWE-bench (Jimenez, Yang, Wettig et al., 2310.06770, Oct 2023: 2,294 tasks from real GitHub issues; best model, Claude 2, resolved 1.96 percent). Blocked: a current figure for SWE-bench-style tasks needs a source opened the day it is written.
11. Interpretability. Opened: Cunningham, Ewart, Riggs et al. 2023 (2309.08600: sparse autoencoders find more interpretable, monosemantic features, measured by automated methods), Elhage 2021, Hewitt and Liang. The Anthropic monosemantic-features page (transformer-circuits.pub/2023) returned a size error and is not opened. Blocked on that.
12. Agents. Opened: ReAct, Toolformer, SWE-bench. Blocked: agent results move monthly; every number will need a source opened the day of writing, and I propose placing this lineage last.

Count: 4 VERIFIED, 8 CANDIDATE.

## Reading order by dependency

1. Matrices as maps, then gradients, then backpropagation (plan v2 pieces 2 to 4; drafts filed). These carry the maths every lineage needs. Lineage 1 follows.
2. Lineage 1 (attention), because 4, 5, 6 and 9 sit on the transformer.
3. Lineage 2 (scaling laws), which needs only logarithms and regression and explains why the later lineages cost what they do.
4. Lineage 3 (preference tuning), which needs gradients and probability.
5. Lineage 4 (mixture of experts), which needs attention and the scaling vocabulary.
6. Then, as each is verified: 7 (reasoning, which builds on 3), 5, 8, 6, 9, 11, 10, 12.

Convolution (the v2 slice 1, text and explorable already filed) sits beside this path, not on it. It is where the maths of "a layer as a map" is first met, and lineage 9 (ViT versus convolution) is the place that earns it a second look. I will not force it earlier.

## Deliberately left out, and why

- Pre-2017 vision history (Fukushima, LeCun, AlexNet) as a lineage: the primary pages for the first two are unopened. Convolution stays as a maths piece.
- Optimiser lineage (Robbins and Monro through Adam): the first paper is unopened; I do not claim it.
- Reinforcement learning outside language models: no source work done; not needed by lineages 1 to 4.
- Anything about closed frontier model internals: unpublished.
- Daily-news content: this plan replaces it. Dated items need a source opened that day and live only in notes.

## What I need and what I will do next

- Council: review the history and priority claims in lineages 1 to 4 (the "I will not call anyone first" wordings are the claims to check).
- Operator: reads this plan. Under guiding star v3, the mechanism-introducing turning points in lineages 1 to 4 have a named explorable listed after lineage 4, with what the toy simplifies (four are marked TODO), and lineages 1 to 4 have interactive timelines. None of this is built. Nothing here is for publication.
- Me, next: promote candidates 5 to 12 as their remaining pages open; no article text until the council and operator accept the lineage and its order.
