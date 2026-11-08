**Created:** 2026-10-30 · **Last-updated:** 2026-10-30 · **Status:** `ACTIVE`

# Operator-forwarded feedback on Rasa newsletter issue 1 (r28b): final edits, then release

Pasted by the operator at about 03:38Z with: "we need the images urgently such that we can release it!" Kept verbatim as data:

> **This now works as a community newsletter.** The Prof Rod section fits naturally after the Gemini project and gives readers a reason to follow the link. I would stop restructuring it.
>
> Make these final edits:
>
> - **Heading:** Change "The feature: the restart that wasn't" to **"The restart that wasn't."**
> - **Mistral:** Replace the last two sentences with: "For your application, compare latency and transcription quality on the languages and call conditions you expect." "Mistral says" already attributes the figures.
> - **Embeddings:** Change "Different embedding models produce incompatible vector spaces" to **"You generally cannot compare vectors produced by different embedding models."** This avoids an unnecessarily absolute claim.
> - **New York:** Link directly to the event or registration page. Use **"Join the New York masterclass"** as the link text.
> - **Closing:** Replace "a fix for a trap you hit" with **"a solution to a problem you encountered."**
>
> Two production checks remain: `media/lead.webp` and `media/voice.webp` must resolve to hosted images in the delivered email, and the product announcements, event details and destination links need final verification. I have reviewed the supplied copy here, not independently verified those sources or seen the rendered email.
>
> **Editorially, this is ready after those small corrections.** It teaches something concrete, recognises a contributor, connects to your educational work and invites participation.

## Architect actions

- rasa-ops applies the five edits exactly as worded to r28b (a new file, r28c), and nothing else: no restructuring.
- The New York link: the direct event or registration page on Rasa's own site, opened and checked by rasa-ops, never guessed.
- Final verification: every product announcement, event detail and link, each opened and recorded.
- The Prof Rod section stays as it is (the feedback endorses it), which answers his open choice on those links unless he says otherwise.
- The two pictures are the only blocker for release: replacement pair by 05:00Z (ducktyper renders now, without waiting for the comic engine PR) with rasa building the same pair by hand by 05:30Z as the fallback. Pictures go to Rasa's HubSpot file storage; the email preview is rendered in HubSpot and its link comes to his page.

## Addendum 1, 03:48Z: the operator's final copy decision (replaces the Architect's actions above where they differ)

> Use the New York Luma page as the masterclass CTA. Your clarification resolves which event page is intended: [Join the New York masterclass](https://luma.com/56nl6dpz). Keep the heading without a full stop. Keep the embeddings sentence as revised. No further copy changes. Update the verification record to note that you confirmed the Luma destination. Proceed with the two images, the HubSpot draft and the test email. Sending to the mailing list remains subject to your approval after reviewing the test email.

So: final text is r28c-v3 (from r28c-v2: heading without full stop, Luma link). Release path: picture pair (rasa, by hand) → operator uploads both to HubSpot Files → zeonewsroom's draft with those URLs → operator's HubSpot test-send → his approval → list send.

## Addendum 2, 04:00Z: the operator's exception to the dt-library rule, for issue 1 only

Asked whether issue 1 waits for dt-library to admit its three linked sources (Claude Duet article, Mistral Voxtral 3 announcement, the RasaHQ community project), which dt-library's receiver cannot take today, he answered verbatim: "send without waiting".

So: issue 1 is built and sent without dt-library admission references for those three items. rasa-ops' 22-row check table (each opened and checked on 30 Oct) is their evidence. dt-library admits the three once its receiver fix is installed, and zeonewsroom then records their references against the sent issue. The no-exception rule of 24 Oct stands for every other case; this is his exception for issue 1.

## Addendum 3, 04:32Z: the operator REJECTED the HubSpot draft (format and the Prof Rod part)

His words, verbatim:

> "My draft book chapter, “Embeddings and vector search: when words are not enough,” explains why. You can also subscribe to the Prof Rod newsletter on the site" this part sounds so lame, why "my draft book chapter" and why would someone subscribe to the newsletter for something that they don't know? we are not offering any value there, or relevance or information, we don't even explain what the newsletter is about, etc. Also, the font sizes seem to be very inconsistent throughout the newsletter. Sometimes we have buttons, sometimes we have links, and at no point I introduce myself there, yet, I say "my draft book" and also i don't sign the newsletter nor say goodbye or have any call to actions, etc. At the bottom, we have "More from Rod Rivera at profrod.ai / Make a Tool an Agent Can Operate: Ten Rules from a Retrofit / How to Build an RL Environment With a Verifier in Python" why? that is such a weird placement and feels so irrelevant and shoehorned and not natural. Overall, the content is now ok but the format is sloppy and the whole profrod part feels so unnatural and forced and bad, plus the layout is really lame and inconsistent. Rejected

Fixes commissioned (Architect): text r28d by rasa-ops (a short personal introduction by Rod at the top from facts on record, the foundations item rewritten to give value and relevance with no 'draft' and no unexplained subscription pitch, a closing with goodbye, his signature and one clear call to action, the 'More from Rod Rivera' block removed); layout by zeonewsroom following rasahq/brand docs/email.md and examples/email (one type scale, one CTA rule: a single primary button per message, links elsewhere); a rendered desktop and phone preview to the Architect first, checked against every point above, before any HubSpot update or operator look.

## Addendum 4, 04:40Z: the operator's corrections and his direction on the template

- "it is not 'my book' it is 'Prof Rod's book' and Prof Rod is a character, not me." He rejected the README-based introduction ('I lead the community resources catalog on GitHub'); two new introductions are with him to pick.
- Template, verbatim: "on the hubspot template, we need to fix it and have a consistent template that is beautiful and on-brand and top notch and consistent". So the recipe route becomes a proper, reusable Rasa newsletter template for every issue, not a one-off for issue 1.

## Addendum 5, 2026-10-30T05:14Z: the New York section described the wrong event

Operator: "the nyc event is wrong ... it has nothing to do with what you wrote there", pasting the Luma description. The draft said a customer-service voice agent with a simulated business system; the Luma page https://luma.com/56nl6dpz is "Build an Agent Factory with OpenAI's Agents API and Rasa Mantle", 3 Nov 15:00-18:00 ET, The Assembly, Midtown Manhattan. Cause: no review compared the event paragraph with the event page itself; the Luma check confirmed only the link. Fix sent to rasa-ops (r28h) and zeonewsroom (draft update) at the time above: preheader, the event paragraph and the button label, rewritten from the Luma text.

## Addendum 6, 2026-10-30T05:18Z: r28h paragraph rejected in two places

Operator: "Midtown Manhattan, 3 to 6 pm Eastern, <- rejected, if you are in new york, you don't care about the time zone, also who talks like that? one only mentions when the event starts. Also instead of technical founders, it should be CTOs, and no, they don't need to be familiar with claude code or codex." Fix: "at The Assembly in Midtown Manhattan at 3 pm" and "It is for developers, AI engineers and CTOs; no Rasa experience needed, bring your laptop." Approval apr_f93bf5ae withdrawn; new update ordered from zeonewsroom, r28i recorded by rasa-ops.

## Addendum 7, 2026-10-30T05:28Z: audience confirmed, LinkedIn added

Operator accepted the r28i New York text ("now that is better and we can use that for the newsletter and finally go live"), asked for LinkedIn in the closing (https://www.linkedin.com/in/profrodai/), filed as r28k; update apr_bd0d0473 issued. HubSpot list 7378 is not readable by the Broker; the operator checked it in HubSpot himself: "ok, the segment is correct". Still open before the list send: his approval of apr_bd0d0473 if not yet given, his test email, his "send".

## Addendum 8, 2026-10-30T05:36Z: YouTube videos back in, two only

Operator: "all good with the hubspot newsletter, but in a previous version we had videos from youtube, we had too many, now we have none, we should also promote our youtube content there to drive organic traffic, that is very important". Ordered: one 'Watch on YouTube' section with exactly two recent, issue-relevant Rasa channel videos (real title linked, one sentence each, claim-checked against the video pages), r28l by 06:00Z, approval link by 06:15Z.

## Addendum 9, 2026-10-30T05:48Z: thumbnails now, more graphical from the next issue

Operator: "for youtube, we should include the thumbnails, the newsletter is in general way too text heavy and that makes it look boring, it must have more visual elements, and at the very least we can include the youtube thumbnails, but in future issues, we must become more graphical and interesting". Ordered: r28n with clickable thumbnails (YouTube's own image host, both checked 200 and looked at), approval link by 06:10Z; template v4 (lead image, a picture per main story from rasa-community's og-art generator, thumbnails always, a diagram or chart where a story has numbers, shorter text) as a rendered mock of this issue by 18:00Z.
