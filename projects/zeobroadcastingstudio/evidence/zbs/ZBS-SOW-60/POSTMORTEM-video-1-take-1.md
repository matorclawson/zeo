# Video 1, take 1: what it answered, and why it felt long

**Recorded:** 2026-09-30, 17:56 against 13:55 planned.

**The operator's verdict:**
- the video never answers its question;
- it felt boring: it looked like PowerPoint, and the pace and narration dragged;
- the music was too loud and sometimes annoying (fixed in studio PR #48).

## 1. What the video promised, and what it delivered

**The promise.** The title is "AI Agent Memory: How Agents Remember, and Who Gets to Write It". A viewer who searched "how does AI agent memory work" expects a map:
- where an agent's memory lives;
- conversation history and the context window;
- working state;
- memory that lasts across conversations.

The direct competitor opens exactly there: IBM Technology, "The Four Types of Memory Every AI Agent Needs" (DIALOGUE-RECON §1.4).

**What the script says about "how".** One card, card 3, 57 s:
- the model starts fresh on every call;
- the agent keeps a transcript and "a short list of named values";
- then: "**When I say memory today, I mean that list.**"

**The rest of the video** (about 15 minutes) answers a different, narrower question: *which component may set each of those values, and for how long*. That's the "who writes it" half of the title:
- tool vs model vs user tap;
- the failure when the model writes a fact;
- task vs session lifetime;
- then Mantle's `memory.yml`, `llm_settable`, project memory, tool writes and conditions.

**So what was it?** A video about **agent-state write permissions**, what Rasa calls memory: a governance rule for slots, illustrated with Rasa Mantle. The rule is valuable, but it isn't what "how agents remember" means to the audience. The script redefined the word instead of answering the question.

**Where the time went** (take-1-timings.txt): the Rasa Mantle part (cards 12–19: rasa.com, the docs, four code cards, the real run and the Inspector) took 488 s, about 8 minutes, **45% of the 17:56 take**. The general "how" took 57 s.

## 2. Why it felt like a webinar

- **One shot.** The camera never changed. On stage cards Rod is a small circle for minutes at a time, and nothing punctuates the key sentences.
- **Slide rhythm.** Card after card of diagram, transcript, code and image, each explained in turn. No re-hook, no change of pace, no moment where the video "arrives" at an answer.
- **Length and density.** Cards 12–15 (YAML) ran +81 s over plan. They are the densest cards and the least relevant to the question in the title.
- **Emphasis.** The important lines ("the model shouldn't write facts", "memory is something your agent keeps") are spoken at the same level as everything else, with nothing on screen or in the shot to mark them.

## 3. Proposal (the operator decides)

### A. The script: answer the question first, then earn the angle (target 10 to 11 min)

1. **Hook** (keep; about 25 s).
2. **The answer, in about 2 minutes.** The model remembers nothing between calls; everything an agent "remembers" is written down somewhere and put back into the prompt each turn. It comes from three places, shown as one diagram with three reveals:
   - the conversation so far (trimmed or summarized as it grows);
   - the working state of the task (named values);
   - long-term memory (facts stored across conversations, fetched when relevant).

   These general claims need sources before scripting, per `broadcast-brief`.
3. **"Where it breaks": who writes each value** (about 3 min). The current cards 4 to 8 become 3 cards: the call, the failure, the rule.
4. **How long it lasts** (about 1.5 min): task, session and long-term, closing the loop with the three places.
5. **Rasa Mantle as proof it's real** (about 2.5 min, down from 8): one code card (`llm_settable`), project memory, and the Inspector ("anyone on the team can check").
6. **The answer again in one sentence, then the next video** (about 30 s).

### B. The picture: a shot grammar, and emphasis

- **Two shots through Ecamm.** The API can switch the camera input:
  - a close shot for the hook, the questions and the one-sentence answers, with no graphics, just Rod;
  - the main shot for explanations with graphics.
  - The shot changes at least every 30 to 40 s, the way the circle camera already follows the cards.
- **Emphasis cards.** A step can carry a short phrase, 2 to 5 words, that lands large over the camera as Rod says it, e.g. "THE MODEL SHOULDN'T WRITE FACTS". Used sparingly, once or twice a chapter.
- **Fewer, bigger visuals,** with camera-only beats between them, instead of minutes in the circle.

### C. Decisions the operator needs to make

1. Re-record video 1 with the restructured script (recommended), or publish take 1 retitled to what it is, e.g. "Who Should Write Your AI Agent's Memory?".
2. Which cameras can give a second angle in Ecamm on the iMac. Ecamm lists Elgato 4K X, FaceTime HD and an iPhone camera ("rorcde13max"), and the operator mentioned other 4K cameras.
