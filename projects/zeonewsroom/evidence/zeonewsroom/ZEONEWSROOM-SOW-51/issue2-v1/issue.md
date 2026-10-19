---
title: "Four first results that are not enough to act on"
description: "A verified code, a cautious refusal, a shared card ending, a lost acknowledgement."
---

Four casebook entries were published this week. In each one, the first result a fictional service returns is not enough to act on.

## [Recheck a bank transfer when the recipient changes](https://rasa.community/library/casebook/banking-risk-step-up/)

Change the payee's details after the challenge is sent and the customer's code still verifies. Submission then reads the risk again, finds the assessment out of date and sends nothing.

**Check:** Recheck current risk at the final submission, not only at the challenge.

## [Report an insurance decision already on file](https://rasa.community/library/casebook/insurance-policy-status/)

The same recorded claim decision reaches a response guard as serialized JSON. The pinned parser keeps it. A parser that accepts only dictionaries loses it and tells the customer there is no decision.

**Check:** Test the guard with the payload shape it actually receives.

## [Help a customer block the right bank card](https://rasa.community/library/casebook/banking-block-card/)

A verified caller owns two cards ending 5502. Verifying again or spacing the digits cannot choose between them, so nothing is blocked until the caller picks one.

**Check:** Resolve the spoken ending to one card reference before asking the caller to confirm.

## [Recover a card dispute after its reply is lost](https://rasa.community/library/casebook/banking-dispute/)

The case service records the dispute but loses its acknowledgement. Looking up the original submission key finds the recorded case, so a missing reply does not show that the filing failed.

**Check:** Keep the original submission key and look it up before any second write.
