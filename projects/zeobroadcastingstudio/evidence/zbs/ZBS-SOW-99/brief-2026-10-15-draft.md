# Brief (draft): ITAM class 2026-10-15, "Which tool does Lucy need?"

Status: DRAFT. First measurements exist (2026-10-08, Mac mini, receipts in lessons/ch14/routers/). Cards not written yet.

## First measurements (2026-10-08; 30 cases; differences under about 0.2 are within noise)

| Router | Right tool /24 | "None" right /6 | False "none" | Median ms |
|---|---|---|---|---|
| similarity, all-minilm, top 1 | 17 | 0 | 0 | 0.1 |
| trained, logistic regression on 38 constructed examples | 22 | 5 | 0 | 0.3 |
| Laya, one choice over 64 + none (last) | 5 | 6 | 4 | 69 |
| Laya on similarity's top 8 + none (last) | 10 | 6 | 14 | 52 |
| Laya on the top 8, no none | 21 | - | - | - |
| Laya on the top 8, none listed first | 18 | 6 | 6 | - |

- **Similarity's top 8 holds the right tool in 23 of 24.**
- **Laya's yes/no gate ("does this need one of Lucy's tools?"),** as P(yes): small talk scores 0.000–0.079; real requests
  score 0.000–0.921. A cutoff at 0.08 catches all 6 small-talk messages and also blocks 6 of 24 real requests.
- **What this changes in the beats:**
  - **Failure:** Laya at 64 options, and the "none" option's position (10 vs 18 of 24).
  - **Practice:** the cutoff, from the measured gate values.
  - **Payoff:** which router fits which situation. Own the tools and have examples: train. Descriptions only: shortlist,
    then choose.
Direction (Rod, 2026-10-08, after the class): "a complete deep dive on using jev and other classifiers for agentic tasks
like tool selection, etc, and we should be guided by a problem and example … we were too abstract, we need to be more
concrete around our agent for lucy". Laya (open weights) is run locally. Jev is shown only from TypeSafe's own
documentation and numbers, labeled as theirs (Rod's choice, 2026-10-08).

## Audience

- **Primary: Amanda.** She turns a notebook into an application she can run and explain. Here, that's Lucy's
  agent: it gets a message and must pick one of 64 tools, or none.
- **Secondary: Priya.** She diagnoses failures and evaluates interventions. She gets a measured comparison on the
  same cases, a confusion she can read, and a threshold she sets from data.
- **Known:** Python; Chapter 14 Part 1 (an offered tool costs tokens; a 1.5b model falls apart at 64 tools; all-minilm
  search). Part 2 (the client's allowlist).
- **Stuck on:** "the model picks the tool" works in a demo with 8 tools and fails in Lucy's shop with 64, and they
  don't know what to put in front of the model instead, or how to tell if it's working.

## Promise and misconception

- **Promise:** you'll route Lucy's real requests to the right tool out of 64, compare four routers on the same 30
  cases with your own measurements, and choose one, with a "none of these" gate whose cutoff you set.
- **Misconception:** "a model that sees every tool chooses best", and its cousin "a confidence of 0.9 means right 9
  times in 10".

## The case (concrete, from the book's own experiment)

- **Lucy's 8 tools** (`stock_level` … `record_delivery`), **24 confusable look-alikes** from other systems
  (`shipment_tracking` next to `supplier_delivery_status`, `character_count` next to `word_count`) and **56 unrelated
  tools**. Source: profrodai-resources a94e97f, `ch14_tool_selection_v1.py`. The 64-tool catalog is the same one
  Part 1 measured.
- **Her 24 requests,** three per tool, the third worded to share few words with its tool ("Is the van with A-1060 on
  its way?").
- **New, constructed and labeled as such:** 6 messages that need **no tool** ("Thanks, that's all for today").
- **A small labeled training set** (constructed, for the trained classifier only): it never contains the 24 test
  requests.

## The routers (all measured locally on the same cases)

1. **The model sees all 64** (Part 1's receipt: qwen2.5:1.5b at confusable-64). Not re-run.
2. **Similarity:** all-minilm embeddings, nearest tool description. Top-1, and the top-k shortlist's recall.
3. **A trained classifier:** logistic regression on all-minilm embeddings of labeled examples (Lucy's 8 tools +
   none). It's cheap and strong when you own the tool set, and it knows nothing about a tool it has no examples for.
4. **A typed decision model, Laya** (`laya` 0.4.0, the English checkpoint at the HF commit recorded in the receipt):
   - (a) one choice over all 64, plus "none";
   - (b) **two stages:** all-minilm shortlists k, then Laya chooses among the shortlist plus "none". Laya's own card
     warns that its option budget doesn't fit 64 options and suggests exactly this.
5. **Jev:** TypeSafe's documented Choice and Noul, and their own skill-suggestion measurement, labeled as theirs. We
   didn't run Jev.

For each router: accuracy on the 24, the "none" cases handled right, the confusions (which look-alike won), median
latency on the Mac mini, and for Laya the probability of its answer next to whether it was right (calibration).

## Beats (each a question with a payoff)

1. **Hook:** "Is the van with A-1060 on its way?" What did the 1.5b model pick at 64 tools? (Part 1's real row.)
2. **Mechanism:** a tool router is a classifier: a message in, one label out of a set that includes "none". Three
   families: similarity, trained, typed decision model.
3. **Demonstration:** the four routers on the same 30 cases, live from the lab's receipt.
4. **Failure:** Laya over 64 options at its default budget. Why (each option gets 2–3 tokens), and the two-stage fix.
5. **Practice:** set the "none" cutoff. Students choose from the measured curve: needless tool loads vs missed tools.
6. **Transfer:** the same typed questions at other decision points in Lucy's agent: act or ask Lucy (yes/no), escalate
   (yes/no), which memory to load (choice).
7. **Payoff:** the router Lucy's agent ships with, in front of the allowlist from the last class.

## Evidence

- **Measured:** our lab receipt (to be produced): environment, versions, model commit, every case's answer and
  probability.
- **Primary sources:**
  - the book's experiment (the cases and Part 1's receipt);
  - Laya's model card and README, at the commit;
  - TypeSafe's documentation for Jev, with the pages and date.
- **Constructed:** the six "no tool" messages and the training examples, labeled as constructed.
- **Limits:**
  - 30 cases, so differences under about 0.2 are within noise;
  - one machine;
  - Laya zero-shot, not fine-tuned;
  - Jev not run.

## Takeaway artifact

`lucy_router_lab.py` plus a one-page router scorecard: for each router, accuracy, none-handling, latency, what it needs
(descriptions vs labeled examples), and when to choose it.

**Success:** a student reruns the lab, changes one tool description or the cutoff, and explains the change in the
scorecard.

## Out of scope

- fine-tuning Laya;
- Jev measurements;
- a model calling tools (the router only chooses; the allowlist still decides what runs);
- production performance claims.
