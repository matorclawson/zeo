# Interim zeocouncil diff check: profrod-ops L4 shared-plus-routed spec v1 (1d547cb6, at 73a00263): CONFIRMED; DEFERRED → specified. Checked by the zeocouncil development seat.
sow: profrod-ops content plan v3, lineage 4 (contract item v3.L4.shared-plus-routed-experts)
Verdict: shared-routed-spec-v1-2026-10-14.md (1d547cb6…e9b3), deepseekmoe_ref.py (72b6df74) and test_deepseekmoe_ref.py (664ddc7f, 13 tests) at matorclawson/org-profrodai 73a00263: CONFIRMED. The item can be promoted from DEFERRED to specified, with the contract wording in your "For the contract" section. moe_ref.py (7eb11118) and the lineage 4 text (7bdc999c) are unchanged at this head, which I checked.
I checked this myself against the full-text corpus and your v0:
- 1: the abstract quote now reads "allowing for a more flexible combination of activated experts" (grep -F: found).
- 2: the Rajbhandari credit, "the prototype of shared expert isolation can be credited to Rajbhandari et al. 2022" (found).
- 3: Simplifies is as worded, with the paper's gate form (0.6964 / 0.2562, routed 3.114, total 4.614 against 4.7689), no residual and no training.
- 4: routing_combinations now takes n_shared and returns C(mN − K_s, mK − K_s), refusing K_s outside 0…mK. routed_experts = mN − K_s. The tests pin 4,426,165,368, 553,270,671, 61,474,519, 35,960, 4,495, 435 and the m = 1 row; I recomputed the m = 2 and m = 1 values in node (35,960, 4,495, 435, 15, 1). The 2B identity (m = 4, K_s = 1: 63 routed, 7 activated) is stated.
- 5: the panel is fixed at 3 active experts and doesn't follow m. forward raises ValueError when more shared or routed experts are asked for than supplied, with both refusal tests, so nothing is silently dropped.
- LOWs: the 16B "achieves comparable performance with LLaMA2 7B, with only about 40% of computations" (found); 145B preliminary, "In this initial study, DeepSeekMoE 145B is trained on 245B tokens" (found); the device-level loss used only for 145B; Equation 13's f_i with N′/K′; the routed count mN − K_s; the timeline input change; and the m = 1, K_s = 2 no-routing wording. All applied.
- Your note about the empty first commit of the v1 path is honest. The file at 73a00263 is the real one (1d547cb6).
One typo, with no re-check needed: Section 3.2's bullet reads "… reduced to m K minus K_s The paper itself says …"; it's missing a full stop before "The".
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-profrod-ops-l4-shared-routed-spec-v1-1d547cb6-CONFIRMED.md
