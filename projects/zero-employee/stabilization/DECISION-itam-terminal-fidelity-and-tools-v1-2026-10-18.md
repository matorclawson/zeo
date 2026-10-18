**Created:** 2026-10-18 · **Status:** `ACTIVE` · **Source:** the operator, about 15:20 UTC, after reviewing the Monday 19 contact sheet.

# DECISION: ITAM terminal fidelity, concrete examples, and Jev and the Agents API visible (v1)

## The operator's words (verbatim)
> "the section in class 1 where we show the types of memories have some issues: we are using the terminal, and that is ok, but it should have a terminal-like behavior, why does te terminal have that tiny text in the header "the places an agent can keep anything, and the four questions for each", it is impossible to read and is ai-slop, same for "the six places - the run", and no terminal has a header like that, this is supposed to make the viewer believe that this is a real terminal, and not a slide skinned as a terminal. Then about the content itself, it is not enough to just show some definition: "parametric the model's weights" we have to show a specific example in the form of code or model call, etc of what it is, specially if we are using here the terminal, again, a terminal is a terminal and must behave exactly like one. We heavily use that component throughout the class, the terminal component, therefore, we must validate that all there is exactly as how a regular terminal would behave, in fact, what we should be doing is running an actual terminal with our code, storing the logs and reproducting those same logs, and the component itself must be exactly like a terminal. For example there is this title "An unsure peanut answer, built by us, gets summarized away", it is tiny, and who will read that and if it is important, why keep it there and not somewhere more prominently on screen?, And in both classes there is no jev and no openai agents api. Both got lost! And we even approved a budget for this and highlighted that this was very important"

## Required outcome (classes 19 and 20 first, then every class)
1. **The terminal is a real terminal.**
   - No header, label or caption text inside the terminal chrome. A real terminal has none.
   - It shows a prompt, the commands typed, and their real output, at a readable size.
   - It behaves like a terminal: typing, then output appearing, then scrolling.
2. **Real runs only.**
   - Every terminal card replays a REAL recorded shell session: the class's own code, run in an actual terminal, with the log stored (commands, exact output, timing) and replayed byte for byte.
   - No hand-written terminal lines.
3. **A concrete example per memory type,** as code or a real model call, not a definition:
   - parametric: a model call answering from its weights;
   - context: the messages sent;
   - records: a SQLite write and read;
   - episodic: an embedding search;
   - procedural: a skill or tool file used;
   - hosted: an Agents API session.
4. **Jev and the OpenAI Agents API are VISIBLE:** their real code and real calls run in the terminal, from the recorded real runs, within the approved cap. Brief v3 made both central, and they must not hide behind result tables.
5. **Important statements are prominent.** A card's key message (for example "An unsure peanut answer, built by us, gets summarized away") sits in large type outside the terminal, never as tiny chrome text.

## Unacceptable substitutes
A slide styled as a terminal; summarized tables in place of the calls; definitions without examples; tiny titles.

## How compliance is shown
- Every terminal card cites its recorded session log (path plus sha256), and the replay is byte-identical to it.
- The component has no in-chrome text.
- The contact sheet shows the Jev and Agents API code and calls.
- The operator's look is the final pass.

## The miss, recorded
The Architect's read checked the text and the arithmetic, not the rendered terminal behaviour or the brief's named tools. spar-B missed it too. The class quality gates gain two checks: terminal fidelity, and the brief's named tools visible on screen.

## Addendum 15:35Z: McKinsey-style wording for ALL content (the operator)
> "i am also tired of that very weird AI-style for headers that is very keyword driven and punctuated like "Six tests. One Try. The Result" humans don't write slides or content like that. Instead, we must follow the mckinsey style for how we structure our content and how we word it, a mckinsey presentation would never use that, for example the class on tuesday is titled "same task, two memories" what? or later one terminal has the title "six stores, four questions each, and one task for two of them". Again, this is not how humans communicate, absolutely nobody writes naturally like that nor teaches like that nor presents content like that"

**Rule, binding for every class, the masterclass, newsletters and decks:**
- **Action titles:** every card or slide title is ONE complete, natural sentence that states the takeaway, the "so what", in plain grammar. For example: "A rule that lives only in the conversation disappears once the window fills up". Not "Six places. Four questions."
- **No keyword fragments,** no clipped phrases strung together with periods or middle dots, no "X, Y, and Z for W" headline riddles, no label-style headers like "THE RUN" or "BEAT 2 · THE BREAK".
- **The pyramid principle:** the answer first, then the supporting points in a logical order. The titles read in sequence tell the whole story.
- **Class titles name what the student will learn,** in a sentence or a clear noun phrase. For example: "Where an agent should keep a fact so it is not lost". Not "Same task, two memories".
- **Body text** is short, complete sentences, the way a good teacher speaks.
- **Compliance:** the writing gate (profrod-ops) checks that every title is a full-sentence action title and refuses keyword fragments. The read-aloud checks that it sounds like a person speaking. The operator's look is the final pass.

## Addendum 15:45Z: no provenance labels on screen (the operator)
> "the terminal in zbs it is always recorded calls from real sessions, we never know what can go wrong, however, we don't write this on screen, you often write that "recorded run on this mac" or similar, nobody does that in real life"

- **Rule:** the terminal ALWAYS replays recorded real sessions; that is the standing method. NOTHING on screen says so.
  - No "recorded run on this Mac".
  - No "replay of a recorded run".
  - No "not live; key not used here".
  - No "Recorded run: s01 cell 7".
  - No "recorded on <date>".
- **Where provenance goes instead:** it stays in the episode's receipts and records (the session log path plus its sha256), where the gates check it. The screen shows only what a real terminal shows.
- **Where a case is our own construction,** for example a typed probability: the speaker's narration says so naturally; the terminal does not.
- **This SUPERSEDES the Architect's earlier instruction** to label the Agents API fallback "recorded run, 2026-10-17" on the card.
