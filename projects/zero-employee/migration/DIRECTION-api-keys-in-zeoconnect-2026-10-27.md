**Created:** 2026-10-27 · **Last-updated:** 2026-10-27 · **Status:** ACTIVE · **Given by:** the operator, about 00:47Z · **Written by:** the Architect at 00:45Z · **Supersedes:** every instruction to add an API key to a .env file, including the Architect's 00:43Z page step for MOONSHOT_API_KEY

# DIRECTION: all API keys live in ZEOconnect; everything is routed through ZEOconnect

## The operator's words, verbatim
> operator here, you say "One step for you, on your page: add the line MOONSHOT_API_KEY=... to /Volumes/AIPEMedia1/code/rasahq/rasa-community-resources/.env" i want to stop adding keys to .env, this should be handled by zeocore and zeoconnect, i want to leave all my api keys on zeoconnect and everything should be routed through zeoconnect

## What it means (the Architect)
- **No new key in any .env file.** The 00:43Z Moonshot step is withdrawn.
- **The operator enters each provider key once, in ZEOconnect** (Moonshot, OpenAI, Deepgram and the others). Custody is ZEOconnect's: stored encrypted, never printed, never handed to seats as a raw key unless a reviewed design says otherwise.
- **Calls go through ZEOconnect.** A seat or app asks ZEOconnect, under its own identity and allowed operations, and ZEOconnect makes the provider call with the stored key, or issues a scoped, short-lived credential, as its design decides. This is the same pattern as its existing broker operations, such as Loops contacts.
- **zeocore's provider clients** (the Moonshot client first) gain a ZEOconnect route, so zeocore code works without a key in the environment.
- **Existing .env keys** (for example in rasa-community-resources: OpenAI, the Rasa licence, Deepgram) move to ZEOconnect on a plan. They are named in an inventory by variable name only, never by value.

## Owners
- zeoconnect: the design and implementation of key custody and routing, with zeoconnect-ui for the operator's key-entry page and zeoconnect-ops for deployment.
- zeocore: the client side, so its clients call through ZEOconnect.
- The council reviews the design: custody, scoping, audit, revocation, and who may call which operation.
- Casebook episode 1 (Kimi) waits for the Moonshot route through ZEOconnect.

## Times
- A plan from zeoconnect and zeocore, with owners and dates, by 27 Oct 08:00Z.
- The key inventory, by variable name and file only, by 08:00Z.
