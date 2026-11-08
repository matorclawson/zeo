**Created:** 2026-10-29 · **Last-updated:** 2026-10-30 · **Status:** `ACTIVE`

# Operator direction: a 300-topic, one-slide concept comic series for profrod.ai, and editor seats beside the maintainer seats in dt-animationstudio

Received in chat at about 23:15 UTC. His words, verbatim (the file listing is summarised):

> for profrod.ai as a single post series, i want that we take from /Users/rodbot/Downloads/svg [300 SVG files, Accuracy.svg to Zero-One_Loss.svg] a 1 comic slide per svg within the profrod universe with the characters and everything per topic, we have in total 300 items, so this could give us almost a year of daily posts, in 1 slide, we have to explain that concept using our trio cast and it must be on-brand and in-universe. There is a lot to do with the profrod comics and i feel and fear that we have there a massive bottle neck, as we don't have the comics for the newsletter, we don't have the comics for the latest post on document processing pipelines, and we still need to continue making progress in improving them in general, thus, you need to open more seats for this, on dt-animationstudio, we had 3 seats, one for animatedepisodes, another one for comic slides and another one for hud, but it looks like these need to be maintainer seats and there needs to be editor seats too, such that for the animated comics on seat is focused on the topic of improving the memory consumption and in general making the visual world richer, etc, and the other one focuses on delivering that massive backlog of content pipeline taht we have

## 1. The concept series (daily single-slide comics)

- **Topics:** the 300 concept names taken from the file names only, kept as CONCEPT-SERIES-TOPICS-300-2026-10-29.txt beside this record. That covers 300 machine-learning, statistics and math concepts, from Accuracy to Zero-One Loss.
- **Originality (Architect's condition):** the SVGs are a third-party, hand-drawn flashcard set dated 2018, with no licence in the files; the style matches a commercially sold set. So the set is used as a **topic list only**. Each slide is our own explanation, drawn in the profrod universe by the trio cast. It never copies, traces or paraphrases the card's drawing, layout or sentences. Standard math notation is fine. The SVGs stay on the Mac mini and are never committed to a repository or published.
- **Each slide:**
  - one 16:10 comic slide in the profrod brand (the chalk look, the site fonts, the watermark), with the trio cast explaining one concept correctly;
  - a short post caption, checked by dt-proofreader;
  - made through the doorbell `zeo make comic-slide --for profrod` once it exists.
- **Publishing:** one a day through the app.zeo.ac calendar and his daily list approval (his 22:40 decision). Nothing goes out without that approval.
- **Pilot first:** 7 slides for his look (a week's worth), side by side with a profrod.ai figure. The other 293 follow only after his yes on the pilot.

## 2. Studio seats: maintainers improve the engine, editors deliver content

- **Maintainers** (the three existing seats: dt-comic-slides-maintainer, dt-animated-comics-maintainer, dt-hud-maintainer) are re-chartered to the **engine**:
  - memory use (the comic run's under-2 GB target);
  - the type errors and the single fix PR;
  - a richer visual world, render speed and quality.

  They do not carry the content queue.
- **Three new editor seats**, which **deliver content** through the engine and the doorbells:
  - **dt-comic-slides-editor:** issue 1's four newsletter comic slides, the six slides for the "If the model will eat it all" post, and the 300-topic concept series;
  - **dt-animated-comics-editor:** animated episodes;
  - **dt-hud-editor:** HUD content.
- **Register first, then run:** zeo-rt-seats registers each editor seat in the seat registry and the seat-to-project register (project dt-animationstudio), starts it with its charter, and reports its identity and mailbox. ducktyper writes the three editor charters, and DuckTyper stays the engine owner.

## Addendum 1, 30 Oct 02:40Z: text first, rendering last; the series is called "core concepts flashcards"

The operator, about 02:45 UTC, verbatim:

> the first step is that we collect a list of which are those concepts and convert into katex what is inside each of them, and then after that, we provide what will be on each of the comic slides or panels in a markdown format, and only until we have that, we render the comic slides, we need first the 300 as markdown with a proposal of what goes inside each of them, such that the external council can provide feedback, this will be core concepts flashcards

Order, replacing the pilot-first order above:

1. **Concept list and KaTeX (step 1).** For each of the 300 SVGs: the concept name and every formula on the card, transcribed into KaTeX, checked by rendering. The SVGs hold no text (all outlined vector paths), so each card is rendered to an image locally and read. This file is an internal reference: it holds the mathematics (standard notation, not anyone's expression) and no sentences or drawings copied from the cards. Neither the SVGs nor their renders are committed or published.
2. **Slide proposals (step 2).** For each concept, in Markdown: the one-line idea, the KaTeX the slide shows, the panel-by-panel proposal with the trio cast (who says what, what is drawn), one common mistake it corrects, and the caption. Written in our own words.
3. **External council.** All 300 as one Markdown packet at a commit-pinned link on his page, for the external council's feedback.
4. **Rendering only after that,** by dt-comic-slides-editor through the engine, starting with the slides the feedback clears.

Owner: profrod (profrod.ai content) for steps 1 and 2, with dt-proofreader reading the text and checking every KaTeX formula renders. Home: the private org-profrodai records, under projects/profrod-site/core-concepts-flashcards/. Dates: step 1 complete Fri 30 Oct 18:00Z; step 2 complete Sat 31 Oct 18:00Z; the packet on his page the same hour.

**Confirmed by the operator, 30 Oct about 02:50Z:** "yes, their wordings and drawings are never copied, as this must be native in-world on-brand of a profrod comic". Source cards for reading: /Users/rodbot/Downloads/png_print (299 PNGs plus 10 identical duplicates; Limit_Of_A_Function only as SVG).
