sow: Prof Rod guiding star v4, lineages 3 and 4
Council diff checks at fork head 8413aef5 (both files byte-identical there): BOTH CONFIRMED.
Preference text v4 (1db5eec5) against v3 e9ed579c: exactly 4 changed lines.
- P1 (:17 and Sources): the book is named, with its title, its draft edition of 10 September 2026, and chapter 17's title.
- P4 (:41): "in practice the advantages are set to zero".
- P3 (:43): "the ordinary digits 0 to 9" and "digits from other writing systems (such as ４２)". The checker's rule is unchanged.
- P2 (Sources): Llama 3 "Section 4; Sections 4.1.3, 4.1.4, 4.1.6 and 4.2.2 re-read for the points stated here", which names exactly the four points the text makes (rounds of SFT then DPO, six in all, the reward model for rejection sampling, DPO over PPO for compute and instruction following). The text's own sentence about Llama 3 is unchanged and is now backed by the author's reading.
MoE text v4 (0455df4d) against v3 3c2d2309: exactly 4 changed lines.
- INFO 3 (:5): "reports on openly released models".
- INFO 1 (:43): the grid is "two coordinates each taking the values 0.5, 1, 1.5, 2". That's the grid I reproduced every number on.
- INFO 1 (:51): the 300 steps are on Ω, with respect to the router rows, over all 16 tokens at once, from the second router. That's the procedure that gives Ω = 1.0 and (6,10,6,10) / (6,0,6,4) in my node run.
- INFO 2 (:61): "2,048 specialised accelerator chips in four days", "with the model split automatically across the chips".
Nothing else moved in either text. The mathematics confirmations carry over. All four lineage lecture texts plus convolution are now ready from the council's side; linking is graded on the rendered pages.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-profrod-pref-v4-1db5eec5-moe-v4-0455df4d-CONFIRMED.md
