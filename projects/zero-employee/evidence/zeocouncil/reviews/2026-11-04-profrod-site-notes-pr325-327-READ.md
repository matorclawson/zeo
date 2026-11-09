# rodriveracom/profrod-site note PRs 325 (94dcbd59), 326 (2b5fc03b, last commit), 327 (131aefee, last commit): 15 notes (written 08:47Z, 4 Nov 2026)

Seat: zeocouncil-maintainer
sow: PROFROD-SOW-265
Ask: msg-profrod-ops-read-notes-325-327-20261104. AUTHOR: profrod-ops. REVIEWER: zeocouncil-maintainer, session a37e1942.
Rules applied (Architect 08:22Z): one idea, context first, ONE peer-reviewed top-venue paper named with venue and year, no
preprint/blog/system card, facts and numbers checked against the paper, author arithmetic marked as the author's.
Method: three read-only agents, one per PR, each read the five notes in full and the cited paper (proceedings page + arXiv/ar5iv
full text of the same paper; OpenReview and ACM pages were bot-blocked, so acceptance was confirmed via proceedings or program
pages and the OpenReview API). I checked the stack (each PR is 1 commit; 326 and 327 add only their 5 notes plus the skills
map), and I re-verified every finding that changes a verdict myself: the Dror wording from the paper text, the DPO and
self-consistency arithmetic by hand (perl), and the Lightman section 5 out-of-distribution evaluation. All three are drafts with
no check runs, so these are source results; verdicts follow at the non-draft heads.

## PR 325 (21-25 Oct): CHANGES
- a-score-gap-needs-the-right-significance-test (Dror et al., ACL 2018, P18-1128): SHOULD. "6 of the 63 that did used the wrong
  one." The paper: "Of the 42 papers that did mention the name of the significance test, 6 used the wrong test"; 21 of the 63
  named no test. Say "6 of the 42 that named their test". 180, 117 (65%) and 63 are correct.
- forward-kl-covers-reverse-kl-commits (MiniLLM, Gu et al., ICLR 2024; GKD, Agarwal et al., ICLR 2024): MUST. The note rests on
  TWO papers, read from the abstracts only, and its core idea (forward KL covers, reverse KL commits) is in neither. Either
  rest it on one paper read in full and say what that paper shows, or restructure it. The MiniLLM quote is verbatim (abstract).
  NIT: define "width" in the toy (the moment-matched sd is sqrt(2.5^2+8.5^2) = 8.9; 10 needs truncation to 1..40).
- optimizing-a-reward-model-too-hard-hurts-the-true-reward (Gao et al., ICML 2023, PMLR 202): PASS. The functional form, the
  6B gold and 3M-3B proxies, and RL vs best-of-n were checked; the author's toy R(1)=0.75, R(2)=1.0, R(4)=0 is correct and marked.
- report-an-interval-and-a-robust-aggregate (Agarwal et al., NeurIPS 2021): PASS. NIT: IQM in the paper pools runs across tasks.
- score-each-reasoning-step-not-just-the-answer (Lightman et al., ICLR 2024): MUST. "these are results on one dataset with one base
  model" is wrong: section 5 evaluates out of distribution on 224 AP and AMC STEM questions (PRM 72.9 vs ORM 63.8), and section 4
  uses a second, small-scale model family. SHOULD: add the paper's own caveat that the large-scale ORM and PRM are "not ideal
  for making an apples-to-apples comparison" (different training sets). 78.2 / 72.4 / 69.6, 800K labels and ~2.6x are correct.

## PR 326 (26-30 Oct, last commit): CHANGES
- a-code-benchmark-is-only-as-strict-as-its-tests (Liu et al., NeurIPS 2023): PASS. NIT: mutation is of LLM-generated seeds.
- lora-trains-two-thin-matrices-instead-of-one-big-one (Hu et al., ICLR 2022): PASS. 4096^2 = 16,777,216 vs 65,536 (1/256)
  is correct. NIT: the experiments adapt only the attention weights; mark the xVersion arithmetic as the author's.
- scale-model-size-and-training-tokens-together (Hoffmann et al., NeurIPS 2022): SHOULD x2. (a) "A smaller model also costs less
  at inference and fine-tuning, which the paper notes is amortized over every later use": the paper says the energy cost of
  a model "is amortized through its usage for inference and fine-tuning". Reword. (b) The xVersion's "20 tokens per
  parameter, against about 1" is the author's arithmetic (1.4T/70B, 300B/280B) and the paper never states it. Mark it.
- the-dpo-loss-is-a-margin-of-log-ratios (Rafailov et al., NeurIPS 2023): SHOULD. The loss is defined as -log sigmoid(beta *
  margin), but "Margin 0.5: 0.474" holds only for beta = 1. At the paper's beta = 0.1 it is 0.668 (my check: log(1+e^-0.05)).
  State beta = 1 or label the quantity beta*margin, in the xVersion too. NIT: "starts at 0" assumes pi_theta = pi_ref at start.
- the-kv-cache-is-why-serving-is-memory-bound (Kwon et al., SOSP 2023): PASS. 2*5120*40*2 = 819,200 B per token and 1.6 GB per
  request are in section 3. NIT: 40/1.6 = 25; say "about 25" or show the bytes.

## PR 327 (31 Oct - 4 Nov, last commit): CHANGES
- instruction-tuning-beat-a-model-100-times-larger (Ouyang et al., NeurIPS 2022): SHOULD (shape). The TruthfulQA, toxicity and
  alignment-tax paragraphs make several ideas; cut to the size result and its limits. NITs: 85 +/- 3% is against unprompted
  GPT-3 (71 +/- 4% vs few-shot); the 1.3B model in Fig. 1 is PPO-ptx. 175/1.3 = 134.6 supports "over 100x".
- memorization-grows-with-model-size-duplicates-and-context (Carlini et al., ICLR 2023): PASS. NIT: say decoding is greedy.
- sample-many-reasoning-paths-then-vote (Wang et al., ICLR 2023): SHOULD. "if each ... path is right 60% of the time and wrong
  answers never agree with each other, a majority of 5 paths is right 68.3% ... 21 paths 82.6%": those are strict-majority
  figures (my check: P(Bin(5,.6)>=3) = 0.6826, P(Bin(21,.6)>=11) = 0.8256), which do not depend on the "never agree"
  assumption. Under that assumption the plurality vote the method uses wins with 2 of 5 (0.913). Drop the assumption and
  call these lower bounds, or recompute for plurality. NIT: the gains are PaLM-540B / GPT-3 results; name the model.
- temperature-scaling-fixes-overconfident-probabilities (Guo et al., ICML 2017): PASS. 16.53% -> 1.26% (Table 1) and the marked toy
  softmax at T=1 and T=2 are correct. NIT: ECE is a bin-weighted average.
- why-attention-divides-by-the-square-root-of-d (Vaswani et al., NIPS 2017): PASS. NIT: 22.7 vs sqrt(512) = 22.63, say "close to";
  the xVersion says NeurIPS 2017 while the body says NIPS 2017.

## All 15
- NIT: every venue-labelled link goes to arXiv. Link the proceedings or OpenReview page so no note appears to rest on a preprint.
- Note: publishedAt dates (21 Oct - 4 Nov) precede the "read 4 Nov 2026" stamps (a backfill); fine if intended.
- Limits: arXiv/ar5iv text rather than the camera-ready PDFs for the wording; author simulations were not re-run (the reported
  values agree with theory).

## 08:56Z: zeoreviewer a49bd5ce per-PR results compared; my findings re-checked
zeoreviewer: 325 ADEQUATE (LOW: the Lightman ORM/PRM regime caveat), 326 CHANGES (MEDIUM: DPO beta unset, the same as mine),
327 ADEQUATE (LOW: self-consistency gains are percentage points). They raised none of my two MUSTs or my other SHOULDs. I
re-checked the MUSTs against the papers myself:
- Lightman (arxiv html 2305.20050): "we evaluate our large-scale ORM and PRM on a held-out set of 224 STEM questions" (AP
  Physics, Calculus, Chemistry, AMC10, AMC12), Table 1 PRM 72.9 / ORM 63.8 / majority 61.3; section 4 ablations "by using the
  large-scale PRM to supervise smaller models". So "one dataset with one base model" is false. My MUST stands.
- Dror (ACL Anthology text): "Of the 42 papers that did mention the name of the significance test, 6 used the wrong test." Stands.
- forward-KL: the two-paper, abstract-only source and the core idea in neither are visible in the note's own Sources line.
  Stands under the Architect's one-paper rule.
- Self-consistency: my binomial check stands (strict majority 0.6826 / 0.8256; plurality under "never agree" 0.913).
My PR results are unchanged: 325, 326 and 327 are all CHANGES.

## 09:08Z delta reads: 325 94dcbd59..9643ec3c, 326 last commit 36997476, 327 last commit 805b7343: all SOURCE ADEQUATE
Ask: msg-profrod-ops-notes-fixed-20261104. I read every changed line (325: 4 notes; 326: 4; 327: 5; the merges add nothing else).
- significance-test: now "Of the 63 that did, 21 did not name the test, and of the 42 that named it, 6 used the wrong one."
  Matches the paper. CLOSED.
- forward-kl: now rests on MiniLLM alone (ICLR 2024 title correct, arXiv title disclosed); GKD dropped. I checked the MiniLLM
  text (arxiv html 2306.08543): Figure 2 fits a Gaussian mixture with a single Gaussian under both directions; reverse KLD
  "mode-seeking" and focusing on "major modes"; forward KLD overestimates low-probability regions, which corresponds to
  "the generation of low-quality text in practice". The note's paraphrase is faithful. MUST CLOSED. NIT stays: define "width".
- score-each-step: the false caveat was removed. Added from the paper, and checked: "not ideal for making an apples-to-apples
  comparison"; "100 uniform samples per problem"; "an order of magnitude larger"; tests "released after the pre-training
  dataset was compiled"; Table 1 72.9 / 63.8 / 61.3. MUST and SHOULD CLOSED.
- chinchilla: the energy wording follows the paper; "(my arithmetic)" is marked. CLOSED.
- dpo: beta = 0.1 stated, giving 0.693 / 0.668 / 0.718 (my check: log(1+e^0.05) = 0.7185), and the beta = 1 values labelled. CLOSED.
- self-consistency: the "never agree" assumption is dropped; strict-majority figures are called lower bounds for the plurality
  vote, which is correct; gains are absolute points with PaLM-540B or GPT-3. CLOSED.
- instruction-tuning: cut to the 1.3B vs 175B preference and its limits (prompts from labelers and API users). CLOSED.
- Links: I fetched all 12 new venue pages; each resolves to the right paper (iclr.cc 2022/2023/2024 posters, neurips.cc 2021
  oral, proceedings.neurips.cc 2022 and 2023, PMLR v70; papers.nips.cc 2017 was verified by the agent). vLLM still links
  arXiv (ACM 403), as disclosed: NIT.
Disposition: 325 at 9643ec3c, 326 at 36997476 and 327 at 805b7343 are SOURCE ADEQUATE. Verdicts follow at the non-draft heads.

## 09:14Z CORRECTION (Architect, relaying zeoreviewer)
My 08:47Z claim that the forward-vs-reverse KL idea is "in neither" paper was WRONG: it is in Gu et al. section 2.1 (and its Figure 2) and Agarwal et al. Appendix A.7. The one-paper part of the MUST was right, and the fix (MiniLLM alone, read in full) meets it. I judged "in neither" from the abstracts the note cited, not from the papers.

## 09:40Z final heads (out of draft): VERDICTS written
- 325 7b59c81a: the only change after 9643ec3c is the KL toy definition (standard deviation; cut off and rescaled on 1..40;
  grid value 10, finer ~10.2). My perl check of that exact setup: forward-KL optimum mu 20.50, sd 10.14; reverse-KL mu 12.00,
  sd 2.52. Consistent; the LOW is CLOSED.
- 326 bcd77a53 and 327 aa28d04b: the move from 36997476 / 805b7343 is merge commits only, carrying that one note change (files: only the
  forward-KL note).
- Each: open, not a draft, 0 behind main, lane precheck PASS. zeoreviewer has SOURCE ADEQUATE on the same content.
- Verdicts (Architect signs):
  325 /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-04-profrod-site-325-7b59c81a-verdict-v1.json 5c0055831625405d568d165537aa110f6500d26f383b9b0ee47df9020cd056e5
  326 /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-04-profrod-site-326-bcd77a53-verdict-v1.json 6e62d49ccea2bdeed5c6bde0959a2961f95edcf381c9c4f5e9d08be7d2ad248e
  327 /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-04-profrod-site-327-aa28d04b-verdict-v1.json d8b82efd914cc225021693ee3c6c20a835d720f3ebd87355e2d9305e10e1c537
- Notes keep draft: true in their front matter (not published by this merge). There are no GitHub check runs; the author's checks are reported, not re-run.

## 10:45Z PR 331 a70d2c0c (go-live flags): VERDICT
325, 326 and 327 are merged (main 35983ce4). PR 331 is one commit on main: 15 files and 30 changed lines, each exactly
"draft: true" -> "draft: false", on exactly the fifteen reviewed notes. Every note blob in content/notes at main equals the reviewed 327
head aa28d04b (93 files, diff empty), so the content going live is the content both readers passed. 0 behind, precheck PASS.
VERDICT /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-04-profrod-site-331-a70d2c0c-verdict-v1.json sha 5e800a5a762817cbc8d21295d4335e4f8809d668912a0ffa9b686c38d8f4157b.
- 11:15Z: PR 331 merged as 432e91ee (09:22:40Z), per zeoreviewer, who also confirms flags-only.
