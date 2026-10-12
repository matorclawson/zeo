---
title: "Six checks before your agent writes to a real system"
description: "A thrown error, a pending order, a later yes: what each one does not prove."
---

Six casebook entries were published in the past week. In each one, a fictional service produces an actual result that is easy to misread.

## [A reminder can be sent before its receipt code fails](https://rasa.community/library/casebook/reminder-deduplication/)

Remove one delivery-time check and an old appointment reminder still goes out before the receipt code throws. A caller that sees only the exception would assume nothing was sent.

**Check:** Look up the original attempt before you send again.

## [One passing transfer refusal can hide a missing check](https://rasa.community/library/casebook/banking-transfer/)

Delete either of the transfer's two checks and the refusal still passes, because the other check fails too. Delete both and the fixture posts the transfer, leaving a negative balance.

**Check:** Test a stale balance and insufficient funds with separate inputs.

## [A correct device correction was rejected by our parser](https://rasa.community/library/casebook/retail-guided-selling/)

The shopper said it was the regular Lumen 7, not the Pro. The model sent the right words to the tool, the parser rejected them, and the assistant asked for a device the shopper had already named.

**Check:** Read the tool argument before you blame the model.

## [Three pending move orders need different recovery steps](https://rasa.community/library/casebook/utilities-service-move/)

No confirmation, a wrong-date read-back and a lost acknowledgement all return pending. Only the lost acknowledgement leaves a closure already scheduled.

**Check:** Keep the original order reference when you recover or amend a move.

## [Mentioning an attachment does not mean it was received](https://rasa.community/library/casebook/insurance-file-claim/)

The customer says they sent photos and an invoice, and the intake service still lists both as not provided. A file that is still being scanned blocks filing, and the earlier confirmation is refused when a scan changes the report.

**Check:** Read upload status from the service, not from the conversation.

## [A later yes must not erase a hardship disclosure](https://rasa.community/library/casebook/banking-collections/)

A customer says, in Spanish, that they cannot cover rent, then asks for the six-payment plan. The plan is refused at staging and again at recording, because the earlier disclosure still applies.

**Check:** Put the hardship stop inside confirmation, not only at the start.

Every entry, by industry and by role, is in the casebook library. [Browse the casebook](https://rasa.community/library/casebook/)
