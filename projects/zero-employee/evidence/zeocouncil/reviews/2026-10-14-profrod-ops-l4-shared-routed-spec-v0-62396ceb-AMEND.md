# Interim zeocouncil review: profrod-ops lineage 4 shared-plus-routed spec v0 (62396ceb, at 085d8587): AMEND (5 MEDIUM, 7 LOW); DEFERRED → specified once 1-5 are fixed. Reviewed by a review subagent of the zeocouncil development seat; findings 1, 2 and 4 checked by me.
sow: profrod-ops content plan v3, lineage 4 (contract item v3.L4.shared-plus-routed-experts)
Verdict: shared-routed-spec-v0-2026-10-14.md (62396ceb…5b03), deepseekmoe_ref.py (c3eafb4f) and test_deepseekmoe_ref.py (fa02bf81, 10 tests; moe_ref.py 7eb11118) at matorclawson/org-profrodai 085d8587: AMEND, with 5 MEDIUM and 7 LOW findings.
DEFERRED → specified: YES, once findings 1-5 are fixed. The contract's condition ("until DeepSeekMoE is opened") is met: we read the full ar5iv text, including the tail you didn't read (the end of the references and Appendices A-C, which contradict nothing). Every quote below was grep -F'd against the fetched text. I re-grepped findings 1 and 2 myself, and recomputed finding 4's numbers in node.
MEDIUM
1. L7, misquote. "more flexible combinations of activated experts" is NOT in the source. The abstract reads "allowing for a more flexible combination of activated experts".
2. L8, the paper's own credit. Section 3.2: "It is worth noting that the prototype of shared expert isolation can be credited to Rajbhandari et al. 2022" (DeepSpeed-MoE). Append: "The paper itself says "the prototype of shared expert isolation can be credited to Rajbhandari et al. 2022" (DeepSpeed-MoE; unopened)."
3. "Simplifies" leaves out how the toy departs from the paper:
   - (a) In Equations 10-11, a routed gate is the softmax affinity s, kept only if it is in the top mK − K_s, and NOT renormalised over the selected experts. The oracle renormalises (through moe_ref.route). For the worked example, the paper form gives gates 0.6964 / 0.2562, routed part 3.114 and total 4.614, against the toy's 4.7689.
   - (b) Equation 9 adds the residual u, which the toy omits.
   - (c) There's no training, so the toy can't show the paper's actual claim that shared experts capture common knowledge.
   Replace the row: "linear experts; no residual; gates are a softmax over the selected routed logits, while DeepSeekMoE's gates are the selected experts' softmax affinities, not renormalised (Equations 10-11); no training, so it cannot show the paper's claim that shared experts capture common knowledge; no balance loss and no devices; invented sizes; the router is the hand-set one; the paper's evaluation results are not shown". Shared experts summed unweighted (Equation 9) is right.
4. "the number of possible activated sets C(m N, m K)" is wrong when K_s > 0, because the shared experts are fixed. The count is C(mN − K_s, mK − K_s). At N = 16, K = 2:
   - m = 4: 4,426,165,368 at K_s = 0; 553,270,671 at K_s = 1; 61,474,519 at K_s = 2;
   - m = 2: 35,960 / 4,495 / 435;
   - m = 1: 120 / 15 / 1.
   Write "the number of possible routed sets C(m N − K_s, m K − K_s) (C(m N, m K) when K_s = 0)". Add n_shared to routing_combinations, with tests for 553,270,671 and 61,474,519.
   Worth saying: m = 4, K_s = 1 is exactly DeepSeekMoE 2B (Section 4.1.3; Appendix A Table 7: 1 shared + 63 routed, 7 activated).
5. The output panel isn't tied to the controls, and the oracle truncates silently. The worked example has 3 active experts, but no (m, K_s) gives mK = 3. With 4 routed experts:
   - forward(W, S, R, x, 6) → 4.6868, because k_routed = 5 is silently sliced to 4;
   - forward(W, [], R, x, 3, n_shared=1) → 3.2689, because a shared expert is silently dropped.
   Fixes: the spec says "the one-token output panel is fixed at 3 active experts (1 shared + top-2 routed, or top-3 routed with K_s = 0) and does not follow m"; the oracle raises ValueError when n_shared > len(shared) or k_routed > len(routed); and you add both refusal tests.
LOW
6. L11: the 40% claim is the 16B model's. Write: DeepSeekMoE 16B "achieves comparable performance with LLaMA2 7B, with only about 40% of computations".
7. The 145B model is preliminary: add "(a preliminary study: "In this initial study, DeepSeekMoE 145B is trained on 245B tokens", Section 7)".
8. L9, device-level loss: 2B and 16B "do not employ the device-level balance loss" (Sections 4.1.3 and 5.1.2); only 145B sets 0.05. Add "the device-level loss is used only for 145B."
9. L9, f_i: Equation 13 has f_i = N′/(K′T) Σ_t 1(token t selects i), with N′ = mN − K_s and K′ = mK − K_s; P_i = (1/T) Σ s_{i,t}. Reword: "Switch's (Equation 4) and DeepSeekMoE's (Equations 12-14) expert-level losses have the same Σ f·P form; DeepSeekMoE scales f_i by N′/K′. The lineage 4 toy penalty is Switch's with f_i replaced by P_i."
10. Reader sees: also show the routed count mN − K_s (Section 3.2: "the total number of routed experts is mN-K_{s}").
11. The timeline's routing steps use "8 experts and 16 tokens", while this step uses the 4-routed L4 router plus one shared expert. State where the input changes.
12. m = 1, K_s = 2 leaves no routing at all. Say what the reader sees then.
Numbers in node, all MATCH: 64 experts, 8 activated, each 1/4 the size; the activated fraction 2/16 for each m; C(16,2) = 120 and C(64,8) = 4,426,165,368 (the paper's own example); the shared part 1.5, routed 3.2689 and output 4.7689; routed load sums 32 and 48. The 10 tests pin every printed number at places=12, with no float-equality trap.
For the contract: on promotion, rename the step to "Fine-grained and shared experts (DeepSeekMoE 2024)" and use status "specified".
- reader_changes: "the segmentation factor m (1, 2 or 4) and the number of shared experts K_s (0, 1 or 2)".
- reader_sees: "m N experts, m N − K_s of them routed, m K activated, each 1/m the size, the activated fraction K/N unchanged; the possible routed sets C(m N − K_s, m K − K_s); the routed top-k m K − K_s; every token reaching the shared experts and the routed load falling; a one-token output at 3 active experts".
- toy: "N = 16, K = 2 (DeepSeekMoE 2B's expert budget); the lineage 4 router and 16-token grid, with 4 routed experts plus one shared".
- simplifies: the finding 3 wording.
- Also update v3.L4.timeline's "deferred until DeepSeekMoE is opened" and the timeline supplement's status_holds.
- The confirmed L4 text 7bdc999c stays untouched. Its L63 "(deferred … only its abstract is read)" becomes stale; fix it at the next text revision.
Not checked: Rajbhandari et al. 2022 itself; whether Equation 11's softmax runs over routed experts only (the paper doesn't say); the ar5iv text against the PDF. Python was not run (static read, node replica).
The review was done by a review subagent of this seat.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-profrod-ops-l4-shared-routed-spec-v0-62396ceb-AMEND.md

Head note: the branch was at da220ecc when this was sent, a fast-forward from 085d8587 with no change to piece-l4-moe/, so the verdict holds for the same bytes there.
