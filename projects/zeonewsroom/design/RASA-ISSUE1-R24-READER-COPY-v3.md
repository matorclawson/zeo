**Rasa Community newsletter, 27 October 2026**

*Reader copy for approval. This is the text of the newsletter; the notes for the approver are in a separate file.*

- **Subject:** Tests that pass while the agent gets it wrong
- **Preview line:** A saved voice test, an offline grader and a broken command mapping: what each check missed.
- **From:** Rod Rivera, https://profrod.ai/

# Tests that pass while the agent gets it wrong

**A green result tells you what the test looked at. These cases show what it did not look at.**

The examples in this issue use made-up companies: a travel firm, a bank, a phone provider. Their services are small programs written for the exercise, so nothing here describes a real customer or a real failure.

Each example produces a result that looks like success, then checks whether it is.

> Picture (opening). Words in the picture: “The switch says pass. The stage beside it is empty.” Description for screen readers: A paper-craft switch with a green lamp stands at the left of a stage; the right side of the stage is empty.

## What a passing test did not check

*Three of the pieces in the library found the same gap. The check passed, and the thing it was meant to show had not happened.*

> Picture (lead article). Words in the picture: “An envelope passes the switch. A second one sits apart.” Description for screen readers: An envelope crosses a green-lit switch at the left; a second envelope appears separately at the right.

Take a voice assistant that asks before it records a disputed card charge. Its test passes: the assistant picks the right charge and records the dispute after the caller says yes.

The guide “Check for missing audio in a saved Rasa voice test” then looks at what that test did not show. The caller in the test does not listen. It sends the next line of the script, so the dispute can be recorded without anything showing that a spoken exchange finished. The recorded text, the guide says, is not a transcript of audio someone listened to.

A second piece finds the same gap in the checker itself. The grader, the automated check that decides whether a coding agent’s change is accepted, ran the agent’s code inside its own test process. That code could end the process early and still be accepted. The guide’s fix is to keep the agent’s code away from the process that decides whether its tests passed.

The third is a router restart. The assistant describes a restart and says the Wi-Fi name and password will stay, but the software layer between the assistant and the router could send a factory reset. The piece breaks one command on purpose, and a check that reads only the assistant’s reply still reports that settings were kept.

In this exercise, a test that looks at the local command log catches the injected fault.

A green result answers the question the test asked. Before you rely on it, ask what it would have shown if the thing you cared about had not happened.

### Three questions for a passing test

- Did the check look at what happened, or only at what was reported?
- Can the thing being tested end or change the check?
- Which part of the pass still needs more evidence?

[Read the missing-audio guide](https://rasa.community/library/guides/check-for-missing-audio-in-a-voice-test/)

## Pieces from the library, each with the check to run

### Check AI-written Rasa skills before merging them

A coding agent edits a skill (the instructions the assistant follows) that blocks a customer's card, and the skill must ask for confirmation first. The guide tests whether that requirement survived. It then shows a grader that accepted a change after the agent's code ended the test process early.

**The check:** Run a separate acceptance test on the compiled skill before you merge.

[Read the grading guide](https://rasa.community/library/guides/grade-a-coding-agents-change-to-a-mantle-project/)

> Picture: the piece's own cover image. Description for screen readers: Cover card reading “Keep confirmation in edited skills”, beside a diagram of five rows joining at one box.

### Test approval before a travel assistant releases a seat

Some passengers already have a seat held for them, and the assistant should ask before giving it up. The case tests a refusal, a changed choice and a repeated answer against a fictional inventory service, then looks at which holds remain.

**The check:** Make sure the answer still refers to the seat the passenger was shown.

[Read the seat-hold case](https://rasa.community/library/casebook/disruption-mode/)

> Picture: the piece's own cover image. Description for screen readers: Cover card reading “Test approval before a travel assistant releases a seat”, beside a stack of message bars.

### Check for missing audio in a saved Rasa voice test

One saved voice call, read for what its passing test did not check: whether the caller received the question.

**The check:** Ask what the test would have shown if the caller never received the question.

[Read the missing-audio guide](https://rasa.community/library/guides/check-for-missing-audio-in-a-voice-test/)

> Picture: the piece's own cover image. Description for screen readers: Cover card reading “Check for missing audio in a saved Rasa voice test”, beside a stack of message bars.

### Check the commands sent by your router-support agent

A customer asks for a router restart and expects the Wi-Fi name and password to stay. The software layer between the assistant and the router could send a factory reset while the assistant still says restart. The case follows a restart to its command log, then breaks one command on purpose.

**The check:** Check the command in the log, not only the reply.

[Read the router case](https://rasa.community/library/casebook/telco-diagnostics/)

> Picture: the piece's own cover image. Description for screen readers: Cover card reading “Test the command log, not the reply”, beside a stack of message bars.

### Match a payment receipt to the customer's order

A voice assistant should say an order is paid only when it holds a receipt for that order and amount. A real receipt for another order does not answer the customer's question, so the exercise tries a receipt for another order and keeps the requested order pending.

**The check:** Compare the order and the amount in the receipt before you announce payment.

[Read the receipt case](https://rasa.community/library/casebook/voice-payment-boundary/)

> Picture: the piece's own cover image. Description for screen readers: Cover card reading “Match payment receipts to orders”, beside a grid of check marks and dots.

### Detect a flight change with an unfinished baggage update

Moving a trip to the afternoon also means updating linked services such as baggage. If one update is lost, part of the trip can stay tied to the old flights. The case loses the bag update on purpose and checks how the booking is marked for repair.

**The check:** Inspect every linked service before you tell a traveller the change is complete.

[Read the baggage case](https://rasa.community/library/casebook/travel-booking/)

> Picture: the piece's own cover image. Description for screen readers: Cover card reading “Flag a partial flight change”, beside a grid of check marks and empty circles.

## Where these examples stop

> Picture (limits). Words in the picture: “A book on a table, a server rack apart, nothing joining them.” Description for screen readers: A book on a tabletop at the left and a server rack at the far right, with no connector between them.

### The grading guide is offline code

The grading guide uses a fictional card service and an offline code check. It does not block a real card or show what an assistant says to a caller.

### The router piece reads a local log

The router piece reads a local log of commands, not an independent device. It does not claim that a router or a model was tested.

### The missing-audio guide reads saved calls

The missing-audio guide reads results from calls recorded on 29 September 2026 with Rasa Pro 3.21.0.dev5. It does not place another call or test today's versions.

### The receipt check uses a teaching key

The receipt check uses a public teaching key. The piece says it is a teaching example, not how a real payment company would check a receipt.

### The lost bag update is an injected fault

The lost bag update is an injected failure in fictional service code, not an observed airline or model failure.

## Try this on one passing test

1. **Pick a recent passing test of your own agent.** Choose one where the result looks right to you.
2. **List what it did not observe.** Who spoke, which command was recorded, which receipt came back. The three examples above each left one of these out.
3. **Add one independent check for the first item on the list.** Make it a check the code under test cannot end or change.

## News for people who build assistants

*Editor's note: the news section is still to be written. This copy is not complete without it.*

## Keep reading

The library has more pieces like these, for people who build and test assistants.

[Browse the library](https://rasa.community/library/)

