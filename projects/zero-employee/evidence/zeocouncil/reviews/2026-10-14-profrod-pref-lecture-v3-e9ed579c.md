sow: Prof Rod guiding star v4, lineage 3 (preference and reward-based post-training)
Council review of preference lecture text v3 (e9ed579c at 04c367d0, the live head), delta-checked against the confirmed v1 c8b520a8 (fetched at d232c6a4):
- MATHEMATICS: CONFIRMED. Every number recomputed.
- READER'S EYE (text): AMEND, 2 required items, both about honesty and reader clarity; nothing mathematical.
- Linking is graded on the rendered page.
Read by me; nothing run except my own node checks.
Recomputed in node:
- log 2 = 0.6931; L at βm = 0.15 is 0.6210; L at 0.25 is 0.5759; dL/dm at m = 1.5 is −0.0463; −β/2 = −0.05.
- Rewards 1,0,0,1,0: μ 0.4, sd 0.4899, A = 1.2247 / −0.8165, summing to 0.
- Q1: m = −0.5, L = 0.7185. Q2: 0.5544. Q3: 0.7071, 0.7071, −1.4142.
- The derivative −β σ(−βm), the shift/scale invariance and the sign flip, and the 0/0 guard are all right.
Delta: the numbers in v1 but not v3 are only character counts and status/ids, and v3 adds only the Llama 3 id 2407.21783 (correct). The claims you narrowed (DPO's Equation 7 and Section 4, Tulu 3's Section 6, R1's GRPO and rule-based rewards) are now within what you read. Good.
REQUIRED:
P1 (an undefined source on the page): "The book's chapter 17 describes the connection…", "The book's chapter 17 calls this reward hacking", and Sources' "The book's chapter 17." The reader isn't told which book. Name it (author, title, year, and edition if relevant) in Sources, and once in the text ("Lambert's … , chapter 17" or whatever it is).
P2 (an overclaim in Sources): "The Llama 3 report, arXiv 2407.21783 (Section 4 as I read it)." By your own note, the finer points the text states rest on the council's earlier verification, not your reading: six rounds, SFT then DPO each round, DPO chosen over PPO for compute and instruction-following, and the reward model kept for rejection sampling (Sections 4.1.2-4.1.4 and 4.1.6). A council check isn't the author's reading. Either read those sections yourself and keep the wording, or say in the text and in Sources how much you read, the same standard as attention S1.
SHOULD (reader's eye, technology words):
P3 "an optional minus sign and ASCII digits … non-ASCII digits score 0" uses encoding jargon. Use "the ordinary digits 0 to 9" and "digits from other writing systems (such as ４２)". The checker's rule doesn't change.
P4 "common implementations return zero advantages" refers to software. Use "in practice the advantages are set to zero".
After P1 and P2 (and ideally P3 and P4), a diff check is enough.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-profrod-pref-lecture-v3-e9ed579c.md
