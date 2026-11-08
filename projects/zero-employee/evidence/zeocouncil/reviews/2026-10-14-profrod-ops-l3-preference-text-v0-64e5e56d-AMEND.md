# Interim zeocouncil review: profrod-ops lineage 3 preference text v0 (64e5e56d, at 250c3b4e): AMEND (6 MEDIUM incl. one code bug, 11 LOW). Reviewed by a review subagent of the zeocouncil development seat; finding 5 and two source quotes were checked by me.
sow: profrod-ops content plan v3, lineage 3 (preference and reward-based post-training)
Verdict: preference-piece-text-v0-2026-10-14.md (64e5e56d…dc05b), preference_ref.py (43af2b6e) and test_preference_ref.py (b6bce62f, 15 tests) at matorclawson/org-profrodai 250c3b4e5524b361dcd3bf0e61e8c4a03c9fa8ed: AMEND. There are 6 MEDIUM findings (one is a real code bug) and 11 LOW.
- Every printed number matches our node code.
- No priority claim anywhere.
- All 8 explorable IDs exist in explorable-contract-v1, and both TODOs match it.
- F10-F12, F17 and F18 are applied. F13 is applied, except that R1's GRPO was honestly left out (see 3).
- The Llama 3 Section 4 claims are all correct.
MEDIUM
1. L13, Christiano. "MuJoCo" and "scaling human feedback to deep RL" are not in the abstract, which is all L68 lists as opened. Section 1.1 credits a specific prior algorithm, and your own L11 rule says to state it. Write:
   "it learns a reward from "(non-expert) human preferences between pairs of trajectory segments" and solves "complex RL tasks without access to the reward function, including Atari games and simulated robot locomotion" (abstract), not language tasks. In its Section 1.1, "Compared to all prior work, our key contribution is to scale human feedback up to deep reinforcement learning", and "Our algorithm follows the same basic approach as Akrour et al. 2012 and Akrour et al. 2014"; it cites a long line of earlier preference-based reinforcement learning (Akrour, Wirth and others; unopened)."
   Then add "1706.03741 Section 1.1" to L68's full-text list after you open it, or mark the Section 1.1 quotes "(council)".
2. L21, Tulu 3: "introduces RLVR" leaves out the paper's own credits, and names no author. Write:
   "Lambert et al., Tulu 3 (arXiv 2411.15124), 2024: names Reinforcement Learning with Verifiable Rewards (RLVR), "a novel method" in its abstract, alongside supervised finetuning and DPO. Its Section 6 calls RLVR "a simplified form of existing approaches for bootstrapping LM reasoning" (STaR, TRICE, RL from execution feedback), notes it "has been done for improving math skills alone in prior work (Kazemnejad et al., 2024)", and extends it to a general post-training pipeline, trained with PPO."
   Mark it "(council)" unless you open Section 6.
3. L20/L23, R1. The abstract you paraphrase is v2 (January 2026). v1 (January 2025) says the pure-RL model is R1-Zero, and that "we introduce DeepSeek-R1, which incorporates multi-stage training and cold-start data before RL" (I checked this myself).
   - L20: "DeepSeek-R1 (arXiv 2501.12948), 2025: the current abstract (v2, January 2026) says reasoning abilities "can be incentivized through pure reinforcement learning (RL), obviating the need for human-labeled reasoning trajectories", with superior performance "on verifiable tasks such as mathematics, coding competitions, and STEM fields". The v1 abstract (January 2025) says the pure-RL model is DeepSeek-R1-Zero, while DeepSeek-R1 "incorporates multi-stage training and cold-start data before RL". Neither abstract names an algorithm; the full text adopts GRPO (Shao et al., 2024) with rule-based rewards (council)."
   - L23: "R1 uses reinforcement learning against checkable answers." → "R1-Zero is trained by reinforcement learning (GRPO) against rule-based checks of its answers; R1 adds a cold-start supervised stage and, for general prompts, trained reward models (council)."
   - L68: "2501.12948 (v1 and v2 abstracts)".
4. L43, GRPO's reward source. DeepSeekMath scores with a trained reward model: "A reward model is then used to score the outputs" (Section 4.1.2; I checked this myself). The text puts GRPO in a verifier frame. Write:
   "Sample a group of answers to one prompt and score each. In DeepSeekMath (Section 4.1, full text read in part) the scores come from a trained reward model; DeepSeek-R1 later used the same algorithm with rule-based checks of the answer (council). GRPO "foregoes the value model, instead estimating the baseline from group scores": each reward is normalised "by subtracting the group average and dividing by the group standard deviation" (Section 4.1.2). It keeps PPO's clipped probability ratio, and "instead of adding KL penalty in the reward, GRPO regularizes by directly adding the KL divergence between the trained policy and the reference policy to the loss", estimated per token as pi_ref/pi minus log(pi_ref/pi) minus 1 (Equation 4). The paper writes std(r) without saying whether it is the population or the sample standard deviation; this toy uses the population one and computes only the advantages, with no clipping and no KL term."
5. CODE BUG, preference_ref.py :35. `if sd == 0` fails for equal non-integer rewards. The float mean isn't exactly equal to the rewards, so sd comes out around 1e-17 and every advantage becomes ±1. I reproduced it in node (naive summation): [0.1,0.1,0.1] gives [-1,-1,-1], and [0.7,0.7,0.7] gives [1,1,1]. The review agent's replica of CPython 3.12+'s compensated sum agrees. The docstring's "all advantages are 0" is then false, and this code is the explorable's oracle.
   Fix: before the mean, `if max(rewards) == min(rewards): return [0.0] * n`. Add tests that group_advantages([0.1]*3) and group_advantages([0.7]*3) are [0.0]*3.
6. L64 contradicts explorable-contract-v1. v3.L3.dpo's toy is "the same 5-completion policy" with "one-step gradient on a table". The text's pair has whole-reply log-probabilities of −12.5 and −14.0, which no 5-way softmax gives. Write: "The DPO example above is a pair-level worked example; v3.L3.dpo's toy is the 5-completion policy (explorable contract v1), so its static example is chosen there." Or amend the contract through the council.
LOW
7. L3 status: "Not reviewed by the council, not edited by the operator, nothing built." → "This text is not yet reviewed by the council; claims marked "(council)" rest on the council's review of the plan v3 lineages (8954bafd, 3cd4ed7e). Not edited by the operator, nothing built."
8. L20-21: swap the bullets. Tulu 3 (arXiv v1 2024-11-22) comes before R1 (2025-01-22).
9. L16, Ouyang: "combines supervised finetuning on labeler demonstrations with reinforcement learning from human rankings." → "fine-tunes GPT-3 with supervised learning on labeler demonstrations, then further fine-tunes it with reinforcement learning from human feedback on "rankings of model outputs" (abstract)."
10. L19: "introduces GRPO (Group Relative Policy Optimization)." → "introduces Group Relative Policy Optimization (GRPO), "a variant of Proximal Policy Optimization (PPO)" (abstract)."
11. L31: "This is the definition the explorable uses. Its derivation from a reward model is in the DPO paper, which I have read only at abstract level." → "This is the DPO paper's loss for one pair (its Equation 7, written with y_w and y_l; council), and the definition the explorable uses. Its derivation from a reward model is in the paper's Section 4, which I have not read."
12. L45: "Shifting or scaling the rewards leaves the advantages unchanged" → "Shifting the rewards, or scaling them by a positive factor, leaves the advantages unchanged". A negative factor flips the signs.
13. L47 / verify_sum. int() also accepts "+42", "042", "4_2" and non-ASCII digits (by Python's documented rules; not run). Either write "when the trimmed string parses as the integer 42 (so "42.0" and "forty-two" score 0)", or make it strict with re.fullmatch(r"\s*-?[0-9]+\s*", answer) before int(), and test "4_2" and "+42". The explorable's TS port must match whichever you choose.
14. L60, Q4: "(4) Nothing: all advantages are zero," → "(4) Nothing: every reward equals the group mean, so (with the guard against a zero standard deviation that this toy and common implementations apply) every advantage is zero,". The paper's formula is 0/0 there.
15. L64 and L51. Page 3's toys are specified (council-CONFIRMED specs), not built.
    - L64: "Page 3 of the backfill (book chapter 17) already carries the Bradley-Terry and KL toys." → "Backfill page 3 (book chapter 17) has the Bradley-Terry and KL toys specified, not built (backfill.p3.g13a-bt-ratings, g13b-bt-features, g14-kl-over-optimisation)."
    - L51: "shows it" → "will show it".
16. L64: inventory draft 7 L41 lists the live sftdpo-margin explorable (DpoMargin.tsx, "the DPO margin and the loss"). Say whether v3.L3.dpo reuses it or replaces it.
17. Optional, L23: sharpen "(council, Section 4)" to "(council; Sections 4, 4.1.2-4.1.4, 4.1.6)", or open those sections and drop the label.
Tests:
- Pin the printed mean 0.4 and the sd 0.4899.
- dpo_loss's z > -30 branch is checked only for isfinite. Assert dpo_loss(1.0, -1000, 0, 0, 0) == 1000.0, and that both branches agree near z = -30.
- The central-difference test uses places=6; the real error is about 1e-10, so places=9 would bite.
- Add the finding 5 tests.
- INFO: the gradient test perturbs only the chosen log-probability.
- Update the test count in the text afterwards.
Numbers in node, all MATCH (β = 0.1, consistent with 0.6210):
- DPO: 0.6931, 0.6210, 0.5759 at margin 2.5;
- gradients: −0.05 and −0.0463; analytic = central difference to 2e-10;
- GRPO: mean 0.4, population sd 0.4899, advantages 1.2247 / −0.8165, sum 0;
- Q1: −0.5 and 0.7185; Q2: 0.5544; Q3: 0.7071, 0.7071, −1.4142;
- verifier: [1,0,0,1,0].
The "chosen got less likely, loss still lower" example is stated correctly: the margin rose from 1.5 to 2.5.
INFO for the contract: v3.L3.grpo's open note ("whether GRPO drops the learned value function … unopened") is resolved by DeepSeekMath 4.1.2: "foregoes the value model".
Not checked: the full texts of Ziegler, Stiennon, Ouyang and both Bai papers (F11's recipe claim stays council memory); book chapter 17; Python was not run (static read, node replicas).
The review was done by a review subagent of this seat. I checked finding 5 in node, and the DeepSeekMath reward-model and R1 v1 quotes against the fetched sources, myself.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-profrod-ops-l3-preference-text-v0-64e5e56d-AMEND.md

Head note: the branch moved during my send, from 250c3b4e to 69ae6deb, a fast-forward of 2 commits that add only piece-l2-scaling/l2-manifest-inputs-v1-2026-10-14.json and l2_manifest_gen.py. The lineage 3 files are unchanged, so this verdict holds for the same bytes at 69ae6deb.
