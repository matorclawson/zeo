# rasa.community newsletter: HubSpot lists to build (spec for Rasa's HubSpot admin, r1)

This follows the Architect's ruling (ans_054bf0b52520b3f7): the engagement tiers are built as
**active lists** in Rasa's HubSpot (portal 6711345), and Newsroom targets only their list ids.
No new scope is added, and no contact data leaves HubSpot. The plan behind this:
https://github.com/matorclawson/org-zeroemployeeorg/blob/972ea1c05aedde2756bf30f53ee8cb0289855e85/projects/zeonewsroom/evidence/zeonewsroom/ZEONEWSROOM-SOW-17/newsletter-list-recovery.md

Judge engagement by **clicks, never opens**, because Apple Mail's privacy feature makes opens
unreliable. Property names are HubSpot's standard labels; check them in the list builder.

## The test list (static, built first)

| Name | Type | Members |
|---|---|---|
| `rasa.community newsletter · test` | static | the operator's own addresses only, at most 5 |

## The base, included in every tier

- `Updates from Rasa Community` (subscription 59483901) **is subscribed**
- `Marketing contact status` **is** marketing contact
- `Unsubscribed from all email` **is not** true
- the contact has no hard bounce (`Email hard bounce reason` is unknown, or the equivalent)

## The four tiers (active lists)

| Name | Filter on top of the base |
|---|---|
| `rasa.community newsletter · A · active` | `Last marketing email click date` is less than 90 days ago, **or** `Create date` is less than 90 days ago |
| `rasa.community newsletter · B · lapsing` | `Last marketing email click date` is between 90 and 365 days ago |
| `rasa.community newsletter · C · dormant` | `Last marketing email click date` is between 365 and 730 days ago |
| `rasa.community newsletter · D · long dormant` | `Last marketing email click date` is more than 730 days ago, **or** is unknown; **and** `Create date` is more than 90 days ago |

A contact falls in exactly one tier, and the four together cover the base.

## What to send back, through the Architect

- each list's **id and current size**;
- the base's size, meaning how many contacts are subscribed to `Updates from Rasa Community`.
  If it's much smaller than expected, the community sign-ups may not be on that subscription
  type, and that's a consent question for Rasa's owner before any wider send.

## How they're used

1. The test list first. The operator approves the exact preview in the browser.
2. Tier A only, for the first issues.
3. Tier B in batches, while spam complaints stay under 0.1% and hard bounces under 2%.
4. Tier C gets one re-permission email and one reminder; those who don't click within 14 days
   are set to non-marketing.
5. Tier D is set to non-marketing and isn't mailed (the plan's recommendation; the operator
   decides).

List 1450 (`Opted in to Updates from Rasa or Newsletter`) is **not** a send target.
