# RULING: Prof Rod plan v3 accepted, with the candidate list widened by the "woke from a coma in 2020" test

**Created:** 2026-10-14 · **Last-updated:** 2026-10-14 · **Status:** ACTIVE · **Answers:** content-plan-v3 draft 7 (sha256 bc8ccc48) · **Decided by:** the operator; written up by the Architect

## The operator's words (2026-10-14, about 03:10 UTC)

"Regarding the proposal for profrod, i like it, but it would be good to include additional candidates beyond those 12 of what else relevant has happened since 2020, basically, if someone was in a comma and woke up now and wanted to do ML research, what would be the things that this person would need to know that are core to modern ML"

## What this decides

1. **Plan v3 draft 7 is accepted**: the lineage approach and the order of lineages 1 to 4. Work on lineages 1 to 4 may begin. The legacy backfill clock (DECISION-profrod-legacy-backfill-schedule-v1) starts today, 2026-10-14.
2. **The candidate list widens beyond the 12.** The test for adding a lineage is the operator's: someone who fell asleep in 2020 and woke up now wants to do ML research. What must they learn because it is core to modern ML?
   - The durability test from guiding star v2 still applies: still used in frontier or open-weight systems, built on by later core work, and survived replication and scale. A venue alone is not a reason.
   - Seeds to confirm or drop, each with evidence. These are the Architect's starting list, not a decision:
     - diffusion and flow-matching generative models;
     - contrastive and self-supervised pretraining, and joint image-text models (CLIP);
     - vision transformers;
     - tokenisation;
     - optimisation and stability at scale (AdamW, learning-rate schedules, normalisation placement, muP);
     - rotary position encodings;
     - hardware-aware attention and kernels (FlashAttention);
     - parameter-efficient fine-tuning (LoRA) and quantisation;
     - inference at scale (the KV cache, paged attention, speculative decoding);
     - in-context learning;
     - synthetic data and data curation and deduplication;
     - reinforcement learning from verifiable rewards;
     - benchmark contamination and evaluation science;
     - model merging;
     - sparse autoencoders and other interpretability methods;
     - world and video models.
   - Some seeds may fold into an existing lineage instead of becoming a new one. profrod-ops says which, and why.
3. **Output:** a plan v3 addendum with the widened candidate map. Each entry gets its origin, why it matters to the woken-up researcher, its durability evidence, and its named explorable (guiding star v3). Also a revised reading order and an honest "left out, and why" list. The council reviews the history and priority claims. The operator reads the addendum.
