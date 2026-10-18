# RULING: newsletter list health: three newsletters decide, Kit deletes, HubSpot keeps history (v1)

**Created:** 2026-10-14 · **Last-updated:** 2026-10-14 · **Status:** ACTIVE · **Answers:** list-health-policy-v1 (zeonewsroom, sha256 02bd3bfd) and its operator version (f7653f71) · **Decided by:** the operator; written up by the Architect

## The operator's words (2026-10-14, about 03:10 UTC)

"regarding the list health, we should keep in mind that we have not sent out an email in a long time, and for profrod, the email addresses have been collected through events and other things that rod has organized, but he has not sent emails, so right now we can't really tell who will engage and who won't, we got the advice to announce the newsletter and send 3 newsletters out and if by those 3 there are no openings, everyone who has not opened automatically gets removed. I have no idea which services check for email addresses to minimize bouncing, but yes, we could do that, although i think hubspot checks that for you? or kit? and yes, rasa on hubspot is configured to send out emails. On kit, we should delete addresses, as we pay by the number of contacts stored, while with hubspot, we should instead create new pruned lists, and the data stays there historically, as it is attached to the rasa license, and yes agreed with point 6"

## What this decides

1. **No click tiers yet (replaces questions 1 and 2).** The lists have not been mailed in a long time, and Prof Rod's addresses come from events and were never mailed at all. So past engagement can't sort anyone yet.
2. **The three-newsletter rule.**
   - Each list starts with one announcement of the newsletter, then three newsletters.
   - Anyone who opened none of the three is removed automatically. Here, "opened" means opened or clicked.
   - The removal is automatic. No per-batch approval is needed for this rule. zeonewsroom reports the counts to the operator, through the Architect, after each removal run.
   - Every send still goes through the human final touch: his preview before it goes out.
   - Note: Apple Mail opens messages by itself, so opens over-count. The rule therefore keeps a few people too many rather than removing real readers, which is the safe direction.
3. **Address checking before the first send (question 3): yes, in principle.**
   - zeonewsroom first finds out what Kit and HubSpot already check, citing their own documentation.
   - It recommends a service only for what they don't cover, with two price quotes.
   - Nothing is paid without the operator's yes on a quote.
   - Because these lists were never or long not mailed, the check, or the platforms' own equivalent, comes before the announcement.
4. **The Rasa sending setup (question 4).** HubSpot is already configured to send for Rasa. zeonewsroom checks, read-only, whether that is a dedicated sending subdomain. If it isn't, it tells the Architect, and nothing changes without a further ruling.
5. **Removal, per platform (question 5).**
   - **Kit:** removed people are **deleted**, because Kit bills by the number of contacts stored.
   - **HubSpot:** nothing is deleted. A new, pruned list is created for each send, and the data stays in HubSpot as history, because it is attached to the Rasa license.
6. **The standing rule (question 6): agreed.** After the first three newsletters: 6 months with no open or click means one "still want this?" email, then stop mailing; reviewed every quarter.
7. **The safety limits stay as proposed:** complaints at 0.3% stop all sending, 0.1% holds the volume, and hard bounces at 2% stop that group.
