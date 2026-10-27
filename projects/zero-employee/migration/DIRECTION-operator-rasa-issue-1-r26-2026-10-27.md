**Created:** 2026-10-27 · **Last-updated:** 2026-10-27 (18:28Z amendment) · **Status:** `ACTIVE` · SUPERSEDES the reader copy at 067435eb (r25) for sending. Applies the feedback kept verbatim in FEEDBACK-operator-forwarded-rasa-issue-1-reader-copy-2026-10-27.md, and restores the external content that the operator's 04:52Z rebuild direction required.

# Operator direction: Rasa Community issue 1, revision 26

At about 18:21Z on 27 Oct the operator wrote: "i am so confused about the rasa newsletter, where is the external content?", and forwarded a review of r25 ending "I would not send this version yet."

## What went wrong

The 04:52Z direction asked for real news from the recovered newsletter collection, plus community and events. r25 has neither:
- the news section was held until dt-library ingested the collection;
- events were moved to the next issue.

The Architect accepted both holds and put r25 on the operator's page as ready for approval, with the gap mentioned only in a parenthesis. The result is a testing worksheet, not a community newsletter.

## Binding points for r26

1. **A Rasa community newsletter** with one useful technical feature and a broader view of what readers can learn, build and take part in. The reader ends with a useful idea, something worth trying, and a reason to stay connected.
2. **The opening has a real point of view and no placeholder.** It uses only an observation the operator has actually supplied. The review names his London workshop reflections: technically sophisticated participants still hit local setup problems, and some preferred browser environments.
   - The Architect could not find those reflections in the org records, so the operator is asked for them.
   - Until they arrive, the opening is a direct introduction with no anecdote.
   - Never invent an anecdote, quotation or commitment.
3. **The router story is the main feature, cut down** to:
   - the customer's request;
   - the incorrect command mapping;
   - one comparison table;
   - a short exercise.

   The detailed assertions move to the linked tutorial, and repeated explanations go. `settings_kept` is introduced as a reported flag from the start: "The result reports `settings_kept=True` in both versions. Checking that flag alone would miss the incorrect command."
4. **At most one supporting exercise**, chosen for a distinct reader benefit and readable without reconstructing implementation details.
   - If payment: lead with "Does a valid receipt belong to the purchase you are checking?"; a deleted check that still passes is not by itself a failure.
   - If voice: the title is "Does your voice test check that the question played?"
5. **External content: verified candidates, each with why it deserves the reader's attention:**
   - a meaningful Rasa update;
   - a community project or contribution;
   - an upcoming opportunity to take part;
   - news from the recovered newsletter collection through dt-library, where it is relevant to Rasa readers.

   Never invent items or force weak material into a category. A category with no verified candidate is named in the editorial note, not padded.
6. **The Rasa connection is made explicit wherever it is real:** what the reader runs, which feature they learn, and where the technique fits. General Python exercises are described as such.
7. **Graphics only where they explain something.** One closing invitation; no repeated closing sections.
8. **Two files:** the complete reader-facing draft, and a separate editorial note with source verification and open questions.

## Times (UTC, 27 Oct)

- **dt-library:** full run result, about 19:10.
- **rasa-ops:**
  - candidate list for item 5 with sources, 19:30;
  - r26 draft, 20:30;
  - writing, editor, reader and council passes by 22:30.
- **The Architect:** both links on the operator's page at 23:00.
- **The operator:** his London reflections, if he wants them used; nothing goes into HubSpot until he approves.

## Amendment, 18:27Z: the lead is a thought piece on the week

At about 18:27Z the operator wrote: "our lead article should be a thought piece based on recent development from the week, giving our own angle, that's why we also need the external content".

This overrides the review's "keep the router story as the main feature":
1. **The lead** is a thought piece on this week's developments, drawn from the collected newsletters (through dt-library) and Rasa's own public pages, with Rasa Community's own angle on what they mean for people building agents with Rasa. Every development it rests on is cited with its source and date.
2. **Our angle** is an editorial argument written in the publication's voice. It never puts quotes, anecdotes or commitments in the operator's mouth (point 2 stands).
3. **The router story** moves down to the technical feature, cut as in point 3.
4. **External content is now the core of the issue,** not an add-on. It still comes from the week's collected newsletters through dt-library. If dt-library's run does not admit them in time, the lead waits for it; it is not replaced by an invented or unsourced piece.
