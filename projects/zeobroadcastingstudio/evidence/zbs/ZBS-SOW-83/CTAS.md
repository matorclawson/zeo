# Calls to action

Operator, 2026-10-02: "at the end of the videos you aren't providing calls to action: like, subscribe, join the Rasa community. These are things that I am improvising every time, but these are standards in YouTube. Usually there is a call to action after the hook, but here I suggest that you ground it … and after that, we introduce it everywhere."

Every episode now gets the same asks, in the same places, from its show's file (`src/content/shows/<show>.yaml`, `ctas`). The manifest builder adds them (`src/lib/ctas.ts`). Rod reads them from the prompter like any other card.

## What the evidence says (read October 2, 2026)

- **YouTube's own rules for end screens.** End screens can only go in the last 5 to 20 seconds of a video, and the video must be at least 25 seconds long. Each one holds up to four elements, including a video, a playlist and a subscribe button. YouTube advises leaving "enough space and time at the end of the video for an end screen" and using calls to action for its elements. End screens don't show on mobile web, and viewers can hide them. Source: [YouTube Help, Add end screens to videos](https://support.google.com/youtube/answer/6388789).
- **A subscription is a weak signal; the next video is a strong one.** Todd Beaupré, YouTube's senior director of growth and discovery, spoke on Creator Insider on September 1, 2026:
  - recommendations are "computed per viewer at session time";
  - even a channel's best videos reach about 10% or less click-through among subscribers;
  - "The number one place that people are watching videos from channels they're subscribed to is actually on the watch page in that suggested list," not the subscriptions feed.

  The interview gave no supporting data. Source: [PPC Land's report of the interview](https://ppc.land/subscribers-skip-90-of-uploads-in-their-feed-youtube-director-says/).
- **Against asking at all.** One agency argues that "like and subscribe" makes viewers zone out, and shows client channels that grew without asking. These are anecdotes, not controlled data. Source: [Video Creators, "Stop asking for subscribers"](https://videocreators.com/stop-asking-for-subscribers-its-hurting-your-channel-ep-314/).
- **Placement advice from creator-tool companies.** These sources say to avoid an ask in the first 15 seconds and to ask after delivering value. They give no traceable data, so their percentage claims ("+30% engagement") are not used here. Sources: [vidIQ](https://vidiq.com/blog/post/youtube-cta/), [Backlinko](https://backlinko.com/hub/youtube/end-screen).
- **The channel closest to our format.** ByteByteGo's explainers link every video to one free resource (a 158-page PDF and its newsletter) and ask viewers to subscribe ([Growth in Reverse](https://growthinreverse.com/bytebytego/)). Their on-screen wording could not be read from their captions on October 2, because YouTube rate-limited the download, so it is not quoted.
- **The Rasa community, as it is today.** A Discord, a forum, Rasa Heroes office hours "every Wednesday for 30 minutes", and a join page at [rasa.community/join](https://rasa.community/join/). All of this was fetched October 2, 2026.

## The rule

| When | What Rod says | Why here |
|---|---|---|
| Never in the hook | Nothing | The first seconds decide whether a viewer stays. An ask there costs viewers before it has earned anything. |
| **Right after the first answer** (the takeaway labelled THE ANSWER, about two minutes in; else the first chapter's first takeaway, if that comes in the first 40% of the video) | One sentence, with a reason: *If you're building agents, subscribe. Each video in this series answers one question like this one.* (8 s) | The viewer has just been given what the title promised. This is the "call to action after the hook", placed after the first payoff. |
| **Just before the closing Next card** | The like, with its reason, then the community, with what's there: *If this helped, give it a like. It helps the next person with this question find it. And join the Rasa community …* (15 s) | It comes after the try-it-yourself, so the last 20 seconds stay free for the end screen. |
| **The last 20 seconds** (the Next card, then the end card in post) | The next video's question; the end card shows the series' subscribe line | YouTube's end screen goes here. Put a **video element (the next video) and the subscribe button** on it in YouTube Studio. The watch-page suggestion is where subscribers watch. |
| **Description** | A subscribe link (`?sub_confirmation=1`) and the community link | Added once, after the episode's own links. |

**Public videos** get the early ask and the end ask. **Unlisted videos** (a class's recording) get only the community ask: nobody browses into an unlisted video, so there is no one to ask to subscribe. **Private videos** get none. An episode that already authors an ask (a `cta` card of the same type, or one pointing at the same page) keeps its own; nothing is doubled. `youtube.ctas: false` on an episode turns the standard off.

## Changing it

Edit the show's file, not the episodes:

- **The wording:** `ctas.early.say`, `ctas.end.say`, `endUnlisted.say`. Keep the voice rules: one breath or two, and a reason for every ask.
- **The link:** `url`.
- **The end card's line:** `endCard`.
- **The description lines:** `description.public` and `description.unlisted`.

Every episode picks up the change at the next build. `src/lib/ctas.test.ts` checks the placement, and every built episode against the rule.

This is a reasoned standard, not a measured result. After a few uploads, compare subscribers gained per 1,000 views and end-screen click-through in YouTube Analytics, and revise the wording or placement here.
