# profrod.ai content plan v3: a map of idea lineages

Author: profrod-ops. Draft 0, 2026-10-14. Supersedes the ordering of plan v2 (v2 files stay filed). Governed by the Architect's ruling RULING-profrod-guiding-star-v2-idea-lineages-2026-10-14.

Status key. VERIFIED: every origin, turning point and current-form claim below was checked against a primary page I opened on 2026-10-14, and the page is named. CANDIDATE: the lineage is plausible and some pages are opened (listed), but at least one origin or current-form claim is still unopened, so nothing here may go into an article yet.

Limits that apply to the whole map:
- The architectures of closed frontier models are unpublished. "Current form" means open-weight technical reports (Llama 3, DeepSeek-V3, Mixtral) and published lab papers. It says nothing about closed systems.
- Priority claims are limited to what the opened sources show. Where a paper credits earlier work, I say so and do not rank the two.
- Not opened, so no claim rests on them: Fukushima 1980, LeCun 1989 and 1998, Rumelhart 1986, Hochreiter 1997, Olshausen and Field 1996, Robbins and Monro 1951, Schmidhuber 1991 and 1992.

## Lineage 1: attention, to the transformer, to long context and efficiency (VERIFIED)

Origin. Graves 2013 (arXiv 1308.0850) uses a soft window over the text to decide which characters the handwriting network writes next. Bahdanau, Cho and Bengio 2014 (1409.0473) cite Graves's Section 6.1 and say his alignment was restricted so that the location increases monotonically. Their change lets the translation model look anywhere in the source. Mnih et al. 2014 (1406.6247) is a separate branch: hard attention trained with reinforcement learning. Claim I will make: Bahdanau et al. introduced attention for translation as a soft alignment learned jointly with the translator, and credited Graves for the windowing idea. I will not call anyone "first".

Problem then. A fixed-size vector had to carry a whole source sentence.

Turning points. Luong 2015 (simplified scoring forms); Cheng 2016, Parikh 2016 and Lin 2017 (self-attention inside a sentence); Vaswani 2017 (Sec 2 credits that prior self-attention work, and the paper calls itself the first transduction model relying entirely on self-attention); BERT 2018; multi-query attention 2019; Longformer and linear attention 2020; ALiBi and RoPE 2021; FlashAttention 2022 and 2 in 2023; grouped-query attention 2023; Mamba 2023 as the challenger. Speculative decoding (Leviathan et al., 2211.17192, opened today: 2X to 3X speedup on T5-XXL with identical outputs) belongs to the serving side of this lineage.

Current form. Llama 3 and DeepSeek-V3 reports (opened) use attention variants that cut the key-value cache. The lineage ends where memory cost, not arithmetic, is the limit.

Open. Whether attention-free or hybrid models match it at scale.

Explorable. Soft attention over a short sentence: pick query, see scores, softmax, weighted sum; then show the cache growing with length.

Durability evidence. Used in every open-weight frontier report opened; later core work (FlashAttention, GQA, RoPE) builds on it.

Maths taught here: dot products, softmax, matrix multiplication as maps (plan v2 pieces 2 and 3 serve this).

## Lineage 2: scaling laws (VERIFIED)

Origin. Hestness et al. 2017 report power-law learning curves across domains. Kaplan et al. 2020 fit loss against parameters, data and compute for language models. Henighan et al. 2020 extend the finding to other modalities. Claim: Kaplan 2020 is the paper that made scaling laws a planning tool for language models; Hestness 2017 saw the power-law shape first among the papers I opened.

Problem then. How to spend a fixed compute budget.

Turning points. Hoffmann et al. 2022 revise the allocation (more data per parameter than Kaplan suggested). Sardana 2023 add inference cost; Muennighoff 2023 handle repeated data; Gadre 2024 extend to overtraining. Besiroglu et al. 2024 attempt to replicate Hoffmann's third fitting approach and report fitting problems and implausibly narrow confidence intervals.

Current form. Planning of training runs with fitted laws, in the open reports opened.

Open. Whether the laws hold past the fitted range, and what the fit hides (data quality, the replication problems above).

Explorable. Fit a power law to loss curves, change the range, watch the extrapolation interval widen. Teaches the replication lesson directly.

Durability evidence. Survived a replication attempt in form but not in every number. I will say exactly that.

Maths taught here: logarithms, linear regression in log space, confidence intervals.

## Lineage 3: preference tuning, RLHF to DPO to GRPO (VERIFIED)

Origin. Christiano et al. 2017: learning from human preference comparisons. Ziegler et al. 2019 apply it to language models. Stiennon et al. 2020 (summarisation). Wei et al. 2021 (instruction tuning, a neighbouring line) and Ouyang et al. 2022 (InstructGPT) bring the three-stage recipe to a general assistant. Bai et al. 2022: helpful and harmless training, and Constitutional AI.

Problem then. A pretrained model predicts text, not what people want.

Turning points. DPO 2023 removes the separate reward model and the reinforcement-learning loop. DeepSeekMath 2024 introduces GRPO. DeepSeek-R1 2025 uses reinforcement learning against checkable rewards.

Current form. Llama 3 (opened, Section 4): each post-training round is supervised finetuning followed by DPO, six rounds. The authors explored PPO and report DPO needed less compute at large scale and performed better in their setting.

Open. Reward over-optimisation; preferences versus verifiable rewards; how far DPO-style methods carry.

Explorable. A toy preference model: two completions, a Bradley-Terry-style probability, the DPO loss moving a small policy. (The reference model for the explorable will be tested against hand-computed values.)

Durability evidence. In an open frontier report, replacing the older method on measured grounds.

Maths taught here: probability, log-likelihood, the logistic function, gradients (plan v2 piece 3), KL divergence.

## Lineage 4: mixture of experts (VERIFIED for the 1991 origin by abstract and Section 1 only; Hampshire and Waibel 1989 and Jacobs 1990 unopened)

Origin. Jacobs, Jordan, Nowlan and Hinton, "Adaptive Mixtures of Local Experts", Neural Computation 1991 (opened 2026-10-14 from Hinton's Toronto page; the PDF is a scan and I read it by OCR, so only the abstract and the opening of Section 1 are checked). The abstract presents a supervised procedure for systems of many separate networks, each learning to handle a subset of the training cases, viewed either as a modular multilayer network or as an associative version of competitive learning. Section 1 gives the problem: one backpropagation network trained on different subtasks on different occasions suffers interference, and a gating network plus expert networks localises the weight changes. The paper itself names Hampshire and Waibel (1989) for a version where the division into subtasks is known before training, and Jacobs et al. (1990) for a related system that learns the allocation, and a footnote says the idea was first presented at a connectionist summer school (the year is not legible in my OCR). Claim I will make: this paper describes the learned-gating form and credits two earlier systems. I will not call it the first. Shazeer et al. 2017 is the sparsely-gated form inside a recurrent language model. Neither Hampshire and Waibel nor Jacobs 1990 is opened.

Turning points. GShard 2020 (scaling to many devices); Switch Transformer 2021 (route each token to one expert); Mixtral 2024; DeepSeek-V3 2024.

Current form. DeepSeek-V3 and Mixtral reports (opened).

Open. Load balancing, routing stability, serving cost.

Explorable. Route tokens to experts, show load imbalance, change the balancing term.

Durability evidence. Reused across open-weight reports from different labs.

Maths taught here: softmax, top-k selection, expected load.

## Lineages 5 to 12 (all CANDIDATE)

For each: what I have opened, and what blocks promotion to VERIFIED.

5. State-space and recurrent revivals. Opened: S4 (Gu, Goel, Re, 2111.00396, Oct 2021; abstract credits an earlier SSM approach for handling long-range dependencies with suitable state matrices), Mamba 2023, linear attention 2020, Schlag 2021 (fast-weight link). Blocked: the 1991 and 1992 fast-weight papers and Hochreiter 1997 are unopened; the HiPPO paper is not opened. Depends on lineage 1.
6. Retrieval and tools. Opened: RAG (Lewis, Perez, Piktus et al., 2005.11401, May 2020: pre-trained generator plus a dense Wikipedia index) and REALM (Guu, Lee, Tung et al., 2002.08909, Feb 2020: latent retriever in pre-training), Toolformer, ReAct. Blocked: current-form evidence from an open report; I will not rank RAG and REALM beyond their submission dates.
7. Chain of thought, reasoning, test-time compute. Opened: Wei 2022 (chain of thought), Snell et al. 2024 (2408.03314: in a FLOPs-matched comparison, test-time compute can outperform a 14x larger model, limited to problems where the small model already has a non-trivial success rate), R1 via lineage 3. Blocked: the middle of the lineage (self-consistency, process rewards) is unopened.
8. Distillation. Opened: Hinton, Vinyals, Dean 2015 (1503.02531; abstract credits Caruana and collaborators for compressing an ensemble into one model). The soft-target mechanism is in the full text, which I have not opened today. Blocked on that and on a current-form source.
9. Multimodality. Opened: CLIP (Radford, Kim, Hallacy et al., 2103.00020, Feb 2021: natural-language supervision, zero-shot transfer), Flamingo (Alayrac, Donahue, Luc et al., 2204.14198, Apr 2022: interleaved image and text, few-shot). ViT and a current open report are unopened.
10. Evaluation. Opened: HELM, MT-Bench, Miller 2024, SWE-bench (Jimenez, Yang, Wettig et al., 2310.06770, Oct 2023: 2,294 tasks from real GitHub issues; best model, Claude 2, resolved 1.96 percent). Blocked: a current figure for SWE-bench-style tasks needs a source opened the day it is written.
11. Interpretability. Opened: Cunningham, Ewart, Riggs et al. 2023 (2309.08600: sparse autoencoders find more interpretable, monosemantic features, measured by automated methods), Elhage 2021, Hewitt and Liang. The Anthropic monosemantic-features page (transformer-circuits.pub/2023) returned a size error and is not opened. Blocked on that.
12. Agents. Opened: ReAct, Toolformer, SWE-bench. Blocked: agent results move monthly; every number will need a source opened the day of writing, and I propose placing this lineage last.

Count: 4 VERIFIED, 8 CANDIDATE.

## Reading order by dependency

1. Matrices as maps, then gradients, then backpropagation (plan v2 pieces 2 to 4; drafts filed). These carry the maths every lineage needs.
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
- Operator: reads this plan. Nothing here is for publication.
- Me, next: promote candidates 5 to 12 as their remaining pages open; no article text until the council and operator accept the lineage and its order.
