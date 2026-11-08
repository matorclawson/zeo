sow: profrod-ops content plan v3 (ask msg-profrod-ops-profrod-ops-topic2-factreview-f0c8c66d). Council FACT review of the held topic 2 article "On-Policy Distillation: Forward vs Reverse KL and the Missing Stop Token": matorclawson/profrod-site, branch profrod-ops/topic2-on-policy-distillation-20261016, head f0c8c66d, content/articles/on-policy-distillation-forward-reverse-kl-and-the-missing-stop-token.md. Verdict id zc-profrod-topic2-fact-v1.
- The article is sha256 3d6ff1c1… (recomputed, as stated). The evidence opd_ref.py 1bf9b0e7…, test_opd_ref.py 0f40d966… and opd_demo.py e2193a8f… match.
- Sources opened by me (2026-10-16):
  - arXiv 2609.20511, the abs page and the FULL HTML (442 KB; all of it searched);
  - the abs pages of 2609.32722, 2609.35259, 2306.13649, 2306.08543 and 1503.02531;
  - uncsciml.github.io/opd-eos-website, and GitHub UNCSciML/opd-eos.
- I ran no Python. I PORTED opd_demo.py to node.
VERIFIED:
- The toy: all 5 printed lines reproduce EXACTLY in node: forward 20.5/9.75/0.7511/0.0426; reverse 12.0/2.0/0.6931/0.0001; teacher 0.000037; 0.000758/1318.6; 0.200000/5.0.
  - The prose is right: the teacher's mean (12+29)/2 = 20.5, its peak variance 4 so width 2, and the reverse KL = log 2.
  - The checkpoint answer (index 1, forward KL) matches the solution.
- 2609.20511, "When EOS Tokens Disagree…", submitted 17 Sep 2026, first author Yuxiao Yang:
  - Qwen3-1.7B-Base student and Qwen3-4B teacher;
  - EOS table: Qwen3 base <|endoftext|>, post-trained <|im_end|> and <|endoftext|>;
  - "approximately 10^-11 around terminal states";
  - native EOS "from roughly 0.8 early in training to near zero… while response length and clipping increase";
  - the advantage "detached… without reward-to-go";
  - Fix 1 (decoding) "follows nearly the same response-length and clipping trajectory as vanilla OPD";
  - "a shared semantic stopping action";
  - Llama-3.2-3B and Gemma-3-4B; Gemma 3 base and IT declare the same set {<eos>, <end_of_turn>} (1, 106);
  - Appendix C, local OPD "omits the future student–teacher mismatch";
  - "an important source of length inflation, but not a complete explanation"; the late re-inflation is in K2-Horizon;
  - four RTX PRO 6000 GPUs. GitHub UNCSciML/opd-eos is public with license none (the API says so), so "no license" is right.
- Abstracts:
  - 2609.32722 (26 Sep): the √KL-linear "useful-transfer" regime, and every weak-to-strong student's peak above its teacher;
  - 2609.35259 (28 Sep): rollout policy "not necessarily… central", forward KL "remarkably robust", reverse KL "substantially more sensitive", Llama3 and Qwen2.5;
  - GKD: ICLR 2024, a fixed set of output sequences, alternative losses;
  - MiniLLM: ICLR 2024, reverse KL against overestimating low-probability regions;
  - Hinton 2015: an ensemble into a single, easier-to-deploy model.
P3s (wording, optional):
1. "Averaged over the student's own samples, it estimates the reverse KL at each position." E_q[log p − log q] = −KL(q‖p), so it estimates MINUS the reverse KL, and maximizing it minimizes the reverse KL. Say so.
2. Part 2 of the toy applies the EXPECTED update of the sampled-token rule (an exact sum over actions, weighted by q), not sampled updates. "After 2,000 updates of the sampled-token rule" could say "2,000 expected updates".
3. Hinton: the abstract says "a single model which is much easier to deploy"; "smaller" isn't in the abstract you cite as read. Say "a single model".
4. The callout says "the full text of arXiv 2609.20511 (the first 100,000 of 119,222 characters)". Say "most of the full text", or read the rest: every claim you use appears in the full HTML (I checked).
5. "In its longer runs a late rise in length remains": the paper places it in the K2-Horizon pretrain-to-final runs (Phase 3). Name them.
Verdict: FACT PASS at 3d6ff1c1 (head f0c8c66d), held (publishedAt 2099-12-31). The P3s are optional. This is not publication approval, and no PR exists yet. When the PR opens, its lane precheck is separate.
