# Casebook episode 1 (Kimi K3.1 Pro): search demand check, title and outline — zeonewsroom

sow: ZEONEWSROOM-SOW-56. Written 2026-10-25 about 00:5xZ for the Architect's 00:43Z request (due 12:00Z). Proposal only; nothing is published and nothing goes out without the operator. Data files (private evidence folder, no personal data): `casebook-demand/google-suggest.json` sha256 see end, `other-suggest.json`, `hn-algolia.json`.

## What I could and could not measure
- **Google Trends: NOT obtained.** It has no official API; an unofficial scraper would be a new dependency and likely against its terms. I report no Trends numbers. If the operator wants them, he or an agent with his approval can read Trends in a browser, or I can propose the dependency through the normal check.
- **Search suggestions (autocomplete)** from Google, YouTube, Bing and DuckDuckGo, fetched 2026-10-25 around 00:5xZ. They show what people type, not how many; an empty list means "not enough typing to show", not "zero".
- **Hacker News (official Algolia search API)**, counts since 2026-07-25, as a discussion-interest proxy.
No volume or ranking claims are made anywhere below.

## Findings
1. **The model name has strong current interest.** HN: "Kimi K3.1 Pro and K3.1 Pro Highspeed" is a story with 1,057 points and 650 comments; "Kimi K3.1 scores 55 on Artificial Analysis" 119 points; 833 story-or-comment hits for "Kimi K3" and 36 for "Kimi K3.1" since late July. YouTube suggests "kimi k3.1", "kimi k3.1 pro", "kimi k3.1 agent", "kimi k3.1 review"; Bing and DuckDuckGo suggest "kimi k3 api", "kimi k3 download", "kimi k3 release date".
2. **Tutorial phrasing for the new model is not typed enough yet to be suggested.** "kimi k3.1 pro tutorial" and "kimi k3.1 pro api" return no suggestions on Google; "kimi k3 tutorial" shows only "kimi k3 guide" and a Spanish variant; YouTube shows "kimi api tutorial for beginners". The tutorial slot for this model is open, not proven large.
3. **"Handoff" is typed together with a TOOL, not as a lesson.** Google, Bing and DuckDuckGo suggest "agent handoff protocol", "agent handoff vscode", "agent handoff in github copilot", "agent framework handoff", "langgraph agent handoff", "openai agents sdk handoffs", and YouTube "langgraph handoff", "openai agents sdk handoff", "ai agent handoffs". "ai agent human handoff", "ai agent handoff to human" and "contextual handoff agent" show nothing. Voice phrasing ("voice agent handoff to human") is swamped by telecom and healthcare "handoff". HN discussion of the topic is small: top stories have 1 to 5 points ("AHP: Agent Handoff Protocol", "Handoff is await human() for AI agents").
4. **"Customer service agent" has real typing:** Google suggests "build a customer service ai agent", "build a customer support agent"; Bing and DuckDuckGo "ai agents for customer service", "free ai customer service agent".

## Reading of it
The pull comes from the MODEL NAME today and from "build a customer service/support agent" as a durable task; the handoff lesson is the differentiator, not the search term. A title should carry the model and the task, and the handoff lesson goes in the sub-head and the first section so it also catches "agent handoff" + framework queries.

## Proposed title (for the operator's pick)
Main: **Build a customer-support agent with Kimi K3.1 Pro that never announces a handoff no desk accepted**
Shorter alternates: "Build a customer service agent with Kimi K3.1 Pro: handoffs that hold up"; "Why AI agents fail at handoffs, and how to build one that does not (Kimi K3.1 Pro)".

## Proposed outline (article; the video follows the same beats)
1. The failure in one minute: a customer is told "I've transferred you" and nobody picked it up (shown, not described).
2. What Kimi K3.1 Pro is and what we use it for (our own measurements only; link-only to others; no benchmark claims we did not run).
3. The company and the desks: a believable fictional company with busy desks, queues and real delays (flagship standard points 1 and 3).
4. The classic bad experience, then the same moment done right, on screen (point 2).
5. Build it, step by step, in one command: an agent that checks desk acceptance before it announces a transfer; context carried across the handoff (point 4: a tutorial to copy).
6. Try it: the web chat and, where it fits, voice; hosted demo if available.
7. What it does not do / limits; where it still fails (honest, without presenting a Rasa defect as the story).
8. Assets: 2 to 3 minute demo recording, screenshots, one architecture diagram.

## What this does not settle
The episode pick is the operator's; Trends numbers are unobtained; I have not tested any claim about the model; titles need a final pass after the demo exists.

## Data file hashes (sha256 from my shasum; private evidence folder `/Volumes/ZeoWork/zeo-evidence/zeonewsroom/casebook-demand/`)
- google-suggest.json 12e1b03686b9e10c428c14391d205cac49df89c3afe4e5aac91f43a7bea8706e
- other-suggest.json 79363fd7128160443c75e9839d2707c605618700190308e5d803e8fc7c415f4e
- hn-algolia.json 7ceeb7df7597c9ef06da8bdb70f372f421ab28f3af8a1d313ad89fe53b6ce79c
