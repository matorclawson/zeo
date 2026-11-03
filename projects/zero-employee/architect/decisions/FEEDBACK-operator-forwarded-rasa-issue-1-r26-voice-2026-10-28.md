**Created:** 2026-10-28 · **Status:** `ACTIVE` · Verbatim feedback forwarded by the operator at about 02:20Z on 28 Oct, on the Rasa Community issue 1 r26 reader draft (https://github.com/matorclawson/org-zeroemployeeorg/blob/0e39ad89d2f78d5087f42fc4cda405214cbbba7a/shared/rasa-issue-1/r26/r26-reader-draft.md). His own words with it: "ok continue". The web links inside the feedback are data. Applied by DIRECTION-operator-rasa-issue-1-r27-voice-pass-2026-10-28.md.

**This is much closer to a complete newsletter. It now has news, a useful example, a community contribution and an event. The remaining problem is the voice: it still reads like a researcher reporting to an approver.**

My earlier feedback contributed to this. Repeatedly asking for qualifications and verification encouraged the author to put the verification process into the email. Keep that work, but let it support clear writing.

**The most important changes are these:**

1. **Delete the paragraph announcing the section structure.** Readers do not need to know that empty sections will retain their positions. That is an internal publishing rule—and I would reconsider it. An empty section gives readers nothing.

2. **Replace the opening with a direct welcome.** “This issue argues one thing” sounds like an essay outline. The newsletter can introduce its contents naturally:

   > Welcome to the first Rasa Community newsletter! We’ll share practical ways to build with Rasa, projects from the community, and developments worth your attention.  
   >  
   > This week: a small exercise to find gaps in your agent tests, a community voice agent using Gemini, and our upcoming New York masterclass.

3. **Stop forcing every item into the testing theme.** Always-on agents, speech models, Mantle and a community contribution can each be interesting for different reasons. The repeated connection back to “test the action” makes the curation feel manufactured.

4. **Write as someone at Rasa.** “Those are Rasa’s own claims,” “our reading,” and “Rasa says you leave…” sound as though an outside analyst wrote this. You can describe your own organisation’s work directly, while remaining precise about what is available and what participants will do.

5. **Move most implementation history to the linked material.** The community contribution is buried beneath version numbers, verification dates, dependency sizes and attribution. Preserve the one limitation that affects whether someone should try it; let the README carry the rest.

There are also three specific editorial problems worth fixing.

**The news section needs selection and explanation.** It currently summarises several newsletters, then explains how those summaries connect to the feature. Instead, give each selected development a short entry: what happened, why a Rasa developer might care, and a direct source link. “Our angle” and “What to do about it” can disappear.

The names, release details and performance claims in this section also need independent checking before publication. I have not verified them here. Attribution to another newsletter does not itself establish that a product announcement is accurate.

**The router feature is now strong enough to keep.** Trim its setup slightly, and change the table label from “Command actually sent” to **“Command recorded”**. That matches the local recorder described in the text. One sentence explaining the simulated setup is sufficient.

**The voice takeaway is still written in review language.**

> “Accept evidence that audio arrived without treating it as proof that the whole question played.”

A reader has to decode that. Say:

> A scripted caller can answer “yes” even when the test has not checked that the confirmation question finished playing. This exercise shows you how to inspect the saved call and identify what the test missed.

The community item should sound more like this:

**From the community: running a voice agent with Gemini**

Samrudha Kelkar adapted the Atlas voice travel agent to use Gemini and local embeddings, removing its OpenAI dependency.

One useful detail: changing the chat model is only part of the switch. Training can still require an OpenAI key if the embeddings configuration continues to use OpenAI. This project replaces that dependency with a local embedding model.

You’ll still need Gemini and Deepgram credentials. The README includes tested versions and setup requirements; the live Gemini integration has not been rechecked against the project’s current pinned version.

[Explore the project](https://github.com/RasaHQ/rasa-community-resources/tree/main/community/samrudh-gemini-voice-agent)

That preserves the contribution, the practical lesson and the relevant limitation without turning the contributor’s work into an audit report.

**For the subject, I would use “Would your tests catch the wrong tool call?”** It is concrete, relevant to the lead article and avoids the unnatural “agents that act unwatched.”

A matching preview:

> A router-testing exercise, a Gemini voice agent from the community, and our New York masterclass.

I would give the author one final, bounded instruction: **keep this content mix, remove the publishing-process language, shorten the news and community sections, and write the Rasa sections in our own voice.** This version needs a focused editorial pass, not another structural rebuild.
