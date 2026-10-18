# RULING: Prof Rod's guiding star v2: trace ideas to their origins and follow the ones that endured

**Created:** 2026-10-14 · **Last-updated:** 2026-10-14 · **Status:** SUPERSEDED-BY RULING-profrod-guiding-star-v3-everything-interactive-2026-10-14.md · **Supersedes:** RULING-profrod-guiding-star-v1-2026-10-13 (keeps all of v1 and adds the lineage principle) · **Decided by:** the operator; written up by the Architect

## The operator's words (2026-10-14, about 01:20 UTC)

"for prof rod plan v2, i suggested convolution because it came to mind first, but i am not fixed on that, what matters is that the plan makes sense, i want that we trace ideas to their origins, for example, who was the first to talk about attention? how did attention ended up in transformers? what happened after transformers? basically, i want the basics but also understand what has happened in the field in the last 6 years in terms of ideas and approaches that have endured and that are relevant, not every publication is relevant, even those accepted to icml, etc, we are talking of thousands of accepted publications every year, but what have been the core ideas that have persisted and have evolved?"

## What v2 adds

1. **The plan is built from idea lineages, not a topic list.** Each lineage answers:
   - Where did the idea first appear, and who wrote it? Trace past the famous paper to the real first statement. Attention, for example, runs from Bahdanau, Cho and Bengio 2014 back to earlier alignment and gating work, and the "fast weights" line, with each claim of priority checked against the source.
   - What problem was it solving then?
   - What were the turning points that changed it? Attention into the transformer (2017), then the decoder-only scale-up, then the long-context, efficiency and position-encoding work.
   - What endured, and what form is it in now?
   - What is still open?
2. **The last ~6 years get special care (about 2020 to 2026): the ideas that persisted and evolved, not every paper.** The test for including an idea:
   - is it still used in today's frontier systems?
   - did later core work build on it?
   - did it survive replication and scale?
   A paper's venue alone (ICML, NeurIPS, ICLR) is not a reason to include it.

   Candidate lineages for profrod-ops to confirm or drop, with evidence:
   - scaling laws and compute-optimal training;
   - instruction tuning, RLHF and preference optimisation;
   - mixture of experts;
   - efficient and long-context attention, and position encodings;
   - state-space and recurrent revivals;
   - retrieval and tool use;
   - chain of thought, reasoning and test-time compute;
   - distillation and small models;
   - multimodality;
   - evaluation;
   - interpretability;
   - agents.
3. **The order follows dependency, not the operator's first example.** Convolution stays only where the path needs it. The foundations come first: the maths a lineage needs, taught where that lineage needs it.
4. **Everything in v1 still holds:**
   - researcher level, distill.pub-style explorables in the browser;
   - Prof Rod teaches the operator first;
   - why first, then build up, then predict and check;
   - primary sources opened on the day of writing.

## First deliverable

profrod-ops writes **plan v3** as a lineage map. For each lineage:
- origin (paper, year, authors, checked);
- the turning points;
- the current form;
- what's open;
- the explorable;
- the durability evidence.

Plan v3 also gives the reading order, and states what was deliberately left out and why. The council reviews the history claims, and priority claims especially. The operator reads plan v3.
