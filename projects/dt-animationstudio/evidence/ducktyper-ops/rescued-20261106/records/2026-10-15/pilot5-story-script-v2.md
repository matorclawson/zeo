# Pilot 5 story script v2: "The score went up. What broke?" (HELD DRAFT, not rendered). v2 applies profrod-ops gate 1 edits (ans_3fcaf569545ec761); v1 was 4fce6329
Standard: COMIC-BRIEF-STANDARD-v1 (80904f16) + the Architect's swipe-past-slide-2 gate. Source note (linked, not copied): https://www.profrod.ai/notes/treat-a-model-upgrade-as-a-reviewed-change (2026-10-08, page sha256 8f7ed876...b8e9c7). Replaces the rejected text-card plan.
Cast (existing approved drawings only, per DuckTyper's SOW-48 list; poses as comic frames are UNKNOWN until operator review, so no story beat needs a new pose): Prof Rod (guide), Mator (earnest newcomer, asks the plain question), Quackster (cocky, deadpan foil, asks "what did it break?").
Story in one line: Mator is thrilled that the new AI version scored higher; Quackster asks what it broke; Prof Rod shows how to count what flipped; Mator learns to judge by that.

| # | Scene and speaker | Painted words | Words |
|---|---|---|---|
| 1 | Cover. Prof Rod, scoreboard behind him showing an arrow up. | Your AI got an upgrade. Higher score. Safe to switch? | 10 |
| 2 | Mator, proud, beside the scoreboard. | MATOR: Test score went UP! Switch now! | 7 |
| 3 | Quackster, arms folded, one eyebrow up. | QUACKSTER: Up. But what did it break? | 7 |
| 4 | Prof Rod at the desk, two identical stacks of question cards, old and new. | Same questions, both versions. Count the answers that changed. | 9 |
| 5 | Mator between two piles: one labelled fixed, one labelled broke; looks alarmed. | Example: 30 fixed. But 12 broke. MATOR: Twelve broke?! | 9 |
| 6 | Prof Rod points at the broke pile; the broken items visibly share one kind of mistake. | Read the broken ones. Are they all one kind? | 9 |
| 7 | Mator, now at the desk, checking two piles himself; Quackster beside him (expression change only). | MATOR: New version? First I count what changed. | 8 |
| 8 | Outro. Prof Rod waves; handle large. | Follow Prof Rod. Learn what to check before you switch. [HANDLE: unconfirmed, operator pending] | 10 + handle |

Every slide is at most 15 words. No jargon on any slide: "eval", "snapshot", "regression", "AISI", "paired interval" are all cut ("broke" and "fixed" stand in for regressions and fixes; "version" for model snapshot). No source URL on a slide. No quotation marks on any slide.

## Fidelity to the note (checked against the fetched page)
- Slide 4: note says run the pinned current snapshot and the candidate on the same frozen eval set, same prompt, compare item by item. "Same questions, both versions" keeps it; "same prompt" goes to the caption.
- Slide 5: b = regressions (right before, wrong now) = "broke"; c = fixes (wrong before, right now) = "fixed". The word "Example:" carries the note's "worked example" status on the slide; the full qualifier is in the caption.
- Slide 6: "If they cluster in one category... that cluster is the finding." Slide asks "Are they all one kind?"; the note's "if they cluster in one category, that cluster is the finding" goes to the caption so the slide does not overclaim.
- Slide 7: Mator now does what Quackster did (shows the change). The slogan "Judge an upgrade by what flipped, not the headline" moves to the first caption line; it is our framing, not a note quote.
- The run-the-unchanged-record-twice check is left to the caption (it needs "sampling noise", which a newcomer would not read in 3 seconds).

## Caption draft (carries all facts, qualifiers and both links)
Judge an upgrade by what flipped, not the headline. The score went up, so what broke? When an AI gets a new version, check what flipped: the questions it used to get right and now gets wrong.
A worked example, not a measurement of any model: 300 test items, the new version fixed 30 and broke 12, a net gain of 6 points, about 6 plus or minus 4 points at 95%. Use the same questions, the same prompt and the same fixed (frozen) test set for both versions, then read the broken ones; if they cluster, that cluster is the finding. First run the unchanged record twice: if identical runs already disagree beyond ordinary run-to-run randomness (sampling noise), something unrecorded is varying, so wait. Keep a record of the counts, the broken questions, both model IDs and the prompt version.
Prof Rod note: https://www.profrod.ai/notes/treat-a-model-upgrade-as-a-reviewed-change
The guide the note cites: https://developers.openai.com/api/docs/guides/prompt-engineering

## Checks I still owe or need
- Writing gate: profrod-ops reads it as a story and answers "would a newcomer swipe past slide 2?" (yes or no).
- Council primary-source check on the caption and the OpenAI guide link (the caption makes no claim about the guide).
- Slide 8 handle: operator's answer pending via the Architect.
