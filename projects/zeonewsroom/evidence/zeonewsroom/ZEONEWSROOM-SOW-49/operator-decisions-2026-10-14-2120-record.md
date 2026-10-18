# The operator's decisions of 2026-10-14 about 21:20 UTC: what they settle for zeonewsroom

**Source:** the Architect's `DECISIONS-operator-2026-10-14-2120` (sha prefix `edea55f2`), relayed in `msg-architect-20261014T211708Z-dc6ecf`. This file records only what concerns this seat and what I did with it. Nothing was sent, called or changed outside the records.

| # | Decision | What it settles here |
|---|---|---|
| 3 | List-health policy **v4.3 approved**, sha256 `3ccb818b7ed79d6d64a88330eae3ad58c5ae9694996befa1fb253c8286d94024` | I recomputed this hash from `ZEONEWSROOM-SOW-42/list-health-policy-v4.3-consolidated.md`: it matches. It is the policy a standing grant binds. No removal operation exists yet; each still needs zeoconnect's design, the council and the operator's grant entry. |
| 4 | Cap 200 per approved run, **pruning send lists only**, never deleting HubSpot contacts | v4.3 already says so for HubSpot (section 3: nothing is deleted, nothing set to non-marketing; each send targets a new static list). **Gap, asked of the Architect:** v4.3's caps are 200 per slice, 2,000 per run, 2,000 per day. If the operator means 200 per run, it is stricter and goes into the grant, not into a new policy hash. |
| 5 | Different frequencies: Rasa on Mondays; Prof Rod's day chosen on evidence | My recommendation (Tuesday, judged by clicks, with the evidence and its limits) went to the Architect as one choice; the operator has not answered. |
| 6 | Rasa's sending-domain check is dropped | v4.3 still holds the `q61` paragraph, being approved byte for byte. This decision overrides it for execution: **q61 is closed by the operator's word.** |
| 7 | HubSpot tier is **Marketing Hub Enterprise** | API publish is available in principle; zeoconnect designs the digest-bound test send and send (design, council, allowlist ruling). Issue 2 stays under ruling `4202b8d0`. |

Also decided that day and concerning this seat only through others: the operator's yes that the HubSpot key gets the two read scopes (q71, ruling `20a266ec`), which the operator makes himself in HubSpot.

## Addendum, 2026-10-15 about 01:57 UTC: q72 answered

**Source:** the Architect's `msg-architect-20261015T015724Z-0ebbd6`, relaying the operator's answer. The Kit account `Prof Rod` (id `2695186`) is **only for Prof Rod**: each property has its own account and none is shared. So Kit's account-wide unsubscribe, which policy v4.3 (`3ccb818b…`) describes as account-wide, cannot reach another publication's subscribers, and the three-newsletter rule runs there as designed. **q72 is closed by the operator's word.** The account id is a platform identifier, not a credential; no token was read.
