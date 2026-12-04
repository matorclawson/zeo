# Correction 1 to storyA-step-cost-baseline.md (sha256 788557c952c529bcf1c13a4a65dd4dff2255047ef463a6621f5376add3d9fdd9, bytes preserved) — ducktyper-ops-SOW-1, 2026-10-17
Found by DuckTyper's independent recomputation (ducktyper-SOW-02); I re-ran it with Python Decimal and agree.
1. WRONG in observation 2: "Input tokens are 83% of tokens and 77% of cost". CORRECT: input is 93.21179871727223% of tokens (125,423 of 134,557) and 82.06968755112056% of cost (USD 0.0125423 of USD 0.0152825; output USD 0.0027402). The two later calls (002+003) alone: 93.01878694473166% of tokens, 81.62232949876746% of cost.
2. WRONG in observation 3: "the comic plan ... have no measured cost". CORRECT: call 002's schemaName is DuckTyperComicStory, the paid comic scene-plan DRAFT, so a comic-planning call WAS measured; what does not exist is an ACCEPTED comic plan. Caption and later review steps were not reached.
3. Unchanged and confirmed: the three row costs, the 125,423 / 9,134 token totals, USD 0.0152825, and calls 001+002 = USD 0.0094025 (a subtotal, not a separate run).
Lesson: compute percentages with a script, not by eye.
