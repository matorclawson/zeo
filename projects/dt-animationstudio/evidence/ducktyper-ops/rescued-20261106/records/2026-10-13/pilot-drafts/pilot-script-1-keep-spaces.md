# HELD DRAFT, not rendered. Pilot note 1 of 3: keep-spaces
Source (linked, not copied): https://www.profrod.ai/notes/keep-spaces-in-your-shell-test-fixtures (2026-09-27)
Status: script only. No engine run. No voice chosen (operator checkpoint: rime/egbert audit). Claims checked against the note on 2026-10-13.

Meaning to keep: a results script can look fine on clean names yet silently drop runs with awkward names; the table still looks complete but n and the mean change. Inventory to keep: names `lr 3e-4.jsonl` (space), `-seed1.jsonl` (leading dash), `it's.jsonl` (quote), `plain.jsonl`; expected 4 rows, mean 0.75; also empty and missing runs folders.

1. The table looks complete. Caption: "Your results table is full. Is it the right table?"
2. Four run files in a folder; one name has a space, one starts with a dash, one has a quote.
3. A script quietly skips two of them. Caption: "A silently dropped run is worse than a crash." (quote from the note)
4. The mean moves and n shrinks, with no warning.
5. Build the checkable fixture: scores 1, 0, 1, 1. Caption: "4 rows, mean exactly 0.75."
6. Ask Claude Code for a test; the first version may fail on a name. Caption: "That failure shows the test is working."
7. Add two edge cases: empty folder, missing folder. Both must give a clear error, not zero rows or NaN.
8. Takeaway: "Test the awkward names directly." Link: the note.
