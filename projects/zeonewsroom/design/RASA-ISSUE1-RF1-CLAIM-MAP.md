# Claim map: reader copy r25, each factual line and the page it rests on
Pages (admitted, commit 8eced477): T = telco-diagnostics (router tutorial), V = check-for-missing-audio-in-a-voice-test, P = voice-payment-boundary (receipt case), B = travel-booking. Line numbers are lines of the page text fetched 2026-10-27 about 00:54Z (see ../2026-10-27-rasa-community-issue-1-r24/proposition-proof-20261027.md). Events: rasa.com/events, saved 2026-10-27T04:54:33Z (file modification time), not yet admitted.

## Lead (T)
- A customer asks for a restart, expects a short interruption and to keep the Wi-Fi name and password: T l18-20.
- The software layer could send a factory reset while the assistant describes a restart: T l20-21.
- It uses a simulated provider and a local command recorder, nothing touches a real router: T l22, l28, l48 (synthetic; local recorder; no router needed l25).
- Four of the restart test's assertions on the receipt: the first three are quoted on the page (T l52-54); the fourth, assertTrue(result["settings_kept"]), is in the same test (tests/test_guard.py lines 183-186 at 4aa0c441) and would still pass if only the command changed, because settings_kept follows the operation's unchanged destructive flag (in the test it runs after command_sent, so with the broken mapping the earlier assertion fails first) (T "settings_kept field follows the unchanged destructive flag").
- First = what the customer chose, second = what was sent, third = nothing else was sent: reading of `confirmed_operation`, `command_sent`, `commands_sent_this_conversation`; T l49-55 ("A successful restart produces one REBOOT entry").
- The reboot operation maps to a command value in the settings file; change REBOOT to FACTORY_RESET, nothing else: T "Break the mapping deliberately" (lib/fixtures/juniper.json, operations, reboot).
- A check that trusts only the chosen operation and the settings flag still passes; the command assertion fails: T "Inspect a reassuring check that misses the fault", and the table "Chosen operation reboot/reboot; Command mapping REBOOT/FACTORY_RESET; Command assertion Passes / Must fail".
- The recorder is local; the settings-kept flag follows the unchanged destructive flag and cannot confirm a router's settings: T l48, "Even the fixture's settings_kept field follows the unchanged destructive flag".
- "The habit": router (command issued) from T; booking (which reservation changed) from the travel piece B l18-20; payment (receipt belongs to the order) from the receipt piece P l17. Editorial generalisation, stated as advice.
- "Try it on one of your own tests": editorial exercise. The headline "The restart that wasn't" is editorial.
- The "settings kept" flag comes from the same mapping and cannot say what a real router would do: T "settings_kept field follows the unchanged destructive flag, so it cannot independently verify a router's actual settings".

## Tutorial cards
- Voice card (the two lists: what the call proves, what it does not): V l18-19, l25, l32, l34 and the page's key takeaways ("Keep tracker text, captured audio and server events separate...", "Accept evidence that audio arrived without treating it as proof that the whole question played").
- Receipt card: P l15-22 (receipt for another order; teaching key; the shipped verifier keeps the order pending; removing the explicit order comparison still leaves the refusal; the signature calculation also uses order and amount; only the variant removing both reports paid), P l26 and l64 (fictional; not a real processor trust boundary).

## Events (REMOVED from the reader copy in draft 4: rasa.com/events is not admitted; kept here for when it is)
- Event pages: https://rasa.com/events/new-york-city-rasa-masterclass-building-the-agent-factory-build-test-and-improve-agents-as-a-team and https://rasa.com/events/enterprise-ai-agents-2027-predictions (both 200, 2026-10-27).
- 3 November 2026, in person, New York City masterclass "Building the Agent Factory: Build, Test and Improve Agents as a Team": the page's description (build a customer-service voice agent in Rasa, connect it to a simulated business system, test what happens when the conversation or the integration goes wrong, then change it and check it does not break existing behaviour; leave with a sandbox example, test results and a checklist).
- 3 December 2026, online, "Enterprise AI Agents: 2027 Predictions": the page's description.
- "Run the exercises yourself": T setup steps (git clone RasaHQ/rasa-community-resources, pinned revision, Python's standard library).

## Note from Rod
Editorial draft for Rod's own words; the only factual statement is the general one in the first paragraph, drawn from the library pieces.
