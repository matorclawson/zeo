# List-health policy v1: proposed for the operator's approval

**Status:** PROPOSED. **Nothing is pruned, unsubscribed, deleted, re-permissioned or sent under this document until the operator approves it in writing.** Newsroom has not changed any list, and no subscriber data is in this repository.
**Applies to:** the profrod.ai list on Kit and the rasa.community list on HubSpot (about 60,000 registered addresses between them), and any later newsletter list Newsroom prepares mail for.
**Builds on:** `ZEONEWSROOM-SOW-17/newsletter-list-recovery.md` (the plan, with its sources) and `hubspot-engagement-tier-lists-r2.md` (the HubSpot lists). The plan says how; this policy says what may be done, by whom, and under which approval.

## 1. Rules that hold before and after approval

1. **No list change without a recorded approval.** An approval names the list, the tier, the action and the maximum count. An approval for one batch is not an approval for the next.
2. **Newsroom computes and proposes; it does not change subscribers.** Newsroom's tools cannot change subscribers today. Unsubscribing, deleting, building lists and setting contacts to non-marketing happen in the provider's app by the operator, or through a ZEOconnect operation the operator approves and Runtime authorises.
3. **No subscriber data in the repository.** Records carry counts, tier names, the digest of an export and the digest of the id list acted on. They never carry an address, a name or a contact id.
4. **Engagement is judged by clicks, never opens** (Apple Mail loads every message in the background).
5. **Removal is reversible first.** A step that stops mailing (unsubscribe, non-marketing) comes before any step that destroys data (delete). Deletion needs its own approval after the stop-mailing step has run for at least 30 days.
6. **The never-mail-again set stays out for good:** hard bounces, spam complaints, unsubscribes. A hashed do-not-re-add list (SHA-256 of the normalised address, held outside the provider) is checked on every import, so an old file cannot bring anyone back.
7. **A stop rule stops everything.** Spam complaints at 0.3%: stop all sending and investigate. At 0.1%: hold the volume at the last good level. Hard bounces at 2% in a batch: stop that tier and verify the rest first. (0.3% and 0.1% are Google's lines; 2% is our working choice.)

## 2. The tiers (the operator decides the cutoffs)

One definition for both lists, on the last **click** (or the sign-up date for a new subscriber):

| Tier | Who | Proposed action |
|---|---|---|
| A, active | clicked or signed up in the last 90 days | mailed from the first issue |
| B, lapsing | last click 3 to 12 months ago | added in batches while the stop rules hold |
| C, dormant | last click 12 to 24 months ago | verified, then one re-permission email and one reminder; no click in 14 days: stop mailing |
| D, long dormant | no click in over 24 months, never clicked, or no data | **stop mailing without sending** (the plan's recommendation); optionally one re-permission try for verified addresses at the very end |
| Always out | bounced, complained, unsubscribed | never mailed |

## 3. What each action needs

| Action | Needs before it runs | Evidence after |
|---|---|---|
| Build the tiers from an export | the operator provides the export; Newsroom computes in a scratch area | tier counts and the export's digest |
| Mail tier A, then B in batches | the issue's own approval (the human final touch) and the stop rules | counts, complaint and bounce rates per batch |
| One re-permission email to tier C | the exact email approved by the operator and Rasa's privacy owner (for Rasa); verification done | send count, click count |
| Stop mailing a set (unsubscribe on Kit, non-marketing on HubSpot) | the operator's approval naming list, tier and maximum count | the digest of the id list acted on and the count |
| Delete on Kit | a separate approval, at least 30 days after the stop-mailing step | the digest of the id list deleted, and the do-not-re-add list updated first |
| Sunset rule (steady state): no click in 6 months, one re-permission email, then stop mailing | the operator's standing approval of the rule, reviewed each quarter | quarterly count |

## 4. Who does what

| Who | Does |
|---|---|
| The operator | approves this policy, the cutoffs and each action; runs or authorises each change in the provider |
| Newsroom (zeonewsroom) | computes tiers from exports, proposes each batch with counts, keeps the evidence and the stop-rule readings |
| ZEOconnect and ZEO Runtime | own any future automated change: scheduling, authority, provider writes and reconciliation (not Newsroom) |
| Rasa's HubSpot admin | builds the HubSpot active lists from the spec |
| Rasa's privacy owner | signs off the re-permission wording and the consent basis for rasa.community |

## 5. Decisions the operator makes (all open)

1. The tier cutoffs: 90 days, 12 months, 24 months, or others.
2. Tier D: stop mailing without sending (recommended), or one re-permission try for verified addresses.
3. The verification service for tiers C and D, and its budget.
4. A dedicated sending subdomain for the rasa.community newsletter on HubSpot.
5. The wait before deletion (proposed: 30 days after the stop-mailing step) and whether Kit contacts are ever deleted rather than only unsubscribed.
6. The standing sunset rule and the quarterly review.

## 6. Not approved by this document

Any send, any list change, any deletion, any import, any use of the hashed list beyond checking. Approval of this policy approves the rules above, not an action.
