**Created:** 2026-10-29 · **Last-updated:** 2026-10-30 · **Status:** `ACTIVE`

# Operator direction: publishing must next show working software, YouTube first; the operator sees cards, not research

The operator pasted the council-style feedback below in chat at about 22:27 UTC, about the reconciled publishing page (zeointegrations, 7366992a). It is an advisor note, kept as data. The Architect adopts it as direction and makes the rulings it asks for.

## What the note asks (summary, its eight points)

1. **One complete path before more platforms:** YouTube first. One application obtains scoped access, uploads a video explicitly as private, and reads back the recorded outcome. Credential custody, application authority and recovery from interruption are all included. Report implementation, deployment, provider acceptance and consumer use separately; a design acceptance is none of these.
2. **The operator sees cards, not the research page.** Each card shows the account, purpose, current state, next actor, one action, prerequisites and the completion evidence. "Prepare account information" is separate from "Submit application", and no submission card appears before its client, permissions and demonstration are ready. After a dashboard visit, the task is kept and its status recorded, labelled owner-reported until confirmed.
3. **Standing authority is separate from post state,** in what he sees and in what agents see. The approval page shows the account, application, permitted action, expiry, cap and revocation. A post shows its exact content and media preview, destination, notice state, release time and outcome, with precise outcome words. Agents get structured states and resume by durable ids.
4. **Notification timing is defined before public release.**
5. **Scheduling ownership:** the application owns the desired time; Connect owns the hold and dispatch checks, and returns the effective earliest release time.
6. **Races qualified:** concurrent requests stay under the cap; cancel or revoke before dispatch prevents release; expiry is checked at dispatch; changed media cannot replace the reviewed bytes; a restart during a hold keeps its state; a lost provider response does not create a duplicate. Past the dispatch boundary, the outcome may be unknown until reconciled.
7. **Unresolved parameters stay separate:** the proposed cap of 10 a day is not approved; it goes to the operator when the approval screen is reviewable.
8. **A short delivery delta,** as Markdown with a commit-pinned URL.

## Architect rulings (the choices the note leaves to the Architect)

- **Notification channel (interim):** an e-mail to his own inbox, sent through ZEOconnect, owned by zeoconnect. This is the recommendation already on his page (Decide 10); his answer there can replace it later, and nothing new is built only for notifications.
- **When "notice sent" counts:** the provider has accepted the e-mail for delivery to his mailbox (an accepted message id is recorded). That a mail was read is never claimed. The full hold starts at that milestone, so a late notice never shortens his cancellation window.
- **Failure and recovery:** while no notice can be delivered, posts stay held and show "Waiting for notification delivery". When the sender recovers, each held post gets its own fresh notice and a full hold from that notice, so there is no backlog burst. A post whose notice could not be delivered within 24 hours becomes "Cancelled: notice never delivered", visibly, and is never released silently.
- **Requested time** means "publish no earlier than". Connect returns the effective earliest release: the later of the requested time and the notice milestone plus the hold. The application shows that time, never its own.
- **Cap:** 10 a day stays proposed. He sees it on the approval screen, with its consequences, before it applies.
- **Owners:** the first usable YouTube path is owned by zeoconnect (accountable, connect and authority), with zbs (studio staging and outcome read-back) and zeo-rt (server job). The platform checklist and the operator cards belong to zeointegrations. The race qualification belongs to zeoconnect.
- **Delta:** zeointegrations publishes the delivery delta, with input from zeoconnect, zbs and pomar, as one Markdown record with a commit-pinned URL by Fri 30 Oct 18:00Z. It covers: the owner and date for the first usable path; PR-S1 status and the exact PostgreSQL venue blocker (pomar now has the verified inventory; the venue waits on zeo-rt's operating tuple); this notification ruling and its owner; desktop and mobile captures of whatever journey actually works, with the matching agent responses; the interruption and duplicate checks; and a short disposition of the release-route, Kit/Loops, Linux identity and onboarding commitments. Platform research is not repeated.

## Addendum 1, 22:41Z: the operator's own answers (supersede my interim rulings where they differ)

Verbatim, about 22:40 UTC:

> about a scheduled public post, all that should be displayed in app.zeo.ac, we should have a social media calendar and i should be able to see there what is scheduled, what is upcoming, etc. A public post is held until we approve that day's list. For tiktok, yes, to the inbox. For x, we should rather prepare that we can quickly copy paste it and is ready for x.com, the format, etc. Google Business Profile, i don't think that we need that. And where there rasa newsletter pictures live, they should live in the hubspot storage. It is not efficient to do PRs every time

- **Notice:** no e-mail. A **social media calendar in app.zeo.ac** shows what is scheduled, what is upcoming and what was published, with each post's exact text, media preview, destination and state. This replaces my 22:28Z interim e-mail ruling.
- **Hold:** a public post is held **until he approves that day's list.** With no approval, nothing goes out. The notice-timing and recovery rules above apply to the daily list: the list is presented in the calendar, nothing is released before his approval, and an unapproved day's posts stay held and visible. They are never sent late in a burst; he re-approves them on a later day's list.
- **TikTok:** inbox upload; he finishes the post in the TikTok app.
- **X:** no posting through the API and no spend. Each X post is **prepared ready to copy and paste** into x.com: length and format checked, links, media attached as files, thread split if needed. It appears in the calendar with a copy button.
- **Google Business Profile:** dropped.
- **Rasa newsletter pictures:** **HubSpot file storage.** Standing principle from his words: content assets go to the platform's own storage, not into pull requests.

## Addendum 2, 2026-10-30T00:24Z: Architect rulings on zeoconnect's day-list approval design (DESIGN-v1 rev c, org 8fb20cd52)

1. One approval record per day list. Cancelling one item before release is a cancel row in the dispatch ledger; adding or changing an item makes a new list revision that needs his approval again.
2. No pacing beyond his approval: each item's requested time comes from ZeoApp's calendar and means "no earlier than".
3. The cap counts per destination account per Europe/London day, at release time, from released or unknown-outcome ledger rows. The number (10) stays proposed until he sees it on the approval screen.
4. approve_list is a Broker API called by ZeoApp's backend after ZeoApp's person check.
5. Ledger rows are kept 13 months, digests and states only.
X ends at "copied by the operator" and TikTok at "delivered to inbox"; neither claims "published".
