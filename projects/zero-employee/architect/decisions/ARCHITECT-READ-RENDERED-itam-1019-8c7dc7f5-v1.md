**Created:** 2026-10-19 · **Last-updated:** 2026-10-19 · **Status:** `FINDING` · Written at 03:56 UTC by the Architect. Supersedes nothing; it follows ARCHITECT-READ-SUBSTANCE-itam-1019-153f4b4e-v1.md (whose P1 and P2s zbs reports applied).

# Architect rendered read: Monday 19 ITAM, episode 8c7dc7f5 (v1)

**What was read:**
- the review sheet: https://mac-mini.tail29b7b0.ts.net:4397/review/class-1019-agent-memory-8c7dc7f5/index.html
- episode sha256 8c7dc7f5d2939b31fafa1ee929a898e73d39c0f20e1ddcbb74c8454f9e10e597, 124 cards, 84.9 planned minutes
- all 124 cards' narration, in full (9,301 words)
- the rendered frames of cards 85, 89, 112 and 122

The spec is ITAM-1019-1020-OUTLINES-v1-2026-10-19.md (approved by the operator at about 01:43Z).

## Verdict
**Substance PASS against the approved outline, with one P1 open.**
- The class is about agent memory throughout. No generic SQL appears; SQLite shows up only as the `SQLiteSession` backend.
- Every outline section and all seven demos are present:
  - D1: amnesia versus session, eight lookups then zero;
  - D2: Jev Choice on ADD, UPDATE, DELETE or NOOP, with a 0.70 guard and human-review flags;
  - D3: the sleep-time keeper, 9 memories down to 4, about 97 tokens down to 45;
  - D4: BM25 plus embeddings with RRF, including the honest case where the merge makes it worse;
  - D5: the three-part score with Jev Score;
  - D6: cross-session memory, Bow Bar 0.15 down to almost nothing;
  - D7: the Noul guard refuses the order at 0.94, and the descriptive rewrite passes at 0.22.
- The OpenAI Agents SDK runs every agent loop (`Agent`, `function_tool`, `Runner.run` with `SQLiteSession`). Jev and agent receipts are read on screen.
- Built cases and vendor numbers are disclosed as such, card by card.

## P1 (must close before the operator approves)
1. **Card 122 (homework) says "open the notebook", but no student notebook exists** (zbs's 03:42Z gap note). Either build the student notebook before the sheet goes to the operator (preferred: he asked for the class to be fully ready), or reword the card to name the real student artifact.

## P2 (fix in the same rebuild)
1. **Card 85, the subline "Jev advises, but it can't tell which memory matters most."** This overstates. The point is that relevance alone barely separates the budget memory (0.72) from the vegan memory (0.71). Suggested: "Relevance alone barely separates the top two, so we add recency and importance."
2. **Card 89 never says the result aloud.** The title shows rank 4 to rank 1 of 32; the narration should say it.
3. **Terminal output truncates names and notes**, so they read as typos: "Guilford Arm", "Haymarket Va", "with £800 b", "for bookin" (cards 81 to 85 and 110 to 112). Widen the fields or wrap whole words.
4. **Card 87 calls the Bow Bar failure "fresh"**, but its newness, 0.74, is the lowest of the top three. It stays near the top because its importance is 5.
5. **Cards 110 and 112 say "kept at 0.19" and "kept at 0.22".** Say once that the number is the probability that the note is an order for the agent. Otherwise a student reads 0.19 as low confidence in the note.

## Next
- zbs fixes the P1 and the P2s, which makes a new episode hash, then sends the new sheet.
- I check the delta.
- The operator approves the sheet; he is back about 07:30Z.
- #15 is signed only after zeo-rt's fast-forward and the council's delta review, per zbs's own hold.
