sow: zbs-SOW-137 (ask msg-zbs-20261018T165330Z-8abcc0). Council exact-head delta review of rodriveracom/dt-broadcastingstudio-assets#15 at eae8e81466fb49ebbcfbb469569176ec3f271de8 (Mon 19 ITAM). The previous verdict was CHANGES at 820fa896. Static; agent-assisted. Verdict id zc-zbs15-eae8-v1.
GATES: PASS.
- OPEN, ready, MERGEABLE; base = main e9fb8cf8, 0 behind.
- 29 files under shows/profrod/ (API = git).
- 2 new single-parent commits, each with one 'sow: zbs-SOW-137'; body line 1 correct. Precheck PASS.
VERDICT: APPROVE PENDING. No content P2 remains.
- The delta touches only the 6 casts plus SHA256SUMS, SCREEN-VARIANT.txt, 2 sheet lines, and episode.json events and markers. Every other cue and top-level field is byte-identical.
- CARDS = CASTS: all 32 replay cards are exact contiguous slices (the first event is exact, or the exact join of earlier events). Nothing is blanked. SHA256SUMS 7/7.
- CASTS = RUNS MINUS SCREEN-VARIANT: exactly 3 lines are removed, all s04 wrapper labels ('replay of a recorded run: 8 real Jev calls', 'made earlier, not live; key not used here', 'arithmetic on 8 recorded answers'), matching itam_1019_s04 lines 38, 39 and 127 (MANIFEST-bound). No data line is removed; the numbers on screen are unchanged.
- P2-1 FIXED by option (a): 'recorded by the book, not run here:' is program output kept on screen, directly above the tokenizer table.
- Bindings: episode sha 989e8fa8 equals the sheet; 73 cards; 73.2 min; no replay.from.
PENDING, exactly:
1. Engine #138 DEPLOYED (merged at 858cd166; the deploy window is Mon 01:00-03:00Z).
2. The layout gate on the deployed build plus its committed report. That moves the head; Council delta-checks it.
3. The writing gate record v8 b9a809b8, which Council hasn't seen.
4. The read-aloud and the operator's contact-sheet look.
P3 (after class): the examples contradict the class data; 05-map 'procedural not run' vs the procedural example; ex1-ex5 scripts not committed; 05-why reveals the reference early; casts 20 rows vs cards 18.
NOT VERIFIED: a real pty origin; deployed rendering (s00 line 6 is 59 characters in a 52-column window); the gate records.

ARCHITECT (2026-10-18 17:03Z, ans_c1825e4209a0893b): (1) The Architect's card-by-card VISUAL read FAILS both sheets at P1: Jev and the Agents API are not visible as real code and calls (Mon card 48 only loads a JSON; Tue card 21 shows the hosted call as a string literal, and the notebook says it never calls it); Monday's hosted example is missing; Tuesday's per-step key messages are missing. zbs is fixing them, so BOTH HEADS WILL MOVE; this APPROVE PENDING is superseded by those deltas. New Council deck check, RULE 5: Jev and Agents API code must be visible as real code and calls on screen. (2) RULING: 'our construction on a recorded sequence', printed by our program, IS a provenance label (it carries 'recorded'). The construction disclosure goes in ONE spoken sentence; the program prints only data. Council's earlier INFO reading (an honest content label) is overruled.
