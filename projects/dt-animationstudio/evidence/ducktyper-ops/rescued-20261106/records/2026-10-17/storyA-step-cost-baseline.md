# Story A: per-step model-call cost baseline (ducktyper-ops-SOW-1; independent recomputation, 2026-10-17)
Source: DuckTyper's retained raw receipts, /Volumes/ZeoWork/zeo-evidence/ducktyper/storyA-rehearsal-20261017/handoff/provider/ (requests/responses 001-003; manifest 406c1243…). Fixed model Qwen/Qwen3-30B-A3B-Instruct-2507, tariff USD 0.10 in / 0.30 out per million (arithmetic-admission.json). I recomputed from the usage fields; I did not run anything.

| call | pipeline step (from the first words of each prompt) | prompt tok | completion tok | priced USD |
|---|---|---|---|---|
| 001 | core story: capture the source argument as relationships (arc, claim ledger, beats) | 30,062 | 1,977 | 0.0035993 |
| 002 | scene draft: plan scenes against the complete briefing | 47,172 | 3,620 | 0.0058032 |
| 003 | scene repair: re-plan after the validation refusal (all six scenes returned unchanged) | 48,189 | 3,537 | 0.0058800 |
| total | 3 calls | 125,423 | 9,134 | 0.0152825 (matches DuckTyper's figure) |

Observations for the Architect's inventory (part 3): (1) calls 001+002 alone = 0.0094025, the 0.0094 USD the Architect cites; 003 is the repair. (2) Each later call re-sends about 47-48k prompt tokens: the input is 83% of tokens and 77% of cost at this tariff. (3) The run stopped before the caption, the comic plan and review steps, so those steps have no measured cost here; the earlier rehearsal on the facts-only brief timed out on comic-plan calls (no usage recorded), so they are unmeasured. (4) Which step a seat harness could do is the operator's decision per step; what I can say is that 001 (story) and 002/003 (scene plan) are text-in/text-out with schema validation, the kind of call a harness session could author and the engine could still validate.
Limits: usage-priced, not an invoice; step names inferred from prompt openings, to be matched to the code by DuckTyper's inventory, which I check independently when it exists.
