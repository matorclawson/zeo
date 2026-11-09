# Rasa newsletter issue 1: the full current content (r19), readable here

sow: ZEONEWSROOM-SOW-56. Written 2026-10-24 22:2xZ for the operator's request "for the rasa newsletter, we need first the latest content" (Architect 22:12Z). This page is the exact plain text of the request that would update the HubSpot draft; it is not a preview of what HubSpot holds today.

## What is where
- **r19 (this page)**: request file `update-v3-draft-r19.json` sha256 611820529fded4ead2cb5e3c358b77465987ef5957e7a68887cebd6baeb83edb, built 2026-10-24 about 19:5xZ from r18 plus the council's CHANGES. Passed by the council (19:59Z), dt-proofreader (scoped delta) and profrod-ops. NOT in HubSpot.
- **HubSpot draft 225351837784** (portal 6711345) holds an OLDER version, r11, created 2026-10-23T23:52:45Z. It is the oldest content of the three; r12 to r18 were never applied to it. The operator's approval for the update to r19 is held on the Architect's instruction.
- Subject: "The voice test passed. Was the question ever captured?"

## Where the content comes from (plan v1, Architect-approved 00:53Z; sources fetched 2026-10-24 about 00:52Z)
| Role | Source | Date on the page | Saved copy sha256 |
|---|---|---|---|
| Lead (first-party, by Rod Rivera) | Rasa Community guide "Check for missing audio in a saved Rasa voice test" https://rasa.community/library/guides/check-for-missing-audio-in-a-voice-test/ | 23 Oct | 8c7253eb6a23d815ed3683cb33f1ef94e4e9968ad17a8dc13da51fb19b6b8556 |
| Reading 1 | Latent Space, Claude Mods https://latent.space/p/claude-mods/ | after 19 Oct | 2e4303d086666520e57913b2f7b79dd5537213bd82508786b5a169effb9e7ace |
| Reading 2 | Decoding AI, LLM wiki https://www.decodingai.com/p/build-llm-wiki-first-principles | after 19 Oct | 61e4ded9b0fdae9c937fb9cf4cd5f066acc81f706a2de54be55f553c86dccad0 |
| Reading 3 | The Pragmatic Engineer, ROI of AI spend (paid; free text only) https://newsletter.pragmaticengineer.com/p/whats-the-roi-of-software-engineers | after 19 Oct | edf3e43ae68717f6dc5ab6b69df5bb6e996138a7ddc45e76b1b76eccdd1a059e |
| Link 1 | Simon Willison, Agent Skills donation https://simonwillison.net/2026/Oct/22/donating-agent-skills/ | 22 Oct | 0eed57f716dd25ad0df22c38c9ee3bb98a2cc3b5cc10a675243b56e247e44a7b |
| Link 2 | Lenny's Newsletter, Claude Duet https://www.lennysnewsletter.com/p/claude-duet-is-beautiful-i-still | after 19 Oct | 4dce916593b2847cb3af5610e75210d2c9669f4ecd4db95c0a680e3195d99947 |
| Link 3 | The Pragmatic Engineer, The Pulse (paid; free text only) https://newsletter.pragmaticengineer.com/p/the-pulse-do-we-need-to-rethink-software | after 19 Oct | 35ea9fda5a88fc4ccb9fa51397c6d4c9ddfdd89d405443e1f6a2bc9a0613ef4f |

Readings and links are link-only (name, link, one or two sentences in our words; no quotation or image), per the Architect's 00:50Z ruling.

## Is there newer content than r19?
Checked 2026-10-24 about 22:2xZ against the sources' own feeds and the Rasa guides list:
- **Rasa Community guides:** five are listed; the newest is the lead (23 Oct). No newer Rasa guide.
- **Newer than the plan's fetch (00:52Z), found in the feeds:** Latent Space AINews "Kimi 3.1 Pro ..." (24 Oct 07:18Z, a digest the plan excludes); Simon Willison "battledrones v14" (24 Oct 03:59Z, a game, off-topic); Lenny's "Community Wisdom" (24 Oct 15:11Z, off-topic for AI teams).
- **Published 23 Oct, before the plan's fetch, not selected:** Simon Willison "Introducing Kimi K3.1 Pro" (23 Oct 19:40Z) and "Quick Study" (23 Oct 21:35Z); Latent Space "AI Is Getting Good at Math" and AINews "Black October" (23 Oct).
- **Decoding AI and The Pragmatic Engineer feeds:** my feed parse returned no items from 23 Oct on; I did not confirm either way.
So r19 is the newest DRAFT and carries the newest lead. A fresher brief (for example the Kimi K3.1 Pro release) exists if the operator wants a model-release item; swapping it in means a new link-only summary, a new proof by dt-proofreader and profrod-ops, and a council re-read (about 90 minutes), and a new digest.

## The full issue text (r19 plain text, exactly as the request carries it)

```text
Rasa · Issue 1

The voice test passed. Was the question ever captured?

A passing test shows that its checks passed. It does not by itself show that the person received what the assistant said.

This week: one saved call that passed without any captured audio of the question, three readings on controls, memory and cost, and a three-step exercise.

This week's lead

A passing voice test can hide missing confirmation audio

In one saved call, the test passed and the filing succeeded while the retained client capture held no audio of the confirmation question. Review the tool result and the delivery evidence separately, and do not infer what a person heard from a scripted caller or captured fields.

By Rod Rivera (https://www.profrod.ai/)

The short version:
1. Review the tool result and the delivery evidence separately.
2. Keep tracker text, captured audio and server events apart when you read a saved call.
3. Audio that arrived is not proof that the whole question played.

A voice assistant asks before it records a disputed card charge. Your test checks that, after the caller says yes, it selects the charge and records the dispute. The test passes. Does the retained capture show that the question was delivered?
My Rasa Community guide, "Check for missing audio in a saved Rasa voice test" (https://rasa.community/library/guides/check-for-missing-audio-in-a-voice-test/), follows one saved call from Northgate Bank, a fictional bank with synthetic callers and invented transactions. The assistant's tracker contains the confirmation question. The client captured zero seconds of audio in that turn, and its first-audio timestamps are empty. The saved report retains one matching missing-audio event summary extracted by the harness from its server log. The guide does not independently inspect the unpublished raw log. The test then supplied its next prewritten line, a scripted yes. The filing reports a successful fixture receipt, and all five original checks pass.
Why the test still passed
The caller script does not listen to the assistant. It sends the next line from the scenario, so a filing after that yes can pass without a completed spoken exchange. The tracker text is what the assistant produced, not a transcript of audio anyone heard. A marker timestamp is not a first-audio timestamp, and an empty speaker queue can follow either completed playback or no audio received. The harness had recorded the audio fields and the event. The pass or fail decision did not use them.
Make two claims, each with its own evidence
A: the report records client audio captured in this turn.
B: the full confirmation question reached the client before the scripted yes.
For each claim, choose accept, reject or hold for more evidence, and name the observation that would change your decision. In the guide's third example, 19.62 seconds of audio with a first-audio time supports claim A. It does not establish claim B, which needs a complete, ordered capture of the question, and it says nothing about whether the caller understood.
What the audit found
The guide's offline audit reads the saved input and recognizes ten confirmation rows: two with corroborated missing audio and eight that record audio. Those counts describe this saved input, not a failure rate. The audit needs Python 3.12, Git and a terminal, and it exits with code 1 when evidence needs review.
What I do not know
The recorded calls come from one stack, Rasa Pro 3.21.0.dev5 with Claude Sonnet 5.5, Speechmatics and Rime. The guide reads saved results and does not place another call or test today's versions. I do not know how often real calls drop a question. If you audit your own saved tests, tell the Rasa community what you find.
Rod Rivera, profrod.ai (https://www.profrod.ai/)

Read the guide (https://rasa.community/library/guides/check-for-missing-audio-in-a-voice-test/)

Three readings on controls, memory and cost

Who decides when your agent interrupts you

Dan McAteer of Latent Space argues that the part of an agent harness that faces the human decides when the agent interrupts you, what it shows you and which decisions it needs from you, and calls it the Attention Interface. It describes Claude Mods, plugins that run inside Claude Code, as an early version you can shape yourself.

Read the post (https://latent.space/p/claude-mods/)

Load only the pages the agent needs

Paul Iusztin of Decoding AI shows how to build an LLM wiki, a folder of Markdown files that an LLM writes and an agent reads, so the agent reads only one to three relevant pages and follows linked sources if those are not enough. The tutorial has three phases: local files, custom sources and continual learning.

Read the tutorial (https://www.decodingai.com/p/build-llm-wiki-first-principles)

What do companies spend on AI per engineer?

Gergely Orosz of The Pragmatic Engineer reports on 27 companies and asks whether AI spending changed shipping speed and pull-request output. In the free text of this paid post, he reports that spending caps are common and company size does not predict AI spend in this data set.

Read the post (https://newsletter.pragmaticengineer.com/p/whats-the-roi-of-software-engineers)

What this issue can't tell you

A saved example and six summaries

The guide's example uses a fictional bank, synthetic callers and saved calls from one stack, and its counts describe that saved input. I summarized the three readings and three links from their public pages and have not run Claude Mods or the wiki code. Two of the six are paid posts, and I read only their free text. The exercise below is my suggestion, not a tested procedure.

Try this on one test this week

1. Pick one test that passes: Choose a voice or chat test that passes and records something real, such as a filing or a booking.
2. Split the claims: Write the tool result and "the person received the question" as two claims. List the evidence for each.
3. Accept, reject or hold: Mark each claim and name the observation that would change your decision.

Three more links

Agent Skills move to a foundation

Simon Willison links Anthropic's announcement that it is donating the Agent Skills standard to the Agentic AI Foundation under the Linux Foundation. Read the post (https://simonwillison.net/2026/Oct/22/donating-agent-skills/)

A polished personal agent that did not stick

Claire Vo, host of How I AI on Lenny's Newsletter, tests Anthropic's new personal agent, Claude Duet, on real work and finds it polished but easy to forget. Read the episode notes (https://www.lennysnewsletter.com/p/claude-duet-is-beautiful-i-still)

Security incidents, many fueled by AI

The Pragmatic Engineer's Pulse covers a series of high-profile security incidents in a single day, many fueled by AI. It is a paid post, and I read only the free part. Read the post (https://newsletter.pragmaticengineer.com/p/the-pulse-do-we-need-to-rethink-software)

Audit one passing test

Follow the saved call, run the offline audit and make three accept, reject or hold decisions.

Open the guide (https://rasa.community/library/guides/check-for-missing-audio-in-a-voice-test/)

More from Rod Rivera at profrod.ai

Make a Tool an Agent Can Operate: Ten Rules from a Retrofit (https://www.profrod.ai/articles/make-a-tool-an-agent-can-operate)

How to Build an RL Environment With a Verifier in Python (https://www.profrod.ai/articles/how-to-build-an-rl-environment-with-a-verifier-in-python)

```
