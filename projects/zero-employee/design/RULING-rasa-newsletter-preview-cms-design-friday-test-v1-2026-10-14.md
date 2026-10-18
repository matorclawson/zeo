# RULING: Rasa Community newsletter: the operator sees and edits every issue, it follows Rasa's current design, and a test goes to him every Friday (v1)

**Created:** 2026-10-14 · **Last-updated:** 2026-10-14 · **Status:** ACTIVE · **Decided by:** the operator; written up by the Architect · **Adds to:** RULING-newsletter-list-health-v1, REQUIREMENT-newsletter-pipeline-v1, the CMS joint note v12 (8aec863b)

## The operator's words (2026-10-14, about 19:50 UTC)

"yes, we can grant that api access to the service key. I have to organize that. Before anything goes out, I want to see how the newsletter looks like, also we need the collaboration / cms. I need to be able to work on the wording and choose and replace content from what it chose. The newsletter must also follow the latest rasa design. And we must do a test send out on Friday every week ahead of the newsletter. The test goes to a list that only includes me"

## What this decides

1. **q71: yes.** The HubSpot service key gets the two read scopes, `content` (email events) and `crm.objects.contacts.read` (matching an address to its contact). The operator makes the change in HubSpot himself. zeoconnect writes the exact steps from HubSpot's own documentation, and the Architect puts them on his page.
2. **Nothing goes out before he has seen it.** No issue reaches any real list until the operator has seen it rendered as readers will see it, and said yes to that exact version.
3. **He edits every issue in the CMS.** The editorial CMS (zeoapp, joint note v12) covers newsletter issues as well as articles. For each issue he can:
   - see what was selected, and the other candidates it was chosen from;
   - remove an item, swap it for another candidate, or add one;
   - rewrite any wording: subject line, preview text, intro, item summaries, links' text;
   - preview the rendered email on desktop and phone before saving.

   His version is the one that's sent. Every change is recorded, and the taste stage learns from his swaps.
4. **It follows Rasa's current design.** The email template matches the current rasa.community design: typography, colours, logo, spacing and components, taken from the live site's design source, not from an older copy. When the site's design changes, the template follows before the next issue.
5. **A weekly test every Friday, to him only.** Every Friday, ahead of that week's issue, the issue as it stands is sent through HubSpot to a test list whose only member is the operator. It's a real send from the real account, template and sender, so he sees exactly what readers will get. Then:
   - his edits go in through the CMS;
   - his yes is given against the exact version;
   - only then can the real send go, on the planned day.

   If there's no yes, the issue doesn't go out that week.

## Applying it now

- **Issue 2 (planned Monday 19 Oct):** the test send is Friday 16 Oct. rasa-ops hands the issue to zeonewsroom on the 16th after 09:00 UTC, and the test goes out the same day. If the CMS isn't ready by then, he reviews the test email itself and gives his changes to the Architect, who passes them on. The Monday send still needs his yes.
- **The test list:** a static HubSpot list with exactly one contact, the operator's own address, which he names once. No other address may be added without his say. The send step refuses a test list with more than one member.

## Who owns what

| Part | Owner |
|---|---|
| Scope steps for his page; test-send and real-send support in the Broker | zeoconnect |
| The issue, the Friday test, the yes gate and the send | zeonewsroom |
| Newsletter issues in the editorial CMS (select, swap, edit, preview) | zeoapp, with zeonewsroom |
| The current Rasa design as the template source | rasa (rasa-community site), with zeonewsroom |
| Issue content and the candidate pool | rasa-ops |
| Review of the template, gate and send path | the council |
