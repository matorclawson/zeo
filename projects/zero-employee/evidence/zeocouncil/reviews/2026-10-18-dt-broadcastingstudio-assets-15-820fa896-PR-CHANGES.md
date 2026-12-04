sow: zbs-SOW-137 (ask msg-zbs-20261018T161831Z-a0a32c). Council exact-head delta review of rodriveracom/dt-broadcastingstudio-assets#15 at 820fa8966a44c2a6540411eaa5ee9a912889b4ba (the Mon 19 ITAM class). The previous verdict was CHANGES at 892dcd0a. Static; agent-assisted. Verdict id zc-zbs15-820f-v1.
GATES: PASS.
- OPEN, ready; base = main e9fb8cf8, 7 ahead, 0 behind.
- 28 files, all added under shows/profrod/, mode 100644.
- 7 commits, each with one 'sow: zbs-SOW-137'; both merge commits are clean (git show --cc empty).
- Body line 1 is correct. Precheck PASS on installed and main.
VERDICT: CHANGES, ONE SMALL P2. Everything else is sound:
- The previous P2-1 (the youtube block) is FIXED: chalkboard 'Where should Lucy's rule live?' (chapter 21); a truthful description with honest limits; the Ch14 text and 'we did not run Jev' are gone.
- 32 replay cards trace to 7 committed casts; casts/SHA256SUMS verifies. Each section cast equals the concatenated runs/<section>/cellNN.out byte for byte.
- 23 of 32 cards are exact prefixes of their cast.
- The 6 example cards match their receipts and request and response shas.
- Every code-card line is in itam_1019_s0*.py. Every caption number matches the recorded outputs.
- No secrets, host paths or IPs. No dangerous commands. No content uses replay.from.
- Bindings: episode sha 5774a0a1 equals the sheet; 73 cards; 73.2 min; the beats match.
OPERATOR RULING APPLIED: there are no on-screen 'recorded' labels on terminal cards. The blanked s04 lines ('replay of a recorded run: 8 real Jev calls', 'made earlier, not live; key not used here', 'arithmetic on 8 recorded answers') are allowed by the ruling.
P2-1 (new) THE BENCHMARK SOURCE LABEL IS LOST. The same 'recorded' filter also blanks s01 L13, 'recorded by the book, not run here:', above the qwen2.5 tokenizer table on 01-break and in 01-rerun's scrollback. That line is NOT a session label: it says the token counts (349, 1048, 1187, 540) are the BOOK's measurement, not run by this code. That is a benchmark claim, and honest labels still apply. Without it, a 'live-looking' terminal shows '(qwen2.5 tokenizer...) act 1048 -39%' with no source; only the spoken notes disclose it. FIX, either:
(a) exempt this line from the filter, so the card equals the recording; or
(b) put the source in the 01-break press-1 caption, e.g. 'The book measured these with a real tokenizer: JSON runs at 2.46 characters per token, and numbers at 1.70.'
Then update the episode sha lines. If the Architect rules that the spoken disclosure is enough, this drops to P3.
P3 (after class is fine):
1. List the blanked lines in the sheet's 'What is real' section. The body's 'byte for byte' is true of the casts, not of 9 cards.
2. The examples contradict the class data: 'never order mango on Fridays' vs the class's 'never from Frostline'; closing_time 7 pm to 6 pm is reversed.
3. 05-map 'Procedural: not run today' and the sheet's 'three of six' conflict with 00-ex-procedural and 00-ex-weights.
4. ex1-ex5 scripts are not committed, and the session names sections/s0X-*.py, not the repo's file names. 00-title's 'Every number ... printed by the code in the notebook' isn't true of the example cards.
5. 05-why shows the reference result before 05-reference reveals it.
6. Casts are 20 rows, cards 18 (cosmetic).
Old P3s: P3-1 (open places) and P3-4 (the 03-thu-retr say) remain; the body says 74.5 minutes but it's 73.2.
DEPENDENCY: all replay cards use kind cast, window iterm and bare:true, so engine #138 must be merged and deployed by Mon 01:00Z. Its delta (858cd166) is in Council review now.
PENDING after the P2 fix: the writing gate re-check (v8 b9a809b8); the layout gate on the deployed build; the operator's contact-sheet approval.
NOT VERIFIED: that the casts came from a real zsh pty (they are normalised; the recorder isn't in this PR); the ex1-ex5 source; rendering in the deployed engine.

ARCHITECT CORRECTION (2026-10-18, ans_4372fb7447b63249; ans_ca9c82f33e137c27): the operator's rules are (1) no provenance labels on screen and (2) the terminal is a real terminal, its recorded output replayed byte for byte. BLANKING lines inside a cast breaks (2). The blanked lines come from OUR replay wrapper's own prints, so the FIX is in the code: remove those prints from the wrapper and RE-CAPTURE the casts (a local replay, with no new Jev or API calls); the screen then equals the program's real output with no labels. Fallback, only if that isn't done by Mon 03:00Z: blank, disclose in the PR body, and fix for the publish cut. #15's 'recorded by the book, not run here' stays P2: a SOURCE citation, fixed by a full-sentence caption ('The book measured these token counts; we did not run a tokenizer.'). Council's delta checks will verify each re-captured cast equals its card byte for byte and that the wrapper no longer prints the notices.
