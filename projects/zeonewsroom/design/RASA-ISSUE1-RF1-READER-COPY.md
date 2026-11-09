**Rasa Community newsletter, 27 October 2026**

- **Subject:** Your assistant said “restart.” What did it actually send?
- **Preview line:** Change one value in a router test and see whether the test notices.
- **From:** Rod Rivera, https://profrod.ai/

## A note from Rod

*Draft for Rod to edit or replace. It is Rod's to change.*

Hi everyone,

A test can pass while the thing you care about happens somewhere the test never looks. The assistant says the right thing, and what it did, or what the saved recording shows, tells a different story.

This issue takes one of those examples, small enough to run on your laptop, and turns it into an exercise for your own tests.

[Rod: add the moment from your own building or teaching that made you care about this, and what you would tell a team about it.]

## The restart that wasn’t

*A test that checks the assistant’s reply can pass while the wrong command goes to the device.*

![A customer asks to restart a router. A deliberately wrong reboot mapping records FACTORY_RESET. A test that expects REBOOT fails, so the error is caught.](https://rasa.community/newsletter/2026-10-27/lead.webp)

A customer asks a support assistant to restart their router. They expect a short interruption, and they expect to keep their Wi-Fi name and password.

Now suppose the assistant gives a reassuring answer, but the code that connects it to the router sends a factory-reset command. A test that checks only the assistant’s reply still passes.

That is the setup in our router-support exercise. It uses a simulated provider and a local command recorder, so nothing touches a real router.

**What the test checks.** Four of the restart test’s assertions show the point. They run on the receipt the example returns:

```python
self.assertEqual(result["confirmed_operation"], "reboot")
self.assertEqual(result["command_sent"], "REBOOT")
self.assertEqual(result["commands_sent_this_conversation"], ["REBOOT"])
self.assertTrue(result["settings_kept"])
```

The first says what the customer chose. The second says what was sent. The third says nothing else was sent. The fourth says the settings were kept. Checked on their own, the first and the fourth would still pass with the broken mapping. The second and third are the ones that catch it.

| Check | Original mapping | Broken mapping |
|---|---|---|
| Chosen operation | reboot | reboot |
| Command sent | REBOOT | FACTORY_RESET |
| Command assertion | passes | fails |
| Settings kept | passes | passes |

**How it breaks.** In the example’s data file, the operation called reboot maps to a command value. Change that one value from REBOOT to FACTORY_RESET and leave everything else alone. The customer’s choice still says reboot, and a check that trusts only the chosen operation and the settings-kept flag still passes. The command assertion fails, because the command sent is no longer REBOOT.

The recorder is local, so this shows what the code sent, not what a real router did. The example’s “settings kept” flag comes from the same mapping, so it still reports settings kept. It cannot tell you what a real router would do.

**The habit.** Test the action behind the answer. For a router assistant, check which command was issued. For a booking assistant, check which reservation changed. For a payment assistant, check that the receipt belongs to the order the customer asked about.

**Try it on one of your own tests.** Keep the assistant’s reply unchanged, but make its tool call use the wrong operation or another customer’s record. Does the test fail? If it still passes, you have found a specific place to improve it.

[Work through the router example](https://rasa.community/library/casebook/telco-diagnostics/)

## Two more exercises from the library

### A voice test can pass without the caller hearing the question

A voice test passes: the assistant selects the disputed charge and records the dispute after the caller says yes. But the caller in the test sends the next scripted line without listening, so the pass does not show that the caller received the question.

You inspect one saved call from a fictional bank and run an offline audit. You end with two lists. The first holds what the saved call proves, for example that the assistant picked the right charge. The second holds what it does not, for example that the caller heard the question. One rule to take away: audio arriving is not proof that the whole question played.

[Read the missing-audio guide](https://rasa.community/library/guides/check-for-missing-audio-in-a-voice-test/)

![Schematic of a saved voice test: a question requests transaction confirmation, but the confirmation turn has 0.0 seconds of captured audio. The scripted yes continues and five original checks still pass. This does not show what a person heard.](https://rasa.community/newsletter/2026-10-27/voice.webp)

### Delete one check and the test still passes

A voice assistant should say an order is paid only when it holds a receipt from the payment service for that order and amount. In this exercise, a receipt for the wrong order is signed with a key published for the exercise, and the verifier keeps the requested order pending.

Remove the explicit order comparison and the order is still not marked paid, because the signature calculation also uses the order and amount. Only the variant that removes both, so the signature covers whatever order and amount the receipt itself states, reports the order as paid. You run the variants and see which check each result was really relying on. It is an offline exercise with fictional orders, not a model of a real payment processor.

[Read the receipt case](https://rasa.community/library/casebook/voice-payment-boundary/)

## Run the three exercises yourself

Clone the repository, then check out the revision each exercise names. The offline checks use only Python’s standard library and make no provider calls. The saved-call audit needs Python 3.12.

[Open the repository](https://github.com/RasaHQ/rasa-community-resources)

## Keep reading

The library has more exercises like these for people who build and test assistants.

[Browse the library](https://rasa.community/library/)

