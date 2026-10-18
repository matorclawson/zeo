# Plan v3 addendum: what a researcher who slept through 2020 to now must learn

Author: profrod-ops. Draft 2, 2026-10-14. Draft 2 applies the council's amendments to draft 0 and draft 1 (records zeocouncil/reviews/2026-10-14-profrod-ops-plan-v3-addendum-draft0-7ba0ce7f.md and ...-draft1-0205e6b7.md); the council's re-check of draft 2 is pending. The fork branch name (content-plan-v2-draft0) predates this file's scope. Answers the operator's test (ruling RULING-profrod-plan-v3-accepted-widen-candidates-2026-10-14, sha256 60b1d240): someone fell asleep in 2020 and woke up now and wants to do ML research; what must they learn because it is core to modern ML? Extends plan v3 draft 7 (sha256 bc8ccc48, accepted). Governed by guiding star v3.

## For the operator: read this first

What this is. The Architect's 16 seeds and my own review of them. Each seed either folds into a lineage that already exists, becomes a new lineage (numbered 13 to 22), or is left out. The new lineages follow the same entry shape as lineages 1 to 4: origin and who else laid claim, why the woken-up researcher needs it, the turning points, how open-weight systems use it now (closed systems are unpublished), what is open, the explorables, and the pages I opened to check it.

How to read it. Start with the table of what each seed becomes. VERIFIED means every claim in the entry rests on a page I opened on 2026-10-14 and the entry names it. CANDIDATE means something is missing, and the entry says what. Two new lineages are VERIFIED (13 and 14, with muP not claimed). Three are VERIFIED in part: 16 for the KV cache and PagedAttention, 17 for data curation and deduplication, 19 for weight averaging. Five are CANDIDATE (15, 18, 20, 21 and 22). Seeds folded into lineages 9, 10 and 11 stay CANDIDATE with those lineages. Nothing is built. The council reviewed drafts 0 and 1 and this draft applies its amendments; its re-check of draft 2 is pending.

The test, as guiding star v2 states it: still used in frontier or open-weight systems, built on by later core work, and survived replication and scale. Each VERIFIED entry carries three labelled lines for it, each naming its system or later work, or saying "not shown". One lab's reports (Llama 2 and Llama 3) are not an independent replication, and the entries say so.

No change to the accepted order of lineages 1 to 4. The new lineages sit after lineage 4 or beside the path (see the reading order).

The one question. Do you accept what each seed becomes and where the new lineages sit in the reading order, yes or no? A no, a drop or a reorder is enough.

Limits for the whole addendum. Years are arXiv first-submission years. "Opened" means the abstract page unless it says full text. For open-weight reports I read the page's visible text. Sections 4.2 to 4.3.3 were in the text I read, and I have not checked their synthetic-data material, so I make no claim from it. My read ended inside Section 4.3.4 (Long Context); Sections 4.3.4 onward, Sections 5 to 8, and any material I mark "not read" are not claimed. Earlier work that a paper cites and I did not open is named only as unopened, and a name marked "(council recall)" came from the council's memory and is unchecked.

## What each of the 16 seeds becomes

| Seed | Disposition | Why |
|---|---|---|
| Diffusion and flow matching | NEW lineage 20, CANDIDATE | Needs a current-system source; the origin and turning points are opened. |
| Contrastive and self-supervised pretraining, CLIP | CLIP folds into lineage 9 (multimodality); SimCLR, MAE and DINO become NEW lineage 21, CANDIDATE | CLIP is a joint image-text model; the vision-only line has no current-system evidence yet and may be dropped. |
| Vision transformers | Fold into lineage 9 (CANDIDATE), with the plan v2 convolution slice | ViT's abstract argues convolutional networks are not required, which links it to piece 1. |
| Tokenisation | NEW lineage 13, VERIFIED | Origin, turning points and two open-weight forms are opened. |
| Optimisation and stability at scale | NEW lineage 14, VERIFIED (muP adoption not claimed) | Adam, AdamW, Pre-LN, RMSNorm and two open-weight recipes are opened. |
| Rotary position encodings | Already in lineage 1 (a turning point) | RoPE is a way of encoding position inside attention, so it is a step in lineage 1's timeline and not a lineage of its own; opened with Llama 2 and 3 usage. |
| Hardware-aware attention (FlashAttention) | Already in lineage 1 (a turning point) | It computes the same attention exactly, faster, so it changes the kernel and not the idea; opened as a paper; the Llama 3 text I read does not mention it, so I claim no current-report use. |
| LoRA and quantisation | NEW lineage 15, CANDIDATE | Papers opened; a current open-weight report using them is not opened. |
| Inference at scale | NEW lineage 16, VERIFIED for the KV cache and PagedAttention; speculative decoding's use in a current report is not claimed | Llama 3 uses GQA and PagedAttention. |
| In-context learning | NEW lineage 18, CANDIDATE | The phenomenon is documented; the mechanism is a hypothesis in the opened paper. |
| Synthetic data, data curation and deduplication | Curation and deduplication: NEW lineage 17, VERIFIED; synthetic data: part of 17, CANDIDATE | Llama 3's deduplication and filtering are opened; its synthetic-data section was not read. |
| Reinforcement learning from verifiable rewards | Folds into lineage 3 | It is a reward source inside the same post-training lineage; Tulu 3 names RLVR and R1's abstract is already there. |
| Benchmark contamination and evaluation science | Folds into lineage 10 (CANDIDATE) | Sainz et al. added; Llama 3's contamination section is not read. |
| Model merging | NEW lineage 19, VERIFIED for weight averaging only | Iterate averaging and stochastic weight averaging precede model soups; TIES and Llama 3's averaging are opened. |
| Sparse autoencoders | Already in lineage 11 (CANDIDATE) | Cunningham et al. opened; the Anthropic page was too large to read. |
| World and video models | NEW lineage 22, CANDIDATE, likely left out for now | No current open-weight system opened. |

Additions I made beyond the seeds: none. Candidates I considered and left out are listed at the end.

## Lineage 13: tokenisation (VERIFIED)

Why needed. A model never sees text; it sees tokens, and the choice of tokenizer sets vocabulary size, sequence length, cost and failure modes (digits, rare words, non-English text).

Origin. Sennrich, Haddow and Birch 2015 (1508.07909) apply a segmentation based on the byte pair encoding compression algorithm to neural machine translation, to handle rare and unknown words as smaller units. The compression algorithm itself is earlier and unopened, so I do not date the idea to this paper. Byte-level BPE (GPT-2) and WordPiece (2012) are also part of the history; both are unopened (council recall). Kudo and Richardson 2018 (1808.06226): SentencePiece trains subword models directly from raw sentences, in a language-independent system.

Turning points. BPE for translation 2015; SentencePiece 2018; Llama 2 uses a BPE tokenizer implemented with SentencePiece, splitting numbers into single digits, with a 32k vocabulary (Section 2.2); Llama 3 uses a 128K-token vocabulary, about 100K tiktoken-based tokens plus 28K extra for non-English languages (Section 3.2).

Current form. The two open-weight recipes above.

Still used. Llama 2 (32k BPE through SentencePiece) and Llama 3 (128K tokens, tiktoken-based) in the sections read.

Built on. Llama 2 uses the BPE algorithm through SentencePiece's implementation (Section 2.2); SentencePiece trains subword models directly from raw sentences (Kudo and Richardson 2018).

Survived. The vocabulary grew fourfold between two reports from one lab (Meta) and BPE-style subwords stayed; that is not an independent replication.

Open. What a tokenizer should do for digits and for non-English text; whether tokenizer-free models can match it.

Explorables.
- Live byte-pair merge (the plan v2 piece 8 explorable): the reader steps the merge table over a short text, and sees the token count change. Simplifies: a tiny corpus, no byte fallback, no pre-tokenisation rules.
- Vocabulary size against sequence length: the reader sets vocabulary sizes and sees the same text in more or fewer tokens. Simplifies: merges learned from a few hundred words.

Opened. 1508.07909, 1808.06226 (abstracts); Llama 2 (2307.09288, Section 2.2 as read); Llama 3 (2407.21783, Section 3.2 as read).

Maths taught here: counting, compression.

## Lineage 14: optimisation and stability at scale (VERIFIED, with the muP limit stated)

Why needed. Every model above was trained by one of a few recipes; the woken-up researcher must know why those recipes use AdamW, warmup, a decay schedule and pre-normalisation, and what fails without them.

Origin. Adam: Kingma and Ba 2014 (1412.6980). AdamW: Loshchilov and Hutter 2017 (1711.05101). Plan v2 node 4 already names Robbins and Monro 1951 as the origin of stochastic approximation; it is unopened, so I claim nothing from it.

Turning points.
- Wang et al. 2019 (1906.01787): a deep Transformer can outperform the wider Transformer-Big with proper use of layer normalization (the abstract does not say where it goes). Pre-LN was also used earlier by GPT-2 (council recall; not read by me). Xiong et al. 2020 (2002.04745) analyse it: layer-norm location matters; Post-LN has large expected gradients near the output at initialisation so warmup helps, while Pre-LN has well-behaved gradients at initialisation, which they use to justify removing warmup.
- Zhang and Sennrich 2019 (1910.07467): RMSNorm drops LayerNorm's re-centring, reports comparable performance and 7 to 64 percent less running time.
- Yang and Hu 2020 (2011.14522): the standard and NTK parametrizations do not admit infinite-width limits that learn features, and they classify parametrizations that do (as the abstract reads on my fetch; the abstract does not use the name muP). Yang et al. 2022 (2203.03466): under muP, many optimal hyperparameters stay stable as model size changes, so hyperparameters tuned on a small model transfer.

Current form. Llama 2: pre-normalisation with RMSNorm, AdamW with beta1 0.9, beta2 0.95, a cosine schedule with 2,000 warmup steps decaying to 10 percent of peak (Section 2.2). Llama 3: AdamW, peak learning rate 8e-5, 8,000 warmup steps, cosine decay to 8e-7 over 1.2 million steps (Section 3.4.1). DeepSeek-V3's abstract reports no irrecoverable loss spikes and no rollbacks over the full run.

Still used. Llama 2 and Llama 3, in the sections read.

Built on. AdamW builds on Adam (Loshchilov and Hutter); Xiong et al. analyse layer-norm placement, which Wang et al. also study (placement not stated in their abstract); Yang et al. 2022 build on Yang and Hu 2020.

Survived. The same recipe shape runs from Llama 2 to Llama 3, two reports from one lab (sections read). DeepSeek-V3's abstract reports a stable run but does not name its recipe. I claim nothing about muP in the open-weight reports; the pages I read do not mention it.

Open. How to choose hyperparameters for a new size without a sweep (muP is a proposal); what causes loss spikes.

Explorables.
- Learning rate and warmup on a stretched quadratic (plan v2 piece 5), extended with an Adam update beside plain gradient descent. Simplifies: a 2-D quadratic, no stochastic gradient noise.
- Post-LN against Pre-LN: gradient norm by layer at initialisation, in a toy stack of 12 blocks with random weights. Simplifies: no training; shows the initial gradient pattern only.
- RMSNorm against LayerNorm on one vector, with the operation count. Simplifies: counts operations; wall-clock speed is not modelled.

Opened. 1412.6980, 1711.05101, 1906.01787, 2002.04745, 1910.07467, 2011.14522, 2203.03466, 2412.19437 (abstracts); Llama 2 Section 2.2 and Llama 3 Section 3.4.1 as read.

Maths taught here: gradient descent (plan v2 pieces 3 to 5), moving averages, normalisation.

## Lineage 15: parameter-efficient fine-tuning and quantisation (CANDIDATE)

Why needed. Most research on large models happens on one or a few GPUs, and this is how.

Opened. LoRA, Hu et al. 2021 (2106.09685): freezes the pretrained weights and adds trainable low-rank matrices, 10,000 times fewer trainable parameters than GPT-3 175B fine-tuned with Adam. LLM.int8(), Dettmers et al. 2022 (2208.07339): roughly halves inference memory; a mixed-precision decomposition handles emergent outliers; over 99.9 percent of values multiplied in 8-bit. GPTQ, Frantar et al. 2022 (2210.17323): one-shot weight quantisation using approximate second-order information, to 3 or 4 bits per weight with minimal accuracy loss. QLoRA, Dettmers et al. 2023 (2305.14314): fine-tunes a very large model on one GPU while preserving 16-bit finetuning task performance.

Precursors, opened as abstracts: Houlsby et al. 2019 (1902.00751): adapter modules add only a few trainable parameters per task; Aghajanyan et al. 2020 (2012.13255): fine-tuning works because pretrained models have very low intrinsic dimension, and a low-dimensional reparameterisation can be as effective as the full parameter space. LoRA builds on this line.

Blocking. No open-weight report I opened shows these in use: the Llama 3 text I read does not describe FP8 or int8 inference (its Section 6 was not visible), and DeepSeek-V3's abstract does not mention FP8. Origin of low-rank adaptation priority is unchecked. Promotion needs an opened current-use source.

Explorables (planned). Low-rank update: the reader sets the rank and sees the weight delta approximate a target matrix, with the parameter count. Simplifies: one matrix, SVD as the best rank-r approximation, no training. Quantisation: the reader sets the bit width and sees the rounding error on a weight vector with and without an outlier. Simplifies: round-to-nearest only, no GPTQ second-order correction.

## Lineage 16: inference at scale (VERIFIED for the KV cache and PagedAttention)

Why needed. Serving cost decides what is practical; training is a one-time cost.

Origin and turning points. The cache grows with sequence length, which is why multi-query and grouped-query attention exist (multi-query 2019, 1911.02150; GQA 2023, 2305.13245; in lineage 1). Kwon et al. 2023 (2309.06180): fragmentation and duplication in KV cache memory limit batch size; their vLLM improves throughput 2 to 4 times at the same latency as state-of-the-art systems such as FasterTransformer and Orca (abstract, re-read after my first fetch truncated it). Leviathan et al. 2022 (2211.17192): sampling from autoregressive models faster without changing outputs, a 2X to 3X speedup on T5-XXL. Chen et al. 2023 (2302.01318, speculative sampling on Chinchilla 70B, 2 to 2.5 times) is concurrent and independent; I rank neither. Earlier related work, Stern et al. 2018 and Xia et al. 2022, is unopened (council recall).

Current form. Llama 3 uses grouped-query attention with 8 key-value heads (Section 3.2) and PagedAttention during rejection sampling (Section 4.2.2). I did not find speculative decoding in the Llama 3 text I read, so I do not claim it is used in a current report.

Still used. Llama 3: grouped-query attention and PagedAttention, in the sections read.

Built on. GQA builds on multi-query attention; PagedAttention targets the KV cache that those attention variants shrink.

Survived. Not shown beyond Llama 3's use (one lab); speculative decoding's use in a current report is not shown.

Open. Scheduling and batching under mixed lengths; how far speculative decoding scales.

Explorables. KV cache and paging: the reader sets request lengths and a page size and sees fragmentation against paged allocation. Simplifies: memory counted in whole pages, no GPU. Speculative decoding is in lineage 1's table already.

Opened. 2309.06180, 2211.17192, 2305.13245, 1911.02150 (abstracts); Llama 3 Sections 3.2 and 4.2.2 as read.

## Lineage 17: data curation, deduplication and synthetic data (curation VERIFIED; synthetic data CANDIDATE)

Why needed. Data quality moves results as much as architecture, and it is the least written-down part of the pipeline.

Origin and turning points. Lee et al. 2021 (2107.06499): common datasets have many near-duplicate examples and long repetitive substrings, and over 1 percent of unprompted model output is copied from training data. Penedo et al. 2024 (2406.17557): FineWeb, 15 trillion tokens from 96 Common Crawl snapshots, with documented deduplication and filtering; FineWeb-Edu, 1.3 trillion tokens of educational text filtered from it. Gunasekar et al. 2023 (2306.11644): phi-1, 1.3B parameters, trained on 6B tokens of "textbook quality" web data plus synthetic textbooks and exercises generated with GPT-3.5.

Current form. Llama 3: URL-level, document-level (global MinHash) and line-level deduplication, heuristic filters, and model-based quality classifiers (Section 3.1.1); semantic deduplication with RoBERTa clustering in post-training data (Section 4.2.3).

Still used (curation). Llama 3's deduplication and filtering, in the sections read.

Built on (curation). FineWeb documents deduplication and filtering choices at 15 trillion tokens (abstract).

Survived (curation). Not shown.

Synthetic data. phi-1 is one small-model result. Sections 4.2 to 4.3.3 of Llama 3 were in the text I read, but I have not checked their synthetic-data material, and I make no claim from it; this half stays CANDIDATE.

Open. How much filtering helps beyond what the classifier selects; the effect of synthetic data on model collapse (not opened).

Explorables. Near-duplicate detection: the reader sets a shingle size and threshold on a toy corpus of 12 short documents and sees which pairs cluster by Jaccard similarity. Simplifies: exact Jaccard, not MinHash; the MinHash approximation is shown on a second tab with its error. A filter-threshold explorable on synthetic documents with a quality score. Simplifies: a made-up scorer, to show the trade-off only.

Opened. 2107.06499, 2406.17557, 2306.11644 (abstracts); Llama 3 Sections 3.1.1 and 4.2.3 as read.

## Lineage 18: in-context learning (CANDIDATE)

Why needed. It is what lets one trained model do many tasks from a prompt, and the least understood property.

Origin. GPT-3, Brown et al. 2020 (2005.14165): an autoregressive language model with 175 billion parameters applied without gradient updates or fine-tuning. Elhage et al. 2021 (transformer-circuits.pub, 2021-12-22, opened to the introduction and summary) name induction heads and say they can explain in-context learning in small models. Olsson et al. 2022 (2209.11895): preliminary, indirect evidence that induction heads might be the mechanism for the majority of in-context learning in large transformers, framed as a hypothesis.

Blocking. No source opened on whether the hypothesis held up or where in-context learning stands in a current system. Promotion needs a replication or a current survey of the mechanism.

Explorable (planned). Induction head on a toy sequence: the reader types a repeated pattern (A B ... A) and sees the head attend to the token after the earlier A. Simplifies: a hand-built two-layer circuit, not a trained model; it shows the copying mechanism, not that real models use it.

## Lineage 19: weight averaging and model merging (VERIFIED for weight averaging)

Why needed. It improves models without training and is used in the open recipes.

Origin. Iterate averaging (Polyak and Juditsky 1992, unopened, council recall). Stochastic weight averaging: Izmailov et al. 2018 (1803.05407): simple averaging of multiple points along the trajectory of SGD yields better generalisation than standard training (abstract).

Turning points. Wortsman et al. 2022 (2203.05482): averaging the weights of models fine-tuned with different hyperparameters improves accuracy and robustness without the inference cost of an ensemble. Ilharco et al. 2022 (2212.04089): task vectors, made by subtracting pretrained weights from fine-tuned weights, can be added to improve performance on several tasks at once. Yadav et al. 2023 (2306.01708): existing merging ignores interference between parameters (redundant values and sign disagreements), and TIES-Merging addresses both.

Current form. Llama 3 averages checkpoints during annealing (Polyak averaging, Section 3.4.3) and averages models from runs with different data or hyperparameters at each reward-model, SFT and DPO stage (Section 4.1.5). TIES is not described in the text I read. The text describes averaging only, not merging across architectures.

Still used. Llama 3 (Polyak averaging of checkpoints; averaging across runs at each stage), in the sections read.

Built on. Soups, task arithmetic and TIES each build on weight-space averaging (abstracts).

Survived. Not shown beyond Llama 3's use, one lab.

Open. When merged models stay in one loss basin; whether sign-aware methods matter outside small models.

Explorable. Two toy 1-D loss landscapes with two minima; the reader picks two fine-tuned points and sees the loss along the line between them, with the average marked. Simplifies: one-dimensional loss, no neural network; the basin picture is an analogy.

Opened. 1803.05407, 2203.05482, 2212.04089, 2306.01708 (abstracts); Llama 3 Sections 3.4.3 and 4.1.5 as read.

## Lineage 20: diffusion and flow-matching generative models (CANDIDATE)

Why needed. Image and video generation rest on it, and it connects to score matching and to differential equations the woken-up researcher may not have met.

Origin and turning points, all opened as abstracts. Origin: Sohl-Dickstein et al. 2015 (1503.03585): gradually corrupt a data distribution with a forward diffusion process, then learn a reverse process that restores its structure. Turning points: Ho, Jain and Abbeel 2020 (2006.11239): high quality image synthesis with diffusion probabilistic models. Song et al. 2020 (2011.13456): the reverse-time SDE depends only on the time-dependent gradient field of the perturbed data distribution. Rombach et al. 2021 (2112.10752): apply diffusion in the latent space of pretrained autoencoders. Peebles and Xie 2022 (2212.09748): replace the U-Net with a transformer operating on latent patches. Three flow papers arrive within about a month, and I name no single first, in date order: Liu et al. 2022 (2209.03003, 7 September): rectified flow gives nearly straight flows, high quality with a single Euler step; Albergo and Vanden-Eijnden 2022 (2209.15571, 30 September): a simple quadratic loss for the velocity itself, avoiding backpropagation through ODE solvers; Lipman et al. 2022 (2210.02747, 6 October): flow matching, a simulation-free way to train continuous normalising flows by regressing vector fields of fixed conditional probability paths. Esser et al. 2024 (2403.03206): a transformer text-to-image model trained with rectified flow, reported to outperform established diffusion formulations. Whether its weights are open is not checked here.

Blocking. Durability: the opened evidence shows later core work building on the line (a 2024 paper trains on rectified flow), not use in a deployed or open-weight system I can name from a page I opened. Promotion needs that source.

Explorables (planned). Forward noising and reverse sampling on a 2-D point cloud: the reader sets the number of steps and sees points move from data to noise and back with a hand-built score field. Flow matching on the same cloud: straight-line conditional paths and a learned vector field. Simplifies: a small closed-form or tiny trained field, no images.

## Lineage 21: self-supervised vision pretraining (CANDIDATE, may be dropped)

Opened as abstracts: SimCLR, Chen et al. 2020 (2002.05709, a simple framework for contrastive learning of visual representations); MAE, He et al. 2021 (2111.06377, masked autoencoders are scalable self-supervised learners for vision); DINO, Caron et al. 2021 (2104.14294, self-supervised ViT features contain explicit information about semantic segmentation).

Blocking and the likely call. The durability test asks for use in frontier or open-weight systems; I have no opened source showing it. The woken-up researcher still needs the idea of learning without labels, but if no source shows these in current systems, I fold the idea into lineage 9 and drop this lineage.

Explorable (planned). Contrastive loss on 8 toy points: pull two augmented views together and push others apart, with the temperature slider. Simplifies: 2-D points, no encoder.

## Lineage 22: world and video models (CANDIDATE, likely left out for now)

Precursor, opened as an abstract: Ha and Schmidhuber 2018 (1803.10122): an agent can be trained entirely inside its own hallucinated dream generated by its world model. Opened as abstracts: DreamerV3, Hafner et al. 2023 (2301.04104): learns a world model and outperforms specialised methods across over 150 diverse tasks with one configuration; Genie, Bruce et al. 2024 (2402.15391): described as the first generative interactive environment trained in an unsupervised manner from unlabelled Internet videos. No open-weight system I opened uses either, and the video-generation systems the operator may mean (technical reports without arXiv pages) are unopened. I leave it out of the reading order until a source exists.

## Folded into existing lineages: the additions

- Lineage 3 (preference and reward-based post-training): Tulu 3, Lambert et al. 2024 (2411.15124), introduces Reinforcement Learning with Verifiable Rewards (RLVR) alongside supervised finetuning and DPO. Add a turning point and an explorable row: the verifiable-reward checker already in the timeline (R1 row), with RLVR as the name. Simplifies as before.
- Lineage 10 (evaluation): Sainz et al. 2023 (2310.18018): the worst contamination is training on the test split of a benchmark, and its extent is unknown, so measure it for each benchmark. Llama 3's contamination analysis is not in the text I read.
- Lineage 9 (multimodality): CLIP 2021 (2103.00020, zero-shot transfer from natural-language supervision), ViT 2020 (2010.11929, a standard transformer on image patches can perform very well on image classification, best when pre-trained on large datasets), Flamingo 2022 (2204.14198). Llama 3's vision adapter is a series of cross-attention layers that feed image-encoder representations into the language model (Section 2 summary, as read). The ViT paper's claim connects it to plan v2 piece 1 (convolution): the convolution slice stays where it is, and lineage 9 is where it is revisited.
- Lineage 11 (interpretability): Cunningham et al. 2023 (2309.08600): sparse autoencoders find sets of sparsely activating features that are more interpretable and monosemantic. Unchanged.

## Reading order

Items 1 to 5 are draft 7's items 1 to 5, word for word (item 4 adds ", now including RLVR"). The new lineages are placed in item 6 and after it.

1. Matrices as maps, then gradients, then backpropagation (plan v2 pieces 2 to 4; drafts filed). These carry the maths every lineage needs. Lineage 1 follows.
2. Lineage 1 (attention), because 4, 5, 6 and 9 sit on the transformer.
3. Lineage 2 (scaling laws), which needs only logarithms and regression and explains why the later lineages cost what they do.
4. Lineage 3 (preference tuning, now including RLVR), which needs gradients and probability.
5. Lineage 4 (mixture of experts), which needs attention and the scaling vocabulary.
6. Beside or after 1 to 5, once each is reviewed: lineage 13 (tokenisation) is read with plan v2 piece 8 (embeddings and tokenisation); lineage 14 (optimisation and stability) after lineage 4, extending plan v2 piece 5 (gradient descent); lineage 16 (inference at scale) after lineage 1; lineage 17 (data curation) beside lineage 2; lineage 19 (weight averaging) after lineage 3.
7. Then, as each is verified: 7 (reasoning, which builds on 3), 5, 8, 6, 9, 11, 10, 12, with 15, 18, 20 and 21 placed after the lineage each builds on (15 after 14, 18 after 1 and 11, 20 after 9, 21 after 9).
8. Lineage 22 only after a source exists.

## Left out, and why

- Mixed-precision training, parallelism and checkpointing (plan v1 notes): the primary pages are unopened; they belong in a later hardware lineage after lineage 14.
- Retrieval-augmented generation and agents stay in lineages 6 and 12 (CANDIDATE); no change.
- Game-playing reinforcement learning (AlphaGo, AlphaZero): not opened, and not needed by lineages 1 to 4.
- Video-generation technical reports without arXiv pages: not opened.
- Lineage 21 (self-supervised vision): held, because no opened source shows it in a current system; it may be folded into lineage 9.
- Lineage 22 (world and video models): held, for the same reason.
- Closed frontier model internals: unpublished.

## What I need and what I do next

- Council: history and priority claims for lineages 13, 14, 16, 17 and 19 (VERIFIED), and the durability wording for 15, 18, 20, 21, 22 (CANDIDATE).
- Operator: what each seed becomes, and where the new lineages sit in the reading order.
- Me: open the missing current-use sources named per entry, and open Llama 3 Section 6 (FP8 inference) for lineage 15 and an open-weight source for lineage 20.
