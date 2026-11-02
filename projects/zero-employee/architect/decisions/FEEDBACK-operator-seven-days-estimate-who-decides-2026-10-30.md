**Created:** 2026-10-30 · **Last-updated:** 2026-10-30 · **Status:** ACTIVE

# Operator feedback: who decides, and a seven-day estimate relayed unchallenged

Given in chat about 20:24Z, verbatim (he also pasted both external council directions again):

> who is deciding these things? 7 days of work? to deploy on hetzner an existing website? said who? this is at most 8-12 hours of work, you vastly overestimate complexity and that's why we urgently need what the external council requested

## What actually happened

- The 7 days was zeoconnect's own authoring estimate in its design, for the SSH authority, not for the website. The Architect passed it to him as fact with no allowance set. Under the direction of 30 Oct an actor estimates; it does not choose the date. Setting the allowance was the Architect's job and it was not done.
- The activation gate was set by the council, and starting was the Architect's word.
- The Architect also misdescribed the gate as "signed resource records". It is Pomar's signed release feed: the record of which releases may be deployed.
- zeroemployee.org does not depend on the SSH authority. Its deploy uses the existing route.

## Allowances set by the Architect, 20:25Z

| Work | Allowance | Rule |
|---|---|---|
| SSH authority authoring, zeoconnect | 12 active hours | Starts when PR 291's gate is running. Checkpoint at 8. Beyond 12, an extension request stating consumed, produced, why and what else is affected |
| zeroemployee.org on Hetzner | 4 active hours | Existing route; his go and Cloudflare step remain his |
| Signed release feed, pomar | 30 active minutes to report what exists and a measured estimate | A bounded investigation, then an allowance |

No control is relaxed by these numbers. A time budget is an execution allowance, not proof the work finishes within it.
