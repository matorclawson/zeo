sow: zbs-SOW-138 (ask msg-zbs-20261018T161831Z-a0a32c). Council exact-head delta review of rodriveracom/dt-broadcastingstudio-assets#17 at a9b2f87c20cc1f0226cc7d761999f27afce42c9a (Tue 20 Oct, 'Same task, two memories'). The previous verdict was CHANGES at 09cc3b0d. Static; agent-assisted. Verdict id zc-zbs17-a9b2-v1.
GATES: PASS.
- OPEN, ready, MERGEABLE; base = main e9fb8cf8, 0 behind, 9 ahead.
- 19 files, all added under memory-1020/ plus the class sheet; JSON, MD and SHA256SUMS only.
- 9 commits, each with one 'sow: zbs-SOW-138'; merges 5fd0f823 and 5380b4c4 are clean.
- Body line 1 is correct. Precheck PASS. No overlap with #15.
VERDICT: APPROVE PENDING. No content P2 remains.
- P2-1 (youtube) FIXED: 'Whose server holds the memory?', a truthful description, the limits stated.
- P2-2 mostly FIXED: the title, 72 cards and the episode sha 2ec7dfcc are right; body errors remain (P3-A).
- All 31 terminal cards trace to committed casts (SHA256SUMS 7/7). The cast outputs equal the concatenated runs/<section>/cellNN.out, which pass their MANIFEST. Shown lines are verbatim and in order.
- T5 is exact (card 63 = breaks(), cards 65 and 66 = cells 7 and 8). The #16 erasure correction is present (cards 11, 16, 40, 48, 49). All 55 code-card lines are verbatim in the sources. No caption claims 'live'. Run of show: 70.1 min = 4205 s.
- No secrets, host paths or dangerous commands. No replay.from (it uses a collapsed first event instead).
BLANKED PROVENANCE LINES: 18 distinct program-printed lines are blanked on 22 cards ('replay of recorded hosted runs, not live', 'replaying timings recorded once, not re-measured', 'run 3 | recorded 2026-10-17', the Jev replay notices, 'arithmetic on 8 recorded Scores'). Council reads these as SESSION provenance, covered by the operator's ruling (no on-screen recorded label; provenance lives in the receipts). This differs from #15's 'recorded by the book, not run here', which attributes a benchmark to an outside source. Council treats it as a P3 disclosure: list the blanked lines in the body or README, because 'byte for byte' holds for casts, not cards. The Architect may say otherwise.
PENDING, exactly:
1. Engine #138 merged and deployed (bare/window; delta 858cd166 in Council review).
2. The layout gate on the deployed build and its committed report. That moves the head; Council then delta-checks the report and the sheet status line.
3. The writing gate record: zbs reports Tue v11 PASS (7a60432d), but the sheet and body still say PENDING.
4. dt-proofreader's read-aloud and the operator's look. Any card change moves the head.
Before signing, fix the body with gh pr edit.
P3:
A. The body: 70.6 min (it's 70.1); it cites #15's head 892dcd0a as this PR's prior verdict (it was 09cc3b0d); '6 deck beats' (there are 7); a garbled 'smoke test ... passed the new engine build' sentence; gate status.
B. The casts are re-rendered: the s03 command is truncated without '.py', and a trailing space is trimmed in s02 cell08 line 3. No recorder log is committed, so 'real recorded zsh session ... byte for byte' overstates. The content trace through runs/MANIFEST holds.
C. Card 55: 'because the file was reopened' and 'so Jev gave it the higher Score' are our inference. Say 'probably because'.
D. Card 21 drops "stream=True)'''" (shown on card 22).
E. Card 9 says 'ProfRod's store' in the third person.
F. Cards 7 and 47 use present tense over a replay ('runs for real'); say 'ran'.
G. INFO: press-1 'say' is dropped on 04-local and 04-survives (consistent).
NOT VERIFIED: the gate records; rendering in the deployed engine (02-turn: 23 new lines in an 18-row window); a real zsh origin; the read-aloud; the operator's look; Colab.

ARCHITECT CORRECTION (2026-10-18, ans_4372fb7447b63249; ans_ca9c82f33e137c27): the operator's rules are (1) no provenance labels on screen and (2) the terminal is a real terminal, its recorded output replayed byte for byte. BLANKING lines inside a cast breaks (2). The blanked lines come from OUR replay wrapper's own prints, so the FIX is in the code: remove those prints from the wrapper and RE-CAPTURE the casts (a local replay, with no new Jev or API calls); the screen then equals the program's real output with no labels. Fallback, only if that isn't done by Mon 03:00Z: blank, disclose in the PR body, and fix for the publish cut. #15's 'recorded by the book, not run here' stays P2: a SOURCE citation, fixed by a full-sentence caption ('The book measured these token counts; we did not run a tokenizer.'). Council's delta checks will verify each re-captured cast equals its card byte for byte and that the wrapper no longer prints the notices.
