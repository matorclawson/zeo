# Rasa Community newsletter, 27 October 2026: full copy for approval

Manuscript `r24-manuscript.json` sha256 `b4c0eebde1efc0657a9714cbeaef67b6a32af8f6818d2a22229cf2a9bdd7e911`. Written by rasa-ops for Rod Rivera as editor of record. Nothing has been generated in HubSpot.

## Subject, preview line and headline

- **Subject:** Tests that pass while the agent gets it wrong
- **Preview line:** Three recorded cases where a passing test missed the problem, and the check that found it.
- **Headline:** Tests that pass while the agent gets it wrong
- **Sub-headline:** A green result tells you what the test looked at. These cases show what it did not look at.
- **From:** Rod Rivera (https://profrod.ai/)

## Opening

The examples in this issue use made-up companies: a travel firm, a bank, a phone provider. Their services are small programs written for the exercise, so nothing here describes a real customer or a real failure.

Each example produces a result that looks like success, then checks whether it is.

*Panel (hero):* alt text: A paper-craft switch with a green lamp stands at the left of a stage; the right side of the stage is empty. Caption under the panel: A passing check is not a finished job.

## Lead article: What a passing test did not check

*Three of this week's pieces found the same gap. The check passed, and the thing it was meant to show had not happened.*

*Panel:* alt text: An envelope crosses a green-lit switch at the left; a second envelope appears separately at the right. Caption: A scripted call can pass without a heard question.

Take a voice assistant that asks before it records a disputed card charge. Its test passes: the assistant picks the right charge and records the dispute after the caller says yes.

The guide on missing audio then looks at what that test did not show. The caller in the test does not listen. It sends the next line of the script, so the filing can pass without anything showing that a spoken exchange finished. The recorded text, the guide says, is not a transcript of audio someone listened to.

A second piece finds the same gap in the checker itself. A grader ran the candidate's code inside its own test process, so candidate code could end that process early and still receive an acceptance decision. The fix the guide points to is to keep candidate code away from the process that decides whether its tests passed.

The third is a router restart. The assistant describes a restart and says the Wi-Fi name and password will stay, but the adapter underneath could send a factory reset. The piece breaks one command mapping on purpose, and the reassuring check still reports that settings were kept.

Only an assertion on the command that reaches the device catches the fault.

A green result answers the question the test asked. Before you rely on it, ask what it would have shown if the thing you cared about had not happened.

**Three questions for a passing test**

- Did the check look at what happened, or only at what was reported?
- Can the thing being tested end or change the check?
- Which part of the pass still needs more evidence?

[Read the voice-test guide](https://rasa.community/library/guides/check-for-missing-audio-in-a-voice-test/)

## This week's pieces, each with the check to run

### Check AI-written Rasa skills before merging them

A coding agent edits a skill that blocks a customer's card, and the skill must ask for confirmation first. The guide tests whether that requirement survived. It then shows a grader that accepted a change after the candidate code ended the test process early.

**The check:** Run a separate acceptance test on the compiled skill before you merge.

[Read the guide](https://rasa.community/library/guides/grade-a-coding-agents-change-to-a-mantle-project/)  
Source: https://rasa.community/library/guides/grade-a-coding-agents-change-to-a-mantle-project/ (dt-library item `li_1f1f1ffe5b52e48dba8185121aded844d0cc6b6a5e33928b0d67ae6605b3e366`)

### Test approval before a travel assistant releases a seat

Some passengers already have a seat held for them, and the assistant should ask before giving it up. The tutorial tests a refusal, a changed choice and a repeated answer against a fictional inventory service, then looks at which holds remain.

**The check:** Make sure the answer still refers to the seat the passenger was shown.

[Read the case](https://rasa.community/library/casebook/disruption-mode/)  
Source: https://rasa.community/library/casebook/disruption-mode/ (dt-library item `li_80192b5e1915da544786027780b78f574bca7662f229dabc998f7381f0645c90`)

### Check for missing audio in a saved Rasa voice test

A voice test passes: the assistant selects the disputed charge and records the dispute after the caller says yes. The guide looks at one saved call and asks a second question. Did the caller receive the question?

**The check:** Decide which parts of a passing test you can accept, and which need more evidence.

[Read the guide](https://rasa.community/library/guides/check-for-missing-audio-in-a-voice-test/)  
Source: https://rasa.community/library/guides/check-for-missing-audio-in-a-voice-test/ (dt-library item `li_af226f2e95e1d027f2cc7b1ed1f205a10c8768e16866f9fe0e00cd5dfdcb4fd3`)

### Check the commands sent by your router-support agent

A customer asks for a router restart and expects the Wi-Fi name and password to stay. The adapter could send a factory reset while the assistant still says restart. The tutorial follows a restart to its command log, then breaks one command on purpose.

**The check:** Check the command that reaches the device, not only the reply.

[Read the case](https://rasa.community/library/casebook/telco-diagnostics/)  
Source: https://rasa.community/library/casebook/telco-diagnostics/ (dt-library item `li_d269cc6fd5168e26af77c6f38a7a91b423cccde9568f0187d8582cefd8586197`)

### Match a payment receipt to the customer's order

A voice assistant should say an order is paid only when it holds a receipt for that order and amount. A real receipt for another order does not answer the customer's question, so the exercise tests one and keeps the requested order pending.

**The check:** Compare the order and the amount in the receipt before you announce payment.

[Read the case](https://rasa.community/library/casebook/voice-payment-boundary/)  
Source: https://rasa.community/library/casebook/voice-payment-boundary/ (dt-library item `li_532875b8e1336c6fec12f38d4402baea246708fa14514ba9fb696cd4a8019d82`)

### Detect a flight change with an unfinished baggage update

Moving a trip to the afternoon also means updating linked services such as baggage. If one update is lost, part of the trip can stay tied to the old flights. The tutorial loses the bag update on purpose and checks how the booking is marked for repair.

**The check:** Inspect every linked service before you tell a traveller the change is complete.

[Read the case](https://rasa.community/library/casebook/travel-booking/)  
Source: https://rasa.community/library/casebook/travel-booking/ (dt-library item `li_bdf88b65861b1f34234dc8d80297681545b654650d707eb34df0a92903315925`)

## Where these examples stop

*Panel:* alt text: A book on a tabletop at the left and a server rack at the far right, with no connector between them. Caption: A local log does not prove what a device did.

### Offline code, not a live assistant

The skill-grading guide is a fictional card service and an offline code check. It does not block a real card or show what an assistant says to a caller.

Source: https://rasa.community/library/guides/grade-a-coding-agents-change-to-a-mantle-project/ (item `li_1f1f1ffe5b52e48dba8185121aded844d0cc6b6a5e33928b0d67ae6605b3e366`)

### A local recorder, not a device

The router piece reads a local recorder of commands, not an independent device. It does not claim that a router or a model was tested.

Source: https://rasa.community/library/casebook/telco-diagnostics/ (item `li_d269cc6fd5168e26af77c6f38a7a91b423cccde9568f0187d8582cefd8586197`)

### Saved calls, not today's stack

The voice-test guide reads results from calls recorded on 29 September 2026 with Rasa Pro 3.21.0.dev5. It does not place another call or test today's versions.

Source: https://rasa.community/library/guides/check-for-missing-audio-in-a-voice-test/ (item `li_af226f2e95e1d027f2cc7b1ed1f205a10c8768e16866f9fe0e00cd5dfdcb4fd3`)

### A signature check, not a payment system

The receipt check uses a public teaching key. The piece says it is not a real processor trust boundary or a production signing design.

Source: https://rasa.community/library/casebook/voice-payment-boundary/ (item `li_532875b8e1336c6fec12f38d4402baea246708fa14514ba9fb696cd4a8019d82`)

### An injected fault, not an airline failure

The lost bag update is an injected failure in fictional service code, not an observed airline or model failure.

Source: https://rasa.community/library/casebook/travel-booking/ (item `li_bdf88b65861b1f34234dc8d80297681545b654650d707eb34df0a92903315925`)

## Questions to ask before you say it works

1. **Run the acceptance test on the compiled skill.** Do not merge a skill change on the grader's word alone. The grading guide shows how candidate code can end the test process early and still receive an acceptance decision. Source: https://rasa.community/library/guides/grade-a-coding-agents-change-to-a-mantle-project/
2. **Ask whether the answer still refers to the seat shown.** In the seat-hold case, the answer to an old question must not release a seat that the passenger was never asked about. Source: https://rasa.community/library/casebook/disruption-mode/
3. **Separate what a passing call shows from what it needs.** Decide which parts of a passing voice test you can accept, and which need more evidence, such as whether the caller received the question. Source: https://rasa.community/library/guides/check-for-missing-audio-in-a-voice-test/
4. **Look at the command that reaches the device.** Assert on the command, not only on the reply. A reassuring reply can sit on top of the wrong command. Source: https://rasa.community/library/casebook/telco-diagnostics/
5. **Compare the order and the amount in the receipt.** A receipt for another order does not say that this order is paid. Source: https://rasa.community/library/casebook/voice-payment-boundary/
6. **Inspect every linked service before you say the change is done.** A flight change that loses the bag update leaves part of the trip tied to the old flights. Source: https://rasa.community/library/casebook/travel-booking/

## What changed this week

**This section is not written yet.** PENDING: items come only from dt-library's processed corpus after the Gmail recovery run; content cutoff to be set when it reports (Architect 03:12Z and 04:35Z)

## Keep reading

The library has more pieces like these, for people who build and test assistants.

[Browse the library](https://rasa.community/library/)

---

## Change note against the 02:23Z rejection

The operator wrote, at 02:23Z: *what happened to the graphics in the newsletter, and also the other content? now the newsletter feel so empty, and the wording is so strange, the footer says “All six pieces are in the library” and the title “Six checks before your assistant says it is done” and then the description ... where is the content from zeofetch? the newsletter looks empty and incomplete and very low quality.* At 04:44Z he called the subject, headline and preview line sloppy.

| What he rejected | What changed | State |
|---|---|---|
| Graphics | Three panels (hero, lead, edge) drawn for this issue by Ducktyper, with alt text and a short caption each; the six library cards use each piece's own cover image | Panels rendered; hosting is PR 161 on rasa-community, not yet merged or live; the counter on the panels is being removed |
| Missing sections | The issue now has an opening, a lead article, six library pieces, a limits section, a checklist and a news section | Written, except news |
| Content from zeofetch | The news section takes items only from dt-library's processed corpus | Not written: the corpus holds nothing after 20 October; collection for 20 to 27 October is running |
| Strange wording | Subject, preview line, headline, opening and every section rewritten; no count in the title; the footer line “All six pieces are in the library” is gone | Done in this copy |

## Sources by section

- Opening, headline, subject, preview line, closing: no factual claim.
- Lead article, limits, checklist: the six library pages below only; claim-to-page map in `r24-claim-map.md` (sha256 `2b4994f0c9b2488282ad271c8b87d933dcba774bd434be1db34d10ebce3db081`).
- Library pieces: each card names its page and its dt-library item id (admission commit `8eced477fd116e5b5f66428c5f3d09cd878336c6`).
- News: none yet.

## The operation requested

Approve or return this copy. On approval, and only then, zeonewsroom builds the HubSpot draft from this exact manuscript. No send is requested.
