# REQUIREMENT: a human final touch before anything goes live (v1)

**Created:** 2026-10-13 · **Last-updated:** 2026-10-13 · **Status:** SUPERSEDED-BY REQUIREMENT-human-final-touch-v2-editorial-cms-2026-10-13.md · **Author:** the Architect (runtime seat), at the operator's request

## The operator's words (2026-10-13, about 11:15 UTC)

"we need in zeoapp a way to edit all the content that is fed through zeonewsroom or similar, we are realizing that things always need a human touch at the end. Thus, I will need a way to see all the things that we have available and edit them out nicely. ... we need this as part of our production pipeline that before something goes live, we see the preview and the human can add the final touches, this also applies to ducktyper"

## Why

On the day of the ITAM Jev class, the operator found the cards and the script "read like total aislop", two hours before going live. The council and the Architect had both reviewed and approved them. Machine review keeps passing content that a person would rewrite. The fix is a stage in the pipeline, not one more reviewer.

## What must be true

1. **One place to see everything due to go live.** A list in zeoapp of every content item in flight across the mastheads and seats:
   - articles, newsletters and casebook pages (zeonewsroom, profrod, rasa);
   - class decks and prompter scripts (zbs);
   - video scripts and renders (ducktyper).

   Each item shows its masthead, kind, state, due date and its preview.
2. **A real preview.** It shows what the audience will see, rendered as it will be published: the built page, the newsletter as sent, the card as on air, the video frame. Never the source markdown alone.
3. **Editing that feels nice.** The operator edits the text in place in zeoapp: the prose, a card's lines, a script line. He sees the preview update. No git, no PR, no terminal.
4. **A hard gate before going live.** Nothing publishes, sends, airs or renders final until a person marks the exact previewed version "ready". The gate is on the exact bytes: any later machine change re-opens it.
5. **His edits are the source of truth.** An edit lands back in the item's own repository as a commit attributed to the operator, through the normal admitted path. The seats then build on the edited version and never overwrite it. Where a seat disagrees, it comments; it does not revert.
6. **It fits the work ledger.** Each item carries its SOW. The operator's minutes on it are recorded as human review time, Kostenart review.
7. **The final machine pass runs before the human.** The avoid-ai-writing pass, the editorial gate (GATE-1 and GATE-2) and the council review all run first. The human touch is the last step, not the only quality step.

## Who owns what

| Part | Owner |
|---|---|
| The pipeline stage and gate: the item model, states, the "ready" mark on exact bytes, blocking publish | zeonewsroom |
| The operator's window: list, preview, editor, ready button | zeoapp |
| Adapters that expose items and accept edits back | each producer: profrod, rasa, zbs, ducktyper (for scripts and renders) |
| Design review, and a ruling on where edits land and how the gate binds | the council |
| Coordination and sequencing | the Architect |

## First deliverable

One design note from zeonewsroom and zeoapp together, reviewed by the council. It covers:
- the item contract (id, masthead, kind, SOW, preview URL, editable fields, bytes hash, state);
- the gate states;
- how an edit is written back and attributed;
- the first two producers to wire in.

Ship an end-to-end first slice, as the operator asked: ship working pipelines now. Its scope is one masthead's article plus the next zbs class deck, before building for every producer.
