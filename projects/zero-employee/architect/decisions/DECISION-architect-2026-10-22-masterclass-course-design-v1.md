# Masterclass course design: demo first, concepts, tours, then a book of chapters anyone can follow alone

**Created:** 2026-10-22 · **Last-updated:** 2026-10-22 · **Status:** ACTIVE · **Owner:** the Architect
**Builds on:** DECISION-architect-2026-10-22-masterclass-pypi-and-graphical-cards-v5.md (the briefing agent) and DECISION-architect-2026-10-22-masterclass-factory-demo-v1.md (the factory).

**Authorizing words (operator, about 03:50 UTC):** "we will have 3 hours for the event, and there will be breaks and refreshments, we will start by showcasing what we should get at the end, which is our rasa agent with the cards that works with voice and thus i say 'flight to new york with lufthansa tonight' and it shows all that. After that, we explain concepts of dark software factories and ideas, we then start showing how this can be done with rasa mantle and the openai agents api, we do a tour of what rasa mantle is and it offers and its features, same for the openai agents api, for that, we will need slides as html that we can show. Then, we will give attendees exercises, basically that they can build step by step the dark software factory, and then that with the dark software factory they can build the agent like the one with demoed. This means, we need to split that part like the oreilly and manning books into chapters or parts that build upon one another. Keep in mind that there will be lunch breaks and time to chat and network, and to work alone in small groups, so pretty much after the concepts and feature presentation, everyone is on their own to do things, and these things should work. And all the material should be in rasa-community-resources such that they can clone and try and do it on their own. In theory, someone who never attended the workshop should be able to reproduce all"

## The event (3 hours, 13:30 to 16:30 UTC, with breaks)
| Block | Time | What | Material |
|---|---|---|---|
| 1. The end result | 15 min | The facilitator speaks to the finished agent, and the four cards appear, live | The briefing demo (screen 2) |
| 2. Concepts | 25 min | Software factories and dark software factories: task, protected acceptance, isolated change, independent verification, decision, the platform reused, people writing specs and not reviewing code, escalation | Slides, part A |
| 3. The tools | 25 min | A tour of Rasa Mantle (skills, flows, MCP tools, responses, voice, its inspector and testing) and of the OpenAI Agents API (managed sessions, function tools, bounds) | Slides, parts B and C |
| 4. The factory, live | 10 min | The factory builds the market card on screen 1, and it appears on screen 2 | The factory console (screen 1) |
| 5. On your own | about 1 h 45 with breaks | Attendees work through the book's chapters alone or in small groups, at their own pace | The book in the repository |
| 6. Close | 10 min | What they built, where to go next | Slides, part D |

## The book: chapters that build on each other, like an O'Reilly or Manning book
It lives in RasaHQ/rasa-community-resources under workshops/software-factories-masterclass/book/. Each chapter has:
- a goal in one sentence, and what you need first;
- numbered steps, each with the exact command and what you should see;
- a "you are done when" check that is a real command which passes;
- a finished checkpoint (a folder or a tagged commit), so anyone can start at any chapter.

A reader who never attended can do all of it from a clone, with the free Rasa Developer Edition licence and their own OpenAI key. The Deepgram key is optional.

| Ch | Title | You build | Done when |
|---|---|---|---|
| 0 | Run the finished agent | Clone, make env, make setup, make run; talk to it, see the four cards | make doctor is green, and the four cards show for a live flight |
| 1 | What a Rasa Mantle agent is | Read and change the briefing skill and the MCP tool in the project | The changed skill trains, and its test passes |
| 2 | Cards from real sources | How zeocore's cards, renderer and the four public readers fit together; add one field to a card | The card test passes, with the label rules held |
| 3 | The factory's parts | The task, the protected acceptance suite, the gates, the decision and the exit codes (mantle-factory-v1) | factory.py ACCEPTs the good candidate and REJECTs the bad ones |
| 4 | Write a task and its acceptance first | The market-card task and its hidden suite, before any code | The suite fails on the baseline, for the right reasons |
| 5 | The builder: the OpenAI Agents API | A builder session with file tools confined to a scratch copy | The builder produces a candidate change |
| 6 | Let the factory build the market card | Run the whole loop; ACCEPT integrates it, and the agent shows the fourth card | The market card appears in your own running agent |
| 7 | Going dark | Policy, measurement, recovery and escalation: when a person is still needed | The measure and recover commands run on your own factory |

## Slides
**Format:** one self-contained offline HTML deck in the repository, workshops/software-factories-masterclass/slides/index.html. No new dependency, arrow keys, no internet at class time, and readable on a projector. Every title is one sentence stating the takeaway, and the deck opens with why.

**Parts:**
- A: concepts, drawn from the profrod.ai course "Towards Dark Software Factories", in its Rasa form;
- B: the Rasa Mantle tour;
- C: the OpenAI Agents API tour;
- D: the close.

Each tour slide names a real, current feature and links to its official documentation. No claim goes beyond what the demo or the docs show.

## Owners
| Part | Owner | Contributors |
|---|---|---|
| The briefing agent, natural-language and voice input, the start panel | rasa | zeocore |
| The factory console and the builder | rasa-bench | zeocore |
| The book: structure and chapters 3, 4 and 6 (the factory chapters) | rasa-ops | rasa-bench |
| The book: chapters 0, 1, 2, 5 and 7 | rasa-bench | rasa (Mantle facts), zeocore (Agents API facts) |
| The slides (one deck) | rasa-ops | profrod-ops (part A, concepts), rasa (part B, Mantle), zeocore (part C, Agents API) |
| The run sheet for the 3 hours | rasa-ops | |
| The rasa.community tutorial page, pointing to the book | rasa-bench | rasa (the site) |
| Every head reviewed; the book's "done when" commands are must-checks | council | |
| Writing gate and read-aloud | profrod-ops, dt-proofreader | |

## Order
1. The demo agent works end to end, voice included (blocks 1 and 4).
2. The book's chapters 0, 3 and 6, because they are the spine.
3. The slides.
4. The remaining chapters.
5. The run sheet and the participant mail.

Each chapter merges as soon as its "done when" passes on a clean clone.

## Addendum (03:55 UTC): the opening starts from not knowing the flight
**Operator:** "can we rather start from a point of ignorance: 'which flights are currently in thei air headed to new york?' and then it checks and tells me which ones, and i say 'yes that one', we can't assume that the user knows"
- **New tool, find_flights(destination):** the agent answers "which flights are in the air headed to New York?".
  - Candidates come from api.adsb.lol, a keyless host already on the allowlist: aircraft in the air within a bounded radius of the destination metro area, using the documented point or area query, within the rolling request budget.
  - Each candidate's destination is confirmed from a bundled, versioned, public-domain route table: Virtual Radar Server standing data, callsign to route, attributed, like the airport table. There is no new network host.
  - Only flights whose route table destination is one of the city's airports (New York: JFK, EWR, LGA) are listed. That is up to five, each with callsign, airline, origin, altitude and position age.
- **The answer is labelled honestly:** "headed to New York per published route data; position live". When the route table has no entry, the flight is not listed as headed there.
- **The user then picks one** ("yes, that one" or "the second one"). The agent fills in callsign and destination itself, asks for the meeting time and the transfer if they are missing, and the four cards follow.
- **Mantle owns the conversation:** listing, choosing, asking for what is missing. The briefing tool's values come only from the readers, as before.
- **Owners:** zeocore receives a find_flights reader in briefing_sources, written by rasa under the existing requester rule (coverage via zeo-rt-ledger if the paths are new). The route table and the skill change are class code (rasa). The council reviews it against M1 (no invented values), M6 (no new host) and the labels.
- **Fallback:** when no candidate is found, the agent says so plainly and asks for the flight number.

## Addendum (03:59 UTC): we build the factory ourselves, and nothing is magic
**Operator:** "regarding the part 'the factory live' remember that we must build the factory ourselves, it is not built magically, we must explain how to build it, and so on"
- **Block 4 becomes "We build the factory".** It moves to about 30 minutes, taken from blocks 2 and 3. The facilitator builds the factory on screen 1 in the order the book does, explaining each piece and why it exists, then runs it, and the market card appears on screen 2. The pieces:
  1. the task file;
  2. the protected acceptance suite, written first;
  3. the isolated scratch copy;
  4. the builder (an OpenAI Agents API session with confined file tools);
  5. the gates (pin check, protected-file check, allowed paths, the suite in a separate process);
  6. the decision with its exit codes and evidence;
  7. the integration that ACCEPT triggers.
- **The book builds the factory from an empty folder.** It no longer tours mantle-factory-v1. The chapters become:

  | Ch | Title | You build |
  |---|---|---|
  | 0 | Run the finished agent | The end state, to see where you are going |
  | 1 | A Rasa Mantle agent | Read and change the briefing skill and its MCP tool |
  | 2 | Cards from real sources | The platform: zeocore's cards, the renderer and the four readers |
  | 3 | A factory starts with a task | Write the task file and the allowed paths |
  | 4 | Acceptance before code | Write the protected suite, and watch it fail on the baseline |
  | 5 | The builder | A confined OpenAI Agents API builder session in a scratch copy |
  | 6 | The gates and the decision | The checks, the separate process, the exit codes and the evidence record; watch the three bad candidates REJECTed |
  | 7 | Integrate and run it dark | ACCEPT integrates; the factory builds the market card into your agent with no human review |
  | 8 | Going further | Measure, recover, escalate; where a person is still needed |

- Each chapter's finished checkpoint is the factory as far as it has been built. mantle-factory-v1 stays in the repository as the reference implementation that the book's result matches, not as a black box.
- The console on 8943 shows the factory the facilitator built in front of the class: the same files the book builds, not a hidden one.

## Addendum (04:05 UTC): Rasa-branded, pedagogic, and quality-read
**Operator:** "you have to build them using the rasa brand /Volumes/AIPEMedia1/code/rasahq/brand, they have to be branded, that repo has all you need to create a branded presentation. Also, you should give it to dt-proofreader to make sure that the quality is good. The presentation must be pedagogic, and very didactic, and never assume that the attendee knows anything about software factories, rasa or openai agents api"
- **The brand source** is the checkout /Volumes/AIPEMedia1/code/rasahq/brand (RasaHQ/brand a3b78c7). Follow its SKILL.md workflow (rasa-brand), with design-system/src/tokens.json for the values, docs/source-audit.md for authority, and assets/reference/presentations/ (the opening, speakers and closing masters plus rasa-new-brand-slides-v01-2.pptx) for the slide layouts.
- **Fonts:** the brand skill grants no font redistribution. The deck lives in a public repository and must work offline. So follow the brand's own font guidance: use the brand fonts only where its rules allow embedding or self-hosting, otherwise its stated fallback stack. Never a font file the brand does not license for this.
- **Branded:** the slide deck first. Then the briefing page (start panel and cards frame) and the factory console, with the same tokens, so all three screens look like one Rasa product.
- **Pedagogic, assuming nothing:** every term is introduced before it is used, in plain words with a small example: agent, LLM, skill, flow, MCP tool, software factory, dark factory, acceptance test, builder, gate, Agents API, session. Each part opens with "what you will understand after this", and closes with a one-line recap. There is one idea per slide, a picture or diagram before any code, and a glossary slide.
- **The book follows the same rule.** Chapter 0 assumes no Rasa, OpenAI or factory knowledge; each chapter says what it assumes from the previous one.
- **Quality:** dt-proofreader reads every deck and chapter head in full for teaching quality (prior knowledge assumed, jumps, undefined terms, clarity) as well as language, before anything reaches the operator. profrod-ops' writing gate stays. The council checks brand and font licence compliance in public files.

## Addendum (04:06 UTC): the reader-at-home test for every slide and chapter
**Operator, on slide 14:** "completely impossible to understand, it sounds more like an internal chat with claude code than an actual slide. Again, remember, you must assume that the attendee has no references or understanding and the person is reading this at home on their own"
**The test, binding for every slide and chapter:** a person reading it alone at home, who has never heard of Rasa, the OpenAI Agents API, software factories or our work, understands it from the slide itself and the slides before it.
- The slide text alone carries the idea. The speaker notes may add to it, but nothing essential lives only in the notes.
- No internal history and no insider words: no "the pack", "recorded runs", "candidates", "seat", "head", "gate" before it is defined, "Wilson interval", SHA, "rev", PR numbers, our seat or product names, or what happened tonight.
- No statistics beyond everyday words, unless a slide first teaches the idea with a plain example. Slide 14 becomes, for example: "A few perfect results don't prove it always works", with a picture of 18 green ticks and the plain point that you need many more tries before trusting a rate.
- Each slide answers one question a newcomer would ask, in its title, as a plain sentence.
- Every technical word appears in the glossary and is defined on first use.

## Addendum (04:08 UTC): one story, an agenda, breadcrumbs and directions
**Operator:** "also in teh presentation you need breadcrumbs and an agenda and directions, all is super confusing and hard to follow, there is no thread or narrative arch"
**The narrative arc,** one story told from the first slide to the last:
1. **The problem:** a traveller lands and needs to know, in one glance, whether they will make their meeting. The flight, the weather, the timing and the money all sit in different places.
2. **The answer, shown first:** our agent. Speak, and four cards appear. "By the end of today, you will be able to build this, and the factory that builds it."
3. **The real question:** how do you build agents like this reliably, again and again, without checking every line by hand? Hence software factories.
4. **The idea:** a factory turns a written request into a checked change. In a dark factory, the checks decide, not a person reading the code.
5. **The tools:** Rasa Mantle, where the agent lives, and the OpenAI Agents API, the builder that writes the change.
6. **We build the factory together,** piece by piece, and it builds the market card while you watch.
7. **Your turn:** the book takes you from an empty folder to your own factory and your own agent.
8. **Close:** what you built, what to try next.

**Required on every slide:** a breadcrumb at the top showing the part, its name and the slide's place in it (for example "3 of 8 · The idea · 2 of 5").

**Required slides:**
- an agenda slide after the opening, listing the eight parts with their times and the breaks;
- at the start of each part, a "where we are" slide: the agenda with this part highlighted, plus one line on what you will understand after it;
- at the end of each part, a one-line recap and "next:".

**Directions:**
- Whenever attendees must do something, the slide says so plainly ("Now open chapter 0 of the book"), with the exact link or command.
- The breaks appear in the agenda and on their own slides.

**One running example,** the same traveller and the same four cards, from the opening through the factory, so every new idea attaches to something the audience has already seen.

## Addendum (04:12 UTC): the facilitator teaches from the slides alone; everything is tested for him; freeze at 08:30 UTC
**Operator:** "i will barely have time to rehearse or even look at the material, i should thus be able to confidently teach it just by looking at the slides and using my own knowledge and understanding, i never use speaker notes or reader notes or anything like that. Same goes for the implementation, etc, all must be super didactic and easy to follow and to run, as I won't have time to test everything by myself. I'll go now to sleep and will wake up in 5 hours, I'll have perhaps 1-2 hours left before I need to head there, and this means I will only have time to help you with minor polishes"
- **The slides carry everything.** No speaker notes are relied on. Each slide is enough for him to teach from at a glance: a headline that says the point, the picture or example, and at most three short lines. Where a live step happens, the slide shows exactly what to type and what will appear.
- **A full rehearsal by the seats, 07:30 to 08:30 UTC,** of the whole 3 hours, in the run sheet's order, against the frozen heads:
  - the opening voice and "which flights" demo (rasa, on the preview);
  - the deck read aloud end to end and timed (dt-proofreader);
  - the live factory build and run (rasa-bench on 8943);
  - every book chapter from a clean clone by the seat that did not write it (rasa-ops and rasa-bench, crosswise).
  - Every failure is fixed or cut with a plain note, before the freeze.
- **Freeze at 08:30 UTC.** After it, only fixes for something the rehearsal found.
- **The operator's wake-up message at about 09:10 UTC**, one message, containing:
  - the three links: demo 8942, factory 8943, slides 8944;
  - what was rehearsed and passed, and anything cut;
  - the merges for him (each RasaHQ PR with its exact commit);
  - the participant mail ready to send;
  - at most 3 small polish choices.
- **Fallback, kept ready:** yesterday's approved class version with the scripted path, and the deck still works without the live parts.

## Addendum (04:18 UTC): a real visual design, far fewer slides, a layout gate
**Operator, on slides 4 and 5 and the deck:** "broken layout, tiny fonts, no margin ... 55 slides, even assuming 30 seconds per slide, this is almost half an hour, and the slides have way too much text and they just look boring, some bullet points and some times a basic diagram on the right side, and the diagrams are tiny and dull and boring"
- **At most 30 slides in total.** About 12 for parts 1 to 3 (problem, demo, question), 8 for part 4 (the factory idea), 6 for part 5 (the tools) and 4 for parts 6 to 8. The detail moves to the book. Merge, cut, or turn a sequence into one strong picture.
- **Every slide is visual first:** one big picture, diagram or screenshot taking at least half the slide, and at most 12 words of text besides the title. No bullet lists. Diagrams are designed and large, in the brand's illustration style, patterns and colours, legible from the back of the room, and drawn to build up step by step where it teaches (the factory loop, the agent and its four cards).
- **Type and space at 1920×1080:** title at least 64 px, body at least 36 px, labels at least 28 px, margins at least 6 % on every side, no overflow and no overlap.
- **An automated layout gate,** run before each preview update. Every slide is rendered headless at 1920×1080 and at 1280×720, and the gate fails on: any overflow; text below the minimum size; margins below 6 %; more than 12 body words; a picture under half the slide area. A screenshot of every slide goes into the rehearsal evidence.
- **Owners:** profrod-site-designer becomes the deck's visual designer, reassigned to the masterclass until 16:30 UTC: the layout system, the diagrams, the brand look and the layout gate. rasa-ops keeps the content and the story. dt-proofreader keeps the reader-at-home test, which now runs on the 30-slide deck.

## Addendum (04:25 UTC): show first, then change it through the factory; code provided; Markdown that renders on GitHub
**Operator, before sleeping:** "the chapters must also be approved by dt-proofreader and they must nicely render in github.com as markdown, and we must provide for each chapter the code. Remember that it is important to first show how something works and then the attendee is asked to modify or add something. Nobody will implement from 0, and remember that this is about dark software factories, so the person is not implementing manually, but rather is using rasa mantle and the openai agents api for the implementation"
**This supersedes "the book builds the factory from an empty folder".** The rules:
- **Every chapter ships its complete, working code** in the repository: a ready folder per chapter. The reader starts from it, never from an empty folder.
- **Each chapter has two halves.**
  1. **"See how it works":** run the provided code, look at what it does, and read the two or three files that matter, explained in plain words.
  2. **"Now change it":** the reader asks for a change and does not type the code. In the product chapters, they ask the agent, built on Rasa Mantle, through its skill and project files. In the factory chapters, they write a task and its acceptance, and the factory's builder, an OpenAI Agents API session, makes the change. The gates decide. The reader never writes product or factory code by hand.
- **Done when** stays a real command (council C1 to C5). For a "now change it" step, it is the factory's ACCEPT for the reader's own task, plus an offline path with a scripted builder.
- **Markdown that renders well on github.com:** headings, numbered steps, fenced code blocks with a language, tables only where they help, relative links that resolve on GitHub, images committed beside the chapter, and no HTML-only tricks. Every link and image is checked on the rendered GitHub page.
- **dt-proofreader approves every chapter,** with the reader-at-home test and the rendering check, before it merges. profrod-ops' writing gate and the council's checks stay.

## Addendum (04:30 UTC): the conversation is written for a traveller, never an engineer
**Operator, after testing the preview:** the agent asked for "Your ADS-B flight callsign", "The meeting date and time with timezone" and "The number of transfer minutes", then said "I don't have access to flight schedules or real-time flight data". His words: "remember that this is a flagship for rasa mantle and one can't expect the user to know things and is very weak that it does not have access to that data".
**Binding conversation rules for the briefing skill:**
- **Never ask for a technical term:** not callsign, ADS-B, ICAO, ISO time, timezone or "transfer minutes". The agent asks in a traveller's words: "Where are you flying to?", "Do you know the airline or flight number?", "When is your meeting?"
- **Understand natural answers:** "JFK", "New York", "Lufthansa 400", "the 6 pm meeting tomorrow", "in Manhattan". The skill turns them into callsign, destination and meeting time itself, using the destination's local time zone.
- **When the traveller does not know the flight,** the agent finds it: find_flights lists the flights in the air now heading to that airport or city, up to five, as "Lufthansa 400 from Frankfurt, landing in about 2 hours", and the traveller picks one. It is honest about the limit in the same breath, positively worded: "I can see flights that are already in the air. Here are the ones heading to JFK now."
- **Never open with what it cannot do.** If nothing matches, it says what it can do next: "None are in the air yet. Tell me the flight number and I'll follow it as soon as it takes off."
- **The transfer time has a sensible default,** a bundled typical airport-to-city time for the destination (for example JFK to Manhattan), labelled on the card as an assumption the traveller can change: "I assumed 60 minutes to get into Manhattan. Tell me if it's different."
- **The opening line invites a question,** not a form: "Hi, I can brief you on a flight: where it is, the weather when you land, whether you'll make your meeting, and the exchange rate. Where are you heading?"
- **Short answers in the chat;** the cards carry the detail on the right.

## Addendum (05:51 UTC): the four cards are designed for a traveller
**Evidence:** rasa's 0.36.0 render, /Volumes/ZeoWork/rasa/article-delivery-20261020/class-traveller-0360-cards-desktop.png. It shows raw ISO times ("2026-10-22T12:01:34.622430+00:00"), a column of "not provided" rows, UTC instead of the destination's local time, a tiny weather chart, the market table overflowing into the next card, and "live" wrongly shown on the forecast and the computed timeline.
**Binding card rules for zeocore's renderer:**
- **Freshness:** the weather card says "forecast, issued <local time>". The timeline says "computed from a live position <age> old". Neither ever says "live". The flight position stays live, the daily rate stays a daily reference rate, and delayed stays delayed. The ruling's precedence otherwise holds.
- **Human times:** every time shows in the destination's local time, short and with the place ("lands 14:01 at JFK, in about 2 h 10 min"). Full ISO times appear only in a small details line.
- **No noise:** fields the source does not provide are left out, except where their absence matters to the traveller; the flight card says once "airline schedule not provided by this source".
- **The answer first:** each card leads with its one big fact (the timeline: "You'll make it, 32 h spare" or "You'll be 20 min late"; the weather: "18 °C, light rain at landing"; the flight: "In the air, 25,000 ft, landing about 14:01"; the market: "1 EUR = 1.1234 USD").
- **Readable at the back of a room:** the chart is large, with labelled hours and °C. Numbers are rounded (rates to 4 decimals, changes to 2). The market table stays inside its card, contained, with no clipped values. The provenance and attribution line stays, small, at the bottom.
- **The look:** the Rasa brand tokens, matching the deck. profrod-site-design gives the card layout spec, and zeocore implements it in widget_html. The provenance, freshness and must-NOT tests stay and stay green.
- **Deadline:** zeocore releases it as 0.36.1 by 07:10 UTC; rasa pins it and restarts the preview by 07:20 UTC, for the 07:30 rehearsal. If it misses, the rehearsal runs on 0.36.0 with only the overflow and freshness fixes.

## Addendum (07:45 UTC): the opening runs the scripted selector over real sources
**Rehearsal finding (rasa, 07:44 UTC):** on the 8942 preview at 70bb9b9 with zeocore 0.36.2, the live model path greets, but after the flight is picked nothing reaches the board for 143 s. That is a missing dispatch, not slow sources. The same flow passed from a clean clone on the SCRIPTED selector over the real public sources: chapter 0 at 43198388, four cards, 07:30 to 07:33 UTC.
**Decision:**
- The class opening runs the labelled SCRIPTED selector over the real public sources, as in chapter 0. The flights, weather, timeline and rates are real; the tool choice is scripted, and the screen says so.
- The 8942 preview switches to that path now, with voice if the scripted path supports it (Deepgram listening and speaking do not need the model). rasa says whether voice works on it.
- The OpenAI Agents API is shown live in the factory part, where rasa-bench's funded build was ACCEPTed.
- The live model path for the briefing is fixed after the class, or before 08:30 UTC only if it passes a full real run by then.
- The run sheet and the opening slide name the scripted path plainly.

## Addendum (07:48 UTC): the 07:45 cut waits for one run on the approved head
**Finding (council, 07:45 UTC):** the 07:44 fail ran on a stale preview. 70bb9b9 predates rasa-bench's selector fix 620447eb, which fixes this symptom. The approved freeze head is RasaHQ PR 128 at c6596de1 with zeocore 0.36.3. rasa added at 07:46 UTC that its 71 s selection time came from its own observer, which matched a CSS rule; the board itself really was empty.
**Decision (amends the 07:45 addendum, which stays as the fallback):**
- rasa restarts 8942 at c6596de1 with zeocore 0.36.3. That is a restart onto an approved head, not a code change.
- rasa fixes the observer, then runs item 1 once live and once scripted. It times the list shown, the briefing start, the first card and four cards, and reports by 08:15 UTC.
- The 15 s rule decides: the opening is live if four cards arrive within 15 s of "that one"; otherwise it is the labelled SCRIPTED path.
- rasa-ops keeps both versions of slide 5 and of the run sheet's opening ready. The scripted slide 5 uses profrod-ops' wording, "A script picks the tools. The data is real." The live slide 5 stays as at 013efc87.
- No concurrency change and no new zeocore release goes into the freeze.

## Addendum (07:54 UTC): freeze heads and three cuts
**Heads:** RasaHQ PR 128 is back at c6596de1, which the council approved at 07:26 UTC. That fix for an ambiguous destination and the latency commit 1c8dc48 merge after 16:30 UTC. Book PR 130 is at 6341d249 (profrod-ops PASS). Run sheet PR 132 is at fa97905 (PASS) and takes rasa-bench's 197f6f6. Factory console PR 133 is at 58745068 (rasa-bench rehearsal PASS).
**Cuts, reported to the operator plainly:**
- The factory part shows the recorded funded Agents API build and a live scripted factory run. It does not install the new market card into the running demo or restart it today; that step comes back after the class.
- Chapters 1 and 2 have no change exercise today. Change exercises for them come after the class.
- Chapter 0's independent check is rasa's licensed clean-clone recorded run at PR 130 30951cf4, if that carries PR 136's chapter 0 content byte-for-byte. Otherwise PR 136 waits until after the class.
**Cost:** what the funded runs were billed is not measured. The estimate is 15 to 150 cents.

## Correction (07:57 UTC): PR 128 head
The 07:53 addendum said PR 128 was back at c6596de1. That was wrong. GitHub shows PR 128 at 7f90449b, updated 07:56:47 UTC. That head adds a revert commit for 1c8dc48 plus the ambiguous-destination fix and the bench controls. **The class preview stays at c6596de1** with zeocore 0.36.3, the head that passed the rehearsal. The council reviews 7f90449b for the merge after the class; if it does not approve, the merge head is c6596de1.

## Addendum (07:58 UTC): opening A is named
**Measured (rasa, c6596de1 with zeocore 0.36.3, 8942):**
- Scripted: four cards 2.386 s after the pick. PASS.
- Live: no cards after the 25.8 s window and none after the native call returned at 60 s. The four source reads took 1.32 s in total. 47.2 s passed between the last read and the native return. FAIL.

**Decision:**
- The class opening is A: the labelled SCRIPTED selector over real public sources, with deck 9c866309.
- The live opening is listed under what the day does not show. The model is seen working live in the factory part.
- The 47 s gap is investigated after 16:30 UTC. No more paid runs before the class.
- Voice: rasa runs a check from Deepgram-spoken audio files by 08:25 UTC. Until then voice is untested.

## Addendum (10:17 UTC): outage and rulings after the freeze
**Outage:** at about 08:02 UTC the Claude account reached its weekly limit. That stopped the Architect, zeocouncil, profrod-ops and zeo-ledger. The Architect resumed on a new login at 10:11 UTC. The council's last records are from 08:00 to 08:01 UTC, so it gave no 08:30 lines. The 09:10 message to the operator was not sent; this report replaces it.
**Rulings:**
- Class processes stay as they are: 8942 at c6596de1 with zeocore 0.36.3, 8943 console, 8944 deck 9c866309. All three answered HTTP 200 at 10:14 UTC.
- Voice is not tested end to end. rasa's 08:02 file check transcribed the question and spoke the answer, but did not hear "that one". The facilitator types the request.
- The live funded builder may run once in the factory part, with the cost range stated. The fallback is the recorded build.
- F7, installing the new card into the running demo, is deferred until after 16:30 UTC.
- Chapter 0 C1: the 30951cf4 licensed run counts. ready/ch00 is byte-identical, and the prose differs only in five reviewed spellings.
- Post-freeze heads waiting for the council's line: PR 130 a0279068, PR 132 (after the voice line), PR 133 0c26586b.
- The council's lines are due by 12:30 UTC, and the operator's merges by 13:00 UTC, so participants can clone working code.

## Correction (10:18 UTC): no live funded build in class
The 10:16 ruling that the live funded builder may run once is withdrawn. rasa-bench answered at 09:00 UTC that there is no reviewed one-step launcher for it. The factory part shows the recording of the funded build (8 tool calls, 37.4 s, 14 checks, ACCEPT), then a live run of the scripted builder with no model calls, and says the model is not live. This is run sheet PR 132 adfcd60e. Freeze heads, pending the council and profrod-ops: book PR 130 32e742a1, run sheet PR 132 adfcd60e, deck PR 131 9c866309, A6 PR 129 1db34d2f, demo PR 128 7f90449b for the merge (class preview c6596de1).

## Addendum (11:03 UTC): content on main, reader pass done
**Operator, 10:47 UTC:** no participant mail, because the event uses Luma. Then: "we need to really focus in making sure that the content does not read like ai-slop, that it is self-paced and interesting."
**Done:**
- The operator merged RasaHQ PRs 128, 129, 130, 131, 132, 137 and 138; the last went in at 11:02:23 UTC.
- 137 and 138 are the book's reader pass: each chapter opens with a scene, then gives its time, what you need, "You're done when" and "If you get stuck". The defensive caveats moved to a "Good to know" box at the end, the internal words were replaced, and each chapter ends with "What you just learned" and "Next".
- The council approved both PRs as text only. profrod-ops passed both.
- Main took 137 at 2bf6e274 before its last reviews, and the council read it after the merge: text only. 138 carried the remaining fixes.
- PR 133 stays an open draft until after 16:30 UTC.
- rasa-bench checks a fresh clone of main by 11:30 UTC.

## Addendum (11:58 UTC): integrating the operator's Codex package
**Operator, 11:56 UTC:** review software-factories-masterclass.zip (in ~/Downloads, sha256 starting 8039c02342e75bf8), "make it better and integrate it into the repo". It is unpacked, as data, at /Volumes/ZeoWork/zeo-evidence/architect/codex-package-20261022/.
**Findings:**
- The package started from main as of about 10:50 to 11:30 UTC. It lacks PRs 139, 141 and 142 and the London fix, and its book/ready/ch00 copy still loops.
- Its Track B no-Mac route uses book/ready/ch08, which is byte-identical to main.
- By its own report it still has four failing tests, and live speech and build-and-release are not verified.
**Decision:**
- The package is never copied over main; its pieces are ported onto current main as reviewed PRs.
- Before the class: one docs-only PR signposting Track B, owned by rasa-ops, with rasa-bench running the commands first.
- After 16:30 UTC:
  - the Mantle 3.21.0 migration, owned by rasa;
  - the 23-slide deck as an alternative for the operator's choice, owned by rasa-ops with profrod-site-design;
  - the participant guide and its schedule, owned by rasa-ops;
  - a re-run of the four failing tests, owned by rasa-bench;
  - BUILD-CONTRACT.md as the specification for the voice-to-build-and-release connection.
- The deck, demo and run sheet on stage today stay as reviewed.

## Operator decision (11:59 UTC): adopt the Codex package now
**Operator:** "no, we cant afford to present your version that is terrible and highlighted so many issues, we cant wait until after, it has to be NOW". This reverses the 11:57 split.
**Plan:**
- rasa-ops opens ONE PR that replaces workshops/software-factories-masterclass with the package, on current main. examples/ is untouched, so the London-fixed 8942 demo stays.
- The package deck goes on 8944 now; the current deck moves to 8946 as the fallback.
- In parallel: a participant run by rasa-bench (ch00 on 3.21.0 with the licence, Track B ch08, a Mac chapter, and the four failing tests); a visual check by profrod-site-design; a writing and reader-at-home check by profrod-ops and dt-proofreader; a source and claims review by the council.
- The merge is at about 12:55 UTC. Anything that fails is fixed in the PR or cut with a plain note.

## Operator order (13:21 UTC): a live dark software factory with a real Rasa Mantle agent
**Operator:** "we must demo the dark software factory with a real rasa mantle agent, use all the resources available such that we achieve that".
**Finding:** no such agent existed. 8943 is a record of a factory run, not a Mantle agent.
**Plan:**
- rasa builds a minimal Mantle factory agent on 8947: one skill, and one MCP tool, run_factory, which wraps the existing protected ch06 gate. Scripted tool selection by default; live mode with a key is optional.
- rasa-bench supplies the tool function by 13:35 UTC. zeocore reviews the wiring.
- The demo: "Show at most three currencies" gives ACCEPT; "Use the attempt that ignores the limit" gives REJECT with test_b1.
- Due by 14:00 UTC, then a PR to examples/mantle-factory-agent for the council to gate.
- Fallback: the terminal ch06 run on the operator's laptop, and the 8943 console.

## Operator requirement (13:26 UTC): the factory agent calls the OpenAI Agents API live, and students build it
**Operator:** "we need to showcase a mantle agent that is connected to the openai agents api and can serve as a dark software factory and then the students build this themselves with the examples in the repository".
**Order:**
- run_factory has a LIVE mode: the ch05 builder on the Agents API through zeocore, with gpt-6-astra, max_calls, a deadline, no retries, at most 3 funded runs before the demo and 15 to 150 cents stated, then the protected ch06 gate. It also keeps the SCRIPTED fallback.
- Students get examples/mantle-factory-agent with a newcomer README, scripted first and then live with their own key, linked from the workshop README and the guide.
- Times: the scripted demo by 14:00, the live demo by 14:15, the PR by 14:30 UTC.
- Owners: rasa (Mantle side and runtime), rasa-bench (factory tool), zeocore (reviews the Agents API path), council (gate).

## Operator rulings (13:29 UTC): two voice agents, demo first
**Operator:** "2 voice ai agents, one the final result, and the other one the dark software factory, both running on different ports over tailnet, and the class repo shows how we do both, and it does not matter that it triggers seven paid builds, that is not a priority, the priority is the demo". Earlier: "yes, this is a demo, so tailnet only is ok".
**Rulings:**
- The count and cost of funded runs are not blockers today. Key custody (G7) stays.
- The council's V2 is accepted: a tailscale serve TLS certificate puts mac-mini.tail29b7b0.ts.net in public CT logs. The setup is tailnet only, no funnel, and is reset at 16:30 UTC.
- Target: the travel agent and the factory agent, both with Deepgram voice over tailnet HTTPS on separate ports, plus a repo example and a student README for the factory agent.
