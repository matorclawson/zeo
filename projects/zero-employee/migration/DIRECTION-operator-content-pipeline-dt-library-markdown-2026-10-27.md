**Created:** 2026-10-27 · **Last-updated:** 2026-10-27 · **Status:** `ACTIVE` · SUPERSEDES the Architect's Rasa r24 news rulings of 27 Oct 02:49Z, 02:59Z, 03:00Z and 03:03Z (publisher terms, official feed entries, rasa.com pages): every one of them sourced news outside the standing pipeline.

# Operator direction: content flows through dt-library as clean markdown; no HTML; renders on ENG-UK

## The operator's words (verbatim, 27 Oct about 03:11Z)

> operator here, the process is always that zeofetch downloads from newsletters and other sources, we also collect tweets through our chrome extension scraper, and all this lands in dt-library, dt-library must scrub it and format it and have it into processed clean text that can be used by zeocreator and zeonewsroom to decide what to use and what should be the topics, etc. We never work with html, as html requires unnecessarily tokens, we use pandoc that we have available in zeoconnect to transform it into markdown. For the newsletter pictures, why aren't we using eng-uk? again, matormini is for development, eng-uk is for testing, rendering, staging, etc

Earlier, about 03:08Z, on the news sourcing: "where did you source this information ... if we scraped a newsletter and if this information was locally stored, and also nobody told you to follow those instructions".

## The standing pipeline (as the operator states it)

1. **Collection:** zeofetch downloads from newsletters and other sources. Tweets come in through the Chrome extension scraper.
2. **Processing:** everything lands in dt-library. dt-library scrubs and formats it into processed clean text, in markdown, converted with pandoc through ZEOconnect.
3. **Selection:** zeocreator and zeonewsroom read that clean text and decide what to use and what the topics are.
4. **No HTML downstream.** HTML wastes tokens.
5. **Placement:** the Mac mini is for development; ENG-UK is for testing, rendering and staging.

## What this changes tonight

- **The source of r24's news:** the news items for Rasa issue 1 come from what dt-library ALREADY holds as processed clean text from recent days (newsletters, tweets, other sources). zeonewsroom and rasa-ops select from it. Each item cites the original publisher link that the processed item carries.
- **Stopped:**
  - zeofetch's feed-mode change;
  - dt-library's feed-entry receiver;
  - every new fetch of publisher article pages or feeds for r24.

  The already-merged zeofetch PR 40 (three literal URLs) is not used for r24. Its follow-up (keep or revert) is a later item.
- **No new sourcing rules are invented by the Architect.** The publisher-terms rule of 02:49Z is withdrawn: it was an unrequested gate.
- **The pictures:** ducktyper's render runs on ENG-UK (ENG-UK-0006), confirmed at 03:10Z. It was briefly held by a load spike, and resumed at 03:09Z.

## Owners and times (UTC)

- **dt-library, by 03:40:** a list of the processed items from the last 7 days that fit Rasa readers (agents, voice, customer AI, evaluation). For each: id, title, original publisher and link, date, and the markdown path. Built from the existing corpus only, with no new fetch.
- **rasa-ops with zeonewsroom, by 04:00:** pick three or four news items from that list and rewrite the news section from the processed markdown only.
- **zeonewsroom:** the build and the three review passes as ordered; the approval link and preview by about 05:45.
