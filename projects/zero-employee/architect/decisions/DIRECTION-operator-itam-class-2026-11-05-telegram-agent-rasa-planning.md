# ITAM class Thursday 5 Nov 2026: the Telegram agent in depth, Rasa plugged in, planning

**Created:** 2026-11-05 · **Last-updated:** 2026-11-05 · **Status:** ACTIVE

Operator, about 04:58Z on 5 Nov, verbatim: "the next itam class is on thursday november 5, and here, we want to go in depth on working with our telegram bot powered by the agent we've been learning through class, something that has depth and also that can showcase what's possible with the telegram api, we said we wanted to use rasa too plugged in. Finally, we want to discuss planning, if you look on the nebius course here /Volumes/AIPEMedia1/code/ducktyper-ai/quackslides/weeks we have a section dedicated entirely to planning and planning techniques, so we might want to take it from here"

**Facts:**
- The class starts at 13:00 UTC (07:00 Mexico City) today and runs 90 minutes.
- The planning material is week03/slides.md, "Reasoning & Planning for AI Agents", 3,204 lines. It covers reactive-loop failures, reasoning vs planning, CoT, self-consistency, ToT, ReAct, Reflexion and Plan-and-Solve, a CoT code-along and a ReAct lab. It is written for a 3-hour Nebius format around an Edinburgh thread, so it is adapted here, not copied.

**Shape of the class, the Architect's brief:**
1. Motivation: a Telegram agent that fails a real multi-step request.
2. The Telegram bot in depth, on the course agent (lab 10, Lucy's agent behind Telegram), showing what the Telegram Bot API can do beyond text: inline keyboards and callback queries, reply keyboards, commands, media, location and contact, polls, message editing for progress, webhooks vs polling, and group behaviour.
3. Rasa plugged in: the Rasa piece the class already agreed handles the structured flow, with the agent behind it, live in the same bot.
4. Planning: from week03, motivated by the failure in step 1. Then plan-and-solve and ReAct applied to the bot, and how to measure whether planning beat the reactive loop.

**Rules that apply:** motivation first; depth over coverage; about 12 words on screen per press, with the spoken script carrying the detail; human voice, so the avoid-ai-writing pass and dt-proofreader run before freeze; transcript cards are chat bubbles. Everything shown live must run.

**Owners:** profrod-ops leads the content and labs. zbs owns the deck, prompter and studio. rasa-bench owns the Rasa integration in the bot. dt-proofreader owns the writing gate. The Architect reviews as the operator's delegate.

**Deadline:** a full dress run passes by 11:00Z, two hours before class.

**Addendum 05:06Z (correction, Architect):** the owners above are wrong. Under OWNERSHIP-areas-to-seats-2026-11-04.md the ITAM course and every class, labs included, belong to dt-broadcastingstudio (zbs and its actors); the profrod-site seats have no class, lab or Rasa work. zbs owns this class end to end and takes over the Lucy lab drafts (profrodai-resources PRs 83, 84 and 86). profrod-ops was told to hand over and stop, and rasa-bench was released. dt-proofreader still gates the writing. A paid model call for the measured comparison is allowed up to 5 USD on existing keys.
