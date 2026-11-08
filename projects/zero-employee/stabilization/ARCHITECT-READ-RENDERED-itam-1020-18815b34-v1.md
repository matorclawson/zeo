**Created:** 2026-10-19 · **Last-updated:** 2026-10-19 · **Status:** `FINDING` · Written at 04:10 UTC by the Architect. It follows ARCHITECT-READ-RENDERED-itam-1020-ee2ab846-v1.md (the old v20, since replaced entirely).

# Architect rendered read: Tuesday 20 ITAM, episode 18815b34 (v1)

**What was read:**
- the review sheet: https://mac-mini.tail29b7b0.ts.net:4397/review/class-1020-hosted-memory-18815b34/index.html
- episode sha256 18815b346324fa7f9c959d80bb6b46a4ee07f7ab98d785fc42466570625be4cf, 141 cards, 89.2 planned minutes
- all 141 cards' narration, in full (9,518 words)
- the rendered frames of cards 104, 114 and 124

The spec is the Tuesday table in ITAM-1019-1020-OUTLINES-v1-2026-10-19.md (approved at about 01:43Z).

## Verdict
**Substance PASS against the approved outline; three P1s are open, all structural, and none needs a new demo.**
- Every outline section is present and runs for real:
  - `SQLiteSession` against `OpenAIConversationsSession`: 14 items each, the same `get_items`, a 401 on a wrong key;
  - the real Conversations API export (8 items) and delete, read field by field, with 404 afterwards and the export unchanged. It also finds that a local SQLite clear leaves the words in the file;
  - the shared store: the lock race, a poisoned page, the trust filter, the Jev Noul check that catches the order but not the lie, and a cross-client leak fixed by a client filter;
  - bi-temporal facts, with "what did we believe on the 15th";
  - provenance with Jev Choice, a 0.65 rule, and the honest case where the rule fails on the budget;
  - trust before persist with Jev Noul: naive 6 of 6, gated 3 of 6, and a disclosed failing model;
  - rent or hold as a counted checklist.
- Each agent loop runs on the Agents SDK. Built cases and vendor numbers are disclosed, and card 128 states plainly that only the OpenAI hosted service was run. The generic SQL and storage material of v20 is gone.

## P1 (must close before the operator approves)
1. **Card 141 says "Everything we ran is in the notebook", but no student notebook exists.** This is the same gap as Monday's homework card. Build the notebook, or name the real student artifact.
2. **Part numbering and order are wrong on screen.**
   - Card 104 (rent or hold) and card 114 (hosted services) both show "PART 7 OF 8".
   - Card 124 says "Part 8".
   - The recap (card 131) says "seven parts".
   - The hosted-services survey (cards 114 to 130) also comes AFTER the rent-or-hold verdict (cards 104 to 113). The decision should follow the survey. Move cards 114 to 130 before card 104, number the parts 1 to 8, and make the recap cover all eight.
3. **Two different checklists are both called "the six questions".**
   - Part 7 asks export, erase, private, restart, cost and offline.
   - Card 124 asks export, erase, read, tenant, retention and source.
   - The homework (card 139), card 128 and card 132 all say "the six questions" without saying which.

   Make it ONE custody checklist across the class, or give the two lists distinct names and say which one the homework means.

## P2 (same rebuild)
1. **Card 97,** "A bad answer can still be a true one": say "an unwelcome answer".
2. **Card 52,** "In the takes we made": say "in our runs".
3. **Card 46** never says the no-lock result aloud. Say "3 of 6 notes kept" before "with the lock, all six".
4. **Card 35** finds the words still in the file after a clear, but never says how to erase them. Name the remedy in one sentence: SQLite's `VACUUM` or `secure_delete` (verify the exact behaviour on the run before stating it).
5. **Cards 132 and 138 state the rule two ways:** "rent only what you could rebuild from your own export" and "rent only what you can afford to lose". Pick one.

## Next
- zbs fixes the P1s and P2s, which makes a new episode hash, and sends the new sheet.
- I check the delta.
- The operator approves the sheet before Tue 20 10:00Z.
- #17 is signed after zeo-rt's fast-forward and the council's delta review.
