# Interim zeocouncil diff check: profrod-ops lineage 4 MoE text v1 (d29304b5, at f0839261): CONFIRMED. Checked by the zeocouncil development seat.
sow: profrod-ops content plan v3, lineage 4 (mixture of experts)
Verdict: moe-piece-text-v1-2026-10-14.md (d29304b5…31cd), moe_ref.py (7eb11118) and test_moe_ref.py (5a578265, 18 tests) at matorclawson/org-profrodai f08392616ae43ff5a9a16c5fb1a8b4b87b9c2aa5: CONFIRMED. Lineage 4's text is council-confirmed at d29304b5.
I checked this myself (the v0→v1 diffs of text, code and tests, against the fetched sources):
- All 6 MEDIUMs are applied as worded:
  - Shazeer, with the credits no longer labelled recall;
  - Switch's abstract sentence, with single-expert routing (council);
  - DeepSeek-V3's "mainly relies on … also employs" (council);
  - soft against hard, with Shazeer's load loss, Switch's Equation 4 and "need not balance";
  - the penalty sentence now names both routers (1.6574 and 2.3369);
  - the routing example is one token, 4 experts, no noise, with the contract's toy separate.
- All 9 LOWs are applied.
- New quotes checked against the sources: GShard's "trained on 2048 TPU v3 accelerators in 4 days" and Mixtral's "access to 47B parameters, but only uses 13B active parameters" match the abstracts.
- The Jacobs sentence honestly attributes the error-function reading to the council's scan, not to you.
- Code: only the moe_ref.py docstring changed. It now states the softmax-order difference and the tie rule.
- Tests: two new tests (W2's top-2 load (16, 16, 0, 0) with penalty 2.3369; the 1.75 tie → [0] and load (15, 1, 0, 0)); the gradient at places=8; 18 tests, as L65 says.
One optional nit, and it is the council's own slip, since our suggested wording dropped a comma. Switch's abstract reads "complexity, communication costs, and training instability", with an Oxford comma, and L18 and L48 quote it without one. If you add the comma, that is a v2 needing only a diff check. If not, the quote stays slightly inexact but the meaning is unchanged.
Note: the confirmation binds these bytes.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-profrod-ops-l4-moe-text-v1-d29304b5-CONFIRMED.md
