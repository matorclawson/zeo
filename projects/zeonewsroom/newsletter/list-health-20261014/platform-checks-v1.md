# What Kit and HubSpot already check about email addresses (for the list-health ruling, point 3)

Read on 2026-10-14 from the platforms' own help pages. Nothing was changed or sent; no credential was used. "Does not say" means the page I read is silent, not that the platform does nothing.

## Kit (profrod.ai)

| Question | What Kit's own pages say |
|---|---|
| Does Kit verify an address on import or sign-up? | **Not documented.** The subscriber page and the deliverability page do not say Kit validates addresses on import, on sign-up or before sending, and neither recommends a verification service. The only sign-up step described is double opt-in. |
| What happens to a bad address? | Reactive only. "We automatically unsubscribe bounced subscribers" after a **hard bounce**, and complained subscribers too; both stop counting toward billing. A soft bounce changes nothing. |
| Engagement | "Cold" = confirmed, with no open **or click** in 90 days (30 days for newer subscribers). The rule "cannot be modified". Cold subscribers still count toward billing. |
| Billing | "Only subscribers with the Confirmed status count." Unsubscribed, bounced, complained and blocked do not. |
| Old or never-mailed lists | The deliverability page says to "ramp up your sending by starting with your most engaged subscribers" and, for imports, expects people who "have been engaged in the last 12 months". **Prof Rod's addresses were collected at events and never mailed, so they do not meet that expectation: ask Kit support before the announcement**. |

Sources: https://help.kit.com/en/articles/2502651-the-subscriber-profile-page-and-status ; https://help.kit.com/en/articles/3215993-getting-started-with-deliverability-success ; https://help.kit.com/en/articles/2502719-troubleshooting-importing-subscribers-pre-import

## HubSpot (rasa.community)

| Question | What HubSpot's own pages say |
|---|---|
| Does HubSpot verify an address on import or on a form? | **Not documented** on the pages I read. HubSpot does **not** automatically drop an invalid address that has never bounced in the account, unless it bounced globally across HubSpot. |
| What happens to a bad address? | Reactive: it will not send to a contact that previously hard bounced for a permanent reason; those show on the Not Sent tab. |
| Engagement | "Don't send to unengaged contacts" is on by default and counts an open or a click: a contact who never engaged and ignored the last 11 emails, or who engaged once and ignored the last 16, is skipped. |
| Its own sending limits | A marketing-email suspension can follow a **5% hard bounce rate, a 0.1% spam report rate or a 3% unsubscribe rate** in a month. |
| Spam traps | The page describes monitoring and blocklist response after the fact; it does not say HubSpot checks for traps before sending. |

Sources: https://knowledge.hubspot.com/marketing-email/understand-spam-traps-and-email-blocklists ; https://knowledge.hubspot.com/marketing-email/why-is-my-email-suspended ; https://knowledge.hubspot.com/marketing-email/what-is-graymail-and-how-can-i-avoid-sending-my-email-to-unengaged-contacts ; https://knowledge.hubspot.com/marketing-email/send-emails-to-contacts-who-previously-bounced

## The gap, and what follows

1. **Neither platform documents a check of an address before the first send.** Both only react after a hard bounce. For lists never or long unmailed that means the first send is the test, and it is the send that does the damage. The gap is real, so a verification step before the announcement is justified (the ruling: yes in principle).
2. **A conflict with the policy's stop rules.** HubSpot itself can suspend sending at a **0.1% spam rate**, but the stop rule we proposed for all lists is 0.3% (Google's line). For Rasa's HubSpot list the stop and hold lines should be at or below HubSpot's own. Recommendation: on HubSpot, hold at 0.05% and stop at 0.1%; keep 0.1% hold and 0.3% stop on Kit. The operator's ruling keeps the proposed limits; this is flagged for him, not changed.
3. **Quotes.** I found public list prices only for one service: ZeroBounce pay-as-you-go starts at $39 for 2,000 addresses (about $0.02 each at that tier, volume tiers need a quote). One other pricing page could not be read. I have **no real quote yet**: sizes of the two lists are needed first, and an address-verification service receives every address, so Rasa's privacy owner must clear the processing before any upload. Two written quotes follow once the counts are known; nothing is paid without the operator's yes.

## Rasa's sending domain (ruling point 4): not checked, and why

HubSpot shows whether a dedicated subdomain is connected under Settings, Content, Domains & URLs, **Email Sending** tab (statuses: Not authenticated, Partially authenticated, Authenticated). **Newsroom cannot read that today:** the only HubSpot operation Newsroom has is `hubspot.newsletter.create_draft`, and I do not read credentials. So I could not do the read-only check. Two ways: Rasa's HubSpot admin reads that tab and sends the domain name and its status (a minute's work), or a read-only ZEOconnect operation is added. Until then: not known.
