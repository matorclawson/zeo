# Newsletter List Recovery

*profrod.ai on Kit · rasa.community on HubSpot · about 60,000 registered addresses. Written 2026-10-12 by zeonewsroom for the operator, from the sources listed at the end. It was first published as a claude.ai page, which the operator has since ruled out: the org's copy is this file.*

How to bring two large, mostly dormant lists back into use without damaging sender reputation, how to prune them (remove on Kit, keep and exclude on HubSpot), and how to test and improve the newsletter once it runs.

## The short version

- **Never send the whole list at once.** Start with people who clicked recently, and add older groups in batches, stopping when bounces or complaints rise.
- **Judge engagement by clicks, not opens.** Apple Mail pre-loads emails, so many dormant readers look like openers. Kit's "cold" flag and HubSpot's unengaged filter both count those opens.
- **Ask before removing.** Long-dormant people get one "do you still want this?" email with a one-click keep button. Anyone who doesn't click is removed.
- **The oldest addresses are the riskiest.** Abandoned mailboxes get recycled into spam traps, and verification services can't detect them. Addresses with no activity for over two years are safer removed without mailing.
- **A/B test for big differences only.** After pruning, the lists are too small to detect small improvements in one send. Test bold changes, measure clicks, and repeat a test across several issues.

## The limits Gmail and Yahoo enforce

Both lists are well past the 5,000-messages-a-day line where Google's bulk-sender rules apply. These come from Google's and Yahoo's own sender pages.

| Requirement | What it means for us |
|----|----|
| SPF, DKIM and DMARC (at least `p=none`), with the From domain aligned | Check both sending domains before the first send. A DKIM key of 1024 bits or more; Google recommends 2048. |
| Spam complaint rate below 0.3%, with a target below 0.1% | 0.3% is where Gmail starts penalising. Aim for under 0.1%, measured in Google Postmaster Tools. |
| One-click unsubscribe (RFC 8058 headers), plus a visible link in the body | Kit and HubSpot add these. Yahoo requires unsubscribes to be honoured within 2 days. |
| "Start with a low sending volume to engaged users, and slowly increase" | Google's own wording. A list that hasn't been mailed in a long time is ramped up like a new sender. |
| Periodically confirm subscribers still want mail; remove people who don't read | Both providers say this. It's the basis for the re-permission step below. |

## Stop rules for every batch

0.3%spam complaints: stop all sending and investigate. This is Gmail's enforcement line.

0.1%spam complaints: pause the ramp and hold volume at the last good level.

2%hard bounces in a batch: stop that tier and verify the rest of it first.

The 0.3% and 0.1% figures are Google's. The 2% bounce limit is a common industry working rule that no provider publishes, so treat it as our choice.

## Why old, quiet lists are dangerous

- **Recycled spam traps.** Mailbox providers take over abandoned addresses and use them to catch senders with stale lists. Estimates of how long an address must sit unused range from about 12 to 36 months; these come from vendors, not the providers. Hitting traps can get a sending domain blocklisted.
- **Verification has a blind spot.** Verification services find addresses that will bounce, but a mailbox already recycled into a trap looks valid. A pass lowers risk; it doesn't remove it.
- **People who forgot they signed up press "spam".** A reader who joined years ago and hears nothing until now is the most likely to complain.
- **Open rates mislead.** Apple Mail Privacy Protection loads every email in the background, so the sender records an open whether or not anyone read it. Use clicks, sign-ups and site activity as the real signals.

## Sort everyone into tiers first

One definition for both lists, based on the last **click** (or the sign-up date for new people). Sources disagree on the cutoffs, from 90 days to 18 months, so these are our proposed choices.

| Tier | Who | What happens |
|----|----|----|
| A · Active | Clicked in the last 90 days, or signed up in the last 90 days | Gets every issue from day one. |
| B · Lapsing | Last click 3 to 12 months ago | Added in batches once A sends cleanly. |
| C · Dormant | Last click 12 to 24 months ago | Verified, then one re-permission email and one reminder. Removed if they don't click. |
| D · Long dormant | No click in over 24 months, never clicked, or no engagement data at all | Recommended: removed without mailing. Optional: one re-permission try, only for verified addresses, in small batches, at the very end. |
| Always out | Hard bounced, complained, unsubscribed | Never mailed again. Both tools already suppress these automatically. |

## The recovery, in order

| When | Step |
|----|----|
| Week 0 | Check authentication on both sending domains. Export each full list, so there's a backup and a record of consent. Build the tiers. Run C and D through a verification service. Set up Google Postmaster Tools. |
| Weeks 1–2 | Send the regular issue to tier A only. This sets the baseline for clicks, bounces and complaints. |
| Weeks 3–6 | Add tier B in batches, each send roughly a quarter larger than the last, while the stop rules hold. Hold or roll back the moment one trips. |
| Weeks 7–8 | Send tier C one plain re-permission email ("Still want the newsletter? Keep me on the list", one button), then one reminder a week later. Anyone who doesn't click within 14 days is removed. |
| Week 9 | Remove tier D, or give the verified part one re-permission try if you choose. Then switch to the steady-state rule below. |
| Ongoing | A sunset rule: anyone with no click for 6 months gets one re-permission email, then removal. Review it every quarter. |

Google gives no numeric ramp schedule; the quarter-per-send pace is a conservative working choice. Smaller tiers finish sooner, and a tripped stop rule adds time.

## profrod.ai on Kit: remove

- **What Kit does already.** Hard bounces and spam complaints are unsubscribed automatically. Kit marks someone "cold" after 90 days without an open or click (30 days for newer subscribers). The rule can't be changed, and because it counts opens, many truly dormant people won't be marked cold. Build our own segment on clicks instead.
- **Cost.** Kit bills only Confirmed subscribers, cold ones included. Unsubscribed, bounced and complained people aren't billed, so pruning lowers the bill straight away.
- **The win-back.** Kit's own list-cleaning automation pattern works for tier C: tag them, send the re-permission sequence, give clickers a "reactivated" tag, and remove the rest a week after the sequence ends.
- **Removal in two steps.** First unsubscribe, which stops billing and mailing at once; Kit's API supports this (`POST /v4/subscribers/{id}/unsubscribe`). Then delete. I found no delete endpoint in Kit's v4 API, so deletion is likely a bulk action in Kit's app; check before planning around it.
- **Keep a hashed "do not re-add" list.** Deleting erases Kit's memory that someone left, and Kit warns that deleting and re-adding people without consent breaks consent rules. Before deleting, store a SHA-256 hash of each normalised address outside Kit, and check every future import against it, so an old CSV can't quietly bring someone back.

## rasa.community on HubSpot: keep, but send to pruned lists

- **What HubSpot does already.** "Don't send to unengaged contacts" is on by default. A contact counts as unengaged if they never engaged and ignored your last 11 emails, or engaged once and then ignored the last 16. It counts opens, so it misses Apple's false opens.
- **One sendable list.** Build an active (auto-updating) list. It includes contacts subscribed to the newsletter subscription type who are marketing contacts, haven't bounced, and either clicked a marketing email in the last 12 months or were created in the last 90 days. Add one active list per tier to drive the phases. Check the exact property names in the account.
- **Cost.** HubSpot bills marketing contacts. Set tier D, and tier C people who don't respond, to non-marketing. They stay in Rasa's CRM for sales and records, but stop counting toward the bill from the next update date. On Professional and Enterprise, a workflow can do this automatically.
- **Protect Rasa's own email.** These sends go out from Rasa's company HubSpot account, so a bad send could hurt the reputation of Rasa's everyday email. Connect a dedicated sending subdomain for the community newsletter. It isolates much, though not all, of the risk.
- **Consent.** The community sign-up notice says Rasa will share "updates & news about the company". The UK privacy regulator (ICO) says consent has no fixed expiry date but becomes harder to rely on as it ages. The re-permission email also refreshes consent. Rasa's privacy owner should confirm the wording.

## A/B testing that tells you something

Measure **unique click rate**, not opens. The table shows how many recipients each version needs to detect a lift reliably (95% confidence, 80% power, two versions).

| Current click rate | Detect +10% | +20%   | +30%  | +50%  |
|--------------------|-------------|--------|-------|-------|
| 2%                 | 80,681      | 21,108 | 9,797 | 3,825 |
| 4%                 | 39,475      | 10,316 | 4,783 | 1,863 |
| 8%                 | 18,871      | 4,920  | 2,275 | 882   |

Recipients per version, from the standard two-proportion formula. A pruned list of 10,000 can only detect changes of about 30% or more in a single send.

- **Test bold changes, one at a time.** In order of likely value: subject-line framing, send day and time, issue length (how many items), link and call-to-action wording, sender name.
- **Repeat a test across issues and pool the results.** Fix the sample size and the reading date before sending, and don't stop early. Stopping early is a common way tests go wrong.
- **On Kit:** the built-in test covers subject lines only. Two versions each go to 15% of recipients, then the higher open rate wins and goes to the rest. More than two versions needs Creator Pro. Because the winner is picked by opens, treat it with suspicion. For a cleaner test, split recipients randomly with two tags and compare clicks.
- **On HubSpot:** you pick the share of recipients in the test, the test length in hours and the winning metric. Choose click rate, and set a fallback version. Check that the account's Marketing Hub tier includes A/B tests.
- **Track every issue:** delivered, unique clicks, unsubscribes, complaints, hard bounces and the domain's Postmaster reputation. List health is part of newsletter performance, not separate from it.

## Decisions for you

1.  Accept or change the tier cutoffs: 90 days, 12 months, 24 months.
2.  Tier D: remove without mailing (recommended), or give verified addresses one try.
3.  Which verification service to use, and its budget, for tiers C and D.
4.  A dedicated sending subdomain for the rasa.community newsletter in HubSpot.
5.  Rasa's privacy owner's sign-off on the re-permission email and the consent basis.

The tools Newsroom uses today can't change subscribers. zeocore's Kit client covers broadcasts, segments and sequences, and its HubSpot client has no contact or list management. So unsubscribing, deleting, list building and the non-marketing switch happen in the Kit and HubSpot apps, or through new ZEOconnect operations you approve. Newsroom can compute the tiers from exports. Every HubSpot draft Newsroom prepares already asks HubSpot to suppress unengaged contacts.

## Sources

- Primary: [Google: email sender guidelines](https://support.google.com/a/answer/81126); [Yahoo Sender Hub: best practices](https://senders.yahooinc.com/best-practices/).
- Primary: [HubSpot: graymail and unengaged contacts](https://knowledge.hubspot.com/marketing-email/what-is-graymail-and-how-can-i-avoid-sending-my-email-to-unengaged-contacts); [HubSpot: set contacts as non-marketing](https://knowledge.hubspot.com/contacts/set-contacts-as-non-marketing); [HubSpot: marketing contacts billing](https://knowledge.hubspot.com/account/understand-marketing-contacts-billing); [HubSpot: A/B test a marketing email](https://knowledge.hubspot.com/marketing-email/run-an-a/b-test-on-your-marketing-email).
- Primary: [Kit: subscriber statuses, cold subscribers and billing](https://help.kit.com/en/articles/2502651-the-subscriber-profile-page-and-status); [Kit: A/B testing subject lines](https://intercom.help/convertkit/en/articles/2502634-how-to-a-b-test-subject-lines); [Kit API: unsubscribe subscriber](https://developers.kit.com/api-reference/subscribers/unsubscribe-subscriber.md); [Kit partners: cleaning and managing a list](https://partners.convertkit.com/cleaning-managing-list).
- Legal commentary (not the ICO itself): [DMA on ICO consent guidance](https://dma.org.uk/article/direct-marketing-requires-specific-consent-says-new-ico-guidance); [Shoosmiths on ICO email marketing guidance](https://www.shoosmiths.com/insights/articles/youve-got-mail-new-guidance-on-email-direct-marketing-from-the-ico).
- Industry and vendor (weaker; used for direction, not numbers): [MarTech: reviving dormant lists](https://martech.org/7-ways-to-revive-dormant-email-lists-without-wrecking-deliverability/); [Suped: warming up an old list](https://www.suped.com/knowledge/email-deliverability/sender-reputation/how-to-warm-up-an-old-email-list-that-hasnt-been-used-in-a-while); [MillionVerifier: what verification can't fix](https://www.millionverifier.com/blog/the-ugly-truth-about-spam-traps-and-what-email-verification-can-actually-fix/); [Braze: Apple Mail Privacy Protection](https://braze.com/resources/articles/9-ways-email-marketers-can-respond-to-apples-mail-privacy-protection-feature); [Customer.io: conclusive A/B results](https://docs.customer.io/journeys/metrics/conclusive-ab-results/); [InboxAlly: subdomain reputation](https://docs.inboxally.com/deliverability-tips/how-does-reputation-work-between-sub-domains).
- Not read: [M3AAWG Sender Best Common Practices, v4.0 (August 2026)](https://www.m3aawg.org/sites/default/files/doc_files/m3aawg-sender-best-common-practices-aug-27-2026.pdf), the industry's reference document. It is worth a read before finalising the sunset rule; its text couldn't be extracted here.
